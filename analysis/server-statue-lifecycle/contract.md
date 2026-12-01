# Статуи: создание состояния, startpos, сохранение и завершение

Pass42: ровно18 новых primary после2341 REVIEW /6314 pending. Полные saved C/native прочитаны для всех18 тел;39 supporting тел закреплены отдельно, включая повторно использованные из предыдущих проходов. Один дополнительный bounded блок — регистрация Statue. Оригинальный server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это статическое описание оригинального поведения; игра и DLL не запускались, runtime parity не заявлена.

[Statue Use/UI](../server-statue-use/contract.md) → [направления и проверка комбинации](../server-statue-directions/contract.md) → текущий completion Use. [Serializer](../server-serializer/contract.md), [inherited persistence](../server-toggle-persistence/contract.md), [target dispatch](../server-targets/contract.md) задают внешние для текущих primary границы. Старые hash-pinned contract/notes сохранены. Этот пакет закрывает перечисленные тела, не весь puzzle, карту, анимационные ресурсы или клиентскую систему.

M=this; V=*(M+4); G=*(10223188). Адреса и offsets hex. Количество аргументов, состояния и размеры тел — decimal. Собственный DWORD M100=m_iPosition: native FIELD_INTEGER type10 decimal, count1,flags0, ширина4 bytes. Состояния0centre,1left,2up,3right,4back определены sequence names, не углами.

| Класс | vptr | Spawn | KeyValue | Save | Restore | Own table |
|---|---|---|---|---|---|---|
|CStatueEagle|101ba3d8|10075530|10074130|100751b0|100750b0|10212d90|
|CStatueHorse|101ba620|10075660|100741a0|10075210|100750f0|10212db0|
|CStatueLion|101ba4fc|10075790|10074210|10075270|10075130|10212da0|
|CStatueOwl|101ba2b4|100758c0|10074280|100752d0|10075170|10212d80|

## Supporting границы

Factories10073e50/10073eb0/10073f10/10073f70 создают/возвращают private object, animal allocation0x104 bytes (260 decimal), устанавливают vptr и pev. M100 не получает отдельного default store в factory; нулевое initial private storage зависит от engine allocator. При existing private нет RTTI validation. Decompiler iRam00000004 не глобальное игровое состояние: native failed-allocation path обнуляет EAX и пытается записать[EAX+4]. CreateEntity failure также не имеет безопасного early return перед pev dereference. Completion factory10073fd0 имеет vptr101ba744. Они остаются supports, новых REVIEW для них здесь нет.

Четыре Precache10075030/10075050/10075070/10075090 вызывают10116990(hard-coded animal model), затем10116a30(statue_move.wav), игнорируя первый результат. Model helper приNULL/пустой строке предупреждает и возвращает0; при'*' или неудаче LoadFileForMe тоже0. Успех LoadFileForMe→FreeFile→enginePrecacheModel. Sound helper tail-jumps enginePrecacheSound. Отсутствие модели не прерывает последующий Spawn локально. Engine реализация загрузки/ошибок не исполнялась.

SetOrigin bridge10119fe0 cdecl(M,positionPointer) сначала вызывает M.virtuald0; при ненулевом результате копирует position вM618/61c/620, затем всегда engineSetOrigin(freshV.edict,positionPointer). У конкретных статуй d0=1000db80 (XOR EAX,EAX;RET), поэтому дополнительная копия не выполняется при неизменном concrete vptr. Это условная ветвь helper, не универсальная гарантия для derived/изменённых объектов. SetSize1011a030 cdecl(V,mins,maxs) передаётV.edict вengineSetSize. Их calls не копируют vec3 на вызывающей стороне и не валидируют lifetime/aliasing.

Sequence helpers10075330/100753b0/10075430/100754b0 имеют RET4. Lookup model sequence: NULL model возвращает0; иначе первый match по Ghidra-identified1017bcbb __stricmp или-1. Точная CRT locale/casefolding implementation не перепроверена здесь. При result>=0 сбросframe происходит, если index изменился ИЛИ Mfc sequence-loops==0; затем sequence=result и ResetSequenceInfo. При result<0 диагностический format содержит%f, но name pointer передан однимDWORD; затем sequence=0 без reset frame/info. Эти оригинальные особенности сохранены. Подробные rate/flags/FP границы закреплены предыдущим directions contract. Spawn не проверяет успех helper перед звуком.

