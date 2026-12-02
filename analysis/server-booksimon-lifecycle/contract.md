# PASS117 — Book Simon: создание, Spawn, Use и сохранение

Статический анализ оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь новых локальных контрактов, 12 полных сохранённых C и 12 native ranges. DLL и игра не исполнялись. Ghidra C не является восстановленным исходником; пропущенные аргументы и неверное void ниже уточнены по stack/RET/EAX. M — this в ECX, V=[M+4], G=[10223188]. Адреса, offsets, masks — hex; явно названные количества и секунды — decimal.

Factory записывает vtable101b9480; RTTI CBookSimon закреплён прежним `analysis/server-derived-death/evidence.json`. Native slots: +2c Spawn10070660, +30 Precache10070000, +38 Save100702b0, +3c Restore10070270, +e8 Use10070f00, +1c0 SetYawSpeed100705f0, +13c inherited MonsterInit100c0200. Slot64 damage10070c30, прочий AI и animation handlers этим пакетом не закрыты. Смерть1006eec0/10070050 имеет отдельный полный контракт в `analysis/server-derived-death/contract.md`.

Связь с nosimon: world KeyValue сбрасывает BYTE10222f24 при каждом входе, ключ nosimon может установить его; данный Spawn устанавливает его при ordered V.frags==0. RealKilled очищает только внутри своего global/rules gate. MP PlayerSpawn использует этот byte вместе с102231a1 как gate планирования. Это общий изменяемый gate, а не неизменная настройка карты. Исследованные прямые writers теперь связаны; alias writes, save/restore globals и полный engine map dispatch остаются открыты.

## 0x1006ed20 — CBookSimon_GetOrAllocatePrivate

Создаёт минимальный private CBookSimon размером0x390 либо возвращает уже существующий private pointer.

Cdecl stack entvars*, plain RET. При входном NULL вызывает CreateEntity[10222f9c]; ненулевой edict превращает в V=edict+80. Если engine вернулNULL, V остаётсяNULL и следующий read V+20c не защищён. По V.pContainingEntity+20c: если edict ненулевой и private+7c ненулевой, возвращает этот private в EAX без проверки типа, изменения vptr или записи pev.

Иначе PvAllocEntPrivateData[10223044](edict,0x390), включая edictNULL. При успехе только [private]=101b9480 и [private+4]=V, возврат private. Нет вызова base constructor, Spawn, memset или явной инициализации полей368..38c; возможное обнуление allocator — другая граница. При allocationNULL native XOR EAX,EAX затем MOV [EAX+4],ESI: это попытка записи по адресу4, а не корректная ветка отказа. Ghidra `iRam00000004` не означает реальный игровой global и не выполняется на ветке existing-private. Target не запускался для воспроизведения fault.

## 0x100710d0 — monster_booksimon_ExportFactoryThunk

Экспорт669 `monster_booksimon` — ровно5 native bytes, tail JMP1006ed20.

Аргумент entvars* и stack caller сохраняются; effective cdecl RET реализуется factory. Длинное Ghidra C этого пятибайтового thunk включает модель callee и не доказывает наличие отдельной копии allocator/constructor. Экспорт сам не вызывает Spawn/Precache. Native PE export name/ordinal/function RVA и относительный JMP сохранены в evidence.

## 0x10070000 — CBookSimon_PrecacheModelAndMuzzleFlash

Передаёт модели в проверяющий precache helper: сначала custom V.model+ b8 либо `models/booksimon.mdl`, затем всегда `sprites/muzzleflash.spr`.

ECX=M, RET. Выбор custom определяется только ненулевым pooled string index; строка строится G.stringbase98+index, без проверки длины/существования caller. Оба вызова10116990 выполняются независимо от первого результата, EAX не используется для управления. Helper не является голым PrecacheModel: NULL/empty выдаёт warning и0; ведущий `*` возвращает0; иначе LoadFileForMe(path,NULL), при nonNULL FreeFile и PrecacheModel. Неудачный load возвращает0. Поэтому отсутствие ресурса здесь не заставляет caller выбрать default или отменить второй вызов. Музыка и BossBar TGA в данном Precache не регистрируются.

## 0x100705f0 — CBookSimon_SetYawSpeedByFrags

При ordered V.frags+168==±0 берёт `cof_monsterhumanyawspeed`, иначе устанавливает yaw_speed+ b0 в0.

ECX=M, RET. Ненулевое значение и unordered NaN идут в zero-speed ветку. CVarGetFloat результат сначала округляется из ST0 в float32, CVTTSS2SI преобразует с усечением к signed int32, затем CVTDQ2PS обратно в float32 и записывает свежий V.yaw_speed. Это не прямое сохранение дробной скорости и не ограничение к положительному диапазону. Ошибочные/overflow conversion при обычных masked FP exceptions дают instruction-defined indefinite int; исходная обработка FP exceptions здесь не меняется. Use через sequence helper вызывает concrete virtual1c0 и тем самым этот setter, если sequence lookup успешен.

## 0x10070660 — CBookSimon_SpawnModesAndBossBar

