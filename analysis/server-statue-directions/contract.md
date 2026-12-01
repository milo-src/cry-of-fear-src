# Статуи: направления, комбинация и команда movestatue

Pass41: ровно18 новых primary после baseline2305 REVIEW /6350 pending. Все18 saved C и native тел прочитаны полностью;24 тела retained supports также прочитаны полностью. Два дополнительных native блока ограничены веткой ClientCommand movestatue и регистрацией Statue. Оригинальная hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это статические контракты поведения, не оригинальные исходники и не runtime проверка.

[Вход в UI статуи](../server-statue-use/contract.md) → этот dispatcher и переходы → CStatuePuzzleComplete.Use → [target dispatch](../server-targets/contract.md). [Animation state](../server-animation-state/contract.md) и [serializer](../server-serializer/contract.md) закрепляют общие supporting границы. Старые contract/notes не изменены. Lifecycle, чтение startpos, полное сохранение статуй, модели, client direction buttons и карты здесь не объявляются восстановленными целиком.

M=this, V=*(M+4), G=*(10223188). Все адреса/offsets hex; числа состояний, аргументов и размеры тел decimal. Собственный DWORD M100 имеет исходное имя m_iPosition: все четыре native save descriptors имеют FIELD_INTEGER10,count1,flags0,offset100. Состояния по именам анимаций:0 centre,1 left,2 up,3 right,4 back. Это целое состояние, не угол и не маска.

| Класс | classname | Factory support | RTTI vptr | Sequence support |
|---|---|---|---|---|
|CStatueEagle|statue_eagle|10073e50|101ba3d8|10075330|
|CStatueHorse|statue_horse|10073eb0|101ba620|100753b0|
|CStatueLion|statue_lion|10073f10|101ba4fc|10075430|
|CStatueOwl|statue_owl|10073f70|101ba2b4|100754b0|

Direction handlers — прямые методы, а не Use слоты. У четырёх конкретных статуй vtable+e8 остаётся1000e2e0; dispatcher вызывает направления прямыми CALL. CStatuePuzzleComplete vptr101ba744,+e8=10075a20; его собственный factory10073fd0 является support, не новым primary. Полные RTTI цепи и table boundaries сохранены в evidence.

| direction selector | Действие | Из0 | Из противоположного | Запрещены |
|---|---|---|---|---|
|0|Up|0→2 centre_to_up|4→0 back_to_centre|1,2,3|
|1|Right|0→3 centre_to_right|1→0 left_to_centre|2,3,4|
|2|Down|0→4 centre_to_back|2→0 up_to_centre|1,3,4|
|3|Left|0→1 centre_to_left|3→0 right_to_centre|1,2,4|

Любое другое DWORD, включая отрицательное, не меняет позицию/анимацию/звук, но вызывает проверку общей комбинации. Запрещённые три состояния возвращают без такой проверки. Не заменять это единым guard state∈0..4: он потеряет поведение повреждённого/нестандартного состояния.

## Полностью прочитанные supporting границы

Четыре sequence helpers10075330/100753b0/10075430/100754b0 имеют одинаковые локальные semantics, но прочитаны и закреплены отдельно. Thiscall(M,name),RET4. Lookup1000e9b0 получает engineGetModelPtr(V.edict) и вызывает1000f530. Lookup возвращает0 приNULL model; иначе последовательно сравнивает имена через1017bcbb (Ghidra-identified __stricmp; точная CRT locale/casefolding implementation здесь независимо не перепроверена), stride0xb0, count по model+a4, результат первого совпадения или-1. СледовательноNULL model не выбирает отрицательную ветку helper. Отсутствие модели не трактуется как гарантированный отказ перехода.

При signed result>=0 helper сбрасывает fresh V.frame134=0, если V.sequence12c!=result ИЛИ M.m_fSequenceLoopsfc==0, затем V.sequence=result и1000e9e0 ResetSequenceInfo. При том же looping sequence frame сохраняется. Reset получает model pointer заново, обновляет Mec frameRate/Mf0 groundSpeed, затем flags через1000e8b0→1000f250; Mfc=flags&1,V.animtime138=G.time,V.framerate13c=1,Mf8=0,Mf4=fresh G.time. Time копируется raw float32; здесь нет таймера запрета направлений или ожидания окончания анимации.

