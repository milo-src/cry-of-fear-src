# FAMAS: создание, удар, прицел и специальная анимация

Pass189. Только статический разбор оригинального hl.dll. Прочитаны 11 новых полных C/native bodies, пять полных support bodies и ограниченный inventory caller. SHA оригинала, bytes каждого диапазона, RTTI, exports, vtable slots, строки и native save descriptors закреплены в evidence.json. Игра не запускалась; исходники порта и ресурсы не менялись. REVIEW означает разобранное тело, не восстановление авторского исходника или доказанное runtime совпадение.

W=CFAMAS, P=[W+160], V=[P+4], WV=[W+4], G=*10223188, S=G.stringBase98. Адреса и offsets hex, числа анимаций/параметры decimal. Native descriptors связывают W128 со sprint state, W140/144/148 с suicide state/needed/pressed, W13c с can-suicide, W168 с item ID, W198 с kick-per-shot, W1e4 с clip, W1f4 с default ammo, P21f0 со stamina, P22b0 с pressed-edge buttons; WV168 — frags, а не magazine count. W178 — BYTE ironsights; custom strings16c/170/174 и соседние поля рассматриваются с сохранённым item-контрактом, без новых имён для неизвестных полей.

CFAMAS vptr101ae8dc (RTTI .?AVCFAMAS@@):8→1011f680,2c→1003c460,30→1003bb40,12c→1003b130,130→1003ae60,178→1003c580,17c→1003c700,180→1003c9e0,190→1011e4a0,198→1011f5d0,1a8→1003c370,1ac→1003c880,1c4→1003c940. Player vptr101a4da8:4→10017110,8→1000e1f0,6c→100e59f0,104→1000d5a0. Это конкретные targets, не разрешение произвольных overrides.

Связанные контракты: [player death](../server-player-death-entry/contract.md), [ScreenFade/Shake](../server-client-effects/contract.md), [PlaySFX](../network/playsfx-server-contract.md), [inventory](../server-inventory-release/contract.md), [VP70 special sequence](../server-vp70-special-ammo/contract.md). Похожие тела сравниваются по собственным bytes: например, FAMAS SuicideShot не содержит unused RandomLong, присутствующий у VP70. Старые contracts/notes не переписываются.

## 0x1003aba0 — CFAMAS_GetClassPtr

Создаёт private объект CFAMAS размером0x1fc либо возвращает уже существующий private pointer. Cdecl(entvars*), full EAX pointer, plain RET; сохранённый C неверно объединяет reuse/failure.

NULL entvars→engine CreateEntity10222f9c. При nonNULL результате pev=edict+80; при NULL остаётся NULL и далее разыменовывается по+20c — собственного безопасного возврата нет. Взять edict=pev.containingEntity20c. Если edict!=NULL и его private7c!=NULL, вернуть этот pointer без проверки класса, изменения vptr или pev. Иначе PvAllocEntPrivateData10223044(edict,0x1fc), в том числе при NULL edict.

Успех allocator: записать object[0]=101ae8dc,object[4]=pev, вернуть pointer. Failure: XOR EAX,EAX; MOV[EAX+4],ESI — реальная запись по адресу4, не normal NULL return. Здесь нет вызова Spawn/Precache, memset, установки classname или выдачи оружия; zero-fill политика allocator этим телом не доказывается.

## 0x1003bb40 — CFAMAS_Precache

Регистрирует модели/звуки FAMAS и сохраняет shell model index в W1f8. Thiscall ECX=W, slot30, plain RET; порядок вызовов имеет значение, результаты не проверяются.

Последовательно10116990("models/weapons/famas/v_famas.mdl"),10116990("models/weapons/famas/w_famas.mdl"),10116990("models/null.mdl"). При текущем W16c!=0 вызвать10116940(W16c), затем отдельно при свежем W170!=0 вызвать10116940(W170). Это отдельный helper с string-offset аргументом; его внутренний разбор остаётся отдельной задачей.

Далее10116a30("weapons/famas/famas_shoot.wav"),10116a30("subtitles/french4.wav"),10116990("models/shell.mdl")→полный DWORD W1f8,10116990("models/w_9mmclip.mdl"),10116a30("weapons/item_get.wav"). Save W1f8 происходит до clip-model call. Здесь shell index, а не burst counter VP70 с таким же offset. Путь звука отличается от "weapons_new/famas/famas_shoot.wav" в SuicideShot; нельзя исправлять различие предположением, что это одинаковые ресурсы.

