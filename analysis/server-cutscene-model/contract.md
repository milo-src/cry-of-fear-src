# CCutsceneModel — original animation model contract (PASS274)

Original server static reverse, **11 saved C bodies /2751 native bytes**, no new decompilation records. All original DLL bytes remain unchanged; target not executed. This is REVIEW coverage, not reconstructed compiling code or gameplay parity.

## Navigation

- Identity, RTTI, all72 derived virtual slots versus the actual parent and four save descriptors: `audit-identity.md/.json`.
- Complete KeyValue mapping and original animation13 counter omission: `audit-keys.md/.json`.
- Model lifecycle and persistence: `audit-root.md/.json`.
- Use, selection, signed-index sequencing and delayed climb adjustment: `audit-behavior.md/.json`.
- Reproduce: `python analysis/server-cutscene-model/capture.py`, then `write_notes.py`, then `verify.py` at the same path. Capture is read-only against the original PE.
- `rea/`: 11 fresh read-only Ghidra procedure_info queries; every native body also checked through independent PE mapping.
- `fixtures_keys.py/.md` and `fixtures_behavior.py/.md`: bounded decoded-instruction interpretation with explicit external mocks. No DLL/game execution, complete engine simulation or source equivalence claim.

Offsets and native addresses are hexadecimal. M=this; V/P=*(M+4) entvars, G=*(10223188), stringBase=*(G+98). CCutsceneModel allocation190, vptr101ac848; inheritance CCutsceneModel -> CBaseAnimating -> CBaseDelay -> CBaseEntity. Save table102120d8: integer type10 count188, STRING type1 array104[33], integer current18c and pending height100. KeyValue writes slots1..30; array capacity33 does not bound runtime indexing.

## State and cross-method links

Factory -> Spawn -> assigned ModelCameraUse -> virtual scheduler(0.05) -> assigned StartNextAnimation. Spawn clamps current below1 only; Use does not reset current or pending height. StartNextAnimation reads the selected slot before its signed current<count gate, invokes SelectAnimation, possibly schedules duration, then increments the current field. `climb_up_loop` sets pending +48 for the next invocation. Save/Restore persist33 string handles plus three scalar fields and delegate inherited state.

Preserve original quirks during reconstruction: animation13 alone has no counter increment; repeated other keys increment again; selection failure emits a mismatched native printf format; only ordered zero duration avoids scheduling. No safe array traversal, gap filling, duration sanitization, rollback, allocator recovery or engine lifetime guarantees are supplied by these bodies. Existing helpers such as1000f3e0 duration are support and receive no additional REVIEW credit.

## 0x1002b730 — CCutsceneModel_GetOrCreatePrivateData

Возвращает существующие private data сущности либо выделяет объект CCutsceneModel размером 0x190 и связывает его с entvars.

Full range `[1002b730,1002b78c)`, 92 bytes. cdecl(entvars*), plain RET, full EAX return; preserves ESI and EBP. Caches input P in ESI. NULL P invokes engine CreateEntity through `10222f9c`; a non-NULL returned edict yields P=edict+80. Reads P.edict at +20c. A non-NULL edict with nonzero privateData at +7c returns that exact private pointer unchanged, without checking its vtable or rerunning initialization.

Otherwise invokes engine PvAllocEntPrivateData through `10223044` with `(edict,0x190)`, then cdecl cleanup 8. Success writes only vptr `101ac848` and object+4=P before returning EAX. This body does not call a constructor, zero the allocation, initialize the animation array/count, set classname, install callbacks, or call Spawn. Those operations must not be attributed to the factory solely because the allocation often comes from an engine-managed pool.

Native failure paths remain unsafe: NULL CreateEntity leaves P zero and reaches the dereference `[ESI+20c]` at `1002b751`. A NULL edict is passed directly to the allocation callback rather than rejected. NULL allocation executes XOR EAX,EAX at `1002b784`, then still writes `[EAX+4]=ESI` at `1002b786`. Existing private data bypasses that write. The original caller argument slot is reused internally, including storing the allocator result, but the eventual return is still full EAX. Ghidra's void signature and apparent `iRam00000004` assignment do not replace this concrete ABI and control flow.

