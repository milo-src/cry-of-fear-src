# CBowlingBall: создание, размещение и фактическое использование

Статический разбор оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Шесть полных сохранённых C и соответствующих полных native диапазонов; пять ранее известных helper bodies служат проверкой связей, без повторного зачёта. `capture.py` воспроизводит ASM и PE/RTTI/export evidence; `verify.py` сверяет независимым PE reader. Игра и DLL не запускались. Это контракт поведения, не восстановленная собираемая реализация.

Обозначения: B — объект, V = [B+4] (entvars), A — activator; S = [[10223188]+98] — база string_t. `V+20c` — edict, `edict+7c` — private data. P = [B+14] далее называется delegate: семантика владения/родительства этим пакетом не доказывается. Числа адресов/смещений — hex; геометрические координаты — обычные числа.

## 0x10025240 — GetClassPtr_CBowlingBall_EnsurePrivateData

Фабрика CBowlingBall: cdecl(V), полный диапазон10025240..1002529b,92 байта. При V==NULL вызывает engine CreateEntity10222f9c; при успехе V=edict+80. Затем V.edict/private проверяются: существующий ненулевой private возвращается без проверки класса, замены vptr или Spawn. Иначе вызывает PvAllocEntPrivateData10223044(edict,0x100), записывает vptr101ab028 и B.pev=V; EAX содержит объект. Это ensure-private, не проверяемое приведение типов.

Нативные92 байта совпадают с player factory100125e0 за исключением immediates размера100 против281c и vptr101ab028 против101a4da8. Реальное RTTI: [101ab024]=101f956c, COL.type=1021cbc4, имя по1021cbcc `.?AVCBowlingBall@@`. Выбранные slots:2c→10025310 Spawn,30→100252e0 Precache,34→101023c0 KeyValue,38→1000eaa0 Save,3c→1000ea60 Restore,40→100252c0 ObjectCaps,e0→1000e2a0 genericThink,e4→1000e2b0 genericTouch,e8→1000e2e0 genericUse. Эти bindings не доказывают полный разбор унаследованного Save/Restore в этом пакете.

Failure fidelity: провал CreateEntity оставляетNULL V перед разыменованием; провал private allocation приводит к EAX=0 и записи [EAX+4]=V. Не заменять на безопасный ранний возврат при описании оригинала. Инициализация остальных полей/zero-fill не выполняется локально; зависит от engine allocator. Декомпилятор ошибочно показывает void/iRam00000004: native reuse/allocate paths возвращают private pointer, а null-write относится только к провалу allocation. Factory не вызывает Spawn.

## 0x100252a0 — CBowlingBall_BowlingUse

Полный экспортированный private thiscall `CBowlingBall::BowlingUse(A,caller,USE_TYPE,value)`; native25 байт100252a0..100252b8, RET10. Если A==NULL — возврат. Иначе передаёт [A+4] в player ensure-private factory100125e0; её результат игнорируется. B/ECX, caller,useType,value не читаются. Нет IsPlayer/type guard перед вызовом.

Это НЕ подтверждённая механика подбора или броска: в полном теле отсутствуют изменения позиции/скорости/угловой скорости, инвентаря, targets, счёта, звука, удаление либо управление самим мячом. Вместе с тем нельзя называть функцию абсолютно без эффекта: helper100125e0 переиспользует private либо создаёт его с281c/player vptr при отсутствии; для NULL pev может создать entity. Полные helper ASM/C включены. В обычном случае существующего private это только ensure/reuse. Общий игровой смысл и внешние map scripts остаются отдельно.

PE export ordinal28 называется `?BowlingUse@CBowlingBall@@AAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z`. Виртуальный Use здесь НЕ прямое попадание в этот body: B.vtable+e8→1000e2e0 проверяет B+80 и вызывает callback с теми же четырьмя stack arguments и исходным ECX. Spawn устанавливает B+80=100252a0 после DropToFloor. Generic wrapper также RET10; float value передаётся MOVSS как исходные32 бита.

## 0x100252c0 — CBowlingBall_ObjectCaps

Полный thiscall ObjectCaps100252c0..100252db,28 байт. Если P=[B+14] ненулевой, вызывает P.virtual40 и возвращает `(result & 2) | 8`; если P==NULL возвращает10decimal/0xa. Бит2 — FCAP_ACROSS_TRANSITION, бит8 — FCAP_IMPULSE_USE по зафиксированному SDK cbase.h; фактическая native маска подтверждена отдельно.

