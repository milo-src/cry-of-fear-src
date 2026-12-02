# Экспорты environmental entities и их private-data factories

Статический разбор оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять новых C-файлов: пять экспортных переходов и четыре фабрики. Существующая фабрика CEnvSpark10012700 повторно не засчитывается. Игровые механики за vtable показаны как следующая очередь, не как завершённый lifecycle.

[evidence.json](evidence.json) фиксирует10 C/10 ASM, пять экспортов непосредственно из PE EAT, пять RTTI chains и префиксы vtable по71 слоту. [capture.py](capture.py) воспроизводит чтение бинарника, [verify.py](verify.py) независимо сверяет секции PE, все byte rows, export name/ordinal/function slots и переходы. Первичные C и native bodies прочитаны автором; отдельного аналитика не было. Только статический анализ, без исполнения DLL, изменения ресурсов, игрового кода и commit.

## Общий точный контракт фабрик

Все четыре новых фабрики имеют cdecl(entvars* V),92 native bytes, результат private pointer в EAX. Если V==NULL, вызывают engine CreateEntity через10222f9c; при ненулевом edict V=edict+80h. Затем читают V.containingedict20ch. Ненулевой edict и его private7ch дают немедленный возврат существующего pointer без class check, замены vtable/pev или allocation.

Иначе engine PvAllocEntPrivateData10223044(edict,size), где size зависит от класса. Успех пишет только [E]=concrete vtable и [E+4]=V. Собственного zero-fill, вызова base constructor, Spawn/Precache или пользовательских параметров здесь нет. Нельзя на основании factory выводить полную инициализацию объекта; остальное принадлежит engine и последующим вызовам.

В каждом native теле подтверждены незащищённые failure paths: если CreateEntity возвращает NULL, остаётся dereference NULL+20ch; если private allocation возвращает NULL, ветвь a+54h делает XOR EAX,EAX и запись [EAX+4]=V. Ghidra iRam00000004 не является настоящей переменной игры, а void теряет успешный EAX return. Существующий object не проверяется на соответствие ожидаемому RTTI. Указатель edict==NULL всё ещё передаётся allocator, если V ненулевой.

Все пять exports — ровно5 native bytes E9 rel32. Ни одна запись не является PE forwarder: EAT RVA лежат вне export-directory range. Имя export, ordinal index, EAT slot и target сохранены в evidence. Pseudocode разворачивает factory, хотя export не содержит собственного тела allocation. Это два сохраняемых C-файла, а не две независимые реализации.

## 0x10016770 — env_spark_ExportThunk

PE export env_spark указывает10016770, затем JMP10012700. Сохраняет cdecl stack и EAX уже разобранной CEnvSpark factory; собственных side effects нет.

Support10012700 выделяетE4h, vtable101a5bc8, сохраняет V вE+4. RTTI CEnvSpark → CBaseEntity. Основные methods уже имеют REVIEW: Spawn100150e0, Precache10014550, KeyValue10013a10, Save100149a0, Restore10014770 и SparkCyclic/Start/Stop/Think/Wait10014b50/10014ba0/10014c10/10014c30/10014cb0. Эта новая карточка закрывает только экспортный переход, не начисляет повторно старые методы. Старое основание factory: analysis/server-queue-a/contract-extra.md.

## 0x100aa690 — env_blood_ExportThunk

PE export env_blood указывает100aa690; JMP1008f680,5 bytes, cdecl(entvars*) passthrough. Развёрнутая allocation в Ghidra относится к target factory.

Цель CBlood_ResolveOrCreatePrivateData1008f680: DCh bytes, vtable101c174c. Этот export не создаёт кровь и не читает damage/color/flags; эффекты находятся в следующих callbacks.

## 0x100aa6a0 — env_bubbles_ExportThunk

PE export env_bubbles указывает100aa6a0; JMP1008f6e0,5 bytes, cdecl(entvars*) passthrough. Возврат factory в EAX не преобразуется.

Цель CBubbling_ResolveOrCreatePrivateData1008f6e0: ECh bytes, vtable101c0be4. Здесь нет bubble messages, timer или проверки воды; эти действия не следуют из развёрнутого factory псевдокода.

## 0x100aa720 — env_funnel_ExportThunk

PE export env_funnel указывает100aa720; JMP10091900,5 bytes, cdecl(entvars*) passthrough. Не является самостоятельным Spawn.

