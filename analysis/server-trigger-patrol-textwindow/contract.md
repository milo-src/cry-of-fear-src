# CTriggerSetPatrol / CTriggerTextWindow: маршрут NPC и сообщение интерфейсу

PASS265. Двенадцать существующих C-файлов оригинального server DLL; все12 полных машинных тел прочитаны, 714 байт. Независимые native-аудиты lifecycle, Use и persistence определяют ABI и порядок действий. Это статический анализ, не готовые собираемые исходники или проверка всей игры. DLL, игра и оригинальные ресурсы не исполнялись и не изменялись. Имена классов/экспортов взяты из оригинального PE, предложенные имена методов описательные.

M=this, V=DWORD[M+4], G=DWORD[10223188], S=DWORD[G+98]. Адреса и смещения hex; export ordinals и engine indices явно decimal. SetPatrol размерf0, наследует CBaseDelay/CBaseEntity; собственный string_t m_iszPath находится в ec. TextWindow размерdc, непосредственно наследует CBaseEntity и не имеет собственного ec или CBaseDelay-полей.

SetPatrol: factory10108910, vptr101e3538, COL10201ef8, TypeDescriptor1021fc88 `.?AVCTriggerSetPatrol@@`, CHD10201f0c/BCA10201f1c с тремя базовыми записями. Все71 слота сравнены с CBaseDelay101a3478: только +2c Spawn, +34 KeyValue, +38 Save, +3c Restore, +40 ObjectCaps, +e8 Use отличаются. Следующее DWORD после11ch байт начинает строку CTriggerSetPatrol. TextWindow: factory10108a30, vptr101e4318, COL102021c0, TypeDescriptor1021fdb0 `.?AVCTriggerTextWindow@@`, CHD102021d4/BCA102021e4 с двумя записями. Все71 слота сравнены с корректной CBaseEntity101a2360 (COL101f8398/type1021c59c): только +40 и +e8 отличаются. Следующее DWORD101e4434=1020220c — соседний COL, не метод. TextWindow Spawn1000e220/KeyValue1000dba0/Save10018000/Restore10017f30 остаются inherited REVIEW и повторно не засчитываются.

## 0x10108910 — CTriggerSetPatrol_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerSetPatrol размеромf0 и привязывает его к entvars. Не вызывает Spawn и не начинает патрулирование.

cdecl(entvars*V), plain RET, EAX=object;92 байта10108910..1010896c exclusive. ESI сохраняет V. NULL вход вызывает CreateEntity10222f9c, index21 decimal, без аргументов; ненулевой edict даёт V=edict+80h. Читается edict=[V+20c]; ненулевой edict.private7c возвращается без проверки класса/vptr, перепривязки pev или allocation. Иначе PvAllocEntPrivateData10223044(edict,f0), два cdecl аргумента/cleanup8, даже если edictNULL. Успех записывает только vptr101e3538 и object+4=сохранённый V. Caller argument slot переиспользуется для промежуточного V/allocator result.

CreateEntityNULL приводит к чтению[20c] на10108931. AllocationNULL ведёт к записи V в[4] на10108966, не graceful return0. Ghidra iRam00000004 ошибочно объединяет эту ветку с existing-private path; native existing object возвращается без плохой записи. Нет constructor/base-constructor, zero-fill, classname/default-path initialization или Spawn; engine attachment/initialization остаются внешним контрактом.

## 0x10108a30 — CTriggerTextWindow_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerTextWindow размеромdc и привязывает его к entvars. Не отправляет сообщение и не создаёт клиентскую панель.

cdecl(entvars*V), plain RET, EAX=object;92 байта10108a30..10108a8c exclusive. NULL вход через CreateEntity10222f9c даёт V=edict+80h при ненулевом edict. Существующий private7c от edict=[V+20c] возвращается без class/vptr проверки и записей. Иначе PvAllocEntPrivateData10223044(edict,dc), два cdecl аргумента/cleanup8; success пишет vptr101e4318 и object+4=сохранённый ESI V. Нулевой edict передаётся allocator как есть; caller argument slot изменяется.

