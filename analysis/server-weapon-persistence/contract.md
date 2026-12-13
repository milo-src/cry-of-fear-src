# Weapon persistence — original Save/Restore wrappers

PASS280. Полностью прочитаны30 ранее pending canonical C и соответствующие original native bodies:2160байт/900инструкций. Восстановлены статические контракты15пар Save/Restore; оригинальный DLL не выполнялся. Предлагаемые имена функций — аннотации, не найденные debug symbols.

## Навигация

- `metadata.md` и `metadata.json`: единая таблица15блоков/34descriptors, исходные имена/типы/offsets, перекрытия и точный повтор Shotgun. Семь пар имеют подтверждённые RTTI/vtable slots; восемь только section literal evidence.
- `audit-a.md/json`, `review-a.md`, `fixtures_a.py/md`: CCSAWP,CCSAug,CCSBomb,CCSElites,CCSFamas.
- `audit-b.md/json`, `review-b.md`, `fixtures_b.py/md`: CCSFlashbang,CCSG3SG1,CCSM4A1,CM16,CMobile.
- `audit-c.md/json`, `review-c.md`, `fixtures_c.py/md`: CRevolver,CRifle,CShotgun,CSwitchblade,CSyringe.
- `review-root.md`: независимое полное чтение30C/native и проверка metadata; `rea/`:30свежих Ghidra procedure_info к неизменному оригиналу.
- `capture.py`, `capture_metadata.py`, `author_capture_a.py/b.py/c.py`, `verify.py`: воспроизводимая привязка всех байтов/границ/зависимостей; `portability.json` различает хеши первоначальных scratch-файлов и нормализованных portable-файлов.

## Проверки и учёт

Три bounded instruction fixtures:14795случаев/295860модельных шагов/900из900инструкций30тел. Наборы используют фактические декодированные инструкции и явные mocks базовых и generic serializers. Проверены порядок чтений/вызовов, ABI/RET4, обе ветки diagnostic label, full EAX, zero failure, 32bit wrap и отсутствие wrapper rollback. Это не реальный save-file roundtrip, не исполнение DLL/игры и не runtime parity.

30новых REVIEW учитывают только эти wrappers. Общие Weapon Save1011ede0/Restore1011e7a0,WriteFields1011adc0/ReadFields10117010 были разобраны ранее и не пересчитываются. Пара CM16 ранее присутствовала только как support в PASS279, здесь получает самостоятельные карточки. Исторический пакет279 остаётся неизменным. Процент восстановленных компилируемых исходников пока не оценён; REVIEW coverage относится к сохранённым адресным записям.

## Важные границы для реконструкции

Не уменьшать native type12 с4байт до bool/BYTE, не устранять перекрытия и не удалять duplicate descriptor. Save сохраняет original writer context до parent, Restore перечитывает caller reader context после parent. Diagnostic ownerLabel выбирается из текущего targetname либо classname; это отдельный аргумент от section name. Parent success не обещает транзакционный успех всего сохранения. Восемь CS section names не доказывают наличие используемого runtime weapon/class; отсутствие прямых указателей также не доказывает мёртвый код.

## 0x1011e820 — CCSAWP_RestoreFields

Восстанавливает собственный блок `CCSAWP` после успешного общего PlayerWeapon Restore: 1 descriptor таблицы `0x1021b750`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011e820..0x1011e851`: 49 байт, 20 инструкций. Точный block pointer `0x101e6808`. Поля: `m_bZoomed`: type12, M+1f8, count1, flags0.

`1011e829` вызывает parent `1011e7a0` с исходным context; TEST полного EAX / JNE продолжает при любом ненулевом значении. Нулевая ветка заканчивается RET4 на `1011e834`. На `1011e837` reader ECX перечитывается из caller slot после parent, затем `1011e847` вызывает `10117010(blockName,M,table,1)`. Полный результат reader возвращается через RET4 на `1011e84e`. V, pooled names и собственные поля напрямую не читаются/не изменяются; общий ABI и отсутствие rollback описаны выше.

## 0x1011e860 — CCSAug_RestoreFields

Восстанавливает собственный блок `CCSAug` после успешного общего PlayerWeapon Restore: 1 descriptor таблицы `0x1021b740`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011e860..0x1011e891`: 49 байт, 20 инструкций. Точный block pointer `0x101e6800`. Поля: `m_bZoomed`: type12, M+1f8, count1, flags0.

