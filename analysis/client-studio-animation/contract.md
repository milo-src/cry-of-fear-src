# Client studio animation internals — PASS239

Статический разбор оригинального client.dll, SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Шесть новых тел, полный native ASM и Ghidra C; DLL не запускалась. Это контракт для будущего восстановления, не готовая реализация игры и не подтверждение runtime-equivalence.

# Навигация и основания

Предыдущий вызовный контекст: analysis/client-studio-pose/contract.md (SetupBones1008f860, transform и root/child matrices). Классы и обе таблицы методов: analysis/client-studio-lifetime/contract.md. Эти исторические документы не изменены; настоящая запись закрывает шесть их очередей. Portable REA: rea-evidence.json, rea-request.json, rea-verification.json. Нормализованные C: decompiled/client/captures/studio-animation-native/000..005-pseudocode.c. evidence.json фиксирует точные диапазоны, байты констант и hashes. verify.py проверяет независимую PE-разметку, инструкции, REA ranges, SDK32 и граничные формулы; это статические проверки, не запуск игры.

Обозначения: R=this в ECX; E=*(R+30); H=*(R+44); T=double[R+8]; I=int[R+18]. Все смещения hex. P[i]=vec3 (12 bytes), Q[i]=quaternion (16 bytes), matrix3x4=row-major 48 bytes. f32 означает округление до float32; промежуточный double указан отдельно. Предполагаются обычные маскированные FP exceptions; поведение trap/control-state не исследовано. Имена функций предложены по поведению и SDK, не восстановлены из debug symbols.

| Slot | VA | Назначение | C |
|---|---|---|---|
| +2c | 1008e160 | кадр последовательности | 000 |
| +28 | 1008e530 | коэффициент интерполяции | 001 |
| +10 | 1008e6e0 | данные animation group / cache | 002 |
| +44 | 1008c3f0 | сборка позы через controller/rotation/position helpers | 003 |
| +34 | 1008ffb0 | смешивание массивов Q/P | 004 |
| +30 | 1008e5a0 | эффекты root-матрицы | 005 |

## 0x1008e160 — Studio_EstimateFrame

Вычисляет float-кадр текущей sequence по entity.frame, animtime, framerate и desc.fps; применяет loop wrap или предел nonloop. ECX=R, stack(desc), RET4; float32 возвращается через ST0. Точные native bounds [1008e160,1008e265).

Временная прибавка dt=0, если I==0 или ordered double(E.animtime)>T. Иначе dt=(T-double(E.animtime))*double(E.framerate)*double(desc.fps), всё double. JA1008e18c не отсекает unordered: при NaN условие псевдокода «animtime<=T» не эквивалентно native. E.animtime=+30c, framerate=+310, frame=+2e0; desc.fps=+20, flags=+24, numframes=+38.

n=int(desc.numframes), period=int32(n-1). При n>1 base=double(f32(f32(period)*E.frame))*(1/256); иначе base=0. f=base+dt. Проверяется только bit0 desc.flags (STUDIO_LOOPING). Looping при n>1: q=CVTTSD2SI(f/double(period)); f-=double(int32(q*period)), именно IMUL32 с переполнением, а не произвольный математический modulo. Затем при ordered f<0 один раз прибавляется period. При n<=1 деление пропущено, но отрицательная коррекция всё ещё действует с period, даже отрицательным. На NaN/out-of-int32 CVTTSD2SI выдаёт integer-indefinite при маскированных исключениях. Проверок валидности n нет.

Nonloop: f=MAXSD(0,MINSD(double(n)-1.001,f)), в указанном порядке операндов. SSE MIN/MAX возвращают второй операнд при unordered, поэтому NaN здесь распространяется; Ghidra if-представление его не сохраняет. Результат через FLD double/FSTP float/FLD float преобразуется в float32 для ST0. Ни E.frame, ни время функция не записывает. Caller SetupBones отдельно сохраняет prevframe, как описано в PASS238.

## 0x1008e530 — Studio_EstimateInterpolant

Возвращает коэффициент для смешивания controller/blending states: по умолчанию 1, иначе (T-animtime)/0.1 с верхним пределом 2. ECX=R, stack без аргументов, RET; float32 через ST0. Bounds [1008e530,1008e595).

Расчёт включается только при I!=0 и ordered double(E.animtime)>=double(E.latched.prevanimtime)+0.01. prevanimtime лежит E+b10. COMISD/JB1008e566 отправляет также unordered в default=1. При включении d=MINSS(2,f32((T-double(E.animtime))/0.1)). Нижней границы 0 нет: T раньше animtime даёт отрицательный d. Сам d при NaN T становится NaN, если проверка animtime/prevanimtime прошла. Порог0.01 — double, не float.

