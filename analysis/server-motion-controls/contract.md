# Motion entities: Manager, Thread и TriggerMotion

PASS270. Статический разбор **19 полных native-тел оригинального server DLL, 7403 байта**. Сопоставлены canonical C/index, исходные инструкции, RTTI, virtual bindings и save metadata. DLL, игра и оригинальные ресурсы не исполнялись и не изменялись. Это контракты поведения для последующего восстановления; готовые собираемые исходники и gameplay equivalence здесь не заявлены. Адреса и смещения — hex; количества, длины и export ordinals — decimal, если не оговорено иначе.

Обозначения: M=this, V=[M+4], G=[10223188], S=[G+98]. Все три класса прямо наследуют CPointEntity, затем CBaseEntity. Сравнение с правильной базой 101a249c охватывает 71 слот каждого класса, 213 всего. У каждого CHD три base records; граница таблицы +11c содержит литерал класса, а не дополнительный слот.

| Класс | Размер | Vptr | COL | Type descriptor | CHD | BCA | Конец vtable / литерал |
|---|---|---|---|---|---|---|---|
| CMotionManager | ec | 101e3ad4 | 10201fe8 | 1021fce4 | 10201ffc | 1020200c | 101e3bf0 |
| CMotionThread | fc | 101e38b0 | 10201f98 | 1021fcc8 | 10201fac | 10201fbc | 101e39cc |
| CTriggerMotion | fc | 101e366c | 10201f48 | 1021fca8 | 10201f5c | 10201f6c | 101e3788 |

Собственные overrides Manager: KeyValue +34, Save +38, Restore +3c, post-Activate +48, Use +e8. Thread: Save +38, Restore +3c, Think +e0. TriggerMotion: KeyValue +34, Save +38, Restore +3c, Use +e8. Собственных Spawn/caps нет. Основной Activate +44=10017250 унаследован; он вызывает slot +48 после once-latch и Attach. Slot +48 не является основным Activate.

Native save tables: Manager 1021a360 содержит четыре поля, Thread 1021a300 — шесть, Trigger 1021a280 — восемь. Здесь type IDs указаны в decimal; у всех записей count=1, flags=0. Type 1 — string_t, type 10 — integer DWORD. Type 4 — EHANDLE с native размером 8 байт, несмотря на generic/wire width 4.

| Класс | Поля: offset / name / type |
|---|---|
| Manager | dc / m_iszPosition / 1; e0 / m_iPosMode / 10; e4 / m_iszFacing / 1; e8 / m_iFaceMode / 10 |
| Thread | Первые четыре поля совпадают с Manager; ec / m_hLocus / 4; f4 / m_hTarget / 4 |
| Trigger | dc / m_iszPosition / 1; e0 / m_iPosMode / 10; e4 / m_iszAngles / 1; e8 / m_iAngMode / 10; ec / m_iszVelocity / 1; f0 / m_iVelMode / 10; f4 / m_iszAVelocity / 1; f8 / m_iAVelMode / 10 |

Одинаковые смещения и похожие имена не означают одинаковой семантики режимов. Подробные доказательства содержат audit-lifecycle.md/.json, audit-keyvalue.md, audit-manager.md/.json и audit-trigger-motion.md/.json в этом пакете.

## 0x10107b90 — CMotionManager_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CMotionManager размером ec и связывает его с entvars.

cdecl(entvars *V), plain RET, полный EAX; 92 байта [10107b90, 10107bec). ESI сохраняет V; caller argument slot переиспользуется. При NULL V вызывает CreateEntity 10222f9c(); ненулевой edict преобразуется в V=edict+80. Далее edict=[V+20c]. Готовый edict.private +7c возвращается без проверки типа/vptr и переинициализации. Иначе вызывает PvAllocEntPrivateData 10223044(edict, ec), два cdecl DWORD с cleanup 8, даже если edict равен NULL. При успешном выделении пишет vptr 101e3ad4 и object+4=saved V.

NULL от CreateEntity приводит к чтению [20c] на 10107bb1; NULL от allocator — к записи saved V в [4] на 10107be6. Путь существующего private object обходит ошибочную запись. Нет constructor/zero-fill, значений выражений или режимов по умолчанию, EHANDLE setter, записи classname, Spawn, связей workers или scheduling. Saved C с void/iRam00000004 теряет native result и форму ветвления. Engine allocation attachment и lifetime остаются отдельными зависимостями.

## 0x10107bf0 — CMotionThread_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CMotionThread размером fc и связывает его с entvars.

