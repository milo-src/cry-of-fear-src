# CTriggerSound: brush-зона акустики и отложенный roomtype

Статический разбор восьми новых C-файлов оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json) сохраняет 13 C, 14 ASM, RTTI, vtable, 13 save descriptors, литералы и engine slots. [capture.py](capture.py) воспроизводит данные, [verify.py](verify.py) независимо сверяет PE bytes, ABI и ветвления. Автор прочитал первичные C и native bodies; отдельный аналитик и runtime эквивалентность не заявлены. Игра не запускалась.

## Структура и связи

Все адреса и смещения hexadecimal. E — CTriggerSound private object; V=[E+4]; P — touched private object, PV=[P+4]; S=[[10223188]+98h]. Allocation f4h, RTTI CTriggerSound → CBaseDelay → CBaseEntity, mdisp=0. Vtable101de84c: Spawn+2c=100feaa0, Precache+30=1000df90, KeyValue+34=100fd590, Save+38=100fe7d0, Restore+3c=100fdeb0, Caps+40=100fd670, Think+e0=1000e2a0, Touch+e4=100ffef0, Use+e8=1000e2e0. Touch — прямой virtual override, не callback E+7c.

| Поле | Подтверждённое назначение |
|---|---|
| E+ec | m_flRoomtype, FIELD_FLOAT |
| E+f0 | m_iszMaster: producer AllocString, но own save descriptor FIELD_FLOAT |
| P+2284 | резервное/deferred integer roomtype; описательное имя по потребителю |
| P+22b8 | edict выбранной звуковой зоны |
| P+22bc | копия float roomtype |
| P+22c0 | float cached range, здесь сбрасывается в +0 |
| P+2300 | m_iHeadShieldOn, native FIELD_INTEGER |
| PV+268 | vuser1.x, тестируется на ordered zero |

Player scan 207 descriptors от10217fe8 среди выбранных offsets называет только m_iHeadShieldOn. Это не доказательство отсутствия остальных полей во всех механизмах сохранения. Кэш зоны связан с [CEnvSound](../server-env-sound/contract.md); master проверяется [Master_IsTriggeredWithInversionAndContext](../server-queue-b/contract-extra.md). Target dispatch использует [CBaseDelay](../server-targets/contract.md). Типы полей и serializer описаны в [serializer](../server-serializer/contract.md).

## 0x101004e0 — trigger_sound_ExportThunk

Пятибайтовый JMP в factory100fc890; не самостоятельное развёрнутое тело конструктора.

Native E9 сохраняет входной stack и ECX. Ghidra C этого export повторяет развёрнутую factory и вводит ложное впечатление отдельного создания объекта. Для восстановления связать map classname trigger_sound с factory; не дублировать побочные эффекты и не считать две версии реализации независимыми.

## 0x100fc890 — CTriggerSound_Factory

Возвращает существующий private object либо выделяет f4h bytes и устанавливает vtable101de84c и pev; проверки класса существующего объекта нет.

При входном pev=NULL вызывает CreateEntity10222f9c и при успехе использует edict+80h. Затем читает pev+20c; если edict ненулевой и private по edict+7c существует, возвращает его EAX без изменения поля+4. Иначе вызывает PvAllocEntPrivateData10223044(edict,f4h); при успехе пишет только vptr и pev. Остальные поля не инициализирует в этом теле: внешнюю политику allocator нельзя подменять локальным memset.

Ошибка CreateEntity оставляет NULL pev и приводит к последующему доступу +20c. Ошибка allocation идёт через XOR EAX,EAX и запись [EAX+4]=pev. Эти небезопасные пути реально присутствуют; артефакт iRam00000004 в C не означает штатную запись global по адресу4. RET без callee stack cleanup, native return — EAX private pointer.

## 0x100feaa0 — CTriggerSound_Spawn

Устанавливает SOLID_TRIGGER и MOVETYPE_NONE, связывает brush model и после SetModel добавляет EF_NODRAW, сохраняя остальные effects.

Порядок: V.solid+10c=1; через свежий E.pev V.movetype+108=0; snapshot V передаёт SetModel10222f50(V.edict+20c,S+V.model+b8). После callback снова читает E.pev и делает effects+118 |=80h. Отсутствуют локальные проверки model, base Spawn/InitTrigger, постановка Think/Touch/Use callbacks, расписание, инициализация roomtype/master и явный precache. Невидимость устанавливается после model callback, не до него.

## 0x100fd590 — CTriggerSound_KeyValue

Обрабатывает case-sensitive roomtype через atof/FSTP32 и master через AllocString; неизвестные ключи направляет непосредственно в CBaseEntity_KeyValue1000dba0, обходя CBaseDelay_KeyValue.

Thiscall(KeyValueData*), RET4. Двухбайтовые циклы сравнения: сначала literal roomtype101de83c, затем master101a52a0. roomtype вызывает numeric wrapper1016f5ec(value), сохраняет ST0 в float E+ec, handled по kv+c=1. Wrapper передаёт исходный pointer и locale0 функции1016da44. Ghidra wchar_t в конфликтном прототипе не доказывает wide input; wrapper и существующий CEnvSound используют narrow numeric путь. Здесь нет ограничений диапазона, отрицательных значений или nonfinite результата.

master вызывает AllocString10223054(kv.value+8), сохраняет DWORD E+f0 и handled=1. Неизвестный key передаётся base entity без сброса handled. Хотя класс наследует CBaseDelay, нельзя автоматически включать его parser delay/killtarget: native call ведёт к1000dba0. Network, room cache и master evaluation здесь не выполняются.

