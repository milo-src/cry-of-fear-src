# CMomentaryRotButton: полный локальный lifecycle и движение

Pass30: 15 новых REVIEW в сохранённом корпусе server hl.dll. Static-only: оригинальный SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, полные saved C/native диапазоны всех primary, PE RTTI/vtable/exports/save tables; DLL/игра не запускалась. Baseline pass29: 2104 REVIEW / 6551 pending. Это контракты для последующего восстановления, не исходники original SDK и не runtime тест.

B=this, E=B.pev(+4), S=global stringBase; адреса, offsets и masks hex, float literals decimal. `f32`/float32 означает native single-precision операцию. Описания NaN относятся к ветвлению при masked FP exceptions; native FP environment не подменяется предполагаемым C++ поведением. Общий vector10222f34..3c — изменяемая память, не доказанная zero-константа. Source/target callbacks не предполагаются чистыми.

Native MOMENTARY_BUTTON10211580: int32 lastUsed+180, direction+184, sounds+1a4; float returnSpeed+188; vectors start+18c/end+198, count1 flags0. TOGGLE связывает distance+108 и master+17c, DELAY — activator EHANDLE+e4, BASE — nextThink+58/pevNextThink+5c/think+78, ENTVARS — angles+50, avelocity+5c, ideal_yaw+ac, ltime+100. Эти object и pev offsets нельзя смешивать. Не следует объединять аналогичные поля CBaseButton и CMomentaryRotButton.

Scheduler support: relative +8→1000e1f0→10017110 использует ltime при movetype7, иначе globalTime; при parent/linked/flags20h задействует manager путь. Absolute +10→1000d3b0→100171b0 передаёт готовый deadline; он не прибавляет time снова. Cancel10017ad0 не очищает engine nextthink для parent/linked. Данные и аргументы сохранены в support C/native, external manager/engine execution не объявлен полностью восстановленным.

## 0x100127c0 — CMomentaryRotButton_Factory

Один stack argument entvars*, cdecl/RET, полный EAX возвращает объект. При NULL entvars вызывает CreateEntity через10222f9c; ненулевой edict превращает в entvars=edict+80h. Затем E.edict(+20c) и edict.private(+7c): если оба ненулевые, возвращает private pointer как есть без проверки класса, замены vtable/pev и без Spawn.

Иначе PvAllocEntPrivateData через10223044(edict,1a8h). Успешный результат получает vtable101a5a6c и object+4=E, другие поля не инициализируются. Native RTTI связывает таблицу с CMomentaryRotButton; slot+2c Spawn151d0, +34 KeyValue13c40, +38/+3c Save14a60/Restore147f0, +40 Caps13fb0, +e8 Use164b0. Export momentary_rot_button167b0 — пятибайтовый JMP сюда. Короткие адреса в этой фразе имеют префикс100.

NULL CreateEntity оставляет E=NULL и ведёт к чтению [NULL+20c]; NULL allocation следует XOR EAX,EAX и запись [EAX+4]. Безопасный отказ не реализован этим телом. Обнуление private memory, принадлежность существующего объекта и engine lifecycle остаются внешними условиями; статические опасные пути не означают, что падение наблюдалось.

## 0x10013c40 — CMomentaryRotButton_KeyValue

ECX=B, один kv* stack argument, RET4. Три точных регистрозависимых byte-string сравнения до NUL: returnspeed → narrow atof wrapper1016f5ec, результат ST0 сужается FSTP float32 в B+188; sounds → atoi1016b55e, полный EAX в B+1a4; axes → vector parser1011a6c0(E.movedir+44,kv.value). Каждый распознанный ключ ставит kv.handled(+c)=1. Неизвестный передаёт тот же kv* в10102480 CBaseToggle с исходным this; собственное обнуление handled отсутствует.

Имена m_returnSpeed/m_sounds и типы float/int32 подтверждены шестью native descriptors10211580. Ghidra wchar_t для atof — неверный тип: native wrapper передаёт byte-string в CRT. Vector parser копирует строку в локальные128 байтов без проверки длины, разбирает максимум3 числа, сканируя ASCII space; недостающие компоненты пишет нулём. Сам KeyValue не проверяет NULL, размер строки, диапазон, NaN, знак returnSpeed и не нормализует axes. Полная CRT грамматика/locale/ошибки — отдельная граница; доказательство byte-parser также сохранено в server-save-dispatch и server-button-variants.

## 0x10013fb0 — CMomentaryRotButton_ObjectCaps

ECX=B, без stack arguments, RET с полным EAX. Если B.parent+14 ненулевой, вызывает parent.virtual+40 с ECX=parent и игнорирует результат. После callback перечитывает B.pev и младший BYTE E.spawnflags; формула ((~flags)&1)<<4 даёт16 decimal или0. SDK FCAP_CONTINUOUS_USE=16 подтверждает имя маски, native формула не зависит от SDK layout.

