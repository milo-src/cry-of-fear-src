# CPendulum: создание, параметры, Spawn и сохранения

Статический пакет PASS44: ровно семь новых локальных контрактов исходного server hl.dll. Игра и DLL не исполнялись. Основание — полные saved C и машинные тела, независимое отображение PE, RTTI, таблицы полей, экспорт и вызовы движка. SHA256 исходного модуля: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Уровень REVIEW относится к указанным телам; это не утверждение о полной реконструкции движка или корректности любых повреждённых сохранений.

Навигация: [управление и физика маятника](../server-pendulum-control/contract.md), [родительские связи и таймеры](../server-parent-tree/contract.md), [общий serializer](../server-serializer/contract.md). Исторические документы не изменены. `capture.py` воспроизводит исходные bytes и ASM; `write_notes.py` строит семь карточек из разделов ниже; `verify.py` независимо проверяет PE, диапазоны, поля, ветки, ABI и соответствие карточек. Замороженный pending-baseline.json привязан к окончательному PASS43, поэтому повторная проверка не зависит от последующей интеграции каталога.

Обозначения: M — объект, V=[M+4] — указатель entvars, E=[V+20c] — edict, G=[10223188], S=[G+98] — строковая база. `f32` обозначает отдельное округление float32. Адреса и offsets шестнадцатеричные. Движковая таблица10222f48 и её144 DWORD связаны с GiveFnptrsToDll100b4aa0 и закреплённым eiface.h; slots0/2/5/21/28/61/63/67 — PrecacheModel/SetModel/SetSize/CreateEntity/SetOrigin/AlertMessage/PvAllocEntPrivateData/AllocString. Эти callbacks остаются внешними: их побочные эффекты нельзя выкидывать или подменять чистыми присваиваниями.

RTTI подтверждает CPendulum: vtable101a407c, COL101f88dc. Полная захваченная таблица заканчивается после offset118; по101a4198 уже лежит строка CPendulum. Важные slots:14→10017210,2c→Spawn100118a0,34→KeyValue100107f0,38→Save10011180,3c→Restore10010ec0,40→ObjectCaps10010980. Slots4/8 ведут к10017110/1000e1f0, d0→false1000db80, e0→Think dispatcher1000e2a0, e4→прямой Touch10012070, e8→Use dispatcher1000e2e0. Наличие записи RopeTouch в M7c само по себе не доказывает её достижимость через прямой override e4.

Собственная save-таблица10211490 содержит восемь записей в исходном порядке; у всех count1 и flags0:

| Поле | Offset M | Type | Значение операции сериализации |
|---|---:|---:|---|
| m_accel | dc | 0 | raw float DWORD |
| m_distance | e0 | 0 | raw float DWORD |
| m_time | e4 | 15 | float относительно времени save-data |
| m_damp | e8 | 0 | raw float DWORD |
| m_maxSpeed | ec | 0 | raw float DWORD |
| m_dampSpeed | f0 | 0 | raw float DWORD |
| m_center | f4 | 7 | raw vec3, 12 bytes |
| m_start | 100 | 7 | raw vec3, 12 bytes |

Имена и типы подтверждены raw descriptors; center/start здесь угловые векторы, не position type8 и не получатели landmark-поправки. ENTVARS1021aae0 содержит102 descriptors, BASE10211760 —22; в них отдельно закреплены именованные поля pev и callbacks M78/M7c/M80. Размер выделения объекта10c покрывает m_start до108 включительно.

## 0x1000fe60 — CPendulum_CreateOrReuse

Фабрика CPendulum возвращает существующую private-часть edict либо выделяет268 bytes и задаёт vtable и pev. ABI cdecl(V), обычный RET, EAX — указатель объекта при штатном возврате; ESI/EBP сохраняются. Полное native тело92 bytes, без вызова Spawn или общего конструктора.

При V==NULL вызывает engine CreateEntity(slot21); ненулевой E преобразует в V=E+80. При NULL E не возвращает ошибку, а оставляет V==NULL и затем читает [V+20c]. Для ненулевого E=[V+20c] читает E.private по+7c: ненулевое значение немедленно возвращается через EAX, без проверки RTTI, замены vtable, записи pev или вызова Spawn. Это самостоятельная ветка повторного использования, которую испортила объединённая структура Ghidra.

