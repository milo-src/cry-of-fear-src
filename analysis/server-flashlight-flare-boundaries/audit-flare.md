# PASS277 — flare particle sender, ownership boundary

Полностью прочитаны canonical C и 106 native instructions тела451B из оригинальной server DLL. Это статический sender, а не восстановленный renderer. Авторство класса и реальная достижимость вызова не установлены: полного совпадения1003e780 нет в CFlare vtable и raw LE32 pointer scan PE sections; bounded direct E8/E9 .text scan тоже не нашёл переходов. Эти отрицательные проверки не исключают computed pointers/external callers и не доказывают dead code. Имя ниже описательное, не восстановленное исходное имя.

## 0x1003e780 — Flare_SendWorldParticleSetIfLit

Если полный DWORD entvars+248 равен1, отправляет пять глобальных Particle сообщений для world-модели flare в фиксированном порядке.

Thiscall M, без stack arguments. [1003e780,1003e943),451B,106 инструкций. M.pev читается один раз для начального CMP [V+248],1. Любое другое значение, включая2/ffffffff/10001, выходит через POP ESI;RET без engine вызовов. Это точное равенство, не truthiness/bit test. EAX на этом выходе содержит исходный V, отдельный bool result не создаётся. NULL guards отсутствуют.

Lit path пять раз выполняет MessageBegin(2,current [10226490],NULL,NULL), IndexOfEdict(current [M.pev+20c]), WriteShort(full EAX index), WriteString(effect), WriteByte(0), WriteString("models/weapons/flare/w_flare.mdl"), WriteShort(0), MessageEnd(). Эффекты по порядку: aurora/signal.aur, aurora/blacksmoke.aur, aurora/flare_sparks.aur, aurora/flare_glow.aur, aurora/flare_extinguish.aur. Последний extinguish действительно отправляется на lit path; не удалять его исходя из названия. Перед каждым Begin перечитывается global message id. ПОСЛЕ каждого Begin заново читаются M.pev и edict, поэтому callback может изменить адрес следующего recipient index. State248 после входного gate не проверяется повторно. Model всегда фиксированный literal, не custom entity model. Никаких health/expiry/owner gates, writes state или отдельного сброса эффекта в этом теле нет.

API slots закреплены engine table10222f48: MessageBegin46→10223000, MessageEnd47→10223004, WriteByte48→10223008, WriteShort50→10223010, WriteString54→10223020, IndexOfEdict71→10223064. Последний не PEntityOfEntOffset: это именно index conversion. Raw fullDWORD передаётся WriteShort без явной маскиffff; сетевое сужение принадлежит engine API. Название Particle связывается существующим world/client-effects контрактом; runtime delivery/client Aurora processing здесь не исполнялись.

Аргументы cdecl снимаются объединённо: ADD ESP40h на1003e80f после второго WriteShort(index), ADD ESP48h на1003e8a7 после четвёртого Begin, ADD ESP40h на1003e937 перед последним End. Итого200 bytes аргументов. POP ESI на1003e93a восстанавливает register, затем1003e93b JMP [10223004] передаёт исходный return frame последнему MessageEnd. Это IAT tail call, не неразобранная jump table. Четыре предыдущих End — обычные CALL. Всего40 API invocations; последний API return value, если он имеется, не нормализуется. Изменение IAT между сообщениями влияет и на последний tail target.

Похожие сообщения присутствуют в уже разобранном CFlare Spawn1003ee20, но эта аналогия не устанавливает call edge и не позволяет объявить helper автоматически вызываемым при Spawn/Restore. Не добавлен виртуальный slot и не заявлена собственная persistence. Existing factory/Spawn/save/client contracts используются только как support и не засчитываются повторно.

# Проверки и пределы

Bounded native fixture интерпретирует всё тело:240 cases/6336steps/106of106instructions, с explicit engine mocks, произвольными DWORD state/message/index, callback мутациями pev/edict/id/state и заменой последнего IAT target. Точные packet events, call order, combined stack cleanup, сохранность nonvolatile registers и tail return frame проверены. Целевая DLL не загружалась/не запускалась; реальная достижимость sender, сеть, эффекты клиента и исходники с runtime parity не доказаны.
