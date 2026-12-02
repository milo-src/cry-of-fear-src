# Двойное оружие: правая рука, маршрутизация атак и сообщения

Pass127. Семь новых REVIEW по полным native/C телам. Оригинальный server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Только статический анализ; игра, ресурсы и реализация не менялись. Все новые имена функций ниже аналитические: исходные символы сохранённого C — FUN_*. Фабрика связывает CDualWeapon vtable101ad704; slots158/1a4/1a8 указывают10032e70/10034480/10035800. Runtime cadence, client rendering, отдельные реализации оружейных атак не выводятся из наличия этих маршрутов.

R — объект правой руки (в проверенном launcher используется global102118c0), W — CDualWeapon, P — player, V=[P+4], G=*10223188. Смещения/адреса hex, числа decimal. P252c=active item, P5d0=flashlight flags, P5dc/5e0=left/right ammo, P1e70/1e74=left/right IDs, P624=dual model string_t подтверждены прежними native descriptors; неопознанные поля не переименованы по догадке.

## 0x10038fc0 — DualWeaponRight_UpdateFrame

Обновляет owner, условно сбрасывает модель правой руки, исполняет отложенное событие, останавливает loop sound и выбирает idle-анимацию.

ABI ECX=R, один stack P, RET4. Входной P сохраняется и в EDI на весь вызов, и в R+e8. Сначала: P!=NULL, P.active!=NULL, active.id168!=15 и R128!=0 →10038f40(R,P,0). Этот helper обнуляет только R128/P624 и посылает model reset; собственные stores не отменяют R118 deferred event, не сбрасывают R11c, R10c или R110. После него frame продолжается. Если active отсутствует, model reset здесь пропускается. NULL P не означает безопасный whole-frame return: последующие ветки могут его разыменовать.

Deferred gate10038ff8: signed R118>0 и strict ordered now>R11c (COMISS/JBE; equality и unordered пропуск). Потом code-1, unsigned bound<=10 и switch table1003937c. Code>11 при достигнутом deadline идёт прямо в очистку R118; code<=0 не очищается этой веткой. Cases1/2/3/4/5/6/7/10 берут fresh R.e8 и вызывают player hit напрямую, без NULL guard wrapper и без проверки alive/active weapon/stamina. Таблица:1→100e7af0 Punch;2→100e87d0 Switchblade;3→100e80b0 Switchblade2;4→100e8440 Switchblade3;5→100e77c0 NightStick;6→100e7140 NightStick2;7→100e7490 NightStick3;10→100e6e90 Branch. Имена melee подтверждаются сохранёнными target labels; полный NightStick contract — server-nightstick-hit, остальные targets не закрываются этим dispatch-разбором.

Case8: P=current R.e8. Если P1f14==0, установить bit0 P5d0, если ещё не стоит; после store заново прочитать R.e8. Затем очистить bit1, если стоит, и после store снова прочитать R.e8. Если P1f14!=0, обе операции flags пропускаются. В любом случае P1e98=1. Case9: независимо от P1f14 условно очистить bit0, затем bit1, сохраняя остальные bits, с такими же owner reload; затем P1e98=0. Нет локального сообщения света, sound или расхода battery в этих ветках. Значение1f14 здесь только gate, не придуманное имя режима.

Case11: current R.e8 nonNULL → active P252c nonNULL → active.id168==15 → factory1002f180(active.pev) → при nonNULL EAX вызвать10036620 (CDualWeapon::VP70Shoot). Factory не является обычным cast и при отсутствующем private может попытаться allocation. Полная баллистика/серия VP70 остаётся отдельной задачей. После ЛЮБОГО достигнутого case, в том числе неудачного case11 или code>11, R118=0 at10039175. Очистка после callbacks может затереть новый code, поставленный callback; R11c не обновляется. Повторного dispatch в том же вызове нет.

Loop sound gate: если BYTE R10c!=0 и (у исходного входного P V.buttons184 нет bit0 ИЛИ R110!=0 ИЛИ current R.e8.virtualbc()==0), записать BYTE R10c=0. Условия short-circuit именно в этом порядке; alive callback не вызывается, если уже сработали button/state причины. EDI сохраняет исходного P, тогда как virtualbc получает свежий R.e8; при callback mutation это не обязательно один объект. Только затем, если string_t R104!=0, emitter100fc9f0(input P.edict,channel0,G.stringBase+R104,volume0,attenuation0,flags0x20,pitch100). После его возврата заново прочитать R108; если nonzero, emit(input P.edict,0,stringBase+R108,1.0,float32(.8),0,100). Это stop старого sample и опциональный ending sample, а не stop всех звуков. Нулевые string_t пропускаются отдельно. Общий emitter имеет собственную политику громкости; звук не наблюдался в runtime. R10c уже сброшен к моменту обоих calls; R104/108 сами не очищаются.