Sound100fc9f0 учитывает mutable byte10226489: обычный sample при ненулевом byte получает volume=f32(double(volume)*0.25). Morphine pointer exception здесь не совпадает. Запрошенные volume1,attenuation float32 0.8,channel4,flags0,pitch100 не гарантируют слышимый runtime результат. Model и sample resources не изменялись.

Animating Save1000eaa0 сперва вызывает DelaySave10102ac0, затем при ненулевом результате пишет CBaseAnimating table10211178 count5 через1011adc0. Restore1000ea60 аналогично вызывает DelayRestore10102850, затем ReadFields10117010. Более глубокая цепь Entity→Delay закреплена historical persistence/serializer contracts; текущие локальные wrappers не означают, что inherited restore лишён своих callback/model side effects.

WriteFields1011adc0 thiscall(writer,ownerLabel,blockName,base,table,count), RET20. Полное тело перечитано, но здесь используется собственный type10 path: all-zero4-byte field пропускается, block record содержит количество непустых полей; ненулевой M100 передаётся как один raw int32 через1011b190→101161a0. Два прохода IsAllZero10116420 читают actual bytes, snapshot между ними нет. Type10 switch target1011afff и size table подтверждены. На обычном завершении WriteFields возвращаетEAX1, не агрегирует ошибки каждого вложенного writer. Не обещается transactional save, проверенная ёмкость или безопасность повреждённых произвольных descriptors.

ReadFields10117010 thiscall(reader,blockName,base,table,count), RET16. ДваWORD header, первый size игнорируется; второй сравнивается сTokenHash(blockName). Mismatch→Rewind4 иEAX0 без локального clearing field. Match→число records; допустимые fields обнуляются до чтения records. Собственный flags0 всегда разрешает очистку четырёх bytes M100 даже вglobal mode. Поэтому корректный matching block без m_iPosition record даёт0, а не сохранение прежней позиции. Дальше decoder10116c50 восстанавливает named records по общей serializer логике; invalid/malformed payload safety не доказана. Обычный конец ReadFields возвращает1, не проверяет каждый decode result как boolean. Ни CRC, ни state-range clamp в этой цепи не добавлены.

Unknown KeyValue делегируется1000dba0: exact movewith→engineAllocString(value) вM18; skill→atoi вM60; style→atoi вM64; handled1. Остальные имена дают handled0. CRT1016b55e идентифицирован Ghidra как atoi; точные overflow/locale internals не разобраны этим пакетом. При этих callbacks M/KeyValueData memory предполагается валидной.

## 0x10075530 — CStatueEagle_Spawn

Создаёт физическое состояние и начальную анимацию statue_eagle из текущего m_iPosition.

Native 10075530..10075646, 279 bytes. Thiscall ECX=M,no stack args,plainRET; EAX не установлен как стабильный success flag. Vtable101ba3d8+2c→это тело, +30→Precache10075030; все четыре native bodies проверены отдельно. Сначала virtual30, затем engineSetModel(freshV.edict,"models/props/utomhusd/eagle.mdl") с literal101ba9c0. Return value не проверяется.

Затем10119fe0(M,&freshV.origin). После этого freshV.movetype108=13 decimal (0xd), freshV.solid10c=3, stack mins=(-16,-16,-44),maxs=(16,16,44),1011a030(freshV,&mins,&maxs). Порядок оригинальный: SetOrigin до movetype/solid/size; не переставлять вызовы ради удобства. V перечитывается после callbacks и перед записями, а уже переданные pointer остаются прежними.

ПослеSetSize перечитатьV, выполнить scalar ADDSS origin.z+float32 1.0 и записатьV.origin.z; затем engineDropToFloor(freshV.edict), проигнорировать результат. Повторного собственного SetOrigin после этой записи нет. Ни успешное падение на пол, ни положение после engine callbacks из локального кода не гарантируются.

Лишь послеDropToFloor читатьM100 один раз. UnsignedCMP4/JA пропускает любой DWORD>4, включая signed negative. Для0..4 raw switch выбирает соответственно centre,centre_to_left,centre_to_up,centre_to_right,centre_to_back; вызов sequencehelper10075330(M,name). Все five targets/string literals закреплены отдельно для этогоSpawn.

Послеhelper всегда100fc9f0(freshV.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), включая state0 centre. Invalid state пропускает толькоsequence/sound, не уже выполненные precache/model/physics. Spawn сам не пишетM100, не приводит state к0, не вызывает комбинацию10074030, не ставитThink/Use timer и не переводит sequence на финальныйframe. Начальный вид зависит от actual model/animation update, не от обещанного мгновенного финального положения.