cdecl(entvars *V), plain RET, полный EAX; 92 байта [10107bf0, 10107c4c). ESI сохраняет V; caller argument slot переиспользуется. При NULL V вызывает CreateEntity 10222f9c(); ненулевой edict преобразуется в V=edict+80. Далее edict=[V+20c]. Готовый edict.private +7c возвращается без проверки типа/vptr и переинициализации. Иначе вызывает PvAllocEntPrivateData 10223044(edict, fc), два cdecl DWORD с cleanup 8, даже если edict равен NULL. При успешном выделении пишет vptr 101e38b0 и object+4=saved V.

NULL от CreateEntity приводит к чтению [20c] на 10107c11; NULL от allocator — к записи saved V в [4] на 10107c46. Путь существующего private object обходит ошибочную запись. Нет constructor/zero-fill, значений выражений или режимов по умолчанию, EHANDLE setter, записи classname, Spawn, связей workers или scheduling. Saved C с void/iRam00000004 теряет native result и форму ветвления. Engine allocation attachment и lifetime остаются отдельными зависимостями.

## 0x101085b0 — CTriggerMotion_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerMotion размером fc и связывает его с entvars.

cdecl(entvars *V), plain RET, полный EAX; 92 байта [101085b0, 1010860c). ESI сохраняет V; caller argument slot переиспользуется. При NULL V вызывает CreateEntity 10222f9c(); ненулевой edict преобразуется в V=edict+80. Далее edict=[V+20c]. Готовый edict.private +7c возвращается без проверки типа/vptr и переинициализации. Иначе вызывает PvAllocEntPrivateData 10223044(edict, fc), два cdecl DWORD с cleanup 8, даже если edict равен NULL. При успешном выделении пишет vptr 101e366c и object+4=saved V.

NULL от CreateEntity приводит к чтению [20c] на 101085d1; NULL от allocator — к записи saved V в [4] на 10108606. Путь существующего private object обходит ошибочную запись. Нет constructor/zero-fill, значений выражений или режимов по умолчанию, EHANDLE setter, записи classname, Spawn, связей workers или scheduling. Saved C с void/iRam00000004 теряет native result и форму ветвления. Engine allocation attachment и lifetime остаются отдельными зависимостями.

## 0x10109510 — CMotionManager_CreateThreadForTarget

Создаёт настоящий CMotionThread для указанного target, копирует настройки manager и назначает первый Think через scheduler.

thiscall(M, target, activator), RET 8; 197 байт [10109510, 101095d5). EDI=M, EBX=target, ESI=worker. Исходный low-byte mask 0x01 в M.pev.spawnflags вызывает AlertMessage 1022303c(1, 101e3c38, S+target.classname, S+target.targetname): четыре DWORD, cleanup 16. Здесь target разыменовывается без NULL guard. Debug callback предшествует factory, чтению activator и полей manager.

Factory 10107bf0(NULL) получает один cdecl аргумент с cleanup 4. Локальная проверка возвращённого NULL пропускает инициализацию, но фактический unsafe failure path фабрики не позволяет считать OOM безопасным. При ненулевом worker свежий caller-stack activator [EBP+c] записывается в EHANDLE worker.ec через 10017740; cached target — в worker.f4 через тот же setter. Реальный setter не имеет callbacks. NULL entity очищает edict/serial; ненулевая entity с NULL edict сохраняет старый serial согласно shared contract.

M.dc/e0/e4/e8 последовательно копируются в W.dc/e0/e4/e8. W.pev загружен до этих stores; свежий полный DWORD M.pev.spawnflags записывается в cached W.pev.spawnflags. Между копированиями внешних вызовов нет. Затем вызывается свежий W.vptr.virtual +8(W, raw float +0), один аргумент.

Нет прямого Think, Spawn, записи classname или Think callback, связи W→M, реестра workers либо очистки прежних workers. Expressions/flags являются snapshot; последующие изменения manager автоматически не переносятся. Два EHANDLE worker имеют разные роли: context и target.

## 0x1010c4e0 — CMotionManager_KeyValue

Разбирает 4 собственных ключей CMotionManager, записывая строковые handles и целочисленные режимы без нормализации.

thiscall(M, KeyValueData *K), RET 4; 317 байт [1010c4e0, 1010c61d). EDI сохраняет исходный M, ESI — K, EBX — исходный K.key +4. Первые три имени сравниваются inline, с учётом регистра, по два байта за шаг до NUL; последующие — cdecl helper 1000aba0, где ненулевой результат означает точное равенство. NULL/length guard отсутствует. Неизвестный ключ передаётся base handler 1000dba0 с исходными M/K без предварительного обнуления K.handled.

| Точное имя | Literal VA | Offset M | Преобразование |
|---|---|---|---|
| m_iszPosition | 101bfa78 | dc | AllocString |
| m_iPosMode | 101dfe34 | e0 | atoi |
| m_iszFacing | 101dfe80 | e4 | AllocString |
| m_iFaceMode | 101dfe8c | e8 | atoi |