## 0x1002b790 — CCutsceneModel_Virtual50_ConstantZero

Собственный виртуальный метод в слоте +0x50 всегда возвращает полный ноль и не читает состояние модели.

Full range `[1002b790,1002b793)`, exactly `33 c0 c3`: XOR EAX,EAX; RET. The installed vtable proves ownership and slot +50. ECX/this and any caller-supplied stack data are unread; no stack arguments are removed by this body. There are no calls, floating-point operations, conditions, state writes or dependence on current animation. Full EAX is cleared, not merely AL. The inherited implementation at `1000d570` has the existing catalog role Entity_Virtual50_ConstantZero, so this is a distinct concrete override with the same proven result, not an ObjectCaps implementation.

## 0x1002b7a0 — CCutsceneModel_KeyValue

Записывает тридцать именованных анимаций cutscene-модели в фиксированные string_t slots. Каждый обработанный ключ, кроме `animation13`, увеличивает общий счётчик назначений; это подтверждённая особенность оригинального native, а не ошибка декомпилятора. Неизвестные ключи передаёт общему KeyValue сущности.

Полностью прочитаны сохранённый C и все **1798 bytes /568 native instructions** `[1002b7a0,1002bea6)`. Original hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; body SHA256 `80d53ce1c33c255e1068ba1d010a8cc44959e9d0581d34586bbe5857a5cbbac9`. Canonical source `decompiled/server/partial-pass/functions/0x1002b7a0.c`, SHA256 `edc1c8afe7a568e6a2dd738a9c8432d2ffcc2dccdee7b5c17565a5ab76f4b6eb`. Перед PASS274 REVIEW этой функции отсутствовал. JSON содержит полный native hex/ASM/instruction list,30 literal byte pins,30 key mappings и95 semantic instruction checkpoints. Анализ статический, DLL/игра не запускались.

### ABI и сравнение ключей

Thiscall: ECX=M, один stack argument K=KeyValueData*, RET4. Сохраняет EBP/EBX/ESI/EDI. M кешируется в ESI, K в EDI, K.key(+4) один раз в EBX по1002b7b0. K.value(+8) читается непосредственно перед выбранным AllocString; K.handled(+c) — DWORD. Нет проверки NULL M/K/key/value, длины строки или валидности указателя. Meaningful boolean return не формируется: на собственной ветке EAX сохраняет AllocString result, включая0; fallback оставляет результат base helper.

Порядок проверок строго animation1→animation2→…→animation30. Первые три используют встроенные побайтовые strcmp-подобные петли: два байта за итерацию, unsigned сравнение, проверка NUL после каждого совпавшего байта, равенство даёт локальный0. Начиная с animation4 cdecl1000aba0(cachedKey,literal),8 bytes caller cleanup; полный ненулевой EAX трактуется как совпадение. Existing REVIEW определяет1000aba0 как точное case-sensitive NUL equality (обычно0/1), не стандартный трёхзначный strcmp. Значение keypointer остаётся кешированным между проверками; содержимое памяти не копируется.

Все тридцать имён буквальные. Нет числового разбора suffix, префиксного совпадения, case folding, trim или leading-zero normalization. `animation01`, `animation31`, `Animation1`, `animation13x` не входят в собственные ветки. Байты после первого NUL сравнение не рассматривает. Значение ключа — имя/строка, не номер studio sequence: здесь не вызывается LookupSequence и не проверяется модель.

### Полная таблица записей

Все30 slots имеют DWORD ширину. Общая формула offset=`108h+4*(N−1)`; таблица ниже также закрепляет фактический native store каждой ветви. Для N1..16 литералы расположены с шагом12bytes начиная101aa048, для N17..30 — с101ac968; разрыв адресов не означает разрыв номеров.

