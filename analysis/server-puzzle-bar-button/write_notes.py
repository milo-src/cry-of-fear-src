from pathlib import Path
import json
O=Path(__file__).resolve().parent;R=O.parents[1];e=json.loads((O/'evidence.json').read_text(encoding='utf8'));cards=[]
def add(a,n,s,*p):
 cards.append(dict(module='server',address='0x'+a,proposed_name=n,subsystem='puzzles',summary_ru=s,confidence='high',details_ru=[s,*p],evidence_paths=list(dict.fromkeys([r['path']for r in e['source_c']+e['ranges']+e['support_documents']+e['bounded_callers']]+['analysis/server-puzzle-bar-button/contract.md','analysis/server-puzzle-bar-button/evidence.json',e['usermessage_registry']['path'],e['api_binding']['header']['path']]))))
intro='''# CPuzzleBarButton: состояние, выбор пары планок и вход в интерфейс

Pass38: ровно восемь новых primary, baseline2245 REVIEW /6410 pending. Все восемь saved C и полные native прочитаны; helpers и ограниченный участок ClientCommand — support, не дополнительные REVIEW. Binary SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это статически восстановленные контракты, не оригинальные исходники и не runtime/visual verification.

## Навигация и поля

[Пять планок: Use/BarCheck](../server-puzzle-bars/contract.md), [target lookup](../server-targets/contract.md), [EHANDLE](../server-handles/contract.md), [serializer](../server-serializer/contract.md), [CBaseToggle persistence](../server-toggle-persistence/contract.md). Старые contract/notes сохранены без изменений; прежние pending-упоминания являются историческими, актуальное продолжение — этот пакет.

M=this, V=*(M+4), G=*(10223188), P=resolved player. Все offsets и адреса hex. CPuzzleBarButton factory100187a0 выделяет0x188 bytes (392 decimal), vtable101a8344, RTTI CPuzzleBarButton. Vtable: +2c Spawn100633e0; +30 Precache10063320; +38 Save10063380; +3c Restore10063340; +e8 Use10063590. Действительно Save и Restore расположены в обратном адресном порядке. +d0=1000db80 возвращает0. CBasePlayer vtable101a4da8: +d0=100135b0 возвращает1, +d4=100135a0 возвращает1.

| Поле | Доказанное значение |
|---|---|
|M180|m_flNextUse, собственный descriptor type15 FIELD_TIME|
|M184|m_flNextCheck, собственный descriptor type15 FIELD_TIME, runtime используется как интервал|
|V248|iuser1: ненулевое значение выбирает solved path|
|V1d8|message: lookup камеры при unsolved path|
|V1d0 / V0|targetname / classname: label для Save|
|P378/P37c|EHANDLE кнопки: edict pointer / serial, исходное имя поля не доказано|

Собственная descriptor table10212af0 содержит ровно два поля count1 flags0, оба FIELD_TIME. По отдельному serializer contract nonzero time payload writer вычитает save-data time550, reader прибавляет restore-data time550; нулевое поле может быть пропущено до преобразования. Поэтому M184, несмотря на runtime-роль интервала, НЕ следует «исправлять» в FIELD_FLOAT. Engine save lifecycle и конкретные значения времени при загрузке остаются вне этого пакета. Собственная таблица не описывает P378 и это не доказывает отсутствие его сохранения во всей иерархии/других системах.

## Поддерживающие границы

10118460(previous,name) использует classname-lookup10118480. Engine FindEntityByString пропускает edicts с NULL private; NULL engine result либо EntOffsetOfPEntity==0 завершает поиск. Возвращает первый private без RTTI validation. 10118590(previous,name) сначала пробует special-name10118980 и только приNULL — targetname lookup. Special-name проверяет NULL/empty; сначала ищет точку, копирует prefix до позднего length>=0x51 check и вызывает10118800. Иначе поддерживает *player и иной *name через10118780. Эти дополнительные alias-resolvers — граница ранее закреплённого target contract, не новые полностью изученные тела здесь.

10017740 присваивает EHANDLE edict/serial, NULL очищает оба DWORD. 10017ba0 возвращает edict только при nonNULL и совпадении edict.serial+4 с handle+4; 10017780 возвращает boolean валидности,100177a0 возвращает edict.private+7c либоNULL. Существование валидного edict не гарантирует nonNULL private. Player/button factories возвращают существующий private без RTTI-check. После внешних callbacks последующая повторная проверка handles автоматически не добавляется.

10117180(playerEdict,viewEdict): при private!=NULL и virtual+d0()!=0 шлёт MSG_ONE ModelAttach с SHORT(-1),BYTE(-1), затем при resolved player!=NULL пишет P2038=IndexOfEdict(view). Независимо от этого gate вызывает engine SetView(originalPlayerEdict,viewEdict). Для первого NULL аргумента support lookup использует PEntityOfEntOffset(0), но final SetView всё равно получает исходныйNULL. Здесь callers передают конкретный P.edict; UI на клиенте и camera interpolation не доказаны.

100fc9f0 — sound wrapper, не простое описание слышимого результата. Для обычных не-! sample names при BYTE10226489!=0 и sample pointer!=101a8e8c умножает volume на double0.25 с округлением обратно вfloat, затем EmitSound. Сравнение исключённого sample — pointer, не strcmp. Передаваемый здесь pitch100 не рандомизируется. Внутренние sentence/engine/audio paths не получают новых REVIEW. 10119810 при broadcast0 и P!=NULL проверяет virtual+d4; для конкретного CBasePlayer это constant1. Затем MSG_ONE_UNRELIABLE8, runtime messageid10226568, BYTE type, STRING payload,MessageEnd. При broadcast!=0 используетMSG_ALL2, но текущий caller передаёт0. Не переименовываем d4 в неподтверждённый fakeclient gate.
'''
add('100187a0','CPuzzleBarButton_Factory','Возвращает существующий private либо создаёт bare CPuzzleBarButton без Spawn.',
'Native100187a0..100187fb,92 bytes,cdecl(entvars*),EAX object. ПриNULL V вызывает CreateEntity10222f9c и при успехе V=edict+80. Затем V20c→edict; nonNULL edict.private7c возвращается без проверки класса и без сброса полей.',
'Иначе PvAllocEntPrivateData(edict,0x188) через10223044. При успехе пишет vptr101a8344, pev=V. При allocationNULL original XOR EAX,EAX затем запись[EAX+4]=V; failed CreateEntity также приводит к dereferenceNULL V. Эти failure paths не заменены безопасным return. Тело само не zero-initialize timers и не вызывает Spawn/constructor/base initializer. Engine allocation policy остаётся границей.')
add('100636c0','cof_puzzlebarbutton_Export','Экспорт cof_puzzlebarbutton является прямым tail-jump на factory.',
'Native ровно5 bytes E9→100187a0; PE export name/ordinal/RVA закреплены raw. Сохраняет cdecl входной entvars argument и EAX factory result. Не самостоятельный Spawn, не отдельное выделение/RTTI validation. Ghidra wrapper не превращается в дополнительную скрытую инициализацию.')
add('10063320','CPuzzleBarButton_Precache','Запрашивает precache двух звуков: keypad и перемещение планок.',
'Native10063320..10063337,24 bytes,RET,ECX не читается. Последовательно10116a30("keypad/keypad_press.wav") @101b6d68, затем10116a30("ambience/asy_puzzlebar_slide.wav") @101b6d80. Wrapper10116a30 tail-jumps enginePrecacheSound10222f4c; результаты не проверяются. Здесь нет model precache, base precache или воспроизведения звука.')
add('10063340','CPuzzleBarButton_Restore','Восстанавливает CBaseToggle, затем два собственных FIELD_TIME.',
'Native10063340..10063370,49 bytes,__thiscall(M,ctx),RET4,EAXstatus. Сначала10102890(M,ctx); приEAX0 немедленно возвращает0. Иначе ECX=ctx,10117010("CPuzzleBarButton",M,10212af0,2). Возвращает raw EAX reader, без нормализации, rollback либо Spawn. Типы и rebasing M180/M184 описаны выше; inherited animating/delay/base chain закреплена отдельным persistence contract.')
add('10063380','CPuzzleBarButton_Save','Сохраняет CBaseToggle и собственные timer descriptors с диагностическим entity label.',
'Native10063380..100633de,95 bytes,__thiscall(M,ctx),RET4,EAXstatus. Сначала10102b20(M,ctx); нулевой результат сразу возвращается. Затем currentV.targetname1d0!=0 выбирает G.stringBase+targetname, иначе G.stringBase+classname0. Это targetname, не globalname+4.',
'ECX=ctx;1011adc0(label,"CPuzzleBarButton",M,10212af0,2). Результат writer возвращается как есть. Label выбирается после inherited callbacks по свежему V/G. Собственный writer не заменяет interval M184 на float и не сериализует отдельный puzzle UI buffer.')
add('100633e0','CPuzzleBarButton_Spawn','Настраивает brush entity и исходный двухсекундный интервал UI Use.',
'Native100633e0..1006345f,128 bytes,__thiscall,noargs. Порядок: virtual+30 Precache; freshV.solid10c=4; freshV.movetype108=7;10119fe0(M,&V.origin8);1011a030(currentV,&V.minsdc,&V.maxse8); engineSetModel(currentV.edict,currentV.modelb8+G.stringBase); затем M180=raw0,M184=2.0f(40000000). SetSize вызывается до SetModel, не после.',
'10119fe0 проверяет virtual+d0, приnonzero копирует origin в M618..620, затемSetOrigin. В конкретной button-table d0 возвращает0, поэтому копии M618 нет; нельзя объявлять её эффектом Spawn.1011a030 вызывает engineSetSize. Входные model/mins/maxs берутся из текущих entvars, конкретная geometry/map configuration неизвестна.',
'Spawn здесь не сбрасывает V248, не назначает M80 Usecallback, не вызывает MonsterInit и не блокирует movement игрока. Use доступен через vtable+e8. Timer stores идут после engine callbacks и перечитывают исходный M, не выполняя revalidation.')
add('10063460','CPuzzleBarButton_HandleBarSelection','Для индексов1..4 переключает соседнюю пару первых classname-планок, затем запрашивает два звука у первой.',
'Native10063460..10063577,280 bytes,stack(indexDWORD,playerPrivate),RET8. ECX this не читается; command передаёт его, но тело от него не зависит. PlayerNULL→return. DEC index и unsigned compare>3 отбрасывают всё, кроме original1..4, включая отрицательные и wraparound случаи. Jump table10063578 targets10063485/10063498/100634ab/100634be закреплена отдельно от executable range.',
'Индекс1: cof_puzzlebar +cof_puzzlebar2;2: bar2+bar3;3: bar3+bar4;4: bar4+bar5. Каждый lookup10118460 начинается сNULL. ОБА lookup выполняются до любого Use, их private pointers сохраняются. Если first!=NULL: virtual+e8(first,P,P,3,+0.0f). Затем если second!=NULL: virtual+e8(second,P,P,3,+0.0f). Нет проверки solved/cooldown/master, RTTI, связи по targetname или повторной проверки после первого callback. Конкретные пять Use отдельно разобраны в предыдущем пакете.',
'Только если first!=NULL, ПОСЛЕ обоих Use:100fc9f0(fresh first.V.edict,channel4,"ambience/asy_puzzlebar_slide.wav",float0.8 bits3f4ccccd,attenuation+0,flags0,pitch100); затем повторно fresh first.V.edict,channel2,"keypad/keypad_press.wav",volume1,attenuation+0,flags0,pitch100. Если существует только second — он переключается, но этих двух sound requests нет. Нет rollback, revalidate или проверки успеха анимации/lookup sequence; side effects первого Use сохраняются, если второй отсутствует.')
add('10063590','CPuzzleBarButton_Use','Сохраняет button handle игрока и открывает puzzle UI/камеру либо отправляет solved text, затем обновляет cooldown.',
'Native10063590..100636b5,294 bytes,__thiscall(M,activator,caller,useType,value),RET16. Читает толькоactivator. NULL activator или virtual+d0()==0→return. Затем COMISS(M180,G.time),JA→return только если ordered M180>time. Equality проходит; unordered NaN тоже не выбираетJA при masked FP exceptions. Декомпилированный ordered<= нельзя буквально переносить.100125e0(activator.V)→P;NULL→return.',
'10017740(P+378,M) вызывается ДО проверки currentV248. Поэтому даже solved-попытка оставляет handle кнопки. Если V248!=0:10119810(P,payload101b6da4,type5,broadcast0). Raw строка закреплена без исправления кодировки/опечатки: '+e['solved_message_literal']['latin1'].encode('latin1').hex()+'. В CP1251 байты читаются как «Мне это больше не понадобится`.»; byte60 действительно backtick, а не исправленная буква. Доставка/локализация/render текста не проверялись.',
'Если V248==0 и V.message1d8==0: camera и Puzzlebar message пропускаются, но cooldown всё равно обновляется. Приmessage!=0 вызывает10118590(NULL,G.stringBase+message). Если camera!=NULL, camera.V.edict!=NULL и EntOffsetOfPEntity(camera.edict)!=0:10117180(P.edict,camera.edict). Predicate именно EntOffsetOfPEntity, не IndexOfEdict. ВеткаUI затем выполняется независимо от результата lookup/валидности camera:MSG_ONE1,messageid10226594,recipient=fresh P.edict,WriteByte1,MessageEnd.',
'Общий tail после solved и всех unsolved вариантов: freshG, xmm0=M184, ADDSS xmm0,[G.time],M180=xmm0, то есть f32(interval+time) в указанном порядке операндов. У раннихNULL/d0/cooldown/resolver exits tail нет. Нет очисткиP378, закрытияUI, проверки здоровья/стамины, reset camera либо freeze movement здесь. Сохранённые M/P/camera не перепроверяются после callbacks; native quirk сохранён.')
tail='''
## Bounded ClientCommand: boilercheck, не дополнительный REVIEW

Прочитан весь блок1001b8a4..1001b957 включительно внутри10018d60, а не вся ClientCommand. Case-sensitive helper1000aba0 сравнивает команду с literal "boilercheck"101a8bb0. При совпадении100125e0(current player V), NULL и невалидный EHANDLE P378 уходят к существующему outer fallback1001cc40. Далее Cmd_Argv(1) через10223094→CRTatoi1016b55e; парсер CRT не объявляется новым исследованным телом.

Result==5:10117180(P.edict,P.edict), затем10017740(P378,NULL),return. Этот блок не шлёт Puzzlebar BYTE0. Остальные значения: pushP,pushindex;100177a0(P378)→private; private.V→100187a0; ECX=factoryresult;10063460(index,P). Между serial-validity и private dereference нет отдельногоNULL-private gate; существующий private не проверяется как CPuzzleBarButton. HandlerECX не читает. Ни solved latch, ни M180 cooldown повторно не проверяются в этом command block. Поэтому cooldown Use — не доказанный ограничитель частоты переключения планок. Outer authorization/command parsing и client consumer остаются самостоятельными границами.

## Проверки и незакрытая область

capture.py сохраняет full primary/support C/native, RTTI, descriptors, API binding, literals, export directory, aligned E8/E9 direct scan, exact LE32 .rdata/.data references и lexical saved-C navigation. Bounded scans не являются полным call graph. verify.py независимо сопоставляет bytes с PE через struct, проверяет native ABI/ветви/таблицы/порядок и согласованность карточек. Initial pending evidence сохраняется для replay после интеграции.

Эти восемь локальных тел и серверная связь с предыдущими десятью планками разобраны. Не заявляется восстановление всей головоломки, клиентского интерфейса, конкретных карт/ресурсов или всей игры. Нет новых gameplay sources, запусков игры, изменений original resources либо старых hash-pinned contract/notes.
'''
(O/'contract.md').write_text(intro+'\n'.join('\n## '+c['address']+' '+c['proposed_name']+'\n\n'+'\n\n'.join(c['details_ru'])+'\n'for c in cards)+tail,encoding='utf8',newline='\n')
(O/'notes.json').write_text(json.dumps(dict(functions=cards,subsystems=[]),ensure_ascii=False,indent=2)+'\n',encoding='utf8',newline='\n');print('PASS',len(cards),'full cards')
