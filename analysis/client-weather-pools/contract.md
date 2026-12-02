# Client weather pool reset and remaining creators — PASS208

Static original client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Six new saved C functions read with complete native bodies. Native-only exit callback is support, not a seventh recovered C/REVIEW. No game execution, source reconstruction or resource modification. This extends analysis/client-ripple-lifecycle/contract.md and analysis/client-boat-bridge/contract.md.

## 0x10001180 — WeatherFxPool_StaticInitialize

Инициализирует FX pool: запрашивает208052 bytes (=4001*52), сохраняет pointer1019023c, связывает4000 свободных записей при load-time capacity4001 и регистрирует exit callback10139370 через atexit. Заполняются только link DWORD, payload не обнуляется.

10001189 вызывает100b42b2(0x32cb4), который tail-jump100b44cb: allocation retry wrapper, а не доказанный nonthrowing malloc. Wrapper вызывает100f7bff и при NULL10010952b; при отказе уходит на100b5834/100b5851. Backend/exception paths не закрыты. Существующий NULL-return путь initializer всё же сохранён: P=0,capacity10190240=1,freeHead10190248=1. Нормальный success сохраняет P, затем signed capacity>1 → *P=0,freeHead=1, для i=1..capacity-1 записывает link[i]=i+1. Последний link равен capacity, не0. Load image содержит capacity4001 и initial P0. Последний доступ — link4000; payload4000 помещается в выделенный блок. Если capacity<=1 при successful allocation, head/free links не инициализируются. Повторный вызов не освобождает старый P; функция рассчитана на startup, idempotence не обещается.

Обе terminal ветки вызывают100b4a40(callback10139370), результат регистрации игнорируется. Адрес10001180 найден как DWORD в load image1013ac2c, но одного указателя недостаточно для полного CRT startup-order доказательства. Native callback10139370..10139388: push P;call100b42bb;cleanup;P=0;ret. Release thunk→100b5745→100f7be4; backend не закрыт. Callback не сбрасывает capacity,freeHead,count или previous. REA отвергла два запроса callback как отсутствующий procedure; ошибки сохранены, C не выдуман.

## 0x100860e0 — Weather_ResetPoolsAndState

Пересоздаёт free chains существующих drop/FX массивов, обнуляет оба счётчика и tail-jump в10085850 для очистки weather state. Это reset без новой allocation/free; он устраняет накопленное расхождение FX count, когда вызывается.

Сначала signed drop capacity10190230>1: P1019022c dereference,head0,freeHead10190238=1,link[i]=i+1 для i1..capacity-1,stride28h. Затем та же схема для FX1019023c/40/48,stride34h. Нет NULL guard при capacity>1, payload не очищается; previous traversal globals10190234/44 не сбрасываются. При capacity<=1 соответствующий список остаётся как есть. После обеих веток БЕЗУСЛОВНО counts10545048 и1054504c=0, затем JMP10085850. Не путать count reset со сбросом drip cadence105595ac — последнего здесь нет.

Bounded direct caller1006dcd3 внутри1006d9e0 связывает reset с большим HUD reset body. Его полный контракт и все условия входа этим не закрыты. Local consequence of PASS207: draw-only recycle может завысить count до этого reset; reset восстанавливает все свободные links даже для уже recycled nodes. Это статическая связь, не измерение длительности/частоты/достижимости проблемы в сессии.

## 0x10085850 — Weather_ClearSettingsAndTimers

Обнуляет точные диапазоны weather config/timer memory:10545008..10545037 и10545040..10545047. Не очищает10545038..3f, counts10545048/4c, pools или drip cadence globals. Нельзя заменять вызов blanket memset всего weather блока.

Записи: DWORD10545008;16-byte1054500c;DWORD1054501c/20/24;QWORD10545030,10545028,10545040. XMM0 нулевой; порядок QWORD30 перед28 сохранён в native. Имена отдельных double/timer полей ещё требуют binding producers; адреса/размеры подтверждены, inferred types не выдаются за исходные объявления. Прямой bounded call1006cfe4 внутриHUD init1006cf00 и tail-jump reset1008617e. При самостоятельном вызове existing FX/drop counts не меняются.

## 0x10085600 — Weather_CreateLocalDripFx

Создаёт type3 drip из четырёх float аргументов(x,y,z,size). Gate GetCvarFloat("r_weather") пропускает ordered value<2; unordered NaN проходит, в отличие от C if(2<=value). Общий signed count<4000, freeHead!=capacity, затем LIFO вставка в active FX list. На успехе alpha1,lifetime RandomFloat(.7,1),randomized Z и копия исходной позиции в payload+24h..2ch.