| Ключ | Literal VA | M offset | Native store | INC M188 |
|---|---|---|---|---|
| animation1 | `0x101aa048` | `0x108` | `0x1002b7ea` | `0x1002b7f7` |
| animation2 | `0x101aa054` | `0x10c` | `0x1002b845` | `0x1002b852` |
| animation3 | `0x101aa060` | `0x110` | `0x1002b89b` | `0x1002b8a8` |
| animation4 | `0x101aa06c` | `0x114` | `0x1002b8d3` | `0x1002b8e0` |
| animation5 | `0x101aa078` | `0x118` | `0x1002b90b` | `0x1002b918` |
| animation6 | `0x101aa084` | `0x11c` | `0x1002b943` | `0x1002b950` |
| animation7 | `0x101aa090` | `0x120` | `0x1002b97b` | `0x1002b988` |
| animation8 | `0x101aa09c` | `0x124` | `0x1002b9b3` | `0x1002b9c0` |
| animation9 | `0x101aa0a8` | `0x128` | `0x1002b9eb` | `0x1002b9f8` |
| animation10 | `0x101aa0b4` | `0x12c` | `0x1002ba23` | `0x1002ba30` |
| animation11 | `0x101aa0c0` | `0x130` | `0x1002ba5b` | `0x1002ba68` |
| animation12 | `0x101aa0cc` | `0x134` | `0x1002ba93` | `0x1002baa0` |
| animation13 | `0x101aa0d8` | `0x138` | `0x1002bacb` | **отсутствует** |
| animation14 | `0x101aa0e4` | `0x13c` | `0x1002bafd` | `0x1002bb0a` |
| animation15 | `0x101aa0f0` | `0x140` | `0x1002bb35` | `0x1002bb42` |
| animation16 | `0x101aa0fc` | `0x144` | `0x1002bb6d` | `0x1002bb7a` |
| animation17 | `0x101ac968` | `0x148` | `0x1002bba5` | `0x1002bbb2` |
| animation18 | `0x101ac974` | `0x14c` | `0x1002bbdd` | `0x1002bbea` |
| animation19 | `0x101ac980` | `0x150` | `0x1002bc15` | `0x1002bc22` |
| animation20 | `0x101ac98c` | `0x154` | `0x1002bc4d` | `0x1002bc5a` |
| animation21 | `0x101ac998` | `0x158` | `0x1002bc85` | `0x1002bc92` |
| animation22 | `0x101ac9a4` | `0x15c` | `0x1002bcbd` | `0x1002bcca` |
| animation23 | `0x101ac9b0` | `0x160` | `0x1002bcf5` | `0x1002bd02` |
| animation24 | `0x101ac9bc` | `0x164` | `0x1002bd2d` | `0x1002bd3a` |
| animation25 | `0x101ac9c8` | `0x168` | `0x1002bd65` | `0x1002bd72` |
| animation26 | `0x101ac9d4` | `0x16c` | `0x1002bd9d` | `0x1002bdaa` |
| animation27 | `0x101ac9e0` | `0x170` | `0x1002bdd5` | `0x1002bde2` |
| animation28 | `0x101ac9ec` | `0x174` | `0x1002be0d` | `0x1002be1a` |
| animation29 | `0x101ac9f8` | `0x178` | `0x1002be45` | `0x1002be52` |
| animation30 | `0x101aca04` | `0x17c` | `0x1002be7d` | `0x1002be8a` |

### Порядок side effects и исключение animation13

На каждом совпадении: прочитать K.value → cdecl engine AllocString через актуальную callback cell10223054 с одним DWORD → caller cleanup4 → записать EAX в выбранный M slot → K.handled=1 → для N!=13 выполнить `INC DWORD PTR [M+188]` → эпилог/RET4. Нет проверки результата AllocString;0 также сохраняется, ключ признаётся обработанным, счётчик обычной ветви увеличивается. Это доказательство поведения caller при return0, не утверждение, что всякий реальный отказ engine безопасно возвращает0.

