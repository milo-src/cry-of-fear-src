# CItemPadlock: кольца, проверка, отмена и завершение

Pass105. Оригинальный server hl.dll, SHA-256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Одиннадцать новых локальных тел проверены по сохранённому REA/Ghidra C и полным native диапазонам; отдельно закреплены caller windows, PE exports, RTTI, jump tables и save descriptors. Статический анализ, без запуска игры и изменения игровых файлов. L — CItemPadlock private data, V=L.pev, P — private data игрока. Смещения в hex, числовые углы и секунды в decimal.

Существующий вход Use100b6520 и GetState100b6230 описаны в analysis/server-password-note/contract.md и не засчитываются снова. Use получает код из P+235c/2360/2364/2368, преобразует его в V.fuser1..4, сбрасывает V.iuser1..4 и bone controllers, назначает P+2350=m_pPadlock, отключает управление, скрывает HUD и переключает камеру. Код и положения колец — разные поля. Числа кода генерируются в Player Spawn; этот producer уже установлен pass103.

Native vtable101a7318 с RTTI .?AVCItemPadlock@@: +4=10017110 scheduler, +8=1000e1f0 wrapper, +2c=Spawn100b6460, +30=Precache100b6250, +34=base delay KeyValue101023c0, +38/+3c=CBaseAnimating Save1000eaa0/Restore1000ea60, +40=1001e650, +5c=GetState100b6230, +dc=100176f0, +e8=Use100b6520. Нет отдельного CItemPadlock save table в этих виртуальных слотах: код/углы/body находятся в entvars, animation fields ec..fc в CBaseAnimating, callback78 в CBaseEntity. P+2350 имеет descriptor m_pPadlock, FIELD_EHANDLE4. Это подтверждает конкретные binding/поля; корректность полного save roundtrip не проверялась исполнением.

ClientCommand10018d60, native window1001c8e5..1001c9d2: padlockrotate получает P через100125e0, затем atoi(Cmd_Argv(1)), проверяет serial handle P+2350, получает private, вызывает factory10018740(private.pev) и Rotate при ECX=L. padlockcancel проходит аналогичные gates без аргумента, затем вызывает100b5ea0. Нет местной проверки argc, дистанции, класса private, владения замком или body. serial-valid edict с NULL private остаётся опасным до чтения [EAX+4]. Factory повторно использует существующий private без проверки класса. Это два подтверждённых фрагмента dispatcher, не полный ClientCommand.

## 0x10018740 — CItemPadlock_GetOrCreatePrivateData

Cdecl(entvars* V), plain RET, полный EAX=private. При V=NULL вызывает CreateEntity и преобразует ненулевой edict в V=edict+80. Затем V.edict+20c → private через edict+7c; существующий private возвращает без проверки vtable/класса.

При отсутствии private вызывает PvAllocEntPrivateData(edict,100h). Успех записывает только vtable101a7318 и object.pev=V; не вызывает Spawn и не инициализирует код/углы/animation fields. CreateEntityNULL оставляет V=NULL перед чтением V+20c; allocatorNULL приводит к XOR EAX,EAX и записи V по адресу4. Ghidra iRam00000004 — не безопасный игровой global и не корректный обработчик нехватки памяти.

## 0x100b66f0 — item_padlock_ExportFactoryThunk

Публичный export item_padlock подтверждён PE name/ordinal/function tables. Тело — пятибайтовый JMP10018740, сохраняющий cdecl аргумент и EAX factory.

Развёрнутое псевдо-C не добавляет отдельной реализации allocation или Spawn. Экспорт учитывается как самостоятельный сохранённый файл/адрес, но не как новая игровая механика.

## 0x100b6250 — CItemPadlock_PrecacheModelAndSounds

Plain RET, тело не читает this. Последовательно SafePrecacheModel10116990("models/items/padlock.mdl"), SafePrecacheSound10116a30("items/padl_turn.wav"), затем тот же sound helper для "items/padl_unlock.wav".

Не устанавливает модель, не проигрывает звук и не проверяет результат helpers. Политика safe precache и движковые resource handles — уже отдельные dependency contracts; наличие этого тела не является аудиопроверкой.

## 0x100b6460 — CItemPadlock_SpawnResetRings

Thiscall L, plain RET. Вызывает virtual Precache+30, SetModel(V.edict,"models/items/padlock.mdl"), затем UTIL_SetOrigin10119fe0(L,&V.origin). Аргументы SetOrigin восстановлены по native push, в C они отсутствуют.

При ECX=L вызывает SetBoneController1000eb70 для индексов0,1,2,3 с float0; все четыре ST0 результата отбрасываются FSTP. Затем пишет V.iuser4/3/2/1=0 в этом порядке, перечитывая L.pev между записями. В конце SetSequenceByName100b63e0(L,"idle").