Выбранный converter читает K.value +8: AllocString — engine cell 10223054, atoi — 1016b55e. Оба получают один cdecl DWORD с cleanup 4. Полный EAX записывается в выбранное поле исходного M, затем K.handled +c=1. Нулевой результат allocation и нулевой, отрицательный либо выходящий за диапазон режим всё равно считаются handled. После callback destination не вычисляется повторно из изменённого текста ключа; M/K сохранены в nonvolatile registers. Recognized path не вызывает base handler.

Нет defaults, bounds checks, case folding, частичного совпадения, rollback или parsing diagnostics. EAX wrapper является побочным результатом; явный output — K.handled. Полная CRT overflow/locale semantics остаётся зависимостью. Эти setters сохраняют raw configuration; различия интерпретации режимов между Trigger Use и Thread Think описаны отдельно.

## 0x1010d250 — CTriggerMotion_KeyValue

Разбирает 8 собственных ключей CTriggerMotion, записывая строковые handles и целочисленные режимы без нормализации.

thiscall(M, KeyValueData *K), RET 4; 515 байт [1010d250, 1010d453). EDI сохраняет исходный M, ESI — K, EBX — исходный K.key +4. Первые три имени сравниваются inline, с учётом регистра, по два байта за шаг до NUL; последующие — cdecl helper 1000aba0, где ненулевой результат означает точное равенство. NULL/length guard отсутствует. Неизвестный ключ передаётся base handler 1000dba0 с исходными M/K без предварительного обнуления K.handled.

| Точное имя | Literal VA | Offset M | Преобразование |
|---|---|---|---|
| m_iszPosition | 101bfa78 | dc | AllocString |
| m_iPosMode | 101dfe34 | e0 | atoi |
| m_iszAngles | 101dfe40 | e4 | AllocString |
| m_iAngMode | 101dfe4c | e8 | atoi |
| m_iszVelocity | 101bfa88 | ec | AllocString |
| m_iVelMode | 101dfe58 | f0 | atoi |
| m_iszAVelocity | 101dfe64 | f4 | AllocString |
| m_iAVelMode | 101dfe74 | f8 | atoi |

Выбранный converter читает K.value +8: AllocString — engine cell 10223054, atoi — 1016b55e. Оба получают один cdecl DWORD с cleanup 4. Полный EAX записывается в выбранное поле исходного M, затем K.handled +c=1. Нулевой результат allocation и нулевой, отрицательный либо выходящий за диапазон режим всё равно считаются handled. После callback destination не вычисляется повторно из изменённого текста ключа; M/K сохранены в nonvolatile registers. Recognized path не вызывает base handler.

Нет defaults, bounds checks, case folding, частичного совпадения, rollback или parsing diagnostics. EAX wrapper является побочным результатом; явный output — K.handled. Полная CRT overflow/locale semantics остаётся зависимостью. Эти setters сохраняют raw configuration; различия интерпретации режимов между Trigger Use и Thread Think описаны отдельно.

## 0x1010ed60 — CMotionManager_PostActivateStartUnnamed

Для manager без targetname вызывает собственный Use с самим manager в роли activator и caller.

thiscall без аргументов, plain RET; 33 байта [1010ed60, 1010ed81). Ненулевой raw pev.targetname +1d0 немедленно завершает вызов. При нуле вызывается свежий vptr.virtual +e8(this=M, activator=M, caller=M, useType=1, value=+0f): четыре DWORD, callee RET 16. Ненулевой handle даже к пустой строке подавляет автозапуск. Нет собственной записи состояния, timer, lookup или полезного bool result.

Это slot +48, post-Activate hook. Inherited main Activate +44=10017250 сначала выставляет once-latch M+74 и выполняет Attach 10017bc0, затем tail-call свежего vptr slot +48. Сам hook latch не проверяет: прямой повторный вызов снова выполнит Use. Не приписывать этому slot отдельный Spawn или основную activation chain.

## 0x1010f5b0 — CMotionManager_Restore

После успешного базового Restore восстанавливает 4 собственных полей CMotionManager через общий ReadFields.

thiscall(M, reader), RET 4; 49 байт [1010f5b0, 1010f5e1). ESI сохраняет исходный M. Parent 10017f30(M, original reader) с EAX=0 немедленно завершает wrapper; любое ненулевое значение продолжает выполнение. После parent reader перечитывается из caller slot [EBP+8] в ECX. ReadFields 10117010(block 101e3bf0 «CMotionManager», M, table 1021a360, 4) получает четыре stack DWORD с callee cleanup 16. Полный EAX возвращается без bool normalization.