SetupBones использует этот d для controller/blending интерполяции, а Studio_CalcRotations ниже может заменить его единицей при renderfx51. Не подменять общим clamp[0,1]: ограничение веса находится в Studio_SlerpBones, а controller inputs имеют отдельный контракт.

## 0x1008e6e0 — Studio_GetAnimationData

Разрешает animindex текущей sequence: для group0 возвращает данные внутри studio header, для остальных demand-load через engine studio cache. ECX=R, stack(model,desc), RET8, pointer в EAX. Bounds [1008e6e0,1008e77d).

g=int(desc+9c), group=H+int(H+b0)+g*0x68. При g==0 результат H+int(group+64)+int(desc+7c). SDK mstudioseqgroup_t имеет stride0x68, name+20, unused2+64 (исторический data offset); поле +64 нельзя путать с cache pointer. Ни g, ни animindex, ни offsets не валидируются.

При g!=0 A=pointer(model+7c). SDK32 model_t называет это поле submodels; native переиспользует его как cache_user_t[16]. При NULL: engineStudio.Mem_Calloc(16,4) через105457b0; результат сразу пишется model+7c без проверки. Cache_Check(&A[g]) через105457b4. Если NULL, Con_DPrintf("loading %s\n",group.name) через101b26ac, затем LoadCacheFile(group.name,&A[g]) через105457b8. Возвращается A[g]+desc.animindex даже при неудаче загрузки; возвращённый Cache_Check pointer проверяется, но не используется как база результата. g перечитывается после callbacks. Выделение не освобождается здесь; lifetime cache принадлежит отдельному engine-контракту. Предел16 не проверяется перед индексированием.

## 0x1008c3f0 — Studio_CalcRotations

Собирает массивы позиций и кватернионов костей, передавая controller adjustment и frame fraction специализированным декодерам; затем обрабатывает motionbone flags. ECX=R, stack(P,Q,desc,anim,float frame), RET14. Bounds [1008c3f0,1008c64e).

Если ordered frame>f32(int32(numframes-1)), frame сбрасывается в0. Иначе если ordered double(-0.01)>double(frame), frame=f32(-0.01). NaN проходит обе проверки. k=CVTTSS2SI(frame); frac=f32(frame-f32(k)). В отличие от clamp[0,n-1], небольшой отрицательный frame сохраняется (k=0, frac<0), а слишком большой возвращается к началу.

d=virtual+28(), сохраняется float32. При E.renderfx+304==0x33 d принудительно1; имя custom renderfx51 не назначено без дополнительного producer evidence. virtual+38=1008bdd0 вызывается с (d,adj,E.controller+318,E.latched.prevcontroller+b3c,zero-extended byte E.mouth.mouthopen+b08). adj — локальный буфер32 bytes. Не выдавать это за восемь проверенных controller entries: лимит цикла ещё внутри queued helper.

Для каждого signed i<H.numbones(+8c) вызываются virtual+3c=1008c200(k,frac,bone,anim,adj,&Q[i]), затем virtual+40=1008c040(k,frac,bone,anim,adj,&P[i]). bone=H+H.boneindex(+90), stride0x70; anim stride0xc; Q stride0x10; P stride0xc. Проверки MAXSTUDIOBONES=128 здесь нет. Controller adjustment выполняется даже при numbones<=0; motionbone postprocess также не отменяется.

desc.motiontype+44 bits1/2/4 (STUDIO_X/Y/Z) обнуляют соответствующие P[desc.motionbone+48] компоненты. Затем factor=f32(((1-double(frac))/double(numframes))*double[1013f508]*double(E.framerate)). Константа1013f508 в исходном PE равна именно double +0.0, не frametime. Для конечных допустимых входов factor нулевой; при division-by-zero/Inf/NaN нельзя просто удалить расчёт. Bits0x40/0x80/0x100 (LX/LY/LZ) добавляют f32(f32(desc.linearmovement[axis]*factor)+P[motionbone][axis]). Y-ветвь проверяет sign bit CL, то есть bit7 motiontype; это не signed whole-word test. Проверок numframes!=0 и границ motionbone нет.

Внутренний compressed animation/RLE алгоритм1008c200/1008c040 и controller1008bdd0 остаются в очереди; здесь закрыты ABI, порядок вызовов, границы и postprocess, не вся анимационная система.

## 0x1008ffb0 — Studio_SlerpBones

