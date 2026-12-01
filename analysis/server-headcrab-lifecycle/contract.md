# CHeadCrab / monster_ruben: создание, геометрия, sounds и damage policy

Статически разобраны 18 pending entry оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Все 18 полных C/native bodies прочитаны; их исходные байты, отдельные support bodies и raw evidence сохранены в [evidence.json](evidence.json). [capture.py](capture.py), [write_notes.py](write_notes.py) и независимый PE mapper в [verify.py](verify.py) воспроизводят пакет. Игра и DLL не запускались, оригинальные ресурсы не изменялись. Полные тела support не означают новые REVIEW или полный повторный разбор всей общей AI системы.

Адреса, offsets, masks, slots и activity IDs ниже hex; значения, event IDs, размеры в bytes и количества — decimal. `M` — private object, `V=[M+4]` — entvars, `G=[10223188]` — globalvars. Stack cleanup `RET8` означает 8 bytes, не 8 аргументов. `f32` обозначает отдельное округление до float. Условия unordered/NaN описывают native control flow при продолжении исполнения, не исключая аппаратные FP exceptions.

## Владение и навигация

Factory `100c2ae0` ставит vtable `101d5644`. Raw RTTI `.?AVCHeadCrab@@`, 148 сохранённых slots и zero-adjustment hierarchy связывают следующие overrides. Export `monster_ruben` — имя регистрации, не доказательство конкретных карт или существования модели. Уже разобранные 7 функций прыжковой атаки находятся в [leap combat](../server-headcrab-leap-combat/contract.md); их contracts и notes сохранены без изменений.

| Slots | Entry |
|---|---|
| `2c`, `30`, `50`, `64` | Spawn `100c33a0`, Precache `100c31a0`, Classify `100c2c50`, TakeDamage `100c3530` |
| `fc`, `108`, `174` | EyePosition `100c2bc0`, BodyTarget `100c2ba0`, disabled range attack `100c2c40` |
| `1c0`, `204` | SetYawSpeed `100c3310`, PrescheduleThink `100c3240` |
| `22c`, `230`, `234`, `238` | Death `100c2c60`, Alert `100c2b40`, Idle `100c3010`, Pain `100c3140` |
| `244`, `248`, `24c` | Damage `100c2cc0`, pitch `100c2d00`, volume `100c2cf0` |

Shared Save/Restore и AI state остаются в [monster state](../server-monster-state/contract.md), tasks в [scheduler](../server-monster-scheduler/contract.md), base damage в [monster damage](../server-monster-damage/contract.md), eye-position defect в [events](../server-monster-events/contract.md). Пакет не заявляет полного покрытия всех inherited методов, других vtables, gameplay physics или model sequences.

## Общий sound ABI и чтение raw данных

У четырёх sound wrappers одинаковый порядок, но каждое тело проверено отдельно: кешируется edict из V+20c; вызывается noarg virtual248 и сохраняется EAX pitch; vtable перечитывается для noarg virtual24c; ST0 сужается до float; выполняется RandomLong с ровно двумя integer аргументами; вызывается cdecl `100fc9f0(edict,2,sample,volume,2.0,0,pitch)`. Подготовленные на стеке значения attenuation/flags/pitch/volume не являются аргументами noarg virtual hooks или третьим аргументом RNG. У RNG index нет отдельного bounds guard. Конкретные hooks дают pitch 100 и volume 1.0, но callbacks динамические, поэтому порядок кеширования существенен.

Wrapper `100fc9f0` при ненулевом BYTE `10226489` и sample pointer, не равном literal `player/morphine_dream.wav`, применяет float→double, умножение на double 0.25, затем float. Все native headcrab strings идут по ordinary EmitSound ветви, не sentence parser. Реальные глобальные значения, распределение RNG, engine playback и слышимость не наблюдались.