Нет local rollback, Spawn/Use/Think, вычисления выражений, mode defaults, motion restart или проверки handles. Side effects parent/reader могут сохраниться при отказе. Свежий reader, в отличие от cached writer, отражает ABI; adversarial caller-slot mutation в mock не объявляется поведением реального parent. Shared serializer identity handling, partial failures и generic type-4 clear width 4 не гарантируют корректность полного save/load или обнуление serial в EHANDLE.

## 0x1010f5f0 — CMotionThread_Restore

После успешного базового Restore восстанавливает 6 собственных полей CMotionThread через общий ReadFields.

thiscall(M, reader), RET 4; 49 байт [1010f5f0, 1010f621). ESI сохраняет исходный M. Parent 10017f30(M, original reader) с EAX=0 немедленно завершает wrapper; любое ненулевое значение продолжает выполнение. После parent reader перечитывается из caller slot [EBP+8] в ECX. ReadFields 10117010(block 101e39cc «CMotionThread», M, table 1021a300, 6) получает четыре stack DWORD с callee cleanup 16. Полный EAX возвращается без bool normalization.

Нет local rollback, Spawn/Use/Think, вычисления выражений, mode defaults, motion restart или проверки handles. Side effects parent/reader могут сохраниться при отказе. Свежий reader, в отличие от cached writer, отражает ABI; adversarial caller-slot mutation в mock не объявляется поведением реального parent. Shared serializer identity handling, partial failures и generic type-4 clear width 4 не гарантируют корректность полного save/load или обнуление serial в EHANDLE.

## 0x1010f830 — CTriggerMotion_Restore

После успешного базового Restore восстанавливает 8 собственных полей CTriggerMotion через общий ReadFields.

thiscall(M, reader), RET 4; 49 байт [1010f830, 1010f861). ESI сохраняет исходный M. Parent 10017f30(M, original reader) с EAX=0 немедленно завершает wrapper; любое ненулевое значение продолжает выполнение. После parent reader перечитывается из caller slot [EBP+8] в ECX. ReadFields 10117010(block 101e3788 «CTriggerMotion», M, table 1021a280, 8) получает четыре stack DWORD с callee cleanup 16. Полный EAX возвращается без bool normalization.

Нет local rollback, Spawn/Use/Think, вычисления выражений, mode defaults, motion restart или проверки handles. Side effects parent/reader могут сохраниться при отказе. Свежий reader, в отличие от cached writer, отражает ABI; adversarial caller-slot mutation в mock не объявляется поведением реального parent. Shared serializer identity handling, partial failures и generic type-4 clear width 4 не гарантируют корректность полного save/load или обнуление serial в EHANDLE.

## 0x1010fcd0 — CMotionManager_Save

После успешного базового Save записывает 4 собственных полей CMotionManager, сохраняя исходный writer receiver.

thiscall(M, writer), RET 4; 95 байт [1010fcd0, 1010fd2f). ESI сохраняет M, EDI — исходный writer до parent 10018000. EAX=0 от parent прекращает derived write; любое ненулевое значение продолжает выполнение. Затем свежие M.pev/G/S/targetname +1d0 определяют owner label: ненулевой raw handle даёт S+targetname, нулевой — S+classname +0. Проверяется handle, а не содержимое строки; арифметика modulo 32 без validation. ECX=cached EDI независимо от изменения caller slot. WriteFields 1011adc0(owner label, block 101e3bf0 «CMotionManager», M, table 1021a360, 4) получает пять DWORD с callee cleanup 20; возвращается полный EAX.

Owner label — диагностический аргумент, а не дополнительное поле или другое имя блока. Нет вычисления выражений, vector snapshot, перечисления workers, создания handles или rollback. Inherited entvars/callback/timer persistence остаётся отдельной. Generic writer может пропускать нулевые поля и нормально возвращать 1 после части diagnostics/overflow; success не доказывает durable whole-save.

## 0x1010fd30 — CMotionThread_Save

После успешного базового Save записывает 6 собственных полей CMotionThread, сохраняя исходный writer receiver.

thiscall(M, writer), RET 4; 95 байт [1010fd30, 1010fd8f). ESI сохраняет M, EDI — исходный writer до parent 10018000. EAX=0 от parent прекращает derived write; любое ненулевое значение продолжает выполнение. Затем свежие M.pev/G/S/targetname +1d0 определяют owner label: ненулевой raw handle даёт S+targetname, нулевой — S+classname +0. Проверяется handle, а не содержимое строки; арифметика modulo 32 без validation. ECX=cached EDI независимо от изменения caller slot. WriteFields 1011adc0(owner label, block 101e39cc «CMotionThread», M, table 1021a300, 6) получает пять DWORD с callee cleanup 20; возвращается полный EAX.