## 0x10075660 — CStatueHorse_Spawn

Создаёт физическое состояние и начальную анимацию statue_horse из текущего m_iPosition.

Native 10075660..10075776, 279 bytes. Thiscall ECX=M,no stack args,plainRET; EAX не установлен как стабильный success flag. Vtable101ba620+2c→это тело, +30→Precache10075050; все четыре native bodies проверены отдельно. Сначала virtual30, затем engineSetModel(freshV.edict,"models/props/utomhusd/horse.mdl") с literal101baa1c. Return value не проверяется.

Затем10119fe0(M,&freshV.origin). После этого freshV.movetype108=13 decimal (0xd), freshV.solid10c=3, stack mins=(-16,-16,-44),maxs=(16,16,44),1011a030(freshV,&mins,&maxs). Порядок оригинальный: SetOrigin до movetype/solid/size; не переставлять вызовы ради удобства. V перечитывается после callbacks и перед записями, а уже переданные pointer остаются прежними.

ПослеSetSize перечитатьV, выполнить scalar ADDSS origin.z+float32 1.0 и записатьV.origin.z; затем engineDropToFloor(freshV.edict), проигнорировать результат. Повторного собственного SetOrigin после этой записи нет. Ни успешное падение на пол, ни положение после engine callbacks из локального кода не гарантируются.

Лишь послеDropToFloor читатьM100 один раз. UnsignedCMP4/JA пропускает любой DWORD>4, включая signed negative. Для0..4 raw switch выбирает соответственно centre,centre_to_left,centre_to_up,centre_to_right,centre_to_back; вызов sequencehelper100753b0(M,name). Все five targets/string literals закреплены отдельно для этогоSpawn.

Послеhelper всегда100fc9f0(freshV.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), включая state0 centre. Invalid state пропускает толькоsequence/sound, не уже выполненные precache/model/physics. Spawn сам не пишетM100, не приводит state к0, не вызывает комбинацию10074030, не ставитThink/Use timer и не переводит sequence на финальныйframe. Начальный вид зависит от actual model/animation update, не от обещанного мгновенного финального положения.


## 0x10075790 — CStatueLion_Spawn

Создаёт физическое состояние и начальную анимацию statue_lion из текущего m_iPosition.

Native 10075790..100758a6, 279 bytes. Thiscall ECX=M,no stack args,plainRET; EAX не установлен как стабильный success flag. Vtable101ba4fc+2c→это тело, +30→Precache10075070; все четыре native bodies проверены отдельно. Сначала virtual30, затем engineSetModel(freshV.edict,"models/props/utomhusd/lion.mdl") с literal101ba9ec. Return value не проверяется.

Затем10119fe0(M,&freshV.origin). После этого freshV.movetype108=13 decimal (0xd), freshV.solid10c=3, stack mins=(-16,-16,-44),maxs=(16,16,44),1011a030(freshV,&mins,&maxs). Порядок оригинальный: SetOrigin до movetype/solid/size; не переставлять вызовы ради удобства. V перечитывается после callbacks и перед записями, а уже переданные pointer остаются прежними.

ПослеSetSize перечитатьV, выполнить scalar ADDSS origin.z+float32 1.0 и записатьV.origin.z; затем engineDropToFloor(freshV.edict), проигнорировать результат. Повторного собственного SetOrigin после этой записи нет. Ни успешное падение на пол, ни положение после engine callbacks из локального кода не гарантируются.

Лишь послеDropToFloor читатьM100 один раз. UnsignedCMP4/JA пропускает любой DWORD>4, включая signed negative. Для0..4 raw switch выбирает соответственно centre,centre_to_left,centre_to_up,centre_to_right,centre_to_back; вызов sequencehelper10075430(M,name). Все five targets/string literals закреплены отдельно для этогоSpawn.

Послеhelper всегда100fc9f0(freshV.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), включая state0 centre. Invalid state пропускает толькоsequence/sound, не уже выполненные precache/model/physics. Spawn сам не пишетM100, не приводит state к0, не вызывает комбинацию10074030, не ставитThink/Use timer и не переводит sequence на финальныйframe. Начальный вид зависит от actual model/animation update, не от обещанного мгновенного финального положения.


## 0x100758c0 — CStatueOwl_Spawn

