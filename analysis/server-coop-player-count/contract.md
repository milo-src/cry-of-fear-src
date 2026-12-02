# CCoFPlayerCheck: маршрутизация событий по количеству игроков

PASS225. Статический разбор исходного hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Пять новых complete C/native bodies; восемь ранее разобранных helper bodies закреплены как support, без повторного подсчёта. Игра не запускалась, порт/ресурсы не менялись. Этот класс **не** PlayerCheckArea из223 и **не** readiness producer из224: здесь нет spatial bounds или записи готовности, только global count→named output.

Обозначения: T=private object, V=[T+4]=entvars, K=KeyValueData*, G=[10223188], S=[G+98], P=первый найденный classname player. Адреса и offsets hex. Класс0xec bytes; Tdc/e0/e4/e8 — четыре string_t, соответствующие player1trigger..player4trigger. V.spawnflags1a4,solid10c,effects118,v_angle74..7c,origin8. Имена factory/Spawn/Use/KeyValue предложены по native vtable и поведению, не восстановленные debug symbols.

## 0x100900a0 — GetClassPtr_CCoFPlayerCheck

Полный92-byte cdecl(pev) ensure-private factory. NULL pev→pfnCreateEntity10222f9c→edict+80 при успехе; nonNULL edict.private7c возвращается в EAX без проверки типа, Spawn или инициализации полей. Иначе pfnPvAllocEntPrivateData10223044(edict,0xec), vptr101ca6c0 и object+4=pev; EAX pointer despite void C. При failed allocation запись [NULL+4], при failed CreateEntity последующий NULL pev dereference: safe fallback не установлен.

RTTI COL101fedec,TypeDescriptor1021ebc8,`.?AVCCoFPlayerCheck@@`. Selected slots:2c→1009d250 Spawn;30→1000df90;34→10096030 KeyValue;38/3c→10018000/10017f30 base entity Save/Restore;40→1000df40; e0/e4→1000e2a0/1000e2b0 generic Think/Touch; e8→100a4b60 прямой Use. Поэтому отсутствие T80 callback store в Spawn не отключает Use: он вызывается через override.

Factory не устанавливает четыре own strings, таймеры, callback или validity guard. Базовые Save/Restore вvtable не доказывают сохранение Tdc..e8: собственная таблица/override этого класса не обнаружена в этих телах. Не добавлять serializer от CBaseToggle или от PlayerCheckArea по сходству назначений; broader persistence/map reload остаётся отдельной задачей.

## 0x10096030 — CCoFPlayerCheck_KeyValue

Полное319-byte thiscall(K),RET4. Case-sensitive exact keys player1trigger,player2trigger,player3trigger сопоставляются тремя inlined strcmp-подобными двухбайтовыми циклами; player4trigger проверяется1000aba0(key,literal), который возвращает **bool equal**, не strcmp difference. На совпадении pfnAllocString10223054(K.value8), затем полный EAX string_t в Tdc/e0/e4/e8 соответственно и K.handledc=1. Нулевой результат allocator не отсекается; повторный ключ перезаписывает прежний ID. В body нет number parsing, target validation, negative-count/default-target key или bounds computation.

Неизвестный key передаётся1000dba0(T,K), не101023c0 и не CBaseToggle_KeyValue. Support fallback разбирает свои inherited fields и при неизвестном ключе записывает K.handled=0; он не является no-op. Новый метод не делает отдельного reset handled до поиска и не проверяет NULL K/key/value. Четыре строки буквальны: `player1trigger`…`player4trigger`, а не `trigger_one`…`trigger_four` отдельного PlayerCheckArea.

## 0x1009d250 — CCoFPlayerCheck_Spawn

Полное71-byte thiscall body:10119fe0(T,&V.origin8) с двумя native аргументами, затем freshV.solid10c=0/SOLID_NOT, freshV.effects118=0x80/EF_NODRAW **полным присваиванием**, а не OR к прежним effects. После этого freshV.v_angle74..7c получает runtime shared vector10222f34..3c (QWORD+DWORD). Это viewing-angle field, не velocity, model angles или T callback pointer: разные object/entvars address spaces нельзя смешивать.

Shared vector не извлекается как константа из PE raw section; body копирует текущее runtime значение. SetOrigin helper проходит IsPlayer virtual check для player cache и engine SetOrigin; собственное тело не вызывает SetModel, SetSize, Precache, scheduler, Use, счётчик игроков или FireTargets. Movetype, nextthink, четыре own strings и spawnflags здесь не сбрасываются. Невидимость этого point entity подтверждается explicit EF_NODRAW assignment, в отличие от trigger readiness Spawn224.

