# CTriggerChangeTarget / CTriggerChangeValue: настройки, изменение целей и persistence

PASS264. Пятнадцать существующих C-файлов оригинального server DLL; все 15 полных машинных тел прочитаны, 1056 байт. Разбор объединяет независимые native-аудиты lifecycle, Use и persistence. RTTI, экспорты и таблицы методов определяют принадлежность классов. Это статический анализ, не готовые собираемые исходники или проверка всей игры. DLL, игра и оригинальные ресурсы не исполнялись и не изменялись. Предложенные имена методов описательные; имена классов и экспортов взяты из оригинального PE.

M=this, V=DWORD[M+4], G=DWORD[10223188], S=DWORD[G+98]. Адреса/смещения hex; индексы engine slots и export ordinal явно decimal. У обоих классов размерf0, inherited CBaseDelay заканчивается перед собственным DWORD ec. Изменяемый string_t хранится в M+ec. Поля delay+dc, killtarget+e0 и activator handle+e4 принадлежат базе; их наличие не доказывает использование в собственных Use.

Target: factory10108070, vptr101e3c68, COL10202038, TypeDescriptor1021fd04 с .?AVCTriggerChangeTarget@@. Value: factory101080d0, vptr101e3dd0, COL10202088, TypeDescriptor1021fd28 с .?AVCTriggerChangeValue@@. Обе RTTI-цепочки идут через CBaseDelay/CBaseEntity. По71 bounded entries каждой таблицы: Target имеет шесть отличий от CBaseDelay, Value пять; плюс две factory и два export дают15 собственных записей. Таблицы заканчиваются через11ch байт, соседние строки не являются методами. Value Spawn остаётся shared1000e220 и не засчитывается повторно.


## 0x10108070 — CTriggerChangeTarget_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerChangeTarget размеромf0 и привязывает его к entvars. Не вызывает Spawn и не задаёт новое имя/значение.

cdecl(entvars*), обычный RET, EAX=object; 92 байта10108070..101080cc exclusive. Нулевой вход вызывает CreateEntity10222f9c, index21 decimal; ненулевой edict даёт V=edict+80h. Затем читается V+20c. Если edict и его privateData+7c ненулевые, возвращается существующий объект без проверки класса/vptr, перепривязки или новых записей. Иначе PvAllocEntPrivateData10223044(edict,f0), cdecl два аргумента, cleanup8. При успехе записываются только vptr101e3c68 и object+4=сохранённый V. Аргумент стека перезаписывается промежуточным V/результатом allocator.

Нет безопасной обработки отказов: CreateEntityNULL оставляет чтение[NULL+20c], allocationNULL ведёт к записи V в[NULL+4]. Нельзя заменять их доказанным return0. Псевдокод Ghidra с iRam00000004 ошибочно объединяет существующий private path с плохой записью: native existing-object branch возвращается без неё. Инициализация остальных полей, zero-fill, classname и engine attachment остаются внешним lifecycle; собственного constructor/base-constructor вызова нет.

## 0x101080d0 — CTriggerChangeValue_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerChangeValue размеромf0 и привязывает его к entvars. Не вызывает Spawn и не задаёт новое имя/значение.

cdecl(entvars*), обычный RET, EAX=object; 92 байта101080d0..1010812c exclusive. Нулевой вход вызывает CreateEntity10222f9c, index21 decimal; ненулевой edict даёт V=edict+80h. Затем читается V+20c. Если edict и его privateData+7c ненулевые, возвращается существующий объект без проверки класса/vptr, перепривязки или новых записей. Иначе PvAllocEntPrivateData10223044(edict,f0), cdecl два аргумента, cleanup8. При успехе записываются только vptr101e3dd0 и object+4=сохранённый V. Аргумент стека перезаписывается промежуточным V/результатом allocator.

Нет безопасной обработки отказов: CreateEntityNULL оставляет чтение[NULL+20c], allocationNULL ведёт к записи V в[NULL+4]. Нельзя заменять их доказанным return0. Псевдокод Ghidra с iRam00000004 ошибочно объединяет существующий private path с плохой записью: native existing-object branch возвращается без неё. Инициализация остальных полей, zero-fill, classname и engine attachment остаются внешним lifecycle; собственного constructor/base-constructor вызова нет.

