# Карта brush exports → factory → native class

Статический pass83, server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Шесть новых сохранённых C-файлов являются пятибайтовыми export JMP thunks. Их развёрнутый Ghidra C не означает шесть новых самостоятельных allocation implementations. В capture сохранены полные шесть thunk bodies, шесть existing factory bodies, шесть RTTI/vtables и шесть PE export records. Фабрики уже REVIEW и повторно не засчитываются. Игра не запускалась, исходники/ресурсы не менялись.

Все addresses/размеры hex, ordinals decimal. Цепь доказана export directory→E9 rel32→factory allocation/vptr→RTTI, а не только экспортным именем. Shared ABI: caller передаёт один stack pev pointer; thunk не трогает stack, ECX, регистры или return address. Factory заканчивается plain RET, возвращает private pointer в EAX; caller снимает свой аргумент. Нет extra CALL/RET уровня и нет Spawn в export.

| Export | Ordinal | Thunk | Factory | Bytes allocated | Vtable / RTTI |
|---|---:|---|---|---|---|
| func_conveyor |574|100124e0|1000fb00|e0|101a3a20 / CFuncConveyor|
| func_illusionary |581|10012500|1000fbc0|180|101a3b40 / CFuncIllusionary|
| func_monsterclip |584|10012510|1000fc20|e0|101a3d8c / CFuncMonsterClip|
| func_rotating |592|10012530|1000fc80|f8|101a3ebc / CFuncRotating|
| func_wall |603|10012560|1000fda0|e0|101a37e0 / CFuncWall|
| func_wall_toggle |604|10012570|1000fe00|e0|101a3900 / CFuncWallToggle|

## Общая factory policy и границы

Полные native фабрики имеют92 bytes и одинаковые ветви, отличаются allocation size и vptr literal. При ненулевом входном pev прочитать pev+20c (edict); если edict!=NULL и edict+7c private!=NULL, вернуть existing object без проверки RTTI/замены класса/перезаписи pev. Поэтому RTTI в таблице относится к НОВОЙ allocation, не гарантируется для existing-object fast path.

При NULL pev вызвать engine CreateEntity10222f9c; успешный edict преобразовать в pev=edict+80h. Затем общий путь при отсутствии private вызывает PvAllocEntPrivateData10223044(edict,size), success пишет [private]=vptr,[private+4]=pev, возвращает pointer. Ни classname, ни model, ни callbacks/timers, ни остальные поля private native factory не задаёт; allocation zero-fill policy engine не устанавливается этими stores. Factory не вызывает constructors/Spawn и не выполняет действие карты, обозначенное именем export.

Отказ CreateEntity оставляет NULL pev и далее вызывает unsafe dereference pev+20c. Отказ private allocation ведёт XOR EAX,EAX и store [EAX+4]=pev. Ghidra iRam00000004 — ошибочная глобальная интерпретация этого null-offset store. В реконструкции нельзя незаметно представлять этот оригинал безопасной returnNULL-фабрикой. Native explicit checks/опасные пути зафиксированы статически, не исполнены.

## 0x100124e0 — func_conveyor_ExportToCFuncConveyorFactory

PE func_conveyor ordinal574 → JMP1000fb00. Factory allocatione0/vtable101a3a20 подтверждает CFuncConveyor; thunk не устанавливает conveyor speed/направление и не вызывает Spawn.

Native bytes E9 1B D6 FF FF, длина5. Одна stack pev ссылка проходит без преобразования; применима общая factory policy выше. Runtime движение конвейера определяется другими callbacks, а не этим wrapper.

## 0x10012500 — func_illusionary_ExportToCFuncIllusionaryFactory

PE func_illusionary ordinal581 → JMP1000fbc0, allocation180/vtable101a3b40 → CFuncIllusionary. У этой factory размер отличается от wall-familye0; нельзя выбирать общий размер только по brush классу.

Native E9 BB D6 FF FF,5bytes. Thunk не меняет collision/render mode и не накладывает visibility policy. Семейство parents/virtuals определяется фактическим RTTI/vtable; allocation-only entry не заменяет последующий Spawn.

## 0x10012510 — func_monsterclip_ExportToCFuncMonsterClipFactory

PE func_monsterclip ordinal584 → JMP1000fc20, allocatione0/vtable101a3d8c → CFuncMonsterClip. Общий ABI caller-cleanup preserved, собственных writes/calls нет.

Native E9 0B D7 FF FF,5bytes. Это связь classname export с factory; collision flags/monster blocking не устанавливаются самим thunk. Existing private fast path не проверяет, что объект действительно CFuncMonsterClip.

## 0x10012530 — func_rotating_ExportToCFuncRotatingFactory

PE func_rotating ordinal592 → JMP1000fc80, allocationf8/vtable101a3ebc → CFuncRotating. Нельзя подменять f8 размеромe0 или тем же factory, который используется для статической стены.

Native E9 4B D7 FF FF,5bytes. Wrapper не запускает вращение, не создаёт звук и не записывает angular velocity; полный initialization/motion behavior находится в ранее разобранных class callbacks. Здесь завершается точная export/factory связь.

## 0x10012560 — func_wall_ExportToCFuncWallFactory

PE func_wall ordinal603 → JMP1000fda0, allocatione0/vtable101a37e0 → CFuncWall. Native E9 3B D8 FF FF,5bytes; входной pev argument остаётся на stack для target.

Factory отличается от CFuncWallToggle конкретным vptr при том же размере. Совпадение многих унаследованных slots не разрешает объединить имена exports или классы. Thunk не меняет frame/solid/effects.

## 0x10012570 — func_wall_toggle_ExportToCFuncWallToggleFactory

PE func_wall_toggle ordinal604 → JMP1000fe00, allocatione0/vtable101a3900 → CFuncWallToggle. Native E9 8B D8 FF FF,5bytes; нет отдельного конструирования в wrapper.

Это не alias на func_wall factory: vptr и RTTI отличаются. В частности captured slot5c=10010270, тогда как CFuncWall slot5c=10010240; поэтому найденное в pass82 правило frame-state для wall-family нельзя автоматически приписать toggle. Методы уже имеют собственные карточки; шесть factory supports и повторные vtables не дают нового зачёта.

## Дальнейшая очередь

Эти шесть exports больше не pending. Для продолжения использовать актуальные REVIEW/WORKBOARD, а не старые snapshots early-entity-owners со старыми labels. Полная runtime map loading sequence, allocation failure policy engine, polymorphic misuse и все class callbacks не объявляются проверенными только по этой цепочке. Исходные factories и их исторические descriptions не переписаны.
