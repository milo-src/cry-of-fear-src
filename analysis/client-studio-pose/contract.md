# Studio pose, transforms and matrix helpers

PASS238 — статический разбор оригинального client.dll, SHA-256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`. Семь новых C-выгрузок, полные native bodies и отдельные REA procedure ranges. DLL и игра не запускались, ресурсы и реализация игры не изменены.

# Навигация и принятые обозначения

`R` — renderer, `E=R+30` — указатель на cl_entity_t, `H=R+44` — studiohdr_t. Здесь запись `R+30` обозначает поле со смещением 0x30, а не адрес указателя вне объекта. `Rot=*(R+40a0)`, `Alias=*(R+40a4)`, `Bone=*(R+40a8)`, `Light=*(R+40ac)` — массивы row-major матриц 3×4 float. Все offset и адреса шестнадцатеричные. `T=double[R+8]`, `I=int[R+18]` — время и gate интерполяции. `f32`/`f64` явно отмечают округление промежуточного результата.

PASS237 подтвердил обе vtable и реальную constructor chain. Этот PASS разбирает их слоты `14→1008f210`, `18→1008f860`, `20→1008f150`; очередь полных методов из той таблицы уменьшается с 19 до 16. Четыре math helper являются дополнительными функциями, не дополнительными vtable slots. Полный алгоритм virtual callees `10/28/2c/30/34/44` ещё остаётся отдельной очередью; здесь восстановлены их точные targets, аргументы и порядок вызовов.

Поле E.curstate: angles+2cc, sequence+2dc, scale+2f0, movetype+308, animtime+30c, blending+31c/+31d. Latched: prevanimtime+b10, sequencetime+b14, prevseqblending+b18/+b19, prevorigin+b1c, prevangles+b28, prevsequence+b34, prevframe+b38, prevblending+b40/+b41. Render origin+b48 и angles+b54 — отдельные от curstate поля. H: numbones+8c, boneindex+90, numseq+a4, seqindex+a8; bone stride70, name[32] в начале, parent+20; seqdesc strideb0, numblends+78. Проверено по локальным SDK declarations и native offsets.

## 0x1008f210 — Studio_SetupEntityTransform

Строит матрицу положения модели из текущего/предыдущего состояния, готовит отдельный software alias transform и применяет scale к rotation basis; это virtual slot14 с this в ECX и одним stack int-аргументом, RET4.

Входное O=E.origin, A=E.curstate.angles. Для movetype4 (`MOVETYPE_STEP`) сначала вычисляется `r=f32((T-f64(animtime))/f64(f32(animtime-prevanimtime)))`, только если `f64(f32(animtime+1))>T` и animtime не равен prevanimtime; иначе r=0. При I!=0 фактор `f=f32(f64(r)-1)`, при I==0 f=0. Затем native `MINSS(1,f)` и `MAXSS(-1,result)` ограничивают конечные значения интервалом [-1,1]. На unordered operand MINSS/MAXSS возвращают второй операнд, что не совпадает с произвольной реализацией min/max в другом языке. Первый COMISD/JBE отвергает unordered; UCOMISS/LAHF/TEST для равенства пропускает NaN как «не равно».

STEP origin = O + f*(O-latched.prevorigin), по одной float32 операции. STEP angles = curstate.angles + f*wrapOnce(E.angles-latched.prevangles): при delta>180 вычесть360, при delta<-180 прибавить360, иначе оставить. Это один шаг, не modulo и не цикл; ±180 остаются неизменными. При movetype0 используются curstate.angles; при любом другом movetype используются render E.angles. Угол pitch перед AngleMatrix10090c30 меняется через XOR sign-bit, затем helper заполняет Rot. Поля entity origin/angles этот метод не перезаписывает.

Если IsHardware10545850()==0: создаётся глобальный view basis10550f18 — строка0 из R+4074 (right), строка1 из R+4068 (up) с инверсией трёх sign bits через10094730, строка2 из R+4080 (forward). Translation-ячейки этого глобального basis в данном теле не записываются; не считать их обнулёнными каждым вызовом. В Rot.translation временно записывается рассчитанный O минус vieworigin R+408c; затем Alias=Concat(viewBasis,Rot). При stack argument!=0 каждое из четырёх значений строки0 Alias умножается в double на R+4060*2^-31, строки1 на R+4064*2^-31, строки2 на 2^-31, с float32 store. Точная константа101517a8 = 4.656612873077393e-10. Hardware branch не меняет Alias и этот global basis.

После software/hardware ветки Rot.translation всегда получает рассчитанный мировой O. Если E.curstate.scale не равно0 (NaN тоже проходит UCOMISS-ветку), девять элементов Rot basis умножаются на scale; translation остаётся прежней. Scale0 означает «не менять basis», не нулевую матрицу. Масштаб применяется после вычисления Alias и не пересчитывает Alias — этот порядок необходимо сохранить. Проверок E/Rot/Alias на NULL нет. Название метода смысловое; точная сигнатура/float-rounding подтверждены ASM, а не восстановленными символами.

## 0x1008f860 — Studio_SetupBonesWithSequenceBlendAndGait

Собирает текущую позу, смешивание анимаций, короткий переход с предыдущей sequence, gait override и иерархические bone/light transforms. Virtual slot18; this в ECX, stack-аргументов нет.

Current sequence проверяется signed: если `E.sequence>=H.numseq`, записывает0; отрицательное значение не отвергается. Descriptor=H+seqindex+sequence*b0. `v2c(1008e160)(desc)` возвращает frame через x87: он сохраняется в double и конвертируется во float при передаче дальше. `v10(1008e6e0)(R.model,desc)` даёт anim pointer. `v44(1008c3f0)(P0,Q0,desc,anim,float(frame))` заполняет базовую позу. Точные декодирование compressed animation и алгоритм frame estimation остаются в этих callees.

Если signed desc.numblends>1, декодируется второй набор с anim+12*numbones, затем `d=float(v28(1008e530)())`. Вес0 = f32((f64(f32(byte(curblend0)*d)) + f64(byte(prevblend0))*(1-f64(d)))/255). Через `v34(1008ffb0)(Q0,P0,Q1,P1,weight0)` смешиваются первые два набора. Только при numblends==4 декодируются третий и четвёртый наборы, Q2/P2 смешиваются с Q3/P3 по weight0, затем Q0/P0 с Q2/P2 по аналогичному weight1. При numblends3 или >4 этот caller обрабатывает лишь первые два набора; при <=1 только первый. В caller нет clamp d/weights; поведение v34 требуется разобрать отдельно.

Переход с предыдущей sequence выполняется только при I!=0, latched.sequencetime!=0, ordered `(double(sequencetime)+0.2)>T` и signed prevsequence<numseq. Проверки prevsequence>=0 нет; equality времени и unordered comparison переход пропускают. Старая поза берётся по latched.prevframe. Её наборы смешиваются так же для numblends>1/==4, но веса используют prevseqblending[0/1]/255 без d. Финальный вызов v34 смешивает текущую и старую позы с `f32(1-(T-double(sequencetime))/0.2)`. Входной вес при будущем sequencetime может быть >1; этот caller не ограничивает его. Если переход выполнен, prevframe не переписывается. Во всех остальных ветках prevframe=float(currentFrame). Sequencetime/prevsequence здесь не меняются.

Gait: если playerinfo=R+38 не NULL и signed playerinfo.gaitsequence(+17c)!=0, при gaitsequence>=numseq пишет0 и всё равно продолжает обработку sequence0 в этом же вызове. Отрицательный gaitsequence не отклоняется. По playerinfo.gaitframe(+180) декодируется дополнительная поза в P1/Q1. Затем по порядку костей заменяются P0/Q0 до первого точного, регистрозависимого имени `Bip01 Spine` (literal10151684). Сама найденная кость и всё после неё остаются текущей позой. При отсутствии имени заменяются все кости; parent tree для этой границы не анализируется. Копируются 12 байт position и16 байт quaternion на кость.

Для каждой кости local matrix получается через QuaternionMatrix100911c0(Q0[i]), затем translation из P0[i]. Если parent==-1, на hardware Bone[i]=Concat(Rot,local), Light[i]=Copy(Bone[i]); на software Bone[i]=Concat(Alias,local), Light[i]=Concat(Rot,local). После этого, только для root, вызывается `v30(1008e5a0)(E,&Bone[i])`: light уже построена до callback и здесь не копируется повторно. Для parent!=-1 Bone[i]=Concat(Bone[parent],local), Light[i]=Concat(Light[parent],local). Никаких bounds/order/cycle checks на parent в этом теле нет. Loop signed i<numbones, без локального ограничения128; матричные шаги48 байт, bone descriptors112 байт. Финальный security-cookie helper100b42c0 служебный, не callback анимации.

Scratch buffers (P=vec3[128], Q=quat[128], ёмкость выводится из разности адресов и SDK MAXSTUDIOBONES, а не проверяется loop): P0=10550f48/Q0=10551548; P1=10551d48/Q1=10552348; P2=10552b48/Q2=10553148; P3=10553948/Q3=10553f48; previous=P4=10554748/Q4=10554d48. Эти глобальные scratch arrays переиспользуются; доказательства thread safety/reentrancy здесь нет. Источник caller не ограничивает bone count и sequence lower bounds, поэтому не добавлять придуманные ограничения в описание оригинала.

## 0x1008f150 — Studio_SaveBoneTransformCache

Сохраняет количество костей, их имена и две матрицы на кость в собственный кэш renderer; virtual slot20, вызывается после SetupBones.

Сначала R+5c=H.numbones, даже если значение неположительное. При numbones>0: имя из H+boneindex+i*70 копируется до NUL включительно в R+60+i*20; Bone[i] копируется48 байт в R+1060+i*30; Light[i] в R+2860+i*30. Шаги массивов соответствуют128 именам по32 байта и128 матрицам по48 байт, последняя область заканчивается перед R+4060. В коде нет ни ограничения count128, ни ограничения длины имени32; native copy является unbounded NUL loop. Нулевые/неиспользованные cache slots при меньшем новом count не очищаются. H.numbones перечитывается при проверке цикла. Это копирование уже вычисленных матриц, не повторная анимация.

## 0x10090c30 — Matrix3x4_FromEulerDegrees

Строит row-major матрицу3×4 из трёх Euler angles в градусах и обнуляет translation. Cdecl: angles pointer, output pointer; входные pitch/yaw/roll не модифицируются.

Порядок вычисления тригонометрии yaw=angles[1], pitch=angles[0], roll=angles[2]. Для каждого угла `r=f64(f32(f64(angle)*0.017453292519943295))`, затем вызовы native sine100f8320 и cosine100f8160 с double в XMM0, результаты округляются до float32. Эти helper identities ранее доказаны в client-queue/contract.md и graphics/studio-chrome-contract.md; ошибочные пустые Ghidra declarations не означают, что вызовы не имеют аргументов/результата. Константа градусы→радианы взята из raw double1013e3f0, не из округлённого текста C.

Пусть sy/cy=sin/cos(yaw), sp/cp=sin/cos(pitch), sr/cr=sin/cos(roll), все после float32 rounding. Строки: `(cp*cy, (sr*sp)*cy-cr*sy, (cr*sp)*cy-(-sy)*sr, 0)`; `(cp*sy, (sr*sp)*sy+cr*cy, (cr*sp)*sy-sr*cy, 0)`; `(-sp, sr*cp, cr*cp, 0)`. Native ADDSS/MULSS/SUBSS округляют каждый шаг и не используют FMA; unary minus использует XOR sign bits. Не заменять на другую осевую конвенцию или quaternion builder. В отличие от100911c0 записывает все12 компонентов. Все input angles и trig results получены до первого output store; выходная запись не меняет ещё не прочитанные углы.

## 0x10090f10 — Matrix3x4_ConcatAffine

Вычисляет affine composition C=A*B для row-major матриц3×4; cdecl принимает A, B, C и пишет12 float результатов напрямую в C.

Для каждой строки r: C[r,c<3]=A[r,0]*B[0,c]+A[r,1]*B[1,c]+A[r,2]*B[2,c]; C[r,3]=та же сумма для column3 плюс A[r,3]. Исходные inputs перечитываются после предыдущих stores, временной полной матрицы нет: не предполагать безопасный overlap C с A/B. Результат математически соответствует формуле, но порядок float32 сложений конкретный: только C[0,0] начинает с k0+k1, остальные11 компонентов с k1+k0, затем k2 и translation term при c3. Все операции SSE single, без fused multiply-add. Возврат EAX случайно сохраняет output pointer, но Ghidra declaration void; callsites return не используют.

## 0x10091190 — Matrix3x4_Copy48ForwardChunks

Копирует ровно48 байт из первого указателя во второй тремя последовательными unaligned16-byte load/store; cdecl, без проверок и вызовов.

Порядок native MOVUPS: load src+0/store dst+0, load src+10/store dst+10, load src+20/store dst+20. Это сохраняет все биты float, включая NaN payload и signed zero. Каждый следующий load идёт после предыдущего store: не заменять описание на memmove для произвольного overlap. src==dst работает как self-copy; частичное наложение может менять последующие входные блоки. Размер, stride и отсутствие численных преобразований подтверждены полным33-byte body.

## 0x100911c0 — Matrix3x4_RotationFromQuaternion

Из quaternion(x,y,z,w) вычисляет только девять компонентов rotation basis матрицы3×4; translation по offsets c/1c/2c остаётся нетронутой. Cdecl: input quaternion, output matrix.

Строки: `((1-2*y*y)-2*z*z, 2*x*y-2*w*z, 2*x*z+2*w*y)`; `(2*x*y+2*w*z, (1-2*x*x)-2*z*z, 2*y*z-2*w*x)`; `(2*x*z-2*w*y, 2*w*x+2*y*z, (1-2*x*x)-2*y*y)`. Input float компоненты переводятся в double, doubling выполняется addition v+v, products/sums/subtractions — double, output float32. Нормализации quaternion, sqrt или проверки нормы нет: неединичный quaternion не исправляется. Stores идут в порядке00,10,20,04,14,24,08,18,28 с повторным чтением input; overlap output/input не гарантирован. SetupBones задаёт translation отдельно после вызова, поэтому не следует менять helper на полную identity+rotation matrix.

# Что проверено и что осталось

Полные тела семи функций, native ranges, direct calls, branch destinations, поля SDK, численные constants, vtable offsets и формулы матриц проверяются отдельным verify.py. Статическая проверка формул не запускает игру или DLL и не утверждает визуальное совпадение. Исходные C и REA Evidence сохранены; оба batch завершились без ошибок и с неизменным SHA DLL.

Следующий приоритет: v2c1008e160 frame estimation, v281008e530 interpolation, v101008e6e0 animation storage, v441008c3f0 pose decoding, v341008ffb0 slerp, v301008e5a0 root effects; затем DrawPlayer1008dad0 и оставшиеся9 methods из таблицы PASS237. Пока не объявлять всю skeletal pipeline восстановленной: caller routing и memory layout уже точны, внутренние алгоритмы этих callees ещё требуют разбора. Сохраняются прочие очереди shared-field writers, engine nextView lifecycle, MDL sequences и полного CRT ordering. Готовность собираемых исходников и runtime equivalence не измерены.