`1011e869` вызывает parent `1011e7a0` с исходным context; TEST полного EAX / JNE продолжает при любом ненулевом значении. Нулевая ветка заканчивается RET4 на `1011e874`. На `1011e877` reader ECX перечитывается из caller slot после parent, затем `1011e887` вызывает `10117010(blockName,M,table,1)`. Полный результат reader возвращается через RET4 на `1011e88e`. V, pooled names и собственные поля напрямую не читаются/не изменяются; общий ABI и отсутствие rollback описаны выше.

## 0x1011e8a0 — CCSBomb_RestoreFields

Восстанавливает собственный блок `CCSBomb` после успешного общего PlayerWeapon Restore: 3 descriptors таблицы `0x1021b760`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011e8a0..0x1011e8d1`: 49 байт, 20 инструкций. Точный block pointer `0x101e6810`. Поля: `m_bPlanting`: type12, M+1f8, count1, flags0; `m_bPlanted`: type12, M+1f9, count1, flags0; `m_fPlantProgress`: type15, M+1fc, count1, flags0.

`1011e8a9` вызывает parent `1011e7a0` с исходным context; TEST полного EAX / JNE продолжает при любом ненулевом значении. Нулевая ветка заканчивается RET4 на `1011e8b4`. На `1011e8b7` reader ECX перечитывается из caller slot после parent, затем `1011e8c7` вызывает `10117010(blockName,M,table,3)`. Полный результат reader возвращается через RET4 на `1011e8ce`. V, pooled names и собственные поля напрямую не читаются/не изменяются; общий ABI и отсутствие rollback описаны выше.

## 0x1011e8e0 — CCSElites_RestoreFields

Восстанавливает собственный блок `CCSElites` после успешного общего PlayerWeapon Restore: 1 descriptor таблицы `0x1021b790`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011e8e0..0x1011e911`: 49 байт, 20 инструкций. Точный block pointer `0x101e6818`. Поля: `m_bRight`: type12, M+1f8, count1, flags0.

`1011e8e9` вызывает parent `1011e7a0` с исходным context; TEST полного EAX / JNE продолжает при любом ненулевом значении. Нулевая ветка заканчивается RET4 на `1011e8f4`. На `1011e8f7` reader ECX перечитывается из caller slot после parent, затем `1011e907` вызывает `10117010(blockName,M,table,1)`. Полный результат reader возвращается через RET4 на `1011e90e`. V, pooled names и собственные поля напрямую не читаются/не изменяются; общий ABI и отсутствие rollback описаны выше.

## 0x1011e920 — CCSFamas_RestoreFields