Создаёт физическое состояние и начальную анимацию statue_owl из текущего m_iPosition.

Native 100758c0..100759d6, 279 bytes. Thiscall ECX=M,no stack args,plainRET; EAX не установлен как стабильный success flag. Vtable101ba2b4+2c→это тело, +30→Precache10075090; все четыре native bodies проверены отдельно. Сначала virtual30, затем engineSetModel(freshV.edict,"models/props/utomhusd/owl.mdl") с literal101ba8e8. Return value не проверяется.

Затем10119fe0(M,&freshV.origin). После этого freshV.movetype108=13 decimal (0xd), freshV.solid10c=3, stack mins=(-16,-16,-44),maxs=(16,16,44),1011a030(freshV,&mins,&maxs). Порядок оригинальный: SetOrigin до movetype/solid/size; не переставлять вызовы ради удобства. V перечитывается после callbacks и перед записями, а уже переданные pointer остаются прежними.

ПослеSetSize перечитатьV, выполнить scalar ADDSS origin.z+float32 1.0 и записатьV.origin.z; затем engineDropToFloor(freshV.edict), проигнорировать результат. Повторного собственного SetOrigin после этой записи нет. Ни успешное падение на пол, ни положение после engine callbacks из локального кода не гарантируются.

Лишь послеDropToFloor читатьM100 один раз. UnsignedCMP4/JA пропускает любой DWORD>4, включая signed negative. Для0..4 raw switch выбирает соответственно centre,centre_to_left,centre_to_up,centre_to_right,centre_to_back; вызов sequencehelper100754b0(M,name). Все five targets/string literals закреплены отдельно для этогоSpawn.

Послеhelper всегда100fc9f0(freshV.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), включая state0 centre. Invalid state пропускает толькоsequence/sound, не уже выполненные precache/model/physics. Spawn сам не пишетM100, не приводит state к0, не вызывает комбинацию10074030, не ставитThink/Use timer и не переводит sequence на финальныйframe. Начальный вид зависит от actual model/animation update, не от обещанного мгновенного финального положения.


## 0x10074130 — CStatueEagle_KeyValue_StartPosition

Читает исходный ключ startpos для statue_eagle без ограничения диапазона.

Native 10074130..10074196, 103 bytes. Thiscall ECX=M,oneDWORDstack KeyValueData*K,RET4. Vtable101ba3d8+34→это тело. K+4 key pointer сравнивается inline byte-wise сexact case-sensitive "startpos" (101ba8dc), доNUL, по две byte проверки за цикл. НиK,ниkey/value pointers не проверяются наNULL.

При совпадении вызвать1016b55e(K.value+8 pointer), сохранить полныйEAX вM100, затемK.handled+c=1;return. Дробные/отрицательные/слишком большие текстовые значения не нормализуются локально; поведение преобразования ограничено названной CRT границей. Нет unsigned0..4 guard, sequence/sound/combination update.

При несовпадении прямойCALL1000dba0(M,K), затемRET4. Не вызываетvirtual parent lookup и не сохраняет старыйhandled: inherited helper выставляет его для своих keys. Динамические writers M100 и call sites с повреждённой K memory остаются внешними. В частности поздний startpos меняет integer отдельно от текущего sequence.


## 0x100741a0 — CStatueHorse_KeyValue_StartPosition

Читает исходный ключ startpos для statue_horse без ограничения диапазона.

Native 100741a0..10074206, 103 bytes. Thiscall ECX=M,oneDWORDstack KeyValueData*K,RET4. Vtable101ba620+34→это тело. K+4 key pointer сравнивается inline byte-wise сexact case-sensitive "startpos" (101ba8dc), доNUL, по две byte проверки за цикл. НиK,ниkey/value pointers не проверяются наNULL.

При совпадении вызвать1016b55e(K.value+8 pointer), сохранить полныйEAX вM100, затемK.handled+c=1;return. Дробные/отрицательные/слишком большие текстовые значения не нормализуются локально; поведение преобразования ограничено названной CRT границей. Нет unsigned0..4 guard, sequence/sound/combination update.

При несовпадении прямойCALL1000dba0(M,K), затемRET4. Не вызываетvirtual parent lookup и не сохраняет старыйhandled: inherited helper выставляет его для своих keys. Динамические writers M100 и call sites с повреждённой K memory остаются внешними. В частности поздний startpos меняет integer отдельно от текущего sequence.