Info1000f290 приNULL model не пишет выходные rate/speed; при sequence>=numseq пишетоба0, отрицательный index отдельно не запрещён. При numframes<=1 пишет rate256,speed0; иначе rate=f32(f32(fps*256)/float32(numframes-1)); speed после scalar ((x²+y²)+z²), double sqrt и округления доfloat32 сначала записывает длину, потом f32(f32(length*fps)/float32(numframes-1)). Flags1000f250 приNULL model либо sequence>=numseq возвращает0; иначе читает seq.flags24, без отдельной проверки negative index. Внутренний libm fallback не объявляется полностью разобранным этим пакетом.

При отрицательном lookup helper вызывает AlertMessage(2,"%s has no sequence named:%f\n",classnamePtr,namePtr). Native передаёт namePtr одним DWORD к %f; ошибку variadic формата не исправляем. Затем fresh V.sequence=0, без ResetSequenceInfo и без сброса frame. Direction caller не проверяет результат: всё равно звук, запись целевого M100 и проверка комбинации. Ни rollback, ни валидации фактической анимации нет.

Sound100fc9f0 получает edict,channel4,"statue_puzzle/statue_move.wav",volume1.0,attenuation float32 0.8,flags0,pitch100. При byte10226489!=0 и sample pointer!=101a8e8c volume меняется double*0.25→float32; здесь literal отличается, значит возможен volume0.25. Обычный sample не начинается'!', поэтому используется прямой engineEmitSound. Source state меняется ПОСЛЕ sound callback, даже если callback поменял M100; последующая запись его перезаписывает. V перечитывается после sequence helper. Проверка комбинации начинается после записи состояния, до какого-либо физического окончания движения.

Classname helper10118460(start,name) вызывает10118480(start,"classname",name). Тот начинает сstart.edict либоNULL; FindEntityByString10222f80; NULL либо EntOffsetOfPEntity10223060==0 заканчивает поиск; edict безprivate пропускается, повторяется поиск; первый nonNULL private возвращается без RTTI/free/serial проверки. Это не IndexOfEdict. В данном пакете start всегдаNULL, выбирается первый подходящий engine result; nearest/активный puzzle set/порядок карты не устанавливаются.

Четыре animal factory supports cdecl(V) переиспользуют nonNULL edict.private безtypecheck либо выделяют0x104 bytes (260 decimal), пишут только vptr/pev. Complete factory аналогично0xdc bytes (220 decimal). FailedCreateEntity сохраняетNULL V dereference, failedallocation — запись[EAX+4]приEAX0. Ни Spawn, ни гарантированного zero-fill locally нет. После classname lookup обычно возвращается уже существующийprivate, но локальный код не доказывает его concrete class.

Complete.Use10075a20 — full support thiscall(M,A,caller,useType,value),RET16; только A читается. NULL A не проверяется доvirtuald0. При d0==0 ничего; иначе MSG_ONE1, runtimeStatueID102265c8,NULLorigin,A.V.edict;BYTE0,STRING"gfx/vgui/640_eagle_button.tga",MessageEnd. Затем FireTargets10101ff0(fresh G.stringBase+fresh M.V.target1cc,M,M,3,+0). Передаётся сама completion entity как activator/caller, не найденный player. Внутри общего FireTargets поддерживаются +/- overrides и target-expression routing; локальные18 primary эти правила не изменяют. Complete.Use не удаляет себя, не ставит solved latch и не проверяет исходный useType3.

Регистрация100e6598..100e65b5 связывает RegUserMsg("Statue",-1) с102265c8. Предыдущий pinned UI контракт подтверждает, что stateBYTE0 скрывает панель и возвращает доReadString; отправленная eagleSTRING на этом пути не нужна для image смены. Здесь client callbacks заново не REVIEW и отсутствие engine delivery/ресурсов не исключено.

## 0x10074030 — StatuePuzzle_CheckCombination

Ищет первые четыре статуи и completion entity, проверяет целочисленную комбинацию2/1/1/4 и вызывает completion Use.

Native10074030..10074122,243 bytes,no stack args,plain RET; входной ECX не читается. Последовательно10118460(NULL,"statue_eagle"),horse,lion,owl,"statue_puzzle_complete". Все пять поисков выполняются прежде любого NULL guard. Сохраняет найденные object pointers наstack/в callee-saved registers; после следующих callbacks их не ищет повторно и не проверяет lifetime.