Owner label — диагностический аргумент, а не дополнительное поле или другое имя блока. Нет вычисления выражений, vector snapshot, перечисления workers, создания handles или rollback. Inherited entvars/callback/timer persistence остаётся отдельной. Generic writer может пропускать нулевые поля и нормально возвращать 1 после части diagnostics/overflow; success не доказывает durable whole-save.

## 0x10110090 — CTriggerMotion_Save

После успешного базового Save записывает 8 собственных полей CTriggerMotion, сохраняя исходный writer receiver.

thiscall(M, writer), RET 4; 95 байт [10110090, 101100ef). ESI сохраняет M, EDI — исходный writer до parent 10018000. EAX=0 от parent прекращает derived write; любое ненулевое значение продолжает выполнение. Затем свежие M.pev/G/S/targetname +1d0 определяют owner label: ненулевой raw handle даёт S+targetname, нулевой — S+classname +0. Проверяется handle, а не содержимое строки; арифметика modulo 32 без validation. ECX=cached EDI независимо от изменения caller slot. WriteFields 1011adc0(owner label, block 101e3788 «CTriggerMotion», M, table 1021a280, 8) получает пять DWORD с callee cleanup 20; возвращается полный EAX.

Owner label — диагностический аргумент, а не дополнительное поле или другое имя блока. Нет вычисления выражений, vector snapshot, перечисления workers, создания handles или rollback. Inherited entvars/callback/timer persistence остаётся отдельной. Generic writer может пропускать нулевые поля и нормально возвращать 1 после части diagnostics/overflow; success не доказывает durable whole-save.

## 0x10111c20 — CMotionThread_ThinkApplyTranslationAndRotation

Пока context и target имеют действительные edict/serial, повторно назначает себя и применяет выражения переноса и вращения к target.

thiscall(W), без аргументов, plain RET; 2813 байт [10111c20, 1011271d), 753 инструкции. EBP frame 30h; сохраняются EBX/ESI/EDI. IsHandleValid 10017780 проверяет W.ec, затем при успехе W.f4. Если любой handle недействителен, свежий debug bit может вызвать Alert(1, 101e39dc), после чего сохраняется свежий vptr, W.Think +78 получает 101028e0 SUB_Remove и вызывается virtual +8(W, raw 0.1=3dcccccd). Затем return. Нет немедленного освобождения или reset velocity; срок/длительность не проверяются. NULL context приводит к истечению даже при действительном target.

При двух действительных handles **virtual +8(W, +0) вызывается до расчётов/debug**. Это parent-aware scheduling, не прямой Think/recurse и не гарантия одного кадра. После scheduling handles не проверяются повторно. Отдельные getters 100177a0 могут дать NULL; действительный serial не доказывает ненулевой private pointer. Начальный debug path дважды разрешает target для classname/targetname. Далее выполняются translation и независимо от неё angular phase. Пустое выражение или неизвестный режим не отменяют уже назначенный Think.

Translation включается при W.dc!=0 и unsigned W.e0<=4. Внешняя таблица 10112720 содержит: 0→10111ce0, 1→10111e0c, 2→10111f10, 3→10111fbb, 4→101120cc. Она находится вне canonical body и не является инструкциями или дополнительным REVIEW. P=CalcPosition 100b8110, Q=CalcVelocity 100b8240: cdecl(out, W, Resolve(W.ec), S+expression), четыре DWORD; EAX указывает output. Expression pointer помещается в stack до context resolve. После pre-debug выражение перечитывается в установленном native порядке, но mode не выбирается заново. Output используется без success/finite check.

| Translation mode | Вычисление и запись |
|---|---|
| 0 | P → world-origin setter 100c4550 |
| 1 | Q*dt + свежий world origin → 100c4550 |
| 2 | Q → relative linear-velocity setter 100c4ed0 |
| 3 | Q*dt + свежая world velocity → 100c4ed0 |
| 4 | Target.pev сохраняется **до P**; P минус origin из cached pev, прочитанный **после P**, → 100c4ed0 со свежим resolved target. Нет dt, normalization или arrival guard. |

Здесь dt=G.frametime +4, читается после expression. Используются покомпонентные float32 MULSS/ADDSS без FMA. Интегрированные режимы умножают XYZ, затем читают/складывают YZX; между арифметическими операциями внешних вызовов нет. Setters имеют cdecl ABI (target, x, y, z), четыре DWORD по значению с cleanup 16, а не vector pointer. Частичный cleanup 4 после Q в режимах 1/3 оставляет три stack slots для XYZ; это не дополнительные helper arguments.