## 0x10074210 — CStatueLion_KeyValue_StartPosition

Читает исходный ключ startpos для statue_lion без ограничения диапазона.

Native 10074210..10074276, 103 bytes. Thiscall ECX=M,oneDWORDstack KeyValueData*K,RET4. Vtable101ba4fc+34→это тело. K+4 key pointer сравнивается inline byte-wise сexact case-sensitive "startpos" (101ba8dc), доNUL, по две byte проверки за цикл. НиK,ниkey/value pointers не проверяются наNULL.

При совпадении вызвать1016b55e(K.value+8 pointer), сохранить полныйEAX вM100, затемK.handled+c=1;return. Дробные/отрицательные/слишком большие текстовые значения не нормализуются локально; поведение преобразования ограничено названной CRT границей. Нет unsigned0..4 guard, sequence/sound/combination update.

При несовпадении прямойCALL1000dba0(M,K), затемRET4. Не вызываетvirtual parent lookup и не сохраняет старыйhandled: inherited helper выставляет его для своих keys. Динамические writers M100 и call sites с повреждённой K memory остаются внешними. В частности поздний startpos меняет integer отдельно от текущего sequence.


## 0x10074280 — CStatueOwl_KeyValue_StartPosition

Читает исходный ключ startpos для statue_owl без ограничения диапазона.

Native 10074280..100742e6, 103 bytes. Thiscall ECX=M,oneDWORDstack KeyValueData*K,RET4. Vtable101ba2b4+34→это тело. K+4 key pointer сравнивается inline byte-wise сexact case-sensitive "startpos" (101ba8dc), доNUL, по две byte проверки за цикл. НиK,ниkey/value pointers не проверяются наNULL.

При совпадении вызвать1016b55e(K.value+8 pointer), сохранить полныйEAX вM100, затемK.handled+c=1;return. Дробные/отрицательные/слишком большие текстовые значения не нормализуются локально; поведение преобразования ограничено названной CRT границей. Нет unsigned0..4 guard, sequence/sound/combination update.

При несовпадении прямойCALL1000dba0(M,K), затемRET4. Не вызываетvirtual parent lookup и не сохраняет старыйhandled: inherited helper выставляет его для своих keys. Динамические writers M100 и call sites с повреждённой K memory остаются внешними. В частности поздний startpos меняет integer отдельно от текущего sequence.


## 0x100751b0 — CStatueEagle_Save_Position

Сохраняет собственный m_iPosition statue_eagle после inherited persistence.

Native 100751b0..1007520e, 95 bytes. Thiscall ECX=M,oneDWORDstack writerW,RET4,полныйEAX. Vtable101ba3d8+38→это тело. Сначала1000eaa0(M,W). ПриEAX0 немедленныйRET4 с0, собственный блок не пишется; уже совершённые inherited writes не откатываются.

После успеха заново читатьV иG.stringBase98. Если string_t V.targetname1d0!=0, ownerLabel=stringBase+targetname; иначе stringBase+classname0. Это offset check, не strlen. ECX=W, пятьstack args(ownerLabel,"CStatueEagle" literal101ba9b0,M,table10212d90,1) →1011adc0. Передаётся объектbaseM, неM+100; offset находится вdescriptor.

Own descriptor10212d90: FIELD_INTEGER10 decimal,"m_iPosition",offset100,count1,flags0,4 raw bytes. Writer normalEAX1 возвращается без дополнительной нормализации. ПриM100=0 field record может отсутствовать, но class block record всё равно формируется. Значения вне0..4 сохраняются raw; нет попытки сериализовать animated pose вместо состояния.

OwnerLabel используется generic writer как diagnostic context, отличается от class blockName и fieldName. Нет локального flush, rollback, mutation lock или подтверждения сохранённого файла. Sequence/frame и parent fields принадлежат inherited цепи; данный собственныйtable не доказывает полного состояния визуальной сцены.


## 0x10075210 — CStatueHorse_Save_Position

Сохраняет собственный m_iPosition statue_horse после inherited persistence.

Native 10075210..1007526e, 95 bytes. Thiscall ECX=M,oneDWORDstack writerW,RET4,полныйEAX. Vtable101ba620+38→это тело. Сначала1000eaa0(M,W). ПриEAX0 немедленныйRET4 с0, собственный блок не пишется; уже совершённые inherited writes не откатываются.

