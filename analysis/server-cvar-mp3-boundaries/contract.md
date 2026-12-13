# CTriggerChangeCVar и оставшиеся границы CTriggerMP3

PASS268. Одиннадцать существующих C-файлов оригинального server DLL: семь собственных функций CTriggerChangeCVar (675 байт) и четыре ещё не разобранные границы CTriggerMP3 (30 байт), всего705 байт. Полные native-тела, ABI, RTTI и порядок callbacks сопоставлены с сохранённым C. Это статический анализ, а не готовые собираемые исходники или проверка игры. DLL, игра и оригинальные ресурсы не исполнялись и не изменялись.

M=this, V=[M+4], G=[10223188], S=[G+98]. Адреса и смещения hex; export ordinals явно decimal. CTriggerChangeCVar: factory10108010, размер1dc, vptr101e4028, COL10202124, TypeDescriptor1021fd6c, CHD10202138/BCA10202148 count2. Прямая база CBaseEntity. Все71 слота сравнены с CBaseEntity101a2360: собственные Save+38, Restore+3c, ObjectCaps+40, Think+e0 и Use+e8. Spawn/KeyValue остаются inherited; buffer m_szStoredString занимает M+dc..1db.

Think101128b0 также экспортирован как `?Think@CTriggerChangeCVar@@UAEXXZ`, ordinal324 decimal. Это то же тело, не дополнительная карточка. Native entvars descriptor1021af10 подтверждает armorvalue: type0, name101e5398, offset1c0, count1, flags0; здесь это поле задержки cvar restore.

CTriggerMP3: размерdc, vptr101e4438, COL1020220c, TypeDescriptor1021fdd4, CHD10202220/BCA10202230 count2, тоже прямая CBaseEntity. Из71 слота отличаются только ObjectCaps1010ea40 и уже разобранный Use101148b0. Factory101084f0 и Use не пересчитываются. Три export aliases получают отдельные оставшиеся карточки, но не образуют три класса или три реализации фабрики. Существующие music-server-state/protocol/message contracts остаются зависимостями.

## 0x10108010 — CTriggerChangeCVar_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerChangeCVar размером1dc и привязывает его к entvars. Не читает и не изменяет cvar.

cdecl(entvars*V), plain RET, EAX=object;92 байта10108010..1010806c exclusive. ESI сохраняет V. NULL вход вызывает CreateEntity10222f9c, index21 decimal, без аргументов; nonNULL edict даёт V=edict+80h. Edict=[V+20c]; nonNULL private7c возвращается без проверки класса/vptr, перепривязки pev или новой allocation. Иначе PvAllocEntPrivateData10223044(edict,1dc), два cdecl аргумента/cleanup8, включая NULL edict. Success пишет vptr101e4028 и object+4=savedV; caller argument slot переиспользуется для V/result.

CreateEntityNULL приводит к чтению[20c] на10108031; allocationNULL→EAX0 и запись V в[4] на10108066. Это не безопасный return0. Existing-private path не проходит через ошибочную запись, несмотря на merged Ghidra iRam00000004. Нет constructor/base constructor, zero-fill, инициализации256-byte stored buffer, default timer, Spawn или гарантий engine attachment/lifetime. Saved C void signature теряет native result.

## 0x1010e9f0 — CTriggerChangeCVar_ObjectCaps

Вызывает ObjectCaps связанного объекта M+14, если тот существует, и возвращает0 независимо от его результата.

thiscall/noargs, plain RET;15 байт1010e9f0..1010e9ff exclusive. ECX=[M+14]; nonNULL вызывает fresh linked.virtual40(), затем XOR EAX,EAX. Callback side effects сохраняются, mask отбрасывается. Нет capability OR/AND, DONT_SAVE flag, self-cycle/null-vptr guard или чтений M после callback. Тип и lifetime linked объекта этим телом не определяются. Это не чистая функция constant-zero; inherited persistence остаётся отдельной возможностью.

## 0x1010ea40 — CTriggerMP3_ObjectCaps

