# Кооперативная готовность: producer, scheduler и реальные BSP bindings

PASS224. Статический разбор исходного server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`: четыре новых полных native/C тела, девять уже известных support bodies, три read-only BSP entity bindings. Никакого запуска игры, изменения ресурсов, переноса в порт или утверждения runtime equivalence. Предыдущий [PASS223](../server-coop-player-area/contract.md) сохраняется как исторический: его открытый вопрос о producer закрыт здесь для CTriggerCoopChangelevel, а map wiring подтверждён только для трёх перечисленных файлов.

T — private trigger object; V=[T+4] — entvars; G=[10223188]; S=[G+98]. Адреса и offsets hex. V: origin8,angles50,movedir44,absminc4,absmaxd0,minsdc,maxse8,modelb8,ltime100,nextthink104,movetype108,solid10c,flags1a8,target1cc,targetname1d0,message1d8,edict20c,iuser1_248,fuser4_264. Callback T78 и scheduler T58/T5c подтверждены прежними контрактами и native телами. Предлагаемые имена factory/Spawn — восстановленная навигация, не debug symbols.

## 0x101081f0 — GetClassPtr_CTriggerCoopChangelevel

Полный92-byte cdecl(pev) ensure-private factory. При NULL pev вызывает pfnCreateEntity10222f9c и при успехе берёт edict+80. Если pev.edict20c имеет ненулевой private7c, EAX возвращает существующий object без проверки его класса, перезаписи vptr или вызова Spawn. Иначе pfnPvAllocEntPrivateData10223044(edict,0x180), vptr101e4c20, object+4=pev; native EAX содержит object pointer вопреки void Ghidra C.

RTTI: COL102023f4, TypeDescriptor1021fe80, `.?AVCTriggerCoopChangelevel@@`. Slots4→10017110 relative scheduler;8→1000e1f0 one-argument scheduler wrapper;2c→10110c40 Spawn;30→1000df90;34→10102480 CBaseToggle KeyValue;38/3c→10102b20/10102890 inherited Toggle Save/Restore;40→1010e940;bc→1000dad0;d0→1000db80; e0→1000e2a0 generic Think dispatch; e4/e8→1000e2b0/1000e2e0 generic Touch/Use. Only selected slots are pinned; no claim that the entire vtable or inherited lifecycle was newly reviewed.

Allocation failure reaches write [NULL+4]=pev, CreateEntity failure reaches NULL pev dereference: no safe failure path is established. Factory does not explicitly zero the object, initialize iuser1, install callbacks, or execute map loading. The engine's allocation/initialization guarantees are separate evidence.

## 0x1010bb40 — CTriggerCoopChangelevel_InsideThink_WriteReady

Полное249-byte thiscall body, plain RET, PE export ordinal152 `?InsideThink@CTriggerCoopChangelevel@@QAEXXZ`. Обнуляет ровно32 candidate pointers (128 bytes) на стеке; следующая ячейка — security cookie, не 33-й кандидат. Вызывает10118390(array,32,&V.minsdc,&V.maxse8,8), затем один раз1010a400(), сохраняя оба результата до local loop. Bounds переданы как mins/maxs, без прибавления origin и без замены на absmin/absmax.

Support10118390 сканирует nonfree edicts с index1 до maxEntities-1, mask8=FL_CLIENT, private!=NULL и пересечением query box с entity absolute bounds, максимум32 результата. Затем InsideThink для каждого ненулевого pointer дополнительно вызывает10017d80(this=T,candidate): absolute AABB intersection T и candidate. Signed loop bounds используют сохранённый query count. При query count<=0 local count остаётся0. Local count не вызывает IsAlive, не проверяет fuser4, класс, команду или identity набора участников. Общий1010a400 считает ненулевые client slots1..fresh maxClients с virtualbc/IsAlive!=0 и ordered exact fuser4==0; NaN/ненулевой fuser4 исключаются. Counter already reviewed in223, not newly counted here.

После цикла reread V. Signed CMP/JL: если localCount < globalAliveCount — нужный флаг0, иначе1. Запись V.iuser1 выполняется только когда старое значение отличается от требуемого; любое нестандартное значение нормализуется к0/1. Это **>=, не equality**: local0/global0 даёт1; local count может включать игроков, исключённых global filter, поэтому готовность не доказывает, что каждый живой участник находится внутри. Нельзя исправлять эту асимметрию при faithful reconstruction. Результат ограничен candidate cap32 и фильтрацией первого spatial query.

В обеих ветках через T.virtual8 передаётся float +0.0, bits00000000. Vtable привязывает это к1000e1f0(delay), который вызывает virtual4(delay,correctionMode0), RET4. Для этого класса virtual4=10017110. В простой ветке без parent/child и без V.flags&20h scheduler записывает float32(clock+delay) в V.nextthink и затем копирует в T58/T5c; clock=ltime для movetype7, иначе G.time. Parent-aware ветка записывает T58, вызывает10018090, затем100c4880(T,0), как описано в pinned scheduler contract. Spawn устанавливает movetype0, но дальнейший MoveWith lifecycle может его изменить. Нулевой delay — запрос на текущие часы, **не прямой recursive вызов и не доказательство точной engine частоты**.

Тело не вызывает ChangeLevel, FireTargets, user message, sound, master predicate, own removal или entity finder by targetname. После scheduling проверяется CRT cookie1013dbb3. При успешном завершении создан очередной readiness snapshot; между этим snapshot и button Use состояние участников может измениться. Прямая runtime синхронизация producer/reader здесь не доказана.

## 0x10110c40 — CTriggerCoopChangelevel_Spawn

Полное170-byte thiscall body. Сравнивает V.angles по трём компонентам с runtime shared vector10222f34..3c. UCOMISS/LAHF/TEST44/JP(JNP): только ordered equality всех компонентов пропускает10102b80(V); unequal либо unordered вызывает helper. Shared vector расположен в zero-fill/runtime storage и не выдаётся за извлечённую PE константу. Helper10102b80 через101021d0 получает movedir, пишет V44..4c, затем копирует shared vector в V50..58; детали нижнего conversion helper не являются новым разбором.

Далее строго: V.solid10c=1/SOLID_TRIGGER; freshV.movetype108=0/MOVETYPE_NONE; pfnSetModel10222f50(freshV.edict,S+freshV.model), без model string_t!=0 guard; T78=1010bb40; T.virtual8(float bits3dcccccd = binary32 ~0.1); только затем10119fe0(T,&freshV.origin8). В ASM остаток argument stack от SetModel переиспользован под delay; это floatbits, не integer time. SetOrigin получает оба аргумента, потерянных декомпилятором. Helper проверяет virtuald0/IsPlayer для player origin cache, затем pfnSetOrigin10222fb8.

Generic virtualThink e0=1000e2a0 читает T78, при ненулевом pointer tail-jump на него; таким образом доказана callback chain Spawn→T78→InsideThink. Spawn не вызывает InsideThink синхронно и не записывает iuser1: значение до первого исполнения scheduler задаётся внешней инициализацией/restore/map fields. В этом body нет SetSize, no-draw/effects write, Touch/Use callback installation, ChangeLevel, explicit readiness reset или interval field. Нельзя приписывать ему невидимость trigger на основании одного classname.

## 0x10115e70 — trigger_coop_changelevel_ExportThunk

Полный5-byte E9→101081f0, PE export ordinal775. Передаёт caller entvars фабрике и сохраняет её результат/ABI; native не содержит самостоятельного allocation или Spawn. Развёрнутое C тело — Ghidra thunk expansion. Export→factory vptr→Spawn slot→T78 callback→readiness write замыкается byte/range/RTTI/export evidence.

Связь с consumer10028f60 из223: button.message разрешается через10118590(NULL,S+message), найденный объект должен иметь iuser1==точно1. При ready и ненулевом button.target вызывается10101ff0(S+target,button,button,USE_TOGGLE3,float0). При not-ready выводится сообщение игроку, затем общий cooldown. Наличие producer ещё не означает, что Use обязательно пройдёт player/master/deadline gates; missing lookup и empty target остаются прежними ветками.

# Конкретные bindings на диске

В evidence.json сохранены SHA256 полных трёх BSP, offset/size/hash entity lump, raw entity snippets с ordinal и offset, исходные пары ключ/значение. Полные карты не копируются и не меняются. Записи ниже — нумерация с0, включая worldspawn. Независимый verifier токенизирует целые entity lumps, проверяет uniqueness targetname и наличие receiver, а не только regex совпадение строки.

| BSP | Ready trigger index/model | Button index/model | message→targetname | Button target→receiver |
|---|---|---|---|---|
| c_cof_bridge | 173 / *6 | 174 / *7 | coopchangelevel | multitrain → index203 multi_manager |
| c_cof_cabin | 334 / *38 | 335 / *39 | coopchangelevel | triggern_on → index354 cof_triggeron |
| c_cof_gasstation | 282 / *101 | 281 / *100 | coopchangelevel | multiend → index284 multi_manager |

На каждой из этих карт exactly one literal targetname `coopchangelevel` принадлежит trigger_coop_changelevel. Все три button.message совпадают с ним; receiver тоже имеет unique literal targetname. У gasstation button дополнительно movewith=`kregler`, поэтому parent-aware lifecycle важен, хотя ready trigger такого ключа не содержит. Bridge multi_manager содержит fadein=0,multitrain2=0.5; cabin cof_triggeron.target=triggern; gasstation multi_manager содержит multiend2=0,e_fadein=0 и другие delayed entries — это данные карты, **не новая проверка выполнения downstream callbacks**.

Тем самым статическая map-authored linkage producer→reader→named output установлена для трёх конкретных BSP. Custom resolver/alias может выбирать объект иначе в изменённом runtime state; внешние .ent overrides, другие карты, динамическое создание/удаление, save/restore и порядок engine think/use этим пакетом не проверены. Название класса не означает, что сам InsideThink меняет уровень: actual ChangeLevel consumer path должен быть прослежен отдельно.

# Остаток и критерий продолжения

Закрыто: четыре адресные записи, complete native branch/call bodies, factory/RTTI/PE export chain, exact ready predicate, callback install/dispatch, начальная0.1 и последующая0 задержки, три статических BSP bindings. Не закрыто: все прочие consumers iuser1/coopchangelevel, дальнейшие map outputs, engine callback cadence/ordering и отсутствие runtime overrides. Следующий поиск вести от строковых/полевых consumers и сохранённых targets; не повторять полностью разобранные четыре адреса. Ранее открытая persistence отдельных PlayerCheckArea strings и другие очереди223 остаются открытыми.