Native descriptors подтверждают V.effects118, health164, max_health1b4, view_ofs178, angles50, yaw_speedb0, solid10c, movetype108; M.fieldOfView208, activity214, state224, bloodColor31c. Выбор названий не меняет фактический тип native writes. Декодированный diagnostic state-name pointer для state 2 содержит `Combat`, что подтверждает используемое ниже имя.

## 0x100c2ae0 — HeadCrab_Factory_PrivateData

Возвращает существующий private object либо выделяет CHeadCrab размером 0x368 bytes и связывает его с entvars; ошибочные allocation paths сохраняют native NULL dereferences.

Native 92 bytes, cdecl с одним entvars pointer, RET без cleanup, EAX=object. При NULL входе вызывает engine CreateEntity; только при nonnull результате заменяет V на edict+80. Далее без общей NULL проверки читает V+20c. Если edict nonnull и edict+7c private nonnull, возвращает его без проверки класса, vtable или размера. Иначе вызывает PvAllocEntPrivateData(edict,0x368), при успехе записывает vtable101d5644 и object+4=V. Локального конструктора, zero-fill, Precache или Spawn нет. При CreateEntity failure остаётся чтение NULL+20c; при private allocation failure native выполняет `XOR EAX,EAX; MOV [EAX+4],ESI`. Нельзя заменять эти пути безопасным return0. Размер allocation — 872 decimal bytes.

## 0x100c3560 — MonsterRuben_ExportFactory

Экспорт monster_ruben непосредственно передаёт управление CHeadCrab factory с исходным stack argument.

Native ровно 5 bytes: JMP100c2ae0, не отдельный повтор factory и не call с собственным epilogue. PE export ordinal 697, имя `monster_ruben`; cdecl caller получает EAX factory. Сохранённый C разворачивает factory и скрывает thunk, поэтому не является основанием утверждать наличие второго конструктора или повторного allocation. Ошибочные paths и reuse existing private data совпадают с factory.

## 0x100c33a0 — HeadCrab_Spawn_InitializeThenMonsterInit

Вызывает Precache, устанавливает модель и bounds, пишет стартовые параметры CHeadCrab и передаёт управление общему MonsterInit, который может перезаписать их.

Native 268 bytes, ECX=M, RET без args. Порядок: virtual30; fresh V.edict и SetModel с `models/props/blandat/headcrab.mdl`; SetSize helper1011a030(fresh V,mins,maxs), где mins=(-12,-12,0), maxs=(12,12,24). Результаты callback не проверяются, успешное наличие модели не устанавливается. Helper передаёт V.edict, оба указателя bounds в engine SetSize. Нет локального SetOrigin или placement trace.

После SetSize по порядку пишет solid=3, movetype=4, M.bloodColor31c=0xf7, effects=0, health=50, view_ofs=(0,0,20), yaw_speed=5, M.fieldOfView208=0.5, M.state224=0. V многократно перечитывается, как показано native; view XY копируются нулевым QWORD, Z — DWORD float20. Последним выполняется virtual13c, concrete100c0200. Ранние значения не следует объявлять гарантированным конечным состоянием после callbacks.

Support MonsterInit100c0200 при наличии game-rules pointer10222ee4 и false virtualf0 только ставит V.flags|0x40000000 и возвращает. Обычная ветка, помимо прочего, ставит takedamage2.0, вызывает game-rules20, копирует текущий health164 в max_health1b4, deadflag=0, ideal state/activity=1, flags|0x20; очищает schedule/route, инициализирует bone controllers, очищает enemy, затем вызывает virtual200. Поэтому даже max_health не следует безусловно называть 50 при произвольных effects callbacks.