Вызывает ObjectCaps связанного объекта M+14, если тот существует, и возвращает0 независимо от его результата.

thiscall/noargs, plain RET;15 байт1010ea40..1010ea4f exclusive. Native последовательно читает linked pointer, условно dispatch virtual40 с linked receiver, затем обнуляет полный EAX. Результат callback игнорируется, его side effects остаются. Нет local object writes, capability combination, guard циклов или M reread после callback. Return0 не доказывает отсутствия inherited save/restore и ничего не сообщает об успешном воспроизведении музыки.

## 0x1010f730 — CTriggerChangeCVar_Restore

После успешного CBaseEntity Restore восстанавливает256-байтный m_szStoredString через ReadFields и возвращает полный результат сериализатора.

thiscall(M,reader), RET4;49 байт1010f730..1010f761 exclusive. OriginalM сохранён вESI. Parent10017f30 получает исходный reader; EAX0 немедленно возвращается, любой nonzero продолжает. Затем reader перечитывается из[EBP+8] вECX; ReadFields10117010(block101e4144, originalM, table1021a3c0, 1), callee cleanup16. Полный EAX сохраняется без Boolean normalization. Parent mutation caller context slot влияет на derived reader, хотя такое поведение реального parent не утверждается.

Descriptor1021a3c0 raw `0e000000c4fe1d10dc00000000010000`: type0eh=14 decimal FIELD_CHARACTER, name101dfec4 m_szStoredString, offsetdc, count100h=256, flags0. Native width entry1021b178=1 подтверждает256 байт. Block101e4144 CTriggerChangeCVar. Это массив символов, не string_t или pointer. Wrapper не ставит NUL, не проверяет содержимое, не выполняет restored console command и не делает rollback parent/reader side effects. Generic serializer и inherited entvars/timer persistence остаются прежними зависимостями; omission полностью нулевого поля не позволяет обещать безусловную запись256 байт на диск.

## 0x1010ff10 — CTriggerChangeCVar_Save

После успешного CBaseEntity Save сохраняет m_szStoredString как256 символов, используя targetname либо classname для подписи блока.

thiscall(M,writer), RET4;95 байт1010ff10..1010ff6f exclusive. OriginalM сохранён вESI, исходный writer вEDI до parent10018000. Parent EAX0 short-circuit; любой nonzero продолжает. После parent свежие V=[M+4], G=[10223188], S=[G+98], targetname[V+1d0]. Raw nonzero targetname выбирает S+targetname, zero выбирает S+V.classname0. Проверяется handle, не содержимое строки; arithmetic modulo32 без signed/invalid handle checks.

ECX=cached original writer, даже если parent изменил caller argument. WriteFields1011adc0(ownerLabel, block101e4144, originalM, table1021a3c0, 1), callee cleanup20; полный EAX наружу. Owner label не дополнительный descriptor. Единственный own field — FIELD_CHARACTER[256] поdc; нет локального cvar query, console command, NUL fixup или snapshot всего engine cvar state. Нулевой результат не отменяет предшествующие side effects; success wrapper не гарантирует целостность всего save-file.

## 0x101128b0 — CTriggerChangeCVar_ThinkRestoreStoredValue

При установленном состоянии80000h формирует команду восстановления сохранённого значения, передаёт её ServerCommand и затем сбрасывает состояние.

thiscall/noargs, plain RET;123 байта101128b0..1011292b exclusive. ESI сохраняетM; stack frame104h содержит256-byte command buffer и cookie=[1021baf4] XOR EBP. Если current V.spawnflags1a4 не содержит80000h, пропускает форматирование и command, выполняет cookie check1013dbb3 и возвращается. Нет проверки netname handle на0 в этой функции.