После успеха заново читатьV иG.stringBase98. Если string_t V.targetname1d0!=0, ownerLabel=stringBase+targetname; иначе stringBase+classname0. Это offset check, не strlen. ECX=W, пятьstack args(ownerLabel,"CStatueHorse" literal101baa0c,M,table10212db0,1) →1011adc0. Передаётся объектbaseM, неM+100; offset находится вdescriptor.

Own descriptor10212db0: FIELD_INTEGER10 decimal,"m_iPosition",offset100,count1,flags0,4 raw bytes. Writer normalEAX1 возвращается без дополнительной нормализации. ПриM100=0 field record может отсутствовать, но class block record всё равно формируется. Значения вне0..4 сохраняются raw; нет попытки сериализовать animated pose вместо состояния.

OwnerLabel используется generic writer как diagnostic context, отличается от class blockName и fieldName. Нет локального flush, rollback, mutation lock или подтверждения сохранённого файла. Sequence/frame и parent fields принадлежат inherited цепи; данный собственныйtable не доказывает полного состояния визуальной сцены.


## 0x10075270 — CStatueLion_Save_Position

Сохраняет собственный m_iPosition statue_lion после inherited persistence.

Native 10075270..100752ce, 95 bytes. Thiscall ECX=M,oneDWORDstack writerW,RET4,полныйEAX. Vtable101ba4fc+38→это тело. Сначала1000eaa0(M,W). ПриEAX0 немедленныйRET4 с0, собственный блок не пишется; уже совершённые inherited writes не откатываются.

После успеха заново читатьV иG.stringBase98. Если string_t V.targetname1d0!=0, ownerLabel=stringBase+targetname; иначе stringBase+classname0. Это offset check, не strlen. ECX=W, пятьstack args(ownerLabel,"CStatueLion" literal101ba9e0,M,table10212da0,1) →1011adc0. Передаётся объектbaseM, неM+100; offset находится вdescriptor.

Own descriptor10212da0: FIELD_INTEGER10 decimal,"m_iPosition",offset100,count1,flags0,4 raw bytes. Writer normalEAX1 возвращается без дополнительной нормализации. ПриM100=0 field record может отсутствовать, но class block record всё равно формируется. Значения вне0..4 сохраняются raw; нет попытки сериализовать animated pose вместо состояния.

OwnerLabel используется generic writer как diagnostic context, отличается от class blockName и fieldName. Нет локального flush, rollback, mutation lock или подтверждения сохранённого файла. Sequence/frame и parent fields принадлежат inherited цепи; данный собственныйtable не доказывает полного состояния визуальной сцены.


## 0x100752d0 — CStatueOwl_Save_Position

Сохраняет собственный m_iPosition statue_owl после inherited persistence.

Native 100752d0..1007532e, 95 bytes. Thiscall ECX=M,oneDWORDstack writerW,RET4,полныйEAX. Vtable101ba2b4+38→это тело. Сначала1000eaa0(M,W). ПриEAX0 немедленныйRET4 с0, собственный блок не пишется; уже совершённые inherited writes не откатываются.

После успеха заново читатьV иG.stringBase98. Если string_t V.targetname1d0!=0, ownerLabel=stringBase+targetname; иначе stringBase+classname0. Это offset check, не strlen. ECX=W, пятьstack args(ownerLabel,"CStatueOwl" literal101ba8d0,M,table10212d80,1) →1011adc0. Передаётся объектbaseM, неM+100; offset находится вdescriptor.

Own descriptor10212d80: FIELD_INTEGER10 decimal,"m_iPosition",offset100,count1,flags0,4 raw bytes. Writer normalEAX1 возвращается без дополнительной нормализации. ПриM100=0 field record может отсутствовать, но class block record всё равно формируется. Значения вне0..4 сохраняются raw; нет попытки сериализовать animated pose вместо состояния.

OwnerLabel используется generic writer как diagnostic context, отличается от class blockName и fieldName. Нет локального flush, rollback, mutation lock или подтверждения сохранённого файла. Sequence/frame и parent fields принадлежат inherited цепи; данный собственныйtable не доказывает полного состояния визуальной сцены.


## 0x100750b0 — CStatueEagle_Restore_Position

Восстанавливает собственный m_iPosition statue_eagle после inherited persistence.

Native 100750b0..100750e0, 49 bytes. Thiscall ECX=M,oneDWORDstack readerR,RET4,полныйEAX. Vtable101ba3d8+3c→это тело. Сначала1000ea60(M,R). ПриEAX0 немедленныйRET4, без собственногоReadFields; уже выполненные inherited mutations остаются.

