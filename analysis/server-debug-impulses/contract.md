# Debug impulses, fullupdate invalidation and CBloodSplat lifecycle

Семь новых статических REVIEW оригинального hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 18 C/18 ASM включают support и два ограниченных caller windows. Семь primary прочитаны целиком и сверены с native; DLL не запускался. Никакого изменения игровых файлов или runtime проверки.

Навигация: fullupdate →100dfb80; запасной impulse dispatcher →100dc0d0; выбор entity под прицелом →100df6e0; blood factory/initializer/Think →100d9f00/100f4a00/100f4cc0; подпись STATE →10116860. Основной ImpulseCommands: `analysis/server-spraycan/contract.md`. PlayerUse и последующие UpdateClientData не объявляются восстановленными заново этим пакетом. Отдельная очередь: полный100f6ca0, graph consumer100cf190, все upstream input/gates и concrete virtual callbacks.

## 0x100dfb80 — CBasePlayer_ForceClientUpdate_InvalidateThenTailDispatch

Thiscall P, без stack arguments: выставляет точные значения полей, используемых для обновления клиента, затем tail JMP P.virtual258. Для подтверждённой CBasePlayer vtable101a4da8 это100f6ca0. Локального цикла, сброса ammo32 или собственного сетевого сообщения здесь нет; эффект отправки определяется вызываемой функцией.

Порядок native stores: OR DWORD P+24d4,c0h; P+628=literal101db948("update")−gpGlobals.stringbase; затем DWORD constants из таблицы ниже. Получение string_t — 32-битное вычитание, не AllocString/копирование строки. Vtable pointer EAX читается после OR и до остальных stores; ECX сохраняет P до хвостового JMP100dfc06. Ghidra "unrecovered jumptable" ошибочен: это virtual method dispatch. Код не задаёт отдельный статус возврата и не возвращается после callback.

| Поле | Запись | Подтверждённое имя |
|---|---:|---|
| +24d4 | OR c0h | m_iTrain, PLAYER descriptor |
| +628 | string_t "update" | имя поля не установлено |
| +24f8 | -1 | имя поля не установлено |
| +428 | -1 | имя поля не установлено |
| +24fc | -1 | имя поля не установлено |
| +5e4 | -2 | имя поля не установлено |
| +5e8 | -2 | имя поля не установлено |
| +24d8 | 0 | имя поля не установлено |
| +22dc | 0 | имя поля не установлено |
| +24cc | 1 | m_fInitHUD, type12; native запись DWORD |
| +1f18 | -1 | имя поля не установлено |
| +5d4 | -1 | имя поля не установлено |

Полная таблица PLAYER207 закреплена; из перечисленных offsets отдельные descriptors присутствуют только для m_iTrain/m_fInitHUD. Нельзя автоматически назвать остальные поля HP, stamina или ammo без потребителей. Это отсутствие в данной таблице, не доказательство отсутствия других serializers/aliases. Реальные текущие значения ammo+2540/cache+25c0 этим локальным телом не меняются, но последующий virtual update может менять состояние.

Два native caller windows: ClientCommand100193d6 сравнивает команду с "fullupdate" через1000aba0, при совпадении GetClassPtr_CBasePlayer100125e0(entvars), ECX=returned EAX, call100193f3→100dfb80. ImpulseCommands case204 native100e2ea4 ECX=P, call100e2ea6→100dfb80. Это не полный аудит ClientCommand и его внешних ограничений. Caller impulse после возврата отдельно обнуляетpev.impulse; reset helper сам этого не делает.

## 0x100dc0d0 — CBasePlayer_DebugImpulseDispatch_FourMapGuards

Thiscall P с одним int impulse, RET4: повторно исключает четыре служебные карты и P+1ea0!=0, затем dispatch по127 значениям76..202. Четырнадцать значений имеют действия, остальные и любой out-of-range дают no-op. В данном теле нет PlayerUse и нет очистки pev.impulse; их выполняет основной caller100e2a60.