Concrete virtual200=100c2010 получает model pointer через engine GetModelPtr и передаёт scratch Vector в1000f230. Этот helper при nonnull model просто возвращает, а при NULL выдаёт diagnostic; ни одна ветка не заполняет Vector. Затем100c2010 копирует неинициализированные stack bytes в view_ofs. Это прежний native defect, не исправление и не предположение о реальном значении памяти. Следовательно, ранняя запись view_ofs(0,0,20) не гарантирует финальный eye offset. После callback MonsterInit сохраняет origin, назначает Think100c0420, планирует virtual8(0.1f), ставит Use100c0740 и переносит ненулевой V.impulse188 в body114 с обнулением impulse. Полные subordinate AI/model internals остаются границами прежних пакетов.

## 0x100c31a0 — HeadCrab_Precache_SoundsAndModel

Последовательно вызывает precache для 13 звуков headcrab и затем проверяемый загрузчиком precache модели.

Native 160 bytes, RET без args. Порядок arrays и количество вызовов: idle1021775c ×3, alert10217768 ×1, pain1021776c ×3, attack10217778 ×3, death10217784 ×2, bite1021778c ×1; затем model literal101d5894=`models/props/blandat/headcrab.mdl`. Все строки и указатели сохранены raw. Indices идут от0 с шагом4 до соответствующего byte bound; нет пропуска дубликатов, проверки cache success или хранения model/sound index в M.

10116a30 — cdecl JMP engine PrecacheSound. Model helper10116990 при NULL/empty выдаёт warning и возвращает0; при prefix `*` возвращает0; для данного обычного пути вызывает LoadFile(name,0), и только nonnull file вызывает FreeFile и PrecacheModel(name). При failure model не precache-ится. Primary игнорирует все промежуточные return values; после последнего helper возвращает его EAX incidental, не гарантируя успех Spawn. SetModel в Spawn всё равно вызывается после Precache return. Наличие ресурсов на диске этим статическим разбором не подтверждалось.

## 0x100c3530 — HeadCrab_TakeDamage_ZeroSelectedDamage

При damage bits 0x100000 передаёт в base TakeDamage положительный ноль вместо входного damage, сохраняя остальные аргументы и полный flags DWORD.

Native 45 bytes, ECX=M, stack `(inflictor V*,attacker V*,float damage,DWORD bits)`, RET16. При установленном bit0x100000 делает XORPS, получая +0; иначе MOVSS сохраняет исходные bits float, включая NaN и signed zero. Далее в обоих случаях вызывает1008bc50 с тем же this, двумя входными pointers, выбранным damage и неизменёнными bits. EAX base возвращается без нормализации, очистки или подмены. Это не early return и не доказательство полной immunity: base effects, классификация и callbacks могут происходить даже при damage0. Полный общий damage contract остаётся каноническим support.

## 0x100c2b40 — HeadCrab_AlertSound

Проигрывает выбранный из одноэлементного alert array звук на channel 2, сохраняя общий sound ABI.

Native 83 bytes, ECX=M, RET без args. После кеширования edict, вызова pitch248 и volume24c выполняет RandomLong(0,0), ровно два аргумента, затем индексирует array10217768. Concrete строка `headcrab/hc_alert1.wav`. Wrapper получает `(cached edict,2,sample,volume,2.0,0,pitch)`. Даже одноэлементный array не устраняет RNG call. Нет локального проверки state, distance, mute flag или timer; возможное уменьшение volume вчетверо принадлежит wrapper.

## 0x100c2c60 — HeadCrab_DeathSound

Выбирает один из двух death sounds и передаёт его в общий sound wrapper на channel 2.

Native 83 bytes, ECX=M, RET без args. Кеширует edict, вызывает pitch248 и volume24c, затем RandomLong(0,1) и индексирует array10217784: `headcrab/hc_die1.wav`, `headcrab/hc_die2.wav`. Все 7 аргументов wrapper и порядок совпадают с общим ABI. Здесь нет установки deadflag, удаления объекта или изменения HP; название DeathSound подтверждает роль hook22c, а не реализацию всей смерти.

## 0x100c3010 — HeadCrab_IdleSound

Выбирает один из трёх idle sounds и отправляет его на channel 2 без собственной проверки состояния или задержки.

