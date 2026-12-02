# CDualWeaponRight: создание, Spawn и сохранение состояния

Pass132. Пять новых REVIEW; полный сохранённый REA/Ghidra C и native ASM, независимо сверенные с исходным server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это статический разбор, не восстановленные компилируемые исходники и не проверка поведения сохранений в игре. Новые имена процедур аналитические. R — this объекта CDualWeaponRight, RV=[R+4], G=*10223188; адреса и смещения hex.

Vtable101a5f74 привязана непосредственной записью фабрики; slots14/2c/30/38/3c указывают соответственно 10017210/10038f90/10038e60/10038eb0/10038e70. Начальный DWORD глобального R102118c0 в бинарнике также равен101a5f74. Это связывает класс с ранее разобранным right frame, но само по себе НЕ доказывает вызов Save/Restore именно для глобального экземпляра: регистрацию, caller и lifetime надо проследить отдельно.

## 0x10038d60 — CDualWeaponRight_GetOrCreatePrivate

Возвращает существующий private object либо выделяет 0x134 байта и устанавливает CDualWeaponRight vtable и entvars; собственная инициализация остальных полей отсутствует.

ABI cdecl(entvars*), plain RET; EAX сохраняет найденный/выделенный pointer, хотя Ghidra вывел void. Если вход NULL, вызывает engine CreateEntity через10222f9c; успешный edict преобразует в entvars=edict+80. При неуспехе остаётся NULL и следующий MOV [ESI+20c] всё равно исполняется. Существующий RV.edict20c с private+7c!=NULL возвращается без проверки класса, без перезаписи vtable/pev и без Spawn.

При отсутствии edict или его private вызывает PvAllocEntPrivateData10223044(edict,134). NonNULL EAX получает DWORD[0]=101a5f74 и DWORD[4]=entvars, затем return. Ни base constructor, ни zero-fill, ни private attachment вручную не выполняются; побочные эффекты и политика памяти engine allocator внешние. NULL allocation path действительно делает XOR EAX,EAX и MOV [EAX+4],ESI: это попытка записи по адресу4, а не корректный graceful NULL return. Ghidra iRam00000004 нельзя переносить как нормальную глобальную переменную. Прямых PE exports на эту функцию не найдено; фабрика не названа exported weapon entity без caller evidence.

## 0x10038e60 — CDualWeaponRight_PrecacheNoOp

Пустой виртуальный Precache, состоящий ровно из RET 0; не загружает модели или звуки и не меняет поля.

Vtable slot30, thiscall без stack args. Native bytes c2 00 00; EAX не устанавливается, поэтому не следует трактовать процедуру как boolean success. Назначение слота подтверждается Spawn10038f90 и соседними Save/Restore slots. Это не пустой Spawn: Spawn имеет отдельный body10038f90.

## 0x10038e70 — CDualWeaponRight_RestoreState

Восстанавливает базовую сущность, затем блок CDualWeaponRight по 18 native descriptors; возвращает EAX общего reader без нормализации или дополнительного восстановления владельца.

ABI ECX=R, stack restore*, RET4. Сохраняет R в ESI, вызывает10017f30(R,restore). При EAX==0 сразу возвращает0. База читает ENTVARS, затем BASE с22 descriptors; её model/bounds fixup может выполняться даже при неуспешном чтении. При nonzero база уже изменена; ECX=restore, stack(blockName101ae218,R,table10212128,count18)→10117010. Его EAX передаётся наружу. При mismatch блока возврат0 не откатывает уже восстановленные ENTVARS/BASE. Нет собственного Spawn/Precache, model assignment, player lookup, cancellation или sound start.

ReadFields очищает перечисленные destination fields перед заполнением найденными records; у всех18 flags0, поэтому global overlay не сохраняет их старые значения. Пропущенное zero field остаётся0. Поля вне descriptors не очищаются этим проходом. Типы и точные размеры из таблицы ниже, включая DWORD для m_bShotLooping, обязательны: right frame использует только BYTE R10c, но serializer читает/пишет все4 байта. Отсутствие собственной проверки целостности/unknown fields следует из общего reader; return1 не доказывает полноценный корректный save. Подробные границы — server-serializer/contract.md.

## 0x10038eb0 — CDualWeaponRight_SaveState

После базового Save записывает 18 полей блока CDualWeaponRight, включая отложенное действие и его срок, с исходными native типами и порядком descriptors.