Точные case-sensitive map guards: c_server_settings, c_difficulty_settings, c_loadgame, c_video_stress_test. Затем CMP DWORD[P+1ea0],0/JNE return. Switch вычисляет wrap32(argument−76), unsigned CMP126/JA return. Байт-таблица100dc794 содержит127selectors, DWORD-таблица100dc758 содержит15targets; selector14 — обычный return. Внутри рассмотренного тела отсутствует проверка sv_cheats/rules или количества клиентов; доступность команды через остальные входы требует отдельного анализа, не выводится из рабочего имени DebugImpulseDispatch.

| Impulse | Полное локальное действие |
|---:|---|
| 76 | Первый вызов при global10226498==0: ставит1 и печатает предупреждение о restart. Иначе создаёт monster_human_grunt на128 вперёд по yaw игрока. |
| 90 | FireTargets(sohl_impulsetarget,P,P,3,0.0). |
| 91 | То же, useType1. |
| 92 | То же, useType0. |
| 103 | Entity под прицелом → virtual78 → при ненулевом результате его virtual1b4. |
| 104 | ECX=global10232278, call10120620 (ранее описанный CGlobalState_DumpGlobals). |
| 105 | Переключает P+24e8 между0/1, печатает Player is audible/silent. |
| 106 | Печатает поля найденной entity и текст её virtual5c state. |
| 107 | TraceTexture по лучу1024, используя уже имеющийся global forward. |
| 195 | CreateNamedAtTransform("node_viewer_fly",P.origin,P.angles,NULL). |
| 196 | Аналогично node_viewer_large. |
| 197 | Аналогично node_viewer_human. |
| 199 | Два отдельных вызова Graph_FindNearestVisibleNodeCached100ccea0(P.origin,7), печать первого, второй результат передаёт100cf190. |
| 202 | Eye trace128; если fraction не ordered1, создаёт CBloodSplat и инициализирует от player.pev. |

76: ветвь flag0 сначала stores global=1, затем AlertMessage(1,"You must now restart to use Grunt-o-matic.\n") и return, без создания. При уже ненулевом flag строит temporary angles=(0,P.v_angle.y,0), MakeVectors, position=P.origin+forward*128 (без view_ofs), CreateNamedAtTransform с P.angles и ownerNULL. Код не проверяет, действительно ли игра перезапускалась; предупреждение само по себе не доказывает принудительный restart gate или готовность ресурсов. Flag не нормализуется, любой неноль выбирает создание.

90/91/92: CVarGetString("sohl_impulsetarget") и проверка только pointerNULL. Пустая строка отдельно не отфильтрована. Native stack для10101ff0 содержит name,activatorP,callerP,useType3/1/0,float0.0, а не только один argument как в C. Ранее описанный FireTargets может интерпретировать префиксы имени; внешний target callback остаётся отдельной границей. 103 получает helper100df6e0(P) через настоящий cdecl PUSH P, проверяет entityNULL, вызывает virtual78 с ECX=entity, затем проверяет возвращённый pointer и вызывает его virtual1b4. Нет предположения о фиксированном derived class/результате диагностики.

105: при исходномDWORD0 печатает "Player is silent\n", затем writes1; при любом ненуле печатает "Player is audible\n", затем writes0. Присваивание идёт после AlertMessage. Поле не снабжено именем в захваченном PLAYER table, его реальные sound consumers ещё не проверены. Вывод строки не доказывает, что все виды звука игрока выключаются.

106: повторный cdecl GetEntityInFront(P). Для ненулевого результата печатает classname; targetnameID0 выбирает литерал No Targetname, иначе строкуtargetname; далее model; globalname печатается только приID!=0. Затем ECX=entity, virtual5c, егоEAX передаётся10116860, печатается State. Здесь fields действительно берутся из найденной entity, в отличие от diagnostics100 в основном dispatcher. Данные/pev перечитываются после внешних calls; lifetime/NULL checks между сообщениями отсутствуют. Форматные строки и поля raw закреплены, никаких возвратных структур диагностик не создаётся.