Native 83 bytes, ECX=M, RET без args. После edict/pitch/volume выполняет RandomLong(0,2); array1021775c содержит `headcrab/hc_idle1.wav`, `headcrab/hc_idle2.wav`, `headcrab/hc_idle3.wav`. Затем wrapper с attenuation2.0 и flags0. Локальных cooldown, state gate или изменения animation нет. Вероятностный gate существует отдельно в PrescheduleThink100c3240, но другие virtual234 callers не обязаны проходить его.

## 0x100c3140 — HeadCrab_PainSound

Выбирает один из трёх pain sounds и вызывает sound wrapper на channel 2.

Native 83 bytes, ECX=M, RET без args. Кеширует edict до callbacks, затем pitch248, volume24c, RandomLong(0,2) и array1021776c: `headcrab/hc_pain1.wav`, `headcrab/hc_pain2.wav`, `headcrab/hc_pain3.wav`. Native использует тот же 7-argument EmitSound wrapper. Нет stack damage argument, собственного damage threshold, RNG gate перед выбором или записи состояния. Noarg ABI устанавливается RET, а не ошибочной сигнатурой соседних callers Ghidra.

## 0x100c3240 — HeadCrab_PrescheduleThink_ChanceIdleSound

Только в state 2 вызывает RandomFloat(0,5) и при ordered результате ниже double 0.1 вызывает virtual IdleSound.

Native 78 bytes, ECX=M, RET без args. DWORD M.state224 сравнивается с2 до RNG; остальные states возвращают без действий. Engine RandomFloat получает два float stack аргумента +0 и5.0. ST0 сохраняется FSTP QWORD непосредственно в double temporary; caller не выполняет float spill перед сравнением. `COMISD 0.1double,result; JBE return` исключает >=0.1 и unordered/NaN, допускает ordered <0.1. При допуске vtable перечитывается и вызывается noarg virtual234, concrete100c3010. Нет локального timer/debounce и нельзя объявлять точную вероятность без внешней модели RNG. State2=`Combat` подтверждён сохранённым native diagnostic name pointer, а не догадкой по SDK.

## 0x100c3310 — HeadCrab_SetYawSpeed_ByActivity

Пишет yaw_speed20 для activities3/4, 60 для activities0xf/0x10 и30 во всех остальных случаях.

Native 98 bytes, ECX=M, RET без args. Current activity214 читается один раз. Unsigned(activity−1)<=0x1b выбирает 28-byte remap100c3384, затем four-target table100c3374; indices0 и3 оба ведут к default30. Условия3/4 выбирают integer20, f/10 integer60; out-of-range и остальные entries integer30. Integer переносится MOVD, CVTDQ2PS даёт float, затем fresh V.yaw_speedb0 записывается MOVSS. Current/ideal angles и activity не меняются, random или smoothing нет. EAX после store incidental=V, не значение yaw speed.

## 0x100c2ba0 — HeadCrab_BodyTarget_ForwardEyePosition

Передаёт первый output pointer в virtual EyePosition, игнорирует второй stack DWORD и возвращает исходный output pointer.

Native 21 bytes, ECX=M, **RET8**. На стеке два DWORD: первый out, второй локально не читается. Загружает vtable, вызывает virtualfc(out) с тем же M; после callback заново читает исходный stack out в EAX. Concrete fc=100c2bc0. Ghidra показывает один аргумент и скрывает второй cleanup slot; назначение второго аргумента не доказывается этим wrapper. Return virtualfc игнорируется. Нет NULL checks, чтения attack direction или добавления view_ofs.

## 0x100c2bc0 — HeadCrab_EyePosition_OriginPlusSix

Записывает в output origin.x, origin.y и float(origin.z+6), возвращая output pointer в EAX.