Конкретная ветвь13: сравнение1002bab3; false→1002badf следующая animation14; success push value1002babf, AllocString1002bac2, store M138 по1002bacb, handled1 по1002bad1, **непосредственный POP EDI1002bad8** и RET4 по1002badc. Между handled и return нет ни INC, ни перехода к общему increment. Соседние ветви12/14 содержат INC по1002baa0/1002bb0a. Полный native содержит ровно29 таких increment instructions. Добавлять счётчик для13 при восстановлении означало бы менять поведение оригинала.

M и K остаются исходными pointers после внешнего вызова. Slot/handled/counter не кешируются как прежние значения перед AllocString: slot перезаписывается EAX, handled перезаписывается1, INC читает текущее DWORD M188 после callback и предшествующих записей. Callback mutation fixtures иллюстрируют эту последовательность, но не утверждают, что штатный AllocString обязательно повторно входит в сущность. Ключевое сравнение1000aba0 само является уже разобранным чистым byte helper, не произвольным реальным callback.

### Дубликаты, gaps, wrap и aliasing

При обычных непересекающихся M/K и без сторонних изменений полей счётчик — прежнее значение плюс количество принятых назначений **кроме13**, по модулю2^32. Он не является числом уникальных заполненных slots и не вычисляется как максимальный N. Повтор animation1 три раза даёт три increment и последнее значение в M108; повтор13 не меняет счётчик. Только animation30 из исходного count0 даёт count1, записывает M17c и не заполняет slots1..29. Все30 различных ключей один раз дают29, независимо от порядка; пропуск13 сам по себе не уменьшает этот итог. Нет cap30, проверки count, сброса всего массива, счётчика/текущей позиции или удаления прежней pooled string. `ffffffff+1→0`, `7fffffff+1→80000000` — именно DWORD INC, не saturating arithmetic.

Native также не проверяет пересечение K с M: если K.handled расположен на M188, запись handled1 предшествует INC и итог равен2, а для13 —1; если handled совпадает с выбранным slot, финальное значение slot будет1, а не AllocString EAX. Это граничные проверки порядка машинных записей, не заявленная нормальная компоновка engine KeyValueData. Invalid pointer читается/пишется без собственного recovery. Дальнейший playback и использование count зависят от других методов; этот разбор не утверждает, что пустые/переполненные slots безопасно проигрываются.

### Unknown fallback и зависимости

После тридцати несовпадений1002be97 PUSH K,1002be98 ECX=M,1002be9a CALL1000dba0, затем эпилог и RET4. Вызов thiscall с одним argument и собственной cleanup4; внешний wrapper дополнительно снимает только свой исходный K при return. Перед base нет принудительного handled0, после base его результат/handled не перезаписываются. Собственные animation slots/count в fallback не меняются **самим wrapper**; inherited helper имеет отдельные writes.

Existing REVIEW1000dba0 CBaseEntity_KeyValueExtensions: movewith→pooled string M18, skill→integer M60, style→integer M64; неизвестный inherited key→handled0. Это не полный ENTVARS parser и не CBaseDelay_KeyValue. Ссылки: `decompiled/server/partial-pass/functions/0x1000dba0.c`, `0x1000aba0.c`, `analysis/graphics/server-effects.md`. Нового REVIEW для этих helper нет. Native AllocString cell10223054 согласуется с закреплённым enginefuncs ABI; engine allocation/lifetime не разворачиваются в эту функцию.

### Бounded native fixtures и пределы

`fixtures_keys.py`: **802 cases /226784 decoded steps /all568 instructions**; hashes PE/body сверяются до интерпретации. Все30 keys/offsets, counters0/1/29/30/INTMAX/INTMIN/ffffffff, AllocString returns0/nonzero/ffffffff, порядок сравнения/записей, fallback, повторные/редкие/обратные назначения, byte aliases и RET4 stack/nonvolatile sentinel checks. Native inline comparisons исполняются интерпретатором; StringEqualsBytes, AllocString и inherited parser — явно замещённые границы. Не тестируются target execution, engine allocator, настоящий base parser, модель/анимационный playback или runtime parity. Полное instruction coverage не означает покрытие всех входов/неопределённого поведения. Подробности и команда воспроизведения — `fixtures_keys.md`.