## 0x1010ce90 — CTriggerChangeTarget_KeyValue

Распознаёт точный ключ m_iszNewTarget, сохраняет выделенный движком string_t в M+ec и помечает ключ обработанным. Остальные ключи передаёт CBaseDelay.

thiscall(M,K), RET4; 104 байта1010ce90..1010cef8 exclusive. K+4=key, K+8=value, K+c=fHandled. Inline strcmp сравнивает полную NUL-терминированную строку с literal101dfea4, case-sensitive, без alias, prefix match или изменения регистра. NULL K/key не проверяются; value передаётся allocator без проверки.

Совпадение: cdecl AllocString10223054(K.value), cleanup4; полный EAX→M+ec, затем исходный K+c=1. Даже0/high-bit result записывается; проверки успешности, освобождения предыдущего ID, numeric parsing и pool-base арифметики нет. M и K сохранены в EDI/ESI через callback; запись поля предшествует handled. Этот метод только сохраняет строку, не меняет найденные entity.

Несовпадение: исходный K и this=M передаются101023c0 CBaseDelay_KeyValue, callee cleanup4, затем wrapper RET4. Локально M.ec/fHandled не меняются; база обрабатывает delay/killtarget и делегирует остальные ключи дальше согласно прежнему server-queue-b contract. EAX incidental, не Boolean статуса.

## 0x1010cf00 — CTriggerChangeValue_KeyValue

Распознаёт точный ключ m_iszNewValue, сохраняет выделенный движком string_t в M+ec и помечает ключ обработанным. Остальные ключи передаёт CBaseDelay.

thiscall(M,K), RET4; 104 байта1010cf00..1010cf68 exclusive. K+4=key, K+8=value, K+c=fHandled. Inline strcmp сравнивает полную NUL-терминированную строку с literal101dfeb4, case-sensitive, без alias, prefix match или изменения регистра. NULL K/key не проверяются; value передаётся allocator без проверки.

Совпадение: cdecl AllocString10223054(K.value), cleanup4; полный EAX→M+ec, затем исходный K+c=1. Даже0/high-bit result записывается; проверки успешности, освобождения предыдущего ID, numeric parsing и pool-base арифметики нет. M и K сохранены в EDI/ESI через callback; запись поля предшествует handled. Этот метод только сохраняет строку, не меняет найденные entity.

Несовпадение: исходный K и this=M передаются101023c0 CBaseDelay_KeyValue, callee cleanup4, затем wrapper RET4. Локально M.ec/fHandled не меняются; база обрабатывает delay/killtarget и делегирует остальные ключи дальше согласно прежнему server-queue-b contract. EAX incidental, не Boolean статуса.

## 0x1010ea00 — CTriggerChangeTarget_ObjectCaps

Возвращает нулевую маску возможностей, предварительно вызывая virtual40 связанного объекта M+14, если тот существует. Маска дочернего callback не передаётся, но его побочные эффекты не отменяются.

thiscall без stack arguments, RET; 15 байт1010ea00..1010ea0f exclusive. ECX=DWORD[M+14], TEST; ненулевой→CALL DWORD[[ECX]+40h]. Затем XOR EAX,EAX и RET. Никаких OR/AND с базовыми flags, кэширования или чтения M после callback. Тип связанного объекта нельзя уточнить по одному этому телу; ECX после произвольного callback не гарантируется.

Null-linked path не читает vptr и не вызывает helper. NonNULL path не проверяет null-vptr/self-cycle и может иметь внешние ошибки. При нормальном возврате результат полный DWORD0; это не FCAP_DONT_SAVE и не side-effect-free return0 при наличии связанного объекта.

## 0x1010ea10 — CTriggerChangeValue_ObjectCaps

Возвращает нулевую маску возможностей, предварительно вызывая virtual40 связанного объекта M+14, если тот существует. Маска дочернего callback не передаётся, но его побочные эффекты не отменяются.