## 0x1003c370 — CFAMAS_ScheduleMeleePushBack

Проверяет доступность удара, назначает отложенный player MeleePushBack и weapon animation11, затем блокирует primary/secondary/idle на1 секунду. Native slot1a8, ECX=W, plain RET; не наносит damage непосредственно.

Один now snapshot. COMISS(W1cc,now)/JA и COMISS(W1d0,now)/JA отклоняют только ordered future: equality и unordered проходят. Затем DWORD W128==0,W140==0,BYTE W178==0. Сравнение COMISS(0,P21f0)/JAE отклоняет ordered stamina<=0; unordered допускает вход (Ghidra выражение stamina>0 теряет этот нюанс). OwnerNULL/health/ground/input здесь не проверяются; расход stamina находится в callback, не в launcher.

Вызвать P.virtual8(floatbits3e6b851f≈0.23f). Concrete1000e1f0 передаёт P.virtual4(delay,0), RET4; target10017110 использует float32(clock+delay), clock=V.ltime100 при movetype7 иначе G.time. Без parent14/child1c/flags20 пишет V.nextthink104 и P58/P5c; иначе P58 и assist10018090→100c4880(P,0). Поэтому это request времени, не гарантия wall-clock исполнения. После scheduler перечитать owner и записать P78=100e8b40 (CBasePlayer::MeleePushBack), перезаписав прежний callback.

Затем W.virtual198(11,1,0). После animation fresh now ADDSS1.0; одни и те же float32 bits записать W1d8,W1d0,W1cc в этом порядке. W1d4 tertiary/P308/clip не меняются локально. Отложенный handler ранее имеет частичный REVIEW; детали отталкивания/полный native audit остаются отдельной границей.

## 0x1003c460 — CFAMAS_Spawn

Устанавливает classname/model, ID23, sprint animation fields, kick0.15, default ammo и inventory script, затем передаёт управление общему FallInit. Native slot2c, thiscall, tail JMP1011d150.

WV.classname=literal"weapon_famas"−S, затем W.virtual30(). После callback заново W170: nonzero→S+W170, иначе models/weapons/famas/w_famas.mdl. Engine SetModel10222f50(current WV.edict,model). Затем заново WV pointer в EDX, W168=23,W158=9,W15c=9,W198=floatbits3e19999a≈0.15. Эти два animation поля пишутся независимо, даже если legacy descriptors повторяют имя/offset.

WV.frags168: COMISS(frags,0)/JBE выбирает fallback для ordered<=0 И NaN. Иначе CVTTSS2SI к signedDWORD→default ammo (truncate toward zero; overflow/invalid conversion не clamp). В fallback только ordered exact−2.0 ставит W1e4=−666; остальные значения, включаяNaN, clip не меняют. Во всех fallback W1f4=30; positive route пишет результат conversion. Значение−666 допускается последующим clip!=0 gate, нельзя заменять его нулём по здравому смыслу.

Если W110==0, loop вычисляет literal"inventoryitems/weapons/weapon_famas.txt"−fresh S и пишет W110, повторяется при нулевой разности. Это настоящий JE loop, не безусловный однократный default. Затем nonzero W174 заменяет W110. Сохранённый WV в EDX получает renderfx160=99; BYTEW13c=1; W10c=literal default world model−fresh S, независимо от custom model, выбранного для SetModel. ECX=W→tail FallInit1011d150. Нет прямого заполнения clip/default ammo reserve/Spawn return status; общий pickup lifecycle отдельно.

## 0x1003c580 — CFAMAS_BeginSuicideSequence

Назначает weapon SuicideShot через4 секунды, animation19, параметры отмены и screen effects. Native slot178, ECX=W, plain RET; собственных guards state/clip/owner/deadline нет.

W.virtual8(4.0f), concrete1011f680:1011ab20 возвращает time ST0, x87 FADD delay→FSTP float32, копия в W58 и WV.nextthink104, RET4. После scheduler W78=1003c7f0; затем fresh W.virtual198(19,1,0). После animation W148=0; RandomLong(10,15)→полный DWORD W144. Порядок scheduler→callback pointer→animation→button state обязателен для восстановления.

