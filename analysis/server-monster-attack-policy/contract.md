# Monster targeting policy: выбор врага, направление атаки, yaw и звуковые helpers

Pass32, baseline2150 REVIEW/6505 pending. Только статический original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Семь новых первичных тел прочитаны целиком в C/native. Общие attack predicates уже разобраны в [attack dispatch](../server-monster-attack-dispatch/contract.md); здесь их не повторяем. M — private monster, V=[M+4], G=[10223188], S=[G+98]. Адреса, offsets, masks hex; расстояния/обычные FP значения decimal. f32 обозначает отдельное округление float32, i32 — signed DWORD.

Native CGenericMonster101ce36c и CSquadMonster101af8e4 связывают virtual130→100bcdc0,14c→100bc7e0,224→100c2150,138→100bf7f0,bc→10013550,108→10012920. Это concrete примеры, не универсальная таблица любого NPC. Native MONSTER descriptors называют M184=m_hEnemy,18c=m_hTargetEnt,2f4=m_vecEnemyLKP,304=m_afCapability,34c=m_pCine; BASE0c=m_pGoalEnt. M10 — intrusive visible link из полного Look-контракта. CSoundEnt record+10 — signed volume из отдельного [pool](../server-sound-entity/contract.md). Семантика m_pCine+388=m_fTurnType связана предыдущим [cinematic lifecycle](../server-cinematic-lifecycle/contract.md), а не выводится из одного compare.

Все описания FP специальных значений предполагают продолжение исполнения при masked exceptions. Общий norm в этом пакете: отдельные float32 delta/squares, сумма f32(f32(dy²+dx²)+dz²), затем double SQRTSD и округление в float32. Только ordered отрицательная double сумма вызывает libm1016be90, NaN идёт по SQRTSD. Это не вычисление всей геометрии в double. В script-normalizer10017e70 порядок первой пары x²+y², как отмечено ниже.

## 0x100bc7e0 — Monster_SelectBestVisibleEnemyByRelationshipAndIntDistance

Выбирает private pointer из текущей visible chain по повторным signed relationship и целочисленной дистанции; возвращает EAX pointer илиNULL, не назначая m_hEnemy.

ABI ECX=M, без stack args, RET. Начало: best=NULL, rank=0, bestDistance=8192 integer; первый T=[M+10]. Для каждого T сначала T.virtualbc(), false пропускает ranking. Нет отдельной проверки health, classname, FOV/visibility или принадлежности списка: этих условий функция не пересчитывает. Generic bc10013550 — raw deadflag!=2, не health>0.

Для живого T первый свежий M.virtual138(T) даёт r1. Signed r1>rank: немедленно ВТОРОЙ fresh virtual138(T), его полный EAX сохраняется как rank; он может отличаться от r1. Затем текущие ownV/targetV origins дают norm D; D сначала округляется в float32, затем CVTTSS2SI в i32 d. Сохраняет d и T без ограничения8192. Следовательно8192 не максимальная дистанция для лучшего отношения.

Если r1<=rank, вызывает второй fresh virtual138(T); только его EAX==rank допускает вычисление того же d. Signed d<=bestDistance обновляет bestDistance, затем ТРЕТИЙ fresh virtual138(T) задаёт rank, best=T. При равной integer distance побеждает более поздний T в traversal. Дистанции1.1 и1.9 при обычном CVTTSS2SI обе1, поэтому не эквивалентно выбору nearest float. При rank0 нейтральный callback0 допускает цель с d<=8192, отрицательный стабильный relationship не выбирается; меняющиеся результаты callbacks могут понизить rank и нарушить простую модель сортировки.

CVTTSS2SI truncates toward zero независимо от rounding control. Для NaN/Inf/непредставимого float32 результата при masked invalid возвращает80000000h, что сравнивается как−2147483648 и может пройти tie distance gate. Здесь нет finite guard или unsigned distance. Отрицательная длина невозможна при обычных конечных origins, но integer-indefinite нельзя превращать в огромную положительную дальность.

После каждого кандидата перечитывает T10; next не кэшируется до callbacks. Пустая chain возвращает0. Нет cycle cap, snapshot, NULL private/entvars guards или проверки lifetime. Local rank/distance/best сами не записываются в M; callbacks могут менять M/T/list. Look другого observer способен переписать общие intrusive links. Generic relationship100bf7f0 использует Classify callbacks/таблицу и player override; его существующий REVIEW не заменяет повторные вызовы здесь одним cached значением.