Не задаёт собственные solid/movetype/size, не меняет V.body, V.fuser1..4, P.m_pPadlock или scheduled callback. Поэтому Spawn нельзя описывать как полную очистку состояния замка. Начальные code fusers для обычного взаимодействия задаёт Use, а не этот метод.

## 0x1001e650 — CItemPadlock_ObjectCapsDiscardMoveWithResult

Thiscall object, plain RET, EAX=0. Если object+14 (m_pMoveWith) ненулевой, вызывает parent.virtual40 при ECX=parent; затем безусловно обнуляет EAX. Подтверждена привязка CItemPadlock.v40, но тело может разделяться с другими классами.

Не наследует результат parent и не добавляет FCAP_IMPULSE_USE. Вызов parent сохраняет возможный побочный эффект; простое return0 не всегда эквивалентно. serial/type/recursion не проверяются. Это отдельный адрес от аналогичного1001e630 в pass104, а не дублированная карточка того же адреса.

## 0x100b63e0 — CItemPadlock_SetSequenceByName

Thiscall L, const char* name, RET4. Вызывает CBaseAnimating_LookupSequence1000e9b0(L,name). Если signed result>=0, сбрасывает V.frame+134 в0 только при другом индексе sequence либо L.m_fSequenceLoops+fc==0. Затем V.sequence+12c=result и ResetSequenceInfo1000e9e0(L), даже когда frame был сохранён.

ResetSequenceInfo обновляет frame rate/ground speed, looping, animtime, framerate=1, finished=0 и last-event time; его точный контракт закреплён в analysis/server-animation-state/contract.md. Повторная установка того же looping sequence не сбрасывает frame, но всё равно обновляет эти параметры. Локальная функция не выполняет StudioFrameAdvance и не ждёт окончания анимации.

При result<=-1 вызывает AlertMessage(type2,"%s has no sequence named:%f\n",STRING(V.classname),name), затем пишет V.sequence=0. В литерале действительно %f, а передаётся 32-битный pointer name; native не превращает его в double. Не исправлять диагностический формат при описании оригинала и не считать получившийся текст надёжным именем. Ошибочная ветка не вызывает ResetSequenceInfo и не очищает frame. Поведение NULL model и comparator LookupSequence относится к предыдущему разбору helper.

## 0x100b61b0 — CItemPadlock_DigitToRingAngle

Cdecl(int digit), plain RET, полный EAX=int angle. После unsigned(digit-1)<=8 использует jump table100b6200. Результат:

| digit | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | любое другое |
|---|---|---|---|---|---|---|---|---|---|---|
| angle | 0 | 320 | 280 | 240 | 200 | 160 | 120 | 80 | 40 | 0 |

Девять позиций, не десять. Default0 применяется также к нулю, отрицательным и большим значениям; это не modulo9 и не clamp. Не читает this, состояние модели или значение controller.

## 0x100b6280 — CItemPadlock_RotateRingAndCheck

Thiscall L, int ring, RET4. unsigned(ring-1)<=3 выбирает четыре ветви по jump table100b63c8. ring1/2/3/4 соответствует V.iuser1/2/3/4 и controller0/1/2/3. Выбранный DWORD увеличивается на40; если итог signed>=360, заменяется0. Затем signed int преобразуется CVTDQ2PS в float и передаётся SetBoneController при ECX=L; ST0 результата отбрасывается.

Это не общий modulo360: отрицательные значения не нормализуются, машинное ADD может переполниться до signed-negative. В нормальном состоянии положения идут0,40,80,...320,0. Связь с DigitToRingAngle даёт видимую последовательность цифр1,9,8,...2,1, если модель соответствует этой таблице; действительное изображение модели здесь не проверялось.

После любой ветки, включая ring вне1..4, вызывает L.Check100b5f60. Затем безусловно передаёт EmitSound100fc9f0(V.edict,channel4,"items/padl_turn.wav",volume1.0,attenuation0.8,flags0,pitch100). Проверка идёт ДО звука поворота: при успехе сначала запускается звук открытия, затем поворота. Нет cooldown, проверки V.body/состояния использования, отрицательного направления или запрета invalid ring. Неверный ring не меняет controller, но всё ещё проверяет комбинацию и даёт turn sound.

## 0x100b5f60 — CItemPadlock_CheckCombination

Экспортированное оригинальное имя ?Check@CItemPadlock@@QAEXXZ. Thiscall L, plain RET. Сохраняет V=L.pev в ESI и последовательно сравнивает V.iuser1..4 с DigitToRingAngle(CVTTSS2SI(V.fuser1..4)). При первом несовпадении выход, более поздние цифры не читаются. CVTT обрезает дробную часть к нулю; отдельной проверки диапазона, NaN или Infinity нет. При masked invalid conversion получается x86 indefinite int, который попадает в default0 преобразователя; режим исключений SSE здесь не задаётся.

