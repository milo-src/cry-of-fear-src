# PASS280 — пять пар weapon Save/Restore: группа A

Полностью прочитаны все десять canonical C и все оригинальные native bodies: **720 байт / 300 инструкций**. Каждый Restore занимает 49 байт, каждый Save — 95; точные правые исключённые границы сохранены в `audit-a.json`. Это статический разбор исходного бинарника, без исполнения DLL, изменения игры или утверждения о готовых восстановленных исходниках.

## Идентичность и границы доказательства

Пять точных строк блоков: `CCSAWP`, `CCSAug`, `CCSBomb`, `CCSElites`, `CCSFamas`. Названия методов ниже основаны на этих литералах и вызовах общего Weapon Save/Restore. Отдельно проверены все десять полных тел: сходство не заменяло чтение. В исходном PE нет ни одного точного LE32 pointer occurrence каждого из десяти entry; также отсутствуют точные RTTI strings `.?AV<name>@@` и `.?AU<name>@@` для этих пяти имён. Поэтому привязка этих методов к actual runtime vtable/class не установлена. Нельзя из отрицательного поиска заключать, что код мёртв, недостижим или что объект невозможно создать косвенно. Пустой `vtables` в JSON означает именно предел доказательства.

Оригинал: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `author_capture_a.py` заново связывает PE bytes, полный objdump, C SHA256, 25 raw pins, пять descriptor tables / восемь fields и dependencies. Справочник использован для уже REVIEW `1011ede0` / `1011e7a0` и `1011adc0` / `10117010`; повторный primary credit им не присваивается.

## Общий точный ABI, проверенный в каждом теле

Обозначения: M — исходный ECX объекта; V=[M+4]; G=[10223188]; S=[G+98]. Смещения объектов и адреса — hexadecimal, counts/type numbers ниже — decimal. Все десять методов thiscall с одним stack DWORD context, `RET 4`. Ghidra `void` теряет фактический результат: native возвращает полный EAX родителя при нуле либо полный EAX generic serializer, без нормализации к bool.

Restore сохраняет M в ESI и передаёт исходный caller context в `1011e7a0` (общий PlayerWeapon Restore). Только EAX==0 останавливает продолжение. При любом другом EAX, включая отрицательные signed значения, он заново читает `[EBP+8]` для ECX reader. Затем `10117010` получает четыре DWORD: `(blockName, M, table, count)`; callee снимает 16 байт. Restore не читает V/G/S, targetname/classname и не использует diagnostic owner label. Он сохраняет ESI/EBP; EBX/EDI не изменяет.

Save до parent call кеширует context в EDI, M в ESI и вызывает `1011ede0`. При EAX==0 возвращает 0 без чтения V/G/S. На успешном продолжении порядок native memory reads: свежий `[M+4]`, свежий global G, `[V+1d0]`, `[G+98]`; если targetname ненулевой, label=wrap32(S+targetname), иначе label=wrap32(S+[V+0]). Сам V читается один раз после parent. Между этими чтениями нет внешнего вызова. Селектор не проверяет содержимое строки: ненулевой handle на пустую строку всё равно побеждает classname. Нулевые оба handles дают S, а не NULL по специальному правилу. Signed-negative/high-bit handles тоже складываются modulo 2^32. Native ENTVARS descriptors `1021aae0` (`classname` offset0) и `1021af50` (`targetname` offset1d0) закреплены raw evidence.

Далее ECX=исходный EDI writer, а `1011adc0` получает пять DWORD `(ownerLabel, blockName, M, table, count)`; callee снимает 20 байт. Изменение caller argument внутри parent не меняет закешированный writer, но изменённые parent поля M/V/G читаются свежими. OwnerLabel — diagnostic argument, не имя блока и не target назначения. Save сохраняет EDI/ESI/EBP; EBX не изменяет.

Ни один wrapper не записывает собственные поля объекта, не выполняет post-load fixup, HUD/sound callback или rollback. Нет NULL guards, bounds checks, clamp, finite checks, строковой валидации либо защиты от overflow адресной суммы. Результат generic API не равен полной успешности save-file операции: уже разобранный writer возвращает 1 на обычном завершении даже после части низкоуровневых диагностик; reader возвращает 0 при mismatch block token, иначе обычно 1, но это не универсальная проверка целостности. Частичные изменения родителя не откатываются.

## Descriptor semantics и перекрытия

Все восемь records имеют native stride16, signed count1, flags0. Generic size table `1021b140` и ранее разобранный serializer подтверждают: type12 имеет ширину **4 байта**, а не 1, несмотря на имена `m_b...`; type10 также raw DWORD, type15 — четырёхбайтовое время относительно save-data time. Нельзя заменять сериализацию type12 на BYTE по имени поля или по отдельным gameplay byte consumers.

Особенно `CCSBomb`: m_bPlanting занимает `[1f8,1fc)`, m_bPlanted `[1f9,1fd)`, m_fPlantProgress `[1fc,200)`. Первые два поля перекрываются в `[1f9,1fc)` (3 байта); второе и время — в `[1fc,1fd)` (1 байт). Это сохранено как поведение исходных descriptors; «исправление» offsets/widths изменило бы исходный формат. Wrapper не разводит перекрытия и не делает нормализацию. Очистка/применение records определяется generic reader, не новым кодом этих десяти тел.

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

## Проверки и остаточные границы

`fixtures_a.py`: **PASS, 10 255 случаев / 205 010 шагов / все 300 инструкций**. Используются исходные декодированные инструкции, не отражение C алгоритма. Скрипт независимо сверяет SHA256 PE, все native bytes, свежий objdump, canonical C и raw pins перед интерпретацией. Проверены нулевые/ненулевые/high-bit parent и serializer results, обе name ветки, wrap32 handles, независимые изменения caller context/M.pev/G внутри явно mocked parent, полный EAX, порядок fresh reads, отсутствие own non-stack writes и отсутствие лишних object/global reads на early fail/Restore. Все нормальные RET4 применяются с проверкой callee-saved регистров, caller return sentinel и следующего caller DWORD.

Parent и generic serializer являются явными mocks; adversarial mutations показывают порядок чтений в wrapper, не утверждают, что обычный parent обязательно совершает каждую такую замену. Полное исполнение сериализаторов, формат контейнера, file I/O, корректность всех восстановленных runtime объектов и работоспособность сохранений игры остаются вне этого набора. Полное покрытие 300 инструкций не равно доказательству всей игры либо проценту восстановленных исходников. Подробные границы записаны отдельно в `fixtures_a.md`.