## 0x100c2150 — Monster_ComputeAimFromScriptTargetOrEnemyLkp

Возвращает в outVector направление к scripted target либо own enemy с поправкой на LKP; при отсутствии enemy копирует текущий global forward.

ABI ECX=M, stack(outVector*,sourceVector*), RET8, EAX=outVector на всех обычных путях. EBX в native сначала=M, позже temporary enemyHandle/enemyV; Ghidra `unaff_EBX` не является скрытым входным аргументом. Исходный M явно сохранён в local100c215e и восстановлен100c226b для M2f4..2fc. Перед записями out нет NULL/буферной проверки.

Script branch: M34c!=NULL,10017780(&M18c)!=0 и заново прочитанный [M34c]+388==1. Только этот путь использует m_hTargetEnt. Два отдельных100177a0(&M18c) дают private pointers; V первого сохраняется как верхний bbox, V второго — как нижний. Нет privateNULL guard, повторной проверки M34c или serial snapshot после getters. По каждой оси d=f32(f32(f32(firstV.absmax+secondV.absmin)*0.5f)-source). Затем10017e70(&localD,out) нормализует с f32(x²+y²)+z², double sqrt→float32. Ordered zero norm даёт(0,0,1); ненулевой либоNaN использует reciprocal f32(1/norm) и отдельные products. Вызывающая функция игнорирует helper EAX и возвращает исходный out.

Если script gates не прошли:10017780(&M184). При valid edict два новых100177a0(&M184); первый private используется как receiver virtual108(outLocal,source), V второго кэшируется перед callback. Используется возвращённый callback EAX pointer, а не обязательно outLocal. После callback читаются cached enemyV.origin и текущий M.LKP: d[i]=f32(f32(f32(bodyTarget[i]-cachedEnemyV.origin[i])+M.LKP[i])-source[i]). Значения d.y,x,z полностью вычисляются до output stores. Это прицеливание по последнему известному origin плюс body-target offset; не просто направление на текущий enemy.origin, и не предсказание velocity.

Native generic10810012920 принимает два stack DWORD/RET8, source не читает, усредняет результаты virtual100 иfc посредством отдельных0.5 products; player108100129d0 также RET8, использует RNG и view_ofs. Внешний override может прочесть source, вернуть другой buffer либо изменить state. Этот пакет не обещает единый fixed body center всем целям. Getter validity проверяет serial edict, не гарантирует valid private; cached V остаётся старым, даже если callback заменил enemy.pev.

Обычная enemy norm использует f32(dy²+dx²)+dz². Ordered zero даёт out=(+0,+0,1); unequal илиunordered даёт f32(d*f32(1/D)). UCOMISS/LAHF/TEST44/JP специально не отправляет NaN в zero fallback. Записи x,y,z последовательные, все d уже local. Local output может alias source в обычной отдельной source/out модели без изменения уже рассчитанных d; произвольные alias с object/bbox/callback buffers не защищены.

Если10017780(M184)==0, читать один G pointer и копировать rawDWORD G28,G2c,G30 последовательно в out. MakeVectors здесь не вызывается, normalization не выполняется, current own angles не читаются. Это последний общий forward, который мог подготовить другой caller. В этой ветви source не разыменовывается. Функция непосредственно не меняет enemy handle/LKP/angles/state; побочные эффекты callback и shared basis остаются внешними.

## 0x100bcdc0 — Monster_ChangeYawWithIntegerSpeedAndOptionalController

Поворачивает V.angles.y к ideal_yaw с native integer speed и frame scaling; возвращает применённый шаг в x87 ST0, при capability400 дополнительно задаёт bone controller0.

ABI ECX=M, один SIGNED INTEGER DWORD speed, RET4. Native MOVD stackDWORD→XMM1/CVTDQ2PS доказывает int→float32; это не float argument с последующим cast, вопреки Ghidra float param_1. Начальный yaw V54 передаётся cdecl10117420 и результатST0 округляется FSTPfloat32 в localC. После helper перечитать V.ideal_yaw(+ac)=I. Если ordered C==I, returnST0=+0 без записи normalized yaw обратно, без bone controller и без чтения frameTime/speed. NaN equality не проходит.