Восстанавливает собственный блок `CCSFamas` после успешного общего PlayerWeapon Restore: 2 descriptors таблицы `0x1021b7a0`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011e920..0x1011e951`: 49 байт, 20 инструкций. Точный block pointer `0x101e6824`. Поля: `m_bBurst`: type12, M+1f8, count1, flags0; `shoot_num`: type10, M+1fc, count1, flags0.

`1011e929` вызывает parent `1011e7a0` с исходным context; TEST полного EAX / JNE продолжает при любом ненулевом значении. Нулевая ветка заканчивается RET4 на `1011e934`. На `1011e937` reader ECX перечитывается из caller slot после parent, затем `1011e947` вызывает `10117010(blockName,M,table,2)`. Полный результат reader возвращается через RET4 на `1011e94e`. V, pooled names и собственные поля напрямую не читаются/не изменяются; общий ABI и отсутствие rollback описаны выше.

## 0x1011e960 — CCSFlashbang_Restore

После успешного восстановления общих weapon полей читает собственный блок `CCSFlashbang` с 4 descriptors и возвращает полный результат ReadFields. Диапазон [0x1011e960,0x1011e991), 49 байт; thiscall(W,reader), RET4. Принадлежность здесь номинальная по blockName; прямой runtime vtable linkage не найден.

В этом конкретном теле CALL1011e7a0 находится в 0x1011e969, full-EAX TEST в 0x1011e96e; при nonzero reader перечитывается из caller slot в 0x1011e977. CALL10117010 в 0x1011e987 получает (blockName=0x101e6830, W, table=0x1021b7c0, count=4); ECX=fresh reader. Parent zero выходит без этого вызова, generic zero возвращается без rollback. Собственные таблица и порядок:

| Descriptor | Native field name | W offset | Type | Byte interval, end excluded |
|---|---|---:|---:|---|
| 0x1021b7c0 | m_bPrimed | 0x1f8 | 12 | 0x1f8..0x1fc |
| 0x1021b7d0 | m_bThrown | 0x204 | 12 | 0x204..0x208 |
| 0x1021b7e0 | m_flGrenadeThrowTime | 0x1fc | 15 | 0x1fc..0x200 |
| 0x1021b7f0 | m_flRedrawTime | 0x200 | 15 | 0x200..0x204 |

В descriptor order идут primed, thrown, throw-time, redraw-time. Интервалы в порядке памяти 1f8..1fc,1fc..200,200..204,204..208 смежны и не перекрываются. Два bool-подобных имени не сокращают raw размер до байта; два времени сохраняются как type15. Gameplay flash/grenade logic или использование класса этими wrappers не восстановлены.

## 0x1011e9a0 — CCSG3SG1_Restore

После успешного восстановления общих weapon полей читает собственный блок `CCSG3SG1` с 1 descriptors и возвращает полный результат ReadFields. Диапазон [0x1011e9a0,0x1011e9d1), 49 байт; thiscall(W,reader), RET4. Принадлежность здесь номинальная по blockName; прямой runtime vtable linkage не найден.

В этом конкретном теле CALL1011e7a0 находится в 0x1011e9a9, full-EAX TEST в 0x1011e9ae; при nonzero reader перечитывается из caller slot в 0x1011e9b7. CALL10117010 в 0x1011e9c7 получает (blockName=0x101e6840, W, table=0x1021b800, count=1); ECX=fresh reader. Parent zero выходит без этого вызова, generic zero возвращается без rollback. Собственные таблица и порядок:

| Descriptor | Native field name | W offset | Type | Byte interval, end excluded |
|---|---|---:|---:|---|
| 0x1021b800 | m_iZoomLevel | 0x1f8 | 10 | 0x1f8..0x1fc |

Единственное поле — signed/int-подобное native type10 m_iZoomLevel, raw DWORD на W1f8. Wrapper не clamp-ит уровень zoom, не восстанавливает FOV и не вызывает анимацию. Допустимые gameplay значения не выводятся из descriptor.

## 0x1011e9e0 — CCSM4A1_Restore

После успешного восстановления общих weapon полей читает собственный блок `CCSM4A1` с 1 descriptors и возвращает полный результат ReadFields. Диапазон [0x1011e9e0,0x1011ea11), 49 байт; thiscall(W,reader), RET4. Принадлежность здесь номинальная по blockName; прямой runtime vtable linkage не найден.

В этом конкретном теле CALL1011e7a0 находится в 0x1011e9e9, full-EAX TEST в 0x1011e9ee; при nonzero reader перечитывается из caller slot в 0x1011e9f7. CALL10117010 в 0x1011ea07 получает (blockName=0x101e684c, W, table=0x1021b810, count=1); ECX=fresh reader. Parent zero выходит без этого вызова, generic zero возвращается без rollback. Собственные таблица и порядок:

| Descriptor | Native field name | W offset | Type | Byte interval, end excluded |
|---|---|---:|---:|---|
| 0x1021b810 | m_bSilencer | 0x1f8 | 12 | 0x1f8..0x1fc |

Единственное поле — m_bSilencer, type12/count1 на W1f8: generic serializer обрабатывает четыре байта, не один. Ненулевые биты не нормализуются в1. Модель/звук/действительность silencer не проверяются этим телом.

## 0x1011eae0 — CM16_Restore

После успешного восстановления общих weapon полей читает собственный блок `CM16` с 1 descriptors и возвращает полный результат ReadFields. Диапазон [0x1011eae0,0x1011eb11), 49 байт; thiscall(W,reader), RET4. RTTI/vtable связь подтверждена выше.

В этом конкретном теле CALL1011e7a0 находится в 0x1011eae9, full-EAX TEST в 0x1011eaee; при nonzero reader перечитывается из caller slot в 0x1011eaf7. CALL10117010 в 0x1011eb07 получает (blockName=0x101e67e4, W, table=0x1021b730, count=1); ECX=fresh reader. Parent zero выходит без этого вызова, generic zero возвращается без rollback. Собственные таблица и порядок:

| Descriptor | Native field name | W offset | Type | Byte interval, end excluded |
|---|---|---:|---:|---|
| 0x1021b730 | b_BurstMode | 0x200 | 12 | 0x200..0x204 |

Собственный b_BurstMode на W200 имеет native type12/count1 и generic width4. PASS279 gameplay wrappers читали/писали BYTE W200; это не основание уменьшать serializer width. Соседние три байта сохраняются/восстанавливаются вместе с младшим байтом. Обработка очереди и scheduler остаётся в отдельных ранее разобранных gameplay функциях. Эта пара была support-only в PASS279 и здесь впервые является primary.

## 0x1011eb20 — CMobile_Restore

После успешного восстановления общих weapon полей читает собственный блок `CMobile` с 3 descriptors и возвращает полный результат ReadFields. Диапазон [0x1011eb20,0x1011eb51), 49 байт; thiscall(W,reader), RET4. RTTI/vtable связь подтверждена выше.

В этом конкретном теле CALL1011e7a0 находится в 0x1011eb29, full-EAX TEST в 0x1011eb2e; при nonzero reader перечитывается из caller slot в 0x1011eb37. CALL10117010 в 0x1011eb47 получает (blockName=0x101e6784, W, table=0x1021b540, count=3); ECX=fresh reader. Parent zero выходит без этого вызова, generic zero возвращается без rollback. Собственные таблица и порядок:

| Descriptor | Native field name | W offset | Type | Byte interval, end excluded |
|---|---|---:|---:|---|
| 0x1021b540 | m_bPhoneCall | 0x204 | 12 | 0x204..0x208 |
| 0x1021b550 | m_bDisabled | 0x1f9 | 12 | 0x1f9..0x1fd |
| 0x1021b560 | m_bWaitingToFix | 0x1f8 | 12 | 0x1f8..0x1fc |

Порядок таблицы: m_bPhoneCall W204, m_bDisabled W1f9, m_bWaitingToFix W1f8. Все type12/count1, generic size4. Интервалы Disabled[1f9,1fd) и Waiting[1f8,1fc) перекрываются на трёх байтах [1f9,1fc); PhoneCall[204,208) отдельно. Generic writer видит перекрывающиеся raw DWORD и следует порядку descriptors; reader очищает эти интервалы и применяет record writes. При неконсистентных/переставленных records поздняя запись может менять общие байты. Нельзя разносить их на независимые bool или молча исправлять offsets. Контракт не утверждает, что обычный сохранённый coherent snapshot обязательно портится.

## 0x1011eb60 — CRevolver_Restore

После восстановления общего состояния оружия читает собственный блок `CRevolver` с пятью native descriptors.

Полный диапазон [1011eb60,1011eb91),49 bytes/20 instructions. Thiscall(context),RET4. Parent1011e7a0, EAX0 выходит сразу. После ненулевого результата fresh [EBP+8] становится reader ECX; ReadFields10117010 получает literal101e67c4,W,table1021b590,count5. Полный EAX reader возвращается без bool conversion. Все пять records, включая перекрывающиеся type12, передаются как есть; wrapper не исправляет флаги, rotation или insert time и не вычисляет owner label.

## 0x1011eba0 — CRifle_Restore

После Weapon Restore читает четыре собственных поля `CRifle`.

Диапазон [1011eba0,1011ebd1),49 bytes/20 instructions. Thiscall(context),RET4. Parent1011e7a0 предшествует всему derived чтению; full EAX0 возвращается сразу. Для успеха reader получает fresh stack context, literal101e678c,W,table1021b680,count4. m_bRaised106 сохраняется в исходной таблице; wrapper не заменяет offset, не поднимает винтовку и не выбрасывает гильзу. Возвращается полный derived EAX.

## 0x1011ebe0 — CShotgun_Restore

Читает блок `CShotgun` с исходным повтором descriptor m_flNextReload.

Диапазон [1011ebe0,1011ec11),49 bytes/20 instructions. Parent1011e7a0, full-zero early return; fresh stack context, literal101e6794,W,table1021b6c0,count4 в10117010. Оба одинаковых records присутствуют в одном вызове, не сливаются wrapper. Общий reader занимается matching/clearing/decoding; здесь нет собственной reload/pump логики. Все выходы RET4 и сохраняют полный EAX последнего выполненного helper.

## 0x1011ec20 — CSwitchblade_Restore

Восстанавливает собственный блок стойки ножа и количества крови после базового оружия.

Диапазон [1011ec20,1011ec51),49 bytes/20 instructions. Parent1011e7a0; после успеха fresh context и четыре аргумента literal101e67a0,W,table1021b700,count2 в10117010. Native b_KnifeStance204 type12 и m_iBloodAmount1f8 type10 остаются неизменными descriptors. Никакого clamp, stance animation или дополнительного reset; полный derived EAX и RET4.

## 0x1011ec60 — CSyringe_Restore

Читает единственный собственный флаг использованного шприца после Weapon Restore.

Диапазон [1011ec60,1011ec91),49 bytes/20 instructions. Parent1011e7a0; при ненулевом полном EAX читает context повторно и вызывает10117010(literal101e67b0,W,table1021b720,1). b_HasUsed1fc имеет native type12/count1; wrapper не лечит игрока и не сбрасывает флаг вручную. Parent failure пропускает derived call; оба выхода RET4, EAX не нормализуется.

## 0x1011eea0 — CCSAWP_SaveFields

Сохраняет собственный блок `CCSAWP` после успешного общего PlayerWeapon Save: 1 descriptor таблицы `0x1021b750`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011eea0..0x1011eeff`: 95 байт, 40 инструкций. Точный block pointer `0x101e6808`. Поля: `m_bZoomed`: type12, M+1f8, count1, flags0.

