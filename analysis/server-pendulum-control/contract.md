# CPendulum: управление, затухание, касание и верёвочный callback

Статический разбор исходного server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Семь primary, 19 полных supporting C/native тел; выполнение игры не проводилось. `M=this`, `V=[M+4]`, `G=[10223188]`; `f32` обозначает округление отдельной скалярной SSE-операции, x87 оговорён отдельно. Указанные unordered-ветви предполагают маскированные FP exceptions; COMISS может иначе прервать исполнение. Возвращаемый EAX у void callbacks не объявляется игровым результатом.

RTTI/COL `101f88dc` подтверждает CPendulum vtable `101a407c`, диапазон `[+0,+11c)`; далее начинается строка CPendulum, а не новые слоты. Слоты: `4→10017110`, `8→1000e1f0`, `5c→10010290`, `e0→1000e2a0`, `e4→10012070`, `e8→1000e2e0`, `ec→1000ff10`. Think dispatcher прыгает в ненулевой M78; Use dispatcher вызывает ненулевой M80 с теми же четырьмя аргументами и ECX. Spawn100118a0 записывает M80=PendulumUse и при flag2 M7c=RopeTouch только после nonzero/unordered distance gate. При flag1 заранее назначает Think100014b0 и virtual8(.1); этот Think вызывает virtuale8(M,M,3,+0). Эти локальные связи доказаны; назначение M7c само по себе не доказывает вызов RopeTouch через конкретный virtuale4, который здесь уже переопределён прямым Touch.

Таблица `10211490` содержит восемь native descriptors: m_accel dc/type0, m_distance e0/type0, m_time e4/type15, m_damp e8/type0, m_maxSpeed ec/type0, m_dampSpeed f0/type0, m_center f4/type7, m_start100/type7; count1/flags0. ENTVARS подтверждает velocity20, movedir44, angles50, avelocity5c, absminc4, absmaxd0, ltime100, nextthink104, movetype108, takedamage170, enemy194, spawnflags1a4, dmg1e4, speed1fc. BASE подтверждает parent14/child1c/sibling20, Think78/Touch7c/Use80; enemy — edict field type6, не EHANDLE. Edict20c подтверждён заголовком progdefs и операндами, не выдуманной save-записью.

Поддержка планирования: virtual8 передаёт delay и flag0 в virtual4; concrete10017110 RET8 вычисляет f32(clock+delay), clock=V.ltime при movetype7, иначе G.time. Без parent/child и при flags&20==0 пишет V.nextthink и M58/M5c; иначе пишет M58, вызывает10018090 и100c4880(M,0). Первый helper у pushers временно назначает f32(double(ltime)+1000000.0), копирует в M5c и проходит descendants; второй выставляет M60 bit20, снимает40 и передаёт дальше100c44e0. Внутренность последнего находится за локальной границей. CancelThink10017ad0 всегда очищает M58, а V.nextthink/M5c только при отсутствии parent и child; M78 не очищает.

SetAvelocity100c4b90 принимает `(M,x,y,z)` cdecl, добавляет parent.avelocity к входу при parent, затем перед записью собственных V5c..64 проходит детей100c4c90. Для каждого уровня максимум100 siblings; descendant depth budget100 уменьшается на1 между уровнями. Guard budget<=0 либо отсутствие parent выводит Alert4 и возвращает. Новый descendant vector = вход + f32(child.oldAvelocity−parent.oldAvelocity); потомки обрабатываются перед записью текущего. Поэтому переданный нулевой вектор не означает нулевую world angular velocity. Глобальный вектор10222f34..3c расположен в mutable .data virtual tail (offset73524 при rawsize64512): начальный zero-fill не позволяет считать его всегда неизменным нулём.

SetAngles100c48e0 cdecl передаёт `(M,x,y,z,1)` в100c4920. Последний пишет V.angles, при parent пересчитывает M30..38 относительно parent.angles, затем рекурсивно обновляет children без локального лимита этой цепочки. При одинаковых ordered avelocity child/parent использует child localAngles+новый angle, иначе child.oldAngles+исходный delta. Перед записью возможны CVarGetFloat("sohl_mwdebug")/Alert1 при длине delta>double.01 и cvar!=ordered0; длина округляется float32 после sqrt, затем обратно double для сравнения. Все callbacks и перечитывания сохранены; helper не сводится к одной записи углов.

## 0x10010990 — CPendulum_PendulumUse