Цель CEnvFunnel_ResolveOrCreatePrivateData10091900: F0h bytes, vtable101c1c3c. Фактическое наследование содержит CBaseDelay; это подтверждено RTTI, а не предположено по имени эффекта.

## 0x101004b0 — env_sound_ExportThunk

PE export env_sound указывает101004b0; JMP100fc770,5 bytes, cdecl(entvars*) passthrough. Экспорт не вызывает аудиосистему и не устанавливает room type.

Цель CEnvSound_ResolveOrCreatePrivateData100fc770: E4h bytes, vtable101de714. Назначение последующих Spawn/Think/KeyValue требует отдельного разбора; сам факт имени env_sound не определяет формат полей.

## 0x1008f680 — CBlood_ResolveOrCreatePrivateData

Создаёт или разрешает CBlood по общему factory контракту: размерDCh, vtable101c174c, EAX private object; native диапазон1008f680..1008f6db.

Allocation instruction1008f6b2 передаётDCh, concrete vtable store1008f6c8; native success и existing-private paths возвращают pointer. При allocation failure1008f6d4 выполняется запись NULL+4, а не безопасный return0. RTTI CBlood → CPointEntity → CBaseEntity, mdisp=0. Vtable links: Spawn1009c690, KeyValue100951c0, Use100a1d80; все три pending на момент этого пакета. Save/Restore наследуются10018000/10017f30. Ни blood direction, ни color не инициализируются этим телом.

## 0x1008f6e0 — CBubbling_ResolveOrCreatePrivateData

Создаёт или разрешает CBubbling по общему factory контракту: размерECh, vtable101c0be4, EAX pointer; native диапазон1008f6e0..1008f73b.

Allocation1008f712 передаётECh, vtable store1008f728, небезопасная allocation-failure запись1008f734. RTTI CBubbling → CBaseEntity, mdisp=0. Pending vtable links: Spawn1009c6f0, Precache10099060, KeyValue100952b0, Save1009abc0, Restore1009a3d0, ObjectCaps10098890, Use100a1f00. Factory не задаёт значения расширенных полей заDCh; их имена и defaults нельзя выводить из размера allocation.

## 0x10091900 — CEnvFunnel_ResolveOrCreatePrivateData

Создаёт или разрешает CEnvFunnel по общему factory контракту: размерF0h, vtable101c1c3c, EAX pointer; native диапазон10091900..1009195b.

Allocation10091932 передаётF0h, vtable store10091948, failure store10091954. RTTI CEnvFunnel → CBaseDelay → CBaseEntity, mdisp=0. Pending Spawn1009e610, Precache10099520, Use100a8d90. KeyValue101023c0, Save10102ac0, Restore10102850 уже разобраны как inherited CBaseDelay; их повторно не считать. Factory не вызывает эти base methods и не назначает delay, target или sprite index.

## 0x100fc770 — CEnvSound_ResolveOrCreatePrivateData

Создаёт или разрешает CEnvSound по общему factory контракту: размерE4h, vtable101de714, EAX pointer; native диапазон100fc770..100fc7cb.

Allocation100fc7a2 передаётE4h, vtable store100fc7b8, failure store100fc7c4. RTTI CEnvSound → CPointEntity → CBaseEntity, mdisp=0. Pending Spawn100fe960, KeyValue100fd470, Save100fe710, Restore100fde30, Think100ff800. Нет собственного Precache override в зафиксированном slot30 (1000df90). Factory не задаёт radius/roomtype и не настраивает звук.

## Очередь после сверки

Все9 карточек были без REVIEW до интеграции. Ранее закрытые CEnvSpark методы и factory не повторять. Приоритет следующего пакета: CBlood Spawn1009c690, KeyValue100951c0, Use100a1d80, затем связанные helpers; дальше CBubbling/CEnvFunnel/CEnvSound из таблиц выше. Привязка vtable сама по себе не закрывает методы: их C/native bodies, numeric behavior и callback ordering остаются для следующего анализа.

Справочные связи: [существующая фабрика искр](../server-queue-a/contract-extra.md), [CShower и TE_SPARKS](../server-spark-shower/contract.md). Никаких утверждений о полной восстановленной графике/аудио или сборке оригинального исходника этот пакет не делает.