Native 42 bytes, ECX=M, один out pointer, RET4. Кеширует V в EDX и out в EAX; сначала MOVSS origin.z и ADDSS float6.0, затем загружает X DWORD и пишет out[0], затем загружает Y DWORD из cached V и пишет out[1], наконец пишет вычисленный Z. X/Y копируются побитно; Z имеет обычное float округление и NaN поведение ADDSS. Нет guard aliasing: при overlapping out/V запись X может изменить последующее чтение Y; Z уже вычислен до этих writes. View_ofs, model eye attachment и Spawn view20 не читаются. Stack аргумент и EAX являются native out-buffer ABI независимо от void Ghidra declaration.

## 0x100c2c40 — HeadCrab_CheckRangeAttack2_Disabled

Всегда возвращает полный EAX0 и удаляет два ignored stack DWORD, отключая этот конкретный attack-check slot.

Native ровно5 bytes: XOR EAX,EAX; RET8. Slot174 подтверждён vtable CHeadCrab, соседний slot170 — range attack1. Ни M, ни arguments, ни globals не читаются. Сигнатура Ghidra noargs неверна из-за RET8. Контекст attack-check family допускает dot/distance, но локальное тело доказывает только два ignored DWORD и zero result, а не их типы или глобальное отсутствие secondary attacks во всех классах.

## 0x100c2c50 — HeadCrab_Classify_ConstantEight

Возвращает constant classification ID 8 для concrete CHeadCrab.

Native6 bytes: MOV EAX,8; RET без stack args. Slot50 используется, в частности, LeapTouch для сравнения полного classification result target/self; одинаковый ID подавляет damage и не очищает touch. Здесь нет relationship table, owner/team logic или runtime lookup; enum-name для ID8 не нужен для восстановления фактического поведения.

## 0x100c2cc0 — HeadCrab_LeapDamage_ConstantFive

Возвращает float constant5.0 через x87 ST0 для damage hook прыжкового контакта.

Native7 bytes: FLD DWORD[101a9724]; RET без args. Raw operand равен5.0f. Slot244 потребляется LeapTouch; caller заранее держит bits4 на стеке, но этот hook их не читает и не удаляет. EAX не является числовым return, skill/difficulty cvar не читается. Narrowing ST0 до float выполняет caller.

## 0x100c2d00 — HeadCrab_SoundPitch_ConstantHundred

Возвращает integer pitch100 для concrete sound hooks.

Native6 bytes: MOV EAX,100; RET без args. Slot248 вызывается до volume и RNG в sound wrappers и leap code. Нет случайного изменения pitch, state check или чтения M. Общая engine интерпретация pitch остаётся API границей; caller сохраняет полный DWORD EAX.

## 0x100c2cf0 — HeadCrab_SoundVolume_ConstantOne

Возвращает x87 constant1.0 через ST0 для concrete sound volume hook.

Native3 bytes: FLD1; RET без args. Slot24c не читает заранее подготовленные attenuation/flags/pitch stack values. Callers выполняют FSTP DWORD для volume sound wrapper. Возможное дальнейшее уменьшение до0.25 принадлежит100fc9f0 и глобальному режиму, поэтому этот hook не гарантирует итоговую громкость1.0.

## Новая ограниченная привязка gravity и оставшиеся границы

Дополнительный native prefix100ae130..100ae150, сохранённый без полного C и без REVIEW initializer, содержит push literal101cd9c8=`sv_gravity`, call engine CVarGetPointer10223118 и store EAX→10222ed8 на100ae146. При исполнении этого префикса pointer из ранее разобранного leap code получает такое имя; runtime initialization order и последующие writes не доказаны. Frozen leap contract не редактируется: новая связь документируется здесь с ограниченной granularity.

18 новых entry покрывают перечисленные собственные overrides и factory/export, не весь граф игры. Сохранённые raw vtable slots не доказывают, что другие aliases или inherited methods отсутствуют. Политика game rules, engine asset loading/physics/audio, model events, CRT internals и фактические неинициализированные stack bytes остаются внешними границами. Данные не переносились в игру, исправления найденных дефектов здесь не реализованы.
