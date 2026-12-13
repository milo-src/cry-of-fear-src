# PASS280 — five weapon persistence pairs (group C)

Полностью прочитаны все десять canonical C и десять complete native bodies: **720 bytes /300 instructions**. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; DLL не загружалась и не выполнялась. JSON закрепляет каждый диапазон, ASM/raw/hash, C SHA, все300 exact instruction points, native descriptors/literals и RTTI/slot evidence. Все десять карточек до интеграции pending; общие Weapon Save/Restore и generic serializers уже REVIEW и не пересчитываются.

## Общий ABI, независимо подтверждённый в каждом теле

W=this сохраняется ESI. Единственный stack argument — context; каждый выход RET4. Restore сохраняет EBP/ESI, Save ещё EDI; остальные callee-saved registers не изменяются. В обоих направлениях первым вызывается Weapon parent с original W и original context: Restore1011e7a0 либо Save1011ede0. TEST EAX,EAX проверяет полный DWORD: только0 останавливает цепь; любой ненулевой результат, включая80000000/ffffffff, продолжает. При нуле возвращается0 без derived helper. При успехе полный EAX derived helper передаётся наружу без нормализации, независимо от Ghidra void signature. Wrappers не гарантируют успешный файл по произвольному ненулевому EAX; native generic error semantics описаны в существующем serializer contract.

Restore после parent заново загружает context из [EBP+8] в ECX; четыре stack arguments `blockName,W,descriptor,count`, вызов ReadFields10117010, callee RET10h. Save до parent кеширует original context в EDI и сохраняет именно его для WriteFields1011adc0, даже если callback изменил caller argument slot. После parent Save читает fresh W.pev, затем fresh global10223188, затем fresh pev.targetname+1d0, затем global.stringbase+98. Ненулевой targetname выбирается как offset; при нуле читается classname по этому pev+0. Pointer=32-bit wrapping stringbase+offset. Даже classname0 даёт stringbase, а не NULL. Это **diagnostic ownerLabel**, а blockName — отдельный fixed literal.

Save подаёт ECX=original context, stack `ownerLabel,blockName,W,descriptor,count` в WriteFields1011adc0, callee RET14h. Между fresh reads и derived call external callback отсутствует; атомарный snapshot при concurrent writes не заявляется. Restore не вычисляет ownerLabel. Нет NULL/string-range guards, validation, clamp, post-restore actions, rollback или самостоятельных writes полям в этих wrappers; parent/serializer могут менять object. Derived failure не отменяет parent effects.

Native descriptors имеют stride16, type DWORD, name pointer, offset DWORD, signed16 count и flags16; здесь count каждого поля1/flags0. По уже REVIEW generic serializers type12 хранит/очищает **4 bytes**, как raw DWORD, не обязательно BYTE по префиксу m_b. Type10 integer DWORD; type15 relative-time float (вычитание/добавление save time выполняет generic layer). Нельзя улучшать найденные offsets, удалять duplicate descriptors или заменять widths по предполагаемым C++ типам.

## Native ownership and tables

Каждая пара найдена как два соседних native pointers в actual vtable slots+38/+3c и проверена через COL→type descriptor, CHD/base array. Все пять RTTI chains: own class→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity. Доказаны выбранные slots/RTTI, а не полная длина всех пяти таблиц или закрытие всех методов классов.

| Class | Actual vptr | COL / type descriptor | Native section | Descriptor / count |
|---|---|---|---|---|
| CRevolver | 101b703c | 101fb6dc /1021d870 | 101e67c4 | 1021b590 /5 |
| CRifle | 101b7470 | 101fb788 /1021d8a4 | 101e678c | 1021b680 /4 |
| CShotgun | 101b8e9c | 101fbaac /1021d998 | 101e6794 | 1021b6c0 /4 |
| CSwitchblade | 101bb808 | 101fc0c4 /1021db8c | 101e67a0 | 1021b700 /2 |
| CSyringe | 101bbb70 | 101fc120 /1021dba8 | 101e67b0 | 1021b720 /1 |

Native section text точно совпадает с class name в таблице. Полные CHD/base arrays/type names и pointers закреплены в JSON.

| Descriptor record | Native name | Offset | Type | Count / flags |
|---|---|---|---|---|
| 1021b590 | m_bReloading | 1fc | 12 | 1 /0 |
| 1021b5a0 | m_bWantToEndReload | 1fd | 12 | 1 /0 |
| 1021b5b0 | m_bInsertBullet | 1fe | 12 | 1 /0 |
| 1021b5c0 | m_flInsertTime | 200 | 15 | 1 /0 |
| 1021b5d0 | m_iRotation | 1f8 | 10 | 1 /0 |
| 1021b680 | m_bRaised | 106 | 12 | 1 /0 |
| 1021b690 | m_bWaitingToReload | 208 | 12 | 1 /0 |
| 1021b6a0 | m_iWantToEjectShell | 200 | 10 | 1 /0 |
| 1021b6b0 | m_flNextShellEjectTime | 204 | 15 | 1 /0 |
| 1021b6c0 | m_flNextReload | 1fc | 15 | 1 /0 |
| 1021b6d0 | m_fInSpecialReload | 1c8 | 10 | 1 /0 |
| 1021b6e0 | m_flNextReload | 1fc | 15 | 1 /0 |
| 1021b6f0 | m_flPumpTime | 1c4 | 15 | 1 /0 |
| 1021b700 | b_KnifeStance | 204 | 12 | 1 /0 |
| 1021b710 | m_iBloodAmount | 1f8 | 10 | 1 /0 |
| 1021b720 | b_HasUsed | 1fc | 12 | 1 /0 |

Revolver: три type12 records на1fc/1fd/1fe перекрываются при generic4-byte accesses; диапазон1fd..200 и диапазон1fe..201 пересекаются также с time200..203 (границы здесь включительные). Это исходный layout, не три независимых byte-sized save fields. Rifle m_bRaised действительно106, а не208. Shotgun первый и третий records буквально повторяют name pointer, offset1fc и type15; count4 нельзя заменить3. m_fInSpecialReload имеет type10 вопреки префиксу. Подробные имена и name pointers подтверждены напрямую байтами, а не угаданы по поведению оружий.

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

## Evidence and bounded tests

`author_capture_c.py` строит direct PE mapping, проверяет original hash, читает реальные поля и RTTI, pin-ит все native bytes и отдельно каждое из десяти тел. Class identities не назначены по соседству адресов или сходству C. Support-only dependencies1011ede0/1011e7a0/1011adc0/10117010 найдены в текущем catalog; canonical source SHA и их REVIEW references сохранены. Wire/token/entity behavior, inherited field completeness и возможности restore всей игровой сессии принадлежат существующим контрактам и не объявляются проверенными этими wrappers.

`fixtures_c.py`: **3840 cases /76800 steps /300 of300 instruction addresses**, actual decoded instructions, explicit mocks parent/read/write. Проверены full EAX, обе targetname ветви, fresh targetname/classname/pev/global/stringbase после reentrant parent, negative/wrapping offsets и сохранение original Save context в отличие от fresh Restore context. Native RET4 effect, return IP, caller canary и callee-saved registers проверяются. Это bounded wrapper test, не исполнение target, не actual serialization payload roundtrip и не доказательство корректности save-файла. Детали — `fixtures_c.md`.