107: сначала PEntityOfEntIndex(0) как fallback, eye=P.origin+view_ofs. Endpoint=eye+gpGlobals.forward*1024; **MakeVectors в этой ветви нет**. TraceLine(ignore-monsters1,skip P.edict); если hit nonnull заменяет fallback этимedict, затем TraceTexture(selectedEdict,eye,endpoint). Проверки fraction нет. При ненулевой строке печатает Texture; результатNULL — no-op. Корректность global forward зависит от предыдущих вызовов, его нельзя локально заменить взглядомP без изменения оригинального порядка.

195/196/197 передают адреса текущихP.origin/P.angles без копии и не проверяют результат создания.199 использует ECX=102238b0 для обоих поисков и100cf190; первый результат печатается через "%d\n", затем origin перечитывается и поиск повторяется. Нельзя заменить это одним сохранённым результатом: между ними внешний AlertMessage. Отрицательный индекс и другие failure results локально не проверяются;100cf190 остаётся отдельным pending consumer.

202: MakeVectors(P.v_angle), TraceLine от eye доeye+forward*128, ignore-monsters1,skipP.edict. UCOMISS fraction,1.0; LAHF/TEST AH44/JNP skips только ordered equality; NaN проходит при masked exceptions. Передаёт factory100d9f00(NULL); EAX безNULL проверки становится ECX initializer100f4a00(P.pev). Не использует cooldownP+2664, не сохраняет hit-position/edict первогоtrace, не проверяет blood gate перед allocation. Инициализатор размещает объект на fixed height32, а позднийThink делает собственныйtrace. Обычный caller после возврата очищает impulse, сам этот dispatcher — нет.

## 0x100df6e0 — UTIL_FindEntityInPlayerView_Trace8192AndOffsetGate

Cdecl(player*), plainRET, EAX=private object либо0. Строит eye ray8192 по P.v_angle, разрешая попадания в monsters; возвращает private hit только при fraction не ordered1, ненулевомhit-edict и ненулевом EntOffsetOfPEntity(hit). Это не thiscall и не получение по engine entity index.

Native PUSH P подтверждён в callers100dc33f/100dc3d3. Helper получает P из[EBP+8], MakeVectors(P.pev.v_angle); SSE float32 endpoint=(origin+view_ofs)+forward*8192. TraceLine wrapper1011a800(start,end,0,P.edict,&trace) сводит третийarg к(arg==1): здесь0, т.е. monsters не исключены. Ни PNULL, ни P.pevNULL не проверяются.

Послеtrace ordered fraction1→0; unordered допускает продолжение при masked exceptions. Затем hitNULL→0; engine slot70 **EntOffsetOfPEntity**, не IndexOfEdict, возвращает0→0. При ненуле заново читает local trace.hit и, если теперьNULL, вызывает PEntityOfEntOffset(0); nonnull result→[edict+7c],NULL→0. Последний private pointer может сам бытьNULL и не проходит дополнительной проверкиfree/serial/class. Без внешнего изменения local trace между двумя чтениями fallbackNULL недостижим после первого nonnull test; native ветвь всё равно сохранена как есть. Engine offset0 отсекается до private lookup, что обычно исключаетworld, но engine mapping этой цифры здесь не реконструируется.

Использование EBP+8 как temporary float-storage во время vector computation не меняет ABI: исходный P заранее сохранён вESI. Ghidra callers, где не виден stack argument, не являются доказательством вызова безP. Возврат plainRET, stack argument очищаетcaller.

## 0x100d9f00 — GetClassPtr_CBloodSplat_DC

Cdecl(entvars*) factory: existing private возвращается без переинициализации; иначе allocDCh и записывает vtable101db734,pev+4. NULL entvars инициирует CreateEntity и преобразованиеedict+80. Factory сам не наносит кровь и не назначаетThink.

Native failure paths совпадают с проверенным шаблоном, но подтверждены для данного адреса: failedCreateEntity оставляетNULLentvars→read+20c; failedallocation приводит кXOR EAX и write[EAX+4]=entvars. Нет гарантированного безопасногоNULL возврата. Успех записывает только два поля, не доказывает нулевое остальное состояние. Existingprivate не проходит class validation.

MSVC RTTI CBloodSplat→CBaseEntity,mdisp0. Prefix59slots: virtual4→10017110,virtual8→1000e1f0,virtuale0→1000e2a0. Последний baseThink читаетobject+78 и приnonnull делает tailJMPcallback. Это отличается от CSprayCan, у которого virtuale0 непосредственно указывал100f66c0. Полный vtable extent, serializer или отдельный map export не заявляются.