После успеха ECX=R, четыреstack args("CStatueEagle" literal101ba9b0,M,table10212d90,1) →10117010; полныйEAX reader возвращается как есть. Нет ownerLabel/targetname argument вRestore. Count1 иtype10/offset100/flags0 подтверждены отдельным native descriptor данногоanimal.

У matching class block reader очищаетM100 передnamed records; отсутствие positionrecord означает0. Mismatch class token возвращает0 послеrewind4, но не откатывает inherited restore и token-table side effects. Сохранённое invalidDWORD не нормализуется в0..4. Здесь не объявлена защита от malformed record data.

ПослеReadFields локально нетSpawn, ResetSequenceInfo, directionhandler, sound или10074030 check. Возвращаемый1 означает normal reader path, не доказанное совпадение модели/позы или всей головоломки. Более глубокие inherited callbacks не исключаются этим локальным отсутствиемcalls.


## 0x100750f0 — CStatueHorse_Restore_Position

Восстанавливает собственный m_iPosition statue_horse после inherited persistence.

Native 100750f0..10075120, 49 bytes. Thiscall ECX=M,oneDWORDstack readerR,RET4,полныйEAX. Vtable101ba620+3c→это тело. Сначала1000ea60(M,R). ПриEAX0 немедленныйRET4, без собственногоReadFields; уже выполненные inherited mutations остаются.

После успеха ECX=R, четыреstack args("CStatueHorse" literal101baa0c,M,table10212db0,1) →10117010; полныйEAX reader возвращается как есть. Нет ownerLabel/targetname argument вRestore. Count1 иtype10/offset100/flags0 подтверждены отдельным native descriptor данногоanimal.

У matching class block reader очищаетM100 передnamed records; отсутствие positionrecord означает0. Mismatch class token возвращает0 послеrewind4, но не откатывает inherited restore и token-table side effects. Сохранённое invalidDWORD не нормализуется в0..4. Здесь не объявлена защита от malformed record data.

ПослеReadFields локально нетSpawn, ResetSequenceInfo, directionhandler, sound или10074030 check. Возвращаемый1 означает normal reader path, не доказанное совпадение модели/позы или всей головоломки. Более глубокие inherited callbacks не исключаются этим локальным отсутствиемcalls.


## 0x10075130 — CStatueLion_Restore_Position

Восстанавливает собственный m_iPosition statue_lion после inherited persistence.

Native 10075130..10075160, 49 bytes. Thiscall ECX=M,oneDWORDstack readerR,RET4,полныйEAX. Vtable101ba4fc+3c→это тело. Сначала1000ea60(M,R). ПриEAX0 немедленныйRET4, без собственногоReadFields; уже выполненные inherited mutations остаются.

После успеха ECX=R, четыреstack args("CStatueLion" literal101ba9e0,M,table10212da0,1) →10117010; полныйEAX reader возвращается как есть. Нет ownerLabel/targetname argument вRestore. Count1 иtype10/offset100/flags0 подтверждены отдельным native descriptor данногоanimal.

У matching class block reader очищаетM100 передnamed records; отсутствие positionrecord означает0. Mismatch class token возвращает0 послеrewind4, но не откатывает inherited restore и token-table side effects. Сохранённое invalidDWORD не нормализуется в0..4. Здесь не объявлена защита от malformed record data.

ПослеReadFields локально нетSpawn, ResetSequenceInfo, directionhandler, sound или10074030 check. Возвращаемый1 означает normal reader path, не доказанное совпадение модели/позы или всей головоломки. Более глубокие inherited callbacks не исключаются этим локальным отсутствиемcalls.


## 0x10075170 — CStatueOwl_Restore_Position

Восстанавливает собственный m_iPosition statue_owl после inherited persistence.

Native 10075170..100751a0, 49 bytes. Thiscall ECX=M,oneDWORDstack readerR,RET4,полныйEAX. Vtable101ba2b4+3c→это тело. Сначала1000ea60(M,R). ПриEAX0 немедленныйRET4, без собственногоReadFields; уже выполненные inherited mutations остаются.

После успеха ECX=R, четыреstack args("CStatueOwl" literal101ba8d0,M,table10212d80,1) →10117010; полныйEAX reader возвращается как есть. Нет ownerLabel/targetname argument вRestore. Count1 иtype10/offset100/flags0 подтверждены отдельным native descriptor данногоanimal.