thiscall без stack arguments, RET; 15 байт1010ea10..1010ea1f exclusive. ECX=DWORD[M+14], TEST; ненулевой→CALL DWORD[[ECX]+40h]. Затем XOR EAX,EAX и RET. Никаких OR/AND с базовыми flags, кэширования или чтения M после callback. Тип связанного объекта нельзя уточнить по одному этому телу; ECX после произвольного callback не гарантируется.

Null-linked path не читает vptr и не вызывает helper. NonNULL path не проверяет null-vptr/self-cycle и может иметь внешние ошибки. При нормальном возврате результат полный DWORD0; это не FCAP_DONT_SAVE и не side-effect-free return0 при наличии связанного объекта.

## 0x1010f770 — CTriggerChangeTarget_Restore

Восстанавливает собственный string_t m_iszNewTarget после CBaseDelay и возвращает полный результат reader. Восстановление строки само по себе не запускает изменение целевой entity.

thiscall(M,reader*), RET4; 49 байт1010f770..1010f7a1 exclusive. M сохранён ESI. Сначала прямой CBaseDelay_Restore10102850 с исходными M/reader. Полный EAX==0 завершает wrapper без собственного блока; любой ненулевой результат, включая high-bit, разрешает продолжение. После parent исходный reader перечитывается из[EBP+8], ECX устанавливается из этого свежего slot. Поэтому возможная мутация caller slot влияет на derived reader, хотя нормальное поведение parent не утверждается.

ReadFields10117010 получает четыре DWORD (block101e3d84 "CTriggerChangeTarget",M,table1021a3a0,count1), callee cleanup16. Полный EAX возвращается без boolean-нормализации. Нет дополнительной записи M.ec, Spawn/Use, нормализации содержимого строки, target dispatch или rollback уже восстановленной базы.

Собственный descriptor1021a3a0: FIELD_STRING=1, имяm_iszNewTarget, offsetec, count1,flags0. Это string_t, а не raw char* или числовое игровое значение. Уже разобранный type1 serializer восстанавливает handle из строкового содержимого, пустое содержимое соответствует0; сам wrapper не парсит его. База включает delay+dc, killtarget+e0 и activator handle+e4 по прежнему server-toggle-persistence contract. Полнота runtime восстановления всех инвариантов не следует из одной успешной reader операции.

## 0x1010f7b0 — CTriggerChangeValue_Restore

Восстанавливает собственный string_t m_iszNewValue после CBaseDelay и возвращает полный результат reader. Восстановление строки само по себе не запускает изменение целевой entity.

thiscall(M,reader*), RET4; 49 байт1010f7b0..1010f7e1 exclusive. M сохранён ESI. Сначала прямой CBaseDelay_Restore10102850 с исходными M/reader. Полный EAX==0 завершает wrapper без собственного блока; любой ненулевой результат, включая high-bit, разрешает продолжение. После parent исходный reader перечитывается из[EBP+8], ECX устанавливается из этого свежего slot. Поэтому возможная мутация caller slot влияет на derived reader, хотя нормальное поведение parent не утверждается.

ReadFields10117010 получает четыре DWORD (block101e3eec "CTriggerChangeValue",M,table1021a3b0,count1), callee cleanup16. Полный EAX возвращается без boolean-нормализации. Нет дополнительной записи M.ec, Spawn/Use, нормализации содержимого строки, target dispatch или rollback уже восстановленной базы.

Собственный descriptor1021a3b0: FIELD_STRING=1, имяm_iszNewValue, offsetec, count1,flags0. Это string_t, а не raw char* или числовое игровое значение. Уже разобранный type1 serializer восстанавливает handle из строкового содержимого, пустое содержимое соответствует0; сам wrapper не парсит его. База включает delay+dc, killtarget+e0 и activator handle+e4 по прежнему server-toggle-persistence contract. Полнота runtime восстановления всех инвариантов не следует из одной успешной reader операции.

## 0x1010ff70 — CTriggerChangeTarget_Save

