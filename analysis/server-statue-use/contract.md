# CStatueUse: вход в интерфейс статуй и сохранение trigger

Pass40: ровно9 новых server primary, baseline2286 REVIEW /6369 pending. Полные saved C/native каждого primary и16 серверных supports прочитаны. Два уже известных client receivers прочитаны отдельно как support; дополнительных client REVIEW нет. Оригинальный hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это static reverse, не исполнение или восстановление игровых исходников.

M=this, V=*(M+4), G=*(10223188), A=activator, P=player-factory result. Адреса и offsets hex; размеры allocations явно hex/decimal. f32 обозначает округление отдельной scalar SSE операции с действующим MXCSR. Все9 локальных тел разобраны; это не весь statue puzzle: вращение, команды направлений, проверка комбинации и карты остаются отдельными задачами.

[Targets/master](../server-targets/contract.md), [serializer](../server-serializer/contract.md), [старый UI разбор](../menu/vgui.md), [toggle persistence](../server-toggle-persistence/contract.md). Старые contract/notes сохранены без редактирования; здесь новая точная граница9 функций.

RTTI CStatueUse vtable101baa50: factory10075af0, export trigger_statueuse10075f20; +2c Spawn10075ce0,+30 Precache10075c30,+34 KeyValue10075b50,+38 Save10075c80,+3c Restore10075c40,+40 ObjectCaps10075c10,+e8 Use10075d70. Concrete+d0=1000db80→0; CBasePlayer101a4da8+d0=100135b0→1. Размер bare allocation0x188 bytes (392 decimal).

| Собственный descriptor10212dc0 | Offset | Native type |
|---|---|---|
|m_sMaster|M17c|1 FIELD_STRING|
|m_flNextUse|M180|0 FIELD_FLOAT|
|m_iStatueType|M184|10 FIELD_INTEGER|

Все count1 flags0; serializer width4. **NextUse сохранён как FIELD_FLOAT, не FIELD_TIME**: runtime absolute cooldown не получает automatic time rebasing type15. Не исправлять этот исходный выбор. Master сохраняется как string_t через FIELD_STRING semantics, не raw pointer. Own Save/Restore вызывают непосредственно CBaseEntity10018000/10017f30, а не CBaseToggle chain10102b20/10102890. Поэтому нельзя автоматически приписать сохранение inherited delay/toggle/animation полей этому пути; собственная таблица явно повторяет master17c. ENTVARS frame=V134, solid=V10c, movetype=V108, targetname=V1d0; это не renderamt/globalname.

## Поддерживающие границы

Master helper10119060(master,context) возвращает1 для string_t0 и отсутствующего master. Для найденного объекта возвращает fullEAX(state==2), либо state!=2 при ведущем '~', где state=virtual58(context); это не generic nonzero state. Сначала lookup полного имени без '~'; только при отсутствии совпадения первый '(...)' меняет context на lookup содержимого и использует prefix как master name. Отсутствующий ')' диагностируется и возвращает0. Отсутствующий prefix master разрешает действие; suffix после')' не используется. Два strncpy выполняются до bounds>=0x50 guards. Исходная потенциальная ошибка порядка не заменена безопасным парсером; CRT и nested alias/group recursion — внешние границы прежнего targets contract.

