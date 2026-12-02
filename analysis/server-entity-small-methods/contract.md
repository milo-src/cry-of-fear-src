# Engine bootstrap, BodyTarget и малые entity методы

Статический pass84 оригинального server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь новых primary; 11 C/ASM с тремя ранее разобранными supports, один PE export, три RTTI/vtable prefix, пять native save descriptors. Полные primary C/native прочитаны, байты и ABI проверены. Игра и ресурсы не менялись, target не исполнялся. Это локальные contracts и подтверждённые связи, не восстановленная целиком система скрытного передвижения или сетевой стек.

Адреса/offsets hex. P=player/M=monster private object,V=[object+4],G=[10223188]. Native PLAYER descriptor10218198: m_tSneaking P24f0 TIME15,count1. MONSTER descriptor10216e48: m_iClass M350 INTEGER10,count1. ENTVARS view_ofs178 VECTOR7; absminc4/absmaxd0 POSITION_VECTOR8. CBasePlayer@101a4da8: ac→100155b0,b0→10015600,b8→100135c0,d4→100135a0,fc→1000d4a0,108→100129d0,214→10013520. CSquadMonster@101af8e4:50→100132a0,214→10013520. CGenericMonster@101ce36c имеет другие50/214: не распространять конкретный getter/no-model result на все классы.

Имена BodyTarget, StartSneaking, StopSneaking, IsSneaking и IsNetClient сопоставлены с закреплёнными portable HLSDK player.h/cbase.h и native behaviour/bindings; это не утверждение наличия оригинального COF C++ исходника. Сходство заголовка не заменяет проверку offsets/calling convention. Например shader/RTX, player physics и текущие button states эти bodies не обрабатывают.

## 0x100b4aa0 — GiveFnptrsToDll_CopyEngineTableAndGlobals

Оригинальный PE export GiveFnptrsToDll, ordinal1. Native34 bytes, два stack DWORD `(engineFunctionTable*,globalvars*)`, RET8, сохраняет ESI/EDI/EBP. Загрузить второй argument в EAX ДО копирования, ECX=90h (144); ESI=arg1,EDI=10222f48; REP MOVSD; затем записать сохранённый arg2 в10223188. Таблица занимает240h bytes до10223187 включительно, globals pointer расположен сразу после неё. При стандартном ABI DF=0 это копия144 DWORD вперёд; инструкция CLD в теле отсутствует, поэтому нельзя приписывать функции нормализацию direction flag или memmove semantics.

Два arguments не проверяются на NULL/version/размер; указатели таблицы копируются как raw DWORD без validation и без вызовов callbacks. Global pointer сохраняется только после нормального окончания REP. Это первоначальная передача engine API, не регистрация game entity callbacks и не вызов Spawn. Возврат EAX случайно сохраняет bits arg2; meaningful int/bool результат интерфейсом не устанавливается. Функция не выделяет память, не очищает таблицу за пределами144 slots и не имеет блокировки/once guard.

Evidence.engine_api_prefix фиксирует соответствие первых144 указателей порядку закреплённого enginefuncs_s: index0@10222f48=pfnPrecacheModel,index1@10222f4c=pfnPrecacheSound, последний index143@10223184=pfnGetPlayerAuthId. Это структурное сопоставление header prefix, не наблюдение конкретных runtime адресов engine callbacks и не доказательство ABI всей более новой версии SDK. Именно initializer обосновывает используемый другими пакетами base10222f48; никакие значения callbacks из работающего процесса не читались.

## 0x100129d0 — CBasePlayer_BodyTargetRandomizedViewOffset

ECX=P, RET8: два stack DWORD — hidden output vector pointer по[EBP+8] и ignored source-vector reference по[EBP+c]. Второй вообще не читается. Полный EAX на нормальном выходе равен output pointer. Ghidra показывает один аргумент/void, скрывая ABI возврата Vector. Нет initial guards для out/this/pev, source direction не участвует в расчёте.

Сначала engine RandomFloat102230b4 с float bounds raw3f000000(0.5) и3f8ccccd(приближённое float1.1); ST0 округлить FSTPfloat32 r. После RNG взять свежий V и сохранить view_ofs.x/y/z в трёх locals. Затем fresh virtualfc(P,&localVector), concrete1000d4a0 при текущей CBasePlayer vtable. Этот helper вычисляет CENTER bounding box: для каждой оси float32(float32(absmax+absmin)*float0.5), возвращает EAX=&localVector, RET4. Это не просто player origin/eye position.

Caller использует фактически возвращённый pointer, не обязательно собственный local для произвольного override. Последовательно X,Y,Z: output[i]=float32(float32(savedViewOfs[i]*r)+returnedVector[i]) через MULSS/ADDSS. Нет FMA, отдельной случайности на каждую ось или clamp. View offsets берутся до виртуального callback и не перечитываются после него; center читается уже из его результата. Поэтому при callback mutation это смесь разных snapshots. Native stores/loads идут по оси, без предварительного снимка всего returnedVector; экзотическое aliasing нельзя превращать в гарантированный vector copy.