Настраивает модель, размеры, два режима по V.frags, оружие/здоровье и при подходящих multiplayer условиях назначает полосу здоровья босса игрокам.

ECX=M, RET. Начало: virtual30 (concrete Precache), затем SetModel(ownEdict,custom model index либо `models/booksimon.mdl`). Cvar `cof_monsterhumanscale`: ST0→float32→CVTTSS2SI int32 k; bounds via1011a030(V,mins,maxs): mins=(float32(NEG32(k)),same,0), maxs=(float32(k),same,72). Отрицательные/аномальные значения caller не ограничивает; это half-width, не uniform scaling модели. Далее fresh V.solid10c=3, V.movetype108=4, M.bloodColor31c=247; только ordered health164==±0 получает100.0. Затем V.view_ofs178=(0,0,28), M.fieldOfView208=0.5, M.state224=0, M.capabilities304=340h. Эти значения могут быть изменены дальнейшим MonsterInit и не объявляются окончательными.

Первый ordered frags==±0 branch: BYTE10222f24=1, DWORD10222f20=1. Если DWORD10222f14!=0, без отдельной NULL-проверки rules вызвать rules.virtual20; при nonzero отправить ALL(dest2) SimonMode(global102266d8) BYTE1. Независимо от этого gate пройти signed indices1..fresh G.maxClients90 через10119680. Для каждого nonNULL private: ScreenFade helper10119c00(P,&RGB(0,0,0),2.0,0.0,255,0), ONE GreyFade(global1022667c) BYTE0,BYTE0, QueueMusic100ea5c0(ECX=P,rawPointer("fucked.mp3")−G.stringbase,loop1,volume1.0). Это queued music, не немедленный PlayMP3 и не AllocString. Caller не фильтрует IsPlayer/IsAlive в этом цикле. Предыдущий ScreenFade контракт имеет свой virtual+d4 sender guard; GreyFade/music следуют независимо от него.

После цикла/пропуска M36c=60 и M384=m_iWeapon←V.iuser4+254. Frags перечитывается. При ordered zero записать M384=0 и bodygroup(2,0); при ненулевом/NaN только если V.iuser2+24c==0 записать50, затем bodygroup(2,0). В обеих ветках M384 перечитывается **после** bodygroup callback и выбирается unsigned switch0..3. Поэтому фиксированный0 в обычном режиме не позволяет удалять остальные native case paths при моделировании произвольных callbacks. Две таблицы10070c0c/10070c1c идентичны.

| m_iWeapon | bodygroup0 | bodygroup1 | M37c=m_iBulletsLoaded |
|---|---:|---:|---:|
|0|1|0|5|
|1|3|0|15|
|2|2|1|30|
|3|4|0|−1|

Для unsigned значения>3 оба case bodygroup setters и M37c write пропускаются; group2 уже установлен. Helper1000eb40 получает GetModelPtr(ownEdict), затем1000f7c0(model,V,group,value); аргументы group/value не являются дополнительными параметрами GetModelPtr, как может показаться из C. После switch M388=0 (raw remembered killer из death-контракта), затем virtual13c→100c0200 MonsterInit. M38c=pPlayer из собственной save table — другое поле; локального обнуления38c здесь нет.

После MonsterInit снова читать V.frags. Только ordered zero ставит M36c=300; другой путь сохраняет текущее M36c. Затем V.health=float32(M36c) и V.max_health=float32(повторного M36c read). Значит предварительные map health/100 обычно перезаписываются 300 либо60; последнее зависит от callbacks и M36c. Caller продолжает даже если MonsterInit лишь пометил entity к удалению. Далее ненулевой/NaN frags при M380=m_iAimState==0 добавляет effects118|80h; ordered zero ничего не очищает здесь (MonsterInit имеет собственный effects reset).

BossBar arbitration: BL=0; NULL rules→return. Первый rules.virtual20()!=0 → PEntityOfEntIndex(1), snapshot G.maxEntities94, loop indices1..<maxEntities фиксированным edict stride32ch. Если edict.free DWORD0, private+7c!=NULL и private BYTE+0a!=0, BL=1 и break. Это проверка любого существующего boss marker, без classname, alive, health, IsPlayer или исключения self. Нет NULL guard edict от engine, если loop выполняется. Затем **снова** свежие rules pointer и virtual20, даже если первый ответ был0. Только second nonzero и BL==0 устанавливают BYTE M0a=1 и переходят к player loop. Ответы двух вызовов не схлопывать в один gate.

Player loop signed1..fresh maxClients: resolver10119680 nonNULL, virtuald0()!=0, cast100125e0(V) nonNULL. Для каждого P: BYTE P5f4=1; P5f8=`simon_health_empty.tga` literal−G.stringbase, P5fc=`simon_health_full.tga` literal−fresh base; P600=CVTTSS2SI(V.max_health), P604=CVTTSS2SI(V.health); P608=V.targetname1d0. Затем ONE BossBar(global10226620): BYTE1, STRING(base+P5f8), STRING(base+P5fc), SHORT P604, SHORT P600, End. Полные TGA paths: `gfx/vgui/boss/…`. Имя targetname сохраняется на игроке, но в этом payload не отправляется. Нет runtime утверждения о UI, late joins или передаче ownership другому боссу.