CreateEntityNULL оставляет чтение[20c] на10108a51; allocationNULL оставляет запись[4] на10108a86. Нет безопасной обработки ошибок, базового конструктора, явной инициализации полей, Spawn или отправки TextWindow. Размерdc и RTTI устанавливают CBaseEntity-базу; приписывать этому объекту CBaseDelay ec/killtarget/delay поля нельзя. Expanded C экспортов не является дополнительной реализацией allocation.

## 0x1010d820 — CTriggerSetPatrol_KeyValue

Распознаёт точный ключ m_iszPath, сохраняет выделенный движком string_t в M+ec и помечает ключ обработанным. Остальные ключи передаёт CBaseDelay.

thiscall(M,K), RET4;104 байта1010d820..1010d888 exclusive. K+4=key,K+8=value,K+c=handled. Inline strcmp сравнивает всю NUL-строку с literal101dfe28 m_iszPath, case-sensitive, без aliases/prefix/casefold или NULL guards. Это настройка имени пути/entity, не загрузка файла.

Совпадение вызывает cdecl AllocString10223054(rawK.value),cleanup4. Полный EAX→M+ec на1010d867, затем исходный K+c=1 на1010d86d. M/K сохранены через callback в EDI/ESI, запись поля предшествует handled.0/high-bit result тоже записывается; нет проверки успеха, numeric parsing, pool conversion, освобождения предыдущей строки или route lookup. Несовпадение передаёт исходные M/K в CBaseDelayKeyValue101023c0, callee cleanup4, затем wrapper RET4; local handled не форсируется. EAX incidental, не Boolean. Существующий server-queue-b описывает delay/killtarget и дальнейшую1000dba0 делегацию.

## 0x1010ea70 — CTriggerSetPatrol_ObjectCaps

Вызывает ObjectCaps связанного объекта M+14, если тот существует, и возвращает0 независимо от его результата.

thiscall/no-stack-args, plain RET;15 байт1010ea70..1010ea7f exclusive. Сначала ECX=[M+14]; nonNULL вызывает fresh virtual+40 на linked receiver, затем XOR EAX,EAX. Callback side effects сохраняются, его mask отбрасывается. Нет OR/AND capability flags, DONT_SAVE, self-cycle/null-vptr guard или чтений M после callback. Тип linked объекта не установлен этим телом; это не чистая функция constant-zero.

## 0x1010ea80 — CTriggerTextWindow_ObjectCaps

Вызывает ObjectCaps связанного объекта M+14, если тот существует, и возвращает0 независимо от его результата.

thiscall/no-stack-args, plain RET;15 байт1010ea80..1010ea8f exclusive, байты идентичны SetPatrol ObjectCaps. Native загружает linked pointer, условно dispatch virtual+40, только затем обнуляет полный EAX. Внешние side effects не исчезают; callback type/lifetime и безопасная обработка циклов не доказаны. Отсутствие capability bits не означает отсутствия inherited persistence.

## 0x1010f930 — CTriggerSetPatrol_Restore

После успешного CBaseDelay Restore восстанавливает собственное строковое поле m_iszPath через ReadFields. Возвращает полный результат вызванного сериализатора.

thiscall(M,reader),RET4;49 байт1010f930..1010f961 exclusive. M сохранён ESI. Parent10102850 с исходным reader: EAX0 немедленно возвращается; любой nonzero продолжает. Затем reader заново читается из[EBP+8] в ECX; ReadFields10117010(block101e3654,originalM,table1021a270,1),callee cleanup16. Ненулевой результат не нормализуется в1. Caller-context mutation родителем влияет на перечитанный reader; не утверждается, что реальный parent обычно меняет этот slot.

Таблица1021a270 — один16-byte descriptor `0100000028fe1d10ec00000001000000`:type1 FIELD_STRING,name101dfe28 m_iszPath,offsetec,count1,flags0; block101e3654 CTriggerSetPatrol. Это string_t имени пути, не указатель найденного entity или полный route graph. Wrapper сам не пишетec, не вызывает Spawn/Use/lookup/route и не делает rollback parent/reader side effects. Существующий server-toggle-persistence и server-serializer определяют базу и string handling.

## 0x10110210 — CTriggerSetPatrol_Save

После успешного CBaseDelay Save сохраняет m_iszPath как FIELD_STRING, используя targetname либо classname для диагностической подписи блока.