Переключает маятник между запуском, немедленной остановкой и возвратом к исходному углу, сохраняя исходные signed delay и порядок callbacks.

Полное тело `[10010990,10010ac2)`, thiscall ECX=M, RET16. Из четырёх DWORD `(activator,caller,useType,value)` читается только третий; никаких локальных NULL/validity guards M/V нет. Сначала ShouldToggle10018350(useType) вызывает virtual5c даже для types2/3. Types2/3 допускаются всегда; state0/3 отклоняет type0, state1/2 отклоняет type1, другие unsigned states допускаются. Native switch1001838c и CPendulum.GetState10010290 закреплены raw. Reject заканчивается без локальных writes, но уже после виртуального getter.

После разрешения заново читает V и speed1fc. UCOMISS/LAHF/TEST44/JNP выбирает запуск только для ordered ±0; NaN попадает в движущийся путь. Если moving и spawnflags&10: AxisDelta10101dc0(flags,&V.angles,&M.start) возвращает ST0; он использует low byte flags:40→z, иначе80→x, иначеy, вычитает start из current посредством FLD/FSUB. Возврат FSTP32 сохраняется поверх stack useType. Затем fresh V, текущая M.maxSpeed и movedir дают три отдельные f32(movedir*maxSpeed); cdecl SetAvelocity(M,vector). После helper M.maxSpeed перечитывается, delay=DIVSS(savedDelta,newMaxSpeed), вызывается virtual8(delay), и лишь затем M78=StopThink10011d00. Нет abs(delta), нулевого denominator guard, clamp отрицательного времени или нормализации угла.

Moving без flag10: пишет V.speed=+0, вызывает CancelThink, затем SetAvelocity с тремя заново считанными компонентами mutable global10222f34..3c. M78 локально не меняется. При ordered speed0: virtual8(float bits3dcccccd), затем M78=SwingThink10011d80, M.time=G.time (свежий global pointer), M.dampSpeed=текущая M.maxSpeed. В этой ветке speed не инициализируется; фактическое изменение произойдёт при Think. Расписание использует ltime для обычного movetype7, не обязательно G.time, записанный отдельно в m_time.

Export ordinal219/name-index217 подтверждён EAT; прямых aligned E8/E9 входов в .text нет, что не исключает callback dispatch. Spawn пишет M80 и Use dispatcher1000e2e0 сохраняет ECX/четыре аргумента; auto-use100014b0 вызывает virtuale8 с type3. Дальнейшие persistence/factory/KeyValue тела не получают REVIEW от этой карточки.

## 0x10010f00 — CPendulum_RopeTouch

Для подходящего получателя сохраняет edict как enemy маятника, копирует глобальный вектор в его скорость и устанавливает movetype0; локального отпускания верёвки здесь нет.

Полное тело `[10010f00,10010f79)`, thiscall ECX=M, один other на стеке, RET4. other разыменовывается без NULL guard; cachedOtherV=[other+4] берётся ДО other.virtuald0(). При EAX0 вызывает AlertMessage(slot61, address1022303c) с level1 и строкой101a41d8 `Not a client\n`, затем выходит. Concrete CBasePlayer vtable101a4da8/COL101f8a7c slotd0→100135b0 возвращает1; CPendulum slotd0→1000db80 возвращает0. Для иных derived классов семантика зависит от их виртуального ответа.

При ненулевом ответе берёт freshOwnV=[M+4] и сравнивает cachedOtherV.edict20c с freshOwnV.enemy194. Equality даёт выход без writes. Иначе перечитывает [other+4] только для нового edict и пишет его в freshOwnV.enemy; velocity20/24/28 и movetype108 записывает именно в ранее кэшированный otherV. Velocity копируется из mutable global10222f34..3c посредством MOVQ плюс DWORD, а не конструируется буквальными нулями; movetype получает DWORD0. Ни собственный speed, ни think/timers, ни позиция игрока не меняются.

Export ordinal254/name-index252 и Spawn callback assignment M7c=10010f00 при spawnflags&2 доказаны. Отдельно concrete virtuale4 ведёт в10012070, а не в базовый M7c-dispatcher: фактический путь вызова сохранённого RopeTouch от engine здесь не доказан. Не объявлять весь rope/climbing режим восстановленным, не добавлять автоматическое отпускание, перенос игрока или swing input без отдельного свидетельства.

## 0x10011d00 — CPendulum_StopThink

Возвращает углы к сохранённому start, сбрасывает speed и отменяет расписание через исходные helpers.