Relative velocity setter добавляет parent velocity и распространяет изменения на children. Поэтому mode 3 может повторно добавить parent velocity поверх sampled world velocity — это оригинальное поведение. World-origin setter связан с MoveWith/child positions. После origin modes 0/1 выполняются optional after-debug, свежие ResolveTarget/pev, затем flags AND fffffdff, то есть clear FL_ONGROUND 200. Velocity modes 2/3/4 ground flag не очищают. Все setter/debug effects предшествуют angular phase.

Angular phase проверяет свежие W.e4!=0 и unsigned W.e8<=3. Внешняя таблица 10112734: 0→1011223e, 1→1011232d, 2→10112462, 3→101125da. Modes 0/1 получают Q(direction), копируют local vector и сохраняют W.spawnflags, затем вызывают 10108b60(&direction, mutable global vector 10222f34). Helper возвращает 0 только при трёх ordered-equal компонентах; NaN/inequality дают 1. Global vector обнулён loader, но его неизменность не доказана. Это не epsilon/length test. Equality вызывает optional diagnostic 101e3a88 по cached flags и return; translation/scheduler уже выполнены.

| Angular mode | Вычисление и запись |
|---|---|
| 0 | Неравный Q direction → VectorAngles 1011a8d0(out, input) → world-angle setter 100c48e0(fresh target, x, y, z) |
| 1 | VectorAngles(direction)*свежий dt + свежие current angles → 100c48e0. Это Euler integration, не shortest arc и не raw direction. |
| 2 | ParseVector 1011a590(out, S+e4), optional debug, raw Euler rate*dt + свежие angles → 100c48e0. Нет Q, equality check или VectorAngles. |
| 3 | ParseVector → relative angular-velocity setter 100c4b90(fresh target, x, y, z), без dt. Helper добавляет parent angular velocity. |

Caller-side pitch flip, wrap, clamp или finite guard отсутствуют. Modes 1/2 вычисляют float32 products XYZ, читают/складывают YZX, сохраняют XYZ. Успешные, неизвестные и пустые режимы сами не останавливают worker.

Vector diagnostics отдельно разрешают target для Z, Y, X, расширяют float до double и вызывают Alert(type=1, format, double X, double Y, double Z), 32 байта. Реальные EHANDLE getters не имеют callbacks; Alert/expression/setters/scheduler могут иметь side effects. Angular 0/1 pre-debug использует cached flags, post-debug — свежие. Cached pev в translation mode 4 может отличаться от свежего setter target после callback. Revalidation, rollback и lifetime guards отсутствуют. Global-vector comparison и parent-relative semantics нельзя заменять привычной математикой без изменения оригинала. audit-manager.md хранит подробный порядок операндов; executable fixtures всего worker не заявлены.

## 0x10113920 — CMotionManager_UseEnumerateTargets

Перечисляет все найденные цели и создаёт отдельный motion worker для каждой; useType не управляет включением или остановкой.

thiscall(M, activator, caller, useType, value), RET 16; 167 байт [10113920, 101139c7). Используется только первый аргумент. EDI=M, EBX=cached activator, ESI=current target. Исходный raw M.pev.target +1cc=0 завершает вызов без lookup/debug. Иначе вызывается context-aware Find 10118500(NULL, S+target, activator), три cdecl аргумента, cleanup 12.

Первый NULL result вызывает AlertMessage(4, 101e3c00, S+targetname, S+target) со свежими G/S/M.pev и именами после lookup: четыре DWORD, cleanup 16, затем return. Format arguments полные. Для каждого T вызывается CreateThread 10109510(M, T, cached activator), RET 8. Затем свежие G/S/M.pev.target передаются в Find(previous T, S+current target, cached activator). Цикл продолжается до NULL. Только первоначальный query имеет target=0 gate и missing diagnostic; смена target на 0 после первого вызова всё равно приводит к query S+0.

Нет dedup, iteration bound, OFF/stop, ShouldToggle или rollback. Каждый Use может создать дополнительных workers для тех же целей. Creation result игнорируется. Критерий имени может изменяться между итерациями; activator остаётся cached. Previous T передаётся после creation callbacks без повторной проверки serial/lifetime. Resolver поддерживает locus/aliases и не ограничен literal name; он и уже разобранные зависимости не получают повторного REVIEW через wrapper.

## 0x10114a20 — CTriggerMotion_UseApplyMotionStages

Однократно изменяет position, angles, velocity и angular velocity одной найденной цели в этом порядке, сохраняя оригинальные различия режимов и обращения к полям.