## 0x100a4b60 — CCoFPlayerCheck_Use_DispatchPlayerCount

Полное179-byte thiscall(A,caller,type,value),RET10. Все четыре входных параметра игнорируются. Читает младший byte V.spawnflags1a4: bit1 (mask01) включён→1010a400(), иначе→1010a470(). Оба helper считают nonNULL client slots1..fresh G.maxClients с ordered exact V.fuser4_264==0 (оба signed zero включаются;NaN исключается); только первый дополнительно требует virtualbc/IsAlive!=0. Нет локальной проверки multiplayer, IsPlayer, team, bounds, master, cooldown, activator или readiness. Helpers сохранены как support из предыдущих проходов.

После count всегда10118460(NULL,`player`) — FindEntityByClassname; результатP должен быть nonNULL. Этот первый найденный player не обязан быть alive, входить в counted set либо совпадать с original activator. Исходный count сохранён в EDI до lookup. Нет player factory/ensure-private conversion здесь. Lookup выполняется даже для count0 или count>4; при NULL P немедленно выйти.

DEC EDI, unsigned CMP3/JA: только исходные counts1..4 входят в switch table100a4c14 с четырьмя targets100a4b9e/100a4ba6/100a4bae/100a4be2. Остальные32-bit значения, включая0/negative, не вызывают событие. Для1,2,4 читается Tdc/e0/e8; если выбранный string_t ненулевой —10101ff0(S+selected,P,P,USE_TOGGLE3,float+0.0). Оба activator и caller — найденныйP, не T и не аргументы Use. Имя преобразуется через freshG.stringBase после lookup; после dispatch local state не записывается.

Ветка3 особая и подтверждена raw instructions:100a4bae сравнивает **Tdc (player1trigger)** с0,100a4bb5 прыгает к return при0;100a4bce прибавляет **Te4 (player3trigger)** к S, затем FireTargets(S+Te4,P,P,3,0). Te4 не проверяется. Следовательно, player3trigger задан при player1trigger0→событие3 подавлено; player1trigger!=0 при player3trigger0→вызов общего dispatcher с pointerS. Это не опечатка Ghidra и не основание молча менять guard наTe4. Результат empty string зависит от общего FireTargets/resolver, здесь не гарантируется реальное действие на карте. Называть это доказанным намерением автора тоже нельзя.

Таблица поведения для корректного nonNULL P:count1→guard dc,targetdc;2→guard e0,targete0;3→guard dc,targete4;4→guard e8,targete8. После каждой попытки разрешены новые Use без local cooldown/one-shot/remove. Class name `playercheck` не означает, что оно ждёт прибытия игроков в область или само меняет уровень. В отличие от button223 caller/activator здесьP/P, а неbutton/button; в отличие от area223 нет trigger lifecycle/removal и count0 branch.

## 0x100aa4d0 — cof_playercheck_ExportThunk

Полный5-byte E9→100900a0, PE export ordinal484. Передаёт caller pev фабрике и сохраняет её результат/ABI. Развёрнутое C тело — Ghidra thunk expansion; отдельной повторной allocation/Spawn реализации здесь нет. Export→factory→vptr→KeyValue/Spawn/directUse установлены native bytes, RTTI и PE export directory.

Доказанный контракт данных: четыре literal KeyValue→четыре native offsets→switch selected output, с неправильным по симметрии guard именно в3-ветке. Механический рефакторинг в `if(target[count]) FireTargets(target[count],...)` изменил бы поведение original DLL. Для faithful reconstruction нужна явная сохранённая3-ветка либо отдельно согласованное исправление после восстановления.

# Проверки и остаточные вопросы

verify.py отдельно отображает PE секции, сверяет непрерывность и bytes каждого полного диапазона, selected instructions/branch destinations/direct-call inventory, factory template, RTTI slots, четыре jump-table entries, пять literals, engine API slots и PE export. Capture/write_notes/verify воспроизводятся; catalog integration сохраняет все прежние REVIEW и не считает support bodies снова. Это статическое доказательство; нет runtime или visual verification.

Открыты actual map/script callers и receiver chains, own string persistence across saves, meaning/producers fuser4 и участие конкретного найденногоP в игровой ситуации. Наличие класса в DLL не доказывает его использование конкретной картой; отсутствие reference в одном каталоге не доказывает неиспользование во всех pak/override/custom resources. Не очищать эти вопросы вместе с пятью теперь разобранными адресами.