ABI ECX=R, stack save*, RET4. ESI=R, EDI=save; сначала10018000(R,save). Базовый Save вызывает virtual14: для этого vtable это10017210, согласующий R58/R5c с RV.nextthink104, затем пишет ENTVARS/BASE. При нулевом результате wrapper сразу возвращает0, без CDualWeaponRight блока. Иначе выбирает ownerLabel=G.stringBase+RV.targetname1d0 при nonzero targetname, либо G.stringBase+RV.classname0. ECX=save; stack(ownerLabel,"CDualWeaponRight",R,10212128,18)→1011adc0 в обоих branches. OwnerLabel диагностический, не название блока. EAX writer передаётся без изменения; его обычный возврат1 не означает отсутствия overflow/ошибок полей. Частичные базовые записи не откатываются.

Native table10212128, stride16, у каждого count1/flags0. Имена в таблице извлечены из бинарника, в отличие от аналитических имён функций. Все перечисленные поля имеют generic size4; порядок records ниже — порядок descriptors, но all-zero поля writer пропускает.

| Offset R | Native name | Type ID | Wire / Restore |
|---|---|---:|---|
| f0 | m_flNextIdleTime | 15 | float минус save time / плюс restore time |
| f4 | m_flPrimaryAttackDelay | 15 | relative time |
| f8 | m_flSecondaryAttackDelay | 15 | relative time |
| 128 | m_sModel | 1 | NUL string / AllocString, без model precache type16 |
| 12c | m_iIdleAnimation | 10 | raw DWORD |
| 10c | m_bShotLooping | 12 | raw DWORD, не BYTE |
| 104 | shoot_loop_sound | 17 | NUL string / AllocString; sound precache при reader+8 |
| 108 | shoot_loop_sound_end | 17 | как type17 выше |
| 110 | m_iSprintState | 10 | raw DWORD |
| e0 | dualbody | 10 | raw DWORD |
| 118 | m_iThinkState | 10 | raw DWORD |
| 11c | m_flThinkDecay | 15 | relative time |
| 114 | m_iWeaponMode | 10 | raw DWORD |
| 130 | m_iIdleAnimation2 | 10 | raw DWORD |
| 120 | m_fIdleAnimation1Time | 15 | relative time, хотя consumer использует как duration |
| 124 | m_fIdleAnimation2Time | 15 | relative time, хотя consumer использует как duration |
| e4 | m_iID | 10 | raw DWORD |
| ec | m_fEmptyClickTime | 15 | relative time |

Существенная связь с Deploy/frame: R120/124 используются как длительности и получают, например,5 секунд, но описаны type15. Для ненулевого записанного значения логика сохранения/чтения даёт float32(float32(value-saveTime)+restoreTime), а не гарантированное исходное value при изменении time base. Это вывод из двух статических контрактов; фактическое изменение в конкретном save/load не проверялось. Нельзя молча заменить эти descriptors на float type0 ради логичности названия. Точно так же R118/R11c сохраняются как код+срок без проверок допустимости кода или корректировки caller state; последующий right frame имеет собственную политику dispatch/clear.

Ни эти18, ни унаследованные22 BASE descriptors не покрывают R.e8 (owner pointer), R.fc и R100 (другие deadlines). ENTVARS сериализует отдельный RV, а не память R. Поэтому данный wrapper не сериализует эти object fields; это не доказывает, что другой путь не восстанавливает их. Restore также не перепривязывает global102118c0 к загруженному объекту, не перезапускает loop sound из m_bShotLooping и не пересылает модель/анимацию клиенту. Требуется caller/lifetime/client integration, прежде чем объявлять сохранение двойного оружия полностью восстановленным.

## 0x10038f90 — CDualWeaponRight_Spawn

Вызывает виртуальный Precache, затем устанавливает pev.solid=0 и pev.movetype=0; не инициализирует собственные поля правой руки.

ABI ECX=R, без stack args, plain RET. Сначала virtual30 (для vtable101a5f74 no-op10038e60); затем заново читает RV, пишет DWORD RV10c=0, снова читает RV, пишет DWORD RV108=0. Это порядок solid→movetype, не наоборот. Собственных classname/model assignments, SetOrigin/SetSize, owner link, deadline reset, sound reset или think scheduling нет. Spawn и фабрика вместе не доказывают нулевую инициализацию объекта: она зависит от allocator/других callers. Эта локальная цепочка закрыта; глобальная регистрация правой руки, main CDualWeapon Holster/Save/Restore, upstream state writers и остальные атаки остаются в очереди.