ScreenShake10119de0(current V.origin,12.0f,100.0f,2.0f,1000.0f), затем ScreenFade10119c00(current P,&RGB(255,0,0),2.0f,0.0f,125,0). Это float RGB vector, не packed color; реальные recipients зависят от shared helper. Затем current V.fuser3=10.0f, Hint100f3d90(current P,literal"suicide"−fresh S,0). Возможное подавление hint определяется его helper.

RandomLong(0,2):0→player/Vocal/Suicide/suicide_panic1.wav,1→...2.wav,2→...3.wav, неожиданный result→return без голоса. EmitSound100fc9f0(current P.edict,channel2,path,1.0f,0.8f,0,100), семь DWORD. В case2 flags0 берётся из EAX после SUB. Begin не ставит W140=2, не расходует clip, не пишет attack deadlines и не проверяет callback result. Caller/state transitions ещё требуют отдельного полного FAMAS ItemPostFrame.

## 0x1003c700 — CFAMAS_EndSuicideSequence

Очищает Think и state, возвращает animation1 и задаёт задержки. Native slot17c, ECX=W, plain RET, без проверки текущего состояния.

До ScreenFade W78=0,W148=0,W140=0. Вызвать10119c00(current P,&RGB(128,128,128),0.5f,0.0f,255,0). Затем fresh current V.fuser3: только ordered exact10.0→0; другое значение/NaN сохранить (UCOMISS/LAHF/TEST44/JP).

W.virtual198(1,1,0). Fresh G.time ADDSS1→current P308. Отдельное чтение G.time ADDSS1→W1d8,W1d0,W1cc. Не сбрасываются tertiaryW1d4,neededW144,clip,stamina,W58/WV.nextthink. Удалён callback pointer, но из этого не следует снятие всех engine timers. Не нормализовать оба чтения now в один snapshot.

## 0x1003c7f0 — CFAMAS_SuicideShot

Экспорт ?SuicideShot@CFAMAS@@QAEXXZ, ordinal303. Clip!=0 выбирает player death call и PlaySFX; clip==0 — empty sound и tail-вызов End. Thiscall ECX=W; plain RET в loaded branch, indirect JMP17c в empty.

Loaded: current V.health164=0. Затем свежий P.virtual6c(P.V,1), concrete100e59f0 Killed; это два stack DWORD, не безаргументный call Ghidra и не TakeDamage. Далее свежий P сохраняется для recipient аргумента, PUSH1,P; выделить12 байтов под vector, P.virtual104(&stackVec), concrete1000d5a0(view_ofs+origin), RET4. Вызвать cdecl10116a40("weapons_new/famas/famas_shoot.wav",0,1,vec.x,vec.y,vec.z,saved P,1): восемь DWORD, ADD ESP,20h. Это PlaySFX, его network routing отдельно. FAMAS здесь не вызывает unused RNG в отличие от VP70.

Clip gate — DWORD!=0, поэтому отрицательные значения тоже loaded. Локально нет decrement clip, bullet trace, проверки state/health после Killed, очистки W78 или resetW140. Изменения в death callback не объявляются отсутствующими во всей цепочке.

Empty: fresh W.virtual190(), без собственного EmptyClickTime guard. Затем W1b0=float32(double(fresh G.time)+0.25). Vptr прочитан после EmptySound; ECX=W, восстановить ESI и tail-JMP virtual17c→1003c700, исходный return address сохранён. Предупреждение Ghidra о jumptable здесь разрешено native indirect tail jump.

## 0x1003c880 — CFAMAS_IronSightsPressedEdge

Обрабатывает pressed-edge bit40: переключает BYTE ironsights и вызывает Enter/Exit virtual. Native slot1ac, thiscall, plain RET; это не опрос постоянно удерживаемой кнопки.

Один now snapshot; W1cc/1d0/1d4 COMISS(deadline,now)/JA отклоняют ordered future, equality/NaN проходят. Нужны W128==0,W140==0 и BYTE(P22b0)&40!=0. Затем engine CVarGetFloat1022302c("ironsights_toggle")→ST0→float32. Только ordered exact0 при уже nonzero W178 возвращает без переключения. Nonzero/NaN cvar допускает toggle, zero допускает включение из выключенного состояния.