Иначе delta=f32(I-C), stepLimit=f32(f32(f32(i32(speed))*G.frameTime(+4))*10.0f). При ordered I>C и ordered delta>=180 вычесть360; при I<=C либоunordered выполнить альтернативную проверку ordered delta<=−180 и тогда прибавить360. Значения ±180 включены на этих gates. Коррекция ровно однократная, не while/modulo, delta не ограничивается диапазоном при огромных/необычных I/C.

При ordered delta>0 native MINSS(stepLimit,delta) выбирает шаг; иначе, включаяNaN, XOR signbit stepLimit и MAXSS(negatedLimit,delta). MINSS/MAXSS возвращают ВТОРОЙ operand при равенстве илиunordered: NaN limit и finite delta возвращают delta, NaN delta сохраняется. Это не std::min/std::max с произвольным порядком и не abs(speed); отрицательные speed/frameTime могут дать поворот в неожиданную сторону. Raw mask101a13e0 закреплён в16bytes evidence.

Сохранить step float32, вычислить f32(step+C), передать10117420, затем FSTPfloat32 в свежий V54. Внешняя normalize helper здесь статически закреплена: для ordered a<0 берёт q=CVTTSS2SI(f32(a/−360)), затем float32(i32(wrap32((1−q)*360)))+a; иначе при ordered a>=360 вычитает float32(i32(wrap32(CVTTSS2SI(f32(a/360))*360))). NaN возвращается как есть. В частности a=−360 остаётся−360, а−720 даёт−1080; это буквальная peculiar negative branch оригинала, не обещание канонического [0,360) modulo. При переполнении/Inf сохраняются native conversion и integer wrap; helper не исправляется здесь.

После записи yaw свежий M304&400: если0 вернуть сохранённый step вST0. Иначе delta2=f32(current V.ideal_yaw-current V.angles.y). Ordered delta2>180 →−360; затем отдельная ordered delta2<−180 →+360. В этой второй коррекции границы строгие, NaN не корректируется.1000eb70(M,0,delta2) получает model header через engine GetModelPtr и передаёт lower controller mapper1000f880; возвращённый ST0 явно удаляется FSTP ST0. Финальный ST0 всегда сохранённый step, не остаточная delta2 и не результат controller. Модель/эффект controller не проверялись в runtime.

## 0x100c2760 — Monster_VectorYawOrCurrentYawForZero

Для нулевого входного вектора возвращает текущий yaw монстра; иначе делегирует VecToYaw engine wrapper.

ABI ECX=M, три float32 по значению на stack(x,y,z), RET12 decimal, результатST0. Последовательно проверяет ordered x==0,y==0,z==0, оба знака нуля допустимы. Все три ordered zero →V54 черезFLD, без normalization, engine calls или изменения M. NaN любой проверенной компоненты, nonzeroZ при x=y=0 и любые другие ненулевые значения идут в wrapper1011a930(&stackX).

Wrapper — prologue/epilogue и tail JMP10222f6c, native API slot9 pfnVecToYaw. Передаётся адрес непрерывных трёх stackDWORD, caller снимаетpointer argument, функция затем снимает12 входныхbytes. Она сама не вычисляет atan2, не вызывает MakeVectors и не нормализует returnedST0. Поведение engine для vertical vector,NaN/Inf остаётся внешним. В nonzero ветке входнойECX не используется этим телом; в zero ветке NULL M/V опасны.

## 0x100bdd30 — Monster_SoundVolumeMinusOriginDistance

Вычисляет signed volume звуковой записи минус расстояние от origin монстра, возвращая float32 результат через x87 ST0.

ABI ECX=M, stack soundRecord* R, RET4. R0/4/8 — float32 origin, R10 — SIGNED INTEGER volume. Native MOVD [R+10]/CVTDQ2PS делает int32→float32, а не float→int из ошибочного C. Вычитает current V.origin, norm f32(f32(dy²+dx²)+dz²)→double sqrt→float32. Результат f32(f32(i32(R10))-norm) сохраняетсяfloat32 и загружаетсяFLD.

Нет NULL guard, type mask, expiry, hearing sensitivity, distance cutoff, wall trace или clamp at0. Поэтому отрицательные значения допустимы; это scalar запас радиуса, не фактическая audible playback громкость и не bool. Volume читается после sqrt-path, origin/delta уже вычислены. При обычном положительномvolume иdistance==volume результат0;NaN norm распространяется врезультат. Не меняет soundRecord или M. Полное распределение callers этого отдельного helper не доказано direct-edge absence; sound layout подтверждён pool/senses пакетом, не именами float полей Ghidra.