Если хотя бы один из пятиNULL — общийreturn без factory/state/player/Use. Иначе последовательно fresh найденный Eagle.pev→10073e50,сразуresult.M100==2; затемHorse→10073eb0,M100==1; затемLion→10073f10,M100==1; затемOwl→10073f70,M100==4. Первое несовпадение прекращает дальнейшие factories. Factory return не проверяется наNULL и RTTI. Каждая позиция читается после своейfactory, а не атомарным snapshot всех четырёх.

Только после всех четырёх совпадений10118460(NULL,"player"). EAX безNULL guard передаётся дважды; ECX=сохранённый completion object, call virtual+e8(player,player,3,+0 floatbits). Это первый найденный player, не игрок, приславший команду; режима single/multiplayer, alive/health или дистанции не проверяет. При отсутствии player concrete Complete.Use разыменуетNULL вsupport, безопасного пропуска здесьнет.

Нет собственного solved latch, cooldown, смены позиций, ожидания sequence, targetname selection или удаленияtrigger. Повторный check при совпадении снова вызываетUse. Не фиксируетEAXкакbooleanresult; обычныевыходы могут оставлять разные callback значения. Последующий конкретныйUse отправляетUIclose и FireTargets, но это отдельная supporting граница.


## 0x100742f0 — CStatueEagle_Down

Обрабатывает направление Down для statue_eagle с сохранением исходных разрешённых переходов.