Один RNG вызывается даже при source referenceNULL/неиспользуемом и до virtualfc. Distribution/implementation engine RNG здесь не установлена. Для штатного binding получаем bbox center + view_ofs*r; реально видимый aim point и consumers описаны в server-monster-attack-policy. Он не меняет health/velocity/view_ofs и не выполняет trace/visible check сам.

## 0x100132a0 — Monster_ClassifyFromNativeClassField

ECX=M, plain RET, семь bytes MOV EAX,[ECX+350];RET. Возвращает полный raw DWORD m_iClass, без нормализации, NULL guard, enum-range clamp или virtual call. Native MONSTER save descriptor подтверждает имя и INTEGER10.

Concrete CSquadMonster slot50 закреплён RTTI/vtable; исходное предположение о player owner не подтверждается и не используется. Метод не возвращает одну постоянную классификацию для любого NPC: он читает live поле. Class policy setters и остальные overrides остаются в своих карточках; shared caller может получить произвольный signed/raw integer.

## 0x10013520 — Entity_NoCustomGibModelString

Три bytes XOR EAX,EAX;RET, полный DWORD0, без чтения ECX/state/arguments. Native slot214 подтверждён для CBasePlayer и CSquadMonster; в captured CGenericMonster slot214 другой target100b0690. Семантика0 в установленном caller — отсутствие custom model string_t, а не запрет всех gibs.

Existing dispatcher10089d40 в nonplayer ветви вызывает214, сохраняет EAX, проверяет ненулевой string_t и при0 переходит к blood-class predicates218/21c. Но штатный player первым d0!=0 уходит в отдельный player-gibs path и не обязан доходить до214 в ЭТОМ dispatcher. Поэтому наличие player binding не доказывает его фактический вызов во всех смертях. Утверждение относится к локальному constant-return body и конкретному применению result, не ко всем возможным callers.

## 0x100135a0 — CBasePlayer_IsNetClientConstantTrue

Шесть bytes MOV EAX,1;RET, полный DWORD1. CBasePlayer slotd4, без проверки network connection, health, deadflag, fake-client flag, user id или sockets. Название IsNetClient подтверждается SDK-сопоставлением и потребителем net-message eligibility; это свойство concrete implementation, не тест текущего соединения.

Caller10119810 в персональной ветви ProFont сначала проверяет recipient!=NULL, затем recipient.virtuald4()!=0; после этого MessageBegin destination8 с recipient.edict, BYTE style, STRING text,MessageEnd. При указанной player vtable этот gate проходит. Отправка/broadcast ветви, engine delivery и наличие реального клиента не гарантируются одним return1; другие vtables могут возвращать0. Метод не посылает сообщение самостоятельно.

## 0x100135c0 — CBasePlayer_IsSneakingByDeadline

ECX=P, plain RET, полный EAX0/1. Сначала fresh G.time в XMM0, XOR EAX,EAX; COMISS(now,[P+24f0]); SETAE AL. Истина только при ordered now>=m_tSneaking: equality проходит, unordered NaN в clock или deadline даёт0 при masked FP exceptions. В отличие от JA-гейтов некоторых weapons, NaN тут не разрешает состояние.

Читает только timer и clock: нет проверки кнопки, crouch/ground flags, скорости, stamina, alive state или animation. Результат соответствует SDK IsSneaking, но фактическое скрытное передвижение/звуки определяются callers и writers. Getter не меняет timer. Native XOR гарантирует нули в старших24bits, это не bool с неопределённым upper EAX.

## 0x100155b0 — CBasePlayer_StartSneakingSetPastDeadline

ECX=P, plain RET, concrete slotac. V-independent P24f0=float32(fresh G.time−float1.0), native SUBSS и literal101a1390. Соответствует SDK StartSneaking; нет аргументов, guards или callback/message.

Это назначение deadline, не непосредственная запись boolean. При обычном finite time следующий IsSneaking получает true без ожидания; точное сравнение зависит от фактического clock/FP values, NaN остаётся NaN и getter отвергает его. Не меняет скорость, stamina, duck flags или state машины движения. Вызвавшая игровая механика остаётся внешним контекстом.

## 0x10015600 — CBasePlayer_StopSneakingSetThirtySecondDeadline

ECX=P, plain RET, concrete slotb0. P24f0=float32(fresh G.time+float30.0), native ADDSS и literal101a1ef4. Соответствует SDK StopSneaking; timer назначается заново на каждом вызове, не max со старым deadline и не increment старого значения.

Getter станет true при ordered clock>=этого deadline, а не обязательно после нового StartSneaking. Нет отсчёта по frametime, собственного callback/reset или сетевого сообщения. Большие/NaN/infinite float значения обрабатываются штатным scalar arithmetic без дополнительной защиты. Реальная частота вызовов StopSneaking, save/restore TIME relocation и связь со звуками/AI требуют своих consumers; здесь подтверждены producers и reader без подмены оригинального30-секундного срока.

## Следующие границы

GiveFnptrsToDll теперь primary REVIEW, а не только вспомогательный источник144 API slots. Замыкание m_tSneaking включает оба найденных writers и getter, но не полный caller audit и не всю stealth систему. Generic-model getter100b0690, классификационные setters и inherited entity bodies имеют отдельные записи. Все прежние supports сохраняют свой статус; только восемь перечисленных primary увеличивают счётчик.