В остальных случаях вызывает PvAllocEntPrivateData(slot63,E,10c), включая E==NULL. При ненулевом результате пишет [result]=101a407c и [result+4]=V; остальные байты здесь не обнуляются. При NULL результата выполняет XOR EAX,EAX и запись [EAX+4]=V, то есть обращение по адресу4. Это не присваивание нормальной глобальной переменной iRam00000004 и не безопасная обработка allocation failure. Наличие этих инструкций подтверждено; достижимость отказа движкового allocator и последствие на реальном процессе не проверялись.

## 0x10012520 — func_pendulum_ExportThunk

Экспорт func_pendulum — ровно пять native bytes E9, хвостовой переход к фабрике1000fe60. PE EAT: ordinal586, name_index585. Собственного stack frame, allocation, Spawn и дополнительных stores в этом теле нет.

Входной cdecl аргумент V и итоговый EAX передаются фабрике без изменения, возврат делает фабрика. Развёрнутое saved C повторяет логику фабрики, но это представление декомпилятора, а не второй машинный constructor body. Имя export и class binding подтверждены раздельно EAT и RTTI. Упаковка/регистрация этого экспорта движком остаётся за пределами локального thunk.

## 0x100118a0 — CPendulum_Spawn

Spawn задаёт ось, solid/movetype, origin и модель, затем при ненулевой дистанции вычисляет ускорение и угловой центр, устанавливает стартовый таймер и callbacks. ABI thiscall(M), обычный RET; осмысленного EAX результата не устанавливает. Полное тело398 bytes. Порядок side effects перед early return и свежие чтения V после callbacks являются частью контракта.

Сначала cdecl AxisDir10101e00(V). Этот helper меняет movedir44..4c только если все три компоненты ordered-equal соответствующим компонентам изменяемого глобального вектора10222f34..3c. При отличии или unordered/NaN оставляет movedir как есть, без нормализации. При совпадении low-byte spawnflags&40 выбирает(0,0,1), иначе &80 выбирает(1,0,0), иначе(0,1,0). Глобальный вектор расположен в zero-filled virtual хвосте .data (offset73524 при raw size64512); это начальное состояние PE, не доказательство неизменного runtime zero.

После AxisDir читает V заново: V.solid10c=(~(uint32(spawnflags1a4)>>1))&4, затем через свежий V пишет movetype108=7. Следуют SetOrigin10119fe0(M,&freshV.origin08) и engine SetModel(E,S+freshV.modelb8); после SetOrigin вновь загружаются V и G. SetOrigin сначала вызывает M.virtuald0; для конкретного CPendulum это false1000db80, поэтому player-extension запись не выполняется, но engine SetOrigin(slot28) вызывается. Нет собственного PrecacheModel, проверки model string или отброса SetModel для distance0.

Лишь после SetModel загружает distance=M.e0 и выполняет ordered-zero test: +0 и -0 завершают Spawn. NaN продолжает вычисления. Такой early return не сбрасывает speed, старые M78/M7c/M80, m_time или расчётные поля. При ненулевой/NaN дистанции проверяет speed=V.speed1fc: только ordered ±0 заменяется100.0f(42c80000), после этого V и distance перечитываются. Для NaN speed default не применяется.

Ускорение сохраняется в M.dc как `f32(f32(speed*speed)/f32(absBits(distance)+absBits(distance)))`: absBits — ANDPS с7fffffff, не условная смена знака. M.ec получает raw speed; M100..108 копируют V.angles50..58. HalfDistance вычисляется отдельной double операцией `f32(double(distance)*0.5)` (MULSD, затем CVTPD2PS). Каждая компонента center — `f32(f32(V.movedir[i]*halfDistance)+V.angles[i])`; это последовательные MULSS/ADDSS, без FMA. Ограничений finite/range/positive здесь нет.

При low-byte spawnflags&1 сначала M78=SUB_CallUseToggle100014b0, затем virtual8(M,0.1f), где аргумент имеет bits3dcccccd. Этот wrapper вызывает virtual4 с flag0; точная scheduler логика уже закреплена в control-пакете. После возврата V перечитывается. Затем V.speed=+0, M80=PendulumUse10010990; после свежего V чтения флаг2 назначает M7c=RopeTouch10010f00. Если флаг2 отсутствует, старый M7c не очищается. m_time и m_dampSpeed не инициализируются этим Spawn. SUB_CallUseToggle позднее передаёт useType3, activator/caller=M и value0 в virtuale8; сам Spawn Use синхронно не вызывает.