thiscall(M, activator, caller, useType, value), RET 16; 2638 байт [10114a20, 1011546e), 659 инструкций. EDI=M, ESI=target с backup в stack local; ESP aligned 8, frame 38h, EBP привязывает caller args. Собственного cookie нет. Используется только activator. Сначала вызывается Find 10118500(NULL, S+M.pev.target, activator), три cdecl аргумента, **затем** проверяются NULL target и свежий caller activator. Lookup side effects происходят даже при исходном NULL activator. Обрабатывается одна цель; нет enumeration, master/category/IsPlayer gate или target-handle-zero guard. Resolver является context-aware.

P=100b8110 и Q=100b8240 имеют cdecl ABI (out, M, current caller activator, expression), четыре DWORD, EAX=output. A=VectorAngles 1011a8d0(out, vector), два DWORD. Parse=1011a590(out, text), два DWORD. Make=10119320(angle vector), один DWORD, tail-call engine MakeVectors 10222f94, который пишет G.forward +28/+2c/+30. Pending stack arguments предыдущих helpers не являются дополнительными аргументами A. Каждый P/Q перечитывает activator из caller stack; S для expression читается заново в каждом месте. Callback outputs не проверяются на finite/success; fallback не преобразуется в отказ.

Position phase требует dc!=0. Mode e0=0: P заменяет direct pev.origin +8. Mode 1: Q+current origin, float32 Q+old, записывается напрямую. Другие modes пропускаются. Optional pre-debug выполняется **до P/Q**; dc перечитывается после Alert без повторной проверки на ноль. После принятого mode и optional post-debug очищается bit 200 свежего T.pev.flags. Нет SetOrigin/SetAbsOrigin, engine relink/absbox, MoveWith local-offset sync, collision check или reset groundentity/velocity. Это raw field writes, не полноценный teleport.

Angles phase требует e4!=0. Mode e8=0: Q(S+e4) как direction → A → replace angles +50. **Mode 1 читает Q из M+ec (velocity expression), а не e4**, несмотря на gate e4; A(result)+current angles записывается в angles. Mode 2: Parse(S+e4) как raw Euler + current angles, без Q/A. Inputs modes 0/1 — direction, не Euler text. Вычисление идёт до pre-debug, сложение — после него; A может вызвать engine, после него pev читается заново. Operand order: mode 1 A+old, mode 2 old+parsed. Нет fixangle/viewangles/pitch flip/normalization. Callback changes mode не выбирают уже принятую ветвь повторно.

Velocity phase требует ec!=0 и unsigned f0<=3. Внешняя jump table 10115470 содержит [10114ee3, 10114f6a, 10115014, 1011514b]. Padding [1011546e, 10115470) и table до 10115480 не принадлежат primary body.

| Velocity mode | Вычисление |
|---|---|
| 0 | Q заменяет velocity +20. Pre-debug предшествует Q; ec перечитывается. |
| 1 | Q + current velocity: для X old+Q, для Y/Z Q+old. Pre-debug предшествует Q; ec перечитывается. |
| 2 | Q(direction), A(current velocity), A(direction), сумма Euler (Bx+Cx, By+Cy, Cz+Bz), Make(sum). Cleanup 24h=Q4+A2+A2+Make1. |
| 3 | Parse(raw Euler), A(current velocity), сумма D+B, Make(sum). Cleanup 14h=Parse2+A2+Make1. |

Modes 2/3 соблюдают порядок **Make → optional Alert → свежая величина target velocity → свежий global forward**. Поэтому magnitude/current forward могут отличаться от значений на момент A/Make. Для magnitude сохраняется target pev: float32 x², y², z², сумма (x²+y²)+z², затем расширение до double. UCOMISD(0, sum)/JA направляет ordered-negative sum в CRT 1016be90; иначе используется SQRTSD, включая unordered NaN. CVTSD2SS сужает результат до float. Для обычных finite значений сумма квадратов неотрицательна, но native CALL sites 1011512d/1011523e сохранены. Нет epsilon, normalization guard или clamp.

Forward*magnitude записывается в cached pev; затем sign bit свежего T.pev.velocity Z переключается XOR 80000000. Exceptional CRT callback может дать разные pev для vector store и sign flip; XOR не заменён вычитанием из нуля. Mode 2 X=magnitude*forward X; mode 3 X=forward X*magnitude; Y/Z=forward*magnitude. Native FP rounding, NaN/Inf и control-state semantics не заменены double arithmetic/FMA.

Angular-velocity phase выбирает mode f8 **без gate f4!=0**. Mode 0: Parse(S+f4) заменяет avelocity +5c. Mode 1: Parse добавляется как raw Euler rate; X=parsed+old, Y/Z=old+parsed. Даже f4=0 передаёт S+0, а поведение parser для пустой строки — отдельный контракт. Вычисление предшествует pre-debug; pev после него свежий. Другие modes завершают вызов. Нет Q/A/Make, unit conversion или timer.