`1011eea5` кеширует writer в EDI; parent `1011ede0` вызывается на `1011eeab`. При EAX==0 RET4 на `1011eeb7` пропускает весь собственный блок. После успеха `1011eeba` читает свежий V, `1011eebd` — G, `1011eec9` — targetname, `1011eecf` — S. Ненулевой targetname складывается с S на `1011eedf`; нулевая ветка читает classname и складывает на `1011eeef`. Оба пути вызывают `1011adc0(label,blockName,M,table,1)` с сохранённым writer ECX, возвращая полный EAX через отдельные RET4. Позднее изменение caller slot родителем не меняет writer; own fields не записываются.

## 0x1011ef00 — CCSAug_SaveFields

Сохраняет собственный блок `CCSAug` после успешного общего PlayerWeapon Save: 1 descriptor таблицы `0x1021b740`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011ef00..0x1011ef5f`: 95 байт, 40 инструкций. Точный block pointer `0x101e6800`. Поля: `m_bZoomed`: type12, M+1f8, count1, flags0.

`1011ef05` кеширует writer в EDI; parent `1011ede0` вызывается на `1011ef0b`. При EAX==0 RET4 на `1011ef17` пропускает весь собственный блок. После успеха `1011ef1a` читает свежий V, `1011ef1d` — G, `1011ef29` — targetname, `1011ef2f` — S. Ненулевой targetname складывается с S на `1011ef3f`; нулевая ветка читает classname и складывает на `1011ef4f`. Оба пути вызывают `1011adc0(label,blockName,M,table,1)` с сохранённым writer ECX, возвращая полный EAX через отдельные RET4. Позднее изменение caller slot родителем не меняет writer; own fields не записываются.

## 0x1011ef60 — CCSBomb_SaveFields

Сохраняет собственный блок `CCSBomb` после успешного общего PlayerWeapon Save: 3 descriptors таблицы `0x1021b760`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011ef60..0x1011efbf`: 95 байт, 40 инструкций. Точный block pointer `0x101e6810`. Поля: `m_bPlanting`: type12, M+1f8, count1, flags0; `m_bPlanted`: type12, M+1f9, count1, flags0; `m_fPlantProgress`: type15, M+1fc, count1, flags0.