Active path: cdecl formatter1001f160(local256, literal101e4164 `%s %s\n`, S+V.netname1d4, M+dc). Значение **не заключено в кавычки**. Затем engine ServerCommand10222fe4(local256), один аргумент. Formatter четыре cdecl аргумента остаются на стеке до команды; общийcleanup14h после неё не означает лишних аргументов ServerCommand. После callback fresh M.pev.spawnflags ANDfff7ffffh, сохраняя остальные текущие bits. Это clear после command, в отличие от manual restore вUse.

Если callbacks меняют pev/flags, final clear применяется к текущему pev; до этого сам Think не сбрасывал active bit, поэтому reentry может наблюдать активность. Нет guard, reschedule, CancelThink, NUL/length/escaping validation или проверки результата команды. Formatter unbounded; сохранённый буфер может не иметь терминатора после256-byte strncpy. Cookie check не превращает такие обращения в безопасные. ServerCommand ставит текст движку, а не доказывает немедленное изменение cvar. EAX incidental; command execution/lifetime остаются внешним контрактом.

## 0x10114550 — CTriggerChangeCVar_UseToggleOverride

Включает изменение именованной cvar, запоминая старое значение, либо формирует команду возврата к нему. Решение учитывает useType и текущий active bit80000h.

thiscall(M,activator,caller,useType,floatValue), RET10h;296 байт10114550..10114678 exclusive. Native читает только третий Use DWORD useType; activator/caller/value игнорируются. ESI сохраняетM, stack buffer256 с cookie. Initial V.netname1d4==0 завершает вызов без ShouldToggle/command. Иначе100183a0(useType, rawflags&80000h), callee RET8. Full EAX0 завершает вызов. Existing helper принимает toggle3/set2; при остальных типах подавляет ON1 для уже active и OFF0 для inactive, остальные значения пропускает. Исходный mask передаётся как0/80000h, не normalized1.

После ShouldToggle перечитывает ownpev/G/S/netname/active flag; branch определяется свежим состоянием. Если active: formatter1001f160(local256, literal101e4158 `%s "%s"\n`, currentName, M+dc), cleanup10h; затем freshpev.spawnflags ANDfff7ffffh. После этого общий ServerCommand(local256). Manual restore использует quoted value и сбрасывает flag **до** ServerCommand. Нет CancelThink или clear stored buffer; уже назначенный callback отдельно не отменяется.

Если inactive: engine CVarGetString10223030(currentName), один cdecl аргумент. DWORD count100h предварительно лежит на стеке для следующего strncpy, не второй аргумент GetString. Затем1016f700(M+dc, returnedString, 100h); нет NULL-result guard или принудительного завершающегоNUL. Source длиной≥256 может оставить все256 bytes нетерминированными; wrapper не проверяет результат copy. OriginalM и destination M+dc сохранены вESI/EDI.

После copy свежие ownpev/G/S/netname и message1d8 идут в formatter(local256, `%s "%s"\n`, currentName, currentMessage). Общийcleanup1ch закрывает оставшиеся strncpy3+formatter4 DWORD. Затем freshpev.spawnflags OR80000h, ещё freshpev.armorvalue1c0. COMISS(delay,+0)/JB пропускает scheduling для orderednegative **илиunorderedNaN**; ordered nonnegative включаяsignedzero/+Inf вызывает fresh virtual8(delay). Concrete inherited1000e1f0→virtual4=10017110(delay,0) — parent-aware scheduler, не гарантированноеglobals.time+delay. Format уже создан до scheduler callback, поэтому изменение message/name в нём не меняет готовый текст.

После set/restore branch вызывается свежая engine cell ServerCommand10222fe4(local256), затем cookie check иRET16. Set path порядок: capture old value→format new command→set active→schedule if allowed→queue command. Нет engine CVarSetString/CVarSetFloat, ServerExecute, parsing/escaping запрета метасимволов, command-result check или rollback. Callback изменения могут влиять на свежие чтения, но не отменяют уже сформированный command. Неконтролируемые длины/терминаторы и cookie-failure paths не являются исправленными или безопасными исходниками.

## 0x10115c80 — ambient_fmodstream_ExportFactoryThunk