thiscall(M,writer),RET4;95 байт10110210..1011026f exclusive. M сохранён ESI, исходный writer сохранён EDI до parent10102ac0. Parent EAX0 short-circuit; любой nonzero продолжает. После parent свежие V=[M+4],G=[10223188],S=[G+98],V.targetname1d0. Ненулевой raw targetname выбирает S+targetname, нулевой — S+V.classname0. Проверяется handle, не содержимое строки; сложение modulo32, без signed/invalid handle checks.

ECX=cached original writer, даже после parent mutation caller argument. WriteFields1011adc0(owner_label,block101e3654,originalM,table1021a270,1),callee cleanup20, полный EAX наружу. Owner label не дополнительный descriptor; table содержит только m_iszPath@ec FIELD_STRING. Между fresh label reads и writer нет callback. Нет local conversion, route snapshot или rollback. Success writer не доказывает целостность всего save-file; generic serializer/base остаются зависимостями.

## 0x10111180 — CTriggerSetPatrol_Spawn

Собственный Spawn ничего не делает и немедленно возвращается.

Три байта10111180..10111183 exclusive, C2 00 00 RET0. Нет reads/writes/calls или инициализации EAX. Не очищает path, не назначает Think/Use, не строит маршрут и не активирует target. Инициализация allocation/engine не следует из no-op Spawn. TextWindow использует shared1000e220 и не добавляет отдельной собственной записи.

## 0x101159f0 — CTriggerSetPatrol_UseResolveGoalAndReadyRoute

Находит один целевой объект и один объект пути с учётом activator, получает monster interface первого и передаёт ему второй для подготовки маршрута и idle schedule.

thiscall(M,activator,caller,useType,floatValue),RET10h;108 байт101159f0..10115a5c exclusive. Только activator читается; caller/type/value игнорируются. Нет ON/OFF/TOGGLE, master, time, spawnflag или once gates. EDI сохраняет M, ESI исходный activator. Первый cdecl10118500(NULL,S+V.target1cc,savedActivator)→A в EBX. Затем безусловно второй10118500(NULL,freshS+[M+ec],sameSavedActivator)→B в ESI, даже если ANULL. G/S/M.ec перечитываются после первого callback. По три аргумента на lookup, общий cleanup18h после обоих; не шесть аргументов одного вызова.

Только после двух lookup: ANULL или BNULL→return. Иначе fresh A.virtual78()→H; HNULL→return. Ненулевой H получает direct100c2650 с ECX=H и одним stack B, callee RET4. Результат ignored; B сохранён и не перечитывается после virtual callback. Не требуется H=A. Разрешены aliases между M/A/B/H/activator; нет anti-self, RTTI, life/team/range проверки или enumeration.10118500 — существующий alias/group/context resolver server-targets, включая *locus; это не два простых engine FindEntityByString и не FlushAliases.

Готовый helper100c2650 описан server-monster-attack-policy как Monster_ReadyTargetRouteAndIdleSchedule: nonNULL B пишет H.goal0c,goal2b8=10h,movementActivity2d0=5 при cached movetype5 иначе3; RefreshRoute100bddb0, diagnostic при failure с продолжением; SetState100c2a70(1),fresh virtual18c(2),ChangeSchedule1000aa50 без NULL guard. Это не простое SetEnemy. Текущий Use не телепортирует и не исполняет будущие movement/tasks синхронно; route/helper internals не засчитываются заново.

## 0x10115a60 — CTriggerTextWindow_UseSendToSelectedRecipient

Выбирает activator с ненулевым IsPlayer-подобным ответом либо fallback entity и отправляет ему TextWindow с одной строкой pev.message.

thiscall(M,activator,caller,useType,floatValue),RET10h;131 байт10115a60..10115ae3 exclusive. Только activator читается. NonNULL activator.virtuald0() проверяется по полному EAX: любой nonzero сохраняет исходный activator, не только AL1. Alive/connected/RTTI не проверяются. При NULL или EAX0 вызывается10223068(1)=PEntityOfEntIndex(1); только NULL edict вызывает1022305c(0)=PEntityOfEntOffset(0), не index0 lookup. Из chosenedict берётся private7c без проверки private/повторного IsPlayer. Если нет edict/private, дальнейшее безусловное[ESI+4] обращается к4: original fault, не skip.