Native100742f0..100743b3,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal1,direction2; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==2: вызов10075330(M,"up_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075330(M,"centre_to_back"), такойжезвук, затемM100=4; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075330 этогоanimal и егоvptr101ba3d8 вfactorysupport10073e50; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x100743c0 — CStatueHorse_Down

Обрабатывает направление Down для statue_horse с сохранением исходных разрешённых переходов.

Native100743c0..10074483,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal2,direction2; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==2: вызов100753b0(M,"up_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100753b0(M,"centre_to_back"), такойжезвук, затемM100=4; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100753b0 этогоanimal и егоvptr101ba620 вfactorysupport10073eb0; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074490 — CStatueLion_Down

Обрабатывает направление Down для statue_lion с сохранением исходных разрешённых переходов.

Native10074490..10074553,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal3,direction2; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==2: вызов10075430(M,"up_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075430(M,"centre_to_back"), такойжезвук, затемM100=4; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075430 этогоanimal и егоvptr101ba4fc вfactorysupport10073f10; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074560 — CStatueOwl_Down

Обрабатывает направление Down для statue_owl с сохранением исходных разрешённых переходов.

Native10074560..10074623,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal4,direction2; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==2: вызов100754b0(M,"up_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100754b0(M,"centre_to_back"), такойжезвук, затемM100=4; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100754b0 этогоanimal и егоvptr101ba2b4 вfactorysupport10073f70; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074630 — CStatueEagle_Left

Обрабатывает направление Left для statue_eagle с сохранением исходных разрешённых переходов.

Native10074630..100746f2,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal1,direction3; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==3: вызов10075330(M,"right_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075330(M,"centre_to_left"), такойжезвук, затемM100=1; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075330 этогоanimal и егоvptr101ba3d8 вfactorysupport10073e50; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074700 — CStatueHorse_Left

Обрабатывает направление Left для statue_horse с сохранением исходных разрешённых переходов.

Native10074700..100747c2,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal2,direction3; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==3: вызов100753b0(M,"right_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100753b0(M,"centre_to_left"), такойжезвук, затемM100=1; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100753b0 этогоanimal и егоvptr101ba620 вfactorysupport10073eb0; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x100747d0 — CStatueLion_Left

Обрабатывает направление Left для statue_lion с сохранением исходных разрешённых переходов.

Native100747d0..10074892,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal3,direction3; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==3: вызов10075430(M,"right_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075430(M,"centre_to_left"), такойжезвук, затемM100=1; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075430 этогоanimal и егоvptr101ba4fc вfactorysupport10073f10; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x100748a0 — CStatueOwl_Left

Обрабатывает направление Left для statue_owl с сохранением исходных разрешённых переходов.

Native100748a0..10074962,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal4,direction3; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==3: вызов100754b0(M,"right_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100754b0(M,"centre_to_left"), такойжезвук, затемM100=1; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100754b0 этогоanimal и егоvptr101ba2b4 вfactorysupport10073f70; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074970 — CStatueEagle_Right

Обрабатывает направление Right для statue_eagle с сохранением исходных разрешённых переходов.

Native10074970..10074a33,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal1,direction1; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[2, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==1: вызов10075330(M,"left_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075330(M,"centre_to_right"), такойжезвук, затемM100=3; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[2, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075330 этогоanimal и егоvptr101ba3d8 вfactorysupport10073e50; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074a40 — CStatueHorse_Right

Обрабатывает направление Right для statue_horse с сохранением исходных разрешённых переходов.

Native10074a40..10074b03,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal2,direction1; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[2, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==1: вызов100753b0(M,"left_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100753b0(M,"centre_to_right"), такойжезвук, затемM100=3; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[2, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100753b0 этогоanimal и егоvptr101ba620 вfactorysupport10073eb0; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074b10 — CStatueLion_Right

Обрабатывает направление Right для statue_lion с сохранением исходных разрешённых переходов.

Native10074b10..10074bd3,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal3,direction1; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[2, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==1: вызов10075430(M,"left_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075430(M,"centre_to_right"), такойжезвук, затемM100=3; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[2, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075430 этогоanimal и егоvptr101ba4fc вfactorysupport10073f10; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074be0 — CStatueOwl_Right

Обрабатывает направление Right для statue_owl с сохранением исходных разрешённых переходов.

Native10074be0..10074ca3,196 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal4,direction1; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[2, 3, 4], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==1: вызов100754b0(M,"left_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100754b0(M,"centre_to_right"), такойжезвук, затемM100=3; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[2, 3, 4], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100754b0 этогоanimal и егоvptr101ba2b4 вfactorysupport10073f70; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074cb0 — CStatueEagle_Up

Обрабатывает направление Up для statue_eagle с сохранением исходных разрешённых переходов.

Native10074cb0..10074d72,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal1,direction0; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 3], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==4: вызов10075330(M,"back_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075330(M,"centre_to_up"), такойжезвук, затемM100=2; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 3], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075330 этогоanimal и егоvptr101ba3d8 вfactorysupport10073e50; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074d80 — CStatueHorse_Up

Обрабатывает направление Up для statue_horse с сохранением исходных разрешённых переходов.

Native10074d80..10074e42,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal2,direction0; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 3], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==4: вызов100753b0(M,"back_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100753b0(M,"centre_to_up"), такойжезвук, затемM100=2; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 3], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100753b0 этогоanimal и егоvptr101ba620 вfactorysupport10073eb0; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074e50 — CStatueLion_Up

Обрабатывает направление Up для statue_lion с сохранением исходных разрешённых переходов.

Native10074e50..10074f12,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal3,direction0; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 3], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==4: вызов10075430(M,"back_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов10075430(M,"centre_to_up"), такойжезвук, затемM100=2; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 3], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper10075430 этогоanimal и егоvptr101ba4fc вfactorysupport10073f10; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x10074f20 — CStatueOwl_Up

Обрабатывает направление Up для statue_owl с сохранением исходных разрешённых переходов.

Native10074f20..10074fe2,195 bytes,thiscall ECX=M,no stack args. Прямой вызов изdispatcher100e8eb0 для animal4,direction0; это неvirtualUse. Читает DWORD M100 один раз доhelpercallbacks. Если значение равно одному из[1, 2, 3], POP ESI;plainRET, безанимации/звука/check.

Если исходное M100==4: вызов100754b0(M,"back_to_centre"), затем100fc9f0(fresh V.edict,4,"statue_puzzle/statue_move.wav",1.0,float32 0.8,0,100), затемM100=0. ПослеPOP ESI выполняется E9 tail-jump10074030, не отдельныйCALL+RET. ЗначениеM100 не перечитывается длявыбораветки послеcallbacks.

Если исходное M100==0: вызов100754b0(M,"centre_to_up"), такойжезвук, затемM100=2; POP ESI;E9→10074030. Если M100 другое и не входитвзапрещённые[1, 2, 3], сразуtail-jumpcheck безsequence/sound/store. Этотdefault включаетотрицательныеDWORD и значения>4.

Ветви используют именноsequencehelper100754b0 этогоanimal и егоvptr101ba2b4 вfactorysupport10073f70; не подменять соседнимклассом из-за одинаковойформы. Name lookup failure, missingmodel, engine sound failure не запрещают последующуюпозицию/check. Нетmaster/player/distancegate, cooldown, проверкиM.fSequenceFinishedf8 илизавершенияанимации. ИзменениеM100послеsound намеренно перезаписывает возможнуюreentrantmutation.

Состояние иsequence — разныеполя: M100 целочисленнаяпозиция, V12c indexsequence, V134 floatframe. Handler сам не пишетorigin/angles/velocity/targets/UI. Конкретный визуальныйповорот зависитотmodelsequence, частотыframeadvance иrendering; восстановление этихресурсов/карт не заявлено. Всеnativeветки этогоадреса проверены отдельно, не только поаналогиисдругимanimal.


## 0x100e8eb0 — Player_DispatchStatueDirection

По двум целым селекторам выбирает первую статую нужного вида и один из четырёх обработчиков направления.

Native100e8eb0..100e91d6,807 bytes,дваDWORDstack(direction,animal),RET8 накаждомобычномвыходе. ВходнойECX не читается вообще, несмотря на MOV ECX,playerResult уcaller. Поэтому player object неявным аргументомсемантикиэтоготела неявляется. Нет гарантированногоEAXstatus.

СначалаanimalDWORD из[ebp+c], DEC с32-битнымwrap, unsignedCMP3/JA: принимаются только1..4. Пятьrawjumptables100e91d8/e8/f8,100e9208/18 содержат по4адреса: внешняяanimalтаблица, затемdirectionтаблицакаждоговида. Внутренняя unsignedCMPdirection,3/JA принимает только0..3. Остальныезначения, включаяnegative,return безlookup. Jump tables лежатзаnativeкодом и отдельно закрепленыbytes.

Animal1=statue_eagle/10073e50;2=statue_horse/10073eb0;3=statue_lion/10073f10;4=statue_owl/10073f70. Каждыйиз16arms отдельно вызывает10118460(NULL,classname). ПриNULL простоreturn; иначеpev→соответствующаяfactory,безNULL/RTTIguard еёрезультата; MOV ECX,EAX;обычныйCALLhandler;RET8. Direction0=Up,1=Right,2=Down,3=Left. Этонеtail-jumpdispatcher; tail-jumps находятсявсамихdirectionhandlers кобщемуcheck.

Не проверяетинициатора,master,alive/health,UIstate,range,animationtimer илиgamemode. Не создаётстатуюеслиclassnameпоискNULL. Работаетспервымнайденнымобъектом; выборнепривязанкнедавнемуtrigger_statueuse. Все16arms и ихразличающиесяfactories/handlersпрочитаныиvalidated, а невыведеныизодногоcase.

Bounded caller1001cb87..1001cbdd вClientCommand10018d60 сравнивает exact"movestatue" через1000aba0, затемCmd_Argv(2)→atoi animal иCmd_Argv(1)→atoi direction. Arg animal сохраняетсянаstack междувызовами; затем100125e0(EBX)playerfactory иMOVECX,EAX,приэтом дваранееpushedселекторaостаютсяаргументами100e8eb0. RET8ихснимает. CRT atoi conversion, включая overflow, независимо здесь не восстановлена. ВэтойветкенетCmd_Argc илиfinite/rangecheck помимоdispatcher. ОстальнаяветвистаяClientCommand непровереназдесьполностью, поэтомуglobalaccessgates неотрицаются.

## Проверки и незакрытые границы

capture.py повторяет native/source capture, raw PE таблицы, RTTI, descriptors, литералы и API, aligned E8/E9 scan и ограниченный exact LE32/lexical поиск. verify.py независимо строит PE map через struct и проверяет каждый конкретный handler, оба перехода, запреты/default, callee cleanup, dispatcher mapping, состояние descriptor и callback order. Initial pending blocks сохранены для повторения после центральной интеграции.

Закрыты18 локальных тел. Анимационные helpers, factories и completionUse здесь только supports, не дополнительные REVIEW. Нет заявления о полном восстановлении всех статуй, моделей, client buttons, карты или всех callers ClientCommand. Старые hash-pinned документы сохранены; новыйпакет добавляет навигацию и границы. Игровыеисходники иресурсы не менялись, исполняемыеигровыемодули не запускались.