Записывает собственную строку m_iszNewTarget после CBaseDelay в отдельный именованный блок. Имя entity используется как диагностическая метка владельца, не как дополнительное сохраняемое поле.

thiscall(M,writer*), RET4; 95 байт1010ff70..1010ffcf exclusive. M сохраняется ESI, исходный writer — EDI до вызова CBaseDelay_Save10102ac0. Полный EAX==0 возвращает0 без derived блока; любой ненулевой EAX продолжает. После parent читаются свежие M.pev, G, S и V.targetname1d0. Ненулевой targetname handle даёт ownerLabel=S+handle, иначе S+V.classname. Проверяется handle, не пустота строки; арифметика modulo2^32, без guards отрицательных/невалидных значений.

ECX=сохранённый исходный EDI writer, даже если parent изменил caller stack slot. WriteFields1011adc0 получает пять DWORD (ownerLabel,block101e3d84 "CTriggerChangeTarget",M,table1021a3a0,count1), callee cleanup20. Между post-parent чтениями и writer нет промежуточного callback. Полный EAX writer сохраняется; ESI/EDI/EBP восстанавливаются. Отличие от Restore: тот перечитывает caller reader slot после parent, этот использует первоначальный writer.

Таблица содержит ровно один FIELD_STRING descriptor m_iszNewTarget наec/count1/flags0; сохраняется строковое имя цели. Собственное значение не преобразуется, target lookup/Use/Spawn не вызываются. Нет rollback уже записанной базы, а ненулевой EAX не гарантирует ёмкость/целостность save file. Сериализация строки, relocation, overlay и ограничения ReadFields/WriteFields остаются существующим server-serializer contract; эти helpers повторно не засчитываются.

## 0x1010ffd0 — CTriggerChangeValue_Save

Записывает собственную строку m_iszNewValue после CBaseDelay в отдельный именованный блок. Имя entity используется как диагностическая метка владельца, не как дополнительное сохраняемое поле.

thiscall(M,writer*), RET4; 95 байт1010ffd0..1011002f exclusive. M сохраняется ESI, исходный writer — EDI до вызова CBaseDelay_Save10102ac0. Полный EAX==0 возвращает0 без derived блока; любой ненулевой EAX продолжает. После parent читаются свежие M.pev, G, S и V.targetname1d0. Ненулевой targetname handle даёт ownerLabel=S+handle, иначе S+V.classname. Проверяется handle, не пустота строки; арифметика modulo2^32, без guards отрицательных/невалидных значений.

ECX=сохранённый исходный EDI writer, даже если parent изменил caller stack slot. WriteFields1011adc0 получает пять DWORD (ownerLabel,block101e3eec "CTriggerChangeValue",M,table1021a3b0,count1), callee cleanup20. Между post-parent чтениями и writer нет промежуточного callback. Полный EAX writer сохраняется; ESI/EDI/EBP восстанавливаются. Отличие от Restore: тот перечитывает caller reader slot после parent, этот использует первоначальный writer.

Таблица содержит ровно один FIELD_STRING descriptor m_iszNewValue наec/count1/flags0; Value, несмотря на название, сохраняет строку, не int/float. Собственное значение не преобразуется, target lookup/Use/Spawn не вызываются. Нет rollback уже записанной базы, а ненулевой EAX не гарантирует ёмкость/целостность save file. Сериализация строки, relocation, overlay и ограничения ReadFields/WriteFields остаются существующим server-serializer contract; эти helpers повторно не засчитываются.

## 0x10110c20 — CTriggerChangeTarget_Spawn_NoOp

Пустой собственный Spawn CTriggerChangeTarget. Не задаёт новую цель, задержку или параметры entity.

Единственная инструкция C2 00 00, RET0; 3 байта10110c20..10110c23 exclusive. Нет чтений ECX/памяти, вызовов, записей или задания EAX. Связан с vtable+2c. Нельзя выводить начальное значение M.ec из этого метода.

У CTriggerChangeValue слот+2c указывает на уже разобранный shared1000e220, также RET0. Отдельного собственного Value Spawn в этих15 записях нет; поведение allocator/KeyValue/Restore не подменяется предположением о нулевой инициализации.