Все остальные capability flags delegate отбрасываются; это НЕ `result | 8`. Нет проверки циклов delegate, NULL B или отдельного запрета перехода. Всегда выставленный impulse-use не означает, что BowlingUse реализует бросок. Реальная player selection/delivery относится к ранее описанному server-player-use-revive, engine dispatch и runtime/map состоянию; здесь установлена только caps→genericUse→callback связь.

## 0x100252e0 — CBowlingBall_Precache

Полный thiscall Precache100252e0..1002530e,47 байт. Читает V.model string_t поb8: если ненулевой, вызывает10116990(S+model); если нулевой —10116990(`models/props/blandat/bowling_ball.mdl`,literal101ab148). Ветви заканчиваются непосредственно после helper; его EAX остаётся, но самостоятельный boolean-return contract не устанавливается.

Нет fallback к default при ошибке custom model, пустой custom строке или нулевом результате helper. Полный helper10116990: NULL/empty логирует warning и возвращает0; '*' сразу0; иначе LoadFileForMe(name,NULL), при успехе FreeFile и engine PrecacheModel; при неуспехе0. Эти операции не наблюдались в runtime; модель/ресурсы не менялись. Здесь нет звукового precache или эффекта броска.

## 0x10025310 — CBowlingBall_Spawn

Полный thiscall Spawn10025310..100253d8,201 байт. Порядок: B.virtual30 Precache; заново читает B.pev/model; engine SetModel10222f50(V.edict,model!=0?S+model:literal101ab148); helper10119fe0(B,&freshV.origin); freshV.solid10c=2/SOLID_BBOX; helper1011a030(freshV,mins,maxs) с mins(-2,-2,0),maxs(2,2,4); freshV.origin.z +=float32(1); engine DropToFloor10222fb0(freshV.edict); только затем B+80=BowlingUse100252a0. RET без stack cleanup: thiscall без явных аргументов.

Native ABI исправляет скрытый в C вызов SetOrigin:10025355 PUSH &freshV.origin,10025356 PUSH B,10025357 CALL10119fe0. Это указатель прямо в entvars, не локальная копия. Helper вызывает B.virtuald0/IsPlayer; только при ненулевом результате копирует origin bits в B+618..620, затем engine SetOrigin10222fb8. SetSize helper1011a030 получает(V,mins,maxs) и передаёт(V.edict,mins,maxs) в engine10222f5c. Максимумы/минимумы в stack locals проверены по raw float bits40000000/40800000/c0000000/0.

После SetSize origin.z читается заново, ADDSS поfloat1 из101a1390, прямая запись обратно; второго SetOrigin перед DropToFloor нет. DropToFloor return игнорируется: callback устанавливается независимо от результата. Внешние callbacks могут менять entvars, поэтому не склеивать повторные B.pev reads через них. Нет локальной записи movetype, velocity, angularvelocity, Touch/Think, health/damage или настройки физического качения. Не добавлять MOVETYPE_TOSS/BOUNCE на основании имени/модели. Engine placement/linking/failure и конечное runtime состояние не проверены этим статическим пакетом.

## 0x100253e0 — bowling_ball_ExportThunk

PE export `bowling_ball`,ordinal396,настоящий полный body100253e0..100253e4 — пятибайтовый E9 tail jump в10025240. Передаёт исходный аргумент entvars фабрике без дополнительного init или Spawn. Развёрнутый factory pseudocode в C этого export — результат декомпиляции thunk, не второе независимое тело реализации.

Цепь для восстановления: export→ensure-private100/vptrCBowlingBall→внешний lifecycle Spawn→virtualPrecache→SetModel/SetOrigin/BBOX/SetSize/z+1/DropToFloor→callback80; player/engine Use→genericvirtuale8→BowlingUse→player ensure-private активатора. Caps всегда включают impulse-use, но локальный Use не реализует взаимодействие с мячом. Остаются внешняя доставка Use, map scripts, inherited state и engine physics; отсутствие механики в этих телах не доказывает отсутствие внешней логики во всех ресурсах игры.

# Проверки и остаток

Шесть первичных записей снимаются с очереди только после native/PE/RTTI/export/ABI сверки и проверки точного сохранения прежних REVIEW. Проверяются полные диапазоны без gaps/INT3, фактические относительные call/jump targets, обе export записи, девять выбранных virtual slots, engine slot layout, heap size, caps, bounds и callback ordering. Пять support functions не учитываются повторно. Никакой runtime parity/visual test/source reconstruction claim.

Открытые вопросы: delegate14 ownership/lifetime и входящие alias writers; map/resource references и доступность объекта; полный inherited Save/Restore контракт и restore поведения callback; scheduler/engine placement и Use delivery. Для сохранения оригинала эти неизвестные нельзя заполнять придуманным броском, отскоком либо безопасной заменой allocation failure path.