Нет OR родительских caps, distance/locked/health проверки или serial validation parent. Callback может изменить B.pev/flags до повторного чтения; нельзя вычислять результат по флагу, сохранённому до callback. Это capability query, а не установка use callback.

## 0x10013fe0 — CMomentaryRotButton_Off

ECX=B, RET; decorated export Off подтверждает имя. Копирует mutable shared Vector10222f34..3c в E.avelocity+5c..64, затем DWORD B.m_lastUsed+180=0. Это копирование global, не доказанное literal zero. Если текущий BYTE E.spawnflags&10h и ordered B.returnSpeed>0, сначала B.think+78=10014870 Return, затем virtual+8(0.1f), затем DWORD B.direction+184=-1. Порядок callback до последней записи direction сохранён.

При отсутствии flag10h, неположительной скорости либо NaN (masked FP exceptions) только очищает think=0 после первых записей. Этот путь не вызывает DisableThink10017ad0 и не очищает nextthink поля; direction/angles не меняет. Не отправляет final target value и не воспроизводит звук. Внешнее engine исполнение запланированного callback не проверено.

## 0x10014060 — CMomentaryRotButton_PlayMovementSound

ECX=B, RET без stack arguments. Читает E.edict, E.noise string_t и stringBase, затем cdecl100fc9f0(edict,2,path,1.0f,0.8f,0,100 decimal). Не проверяет noise==0, owner/lastUsed, master или player; нулевой offset даёт stringBase+0. UpdateSelf вызывает этот helper только при локальном first-use условии, но это ограничение caller, а не данного тела.

Сам sound wrapper имеет sentence/global attenuation поведение, разобранное ранее; перечисленные volume/attenuation — переданные значения, не гарантия фактической громкости backend. Возвращаемый EAX после void-подобного helper не сформирован как status. Нет собственной записи состояния кнопки.

## 0x100147f0 — CMomentaryRotButton_Restore

ECX=B, один restoreContext* stack argument, RET4. Вызывает10102890(B,context). Если полный EAX=0, выходит с этим значением без собственного reader. Иначе ECX=context, reader10117010("CMomentaryRotButton",B,10211580,6 decimal), возвращает полный EAX reader без преобразования; Ghidra void не отражает ABI.

Собственная таблица: m_lastUsed180 type10 int32; m_direction184 type10; m_returnSpeed188 type0 float; m_start18c и m_end198 type7 vector; m_sounds1a4 type10. Все count1 flags0, vector type7 читает три float-компоненты по core serializer. CBaseToggle отдельно сохраняет distance/master и базовые поля. Нет local defaults, нормализации, планирования, Spawn либо rollback: reader может частично изменить объект до отказа. Engine persistence за границей локальной функции.

## 0x10014870 — CMomentaryRotButton_Return

ECX=B, RET; decorated export Return. AxisDelta10101dc0(E.spawnflags,&E.angles,&B.start) выбирает Z при flag40h, иначе X при80h, иначе Y. Это одно x87 вычитание, не dot product с movedir и не angle normalization. ST0 округляется FSTP до float32, затем DIVSS на B.moveDistance+108. Деление не защищено от0/NaN, доля не ограничивается диапазоном0..1.

Сохранённая доля f передаётся UpdateAllButtons10015c00(B,f,0). После всех внешних callbacks использует прежний f, а не заново вычисленную позицию; только ordered f>0 вызывает UpdateTarget10015ee0(B,f). f==0, отрицательный и NaN не отправляют финальный output0 этим телом. Синхронизация вызывается даже для этих значений. Изменяемый target и связанные entities могут влиять на обход; полный engine behavior вне этого локального контракта.

## 0x10014a60 — CMomentaryRotButton_Save

ECX=B, один saveContext* stack argument, RET4. Сначала10102b20(B,context), EAX0 прекращает собственную запись. На успехе перечитывает pev и stringBase. Если E.targetname+1d0 ненулевой, diagnosticName=S+targetname, иначе S+classname. ECX=context, writer1011adc0(diagnosticName,"CMomentaryRotButton",B,10211580,6), полный EAX возвращается без проверки.

Постоянное имя wire-блока CMomentaryRotButton не заменяется targetname. Типы/offsets/count таблицы совпадают с Restore; ENTVARS и base/toggle поля идут отдельной цепью. Core writer1011adc0 способен возвращать1 после некоторых предупреждений/overflow, поэтому EAX1 здесь не доказывает полную запись файла. Нет собственного state reset, custom version conversion либо transactional rollback.

## 0x100151d0 — CMomentaryRotButton_Spawn

