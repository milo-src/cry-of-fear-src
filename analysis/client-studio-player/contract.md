# Client studio player, gait and attachments — PASS241

Статический контракт оригинального client.dll SHA256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`. Восемь новых C-выгрузок, полные native bodies и ограниченные CRT identification ranges лежат рядом с `evidence.json`; REA/Ghidra 12.1.4 Evidence сохранён полностью. Игра/DLL не запускалась, реализации и ресурсы игры не изменены. Имена реконструированы по поведению и SDK, это не найденные оригинальные исходники.

# Быстрая навигация и обозначения

| Адрес | Метод / назначение | Главная связь |
|---|---|---|
| 1008dad0 | StudioDrawPlayer | vtable +0c; игрок → кости → события → оружие |
| 1008bd20 | StudioCalcAttachments | +1c; локальная точка → light matrix → entity.attachments |
| 1008e780 | StudioMergeBones | +24; поиск костей оружия в сохранённом скелете |
| 1008efe0 | StudioRenderFinalSoftware | +50; mesh/bones/hulls/bbox |
| 1008ea00 | StudioPlayerBlend | +58; pitch → квантованный blend + остаточный pitch |
| 1008e270 | StudioEstimateGait | +5c; перемещение/скорость → gaityaw и gaitmovement |
| 1008eae0 | StudioProcessGait | +60; контроллеры поворота, направление и фаза походки |
| 10091790 | VectorTransform3x4 | cdecl; affine transform точки привязки |

`R=this`, `E=R+30` current entity, `H=R+44` studio header, `PI=R+38` player info, `S` — entity_state_t аргумент. Числа адресов/смещений без префикса в таблицах — hex. `R+8/+10` — double current/previous time; `R+20` — framecount; `R+1c` — estimate-gait flag; `R+40` — float gaitmovement. `R+40a0/+40a4/+40a8/+40ac` — Rotation/Alias/Bone/Light matrices.

`E+0xb54` angles.x; `E+0x2cc` curstate.angles.x; `E+0x178` prevstate.angles.x; `E+0xb28` latched.prevangles.x. Attachments: `E+b60`, четыре vec3. PI: topcolor170, bottomcolor174, renderframe178, gaitsequence17c, gaitframe180, gaityaw184, prevgaitorigin188. S: number4, velocity70, weaponmodelb4, gaitsequenceb8. SDK32 layouts проверяются независимо; перенос host pointer size не допускается.

Цепочка чтения: `client-studio-lifetime` (R/vtables/bindings) → `client-studio-pose` (transform/setup/save matrices) → `client-studio-animation` (frame/animation/blend/root effects) → `client-studio-decode` (RLE/controllers/quaternions) → этот пакет (player/gait/weapon consumer). Старые pinned пакеты не переписываются.

Обозначения вычислений: `f32` — округление до float, `trunc` — CVTTSS2SI/CVTTSD2SI, произведение двух int32 сохраняет младшие 32 бита. MINSS/MAXSS возвращают второй операнд при NaN или равенстве; ветки `COMISS; JA` означают строгое ordered сравнение. Формулы ниже предполагают обычный floating-point environment; полная CRT/FP exception семантика не восстановлена.

## 0x1008dad0 — StudioDrawPlayer_GaitEventsAndWeapon

Отрисовывает игрока через отдельные transform/bone/event/render стадии, подмешивает gait, сохраняет скелет для оружия и обрабатывает связанные attachments. Native возвращает EAX=0/1 и RET8: Ghidra `void` здесь неточен. Ранние выходы после обнуления pitch не восстанавливают все изменённые поля; это существенная часть наблюдаемого потока оригинала.

ABI: ECX=R, stack `(int flags, entity_state_t *S)`. Сначала `10072710` проверяется через AL; ненулевой результат либо ненулевой global10542bc0 дают 0 до привязки E. Точное назначение второго global не установлено. Затем GetCurrentEntity→R30, GetTimes(&R20,&R8,&R10), GetViewInfo(&R408c,&R4068,&R4074,&R4080), GetAliasScale(&R4060,&R4064).

Сохраняется только прежний `E.angles.x`. Все четыре pitch-поля из обозначений обнуляются. `index=S.number-1` записывается R3c; index<0, index>=GetMaxClients или NULL SetupPlayerModel(index) возвращают 0, обходя восстановление pitch. Модель→R34, Mod_Extradata→R44, StudioSetHeader и SetRenderModel; отдельного H NULL guard нет. Если значения двух cvar pointer globals104cd508/104cd538 (+c) оба не ordered-zero, вызывается `10068c80` выбора texture header; NaN проходит этот gate.

При S.gaitsequence!=0: PI=PlayerInfo(index); сохраняются три E.angles уже после обнуления pitch; v60 ProcessGait(S); PI.gaitsequence получает актуальный S.gaitsequence (ProcessGait может исправить его); R38=NULL. После установки pitch controller вызывается v14 SetupTransform(0), затем восстанавливаются эти три E.angles. При gait==0 controller[0..2] и latched.prevcontroller[0..2] становятся 127, PI.gaitsequence=0, затем тот же SetupTransform(0).

Общий pitch controller[3]: `x=f32(saved_pitch+30); t=MINSS(60,MAXSS(0,x))/60; t=MINSS(1,t)`; если ordered -1>t, t=1. Далее `v=MAXSS(0,MINSS(255,f32(255-f32(t*255))))`; младший байт trunc(v)→E31b и E.b3f. Сохраняется native последовательность float/clamp, в том числе странная нижняя проверка t, а не упрощение до иной формулы.

Таблица выходов: начальные globals →0 без pitch writes; invalid index/model →0 после четырёх zero writes; flags&1 и StudioCheckBBox()==0 →0 без финального восстановления; flags&1 и H.numbodyparts==0 →1 без финального восстановления, до bone/event стадий. При flags&1 после успешного bbox увеличиваются оба model counters R409c/R4098. Отсутствие render-флага не пропускает bone стадию: PI=PlayerInfo; v18 SetupBones; v20 SaveBones; PI.renderframe=R20; R38=NULL.

Если flags&2 (STUDIO_EVENTS): v1c CalcAttachments, StudioClientEvents, затем при E.index>0 GetEntityByIndex(E.index) и копирование 48 байт attachments тремя MOVUPS. NULL результата GetEntityByIndex не проверяется. Если flags&1 (STUDIO_RENDER): те же два cvar выбирают `100678d0` custom lighting либо StudioDynamicLight(E,&alight), StudioEntityLight(&alight), StudioSetupLighting(&alight). PI.topcolor/bottomcolor клампятся signed в [0,360], пишутся R50/R54 и передаются StudioSetRemapColors; v48 RenderModelChrome; R38=NULL.

Если S.weaponmodel!=0: вызывается `1008b3f0` с ECX=&stack[ebp-bbc], аргументом E. Это инициализация временного снимка; полное тело helper пока в очереди, поэтому точная семантика его копирования не утверждается. GetModelByIndex(weaponmodel), Mod_Extradata→R44, StudioSetHeader; в этой ветке **нет SetRenderModel(weaponmodel)**. Опционально10068c80; v24 MergeBones(weaponModel); custom lighting либо повторное StudioSetupLighting прежнего alight; v48 RenderModelChrome; v1c CalcAttachments. Если global101ba474!=0 и global101ba47c==E.index, первый global обнуляется **до** `10090130(R,weaponModel,0,0,1.0f)`; полный контракт этого consumer остаётся в очереди.

После оружия REP MOVSD(0x2ee) копирует **0xbb8 байт** временного снимка обратно в E. R44 в пределах этого тела остаётся weapon header, R34 остаётся player model; восстановления engine header здесь нет. Нормальный выход записывает один saved E.angles.x во все четыре pitch-поля, затем возвращает1. Это не восстановление четырёх индивидуальных прежних значений. Размер/ветки и побочные записи подтверждены native, но допустимые состояния при реальном движковом вызове требуют последующей проверки.

## 0x1008bd20 — StudioCalcAttachments_LightMatrices

Вычисляет до четырёх точек attachments через light matrices (R40ac), а не bone matrices R40a8, и после этого обновляет прикреплённое освещение при GetMaxClients()>1. Даже нулевое число attachments не пропускает этот multiplayer gate.

ECX=R, аргументов нет. Signed H.numattachments+d4>4: Con_DPrintf("Too many attachments on %s\n",E.model+b94), затем100f00d4(-1), который Ghidra идентифицирует как `_exit`; обычного возврата из этой ветки внутри body нет. Полный CRT termination downstream не входит в доказательство этого пакета. count<=0 пропускает цикл. Attachment array=H+H.attachmentindex(d8), stride58; bone index+24, origin+28. Для i<count: `10091790(origin,Light[bone],E.attachments[i])`. Index bone не проверяется. В конце GetMaxClients()>1 вызывает10065260; его ранее разобранный lighting контракт сохраняется без новой оценки полноты.

## 0x1008e780 — StudioMergeBones_CachedNamesAndHierarchy

Собирает скелет модели оружия, прежде всего копируя сохранённые матрицы игрока по совпадающим без учёта регистра именам костей. Кости без совпадения вычисляет из текущей анимации и иерархии. В отличие от SetupBones, здесь нет отдельного sequence crossfade, 2/4-way blend или gait overlay.

ECX=R, stack model*, RET4. Если E.curstate.sequence>=H.numseq (signed), sequence=0; отрицательное значение не отклоняется. Desc=H+seqindex+sequence*b0. v2c EstimateFrame(desc) возвращает x87, временно сохраняется double и преобразуется float; v10 GetAnimationData(model,desc); v44 CalcRotations(P10555548,Q10555b48,desc,anim,frame).

Для i<H.numbones: последовательно ищет j<R5c, сравнивая bone.name и R60+j*32 через1010b99c (__stricmp). Первый match копирует 48 байт R1060+j*48→Bone[i] и R2860+j*48→Light[i] через10091190, пропуская локальную quaternion/root-FX ветку. Сохранение этих массивов описано в client-studio-pose. ASCII helper1010b963 явно приводит A..Z к нижнему регистру; wrapper1010b99c выбирает ASCII/locale путь. Locale/global/invalid-parameter поведение CRT не объявляется полностью восстановленным.

При отсутствии match (включая R5c<=0):100911c0(Qi,local3x4), translation=Pi. Parent==-1: hardware Bone=Rotation*local, Light=copy(Bone); software Bone=Alias*local, Light=Rotation*local. Затем v30(E,Bone[i]) меняет только bone root. Для остальных parent: Bone=Bone[parent]*local; Light=Light[parent]*local. Никаких проверок parent, размера scratch или capacity128 в этом теле нет. Strides bone70, P12, Q16, matrix48; обращения/порядок вычисления сохранены native.

## 0x1008efe0 — StudioRenderFinalSoftware_DebugModes

Завершает software studio rendering: обычные bodyparts либо отладочные bones/hulls, дополнительный overlay hulls/bounding box. Тело заканчивается tail jump в RestoreRenderer; предупреждение Ghidra о jumptable не означает switch с неизвестными целями.

ECX=R, аргументов нет. SetupRenderer(0); mode=R2c->value (r_drawentities binding из client-studio-lifetime). Ordered mode==2 →StudioDrawBones; ==3 →StudioDrawHulls; иначе для каждого i<H.numbodyparts signed: StudioSetupModel(i,&R48,&R4c), StudioDrawPoints. Затем **повторное чтение** mode: ==4 →pTriAPI.RenderMode(kRenderTransAdd=5), StudioDrawHulls, RenderMode(kRenderNormal=0). Ещё одно чтение mode==5 →StudioDrawAbsBBox. Наконец JMP[10545848] RestoreRenderer. NaN не совпадает с режимами2/3/4/5. В mode4 сначала рисуется mesh, потом overlay; mode5 сначала mesh, потом bbox. Реакция на изменения cvar внутри callbacks не заменяется одним ранним snapshot.

Engine table здесь начинается101b2608; указатель pTriAPI лежит101b2750. При вычислении SDK offsets требуется учитывать также pointer members, не только function-pointer declarations. TriangleAPI+4=RenderMode (перед ним int version); это не COM_FreeFile.

## 0x1008ea00 — StudioPlayerBlend_QuantizedPitch

Преобразует pitch в sequence blend byte через предварительное целочисленное квантование pitch*3, а выходящий за диапазон наклон оставляет в остаточном pitch. Возвращаемый blend хранится как int; caller использует младший байт. ECX не читается, stack(desc,int*out,float*pitch), RET0c.

Сначала q=trunc(f32(*pitch*3)), *out=q, x=f32(q); lo=desc.blendstart[0]+88, hi=blendend[0]+90. Если ordered lo>x: *pitch=f32(double(*pitch)-double(lo)/3), *out=0. Иначе если ordered x>hi: аналогичный остаток с hi, *out=255. Иначе width=f32(hi-lo); если double(width)<double0.1 ordered, *out=127; иначе *out=trunc(f32(f32(f32(x-lo)*255)/width)). В обеих внутренних ветках *pitch=0. Последнего clamp(out) нет. При NaN/overflow CVTT даёт native integer-indefinite; эту стадию нельзя заменить непосредственным линейным float mapping. Для ошибочного lo>hi сначала выполняются внешние сравнения, а не заранее выбранный fallback127.

## 0x1008e270 — StudioEstimateGait_MovementYaw

Оценивает направление походки и пройденное расстояние по разности origin либо по velocity, подавляет небольшое движение только в первом режиме и плавно доворачивает неподвижного игрока. Повторный renderframe, нулевой или отрицательный dt обнуляют gaitmovement. Сам renderframe здесь не записывается — его меняет DrawPlayer после bones.

ECX=R, stack S*, RET4. dt=f32(R.time-R.oldtime); ordered dt<0→R40=0/return; иначе dt=MINSS(1,dt). Ordered dt==0 либо PI.renderframe==R.framecount→R40=0/return. NaN не становится zero/negative.

Если R1c!=0: delta=f32(E.origin-PI.prevgaitorigin) по всем трём осям; PI.prevgaitorigin **сразу** получает текущий origin. R40=float(VectorLength(delta)). Если ordered 0>=dt либо ordered5>f32(R40/dt), R40=0, delta.x/y=0 и idle. Скорость ровно5 проходит. Если R1c==0: delta=S.velocity, R40=float(x87(VectorLength(delta)*dt)); threshold5 отсутствует, prevgaitorigin не пишется.

Если delta.x и delta.y оба ordered-zero: d=f32(E.angles.y-PI.gaityaw); d-=f32(int32(trunc(f32(d/360))*360)); ordered d>180 →d-=360, d<−180 →d+=360. Вес=dt*4 при ordered dt<.25, иначе dt. PI.gaityaw=f32(f32(d*weight)+oldyaw), затем такое же trunc/int32 wrap360. В конце idle R40=0, даже если исходный delta.z ненулевой. Это не простое atan2 для любого ненулевого vec3.

В движении `100f7c30` принимает x87 ST0=delta.x, ST1=delta.y: в caller сначала FLD y, затем FLD x. Тунк передаёт descriptor10162920 с именем "atan2" по адресу10162921; сохраняется ограниченный dispatcher entry. Результат ST0→double; PI.gaityaw=f32(result*180/pi), ordered clamp[-180,180]. R40 сохраняется. Полное libm поведение special cases/FP control не объявляется закрытым.

## 0x1008eae0 — StudioProcessGait_ControllersAndCycle

Обновляет pitch blend, yaw controllers и фазу gait sequence. При повороте больше120° или меньше−120° разворачивает gaityaw на180° и меняет знак gaitmovement, чтобы воспроизводить шаг назад; точно ±120° разворота нет. Gait frame зацикливается по numframes, а не numframes−1.

ECX=R, stack S*, RET4. E.sequence>=H.numseq→0 (отрицательный не проверяется). v58 PlayerBlend(desc,&intBlend,&E.angles.x); pitch→E.latched.prevangles.x; lowbyte blend→E.blending[0]31c, latched.prevblending[0]b40, latched.prevseqblending[0]b18. dt=f32(T-oldT); ordered negative→0, иначе MINSS(1,dt). Вызов v5c EstimateGait(S).

Разность E.angles.y-PI.gaityaw оборачивается trunc/int32*360; сначала поправка <−180, потом >180. При ordered d>120: PI.gaityaw-=180,d-=180; при ordered d<−120: PI.gaityaw+=180,d+=180. Обе ветки XOR sign bit R40 (также меняет знак ±0), NaN не выбирает их. Затем c=lowbyte(CVTTSD2SI((double(d)*.25+30)/double(60/255))); три E.controller[0..2] и latched.prevcontroller получают c, без clamp. E.angles.y=PI.gaityaw; если ordered<0, прибавляет360 один раз; результат→latched.prevangles.y.

S.gaitsequence>=H.numseq → **изменяет сам аргумент S.gaitsequence на0**; отрицательный index не проверяется. GaitDesc=H+seqindex+S.gaitsequence*b0. Если ordered linearmovement.x>0: PI.gaitframe+=f32(f32(R40/linear.x)*f32(numframes)); иначе (включая NaN linear.x) +=f32(fps*dt). Дальше frame-=f32(int32(trunc(f32(frame/f32(n)))*n)); если ordered frame<0, frame+=f32(n). Нулевое/отрицательное n не отсекается. Финальная PI.gaitsequence assignment выполняется вызывающим DrawPlayer.

## 0x10091790 — VectorTransform3x4_ScalarFloat

Преобразует vec3 матрицей3x4 с переносом. Cdecl(vec3 const*,float3x4 const*,vec3*out), RET без очистки аргументов. Нет защиты от alias: out[0] записывается до повторных чтений vec[0] для следующих строк, поэтому out==vec в общем случае даёт иной результат.

Для строки r: out[r]=dot(M[r].xyz,v)+M[r].w, каждый MULSS/ADDSS округляет до single. У строки0 сумма складывает k1+k0, затемk2, затемw; у строк1/2 порядок k0+k1,k2,w. Выходы пишутся последовательно x/y/z, без локальной копии входа или normalization/clamp. Symbolic interpreter в verify.py сверяет все три формулы и последовательность reads/stores с native инструкциями; это проверка статической модели, не запуск DLL.

# Очередь после PASS241 и границы результата

Все 25 slots каждой из двух studio vtables теперь имеют REVIEW: 26 уникальных entrypoints из-за различающихся destructors. Это покрытие конкретной таблицы, **не завершение всего renderer или восстановления игры**. Ранее перечисленные семь studio slots перенесены из активной очереди в этот пакет.

Следующие конкретные незакрытые связи:1008b3f0 (создание временного cl_entity snapshot),10090130 (consumer отложенного player/weapon события), producer/reset globals101ba474/101ba47c и10542bc0. Нужны последующие проверки engine callback side effects, допустимых model/sequence/bone inputs, runtime соответствия и CRT edge cases. Pending по сохранённому каталогу не уменьшается от этих новых captures: они ранее не входили в его знаменатель.

Проверки пакета: SHA оригинала и всех pinned файлов; независимая PE mapping проверка ASM bytes/relative transfers; Ghidra body ranges и normalized C; SDK32 offsets/API tables; native control-flow/pitch-exit checks; symbolic VectorTransform; bounded gait/blend arithmetic fixtures. Успех этих проверок не доказывает готовность собираемых исходников или визуальную эквивалентность.