## 0x100107f0 — CPendulum_KeyValue

KeyValue последовательно распознаёт точные case-sensitive byte-ключи distance, axes и damp, меняет только соответствующее поле и помечает запись обработанной; всё остальное передаёт базовому1000dba0. ABI thiscall(M,K), RET4, сохранены EBX/ESI/EDI/EBP; K+4 key, K+8 value, K+c handled. Возвращаемый EAX не является boolean результата обработки.

Для distance(101a41a4) вызывает cdecl1016f5ec(value), затем FSTP32 в M.e0 и handled=1. Для axes(101a4010) вызывает cdecl1011a6c0(V+44,value), затем handled=1. Для damp(101a41b0) результат parser в x87 умножается на double0.001 по101a1de0, и лишь затем FSTP32 сохраняет M.e8; handled=1. Здесь нет clamp знака, damping interval, NaN, бесконечности или нормализации axis.

Полный19-byte wrapper1016f5ec подтверждён отдельно, хотя saved C по этому адресу отсутствует: cdecl(input) передаёт(input,NULL) в1016da44 и возвращает его x87 результат. Внутренность parser1016da44 и CRT locale/overflow/invalid-text semantics здесь не восстановлены. Ghidra FID_conflict__atof и wchar_t* не являются доказательством wide-character parsing; собственные ключи и vector scanner работают с bytes.

Полный vector helper1011a6c0 копирует source до NUL в локальный128-byte buffer без локальной проверки длины, затем до трёх раз вызывает тот же numeric wrapper и FSTP32 компонент. Собственный scanner ищет только ASCIIspace20 или NUL, двигаясь по одному byte; последовательные пробелы не схлопывает. После NUL на компоненте0/1 обнуляет оставшиеся DWORD. Реакция numeric parser на ведущие пробелы остаётся его границей; её нельзя заменять предположением о поведении split. Stack cookie проверяется на выходе; NULL arguments локально не проверяются.

Неизвестный ключ передаётся напрямую1000dba0 с теми же M/K. Базовый helper распознаёт movewith→engine AllocString→M18, skill→Ghidra-идентифицированный atoi1016b55e→M60, style→тот же atoi→M64; handled1 для этих трёх, иначе handled0. Подробные CRT ограничения atoi не заявлены заново. Вызов базового KeyValue не является Delay-specific обработкой и не вызывает Spawn.

## 0x10010980 — CPendulum_ObjectCaps

ObjectCaps всегда возвращает EAX0, но перед возвратом при ненулевом [M14] вызывает virtual40 этого связанного объекта. ABI thiscall(M), обычный RET; полный код15 bytes. Связь M14 с родителем подтверждена BASE descriptor и parent-tree контрактом.

Callback вызывается с ECX=[M14], его EAX отбрасывается явным XOR EAX,EAX после вызова. Нельзя заменить тело голым return0, потеряв side effects родительского callback. Нет проверки типа, циклов parent links или защиты от некорректного указателя. При NULL parent виртуального вызова нет.

## 0x10011180 — CPendulum_Save

Save записывает базовые ENTVARS/BASE, затем восемь собственных полей блока CPendulum, сохраняя native EAX результата и RET4. ABI thiscall(M,writer); writer остаётся исходным stack argument и сохраняется в EDI, M в ESI. Ghidra void не отражает фактический возврат. Полное тело95 bytes.

Сначала прямой10018000(M,writer). При EAX0 сразу возвращает0. Базовый Save сначала вызывает M.virtual14, здесь10017210: ordered-equal pev.nextthink104 и cached M5c ничего не меняет; неравенство, включая unordered, записывает M58=f32(f32(nextthink-cached)+M58), затем M5c=raw nextthink. Далее WriteEntvars1011ad70("ENTVARS",freshV) с table1021aae0,count102, затем WriteFields(owner,"BASE",M,10211760,22). Это доказанная последовательность ENTVARS→BASE, без отдельного Delay блока.