## 0x1002beb0 — CCutsceneModel::ModelCameraUse

При ненулевом activator планирует вызов через 0,05 секунды и затем устанавливает StartNextAnimation как Think; остальные параметры Use не участвуют.

Диапазон [1002beb0,1002bed5), thiscall, четыре DWORD аргумента, `RET 10h`. Проверяется только [EBP+8] != 0. Не выполняется IsPlayer, проверка типа Use, value, caller или валидности указателя activator. При NULL не изменяет объект и не вызывает scheduler.

При ненулевом activator виртуальный +8 получает M и float32 `0x3d4ccccd` (0.05f), после возврата по сохранённому M записывается [M+78] = 1002c100. Поэтому изменение Think самим scheduler будет перезаписано. Текущий индекс, pending height и sequence не сбрасываются. EAX не является подтверждённым логическим результатом; метод void. Удаление объекта callback здесь не защищено.

## 0x1002bee0 — CCutsceneModel_Precache

Загружает заданную model через штатный helper проверки файла, а при нулевом model ID использует models/null.mdl.

Thiscall(), plain RET. Читает P.model(+b8) один раз. При ID!=0 передаёт stringBase+ID в cdecl10116990; иначе literal101a9af4 models/null.mdl. Это helper, проверяющий внешний файл и затем вызывающий engine PrecacheModel; данный wrapper не делает SetModel и не валидирует результат. EAX helper сохраняется технически, но контракт virtual Precache не делает его признаком успешного Spawn. Иных звуков/моделей, перебора animation keys или инициализации полей здесь нет.

## 0x1002bf10 — CCutsceneModel_Restore

После CBaseAnimating читает четыре собственных save-дескриптора модели кат-сцены.

Thiscall(reader*), RET4, полный EAX несмотря на void в декомпиле. Вызов1000ea60(M,reader), zero→возврат0. Иначе после base callback заново читает reader из caller [EBP+8], ECX=reader,10117010("CCutsceneModel",M,102120d8,4). Собственный блок включает m_iNumAnimations188 int, m_cAnimation104 STRING[33], m_iCurrentAnimation18c int, m_iSequenceAdjust100 int. Это четыре descriptors, не четыре отдельных скалярных элемента.

Результат вызова reader возвращается напрямую, без Spawn, clamp индекса, пересчёта количества или повторной загрузки модели. Нет rollback при partially restored block; serializer имеет собственные ограничения статуса и token/field bounds. Mutable callback сохраняется в inherited base block; этот wrapper не назначает его заново.

## 0x1002bf50 — CCutsceneModel_Save

Пишет собственный блок CCutsceneModel после успешного сохранения CBaseAnimating.

Thiscall(writer*), RET4. Writer сохраняется в EDI до вызова1000eaa0(M,writer); результат0 немедленно возвращается. При nonzero ECX=тот же writer;1011adc0(ownerLabel,"CCutsceneModel",M,102120d8,4). Owner label — stringBase+P.targetname(+1d0), если ID ненулевой, иначе stringBase+P.classname(+0); он служит диагностике, не пятому полю.

Полный EAX writer возвращается без bool-нормализации или проверки целостности буфера. В native table STRING[33] покрывает M104..184, счётчик188 лежит сразу после массива; таблица не ограничивает runtime indexing. Остальные base/ENTVARS блоки сохраняются наследуемыми wrappers и не пересчитываются новым REVIEW.

## 0x1002bfb0 — CCutsceneModel::SelectAnimationByName

Выбирает последовательность модели по имени, сбрасывает кадр при смене sequence или нелупящейся анимации и обновляет параметры sequence; отсутствующее имя диагностирует и заменяет sequence на 0.