## 0x100f4a00 — CBloodSplat_InitializeFixedPoseAndBloodThink

Thiscall splat с player.entvars*, RET4: origin=(P.origin.x+0.0f,P.origin.y+0.0f,P.origin.z+32.0f), angles=raw copyP.v_angle, owner=P.edict; назначает object+78=100f4cc0 и вызывает virtual8(0.1f).

Координаты SSE ADDSS, x/y сохраняют реальные операции сложения с+0.0, z использует constant32.0@101a9728. Origin напрямую записывается в entvars, безSetOrigin; view_ofs не учитывается. Raw angles8+4bytes, owner изsource+20c. НетNULL checks, frame initialization, model/classname/sound/solid setup или blood color field. В отличие от CSprayCan initializer не пишетframe0, зато меняетcallback+78.

Native100f4a72 storesThink доvirtual8. Delaybits3dcccccd; wrapper1000e1f0 передаёт(delay,0) в scheduler10017110. Это запрос относительного времени, не runtime гарантия ровно0.1s. Сохранённая поза не обновляется из игрока позже: следующийThink читает собственные origin/angles объекта.

## 0x100f4cc0 — CBloodSplat_BloodThink_TraceThenArmRemove

Thiscall splat, RET: если global10222eec не равен ровно1, делаетTrace128 по собственнымangles и вызывает BloodDecalTrace10117700(trace,247). Независимо от ветви назначает callback+78=CBaseEntity::SUB_Remove101028e0 и scheduling0.1f. Удаление запрашивается для следующегоThink, не исполняется прямо этим телом.

СравнениеDWORD с1 означает, что0,2 и отрицательные значения допускаютtrace. Значение глобала не названо по догадке German/censorship flag: ранее world bootstrap подтверждает store0, остальные writers/runtime policy ещё не закрыты. MakeVectors(splat.angles), endpoint=origin+forward*128, TraceLine(ignore-monsters1,skip текущийowner,&trace); никакой проверкиowner/private/живогоP не делает. До10117700 нет самостоятельной проверкиfraction.

Ранее разобранный BloodDecalTrace применяет violence gate, выбирает random variant, вызывает ordinary decal и дополнительный redblood effect для247. Поэтому вызов здесь не гарантирует видимую декаль. Независимо от его результата callback меняется на101028e0, затем native100f4d63 вызываетvirtual8(0.1). Повторного BloodThink тело не планирует.

Для данногоvtable baseThink1000e2a0 диспетчеризует callback+78. При наступлении второгоThink SUB_Remove выполняетcleanup10102c50, при ordered health>0 обнуляетhealth и предупреждает, затем вызывает engine RemoveEntity. Это другой путь, чем UTIL_Remove сFL_KILLME из CSprayCan. Срок и факт engine dispatch/removal не проверялись исполнением; успешный initial schedule не доказывает, что engine обязательно выполнит обаThink.

## 0x10116860 — EntityState_ToStaticDiagnosticLabel

Cdecl(intstate), plainRET, EAX=staticASCIIpointer:0→OFF,1→TURN ON,2→ON,3→TURN OFF,4→IN USE; все прочие32-битные значения→STATE_UNKNOWN!?. Никакого измененияentity или allocation.

Unsigned CMP4/JA посылает также отрицательные значения вdefault. Table1011689c содержит пять code destinations, а не строковые pointers:0→10116879,1→10116880,2→10116872,3→10116887,4→1011688e. Каждая ветвь MOV EAX,literal; POP EBP;RET. Физический порядок литералов ON/OFF вPE не совпадает с enum order; raw table и все NUL strings закреплены в evidence.

Case106 debug dispatcher передаёт сюда полныйEAX entity.virtual5c. Возвращённая подпись отражает лишь этот числовой код; неизвестные derived states не реконструируются из красивого имени. Напримерstate-1 и5 оба возвращают одинdefaultpointer. Caller отвечает за очистку stack argument; строка borrowed и не должна освобождаться.