При четырёх совпадениях: EmitSound(V.edict,channel2,"items/padl_unlock.wav",1.0,0.8,0,100); SetSequenceByName(L,"open"); V.body=1. Затем FindEntityByClassname10118460(NULL,"player") выбирает первый найденный player P0. Важное отличие от Use: инициатор/owner не сохранён и не используется. Если P0 существует, GetPlayer(P0.pev) -> HandleSet(P+2350,NULL), затем ScreenFade(P0,black,2.0,10.0,255,flags5).

Независимо от наличия player вызывает L.virtual8(2.0f), затем записывает L.m_pfnThink+78=Finished100b60b0. В этой vtable +8=1000e1f0 -> +4=10017110(delay,0): обычная ветка ставит nextthink=current time+2 либо ltime+2 при movetype7, а parent/children/flag20 ветка использует общий scheduler. Назначение callback идёт ПОСЛЕ запроса расписания. Это задержка2s, не ожидание флага окончания open animation; точный момент вызова зависит от host scheduling.

Нет проверки body==0/уже решён, actor ownership или P0=NULL как причины отменить успех. Если player отсутствует, L всё равно получает body1 и Finished callback. Не очищает fusers/iusers, не удаляет L и не посылает Padlock0 сразу. Повторный непосредственный вызов при совпадении может снова проиграть звук/поставить расписание. Handle очищается у первого player; в мультиплеере это не обязательно тот, кто передал padlockrotate.

## 0x100b60b0 — CItemPadlock_Finished

Экспортированное оригинальное имя ?Finished@CItemPadlock@@QAEXXZ. Thiscall L, plain RET. Заново ищет первый entity classname player; отсутствие player — немедленный выход без FireTargets/UI/control. Найденный игрок может отличаться от найденного ранее в Check.

Порядок успешной ветки: FireTargets10101ff0(STRING(V.target),activator=L,caller=L,useType3,value0.0); SetView10117180(P0.edict,P0.edict); ScreenFade(P0,black,0.5,0.1,255,flags0); EnableControl(GetPlayer(P0.pev),1); clear bit8 в P.hideHUD+2500; clear bit80h в P.pev.flags+1a8; MessageBegin(MSG_ONE1,Padlock,0,P0.edict), BYTE0, MessageEnd.

FireTargets вызывается непосредственно, а не через CBaseDelay.SUB_UseTargets: наличие inherited delay/killtarget полей не доказывает применение задержки или killtarget в этой ветке. Объект-активатор цели — L, не P0. GetPlayer вызывается повторно на разных шагах, без локальных NULL guards после каждого вызова. EnableControl убирает FL_FROZEN1000h; отдельный ANDffffff7f убирает FL_NOTARGET80h. Эти два флага не смешивать.

Не очищает m_pPadlock здесь (он очищался в Check), не сбрасывает callback78/nextthink/body/code, не удаляет L и не возвращает success flag. Повторный непосредственный вызов может повторить target/UI. Engine Think dispatch и жизненный цикл по целям остаются внешними: вызов FireTargets не является доказательством удаления замка или отсутствия callback side effects.

## 0x100b5ea0 — CItemPadlock_CancelFirstPlayerInteraction

Plain RET; хотя команда вызывает при ECX=L, полное тело не читает L и не использует initiator. Находит первый entity classname player. Если отсутствует — выход. Иначе очищает handle GetPlayer(P0.pev)+2350, вызывает SetView(P0.edict,P0.edict), EnableControl(GetPlayer(P0.pev),1), clear hideHUD bit8, clear FL_NOTARGET80h, затем MSG_ONE Padlock BYTE0.

MessageEnd выполнен tail JMP [10223004]; предупреждение Ghidra о неразобранном jumptable по100b5f42 здесь не является настоящей таблицей переходов. Старые значения HUD/flags не восстанавливаются целиком: только снимаются конкретные биты. При отсутствии доказанного P0==инициатор не переносить результат на того, кто отправил команду.

Нет FireTargets, звука, ScreenFade, reset колец/body/sequence, отмены scheduled Finished или очистки callback L. Отмена интерфейса не является откатом уже поставленного Check расписания. Действительная достижимость такой отмены после успеха зависит от handle и командной цепочки; локально Cancel сам этого не проверяет.

## Следующие связи и границы

Закрыты11 локальных тел, оба command windows, таблица digit-angle и привязка scheduler/Save/Restore. Не повторять их в очереди как неизвестные. Остались native client Padlock decoder/кнопки, модель padlock.mdl (controller ranges и sequences), движковая отрисовка/звук/Think timing, карта целей и сценарии нескольких игроков; они не проверены runtime. Остальные writers m_pPadlock и save/load на границе успешного Check требуют отдельного аудита. Продолжение соседней цепочки — keypad и его input gates.
