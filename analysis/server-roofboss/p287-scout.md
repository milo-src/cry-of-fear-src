# PASS287 scout — roof boss, flying head and map targets

**SCOUT ONLY, new REVIEW credit = 0.** Сначала прочитан текущий справочник: единственная REVIEW среди35 сохранённых функций этого семейства — `10068b50` (смерть головы), остальные34 pending. Итого6 979 байт сохранённых тел, из них6 625 pending и354 prior support. Отдельно найдено103 байта кода без saved C/catalog record. Этот scout не объявляет тела полностью разобранными.

Оригинальный серверный PE SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` только прочитан, не выполнялся. Canonical C headers задают диапазоны; каждый диапазон полностью декодирован bounded objdump и все байты/длины проверены через независимое PE32 RVA→raw mapping. Такое подтверждение границ не заменяет семантический разбор всех инструкций. JSON содержит35 native ranges сassembly/source hashes,93 raw pins, собственные vtable bindings, RTTI, descriptors и9 named exports.

## Identity and closure

| Class | Factory / allocation | vptr / parent | Slots / end | COL / TD / CHD |
|---|---|---|---|---|
| CRoofBoss | 0x10068630 / 0x3a0 | 0x101b7e08 / 0x101a4a3c | 145 / 0x101b804c | 0x101fb890 / 0x1021d8f4 / 0x101fb8a4 |
| CRoofBossHead | 0x10068690 / 0x370 | 0x101b7adc / 0x101a4a3c | 145 / 0x101b7d20 | 0x101fb834 / 0x1021d8d8 / 0x101fb848 |
| CInfoRoofBossTarget | 0x100685d0 / 0xdc | 0x101b8184 / 0x101a249c | 71 / 0x101b82a0 | 0x101fb8ec / 0x1021d90c / 0x101fb900 |

Boss/Head наследуют CBaseMonster→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity; Target наследует CPointEntity→CBaseEntity. Все обнаруженные PMD имеют mdisp0,pdisp−1,vdisp0; COL offset0 и hierarchy attributes0. В JSON закреплены24-байтные prefixes base descriptors, type names и arrays. Parent vptr Monster101a4a3c и PointEntity101a249c найдены через RTTI COL/type pointers и проверены полным сравнением слотов. После таблиц идут literals, а не новые function slots.

Boss имеет12 собственных отличий от Monster, Head8, Target2. **Все собственные отличия и все9 exports с roofboss в имени попали в сохранённый диапазон**; собственных методов за пределами него через эти два канала не обнаружено. Это ограниченное closure собственного списка, не доказательство отсутствия private helpers/indirect callbacks elsewhere. Унаследованные методы остаются support, не34 новыми процедурами.

| Class | Slot | Own target | Parent target |
|---|---|---|---|
| CRoofBoss | 0x2c | 0x10069810 | 0x1000e220 |
| CRoofBoss | 0x30 | 0x10069550 | 0x1000df90 |
| CRoofBoss | 0x38 | 0x100696e0 | 0x100c1ec0 |
| CRoofBoss | 0x3c | 0x10069660 | 0x100c19a0 |
| CRoofBoss | 0x50 | 0x100686f0 | 0x100132a0 |
| CRoofBoss | 0x6c | 0x100689e0 | 0x1008a330 |
| CRoofBoss | 0x11c | 0x10068960 | 0x100bf310 |
| CRoofBoss | 0x134 | 0x10068cd0 | 0x100c0430 |
| CRoofBoss | 0x1c0 | 0x100697a0 | 0x10014b30 |
| CRoofBoss | 0x1e8 | 0x100689d0 | 0x100bf850 |
| CRoofBoss | 0x22c | 0x10068750 | 0x100132c0 |
| CRoofBoss | 0x238 | 0x100694a0 | 0x10014050 |
| CRoofBossHead | 0x2c | 0x10069950 | 0x1000e220 |
| CRoofBossHead | 0x30 | 0x100695e0 | 0x1000df90 |
| CRoofBossHead | 0x38 | 0x10069740 | 0x100c1ec0 |
| CRoofBossHead | 0x3c | 0x100696a0 | 0x100c19a0 |
| CRoofBossHead | 0x50 | 0x10068710 | 0x100132a0 |
| CRoofBossHead | 0x64 | 0x10069b30 | 0x1008bc50 |
| CRoofBossHead | 0x6c | 0x10068b50 | 0x1008a330 |
| CRoofBossHead | 0x138 | 0x100689a0 | 0x100bf7f0 |
| CInfoRoofBossTarget | 0x2c | 0x100697b0 | 0x10102c40 |
| CInfoRoofBossTarget | 0x30 | 0x10069530 | 0x1000df90 |

Factory native подтверждает allocationsdc/3a0/370 и запись соответствующего vptr. Экспортные adapters имеют ровно5байт JMP кfactory, хотя Ghidra C показывает встроенное полное тело. NULL/allocation-failure branches требуют полного ABI разбора: native может обратиться кнулевому адресу; scout не исправляет их.

## Own persistence fields

| Class | Descriptor | Native name | Offset | Type / count / flags |
|---|---|---|---|---|
| CRoofBoss | 0x10212b30 | m_fNextAttackTime | 0x370 | 15 / 1 / 0 |
| CRoofBoss | 0x10212b40 | m_bHasAttacked | 0x36c | 12 / 1 / 0 |
| CRoofBoss | 0x10212b50 | m_flNextShoot | 0x374 | 15 / 1 / 0 |
| CRoofBoss | 0x10212b60 | m_bStartingAttack | 0x378 | 12 / 1 / 0 |
| CRoofBoss | 0x10212b70 | m_vMoveTarget | 0x38c | 7 / 1 / 0 |
| CRoofBoss | 0x10212b80 | m_bMoving | 0x398 | 12 / 1 / 0 |
| CRoofBoss | 0x10212b90 | m_fMoveTime | 0x39c | 15 / 1 / 0 |
| CRoofBoss | 0x10212ba0 | m_flNextMoveTime | 0x388 | 15 / 1 / 0 |
| CRoofBoss | 0x10212bb0 | m_flNextIdleSoundTime | 0x384 | 15 / 1 / 0 |
| CRoofBoss | 0x10212bc0 | m_fNextAttackSoundTime | 0x37c | 15 / 1 / 0 |
| CRoofBoss | 0x10212bd0 | m_bHasJustAttacked | 0x380 | 12 / 1 / 0 |
| CRoofBoss | 0x10212be0 | m_iZHeight | 0x368 | 10 / 1 / 0 |
| CRoofBossHead | 0x10212b10 | m_flStopAttack | 0x368 | 15 / 1 / 0 |
| CRoofBossHead | 0x10212b20 | m_flFlySpeed | 0x36c | 0 / 1 / 0 |

Boss table10212b30/count12; Head10212b10/count2. Save696e0/69740 и Restore69660/696a0 связывают их с CBaseMonster Save100c1ec0/Restore100c19a0. Native type12 относится кfour-byte serializer BOOLEAN, хотя gameplay может читать BYTE. Важно: Boss m_iZHeight368 — native type10 integer descriptor, но Think C трактует поле какfloat; сохранять точные raw/consumer operations, не нормализовать по имени. Head368 — time,36c — float.

Дополнительные candidate inherited monster descriptors pinned:10216e08 type4 m_hEnemy184 и10216f78 type8 m_vecEnemyLKP2f4. Имя/offset/type подтверждены raw; ancestry конкретной serializer table проверяется авторами отдельно. Head slots124→100bfc50,14c→100bc7e0,114→100882c0. Bossbc→10013550,114→100882c0,130→100bcdc0,1c0→100697a0.

## Saved functions and current status

Roles — маршрутизация по export/own slot/C, а не готовый behavioral contract. Классовая поправка:100689a0 и10069b30 — **Head**, хотя их полный разбор поручен группеA вместе сBoss. Collector1006a0c0 — cdecl сборinfo_roofboss_target, неdamage.

| Entry | Bytes | Class / role | Status | Group |
|---|---:|---|---|---|
| 0x100685d0 | 92 | CInfoRoofBossTarget: ensure-private factory | PENDING | root-identity |
| 0x10068630 | 92 | CRoofBoss: ensure-private factory | PENDING | root-identity |
| 0x10068690 | 92 | CRoofBossHead: ensure-private factory | PENDING | root-identity |
| 0x100686f0 | 17 | CRoofBoss: Classify override | PENDING | root-identity |
| 0x10068710 | 33 | CRoofBossHead: Classify owner-flags override | PENDING | root-identity |
| 0x10068740 | 9 | CRoofBossHead: DartTouch forwarding callback | PENDING | B |
| 0x10068750 | 97 | CRoofBoss: DeathSound override | PENDING | C |
| 0x100687c0 | 411 | CRoofBossHead: DieTouch collision/explosion callback | PENDING | B |
| 0x10068960 | 56 | CRoofBoss: HandleAnimEvent override | PENDING | A |
| 0x100689a0 | 45 | CRoofBossHead: IRelationship model predicate override | PENDING | A |
| 0x100689d0 | 3 | CRoofBoss: virtual1e8 constant-zero override; exact semantic name deferred | PENDING | A |
| 0x100689e0 | 354 | CRoofBoss: Killed override | PENDING | A |
| 0x10068b50 | 354 | CRoofBossHead: Killed; PRIOR REVIEW support only | PRIOR_REVIEW | prior-support |
| 0x10068cd0 | 1995 | CRoofBoss: MonsterThink override | PENDING | A |
| 0x100694a0 | 132 | CRoofBoss: PainSound override | PENDING | C |
| 0x10069530 | 24 | CInfoRoofBossTarget: Precache override | PENDING | C |
| 0x10069550 | 134 | CRoofBoss: Precache override | PENDING | C |
| 0x100695e0 | 117 | CRoofBossHead: Precache override | PENDING | C |
| 0x10069660 | 49 | CRoofBoss: Restore override | PENDING | root-identity |
| 0x100696a0 | 49 | CRoofBossHead: Restore override | PENDING | root-identity |
| 0x100696e0 | 95 | CRoofBoss: Save override | PENDING | root-identity |
| 0x10069740 | 95 | CRoofBossHead: Save override | PENDING | root-identity |
| 0x100697a0 | 14 | CRoofBoss: SetYawSpeed override | PENDING | root-identity |
| 0x100697b0 | 94 | CInfoRoofBossTarget: Spawn override | PENDING | C |
| 0x10069810 | 316 | CRoofBoss: Spawn override | PENDING | C |
| 0x10069950 | 362 | CRoofBossHead: Spawn override | PENDING | C |
| 0x10069ac0 | 43 | CRoofBossHead: StartDart callback | PENDING | B |
| 0x10069af0 | 50 | CRoofBossHead: StartTrack callback | PENDING | B |
| 0x10069b30 | 43 | CRoofBossHead: TakeDamage wrapper override | PENDING | A |
| 0x10069b60 | 1284 | CRoofBossHead: TrackTarget callback | PENDING | B |
| 0x1006a070 | 70 | CRoofBossHead: TrackTouch callback | PENDING | B |
| 0x1006a0c0 | 343 | shared-roofboss: info_roofboss_target bounded output collector; not damage | PENDING | A |
| 0x1006a290 | 5 | CInfoRoofBossTarget: export JMP factory | PENDING | root-identity |
| 0x1006a2a0 | 5 | CRoofBoss: export JMP factory | PENDING | root-identity |
| 0x1006a2b0 | 5 | CRoofBossHead: export JMP factory | PENDING | root-identity |

## Parallel author partition

Согласовано с уже запущенными root назначениями; группы не меняют общие/исторические файлы.

| Group | Functions / bytes | Task |
|---|---|---|
| A | 7 / 2 839 | Think, target collector, Boss death/event/zero plus Head relationship/damage wrappers |
| B | 6 / 1 867 | Head Dart/Track lifecycle and collision callbacks |
| C | 8 / 1 276 | Three spawns, three precaches, Boss death/pain sound methods |
| Root identity | 13 / 643 | Three factories, three exports, four Save/Restore, two Classify getters and SetYawSpeed |
| Prior support | 1 / 354 | Existing Head Killed10068b50, preserve historical REVIEW |

Проверить при полном разборе: Think local target buffer/переданныйcapacity96/index1 whencount0/1 поactual stack, signed/NaN comparisons, повторныеcallbacks, созданиеHead иEHANDLE, exact serializer widths. Scout не объявляет C local-array длину доказанной безопасной ёмкостью. Generic monsters/sound/renderer/traces из других контрактов остаются явными external boundaries.

## Unindexed native gap discovery

**1006a220..1006a287,103B**, отсутствует среди saved C и в текущем catalog. Полностью видимый bounded native отправляет два stop sound дляmouthidle1/2, затем tail-JMP10102c50. Это отдельный кодовый блок между collector иfactory exports. Ни одна из собственных vtables и matching exports на него не указывает. Scan raw PE sections не обнаружил exact absolute DWORD references; scan .text E8/E9 rel32 byte candidates тоже0. **Это не доказывает dead code, unreachable или принадлежность конкретному классу.**

Нужно отдельно запросить свежие REA procedure_info/decompile, выяснить function identity и возможную caller/relocation provenance. В JSON находится отдельный `unindexed_candidates`, без подмены denominator и без автоматически добавленной REVIEW. Не смешивать с34 pending из существующего каталога. Root уведомлён онаходке.

## Provenance and limits

Catalog snapshotSHA `afc5145be36fa1490583679f70e8bea28c5a4be7e98f7b1bf40e271f0c1ee9fd`; source indexSHA `26ee009f634397103deadcbdab5306eb2c63d9198079fc1cb9e503905364091e`. Полные data доступны в `p287-candidates.json`; sources и originals неизменны. Только два scout-файла записаны. Ни компилируемых исходников, ни runtime/visual parity, ни завершённостиBoss-системы этот scout не обещает. Пользовательский floor40% remaining weekly/operational stop45% соблюдается root; после этого scout агент останавливается.