ABI cdecl stack+8/+c/+10/+14. Gate COMISS2,value;JA10085735 (не JAE). При count>=4000 Con_Printf("Rain error: FX limit overflow!\n"); при freeHead==capacity или вычисленном payload0 — "Rain error: failed to allocate FX object!\n". Не проверяет P NULL, invalid index, нижнюю границу count; после splice нет rollback при payload0. Link/free splice идентичен PASS206: nextFree=link(freeHead),link(freeHead)=activeHead,activeHead=freeHead,freeHead=nextFree,payload=P+activeHead*34h+4.

Stores: +14 alpha1; +00 float GetClientTime; +04 float RandomFloat(.7,1); +18 integer3; +1c integer0; +20 CVTTSS2SI(size); +08/+0c/+10 xyz. Второй RandomFloat(-1,1) прибавляется x87 к текущему Z и округляется float32. Затем x/y копируются в +24/+28, random Z в +2c, count++. Это связывает ранее неизвестные поля+24/+28 с копией spawn X/Y; renderer PASS207 использует+2c как mutable Z, так что нельзя назвать весь triple неизменным origin. Renderer type3 не читает size+20.

Bounded HUD Think10073610..10073700: float32(105595a4+105595a0)>float32(now), signed1054506c<3, GetLocalPlayer()!=NULL и свежий now>105595a8; ordered strict gates, NaN прекращает обе time branches. Затем ++105595ac, push float1, повторный GetLocalPlayer(),push vec at entity+b48/b4c/b50,call10085600. Второй pointer не перепроверяется. Важная ABI поправка: GetLocalPlayer(void) не потребляет push1 — это четвёртый аргумент drip; Ghidra ошибочно показывает extra argument GetLocalPlayer и только3 args creator. После вызова независимо от успеха генерации next105595a8=float32(RandomFloat(.1,.25)+double(now)+double(signed count105595ac)*.05), с native порядком count*.05+now, затем x87 random addition. Cvar выключен/FX limit достигнут — cadence всё равно продвигается. Writers interval globals и их игровой смысл здесь не закрыты.

## 0x10093080 — Weather_CreateSplashFxFromRecordUnchecked

Создаёт type1 splash из входной записи с xyz at+8/+c/+10. Общий count/free-list limit есть, но отсутствуют r_weather/cl_ripples gate и distance filter. Alpha RandomFloat(.6,.9),spawn GetClientTime,lifetime RandomFloat(.7,1),frame0,count++. Входящие вызовы пока не установлены; не приписывать конкретному игровому событию.

Полный native10093080..10093161. cdecl pointer[ebp+8] без NULL check. Splice тот же, что у drip; alpha записывается до чтения input. X/Y копируются DWORD; Z записывается дважды, оба раза изinput+10. Нет z offset или trace. Type integer1,frame integer0. Поля+20,+24,+28,+2c не трогаются и могут содержать старый payload. При failure native заменяет[ebp+8] указателемdiagnostic string, снимает frame и tail-jump Con_Printf; предупреждение Ghidra о jumptable здесь не реальная таблица и не вызов без format. Изменяется слот аргумента, не память входного record.

## 0x10093170 — Weather_CreateRingFxFromRecordUnchecked

Создаёт type0 ring из xyz at input+8/+c/+10 с теми же allocation,alpha(.6,.9),lifetime(.7,1),time,frame0 и count++ правилами10093080; главное отличие — integer type0 вместо1. Отсутствуют локальные ripple/weather/distance gate, trace и z lift. Reachability остаётся открытой.

Полный native10093170..10093251. Аналогичные failure tail-jumps Con_Printf с записью format в argument stack slot; двойная Z copy, отсутствие NULL input guard и неинициализированные auxiliary поля сохранены. Эти две ungated функции нельзя автоматически подменять gated10085740/100862b0 из прежнего weather packet. Наличие тел доказывает варианты поведения, но не их использование в конкретном уровне.

# Scope, invariants, next work

Six new primary C; full native callback support; four support C plus bounded source evidence for HUD reset. PE mapping pins load-time4001 capacities, not runtime immutability. All primary body ranges match REA; saved batch queries_succeeded=false honestly reflects ONLY two callback-inventory failures, while12 successful primary queries are individually checked. Original DLL unchanged, target never executed. No automatic retry of unchanged failed callback selector.

Shared count map now links creators10085600/10085740/10086190/100862b0/10093080/10093170 (+1), expiry100858a0(-1), reset100860e0(0), draw10092390(no decrement). This is an observed map from absolute-operand disassembly and saved bodies, not proof no aliased/indirect writer exists. Raw allocator backend, full CRT startup/exit ordering, drop pool initializer/destructor, full HUD reset, interval writers105595a0..ac, trigger1054506c, ungated helper incoming references and runtime comparison remain open. Need no source/game patch to preserve these findings.

New callbacks and contracts are cross-linked in FUNCTION_CATALOG; prior full-function reviews kept verbatim. Replay verifies native bytes/metadata and selected semantic checkpoints; it cannot establish complete game equivalence or validate imagined callers.