Экспорт ambient_fmodstream передаёт создание entity уже разобранной фабрике CTriggerMP3.

Original export ordinal377 decimal, VA10115c80. Пять байт10115c80..10115c85 exclusive, E9 6B 28 FF FF, tail JMP101084f0. Cdecl entvars input, EAX result и caller cleanup наследуются от factory; отдельного RET/Spawn/Use/queue/playback нет. Expanded Ghidra C не вторая реализация factory. Этот alias не доказывает отдельный класс CAmbientFmodStream.

## 0x10115e10 — trigger_changecvar_ExportFactoryThunk

Экспорт trigger_changecvar передаёт создание entity фабрике CTriggerChangeCVar.

Original export ordinal767 decimal, VA10115e10; пять байт10115e10..10115e15 exclusive, E9 FB 21 FF FF, tail JMP10108010. Cdecl input/result/caller cleanup наследуются без собственных RET/Spawn/Use/console effects. Expanded C содержит factory pseudocode, но native body — один переход. Настройки cvar и stored buffer не задаются этим thunk.

## 0x10115f20 — trigger_mp3_ExportFactoryThunk

Экспорт trigger_mp3 передаёт создание entity той же уже разобранной фабрике CTriggerMP3.

Original export ordinal788 decimal, VA10115f20. Пять байт10115f20..10115f25 exclusive, E9 CB 25 FF FF, tail JMP101084f0. Передаёт cdecl entvars input/result/caller cleanup; не обрабатывает music path и не вызывает Use. Отличие имени от ambient_fmodstream не создаёт второй factory implementation.

## 0x10115f30 — trigger_mp3audio_ExportFactoryThunk

Экспорт trigger_mp3audio передаёт создание entity той же уже разобранной фабрике CTriggerMP3.

Original export ordinal789 decimal, VA10115f30. Пять байт10115f30..10115f35 exclusive, E9 BB 25 FF FF, tail JMP101084f0. ABI/result наследуются от factory; нет собственного RET, allocation, queue или audio command. Вместе с другими aliases это один native класс, а не три независимые музыкальные реализации.

# Доказательства и оставшиеся границы

Original-byte capture,11 canonical C/index/ASM,RTTI,полные71-slot comparisons,export tables,собственный FIELD_CHARACTER descriptor и command format literals закрепляют новые тела. MP3 factory101084f0 и Use101148b0 уже имеют REVIEW; их454 байта не засчитываются вновь. Существующие music-server-state/protocol/message contracts связывают очередь с PlayMP3 и сохраняют собственные ограничения реального воспроизведения.

CVar native Use/Think дополнительно независимо прочитаны автором этого контракта вместе с C; persistence names подтверждены parent и serializer calls: Save1010ff10,Restore1010f730. Generic scheduler,ShouldToggle,formatter,strncpy,CVarGetString,ServerCommand и serialization internals остаются отдельными зависимостями. Local command formatting не доказывает своевременное исполнение, корректность произвольных строк, восстановление engine cvars после загрузки или безопасность reentry.

Original-instruction control fixtures:157 cases /5902 steps /114 из114 инструкций двух тел Think/Use,419 байт. Проверяются quoted/unquoted formats, gate/NaN, single initial key guard, свежие чтения и порядок mutations/callbacks, сохранение регистров, cookie input и фактические RET/RET16. ShouldToggle, getter, strncpy, formatter, scheduler, ServerCommand и cookie checker — явные mocks; DLL и queued commands не исполняются. Short-output formatter cases не доказывают overflow safety, реальное исполнение CRT/console parser, failure handling cookie, точность timing или gameplay equivalence. Full instruction coverage относится только к двум control bodies, не ко всем11 новым функциям.

Ни factory, ни caps не доказывают engine zero-fill, callback lifetime или allocator failure recovery. У MP3 нет новых собственных Spawn/KV/Save/Restore; их отсутствие не удаляет inherited persistence. Процент REVIEW — охват разбора сохранённого декомпилята, не доля готовых собираемых исходников.