## 0x100c1a20 — Monster_SelectPrioritizedSoundTypeBit

Возвращает первый установленный type bit в точном порядке1,2,10h,20h,40h; иначе0.

ABI один stackDWORD mask, RET4; ECX input не читается. Полный EAX — ровно одно из0,1,2,10h,20h,40h. Native TEST AL проверяет только перечисленные lowbytebits, порядок short-circuit фиксирован; последний40h собираетсяCMOVNE после исходногоECX=0. Высокиеbits и04h/08h/80h игнорируются, отрицательныйmask не является ошибкой. Все flags одновременно дают1. Состояние/таблицы/звук не изменяются.

Это bit priority helper, не общее выделение младшего бита и не сортировка слышимых событий по distance/volume. Direct callsites100bcbd6 и1004215d закреплены static E8 evidence; первый относится к route-building family, второй к отдельному CFlier schedule consumer. Эти consumers не получают REVIEW автоматически из маленького helper и CFlier разбор ведётся отдельным пакетом.

## 0x100c2650 — Monster_ReadyTargetRouteAndIdleSchedule

Назначает raw goal entity, подготавливает маршрут и переводит монстра в state1 с полученным schedule2; неудача route не отменяет переход.

ABI ECX=M, stack targetPrivate* T, RET4; EAX не оформлен в success bool. Сначала сохранить V, затем M0c=T. T==NULL: AlertMessage severity4 с literal `ReadyMonster()--%s couldn't find target "%s"`, classname и V.target1cc через текущийstringpool; после diagnostic return, прежние goal/state/schedule/route поля не сбрасываются. Таким образомNULL явно очищает raw m_pGoalEnt, не откатывая другие поля.

T!=NULL: M2b8=10h, M2d0=5 если cached V.movetype108==5, иначе3. Затем100bddb0(M) RefreshRoute; полный result0 →Alert severity2 `Can't Create Route!`, но продолжить. Нет serial/RTTI/lifetime проверки T, позиция в этом wrapper не копируется напрямую. Concrete route goal10h очищает route через100c1ab0 и строит до8 waypoint по target.virtualdc chain; эти callback effects и его необычный success приNULLchain уже описаны [route execution](../server-monster-route-execution/contract.md).

Всегда после nonNULLT ветви100c2a70(M,1), который при serial-valid ownEnemy очищает M184 через setter и печатает `Stripped`, затем M224/M228=1. Далее fresh virtual18c(2); конкретно Generic1008ca70, Squad10100d30→base дляtype2. Returned schedule передаётся1000aa50 безNULLguard. ChangeSchedule пишет M230, очищает M234/M22c/M180/M320 и читает schedule+8/+c; NULL callback result небезопасен и даже перед fault уже изменяет M. Current target/route не rollback при schedule/diagnostic effects.

Direct caller100c2450 передаёт результат target resolver, дажеNULL; static scan также фиксирует10115a50. Полный100c2450 уже REVIEW, второйcaller не разобран этим пакетом. Последующая engine movement и выполнениеtask не происходят синхронно этим wrapper. Можно вызвать helper с любой nonNULL private pointer, но это не доказывает корректность такой runtime цели.

## Доказательства и остаточные границы

capture.py сохраняет bounded полный native всех primary, выбранные supports, исходныеC pins, RTTI/vtables, save descriptors, rawFP/strings и API bindings; static .text E8/E9 scan и exact LE32 .rdata/.data references воспроизводимы, но не полныйcallgraph. verify.py независимо сопоставляет PE bytes, descriptor strings, concrete slots, branch/ABI anchors и scans. Replayed capture/write_notes/verify не требует игры.

Общий цикл теперь читается как Look → intrusive visible chain → SelectBestVisibleEnemy → GetEnemy → CheckEnemy/attack dispatcher → aim direction; yaw и ReadyTargetRoute добавляют преобразование направления/переход к маршруту. Семь локальных тел закрыты, остальные concrete overrides, runtime model/body-targets, engine VecToYaw/GetModelPtr, callbacks lifetime/reentrancy, MXCSR/FP exceptions иlibm error helper остаются границами. Из документации не следует полная игровая parity, безопасность malformed input или готовая реализация исходников.