ECX=B, RET. Сначала AxisDir10101e00(E): если все movedir компоненты ordered равны shared Vector10222f34..3c, выбирает literal Z=(0,0,1) при flag40h, иначе X=(1,0,0) при80h, иначе Y=(0,1,0); другой/NaN movedir сохраняет. Ordered E.speed==0 (включая -0) получает100.0f; NaN/ненулевая скорость не заменяются.

Пусть d=B.moveDistance+108, a=E.angles, v=E.movedir. При ordered d<0: start=float32(a+v*d) покомпонентно, end=a, direction=1, distance меняется XOR sign-bit на -d. Во всех остальных случаях, включая NaN и ±0: start=a, end=float32(a+v*d), direction=-1; distance сохраняется. Native COMISS 0,d / JBE ведёт NaN во вторую ветку при masked exceptions, поэтому обычное C if(0<=d) из декомпилятора нельзя воспроизводить буквально. Нет нормализации оси, clamp или parent-relative поправки.

Пишет E.solid=(spawnflags&1)<<2, то есть4 при flag1 и0 без него; затем E.movetype=7, SetOrigin10119fe0(B,&E.origin), engine SetModel(E.edict,S+E.model). Потом полный DWORD B.sounds → selector10012df0 → PrecacheSound10116a30 → AllocString10223054; offset пишет в E.noise. В конце DWORD B.lastUsed=0. Pev перечитывается после callbacks. Не вызывает virtual Precache, не инициализирует returnSpeed/master/activator/think, не задаёт новое здоровье и не отправляет targets. Factory vtable+d0=1000db80 возвращает0, поэтому player-only запись внутри SetOrigin wrapper не принадлежит точному классу.

## 0x10015c00 — CMomentaryRotButton_UpdateAllButtons

ECX=source B, stack(float f,int mode), RET8. С previous=NULL циклически вызывает101184e0(previous,S+source.pev.target). Этот helper ищет по полю "target", а не targetname: синхронизируются кнопки, ссылающиеся на одинаковый выход. Собственный target==0 здесь не отсекается; возможен поиск пустого значения. Source.pev/target/stringBase перечитываются перед каждым запросом. Собственная кнопка не исключается явно и может оказаться в результатах.

NULL returned object, NULL его pev.edict или нулевой EntOffsetOfPEntity(edict) через slot70=10223060 немедленно завершают весь цикл. Slot70 не является IndexOfEdict. Внутренний resolver10118480 обходит результаты FindEntityByString и пропускает ненулевые edicts без private data; сам UpdateAll повторяет edict/offset gate. При точном classname "momentary_rot_button" вызывает direct10015cc0(found,f), если mode!=0, иначе10015e30(found,f). Другие классы пропускает и продолжает поиск.

Нет virtual dispatch для этих двух callbacks, RTTI/cast проверки, serial/lifetime protection, проверки master у каждой цели либо cap количества итераций. f не пересчитывается по собственным углам найденной кнопки. Callback может менять source target, peers или мир; конечный runtime список и отсутствие циклического изменения результатов статикой не гарантируются.

## 0x10015cc0 — CMomentaryRotButton_UpdateSelf

ECX=B, stack(float f), RET4. Сохраняет first=(DWORD lastUsed==0); только в этом случае выполняет 32-bit NEG direction (включая wrap INT_MIN). Ставит lastUsed=1 и безусловно вызывает virtual+8(0.1f), затем заново читает direction. Если signed direction>0 и ordered f>=1, копирует shared vector в E.avelocity и B.end в E.angles; если direction<0 и ordered f<=0, копирует shared vector и B.start. Обе endpoint ветви сразу выходят: первая schedule уже сделана, lastUsed уже1, но sound/Off assignment и второй schedule пропущены. direction==0 и NaN f не дают endpoint ветку.

В оставшейся ветви first вызывает PlayMovementSound10014060. Далее читает N=B.nextThink+58 и L=E.ltime+100. Если ordered L>N, повторяет relative virtual+8(0.1f). Иначе, включая unordered comparison, передаёт absolute virtual+10(float32(double(N)+0.1double)); это не равнозначно float32(N+0.1f). Для точного vtable +8→1000e1f0→+4(10017110), +10→1000d3b0→+c(100171b0). Scheduler parent/linked branches сохранены отдельно; нельзя всегда подставлять globalTime.

После второго scheduling callback заново читает signed direction и E.speed, преобразует direction CVTDQ2PS в float32, вычисляет k=float32(direction*speed), затем E.avelocity=float32(movedir*k) покомпонентно. Последняя запись B.think=10013fe0 Off. Нет clamp скорости/доли, проверки master/health и назначения activator. Off назначается после callbacks, а не перед первым schedule; при endpoint return прежний think остаётся. Mutable shared vector не заменяется literal zero в описании.

## 0x10015e30 — CMomentaryRotButton_UpdateSelfReturn