У matching class block reader очищаетM100 передnamed records; отсутствие positionrecord означает0. Mismatch class token возвращает0 послеrewind4, но не откатывает inherited restore и token-table side effects. Сохранённое invalidDWORD не нормализуется в0..4. Здесь не объявлена защита от malformed record data.

ПослеReadFields локально нетSpawn, ResetSequenceInfo, directionhandler, sound или10074030 check. Возвращаемый1 означает normal reader path, не доказанное совпадение модели/позы или всей головоломки. Более глубокие inherited callbacks не исключаются этим локальным отсутствиемcalls.


## 0x100759f0 — CStatuePuzzleComplete_Spawn

Делает служебный completion entity несолидным, невидимым и неподвижным.

Native 100759f0..10075a17, 40 bytes. Thiscall ECX=M,no stackargs,plainRET. Concrete factory10073fd0 устанавливаетvptr101ba744,+2c→100759f0,+e8→10075a20. В точном порядке: freshV.solid10c=0; freshV.effects118=0x80; freshV.movetype108=0. effects полностью перезаписаны, неORed.

Нетprecache/model,SetOrigin,Think/Touch/Use assignment, timer, состояниеsolved илиtarget firing. VirtualUse определяется vtable, а не callbackM80 store. ПовторныйSpawn повторяеттриwrites; EAX остаётсяpointerV последнегоload, неboolean success.


## 0x10075a20 — CStatuePuzzleComplete_Use_CloseUIAndFireTargets

Закрывает Statue UI подходящего activator и активирует собственные targets.

Native 10075a20..10075a9a, 123 bytes. Thiscall ECX=M,fourstackDWORD(activatorA,caller,useType,floatValue),RET16; толькоA читается. M сохранёнEDI,AвESI. Сразуdereference*A иCALL A.virtuald0 сECX=A,безNULLguard. ПриEAX0return; нет гарантированного normalizedEAX status.

При ненулевом результате читатьfreshA.pev.edict, engineMessageBegin(1,mutableID102265c8,NULL,A.edict),WriteByte(0),WriteString("gfx/vgui/640_eagle_button.tga"),MessageEnd. ID не фиксированнаяконстанта. Bounded registration100e6598..100e65b5 регистрируетexact"Statue" сsize-1,пишетID102265c8. Ранее закреплённый client handler вstatue-use читаетstate0 и скрываетUI; наличие trailing asset string не превращает это вopen command.

Только послеMessageEnd читатьfreshM.pev.target1cc иfreshG.stringBase98. DirectFireTargets10101ff0(targetString,M,M,3,+0.0): activator иcaller обаcompletionM, НЕA; type3 literal, value rawzero, не входныеcaller/type/value. ОстаточныйDWORD наstack изmessageargs перезаписывается0 и используетсяvalue аргументом, поэтому Ghidra single-argument call неполон.

Ни target string_t0,ни NULL/resolved target result не отсекаютсяздесь; далее действует genericFireTargets exact-targetname iteration. Нетmaster gate,combination recheck,solved latch,delay,one-shot removal илиcooldown. Повторные ненулевыеA.virtuald0 вызовы повторяютUI message иtarget dispatch. Оригинальный combinationcheck10074030 вызываетvirtuale8 сfirst-player activator, но этотUse не проверяетпроисхождениевызова и не гарантируетживого/действительногоA.

Выборtargets/state callbacks, клиентская доставка иповедениеengine message callbacks остаются внешнимиграницами. Доказан локальныйABI/order; полное восстановлениебинарника,карт илиnetwork transport не заявлено.

## Границы и воспроизводимость

capture.py сохраняет source/native,raw PE descriptors,RTTI,spawn switches,literals,API slots,aligned direct edges и ограниченные data/lexical references. verify.py независимо строит PE map, проверяет каждый конкретный primary, полный byte coverage, tables,ABI,callback order,notes equality и frozen pending baseline. Replay capture→writer→verify не меняет ни одного файла пакета; historical документы сравниваютсяпобайтно.

Закрыты18 тел. Factories,Precache,ObjectCaps,sequence helpers здесь supports безновыхREVIEW. Whole-map completion,actual animation/resources,client direction buttons иengine runtime behaviour этим пакетом не закрыты. Более ранние pinned документы не переписывались; текущаянавигация уточняетпродолжение. Игровыеисходники/ресурсы нетронуты.
