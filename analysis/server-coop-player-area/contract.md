# Кооперативная кнопка готовности и отдельный подсчёт игроков в области

PASS223. Static original hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`;13 новых полных C/native bodies,7 неизменённых support bodies. DLL/игра не запускалась. Это разбор двух классов и одного общего счётчика, **не доказанная прямая цепь button→area**: button читает targetEntity.pev.iuser1==1, тогда как PlayerCheckArea читает собственный iuser1 как фильтр и в исследованных телах не записывает readiness. Конкретный producer нужного button флага и map wiring остаются открытыми.

Обозначения: B=кнопка, T=trigger area, E=[object+4]=entvars, A=activator, G=[10223188], S=[G+98]. Адреса/смещения hex; обычные counts/секунды decimal. Entvars: origin8,angles50,absminc4,absmaxd0,minsdc,maxse8,modelb8,solid10c,movetype108,frame134,target1cc,targetname1d0,message1d8,edict20c,iuser1_248,iuser3_250,fuser4_264. Поля подтверждены native accesses и pinned совместимым progdefs.h; функция может использовать их вопреки привычной SDK семантике.

## 0x10028da0 — GetClassPtr_CCoFCoopAllPlayersButton

Полный92-byte cdecl(pev) ensure-private factory: при NULL pev CreateEntity и edict+80; если edict.private7c уже есть, вернуть его без type check/Spawn. Иначе allocation0x188 через10223044, vptr101ac158 и [B+4]=pev. Native EAX — object pointer. На allocation failure записьNULL+4, на failed CreateEntity последующееNULL pev dereference: safe fallback не установлен.

RTTI: vptr101ac158,COL101f9788,type1021cc70,`.?AVCCoFCoopAllPlayersButton@@`. Slots2c→10028ec0 Spawn,34→10102480 CBaseToggle_KeyValue,38→10028e60 Save,3c→10028e20 Restore,40→10028e00 Caps,e8→10028f60 **прямой Use override**. e0/e4 остаются generic callback dispatch. Остальная initialization/zero-fill принадлежит engine и внешнему lifecycle, factory сам Spawn не вызывает.

## 0x10028e00 — CCoFCoopAllPlayersButton_ObjectCaps

Если [B+14] ненулевой, вызвать его virtual40 исключительно ради побочных эффектов; затем независимо от результата вернуть полный EAX8=FCAP_IMPULSE_USE. Если delegate отсутствует, тот же8. Это не mask/OR сохранённых flags и не перенос across-transition. Plain RET,18 native bytes.

Не удалять delegate callback как будто он не нужен из-за постоянного результата. Отсутствуют NULL B/cycle guards и проверки multiplayer/alive/master; значение capability не гарантирует, что последующий Use примет активатора.

## 0x10028e20 — CCoFCoopAllPlayersButton_Restore

thiscall(reader),RET4:10017f30(B,reader) читает **base entity**, не CBaseToggle restore. Если EAX0 — return0; иначе10117010(reader,`CCoFCoopAllPlayersButton`,B,table1021206c,count3), вернуть его полный EAX. Не нормализует success и не откатывает уже прочитанное при child failure.

Native16-byte descriptors:180 `m_flNextUse`,type15 FIELD_TIME,count1;184 `m_flNextCheck`,type15 FIELD_TIME,count1;17c `m_sMaster`,type1 FIELD_STRING,count1;flags все0. Хотя184 используется Use как добавляемый interval, таблица объявляет его TIME, не FLOAT. При восстановлении сохранять именно тип и общий serializer time semantics, не исправлять по смыслу имени. Нет Spawn/default2/frame reset после reader в этом body.

## 0x10028e60 — CCoFCoopAllPlayersButton_Save

thiscall(writer),RET4. Сначала10018000(B,writer) base entity save;0 немедленно возвращается. При успехе выбирает label=E.targetname+S, если string_t ненулевой, иначе E.classname+S.1011adc0(writer,label,`CCoFCoopAllPlayersButton`,B,table1021206c,3); обе ветви сохраняют EAX writer до RET.

Наличие CBaseToggle_KeyValue вvtable не означает CBaseToggle Save: фактический прямой basecall здесь10018000. Сохраняются BASE/ENTVARS и перечисленные3 own fields; broader save protocol отдельно. Нельзя заменить m_flNextCheck FIELD_TIME на duration FLOAT или сериализовать raw native pointers без проверки общего writer. Targetname/classname перечитываются после base callback.

## 0x10028ec0 — CCoFCoopAllPlayersButton_Spawn

Порядок native: freshE.solid=4/SOLID_BSP, freshE.movetype=7/MOVETYPE_PUSH;10119fe0(B,&freshE.origin);1011a030(freshE,&E.mins,&E.maxs);engine SetModel(freshE.edict,S+freshE.model). SetSize вызывается **до** SetModel и получает текущие bounds без локальной копии/normalization. Оба helpers имеют ранее закреплённый ABI; C скрывает два аргумента SetOrigin.

После engine callbacks B180=0. Предварительно прочитанный B184 сравнивается сfloat0 черезUCOMISS/LAHF/TEST44/JP: только ordered exact zero (оба знака) заменяетсяfloat2.0 bits40000000;NaN,negative ипрочие значения сохраняются. Затем freshE.frame134=0. Нет локальной записи Think/Touch/Use callback: Use приходит напрямую черезvirtuale8. Нет Precache вызова, sound, физического перемещения/вращения либо button animation здесь.

## 0x10028f60 — CCoFCoopAllPlayersButton_Use_ReadReadyEntity

thiscall(A,caller,type,value),RET10,читает толькоA из четырёх аргументов. Gates: A!=NULL;A.virtuald0()!=0/IsPlayer;10119060(B17c,A)!=0 master;COMISS(B180,now)/JA отклоняет только ordered future, equality иunordered проходят;100125e0(A.pev) должен вернуть nonNULL player private. Master вызывается ДО cooldown gate. Ensure-private не заменять typecast; он имеет allocation effects на exceptional входах.

Найти R=10118590(NULL,S+freshB.pev.message1d8). Message string_t0 не отсекается локально: pointerS всё равно передан resolver. Helper сначала special-name, затемliteral targetname fallback; не обходит все matches. ЕслиR==NULL, перейти к cooldown без сообщения/dispatch. ЕслиR!=NULL иR.pev.iuser1==**точно1**, взять freshB.pev.target1cc; только ненулевой target вызывает10101ff0(S+target,B,B,USE_TOGGLE3,float0). Native оба activator Иcaller — **кнопка**, не исходный игрок и не найденная readiness entity. Предыдущий C потерял четыре аргумента.

Если readiness iuser1!=1 (включая2/negative),10119810(resolvedPlayer,`Подождите, пока все будут готовы!`,style2,broadcast0). После найденного/отсутствующегоR, пустого target, выполненного dispatch или сообщения одна общая записьB180=float32(B184+freshG.time),ADDSS. Cooldown расходуется и когдаR не найден. При ранних gates/player-factoryNULL deadline не обновляется. После callbacks B184/time перечитываются; нет count/range/health/ready-list scan. Здесь никто не устанавливает readiness флаг и не удаляет кнопку. Master missing-name permissiveness задаётся общим helper, а не исправляется локально.

## 0x10029060 — func_coopallplayersbutton_ExportThunk

PE export ordinal575,полный5-byte E9→10028da0. Передаёт entvars фабрике, не выполняет независимый allocation/Spawn/Use. Развёрнутое C тело — Ghidra thunk expansion; native jump и RTTI устанавливают привязку класса.

Доказанный путь: export→factory→external Spawn→player-facing caps→direct Use→master/deadline→named readiness reader→FireTargets(B,B,3,0) либо ProFont(player,style2)→cooldown. Внешний producer R.iuser1 и карта targets не найдены этим пакетом; следующий area класс нельзя автоматически объявлять таким producer.

## 0x10108730 — GetClassPtr_CTriggerPlayerCheckArea

Полный92-byte factory аналогичного ensure-private шаблона, размер0x190, vptr101e4fc0. RTTI COL10202508,type1021fee8,`.?AVCTriggerPlayerCheckArea@@`. Existing private reuse без type verification, allocation/creation failure unsafe; EAX pointer несмотря наvoid C. Factory не сбрасывает четыре trigger strings и не выполняет Spawn.

Slots2c→10111010 Spawn,34→1010d460 KeyValue,38→10102b20 CBaseToggle Save,3c→10102890 CBaseToggle Restore,40→1010e940 parent-side-effect then0, e8→10115480 directUse. e4→genericTouch1000e2b0,e0→genericThink1000e2a0. Привязка inherited persistence не доказывает отдельного own serializer для180..18c; save coverage derived targets требует отдельной сверки. Caps0 и genericTouch отличают этот trigger от используемой игроком кнопки.

## 0x1010d460 — CTriggerPlayerCheckArea_KeyValue

thiscall(KeyValueData*),RET4. Exact case-sensitive NUL comparisons с ключами `trigger_one`,`trigger_two`,`trigger_three`; fourth `trigger_four` через1000aba0 bool string-equality helper. При match engine AllocString10223054(kv.value+8), записать returned string_t вT180,T184,T188,T18c соответственно, затемkv.handled+c=1. Нет numeric parsing, ограничения длины, проверки empty/NULL или duplicate-key guard; последняя запись заменяет поле.

Не совпавший ключ передаётся101023c0(T,kv), **base entity** KeyValue, не10102480 CBaseToggle parser, хотя Save/Restore у area toggle. Первые три сравнения оптимизированы по2 байта, полностью доNUL; не prefix compare. No-match путь самhandled не выставляет. Значения этих четырёх полей здесь — string_t, а не cooldown floats с такими же offsets у другого класса.

## 0x10111010 — CTriggerPlayerCheckArea_Spawn

Сравнивает все три E.angles50/54/58 с текущим shared vector10222f34/38/3c. Только ordered equality всех трёх пропускает10102b80(E); любое mismatch/NaN вызывает SetMoveDirectionFromAngles, затем зановоE. Не подменять shared runtime vector постоянным нулём по имени/исходномуBSS. Helper отдельно описан в server-button-lifecycle.

ПотомE.solid=1/SOLID_TRIGGER;freshE.movetype=0/MOVETYPE_NONE;engine SetModel(E.edict,S+E.model);10119fe0(T,&freshE.origin). Нет AddOrigin к query bounds, отдельногоSetSize, scheduling, touch/callback installation, readinessiuser1 write, own target-field initialization или локальногоNODRAW эффекта. SetModel/engine linking может влиять наbounds; runtime конечное состояние здесь не наблюдалось.

## 0x10115480 — CTriggerPlayerCheckArea_Use_CountAndDispatch

Полныйthiscall(A,caller,type,value),RET10,но ни один входной stack аргумент не используется;this сохраняетсяEDI. Обнуляет32-pointer local array128bytes (отдельный33-йDWORD вC — stack cookie).10118390(array,capacity32,&E.minsdc,&E.maxse8,mask8/FL_CLIENT). Это **mins/maxs**, неabsmin/absmax, без добавления origin! Helper сравнивает эти переданныеbounds с world abs bounds edicts и прекращает после32 matches. После этого все кандидаты дополнительно проверяются10017d80(T,candidate) поabsolute bounds. Не исправлять координатный выбор в восстановлении молча; при движущемся/смещённом brush он может иметь значение. Helper filter — flags, не classname/IsPlayer; world0 исключён, free/private проверены.

Count C=0, chosenPlayer P=NULL. Для каждого ненулевого кандидата, пересекающего T: если P ещё NULL и candidate.virtualbc()!=0/IsAlive, P=100125e0(candidate.pev). Затем отдельно читается fresh T.pev.iuser1: если он 0, C++; иначе ещё один candidate.virtualbc() и C++ только при nonzero. Возможны два вызова IsAlive одного кандидата с разными результатами; нельзя кэшировать первый. Локальный C не фильтрует fuser4. Отсутствуют repeat-time/master/useType/activator guards и дедупликация помимо helper enumeration.

Если после обхода P==NULL (также при неположительном helper count), найти первый 10118460(NULL,`player`) и, если есть, вызвать ensure-private100125e0. Fallback не проверяет alive, вхождение в область или fuser4. Затем независимо от наличия P выбрать denominator: если E.target1cc!=0, 1010a400() alive+fuser4zero; если target0, 1010a470() only fuser4zero. Эта политика зависит от target, а не iuser1. После helper снова читать target: callbacks могут менять его, denominator не пересчитывается.

Если P!=NULL, fresh target!=0 и denominator==C, выбрать target даже при C==0. Иначе unsigned C<=4 выбирает через dispatch-table10115660: 0→E.message1d8, 1→T180, 2→T184, 3→T188, 4→T18c; прочие counts не выбирают цель. Все пять entries закреплены raw PE. Выбранный count-specific string_t0 означает отсутствие dispatch. Принятая цель→10101ff0(S+string,P,P,USE_TOGGLE3,float0). В отличие от кнопки оба аргумента — chosen/fallback player, не T и не входной A. Нет прямой записи ready bool. При P==NULL targets не отправляются, но denominator уже посчитан.

После всех ветвей (включая отсутствие P/target, count>4 и успешный FireTargets) fresh E.iuser3_250==0: T7c Touch callback=0; 10119900(T) deferred remove. При iuser3!=0 объект сохраняется. Нет локальной записи Think/directUse pointer; очистка Touch не отключает direct virtuale8, поэтому повторный Use до фактического удаления не защищён этим store. Cookie check1013dbb3 на общем выходе — CRT граница, не игровой результат. Full FireTargets/removal/engine delivery и lifetime callbacks остаются отдельными контрактами.

## 0x1010a400 — CountAliveClientsWithZeroFuser4

Без аргументов и использования входного ECX, plain RET, полный EAX=count. Signed indices 1..current G.maxClients90 включительно; initial maxClients<1→0. 10119680(index) проверяет client index/edict/free и возвращает private либо NULL. Для nonNULL candidate требуется virtualbc()!=0, затем fresh candidate.pev.fuser4_264 должен быть ordered exact float0 (оба знака нуля, NaN исключён через UCOMISS/LAHF/TEST44/JP); только тогда increment.

После каждой итерации G/maxClients перечитываются; нет snapshot списка игроков, IsPlayer/classname/team/master/bbox gate. Helper без alive1010a470 сохранён в support неизменным для сравнения. Локальные area candidates имеют mask8/AABB и опциональный alive, но не fuser4, поэтому их C не гарантированно является размером подвыборки denominator. Здесь не устанавливается ready flag и не возвращается список игроков. Consumer area использует числовое равенство, не проверку присутствия каждого конкретного игрока.

## 0x10115f70 — trigger_playercheckarea_ExportThunk

PE export ordinal793, 5-byte E9→10108730. Это не вторая factory implementation: C развёрнутый, native содержит только tail jump. Разрешение Use происходит через direct virtuale8 после engine/map dispatch; автоматический Touch/Think scan из этого export не вытекает.

Маршрут area: factory/Spawn/KeyValue→external Use→box candidates с лимитом32→absolute intersection и optional alive count→chosen/fallback player→отдельный global count→all target либо targets для counts0..4→conditional deferred remove. Это отдельный алгоритм от button readiness-reader; доказывать их связь следует map wiring/producer writers, а не похожими названиями.

# Проверки и остаток

Пакет проверяет все13 native диапазонов, обе фабрики/RTTI,22 selected virtual slots, оба PE exports,3 native field descriptors,5 switch destinations, точный ABI обоих FireTargets callsites, FP guards и все relative branches/calls. Support helpers не получают повторный REVIEW. Предыдущие контракты/карточки сохраняются точно; очередь уменьшается только на проверенные13 записей.

Открыто: readiness entity iuser1 producer и button.message wiring; полные inherited save fields area/custom strings; кто инициализирует button184 и map key overrides; все incoming Use/alternate callers и эффекты delayed remove; смысл/producers fuser4; callback lifetime/reentrancy и engine bounds/runtime parity. Название «все игроки» само по себе не доказывает network координацию или полную готовность multiplayer.