После cvar callback прочитать текущий BYTEW178, записать нормализованное !old. Если old==0, virtual12c→1003b130; иначе virtual130→1003ae60. Запись precedes callback. Соседние3 bytes DWORD не изменяются; nonzero старые значения не обязаны быть1. Сам launcher не ставит deadlines, не читает ammo/health, не снимает pressed bit и не осуществляет release-to-exit при hold mode. Enter/Exit и ItemPostFrame1003b420 пока отдельная очередь, не получают REVIEW за известные адреса.

## 0x1003c940 — CFAMAS_WeaponIdle

На истёкшем idle deadline и нулевом sprint state проигрывает idle0/iron16 и переносит deadline на длительность текущей анимации. Native slot1c4, thiscall, plain RET.

Безусловно вызвать100dfea0(current P,&localVec,floatbits3db27eb6). Full helper игнорирует ECX и второй stack arg, копирует G.forward28/2c/30, возвращает output pointer EAX, RET8; localVec далее не используется. Это не вычисление случайного spread или recoil.

COMISS(W1d8,fresh now)/JA пропускает только ordered future; equality/NaN проходят. Требуется W128==0, других state/owner/clip guards нет. W178==0→sequence0,иначе16, virtual198(sequence,1,0). После callback взять fresh P.V.weaponanim21c, сохранить его на стеке; Engine GetModelPtr10223070 получает только current WV.edict. ADD ESP,4 удаляет edict, не sequence; затем PUSH model и1000f390(model,saved sequence), два аргумента. Сохранённый Ghidra C показывает ошибочные arity обеих функций.

Duration helper: NULL model либо signed sequence>=numseq(a4)→ST0=0; отрицательный sequence не отсекается. Descriptor=model+seqindex(a8)+sequence*0xb0. При signed numframes38<=1→0, иначе float32(float32(numframes−1)/fps20)→ST0; нет fps0/finite guard. После return x87 FADD fresh G.time→FSTP W1d8. На invalid duration0 deadline становится текущим временем; clip/primary/secondary/reload не меняются локально.

## 0x1003c9e0 — CFAMAS_InventoryChainIndex_One

Возвращает полный EAX1: MOV EAX,1;RET, шесть bytes, без чтения ECX/stack или side effects. CFAMAS virtual180, inventory chain index, не ID23 и не разрешение специальной анимации.

Bounded caller100e2410..100e242b получает W.virtual180() и немедленно читает P[2514+4*EAX]; индекс1 выбирает P2518. Это конкретный inventory consumer, не утверждение о всех callers и не ItemInfo.iSlot. Связь подтверждается native table и captured caller, а не одним предположением по const-return.

## 0x1003c9f0 — weapon_famas_ExportFactoryThunk

PE export weapon_famas, ordinal817. Пятибайтовый tail JMP1003aba0 передаёт исходный entvars* и full EAX/ABI фабрики; не выполняет свою инициализацию или Spawn.

Сохранённый C разворачивает factory-like body, но native диапазон1003c9f0..c9f4 содержит только E9. Export directory/name/ordinal/RVA и displacement проверяются отдельно. Фабрика разобрана выше, поэтому её error paths не потеряны за thunk.

# Очередь и границы

FAMAS pending: Enter1003b130,Exit1003ae60,ItemPostFrame1003b420 и остальная конфигурация/Deploy/ItemInfo; существующие Primary1003bbd0 и Reload1003c2c0 имеют ранние REVIEW и не объявляются новым полным анализом здесь. Общий model-offset helper10116940 не разобран. Native audit player MeleePushBack100e8b40 остаётся уточнением прежней частичной карточки. Runtime cancellation, network/display behavior и доступность ресурсов не проверялись.

Сверка очереди: dual flare action10031ab0 уже закрыт server-dual-flare-ignite (Pass135), cleanup10036100 — server-dual-flare-cleanup. Повторный обзор не добавляет новых REVIEW; текущая очередь должна ссылаться на эти результаты вместо повторного задания. Более широкий dual configuration/spread/damage producer audit остаётся отдельной темой.