## 0x10070f00 — CBookSimon_UseAppearAndSequenceDeadline

При ненулевом activator снимает скрытие, переводит aim state в2, при обычном режиме включает BossBar первому найденному player и запускает анимацию появления выбранного оружия.

ECX=M, четыре stack args activator/caller/useType/value, RET10h. Читается только первыйDWORD; NULL activator→return без side effects. Caller/type/value игнорируются, нет проверки player type activator или repeated-use gate. Сначала V.effects&=~80h, M380=2. Ordered V.frags==±0: M0a=1; FindEntityByClassname10118460(NULL,"player") ровно один раз. Только найденный первый private с virtuald0()!=0 и успешным cast100125e0 получает те же P5f4..608 и ONE BossBar, что Spawn. При неподходящем первом результате следующего player не ищет; нет MP rules gate и scan существующего босса. M0a уже установлен даже если recipient отсутствует. При frags nonzero/NaN этого блока нет.

Затем M384:0→`shotgun_appear`,1→`glock_appear`,2→`tmp_appear`, прочие значения включая3 пропускают sequence helper.100c20c0(M,name) делает lookup, при >=0 обновляет sequence/reset info/yaw callback; при ошибке пишет sequence0. После любой ветки current V.sequence12c кладётся на stack, GetModelPtr вызывается **только с edict**, оставшийся sequence передаётся вместе с returned model в1000f390(model,sequence). Это потерянный второй аргумент в saved C Use. Helper при modelNULL либо signed sequence>=numSeq либо frames<=1 возвращает0; иначе float32((frames−1)/fps). Negative sequence и fps0 не проверяются helper. Возвращённое ST0 округлить float32, затем M374=m_flSequenceTimeOverride←ADDSS(current G.time,duration). Не использовать фиксированную длительность и не умножать её на V.framerate. Повторный Use снова выполняет всю последовательность.

## 0x100702b0 — CBookSimon_SaveSevenFields

Сначала сохраняет inherited CBaseMonster через100c1ec0, при успехе пишет семь собственных descriptors; возвращает EAX status, несмотря на void в saved C.

ECX=M, stack saveContext*, RET4. Нулевой inherited result немедленно возвращается. Иначе ECX=context,1011adc0(ownerLabel,"CBookSimon",M,10212c60,7); результат сохраняется в EAX. Owner label=G.stringbase+V.targetname1d0 если index ненулевой, иначе base+V.classname0. Это диагностический owner label, не другое имя блока. Таблица native stride16; count1/flags0 у всех полей:

| Name из native descriptor | Offset | Type ID |
|---|---|---:|
|m_flNextShootTime|378|15 TIME|
|m_flSequenceTimeOverride|374|15 TIME|
|m_iBulletsLoaded|37c|10 INTEGER|
|m_iAimState|380|10 INTEGER|
|m_iWeapon|384|10 INTEGER|
|pPlayer|38c|3 CLASSPTR|
|m_iDamageToHide|368|10 INTEGER|

TIME и CLASSPTR используют общий serializer; pointer не просто raw address в переносимом save stream. Собственная таблица не содержит M36c или killer388; это не доказывает отсутствие других сохранений во всей иерархии. Не переименовывать pPlayer38c в killer388. Никакого rollback при провале собственного writer нет.

## 0x10070270 — CBookSimon_RestoreSevenFields

Сначала восстанавливает inherited CBaseMonster через100c19a0, затем при ненулевом результате читает те же семь полей из блока CBookSimon.

ECX=M, stack restoreContext*, RET4. Inherited failure EAX0 возвращается сразу. При успехе ECX=context,10117010("CBookSimon",M,10212c60,7), EAX передаётся caller без нормализации. Нет собственного Spawn, Use, отправки SimonMode/BossBar, восстановления gate10222f24 либо reseeding M36c. Эти действия нельзя приписать wrapper по имени Restore. Generic reader отвечает за TIME rebasing и CLASSPTR fixup; inherited reader может иметь собственные precache/relink effects. Partial failure не откатывает уже восстановленные поля.

## Проверки и незакрытые связи

Capture воспроизводим из неизменённого PE и сохранённых C; verifier отдельно читает секции PE, сверяет непрерывные байты всех диапазонов, native vtable/export/save descriptors, branch conditions, API/callee bindings и порядок payload. Каталог сохраняет все прежние REVIEW/contract/notes. Это статическая проверка, не тест игры.

Открыты полный BookSimon damage10070c30, AI/animation events10070310 и окружающие callbacks, writers368/36c/370/380/38c, trigger_booksimon, complete boss ownership/late-join/save roundtrip, engine entity allocation/zero-fill/removal и usermessage consumers. Прежние частичные multiplayer/world списки закрываются только в части исследованных прямых writers; никакого обещания полного восстановления босса или игры нет.