Диапазон [1002bfb0,1002c029), thiscall(M,name), `RET 4`. Lookup 1000e9b0 получает исходный M и name. После callback перечитывается V. Signed result >=0: если V.sequence(+12c) отличается от результата **либо** DWORD [M+fc] равен 0, V.frame(+134) обнуляется, затем V перечитывается. Записывает sequence и всегда вызывает ResetSequenceInfo 1000e9e0(M), даже при прежнем sequence и ненулевом loop flag. Frame сохраняется только при совпадении sequence и ненулевом loop flag.

Signed result <=-1: перечитывает G/S, V.classname и аргумент name из стека; AlertMessage через 1022303c получает cdecl аргументы (2, literal101a988c, S+classname, name). Фактический литерал **`%s has no sequence named:%f\n`** содержит `%f`, хотя четвёртый переданный аргумент — один DWORD указателя имени. Это несовпадение сохраняется как свидетельство бинарника, без заявления о корректности форматирования. После alert перечитывает V и ставит sequence=0. Frame не обнуляет и ResetSequenceInfo не вызывает. Ошибка не возвращается отдельным статусом, и caller StartNextAnimation не прекращает дальнейший запрос duration.

## 0x1002c030 — CCutsceneModel_Spawn

Создаёт нетвёрдую модель кат-сцены с фиксированными bounds и назначает обработчик запуска анимации.

Thiscall(), plain RET. Сначала virtual+30 Precache(M); потом fresh P.model выбирает собственный model или models/null.mdl. SetModel10222f50(P.edict+20c,path). После callback строит два local vec3: mins(-16,-16,-36), maxs(16,16,36), и cdecl1011a030(fresh P,&mins,&maxs), engine SetSize bridge. Не берёт bounds из studio model/sequence и не делает DropToFloor/SetOrigin.

После SetSize fresh P.solid(+10c)=0(SOLID_NOT); ещё fresh P.movetype(+108)=8(MOVETYPE_NOCLIP). Если low byte P.spawnflags(+1a4)&1, OR effects(+118),20hex(EF_NOINTERP); иначе effects не меняет. Это не EF_NODRAW. Затем signed CMP M18c,1 выполняется перед unconditional store M80=1002beb0(ModelCameraUse), JGE использует сохранённые flags: current<1 заменяет на1, остальные значения включая превышающие массив/numAnimations остаются.

Не обнуляет M188/count, M100/adjust, строки массива, sequence/frame, Think или nextthink. Use находится в mutable slot M80, не новом virtual override. Первый animation не начинает до вызова Use; clamp при Spawn не обеспечивает безопасности последующих increments или восстановленного состояния.

## 0x1002c100 — CCutsceneModel::StartNextAnimation

Применяет накопленный положительный подъём, выбирает текущую анимацию, при разрешающем signed-сравнении счётчиков планирует следующий вызов по её длительности и увеличивает текущий индекс. Доступ к имени происходит до проверки счётчика, поэтому метод не является безопасным обходом массива.

Диапазон [1002c100,1002c22d), thiscall(M), plain RET. Если signed [M+100] >0, CVTDQ2PS округляет целое в float32, ADDSS складывает его с V.origin.z(+10), пишет через тот же V и обнуляет [M+100]. Ноль и отрицательные значения остаются нетронутыми. Нет SetOrigin/relink, проверки коллизий или преобразования отрицательного значения в подъём.

Затем без предварительной проверки индекса загружается handle = [M + signed/raw index*4 +104], где index=[M+18c]. Адресная арифметика — x86 DWORD с wrap. Строка S+handle сравнивается inline, побайтно и с учётом регистра с `climb_up_loop` (101aca20). Нулевой handle не пропускается: читается строка по S+0. При полном совпадении сначала повторно читает index в EBX (1002c17a), затем записывает [M+100]=48 (1002c180), после чего перечитывает G и handle по сохранённому EBX (1002c18a/1002c190). При несовпадении использует ранее сохранённые G/handle; между этими чтениями нет внешнего callback.