`1011ef65` кеширует writer в EDI; parent `1011ede0` вызывается на `1011ef6b`. При EAX==0 RET4 на `1011ef77` пропускает весь собственный блок. После успеха `1011ef7a` читает свежий V, `1011ef7d` — G, `1011ef89` — targetname, `1011ef8f` — S. Ненулевой targetname складывается с S на `1011ef9f`; нулевая ветка читает classname и складывает на `1011efaf`. Оба пути вызывают `1011adc0(label,blockName,M,table,3)` с сохранённым writer ECX, возвращая полный EAX через отдельные RET4. Позднее изменение caller slot родителем не меняет writer; own fields не записываются.

## 0x1011efc0 — CCSElites_SaveFields

Сохраняет собственный блок `CCSElites` после успешного общего PlayerWeapon Save: 1 descriptor таблицы `0x1021b790`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011efc0..0x1011f01f`: 95 байт, 40 инструкций. Точный block pointer `0x101e6818`. Поля: `m_bRight`: type12, M+1f8, count1, flags0.

`1011efc5` кеширует writer в EDI; parent `1011ede0` вызывается на `1011efcb`. При EAX==0 RET4 на `1011efd7` пропускает весь собственный блок. После успеха `1011efda` читает свежий V, `1011efdd` — G, `1011efe9` — targetname, `1011efef` — S. Ненулевой targetname складывается с S на `1011efff`; нулевая ветка читает classname и складывает на `1011f00f`. Оба пути вызывают `1011adc0(label,blockName,M,table,1)` с сохранённым writer ECX, возвращая полный EAX через отдельные RET4. Позднее изменение caller slot родителем не меняет writer; own fields не записываются.

## 0x1011f020 — CCSFamas_SaveFields

Сохраняет собственный блок `CCSFamas` после успешного общего PlayerWeapon Save: 2 descriptors таблицы `0x1021b7a0`. Идентичность подтверждена литералом блока, runtime vtable привязка не установлена.

Полный диапазон `0x1011f020..0x1011f07f`: 95 байт, 40 инструкций. Точный block pointer `0x101e6824`. Поля: `m_bBurst`: type12, M+1f8, count1, flags0; `shoot_num`: type10, M+1fc, count1, flags0.

`1011f025` кеширует writer в EDI; parent `1011ede0` вызывается на `1011f02b`. При EAX==0 RET4 на `1011f037` пропускает весь собственный блок. После успеха `1011f03a` читает свежий V, `1011f03d` — G, `1011f049` — targetname, `1011f04f` — S. Ненулевой targetname складывается с S на `1011f05f`; нулевая ветка читает classname и складывает на `1011f06f`. Оба пути вызывают `1011adc0(label,blockName,M,table,2)` с сохранённым writer ECX, возвращая полный EAX через отдельные RET4. Позднее изменение caller slot родителем не меняет writer; own fields не записываются.

## 0x1011f080 — CCSFlashbang_Save

После успешного сохранения общих weapon полей пишет собственный блок `CCSFlashbang`, используя targetname либо classname только как diagnostic ownerLabel. Диапазон [0x1011f080,0x1011f0df), 95 байт; thiscall(W,writer), RET4. Принадлежность здесь номинальная по blockName; прямой runtime vtable linkage не найден.

Writer сохраняется в EDI в 0x1011f085 до CALL1011ede0 в 0x1011f08b. Full-EAX zero прекращает wrapper; nonzero приводит к свежим W.pev и stringbase reads. V.targetname+1d0 выбирается при любом ненулевом DWORD; иначе V.classname+0. ADD32 имеет исходное wraparound поведение. CALL1011adc0 находится в 0x1011f0c4 для targetname и 0x1011f0d4 для classname; ECX=cached writer, пять args (computed ownerLabel, blockName=0x101e6830, W, table=0x1021b7c0, count=4). Descriptor count и точный порядок те же, что в парной Restore выше. Generic return не нормализуется, собственные поля wrapper не меняет и на failures не откатывает.

В descriptor order идут primed, thrown, throw-time, redraw-time. Интервалы в порядке памяти 1f8..1fc,1fc..200,200..204,204..208 смежны и не перекрываются. Два bool-подобных имени не сокращают raw размер до байта; два времени сохраняются как type15. Gameplay flash/grenade logic или использование класса этими wrappers не восстановлены.

## 0x1011f0e0 — CCSG3SG1_Save

После успешного сохранения общих weapon полей пишет собственный блок `CCSG3SG1`, используя targetname либо classname только как diagnostic ownerLabel. Диапазон [0x1011f0e0,0x1011f13f), 95 байт; thiscall(W,writer), RET4. Принадлежность здесь номинальная по blockName; прямой runtime vtable linkage не найден.

Writer сохраняется в EDI в 0x1011f0e5 до CALL1011ede0 в 0x1011f0eb. Full-EAX zero прекращает wrapper; nonzero приводит к свежим W.pev и stringbase reads. V.targetname+1d0 выбирается при любом ненулевом DWORD; иначе V.classname+0. ADD32 имеет исходное wraparound поведение. CALL1011adc0 находится в 0x1011f124 для targetname и 0x1011f134 для classname; ECX=cached writer, пять args (computed ownerLabel, blockName=0x101e6840, W, table=0x1021b800, count=1). Descriptor count и точный порядок те же, что в парной Restore выше. Generic return не нормализуется, собственные поля wrapper не меняет и на failures не откатывает.

Единственное поле — signed/int-подобное native type10 m_iZoomLevel, raw DWORD на W1f8. Wrapper не clamp-ит уровень zoom, не восстанавливает FOV и не вызывает анимацию. Допустимые gameplay значения не выводятся из descriptor.

## 0x1011f140 — CCSM4A1_Save

После успешного сохранения общих weapon полей пишет собственный блок `CCSM4A1`, используя targetname либо classname только как diagnostic ownerLabel. Диапазон [0x1011f140,0x1011f19f), 95 байт; thiscall(W,writer), RET4. Принадлежность здесь номинальная по blockName; прямой runtime vtable linkage не найден.

Writer сохраняется в EDI в 0x1011f145 до CALL1011ede0 в 0x1011f14b. Full-EAX zero прекращает wrapper; nonzero приводит к свежим W.pev и stringbase reads. V.targetname+1d0 выбирается при любом ненулевом DWORD; иначе V.classname+0. ADD32 имеет исходное wraparound поведение. CALL1011adc0 находится в 0x1011f184 для targetname и 0x1011f194 для classname; ECX=cached writer, пять args (computed ownerLabel, blockName=0x101e684c, W, table=0x1021b810, count=1). Descriptor count и точный порядок те же, что в парной Restore выше. Generic return не нормализуется, собственные поля wrapper не меняет и на failures не откатывает.

Единственное поле — m_bSilencer, type12/count1 на W1f8: generic serializer обрабатывает четыре байта, не один. Ненулевые биты не нормализуются в1. Модель/звук/действительность silencer не проверяются этим телом.

## 0x1011f2c0 — CM16_Save

После успешного сохранения общих weapon полей пишет собственный блок `CM16`, используя targetname либо classname только как diagnostic ownerLabel. Диапазон [0x1011f2c0,0x1011f31f), 95 байт; thiscall(W,writer), RET4. RTTI/vtable связь подтверждена выше.

Writer сохраняется в EDI в 0x1011f2c5 до CALL1011ede0 в 0x1011f2cb. Full-EAX zero прекращает wrapper; nonzero приводит к свежим W.pev и stringbase reads. V.targetname+1d0 выбирается при любом ненулевом DWORD; иначе V.classname+0. ADD32 имеет исходное wraparound поведение. CALL1011adc0 находится в 0x1011f304 для targetname и 0x1011f314 для classname; ECX=cached writer, пять args (computed ownerLabel, blockName=0x101e67e4, W, table=0x1021b730, count=1). Descriptor count и точный порядок те же, что в парной Restore выше. Generic return не нормализуется, собственные поля wrapper не меняет и на failures не откатывает.

Собственный b_BurstMode на W200 имеет native type12/count1 и generic width4. PASS279 gameplay wrappers читали/писали BYTE W200; это не основание уменьшать serializer width. Соседние три байта сохраняются/восстанавливаются вместе с младшим байтом. Обработка очереди и scheduler остаётся в отдельных ранее разобранных gameplay функциях. Эта пара была support-only в PASS279 и здесь впервые является primary.

## 0x1011f320 — CMobile_Save

После успешного сохранения общих weapon полей пишет собственный блок `CMobile`, используя targetname либо classname только как diagnostic ownerLabel. Диапазон [0x1011f320,0x1011f37f), 95 байт; thiscall(W,writer), RET4. RTTI/vtable связь подтверждена выше.

Writer сохраняется в EDI в 0x1011f325 до CALL1011ede0 в 0x1011f32b. Full-EAX zero прекращает wrapper; nonzero приводит к свежим W.pev и stringbase reads. V.targetname+1d0 выбирается при любом ненулевом DWORD; иначе V.classname+0. ADD32 имеет исходное wraparound поведение. CALL1011adc0 находится в 0x1011f364 для targetname и 0x1011f374 для classname; ECX=cached writer, пять args (computed ownerLabel, blockName=0x101e6784, W, table=0x1021b540, count=3). Descriptor count и точный порядок те же, что в парной Restore выше. Generic return не нормализуется, собственные поля wrapper не меняет и на failures не откатывает.

Порядок таблицы: m_bPhoneCall W204, m_bDisabled W1f9, m_bWaitingToFix W1f8. Все type12/count1, generic size4. Интервалы Disabled[1f9,1fd) и Waiting[1f8,1fc) перекрываются на трёх байтах [1f9,1fc); PhoneCall[204,208) отдельно. Generic writer видит перекрывающиеся raw DWORD и следует порядку descriptors; reader очищает эти интервалы и применяет record writes. При неконсистентных/переставленных records поздняя запись может менять общие байты. Нельзя разносить их на независимые bool или молча исправлять offsets. Контракт не утверждает, что обычный сохранённый coherent snapshot обязательно портится.

## 0x1011f380 — CRevolver_Save

После сохранения Weapon записывает пять собственных descriptors револьвера.

Диапазон [1011f380,1011f3df),95 bytes/40 instructions. Original context кешируется EDI до1011ede0; full-zero parent result возвращается сразу. Успех читает fresh pev/global/targetname/stringbase и zero-only classname fallback, затем1011adc0(original context; ownerLabel,101e67c4,W,1021b590,5). Обе label ветви полностью прочитаны. Native перекрытия type12/time сохраняются без упаковки или исправления. Full helper EAX возвращается, RET4.

## 0x1011f3e0 — CRifle_Save

Записывает четыре собственных поля винтовки с фактическим offset106 для m_bRaised.

Диапазон [1011f3e0,1011f43f),95 bytes/40 instructions. Parent1011ede0 с original W/context, EAX0 ранний выход. После parent fresh targetname/classname выбирают лишь diagnostic label. Fixed block101e678c, objectW, table1021b680,count4 передаются1011adc0 с original EDI context; reentrant замена caller context не меняет этот receiver. Нет проверок полей/eject time; full EAX,RET4.

## 0x1011f440 — CShotgun_Save

Записывает shotgun block с четырьмя records, включая повтор m_flNextReload.

Диапазон [1011f440,1011f49f),95 bytes/40 instructions. После1011ede0 успех использует fresh owner label, literal101e6794,W,1021b6c0,count4 и cached context. Descriptor order0,1,2,3 сохраняется: wrapper не дедуплицирует запись1fc. Сами wire records формирует уже REVIEW writer. Нет rollback parent state при derived failure; полный EAX,RET4.

## 0x1011f4a0 — CSwitchblade_Save

Сохраняет knife stance и blood amount как два собственных native fields.

Диапазон [1011f4a0,1011f4ff),95 bytes/40 instructions. Cached context в EDI переживает parent1011ede0. На success свежий label выбирается targetname!=0, иначе classname, с32-bit wrapping S+offset. WriteFields получает101e67a0,W,1021b700,count2 после ownerLabel. Flags/count/type не преобразуются; full parent failure0 либо полный writer EAX, все выходы RET4.

## 0x1011f500 — CSyringe_Save

Сохраняет единственный собственный b_HasUsed после базового Weapon state.

Диапазон [1011f500,1011f55f),95 bytes/40 instructions. Parent1011ede0; после full nonzero result fresh label и fixed block101e67b0,W,table1021b720,count1 передаются1011adc0, receiver=original EDI context. Нулевой classname не превращается в NULL, а даёт stringbase. Wrapper сам не меняет флаг и не определяет дальнейший расход предмета; полный EAX/RET4.