Полное тело `[10011d00,10011d75)`, ECX=M, без stack arguments, bare RET. Сначала копирует M.start100/104/108 по значению в cdecl SetAngles100c48e0(M,vector). Затем перечитывает V=[M+4], пишет V.speed1fc=+0, вызывает CancelThink10017ad0, считывает global10222f34/38/3c и передаёт в SetAvelocity100c4b90. Callback SetAngles может пройти descendants и debug callbacks; V, использованный для speed write, не кэшируется перед ним.

Нет локального обнуления M78, m_time, dampSpeed, enemy или velocity игрока, и нет самостоятельного удаления сущности. CancelThink сохраняет nextthink при parent/child по своему контракту; SetAvelocity учитывает parent. Поэтому эта функция не равна универсальному «обнулить все движения». PendulumUse назначает её после scheduling signed delta/maxSpeed; EAT ordinal298/name-index296 подтверждает имя StopThink, aligned direct calls/jumps отсутствуют.

## 0x10011d80 — CPendulum_SwingThink

Обновляет speed фиксированным шагом 0,1, передаёт угловую скорость, планирует следующий Think и затем применяет затухание в исходном порядке.

Полное тело `[10011d80,10011f6f)`, ECX=M, без stack arguments, bare RET. В начале кэширует адрес M.centerf4 в EDI, AxisDelta(flags,&V.angles,center)→x87 ST0→FSTP32 local. Только ordered delta>0 И ordered accel>0 дают speed=f32(oldSpeed−f32(accel*dt)); обе COMISS/JBE направляют equality/unordered в альтернативу speed=f32(f32(accel*dt)+oldSpeed). dt — float bits3dcccccd, примерно0.10000000149, не elapsed time; M.timee4 не читается. Поле accel в альтернативе перечитывается, V и speed также считываются по native пути.

После записи speed свежие V/maxSpeed/speed ограничиваются последовательно: если ordered speed>maxSpeed, записать maxSpeed; иначе XORPS sign-mask101a13e0 создаёт -maxSpeed и только ordered -maxSpeed>speed записывает его. Unordered ничего не меняет; negative maxSpeed не исправляется. Это не библиотечный clamp. Затем fresh V, f32(movedir*speed) по трём компонентам→SetAvelocity; после helper virtual8(dt), чтение damp и запись M78=SwingThink, затем gate damp. UCOMISS/LAHF разрешает damping для любого значения кроме ordered ±0, включая NaN.

Damping: old=M.dampSpeed; new=f32(old−f32(f32(old*damp)*dt)); сохранить M.dampSpeed. new расширяется в double и сравнивается COMISD(30.0,new)/JBE. Только ordered new<30.0 останавливает: прочитать текущие три компонента по ранее кэшированному адресу center, SetAngles(M,center), fresh V.speed=+0, AlertMessage1 со строкой101a41b8 `**CANCELLING pendulum think!\n`, CancelThink, SetAvelocity(global vector), return. Scheduling и M78=SwingThink уже произошли до этой отмены.

В остальных случаях (new>=30 либо unordered) свежая V.speed ограничивается тем же последовательным алгоритмом до ±new. Angular velocity после этого ограничения в текущем вызове НЕ пересчитывается: SetAvelocity был раньше. Отсутствуют catch-up по прошедшим ticks, пропуск damage logic по time, абсолютное значение damp/maxSpeed и принудительный snap при NaN. EAT ordinal315/name-index313; callback назначения в Spawn/Use/Think отражены в raw native, а не в lexical-only call graph.

## 0x10010290 — CPendulum_GetStateFromSpeed

Возвращает состояние2 при speed!=ordered0, иначе0; это числовое состояние ShouldToggle, а не булево значение1.

Полное тело `[10010290,100102b3)`, ECX=M, no stack args, bare RET, результат EAX. Загружает V=[M+4], V.speed1fc и сравнивает с raw float+0 по101a1370 посредством UCOMISS. LAHF/TEST44/CMOVP выбирает2 для ненулевого и unordered значения; ordered +0 и -0 дают0. Нет writes объекту, callbacks или проверки pending Think. Поэтому сразу после запуска Use состояние ещё может быть0 до первого SwingThink, а отменённый Think callback сам по себе ничего не говорит о GetState.

