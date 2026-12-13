# PASS280 B — десять собственных weapon Save/Restore wrappers

Полностью прочитаны все десять canonical C и оригинальные native тела: пять Restore по 49 байт и пять Save по 95 байт, всего **720 байт / 300 инструкций**. Границы справа исключены. `audit-b.json` содержит полный ASM/native hex, SHA исходного PE и C, 100 точных instruction points, 47 raw pins, собственные поля и доказательства связи с vtables. DLL и игра не исполнялись. Это восстановленный статический контракт, не компилируемые исходники и не runtime parity.

## Общий ABI и порядок, подтверждённые в каждом теле

Каждый метод получает ECX=W и один DWORD context в caller stack, сохраняет this в ESI, завершается RET4. Restore передаёт исходный аргумент родителю 1011e7a0 (известный PlayerWeapon Restore). Только EAX==0 прекращает выполнение; отрицательные и ненулевые старшие биты проходят, проверяется весь EAX. Затем reader перечитывается из [EBP+8] и становится ECX для 10117010. Его четыре DWORD: (immutable blockName, W, descriptorTable, descriptorCount); callee RET10. Возвращаемый полный EAX сохраняется без bool-нормализации. Ghidra `void` не отражает этот факт.

Save ещё ДО вызова родителя 1011ede0 (известный PlayerWeapon Save) сохраняет context в EDI; этот снимок становится ECX для 1011adc0 после успешного родителя. Он не перечитывается из caller slot. При EAX==0 немедленный возврат, без собственного чтения W.pev, globals или descriptor fields. После успеха заново читаются V=[W+4], G=[10223188], targetname DWORD[V+1d0] и S=[G+98]. Ненулевой targetname даёт ownerLabel=ADD32(S,targetname); только при точном нуле берётся classname DWORD[V+0] и ADD32(S,classname). Отрицательные offsets не отбрасываются, overflow не проверяется. Native ENTVARS descriptors 1021aae0 и 1021af50 подтверждают classname+0 и targetname+1d0; это не netname+1d4.

WriteFields1011adc0 получает пять DWORD: (ownerLabel, immutable blockName, W, descriptorTable, descriptorCount), this=cached writer; callee RET14. В обеих label-ветках полный EAX проходит через эпилог. OwnerLabel нужен общему writer для диагностики и не заменяет blockName, class RTTI или classname. Между чтением V/S и generic call нет дополнительных external callbacks; не следует придумывать reentrant изменения между обычными инструкциями. Различие fresh reader/cached writer проверено отдельной adversarial mutation caller slot в parent mock; это доказательство порядка wrapper, не заявление, что обычный parent обязательно меняет caller argument.

В самих wrappers нет записи собственных полей, NULL/type/string/lifetime guards, сброса таймеров/Think, HUD/модели/звука, post-load fixup или rollback. Родитель и generic serializer могут уже изменить объект, stream и token table; поздний отказ не возвращает их прежнее состояние. Parent failure пропускает собственный блок. Контекст NULL не фильтруется wrapper, но реальные callees могут разыменовать его — это не обещание безопасной обработки NULL.

## Общая serializer семантика (ранее REVIEW, не новые тела)

1011e7a0/1011ede0 обрабатывают общие 27 полей CBasePlayerWeapon после PlayerItem/base chain. 10117010/1011adc0 и low-level сериализаторы используются по существующим `analysis/server-spread-callers/contract.md` и `analysis/server-serializer/contract.md`.

Descriptor stride16: DWORD type, pointer name, DWORD object offset, signed WORD count, WORD flags. В этих пяти таблицах все count1, flags0. Raw size table1021b140 даёт для type10, type12 и type15 **4 байта**, независимо от `m_b` в имени и BYTE-доступов gameplay. Types10/12 пишут и восстанавливают raw DWORD; type15 — относительное время с native преобразованием относительно save-data time. Bool-нормализация 0/1 не выполняется generic serializer.

Writer проверяет raw all-zero, может пропускать нулевые поля и обычно возвращает EAX1 даже после своих void ошибок. Поэтому wrapper nonzero не доказывает транзакционный успех записи. Reader при несовпадении block token возвращает0 с rewind4 cursor; при совпадении сначала очищает допустимые поля по таблице, затем применяет records, возвращает1 несмотря на отдельные ошибки/unknown fields. Здесь flags0, значит global overlay не сохраняет старые значения собственных перечисленных полей. Частичные изменения родителя не откатываются. Порядок overlap при чтении определяется фактически применёнными records; wrapper не задаёт более сильную гарантию безопасности повреждённых сохранений.

## Принадлежность и ограничения доказательства

Для CM16 vptr101b2264: Save slot+38 в101b229c→1011f2c0, Restore slot+3c в101b22a0→1011eae0. COL101facfc→TD1021d530 содержит `.?AVCM16@@`. Для CMobile vptr101b26c8: Save101b2700→1011f320, Restore101b2704→1011eb20; COL101fada8→TD1021d55c содержит `.?AVCMobile@@`. Raw COL/TD/CHD/base array и первые64 байта vtable закреплены. Обе RTTI цепочки: собственный класс, CBasePlayerWeapon, CBasePlayerItem, CBaseAnimating, CBaseDelay, CBaseEntity. Полный extent этих vtables этим пакетом не заявляется.

Для трёх CCS имен доказаны exact blockName literals и descriptor references в обоих оригинальных телах. Поиск всех exact LE32 entry pointers во всех raw PE sections дал **ноль совпадений** для каждой из шести функций; exact RTTI type-name strings также отсутствуют во всём файле. Поэтому ниже CCSFlashbang/CCSG3SG1/CCSM4A1 — номинальные имена по section literals. Runtime vtable/class linkage, наличие используемого игрового weapon, достижимость или отсутствие динамических/вычисляемых ссылок не доказаны. Отсутствие прямых pointer occurrences не является доказательством невозможности исполнения.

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

## Проверки и оставшиеся границы

`fixtures_b.py`: **700 случаев / 14050 шагов / все 300 инструкций**, по70 случаев на каждый wrapper. Проверены обе label-ветки каждой Save, parent zero/nonzero full-EAX и generic result forwarding, unsigned pointer wrapping, отсутствие wrapper NULL guard, fresh reader/cached writer, изменённые parent callback pev/globals, сохранённые mutations после failures и RET4/caller frame. Generic serializers и base chain явно mocked, сами DLL/game не исполняются. Fixtures не воспроизводят generic wire format, реальные ошибки stream или runtime class construction; это уже закреплённые отдельные contracts либо внешние границы. `fixtures_b.md` содержит воспроизведение и ограничения. Все10 primary были проверены как pending перед началом PASS280; известные4 support bodies повторно не засчитываются.
