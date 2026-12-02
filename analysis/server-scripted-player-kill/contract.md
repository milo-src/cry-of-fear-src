# Сценарная смерть игроков: cof_killplayer

Статический pass152, оригинальный server `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Четыре новых полных тела C/native, один повторно проверенный helper. Это разбор бинарника, не восстановление компилируемых исходников и не проверка исполнения. Игра и ресурсы не менялись.

Обозначения: E — объект CCoFKillPlayer, P — private object из клиентского слота, V=[object+4] — entvars, G=[10223188]. Адреса и смещения hex. Native descriptors подтверждают `PLAYER+5b4=m_iDeathBits`, `V+164=health`, `V+1a4=spawnflags`, `V+74=v_angle`. RTTI: vtable101c76a0, COL101fe254, type1021e72c `.?AVCCoFKillPlayer@@`. Slots: 2c=Spawn1009d020, e8=Use100a42c0; 34/38/3c/40 унаследованы 1000dba0/10018000/10017f30/1000df40. Наличие этих bindings не доказывает полный цикл сохранения объекта.

## 0x1008fe60 — CCoFKillPlayer_Factory

Возвращает существующий private object либо выделяет DCh байт для CCoFKillPlayer и записывает vtable/entvars. Не вызывает Spawn, не обнуляет поля и не убивает игроков.

ABI cdecl, один аргумент V*, RET без immediate, результат EAX. Если V==NULL, вызвать engine CreateEntity через10222f9c; при ненулевом edict V=edict+80. Далее без защиты от NULL читать V.pContainingEntity+20c. При ненулевом edict и его private+7c вернуть существующий pointer без проверки класса и без перезаписи V. Иначе AllocEntPrivateData(edict,DCh) через10223044. При успехе записать [P]=101c76a0 и [P+4]=V. Неудачный CreateEntity оставляет последующее чтение через NULL; неудачное выделение приводит к записи V по адресу4. Это не безопасные NULL returns. Нет C++ construction/обнуления дополнительных полей в данном теле; поведение allocator отдельно.

## 0x1009d020 — CCoFKillPlayer_Spawn

Инициализирует невидимый нетвёрдый точечный объект в его текущем origin; spawnflags и состояние игроков не меняет.

ABI ECX=E, без stack-аргументов, RET. Вызывает10119fe0(E,&E.V.origin+8). Затем по свежим V пишет solid+10c=0 и effects+118=80h целиком, не OR. В V.v_angle+74..7c копирует runtime vector10222f34..3c: сначала QWORD, затем DWORD. Это не запись размера или bounds и не доказательство неизменного нулевого vector. Think/Use pointers здесь не назначаются: Use выбран vtable. Нет модели, precache, health reset, m_iDeathBits reset или изменения spawnflags.

## 0x100a42c0 — CCoFKillPlayer_Use_BroadcastDeathBitsAndKilled

При ненулевом активаторе обходит клиентские слоты, добавляет выбранные биты смерти, ставит HP=0 и напрямую вызывает Killed каждого найденного private object. Активатор не выбирает жертву; нулевые spawnflags тоже допускают убийство.

ABI ECX=E, четыре stack-аргумента Use(activator,caller,type,value), RET10h. Читается только наличие activator; сам pointer не разыменовывается. Caller, type и value не читаются: в том числе USE_OFF не предотвращает действие. При NULL activator сразу возврат. Цикл signed i=1..G.maxClients включительно; после каждого слота G/maxClients перечитываются. Helper10119680 повторно проверяет positive i и fresh maxClients, вызывает PEntityOfEntIndex(i), исключает NULL edict и free DWORD!=0, возвращает private+7c. NULL private пропускается. Нет IsPlayer, alive, deadflag, observer, distance, team, health, cooldown или mode проверки. Полученный pointer не преобразуется через player factory.

Для каждого P!=NULL идут шесть независимых TEST BYTE [E.V+1a4] с mask1,2,4,8,10h,20h. При установленном бите OR DWORD [P+5b4] тем же mask. Существующие и старшие биты сохраняются; mask40h и выше не копируются. Между успешными первыми пятью OR перечитывается E.V. Нельзя заменить это чтением spawnflags один раз для всего broadcast: callbacks предыдущего Killed могут менять E и следующих игроков. При отсутствии таких изменений результат для одного P эквивалентен `P.m_iDeathBits |= E.spawnflags & 0x3f`; это удобное описание, а не замена порядка native reads.

После битов current P.V.health+164 получает raw DWORD0 (+0.0f). Затем fresh P.vptr и P.V передаются thiscall `P.virtual6c(P.V,1)` с ECX=P. Attacker — собственные entvars жертвы, не activator, E или его entvars. Два аргумента снимает receiver; EAX результата не используется. В concrete CBasePlayer vtable101a4da8+6c это100e59f0, который при multiplayer delegates100e9230. Параметр1 принуждает обычный, не gib путь в уже разобранном SP Killed; MP body второй аргумент не использует. Вызов обходит TakeDamage, armor и его damage immunity gates; проверки/эффекты самого Killed остаются. Изменения после HP=0 не откатываются. После callback цикл продолжается со свежим G; E не защищён handle/serial и его удаление callback не обработано. Повторный Use может повторно вызвать Killed уже мёртвого P.

Связанные потребители разобраны в `analysis/server-player-death-entry/contract.md` и `analysis/server-player-multiplayer-death/contract.md`: bit1 подавляет death vocal при остальных разрешающих gates; bit2 подавляет SP HeadShield; bit8 подавляет SP красный fade; bit20h подавляет SP FallOver/замедление скорости и соответствующие поля. Это условные ветви потребителей, не общая гарантия отсутствия эффектов от других систем. Waterlevel>=3 добавляет27h, отдельные rules gates добавляют06h. Bit10h передаётся флагом в VGUIMenu35 отдельного WheelchairPlayerDeathThink (`analysis/server-wheelchair-possession/contract.md`). Полная семантика bit4, всех других consumers, сброса флагов и обычного PlayerDeathThink остаётся открытой; имена enum не выдумываются.

## 0x100aa3d0 — Export_cof_killplayer

PE export `cof_killplayer`, ordinal459, — один JMP1008fe60. Это регистрационный вход factory, а не сам обработчик смерти.

Сохраняет cdecl stack и результат целевой factory. Saved C повторяет тело factory из-за tail jump, но native содержит только пять байт E9. Экспорт, RTTI и vtable связывают classname→factory→Spawn/Use без предположения по одному имени. Spawn и Use не вызываются этим thunk; engine dispatch остаётся внешним.

## Авторские связи в оригинальных BSP

Закреплены полные hashes 12 выбранных BSP и точные bytes 27 entity records. Это статические настройки карт; они не доказывают, что цепочка будет исполнена в конкретном прохождении. Значения spawnflags ниже десятичные. Пропущенный ключ не объявляется доказанным runtime нулём.

| Карта | cof_killplayer: ordinal / targetname / spawnflags | Прямой авторский источник |
|---|---|---|
| c_attic |108 / deathuknow /39=27h|111 multi_manager multiyoudie2, deathuknow=1.02|
| c_doc_hallo_e3 |491 / killmeplsnoa /35=23h|490 multi_manager multikillmepls, killmeplsnoa=3|
| c_ending1b |174 / fuckingdie /39|173 trigger_once, target=fuckingdie|
| c_ending2b |174 / fuckingdie /39|173 trigger_once, target=fuckingdie|
| c_ending3b |174 / fuckingdie /39|173 trigger_once, target=fuckingdie|
| c_ending5 |157 / killmefuck /6|156 trigger_once, target=killmefuck; 235 env_fade имеет тот же targetname|
| c_hallo_cofbrony |44 / killhim /ключ отсутствует|49 multi_manager multideath, killhim=0|
| c_hallo_theevina |268 / kill_player /ключ отсутствует|270 multi_manager watery_death, kill_player=5|
| c_hole5 |125 / die /ключ отсутствует|45 и130 trigger_once, target=die; delay=1 и0.2|
| c_rumpel2 |54 / playerdeath /2|53 multi_manager multideath, playerdeath=7|
| c_subwaysick1 |292 / fuckingdie /39|291 trigger_once, target=fuckingdie|
| c_the_stairway5 |137 / hangkill /ключ отсутствует|148 и152 trigger_once, target=hangkill, movewith=hangar1_buttrain|

Общий targetname в c_ending5 требует сохранять множественную доставку события, а не превращать lookup в единственную ссылку на kill object. Порядок доставки, activator propagation, задержки managers/triggers и их достижимость здесь не проверялись. Полная исходная запись env_fade содержит duration=`0,1`; эта строка сохранена как есть, её интерпретация не подменена на 0.1.

## Оставшаяся работа

- Остальные writers/reset/save m_iDeathBits, включая события монстров1007b970 и1007d860; смежные calls пока только кандидаты, не закрытые функции.
- Полный native разбор обычного PlayerDeathThink100ea310 и всех death-bit consumers; существующая ранняя карточка не доказывает весь алгоритм.
- Engine entity dispatch, передача activator через authored trigger/manager цепочки и callback lifetime/reentrancy.
- Runtime parity, позднее восстановление исходников и клиентский вид смерти — отдельные задачи. Никаких изменений игры этим пакетом нет.