Получатель — selected private.current pev.containingedict20c, не обязательно fallback edict. После virtual callback pev читается свежим; NULL containingedict передаётся как есть. MessageBegin10223000(1,currentIDglobal10226540,NULLorigin,recipient),четыре cdecl DWORD; destination1=MSG_ONE, не broadcast. RuntimeID читается при отправке,0 не проверяется. После Begin callback заново читаются ownM.pev.message1d8,G,S; WriteString10223020(S+message),один аргумент. Нет snapshot строки доBegin, numeric conversion, length/emptyhandle guard или byte prefix. Затем общий cleanup14h для Begin+WriteString, MessageEnd10223004() без аргументов,RET16. EAX incidental, followup FireTargets/removal/state writes отсутствуют.

Native registration slice100e62ef..100e630d связывает literal101dac98 TextWindow,size-1,RegUserMsg10223074→global10226540; interleaved next-registration pushes не меняют принадлежность EAX. Client hook1006d173..1006d183 связывает literal1014e91c с1006ebc0. Wrapper cdecl(name,size,buffer) при receiver[101b2600]NULL возвращает0, иначе thiscall100a9e80. Bounded decoder initializes reader10080850(buffer,size) и вызывает один ReadString10080a60. Строка сравнивается с existing panel+c0 для reuse; её смысл как filename/localization key/literal здесь не установлен. UI callbacks, constructor, rendering и exception cleanup не восстановлены этим packet; support не новый REVIEW.

## 0x10115fb0 — trigger_startpatrol_ExportFactoryThunk

Экспорт trigger_startpatrol передаёт создание entity фабрике CTriggerSetPatrol. Не является непосредственным обработчиком патрулирования.

Оригинальная export directory:ordinal798 decimal,VA10115fb0. Пять байт10115fb0..10115fb5 exclusive,E9 5B 29 FF FF,tail JMP10108910. Cdecl entvars input,resultEAX и caller cleanup наследуются от factory; отдельного RET/Spawn/Use нет. Expanded Ghidra C не вторая allocation implementation; failure paths остаются в factory.

## 0x10115fe0 — trigger_textwindow_ExportFactoryThunk

Экспорт trigger_textwindow передаёт создание entity фабрике CTriggerTextWindow. Сам по себе не отправляет TextWindow.

Оригинальная export directory:ordinal803 decimal,VA10115fe0. Пять байт10115fe0..10115fe5 exclusive,E9 4B 2A FF FF,tail JMP10108a30. Cdecl input/result/caller cleanup наследуются от factory. Нет дополнительного allocation/Spawn/Use или sender side effects; развёрнутый псевдокод не заменяет native tail semantics.

# Доказательства и оставшиеся границы

capture.py/evidence.json закрепляют исходные C/index, original DLL SHA,12 полных ASM/714 bytes, RTTI/vtables/экспорты, строки и собственный descriptor. Независимые audit-lifecycle/save/use и bounded bridge reports описывают пределы каждого вывода. Предложенные имена не заменяют адресную идентификацию. Parent engine, allocator, lookup, route и generic persistence уже исследованы в отдельных пакетах и повторно не засчитываются.

Use fixtures:94 scenarios/2810 decoded steps/all86 instructions обоих полных Use; проверены unconditional second lookup, alias/callback ordering, exact args/RET16, fullEAX predicate, fallback index/offset distinction, attempted invalid[4], recipient snapshot и post-Begin fresh string. Persistence fixtures:256 cases/5120 steps, две полные native wrappers и descriptor, parent-zero/fullEAX, fresh Save label/cached writer против fresh Restore context, wrapping и RET4. Внешние helpers/virtuals/engine callbacks явно mocked. DLL не исполняется; это не whole-engine equivalence, реальный save round trip или проверка UI.

Ни factory, ни no-op Spawn не доказывают engine zero-fill, object lifetime, валидность строк или успешную работу всех runtime callbacks. Client bridge — поддерживающее свидетельство конкретной цепочки, не восстановление всей панели/её ресурсов или новый закрытый client corpus. Процент REVIEW обозначает охват разбора декомпилята, не долю готовых собираемых исходников.