SelectAnimation1002bfb0 получает получившееся имя. Подъём 48 от совпадения применяется **на следующем вызове**, а не в этом. Уже существующий положительный pending height применяется до сравнения и может сразу замениться новым 48. Если последующая ветвь больше не планирует вызов, 48 остаётся до возможного внешнего запуска; автоматического завершения/сброса здесь нет.

После SelectAnimation заново читает [M+18c] и [M+188]. Signed `current >= numAnimations` пропускает duration/scheduler и переходит к увеличению текущего поля. Даже при таком сравнении ранее уже были доступ к массиву, сравнение строки и выбор sequence. Отрицательные индексы, current за пределами 33 слотов, пустые/неплотные имена и изменения счётчиков callback не ограничиваются. Не следует заменять signed gate на unsigned capacity check или считать m_iNumAnimations последним физически заполненным слотом без учёта KeyValue.

При signed current < numAnimations перечитывает G/S, текущий handle и V. Имя кладётся на стек **до** edict. GetModelPtr через 10223070 получает **ровно один аргумент V.edict(+20c)**; последующий ADD ESP,4 удаляет только edict. EAX model добавляется над сохранённым label, затем 1000f3e0 вызывается cdecl(model,label). Сохранённый C неверно приписывает label предыдущему engine call. Изменение index/name/GetModelPtr callback после staging не меняет уже сохранённое имя. Однако имя duration может отличаться от имени selection из-за callback внутри SelectAnimation, поскольку между ними имя читается заново.

Результат duration в ST0 сохраняется FSTP в float32, затем UCOMISS с +0, LAHF и TEST AH,44h. **Только упорядоченное равенство ±0** вызывает AlertMessage(1,`Unable to find delay\n`) и не планирует следующий вызов. Положительные и отрицательные ненулевые значения, ±Inf и unordered NaN передаются свежему virtual+8(M,duration). Никакой проверки положительности/конечности или резервного интервала нет. После scheduler, после zero-duration alert либо непосредственно после failed signed gate выполняется ровно один INC свежего DWORD [M+18c]; callback-изменения индекса сохраняются как база увеличения, включая DWORD wrap. Think не очищается, индекс не зацикливается, pending height не сбрасывается в конце.

### Существующий helper duration и границы

1000f3e0 [1000f3e0,1000f42f), 79 байт/30 инструкций, уже **REVIEW Studio_SequenceDurationByLabel** в `analysis/server-studio-events/contract.md`; полностью перечитан как support, **0 новых карточек**. cdecl(model,label), plain RET/ST0. NULL model или signed lookup1000f530 result <=-1 дают FLDZ. Иначе адрес sequence = model+[model+a8]+index*b0, без повторного ограничения numseq. Signed numframes(+38)<=1 даёт 0; иначе CVTDQ2PS(numframes-1), DIVSS на fps(+20), FLD float32 результата. Helper использует собственный слот первого аргумента [EBP+8] как временное место записи float. При выключенных FP traps fps ±0/NaN/Inf/отрицательные значения могут дать Inf/NaN/±0/отрицательную длительность; wrapper этого не исправляет. FP exception environment здесь не устанавливается.

Lookup1000f530 и ResetSequenceInfo1000e9e0 остаются существующими контрактами. Полное CRT/locale-поведение comparator, engine scheduler/clock, модельная геометрия, время кадров и lifetime callback не доказаны этими тремя телами. Static coverage не означает восстановление оригинального текста исходников или runtime parity.

## 0x1002c230 — cutscene_model_ExportFactoryThunk

Экспорт cutscene_model хвостовым переходом передаёт создание сущности фабрике CCutsceneModel.

Full range `[1002c230,1002c235)`, 5 bytes, original native bytes `e9 fb f4 ff ff`, JMP `1002b730`. PE export lookup independently confirms name `cutscene_model`, original ordinal **519** and entry `1002c230`. No wrapper CALL, prologue, local RET, null check or additional initialization exists. It preserves the caller's cdecl argument frame and delegates full EAX result and failure behavior to the factory. Expanded saved C is decompiler presentation of the target, not a second 92-byte body.