## 0x10114680 — CTriggerChangeTarget_Use

Меняет поле target у одного найденного объекта; специальное новое имя *locus заменяется targetname активатора. После успешного поиска запрашивает monster pointer у найденного объекта и очищает goal pointer возвращённого объекта, в том числе после ошибки отсутствующего locus.

thiscall(M,activator,caller,useType,floatValue), четыре DWORD, RET10h; 218 байт10114680..1011475a exclusive. Только activator читается; caller/type/value игнорируются. Нет type gate, master/spawnflag/time/once checks или float operations. Первый вызов cdecl10118500(NULL,S+V.target1cc,activator), три DWORD/cleanup0c, context/alias-aware lookup согласно существующему server-targets contract. Обрабатывается один возвращённый private object T, без перечисления, повторного поиска или FlushAliases. Нулевой target string_t не отфильтрован; NULL результат поиска сразу завершает тело без изменения.

M сохранён EBX, исходный activator — EDI до lookup, T — ESI после него. После успеха G/S перечитываются, свежий S записывается поверх первого входного stack slot[EBP+8]; activator при этом остаётся в EDI. Сравнение S+M.ec с literal101a2d8c *locus — полное case-sensitive NUL comparison, без trim/alias/prefix. Нулевой handle всё равно сравнивается через S. Не-locus: свежему T.pev.target1cc присваивается raw M.ec, без AllocString/копии/разрешения replacement aliases. Это string_t, не pointer.

Exact *locus и ненулевой activator: T.pev.target1cc получает raw activator.pev.targetname1d0. Нулевое имя очищает target; нет classname fallback, генерации имени или записи entity pointer. Совпадение T с M/activator не запрещено. Exact *locus при NULL activator не пишет target, а вызывает AlertMessage1022303c(4,format101e3d9c,S+свежий M.pev.targetname). Формат: trigger_changetarget "%s" requires a locus! с завершающим LF; все три cdecl аргумента присутствуют. Severity4 не означает ранний выход: выполнение продолжается.

После всех трёх success-lookup ветвей свежий T.vptr используется для no-arg thiscall T.virtual78(). Ненулевой результат H получает DWORD[H+0c]=0; NULL не изменяется. +0c связан с m_pGoalEnt через существующий server-parent-tree descriptor, а virtual78 — MyMonsterPointer-style query из прежних контрактов. H не обязан совпадать с T; не следует заменять это очисткой enemy/EHANDLE найденной сущности. Порядок: assignment либо error log, затем query, затем goal clear. Callback ошибки может изменить vtable; query перечитывает его, но T остаётся прежним. Нет rollback, route recalculation, FireTargets, UseTargets, удаления relay или гарантии времени жизни T/H. EAX incidental, не Boolean успеха.

## 0x10114760 — CTriggerChangeValue_Use

Передаёт новую строку значения в virtual KeyValue одного найденного объекта, используя собственный netname как имя ключа. Не парсит значение и не проверяет, обработал ли получатель ключ.

thiscall(M,activator,caller,useType,floatValue), четыре DWORD, RET10h; 115 байт10114760..101147d3 exclusive. Читается только activator для cdecl10118500(NULL,S+V.target1cc,activator), три аргумента/cleanup0c. Используется существующий context/alias lookup, не engine targetname-only search. Один T либо NULL, без перебора/FlushAliases; NULL завершает тело без вызова KeyValue. Входные type/value/caller не определяют ключ или новое значение, никаких master/once/flags gates нет.

После lookup заново читаются M.pev/G/M.ec/V.netname1d4. На стеке EBP-10h создаётся16-byte KeyValueData: +0 szClassName НЕ ИНИЦИАЛИЗИРОВАН, +4 szKeyName=S+свежий V.netname1d4, +8 szValue=S+свежий M.ec, +c fHandled=0. M.ec читается до V.netname; stringbase читается из одного захваченного G, без промежуточного callback. Используется именно netname1d4, не targetname1d0/message1d8. Роли полей закреплены порядком SDK KeyValueData; указатели не копируют и не выделяют строки.