RTTI подтверждает concrete CPendulum virtual5c и dataref101a40d8→10010290. ShouldToggle всегда вызывает этот virtual перед анализом useType; при state0 запрос use0 отклоняется, при state2 запрос use1 отклоняется, use2/3 разрешаются. Ни собственный export, ни aligned direct E8/E9 входы не найдены в ограниченном сканировании; indirect virtual dispatch доказан таблицей и helper native.

## 0x1000ff10 — CPendulum_BlockedRecordTime

При Blocked записывает текущее global time в m_time, без изменения скорости, направления или расписания.

Полное тело `[1000ff10,1000ff20)`: ECX=M, один stack DWORD other не читается, RET4, хотя Ghidra показывает void(void). Читает указатель G из10223188, DWORD G+0 и пишет его в M.e4. Это побитная копия float time, не целочисленная конверсия. EAX после возврата содержит скопированные bits, но void callback не объявляется возвращающим игровое значение.

Native descriptor102114b0 связывает M.e4 с m_time/type15, concrete CPendulum virtualec/dataref101a4168 связывает тело с Blocked. Ни TakeDamage, ни bounce/reverse, ни scheduling, ни собственных guards нет. SwingThink10011d80 это поле не читает и использует фиксированный dt; запись здесь не доказывает расчёт elapsed времени или остановку при препятствии. Полный поиск всех потребителей m_time за пределами выбранной семьи остаётся отдельной задачей.

## 0x10012070 — CPendulum_TouchDamageAndVelocity

Наносит урон, зависящий от speed и dmg, затем перезаписывает скорость получателя направлением от центра маятника; native исправляет ошибки восстановления переменных Ghidra.

Полное тело `[10012070,100121d6)`, thiscall ECX=M, other на стеке, RET4. В начале обнуляет stack SIMD vector. Берёт ownV=[M+4], dmg=ownV1e4; COMISS(+0,dmg)/JAE выходит для ordered dmg<=0. NaN проходит этот guard при masked exceptions, в отличие от C `0<dmg`. Только затем разыменовывает other без NULL guard и кэширует otherV=[other+4] в ESI. UCOMISS(otherV.takedamage170,+0)/LAHF/TEST44 отбрасывает ordered ±0, допускает nonzero и unordered.

Magnitude: сначала float32 product=speed*dmg, затем расширение в double, multiplication на double0.01 по101a46f0, затем сужение в float32. COMISS(+0,magnitude)/JBE пропускает sign flip при magnitude>=0 либо unordered; только ordered negative XORPS меняет sign bit. Следовательно -0 не превращается в +0. Сохранённый magnitude лежит stack+14; other.virtual64 вызывается с `(ownV,ownV,magnitude,1)` и ECX=other. Возврат TakeDamage игнорируется. Нет локального cooldown, предварительной проверки deadflag или ограничения результата по HP.

После callback freshOwnV=[M+4] передаётся в10012420(out*,freshOwnV), который возвращает out* в EAX, хотя Ghidra объявляет void. Центр по каждой компоненте=f32(f32(absmax+absmin)*.5f). OtherV остаётся кэшированным до TakeDamage. Направление=otherV.origin−center (каждый SUBSS); квадрат нормы именно f32(f32(dy²+dx²)+dz²). Расширение в double, UCOMISD(0,sum)/JA вызывает1016be90 только при ordered negative, иначе SQRTSD; результат сужается в float32. Внутренность CRT sqrt fallback здесь не восстановлена, граница явно сохранена.

Для ordered длины0 выбирается направление `(0,0,1)`: X/Y из исходного stack zero vector, Z из float1 по101a1390. Nonzero/unordered длина идёт в float32 reciprocal1/length и умножения на dx/dy/dz. Затем каждая компонента умножается на сохранённый stack+14 magnitude и записывается в cachedOtherV.velocity20/24/28. Это замена старой скорости после damage callback, без повторного validity/takedamage/deadflag guard. Ghidra `unaff_ESI` и неинициализированный fStack_30 не отражают native: ESI содержит otherV, множитель берётся из явной stack+14, zero fallback определён. Данная функция не использует SetAvelocity и не переносит углы маятника на игрока.

Concrete CPendulum virtuale4/dataref101a4160 доказаны; Touch не читает M7c и не перенаправляет в RopeTouch. Поэтому damage callback и сохранённый rope callback — разные локальные пути, их нельзя автоматически объединять. Save/Restore, KeyValue, factory/export lifecycle маятника и реальный внешний путь rope dispatch остаются за семью новыми primary. Весь пакет — документированный статический контракт, не игровая реализация.