Принятые stages проверяют свежий low-byte debug mask 0x01. Initial log содержит четыре DWORD; vector logs — (type=1, format, три double), 32 байта, CVTPS2PD. Debug callbacks могут влиять на последующие свежие чтения; прежние записи не откатываются. audit-trigger-motion.md фиксирует все operands/addresses/diagnostic literals. Здесь не заявлены physics relink, engine trigonometry equivalence, безопасные arbitrary strings, atomic transaction или проверка render/game behavior. Будущая реализация должна сохранить ec cross-field и unguarded f4; молчаливое исправление этих особенностей изменило бы оригинал.

## 0x10115d40 — motion_manager_ExportFactoryThunk

Экспорт motion_manager передаёт вызов фабрике 10107b90 без дополнительной инициализации.

Original ordinal 717 decimal; пять байт [10115d40, 10115d45) `e94b1effff`, tail JMP 10107b90. Cdecl entvars input, EAX result и caller cleanup наследуются; собственного RET/Spawn/Use/Think нет. Expanded saved C содержит factory pseudocode, а не дополнительные native instructions. Назначение — CMotionManager, размер ec, vptr 101e3ad4.

## 0x10115d50 — motion_thread_ExportPointFactoryThunk

Экспорт motion_thread передаёт вызов фабрике 10047fd0 без дополнительной инициализации.

Original ordinal 718 decimal; пять байт [10115d50, 10115d55) `e97b22f3ff`, tail JMP 10047fd0. Cdecl entvars input, EAX result и caller cleanup наследуются; собственного RET/Spawn/Use/Think нет. Expanded saved C содержит factory pseudocode, а не дополнительные native instructions. **Оригинальный export ведёт в CPointEntity factory**, размер dc, vptr 101a249c, а не в CMotionThread factory 10107bf0 с размером fc и vptr 101e38b0. Настоящий worker создаётся отдельным helper 10109510. Это native mismatch, который здесь сохранён. Нельзя подменять поведение по имени экспорта. Point factory уже REVIEW и не пересчитывается.

## 0x10115f10 — trigger_motion_ExportFactoryThunk

Экспорт trigger_motion передаёт вызов фабрике 101085b0 без дополнительной инициализации.

Original ordinal 787 decimal; пять байт [10115f10, 10115f15) `e99b26ffff`, tail JMP 101085b0. Cdecl entvars input, EAX result и caller cleanup наследуются; собственного RET/Spawn/Use/Think нет. Expanded saved C содержит factory pseudocode, а не дополнительные native instructions. Назначение — CTriggerMotion, размер fc, vptr 101e366c.

# Проверки и границы доказательства

Пакет закрывает 19 primary bodies, 7403 native байта. Primary C/index, исходные bytes и disassembly, RTTI, все 213 vtable slots, 18 save descriptors и внешние jump tables проверяются отдельно. Наследуемые handlers, serializers, scheduler, EHANDLE helpers, locus/expression helpers, relative/world setters и Point factory — bounded dependencies; их прежние REVIEW не пересчитываются.

`fixtures_trigger_motion.py`: **379 cases / 75 697 steps / 657 из 659 native instructions** для полного CTriggerMotion::Use. 360 сочетаний mode/debug и 19 дополнительных gate/mutation/zero/NaN/Inf cases проверяют последовательность вызовов, ABI/RET 16, арифметику, flags и свежесть чтений. Две неисполненные инструкции — exceptional CRT CALL sites 1011512d и 1011523e; обе разобраны статически. Обычные finite/zero/Inf/NaN vectors не создают отрицательную сумму квадратов. Harness не выдумывает результат CRT при попадании туда.

Внешние resolver, expression/parser, VectorAngles, MakeVectors и AlertMessage в fixtures явно mocked. Упрощённые trig stubs проверяют native data flow, а не оригинальную тригонометрию engine. SIMD interpreter представляет используемые body lanes, но не полный SSE/FP exception environment. Adversarial debug mutations — проверка freshness, не утверждение о реальном поведении diagnostics. Полного executable fixture CMotionThread::Think и runtime/gameplay equivalence всего семейства нет. Методы lifecycle/persistence/manager/worker имеют полный статический native audit; это не автоматическое доказательство сборки восстановленных исходников или воспроизведения игры.

Подробные ограничения и воспроизводимый запуск: `fixtures_trigger_motion.md`, `capture.py`, `verify.py`, `evidence.json`. Все изменения этого пакета относятся к анализу; исходные DLL и игровые ресурсы не меняются.