ECX=B, stack(float f), RET4. При ordered f<=0 копирует shared Vector10222f34..3c в E.avelocity и B.start в E.angles, затем DisableThink10017ad0(B), затем think=0. Helper всегда очищает B.nextThink+58; только при parent+14==NULL и linked+1c==NULL также очищает E.nextthink+104 и B.pevNextThink+5c. В связанном состоянии эти два поля здесь не обещаны нулевыми.

При f>0 либо NaN (COMISS 0,f; JB) читает returnSpeed, XOR sign-bit даёт -returnSpeed, умножает movedir на это float32 значение, пишет avelocity и вызывает relative virtual+8(0.1f). Не назначает Return либо Off — существующий think сохраняется. Не проверяет sign/zero скорости, lastUsed/direction, master, endpoints другого объекта или caller mode. Значение f задаёт только выбор ветви; скорость не масштабируется самой долей.

## 0x10015ee0 — CMomentaryRotButton_UpdateTarget

ECX=source B, один float value на стеке, RET4; saved C теряет аргумент. Нулевой source.pev.target сразу завершает. Иначе resolver10118590(NULL,S+target) и цикл по returned objects. Каждому target T вызывает T.virtual+e8(activator=B,caller=B,useType=2,value). Все четыре аргумента видны в native. Не player activator, не toggle3 и не FireTargets helper.

После callback перечитывает source.pev/target и stringBase, затем10118590(previous,S+target); target не считается неизменным. Лишь initial target==0 проверен явно, дальнейший изменённый0 передаётся resolver как S+0. Нет classname/serial/lifetime проверки, clamp value, самостоятельной задержки, master gate или branch по результату Use. Resolver поддерживает собственные special-name semantics; полнота и безопасность изменяемого runtime набора остаются внешними.

## 0x100164b0 — CMomentaryRotButton_Use

ECX=B, четыре Use stack arguments, RET10h; ни activator, ни caller, ни useType/value не читаются. Сначала IsLocked10102320(B): разрешение master10119060(B.master+17c,HandleGet(B.activator+e4)); incoming activator не присваивается в handle. Ненулевой IsLocked даёт немедленный выход без движения/output. HandleGet проверяет edict serial через10017ba0; другие side effects resolver относятся к его контракту.

При разрешении AxisDelta10101dc0(flags,&E.angles,&B.start) выбирает одну ось по40h/80h, возвращает ST0; FSTP float32 затем DIVSS на distance. Долю пишет в E.ideal_yaw+ac (имя доказано ENTVARS), снова читает этот offset из актуального pev и вызывает UpdateAllButtons(B,f,1). Нет защиты distance0/NaN и clamp0..1; это временное хранение доли в поле yaw, а не вычисление ориентации игрока.

После синхронизации перечитывает E и N=B.nextThink, вычисляет dt=float32(N-E.ltime). Локальный predictedAngles=float32(E.angles+E.avelocity*dt) покомпонентно с отдельными MULSS/ADDSS. Повторный AxisDelta по актуальным flags и B.start, FSTP float32 и деление на актуальную distance дают predictedFraction. Её безусловно передаёт UpdateTarget10015ee0(B,predictedFraction), даже при0/отрицательной/NaN. Этот output не равен обязательно ранее записанному ideal_yaw; callbacks UpdateAll могли менять скорость, направление, angles, start и think. Нет собственной записи handle/think, newUse gating либо использования входного value.

## 0x100167b0 — momentary_rot_button_Export

PE export directory связывает имя momentary_rot_button с100167b0. Полное native тело — JMP100127c0, ровно5 байтов; один entvars* аргумент и полный EAX унаследованы от фабрики. Сохранённый Ghidra C разворачивает callee, но в native нет второй allocation/Spawn реализации. Доставка экспорта engine на конкретной карте не наблюдалась.

## Связи и оставшиеся границы

Use → UpdateAllButtons(mode1) → UpdateSelf → Off → Return → UpdateAllButtons(mode0) → UpdateSelfReturn. Use посылает предсказанный output, Return — сохранённую текущую долю только при f>0. Peer synchronization ищет **target**, output dispatch — resolver по **targetname/special name**; это разные множества и разные helpers. Первый вызов UpdateSelf разворачивает direction, а Off сбрасывает lastUsed; очередной ввод после паузы может поменять направление.

Все 15 перечисленных локальных тел разобраны целиком. Внешние engine collision/motion, реальное исполнение scheduler, mutable shared vector initialization, lifetime/reentrant mutations карты, deep CRT parsing/errors и все downstream targets остаются отдельными зависимостями. Baseline pending blocks, hashed C/ranges/raw fields и ограниченные lexical/LE32 references в evidence не доказывают полный call graph. Общие контракты: [toggle persistence](../server-toggle-persistence/contract.md), [serializer](../server-serializer/contract.md), [targets](../server-targets/contract.md), [button variants](../server-button-variants/contract.md), [handles](../server-handles/contract.md).