Смешивает две позы в Q1/P1 с ограниченным весом, quaternion helper и покомпонентной интерполяцией позиций. ECX=R, stack(Q1,P1,Q2,P2,float weight), RET14. Bounds [1008ffb0,10090122).

Если ordered 0>weight, s=+0. Иначе s=MINSS(1,weight); NaN распространяется, -0 остаётся вторым операндом. t=f32(1-double(s)). Для signed i<H.numbones вызывается100913f0(&Q1[i],&Q2[i],s,tmpQuaternion). Все четыре результата затем копируются из локального tmp в Q1. P1[axis]=f32(f32(P2[axis]*s)+f32(P1[axis]*t)) — отдельные MULSS/ADDSS без FMA. Strides16/12, ограничения128 нет.

При s==0 или1 цикл и quaternion callback всё равно выполняются; нельзя вводить ранний return/copy, если нужен идентичный FP/RNG/side-effect контракт. NaN component*0 остаётся NaN при обычных masked exceptions. Возможные изменения Q2 внутри100913f0 пока не исключены; helper ещё не разобран, здесь нельзя обещать immutable Q2 или полный алгоритм shortest-arc slerp. Tmp исключает прямое наложение выхода helper на Q1, но универсальная alias safety четырёх массивов не доказана.

Уточнение PASS238: SetupBones не ограничивает вычисленный вес crossfade самостоятельно, но вызываемый им +34 ограничивает обычный конечный вес до[0,1]. Исторический caller contract остаётся без переписывания.

## 0x1008e5a0 — Studio_ApplyRootRenderFx

Применяет renderfx15/16 (distort/hologram) и18 (explode) к переданной root-матрице; остальные значения ничего не меняют. ECX=R, stack(E,matrix), RET8. Bounds [1008e5a0,1008e6df). SDK names соответствуют numeric IDs, это не RTX shader path.

При renderfx18: k=MINSS(2,f32((T-double(E.animtime))*10+1)); умножаются только matrix offsets+4,+14,+24 (столбец1 basis), translation не затронута. Нижнего предела нет: отрицательный k возможен; NaN тоже распространяется. Это не равномерный scale трёх осей.

При renderfx15/16 первый RandomLong(0,49). Если0: row=RandomLong(0,1); значение1 заменяется на2, то есть выбирается строка0 или2. scale=RandomFloat(1,float_bits(0x3fbdf3b6)) = верхний аргумент1.4839999675750732. Затем10094880(matrix[row],scale,matrix[row]) масштабирует три basis-компоненты строки, не её translation; функция сразу возвращается. C decompiler ошибочно показывает третий аргумент RandomFloat и два аргумента VectorScale: native стек сохраняет destination до вызова RNG и передаёт три настоящих аргумента10094880. Поддержка VectorScale уже разобрана в graphics/studio-chrome-contract.md; новый REVIEW ей не добавляется.

Если первый random!=0, выполняется второй RandomLong(0,49). Если он0: RandomLong(0,1) вызывается, но результат выбрасывается; далее delta=RandomFloat(-10,10) округляется float32, row=RandomLong(0,2), matrix[row][3]=f32(matrix[row][3]+delta). Нельзя убирать неиспользованный RandomLong: он потребляет RNG-state. Если второй random!=0, эффекта нет. Частоты/распределение вызовов определяются engine RNG, здесь установлены аргументы и порядок, не эмпирические вероятности.

Связь с PASS238: +30 вызывается после создания root Bone и Light matrices, только для Bone. Следовательно, Light root не получает этот callback; child Bone и Light затем наследуют соответствующие parent chains. Полный renderer/lights pipeline остаётся отдельной задачей.

# Оставшаяся очередь и границы

Закрыты6 из16 оставшихся после PASS238 vtable bodies. Остаются10: DrawPlayer1008dad0, +1c1008bd20, +241008e780, +381008bdd0, +3c1008c200, +401008c040, +501008efe0, +581008ea00, +5c1008e270, +601008eae0. Отдельно quaternion helper100913f0; никакого двойного зачёта по caller/name. Приоритет следующего шага: controller adjustment, compressed rotation/position decoding, quaternion blending, затем DrawPlayer/gait/attachments.

Старый pending saved-C не уменьшается: шесть функций ранее не имели сохранённого C в каталоге, теперь добавляются с разбором. Общий процент корпуса не равен восстановлению всей игры. Не проверены реальные malformed assets, FP environment, engine cache lifetime, full RNG algorithm, gameplay fidelity и собираемая исходная реализация. DLL/resources не менялись, коммитов и игровых тестов нет.