## 0x100fe7d0 — CTriggerSound_Save

Сначала сохраняет CBaseDelay, затем два own поля под label CTriggerSound; поле master в оригинальной таблице ошибочно имеет тип FLOAT, несмотря на строковый producer.

Thiscall(save), RET4. Base10102ac0 возвращает0 → немедленный return с EAX0. Иначе вызывает1011adc0(owner,"CTriggerSound",E,102199f8,2), где owner=S+targetname при ненулевом string_t V+1d0, иначе S+classname. Full EAX результата helper сохраняется. Own descriptors: m_flRoomtype ec type0 count1 flags0; m_iszMaster f0 type0 count1 flags0. В отличие от FIELD_STRING1, type0 передаёт четыре байта без string remap. Не исправлять это расхождение при документировании оригинала; фактическое влияние смены string pool на загрузку не проверялось.

Inherited DELAY10219a68: m_flDelay dc FLOAT0, m_iszKillTarget e0 STRING1, m_hActivator e4 EHANDLE4, каждый count1 flags0. Base save failure не обходится. Никаких локальных owner/classname NULL safeguards или дополнительного сохранения player room cache нет.

## 0x100fdeb0 — CTriggerSound_Restore

Восстанавливает CBaseDelay и затем два own поля CTriggerSound по исходной таблице с FLOAT master; самостоятельного Spawn или повторного AllocString нет.

Thiscall(restore), RET4:10102850(E,restore), EAX0 → return0; иначе10117010("CTriggerSound",E,102199f8,2), возвращается полный EAX. Не выполняет SetModel, schedule, relink, сообщение roomtype или очистку выбранной зоны. Общий restore pipeline может делать дополнительные действия за пределами данного метода. Raw master восстанавливается по типу0, не как remapped STRING1.

## 0x100fd670 — CTriggerSound_ObjectCaps

Всегда возвращает полный EAX0; если parent E+14 ненулевой, сначала вызывает parent.virtual40 и отбрасывает результат.

15 native bytes: parent test → optional virtual call → XOR EAX,EAX → RET. Побочный эффект parent сохраняется, но его capability mask не наследуется. Возврат0 не является FCAP_DONT_SAVE и не отменяет Save/Restore.

## 0x100ffef0 — CTriggerSound_Touch

Через master и player predicate выбирает немедленную либо отложенную смену акустики, затем вызывает цели карты с USE_TOGGLE; в отложенной ветке выбранная зона не меняется и повторные касания могут снова активировать цели.

Thiscall(P), RET4. Порядок ранних выходов:10119060(E.master,P)==0; P.virtual+d0()==0; P+22b8 равен собственному V.edict. Последнее сравнение предшествует roomtype/vuser1/headshield и подавляет также target dispatch. NULL P локально не проверяется. Concrete player predicate и его unconditional EAX1 уже установлены в [visibility policy](../server-visibility-policy/contract.md); здесь нет отдельной alive/deadflag проверки. Master helper сохраняет свою прежнюю логику inversion/context и permissive missing-master; не заменять обычным поиском targetname.

Далее UCOMISS PV.vuser1.x,0; LAHF; TEST AH,44h; JNP. При masked FP exceptions ordered ±0 выбирает A, ненулевое значение или NaN выбирает B/C. Headshield проверяется только на B/C:

| Путь | Условие | P+22b8/+22bc/+22c0 | P+2284 | Network |
|---|---|---|---|---|
| A | vuser1.x ordered ==0 | this edict / raw room float / +0 | CVTTSS2SI(room) | отправляет |
| B | vuser1.x nonzero/NaN, headshield==0 | this edict / raw room float / +0 | сохраняет прежний | отправляет |
| C | vuser1.x nonzero/NaN, headshield!=0 | сохраняет прежние | CVTTSS2SI(room) | пропускает |

A игнорирует headshield. B не обновляет резервное значение. C оставляет selected edict прежним: если он отличается от this, ранний guard не подавит следующее касание. Не добавлять debounce/once/cooldown, отсутствующие в оригинале. Назначение vuser1.x за пределами этого потребителя не установлено данным пакетом.

A/B сначала обновляют кэш, затем MessageBegin10223000(MSG_ONE=1,SVC_ROOMTYPE=37,origin=NULL,PV.edict). После callback заново читают E.room, выполняют CVTTSS2SI и CWDE, передают sign-extended low16 в WriteShort10223010, затем MessageEnd10223004. Округление к нулю, без room range clamp. При masked invalid conversion NaN/out-of-int32-range даёт INT_MIN; его low16=0, хотя P+2284 на A/C остаётся полным INT_MIN. Пакет может отличаться от ранее сохранённой копии, если MessageBegin изменит E.room. Это статическая возможность по порядку чтений, не наблюдённое runtime событие.

После MessageEnd на A/B либо напрямую на C:10102930 с ECX=E и stack(P,USE_TOGGLE=3,float0). Native caller передаёт все три аргумента, даже если inferred prototype helper неполон. Это CBaseDelay_UseTargets с его delay/killtarget/activator правилами, не прямой упрощённый FireTargets. На early returns dispatch отсутствует. Здесь нет звукового EmitSound, on-exit восстановления roomtype, Think scheduling или обновления master. Клиентский DSP и остальные producers player fields остаются отдельным исследованием.