Idle gate выполняется после deferred и sound: R110==0, один snapshot now строго ordered больше всех Rf0,Rfc,R100. Три COMISS/JBE отклоняют equality и NaN. Если gate не пройден, предыдущие события уже могли исполниться. Далее ID=R.e4, DEC/unsigned bound<=18, remap100393bc и jump table100393a8. Это отдельная idle таблица; она не совпадает с attack routes.

Idle ID1/6/10/12/13/14/16:10038f10(R,input P,R12c), затем d=fresh R120 и Rf0=f32(d+fresh now). ID2: если current R.e8.P1e98==0, послать R12c, затем Rf0=f32(fresh R120+fresh now), заново получить R.e8. После этого проверить P1e98==1: если да, послать R130, затем Rf0=f32(fresh R124+fresh now). Это два последовательных IF, поэтому callback может привести к двум animation messages в одном frame; нельзя свести к неизменяемому switch0/1. Если исходное state не0, owner/state для проверки1 взяты из того же snapshot без вызова первого helper. Иные значения state не обновляют idle.

Idle ID3/7: current R.e8.P5dc!=0 → sequence0, duration R120; иначе sequence1,duration R124. Проверяется именно левый ammo counter и nonzero, включая отрицательные sentinel, не clip>0 и не right ammo. ID19: sequence0 и Rf0=f32(fresh now+1), без duration lookup. ID4/5/8/9/11/15/17/18 и любые ID вне1..19: return без idle changes. Helpers используют исходный input P из EDI; поля/duration/time читаются заново после network calls. Нет общего post-frame call, model-duration query, автоматической очистки state110, reload logic или расхода stamina в этом body.

## 0x10038f40 — DualWeaponRight_SetViewModel

При ненулевом player сохраняет model string_t в R128 и передаёт его в player DualWield message helper.

ABI ECX=R, stack(P,M), RET8. Сначала P проверяется на NULL; при NULL ни store, ни message. При nonNULL: R128=M, ECX=P,100f2e10(P,M). Значение M может быть0; равенство предыдущему R128 не проверяется, поэтому повторная установка всё равно отправляет сообщение. Отдельных записей R118/R11c/R110/R10c, owner R.e8 или weapon IDs здесь нет. R128 — model string_t в этом объекте, не sprint state оружия по совпадению offset.

Shared100f2e10 уже разобран в server-player-death-entry: P624=M перед MessageBegin, DualWield IDglobal1022660c. M0: STRING models/null.mdl, BYTE0, BYTE-1, BYTE-1, SHORT-1. M!=0: STRING свежий P624+stringBase, BYTEglobal102119a0, BYTEP1e70, BYTEP1e74, без дополнительного SHORT. Этот несимметричный исходный wire format сохранён. Локальный helper не гарантирует остановку deferred actions; network callbacks могут иметь внешние side effects, здесь они не объявлены чистыми.

## 0x10038f10 — DualWeaponRight_SendAnimation

При ненулевом player записывает sequence в P418 и отправляет однобайтовый DualAnim.

ABI ECX формально R, но исходное this не читается; stack(P,sequence), RET8. Native загружает ECX из первого аргумента, NULL→return. NonNULL: полный DWORD sequence→P418, затем100deec0(P,sequence). Это не запись sequence в R и не запись V.weaponanim21c. Нет диапазона sequence, duration lookup, обновления idle/event deadlines или сравнения с прежним значением. Серверное поле сохраняет все32 bits, wire WriteByte передаёт младшие8; эти значения не нужно искусственно уравнивать truncation store. Возврат не определён как bool.

## 0x100deec0 — Player_SendDualAnimMessage

Отправляет владельцу DualAnim с одним sequence byte, без изменения server animation state.

ABI ECX=P, один stack DWORD sequence, RET4. MessageBegin(dest1,id=[10226610],originNULL,recipient=[P.pev+20c]); затем WriteByte(полный входной DWORD), MessageEnd. Native indirect engine slots10223000/08/04. Registry fragment100e66b1..100e66c9 устанавливает10226610=RegUserMsg("DualAnim",1); динамический message ID не равен адресу global и не фиксируется как число из PE. Никаких NULL/valid recipient/ID gates, success checks или дополнительных WriteShort/float здесь нет. P418 устанавливает wrapper10038f10, сам message helper не пишет его. Engine serializes low8 bits; client consumer и отображение требуют отдельного evidence.