После успеха базового вызова собственный Save заново читает V и G.stringbase. OwnerLabel=S+V.targetname1d0 при ненулевом targetname, иначе S+V.classname0. Вызывает thiscall WriteFields1011adc0 на исходном writer с пятью stack args `(ownerLabel,"CPendulum",M,10211490,8)`; оба варианта выбора owner возвращают EAX без изменения. OwnerLabel, название блока и field names — разные строки; owner используется serializer для диагностики function pointers, а не как имя собственного блока.

Native WriteFields сначала подсчитывает all-zero fields и пишет record с именем CPendulum и DWORD числом непустых полей, затем записи полей в порядке descriptor. All-zero проверяется по bytes: float -0 не пропускается как +0. Type0 пишет raw4; type7 пишет raw12 без landmark; type15 m_time перед записью делает SUBSS `f32(value-saveData.time550)` при ненулевом save-data pointer, иначе копирует значение. Исходный M.e4 не меняется. Нулевое raw m_time может быть пропущено ещё до вычитания времени. Полный собственный набор имеет flags0,count1; сортировка по другим правилам или sentinel-преобразование таймера здесь не предусмотрены.

Record header имеет LE16 payload size и LE16 token index; за ним payload. WriteFields устанавливает EAX=1 на обычном возврате даже после внутренних diagnostic/overflow: result1 не доказывает целостность сохранения. BufferData10116140 при signed used+n>capacity сообщает overflow, ставит used=capacity и не пишет payload/не двигает cursor; внешнего boolean failure эта цепь не распространяет. Save не выполняет rollback уже записанных базовых блоков. Общие token dictionary, engine symbol-name lookup, полный memcpy/CRT и upstream save-data ownership остаются границами общего serializer-контракта.

## 0x10010ec0 — CPendulum_Restore

Restore сначала восстанавливает базовую часть, затем читает собственный блок CPendulum; возвращает EAX каждого фактически выбранного пути с RET4. ABI thiscall(M,reader), полное тело49 bytes. Не вызывает Spawn, не пересчитывает accel/center и не запускает Use заново.

Прямой10017f30(M,reader) читает ENTVARS, а при ненулевом результате — BASE22. Сохраняет итоговый статус, но независимо от его нулевого/ненулевого значения проверяет свежие V.modelindexb4 и V.modelb8. Если оба ненулевые, кеширует minsdc..e4 и maxse8..f0, вызывает PrecacheModel-wrapper10116990(S+model), затем через свежие V/G engine SetModel и SetSize1011a030(freshV,cachedMins,cachedMaxs). Wrapper для '*'-моделей возвращает0, однако последующий SetModel всё равно выполняется. Следовательно, базовый отказ не означает отсутствие model side effects или транзакционный rollback.

При base EAX0 собственный Restore немедленно возвращает0 и не читает CPendulum. Иначе вызывает ReadFields10117010 на исходном reader с четырьмя stack args `("CPendulum",M,10211490,8)` и передаёт его EAX наружу. ReadFields при несовпадении block token откатывает cursor на4 и возвращает0 до собственного clearing. При совпадении очищает разрешённые destination fields перед чтением records; flags0 всех восьми descriptors разрешают очистку даже в global overlay. Matching block без конкретной записи оставляет это собственное поле нулевым; отсутствующий m_time не получает time-base добавку.

Decoder10116c50 ищет field name циклически с cursor previousMatch+1; сравнение1017bcbb обозначено Ghidra как __stricmp, но точные CRT locale/case-folding правила здесь не перепроверены. Type0 восстанавливает rawDWORD, type7 — три rawDWORD, type15 m_time — ADDSS `f32(savedValue+restoreData.time550)` (при NULL data используется+0). У center/start нет position/landmark поправки. BASE callbacks M78/M7c/M80 восстанавливаются общим type11 через engine FunctionFromName, а не заново назначаются Spawn; точное разрешение имени движком остаётся внешним.

Обычный ReadFields возвращает1 после record loop, не превращая каждый decoder failure в boolean0. Он не подтверждает валидность произвольных payload sizes/indices, не ограничивает значения дистанции/скорости/углов и не исправляет сохранённые callbacks. Контракт закрывает локальные семь тел и их прямые необходимые связи; rope dispatch, внутренняя физика движка, полный numeric parser и упаковка save-файла не объявляются восстановленными этим пакетом.