Затем fresh T.vptr, thiscall T.virtual34(&localKeyValueData), один DWORD/calleeRET4. Нет global DispatchKeyValue/EntvarsKeyvalue, прямой записи target fields или передачи activator дальше. Нельзя обнулять весь KVD и считать первый DWORD NULL/classname: оригинал оставляет прежние stack bytes. Реальное чтение этого поля произвольным override — внешняя граница поведения.

K.fHandled и результат callback после возврата не проверяются; нет fallback, если ключ неизвестен, проверки0/пустоты key/value или повторного вызова базы. Parsing/delegation принадлежат конкретному virtual KeyValue. Локальный KVD живёт только до возврата; это не heap-owned данные для сохранения получателем. Lookup может вернуть сам M/activator или другой тип. EAX incidental (или0 от failed lookup), не нормализованный успех. Этот wrapper не использует inherited delay/killtarget и не вызывает FireTargets.

## 0x10115e30 — trigger_changetarget_ExportFactoryThunk

Экспорт trigger_changetarget передаёт создание entity соответствующей фабрике. Не является непосредственным обработчиком активации.

Оригинальная export directory: ordinal769 decimal, VA10115e30. Тело5 байт E9 3B 22 FF FF, tail JMP10108070; диапазон10115e30..10115e35 exclusive. Стек, аргумент entvars* и результат наследуются от factory; отдельного RET/Spawn/Use нет.

Ghidra разворачивает factory в C экспортного thunk, но native содержит только один JMP. Этот C-файл не обозначает вторую независимую реализацию allocation; реальные factory failure paths остаются в связанном контракте.

## 0x10115e40 — trigger_changevalue_ExportFactoryThunk

Экспорт trigger_changevalue передаёт создание entity соответствующей фабрике. Не является непосредственным обработчиком активации.

Оригинальная export directory: ordinal770 decimal, VA10115e40. Тело5 байт E9 8B 22 FF FF, tail JMP101080d0; диапазон10115e40..10115e45 exclusive. Стек, аргумент entvars* и результат наследуются от factory; отдельного RET/Spawn/Use нет.

Ghidra разворачивает factory в C экспортного thunk, но native содержит только один JMP. Этот C-файл не обозначает вторую независимую реализацию allocation; реальные factory failure paths остаются в связанном контракте.

# Доказательства и оставшиеся границы

capture.py закрепляет SHA оригинального DLL, исходных C/index, все15 ASM, RTTI/export/vtable, именованные строки и два собственных16-byte descriptor. REA procedure_info подтверждает диапазоны; Ghidra-прототипы сами по себе не определяют ABI. audit-lifecycle.md/audit-save.md/audit-use.md фиксируют независимые разборы. verify.py проверяет original-byte provenance и bounded fixtures; интерпретируются сохранённые инструкции с явными внешними callbacks, без загрузки DLL.

Use fixtures проверяют lookup, точный *locus, error-continuation, свежие callback-dependent чтения, goal clear и uninitialized KVD header. Persistence fixtures проверяют parent-zero, полный EAX, cached writer против fresh reader и обновлённые post-parent label sources. Parent/serializer/engine callback internals остаются mocked; это не runtime round trip или доказательство всей игры. Конкретное имя m_pGoalEnt+0c закреплено native descriptor10211760 в существующем server-parent-tree/evidence.json, namepointer101a5e24; H из virtual78 при этом не обязан быть T.

Ни одно собственное lifecycle тело не доказывает engine zero-fill, валидность строк, lifetime найденных объектов или фактический успех сохранения. Value Spawn shared1000e220 не включён в новые15 карточек. Существующие CBaseDelay/target lookup/serializer/monster-query контракты используются как зависимости, их REVIEW повторно не засчитывается. Отсутствие проверок и uninitialized szClassName сохраняются как наблюдения оригинала, а не молча исправляются. Процент REVIEW — охват сохранённого декомпилята, не доля готовых собираемых исходников.