Lookup10118590 сначала special10118980, затем targetname10118480. Engine lookup пропускает совпадения с NULL private и прекращается при NULL edict или EntOffsetOfPEntity==0 (10223060; не IndexOfEdict10223064). Special parser проверяет NULL/empty, сначала первую '.', затем *player/*alias; подробная nested semantics закреплена targets contract. Не предполагается RTTI validation.

Base Save10018000 сначала virtual14(), потом ENTVARS writer1011ad70. Если writer0→return0; иначе BASE10211760 count22 через1011adc0, diagnostic label targetname1d0 приnonzero иначеclassname0. Base Restore10017f30 сначала ENTVARS10116c30; приуспехе BASE reader10117010, сохраняет егоstatus. Независимо от этого status, при currentV.modelindexb4 иmodelb8 nonzero копирует bounds, запрашивает model precache10116990, SetModel иSetSize(copied bounds), затем возвращает сохранённыйstatus. Детали serializer иmodel loader уже закреплены прежними пакетами; own Restore gate не отменяет предшествующие base side effects.

Fallback KeyValue10102480 case-sensitive обрабатывает lip→M110,wait→M10c,distance→M108 через CRTatof/x87 FSTPfloat, master→AllocString/M17c; затем101023c0: delay→Mdc float,killtarget→Me0 string_t, иначе1000dba0. Поля M иV различаются! Это только fallback chain; CRTconversion и final base KeyValue не объявляются новыми REVIEW.

## 0x10075af0 — CStatueUse_Factory

Возвращает существующий private либо создаёт bare CStatueUse без Spawn.

Native10075af0..10075b4b,92 bytes,cdecl(entvars*),EAX object. NULL V вызывает CreateEntity10222f9c; приуспехе V=edict+80. Затем V20c→edict; существующий edict.private7c возвращается без RTTI validation и без reset состояния.

Иначе PvAllocEntPrivateData(edict,0x188=392 bytes)10223044. Приуспехе vptr101baa50,pev=V. AllocationNULL ведёт к XOR EAX,EAX и записи[EAX+4]=V; failed CreateEntity оставляетNULL V передdereference. Эти originalfailure paths сохранены. Здесь нет constructor/base initialization, zeroing master/type/timer либо вызова Spawn; allocation-zeroing engine не доказан этим телом.


## 0x10075b50 — CStatueUse_KeyValue

Разбирает master и statuetype, остальные ключи передаёт toggle KeyValue.

Native10075b50..10075c09,186 bytes,__thiscall(M,KeyValueData*),RET4. Два inline case-sensitive byte сравнения безNULL guards. Exact master101a52a0: engineAllocString(value+8)→M17c, затем handled+0c=1. Exact statuetype101bab7c: CRTatoi1016b55e(value)→M184,handled=1. Порядок master передstatuetype; нет диапазона0..4, clamp, default conversion либо контролязнака.

Неизвестный key вызывает10102480(M,тотжеKeyValueData) с сохранённым M, затемreturn. Не очищает handled самостоятельно. Поэтому malformed/negative/out-of-range типы остаются доступны Use defaultветке. CRT parser boundary не превращается в строгий decimal validator; исходное значение atoi сохраняетсяDWORD.


## 0x10075c10 — CStatueUse_ObjectCaps

Вызывает capability callback связанного M14, но всегда возвращает0x10.

Native10075c10..10075c21,18 bytes,thiscall noargs. ECX=*(M+14); еслиnonNULL: вызов этого объекта virtual40 без аргументов. Его return игнорируется: послеcallback MOV EAX,0x10;RET. ПриNULL сразу0x10. Не OR сунаследованнымиbits, не propagate result. M14 name/ownership здесь не выводится из сходства сSDK; callback side effects сохраняются.


## 0x10075c30 — CStatueUse_Precache

Запрашивает precache звука переключения статуй.

Native10075c30..10075c3b,12 bytes,noargs; ECX не читается. Pushliteral101bab88 "statue_puzzle/statue_switch.wav";call10116a30;POP ECX;RET. Helper после frame prologue/epilogue tail-jumps enginePrecacheSound10222f4c; EAX не преобразуется, вызывающий Spawn егоигнорирует. Это precache, не воспроизведение. Нет model/UI image precache илиbasecall здесь.


## 0x10075c40 — CStatueUse_Restore

Восстанавливает CBaseEntity и три собственных поля с исходными типами.

Native10075c40..10075c70,49 bytes,__thiscall(M,ctx),RET4,EAXstatus. Сначала10017f30(M,ctx). Нулевойstatus сразуreturn0; otherwise ECX=ctx и10117010("CStatueUse"101bab70,M,10212dc0,3). Return rawEAXreader безнормализации/rollback/Spawn.

Собственный cooldownM180 — FIELD_FLOAT0, анеTIME15, поэтому здесь не добавляется restoreTime. BaseRestoreможет уже поменятьmodel/bounds даже передfailure. Нет postrestore Use/Think назначения, обновления UI либоvalidate/clamp statueType. Сохранение полей вне own3 иBASE/ENTVARS не приписывается этому пути.


## 0x10075c80 — CStatueUse_Save

Сохраняет CBaseEntity и master/cooldown/type, выбирая diagnostic label из targetname.

Native10075c80..10075cde,95 bytes,__thiscall(M,ctx),RET4,EAXstatus.10018000(M,ctx) выполняется первым; EAX0сразуreturn0. Послеуспеха freshV=*(M+4),freshG.stringBase; Vtargetname1d0!=0→label=stringBase+targetname, иначе+classname0. Неglobalname+4.

ECX=ctx;1011adc0(label,"CStatueUse",M,10212dc0,3). Returnraw writerstatus. Нет time conversion вcaller иown nextUse descriptor0 сохраняет исходный float; не подменятьdescriptor15. Callback промежуточногоSave может менять V/G до freshreads; нет rollback ранее записанныхполей.


## 0x10075ce0 — CStatueUse_Spawn

Инициализирует brush entity, обнуляет cooldown и frame.

Native10075ce0..10075d62,131 bytes,thiscall noargs. Порядок: virtual30 Precache;freshV.solid10c=4;freshV.movetype108=7;10119fe0(M,&currentV.origin8);1011a030(currentV,&V.minsdc,&V.maxse8);engineSetModel(currentV.edict,currentV.modelb8+G.stringBase); затемfreshV,M180=+0 rawDWORD, V.frame134=+0 rawDWORD.

Originhelper вызываетvirtuald0; приnonzero копирует origin вM618..620, затемengineSetOrigin. Concrete CStatueUse+d0=constant0, поэтому при этойтаблице копииM618нет. SetSize приходитдоSetModel. Геометрия/model изentvars, не жёсткозаданныйресурс. Frame134 не renderamt; не добавлять невидимость/effects, которых здесьнет.

Не сбрасывает master17c илиstatueType184, не назначает M80/ThinkM78, не вызываетMonsterInit, не создаётUI. Useдоступен черезvtablee8. Послеenginecallbacks таймер/кадр записываются безrevalidation. Нианимация, ни звукswitch не запускаются этимSpawn.


## 0x10075d70 — CStatueUse_Use

После player/master/cooldown gates отправляет интерфейс выбранной статуи либо board и обновляет секундный cooldown.

Native10075d70..10075eff,400 bytes,__thiscall(M,activator,caller,useType,floatValue),RET16. Читаеттолькоactivator; caller/useType/valueнеиспользуются. A==NULL→return; A.virtuald0()==0→return;10119060(M17c,A)==0→return. Masterвыполняетсядо проверкиtimer иможет иметьпобочныеэффекты. Health/alive/distance/solved gate здесьнет.

Затем freshG.time иM180: COMISS nextUse,time;JAreturn толькоприordered nextUse>time. Equalityразрешена; NaNлюбогооперанда невыбираетJA приmasked FPexceptions. Не заменять наordered now>=nextUse, которое отклонитNaN. Послеgate100125e0(A.V)→P;NULLresultreturn. Factory может вернутьexistingprivate безпроверкиCBasePlayer; NULLallocationcrash внутриfactory не превращается вsafeNULLreturn.

M184 загружаетсяпослеfactory. UnsignedCMP type,4;JA→default: отрицательные DWORD такжеdefault. Jumptable10075f00 содержитровно5targets:10075dea/10075e1e/10075e52/10075e83/10075eb4. Types0..3:MSG_ONE1, runtimeStatueID102265c8, NULLorigin, freshP.V.edict;WriteByte(type+1),WriteStringсоответственно "gfx/vgui/640_eagle_button.tga", "gfx/vgui/640_horse_button.tga", "gfx/vgui/640_lion_button.tga", "gfx/vgui/640_owl_button.tga";MessageEnd. Нетдополнительныхshort/intpayloads.

Type4:MSG_ONE1,runtimeboardID10226584,NULLorigin,P.edict; толькоWriteString("gfx/vgui/640_gustavdahlwelcome.tga"),MessageEnd. BYTEselectorвэтомформатеОТСУТСТВУЕТ. Defaultне вызываетMessageBegin/End, не шлётUI, но проходитобщийtail. Звукstatue_switchздесьнеemit-ится, хотяPrecacheегообъявил.

Послеmessagecallbacks либоdefault freshG.time; ADDSS(time,1.0f101a1390)→M180=f32(time+1). Порядок timeплюс1 сохранён. Каждыйраннийgateвыход доtail не обновляетtimer; любойvalidresolver defaultвне0..4 обновляетего. Таймеробъекта общийдляегоактиваторов, неper-player. Нетrepeat statecheck,revalidation P/M, вызова rotation/solution/targets, сменыкамеры или блокировки movement. Callbackreturn/delivery не проверяются; payloadsend не доказывает UIвидимым.


## 0x10075f20 — trigger_statueuse_Export

Экспорт trigger_statueuse переходит прямо на фабрику CStatueUse.

Native10075f20..10075f24 ровно5bytes E9→10075af0. PEexportordinal799,nameIndex798 закрепленыraw. Cdeclentvarsargument/EAXresult сохраняются. Нетсобственнойинициализации; expandedGhidra factorybody не является вторымвызовом/выделением.

## Сообщения и получатели: подтверждённая граница

GiveFnptrsToDll100b4aa0 копирует144DWORD callbacks в10222f48 иGpointer в10223188; APIимена закреплены eiface.h. Дваboundedregistrationblocks100e6439..100e6456 и100e6598..100e65b5: RegUserMsg10223074("board",-1)→10226584; RegUserMsg("Statue",-1)→102265c8. Это variablenames/sizes, не постоянныеnumericIDs. Обрамляющийglobal guard/fullLinkUserMessages не новыйprimary.

Отдельныйoriginalclient.dll SHA256e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360: full receiver1003d9e0..1003db93 иhook1003dba0..1003dbb3 связывают "Statue" сAnimalStatue handler. ReaderBegin(buffer,size); приviewport.panel1454!=NULL ReadUnsignedByte→panel.c8. State0скрываетпанельесливидима иобновляетcursor,return1 безReadString. ИначеReadString→sprintf(local128,"%s",text) бездобавленногоcapacity; длина<=1 diagnostic иreturn1. ЕслипервыйLoadBitmapTgaNULL diagnostic иreturn1. Иначе вызывает loader второйраз, отдаёт второйрезультатimagepanel.d0 virtual1fc, безповторногоNULLguard; еслипанельневидима, показывает иобновляетcursor. ВсеnativeвыходыEAX1, этонеуспехотрисовки. UIhelpers не объявленыновымиполностью восстановленнымителами.

Fullreceiver1003e0b0..1003e1d0 иhook1003e1e0..1003e1f3 используют точное "Board" (capital B), тогда как server регистрирует "board" (lowercase b). Native строки различаются; case matching engine и фактическая доставка остаются недоказанными. Его parser соответствует STRING-only формату: ReaderBegin,приpanel1430!=NULL ReadString безBYTE, аналогичныйlocal128 formatting/length/imagecheck. ВотличиеотStatue, diagnosticкороткойстроки илиNULLпервойзагрузки всёравноведёткпроверкеvisibility ивозможномупоказу. Успешнаяветка также дваждывызываетloader иприсваиваетвторойрезультатimagepanel.c4. Nativeвсегдаreturn1. КонкретныйengineHookUserMsgcallback, VGUIrendering, loaderownership/readerinternals и дальнейшиеclientcommands не восстанавливаютсяэтимпакетом.

Payloadformat иserverdefault/cooldown сопоставлены сreceiverboundary, ноникаких claims о полнойголоволомке иликонкретныхкартах. capture.py воспроизводитserver/clientbyteevidence отдельно, nativeRTTI/descriptors/APIs/strings/exports; verify.py независимо map-ит обаPE черезstruct. Полныйaligned directscan иLE32datarefs неуниверсальныйcallgraph. Старыеcontract/notes сохраненыbyte-identical. Targetexecution, gameplaycode, originalresources, builds иcreditoperations отсутствуют.