## 0x10034480 — CDualWeapon_PrimaryAttackRoute

Primary virtual1a4 выбирает weapon ID из W204 и вызывает соответствующую атаку с mode1.

ABI ECX=W, без входных stack args, plain RET. DEC ID и unsigned compare20: ID вне1..21 возвращается без вызова. Внутри диапазона byte remap1003451c выбирает один из12 pointers table100344ec; разные индексы3 и11 оба ведут в RET100344e9. Реальная таблица:1→10031ca0,2→100338b0,3→10032330,6→10035f40,7→10033c90,12→10033a40,13→10031ab0,16→10030e90,19→10035df0,21→10035050. Все остальные ID1..21 дают no-op, включая10, хотя right idle имеет case10. Каждый target получает stack DWORD1 и исходный ECX; target убирает аргумент, route после call делает RET. Собственных owner/alive/ammo/stamina/deadline guards и stores нет.

ID12→Nightstick launcher mode1 из server-nightstick-hit: global right events5/6/7 с задержками.4/.31/.35. Это связывает player right effects с primary routing, но физические input bindings и все gates вышестоящего ItemPostFrame10032e70 не проверены здесь. Полные тела остальных девяти attack targets не выводятся из mapping. Параметр1 — семантика dispatch, не указатель/weapon ID.

## 0x10035800 — CDualWeapon_SecondaryAttackRoute

Secondary virtual1a8 выбирает ID из W200 и вызывает тот же набор атак с mode0.

ABI ECX=W, без входных stack args, plain RET. Bounds ID1..21, remap1003589c,12-entry table1003586c. Таблица ID→target идентична Primary:1→10031ca0,2→100338b0,3→10032330,6→10035f40,7→10033c90,12→10033a40,13→10031ab0,16→10030e90,19→10035df0,21→10035050; остальные no-op. Каждый вызов PUSH0, CALL target, RET; ECX не подменяется. В native normalized сравнении обе route функции отличаются только чтением W200/W204, адресами собственных таблиц/веток и mode immediate0/1. Не заменять на один cached ID обеих рук.

ID12 mode0 назначает player Think для трёх NightStick callbacks, а не global right event. Route не сам исполняет удар и не резервирует stamina. Ни Secondary, ни Primary сами не читают P1e70/P1e74: связь этих player IDs с W200/204 должна подтверждаться producer. Полный dispatcher имеет отдельные idle/deferred tables, не единый enum state.

## 0x1002f180 — CDualWeapon_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет0x220 bytes с CDualWeapon vtable101ad704.

ABI cdecl(entvars*), EAX pointer, plain RET. Если входной pev=NULL: engine CreateEntity10222f9c, при nonNULL edict взять pev=edict+80. Далее без дополнительной проверки читать pev20c→edict; nonNULL edict.private7c возвращается неизменным, без type/class test и constructor. Если edict=NULL либо private=NULL, PvAllocEntPrivateData(edict,0x220) через10223044. При успехе только vptr101ad704 и object+4=pev; нет constructor chain/zero fill/Spawn/state init в собственном коде. Vtable slots158→10032e70,1a4→10034480,1a8→10035800 закреплены raw PE.

CreateEntity failure оставляет NULL pev и последующее unsafe dereference. Allocation failure: XOR EAX,EAX и MOV[EAX+4],ESI; не безопасный returnNULL. Saved C ошибочно представляет общий existing-object путь как запись iRam00000004; native nonNULL private идёт1002f1d9 и возвращает EAX без store. Поэтому guarded EAX check у frame case11 не исправляет внутренний unsafe allocation failure и не делает factory проверкой типа. Нельзя заменить такой вызов reinterpret cast без анализа исходного contract.

## Очередь после этапа

Закрыты локальные frame, model/animation helpers, DualAnim producer, primary/secondary routes и factory. Ограничение предыдущего Pass126 о полном10038fc0 и routes снимается этим новым пакетом; старые contract/notes остаются историческими snapshot. Следом: ItemPostFrame10032e70, producer W200/W204/R.e4 и right-state configuration, lifecycle и cancellation, VP70Shoot10036620 и конкретные attack targets. Deferred target identities здесь доказаны, но остальные hit bodies требуют собственных полных контрактов. DualAnim client handler, global right object ownership и engine message/trace cadence остаются внешними границами; это не объявление завершённого реверса двойного оружия.
