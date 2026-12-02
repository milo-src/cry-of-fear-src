# ViewEntity, проверка удалённого вида и кнопки наблюдателя — PASS212

Оригинальный client.dll SHA256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`. Четыре новых сохранённых C и одно ограниченное уточнение существующего renderer REVIEW. Два REA/Ghidra12.1.4 пакета: predicate/buttons имеют procedure_info; короткие wrapper/decoder имеют полный pseudocode, а границы независимо прочитаны от entry до RET. Отсутствующий procedure_info для этих двух не выдумывается. Target не запускался. Все offsets/адреса hex; время/пороги decimal.

## 0x10072710 — ViewEntity_IsNonlocalIndex

Проверяет, что cached ViewEntity index ненулевой и отличается от индекса локального entity. Это не универсальная проверка spectator, смерти, boat или AttachCam: назначение устанавливает цепочка ViewEntity hook → decoder → HUD+31c0 → global1018d280.

Первый GetLocalPlayer[101b26d4] возвращает NULL → AL0. Иначе при1018d280==0 → AL0. Иначе второй GetLocalPlayer, заново читает global и сравнивает с DWORD[entity+0] (cl_entity.index); равны → AL0, не равны → AL1. Второй pointer без NULL guard. Возврат plain RET, гарантирован лишь младший byte AL; C undefined4/return1 не означает нормализацию всех32 bits EAX. Нельзя оптимизировать два API calls в один и приписывать результату проверку валидности cached index.

Индексы−1/255 не имеют особой ветви. При обычном положительном local index ошибочный SHORT−1 даст true, поскольку decoder сохраняет−1. Никакого GetEntityByIndex, serial/lifetime validation, диапазона maxClients или health query в predicate нет. Вызовы renderer используют TEST AL, а не TEST EAX. Native reset1006e12d в HUD video init очищает this+31c0; остальные reset/input paths и связь engine camera остаются отдельными зависимостями.

## 0x1006ec90 — MsgFunc_ViewEntity

Зарегистрированный обработчик ViewEntity, cdecl(name,size,buffer). Hook1006d1f6..1006d206 передаёт entry1006ec90 и literal1014e970="ViewEntity" в pfnHookUserMsg[101b2650].

Wrapper передаёт four cdecl args (HUD=1018a0c0,name,size,buffer) в10071af0, снимает16 bytes, возвращается plain RET. EAX decoder сохраняется, поэтому обычный результат1; void-сигнатура декомпилятора теряет результат. Нет самостоятельного read/reset, проверки имени, size или entity lookup.

## 0x10071af0 — HUD_DecodeViewEntityIndex

Полный decoder: BeginRead(buffer,size)10080850, ReadShort10080a10, затем DWORD[HUD+31c0]=result, EAX1/plain RET. Для wrapper HUD1018a0c0 это global1018d280, используемый predicate10072710.

Payload — один little-endian signed16, сохраняемый в32 bits с sign extension. Недостаточные/отрицательные size обрабатываются общим reader: возврат−1 и bad flag, cursor не продвигается при недостатке; decoder всё равно перезаписывает cached index этим−1 и возвращает1. Дополнительные bytes игнорируются. Index0 не фильтруется, 255 не превращается в detach, negative не clamp-ится. Name argument не используется. Здесь не вызываются SetView/SetViewAngles/GetEntityByIndex, не очищаются boat/camera pointers и не устанавливается frame freshness. Путь сохраняет индекс для клиентских consumers, а не сам переключает engine camera.

## 0x10076a20 — Observer_HandleButtonMask

Полное тело обработки button mask, thiscall S=ECX, один DWORD stack argument, RET4. В +use caller10079a36 S=1018da88, mask20h. Global105593b8 связан с локальным entity_state.iuser1(+104) через bounded HUD_ProcessPlayerState1004c5e0..1004c628; остальные значения режимов не переименованы по одному совпадению с SDK. Подфункции10077b40,10076860,10077540 остаются отдельными контрактами.

Сначала GetClientTime[101b26e0] сохраняет now как double; local mode=105593b8; local inset=CVTTSS2SI(float[[S+f10]+c]). Cvar pointer читается до ранних выходов и без NULL guard. S+f10 — spec_pip, S+f0c — spec_autodirector: native registration10076ceb..10076d24 связывает имена, default string"1", flags0. Затем нужен UI root101b2600!=NULL, global1018f648==0 и исходный mode!=0. Если pDemoAPI[101b275c]->IsPlayingback(+4)!=0 и IsSpectateOnly[101b2768]==0 — return; playback с IsSpectateOnly!=0 разрешён. Назначение gate1018f648 здесь не выдумывается.

Deadline float[S+1268] расширяется в double: только ordered deadline>now даёт return (COMISD/JA). Равенство и unordered comparison проходят; Ghidra пишет <=, но это не полное описание native NaN пути. При mask&20 вызывает10077b40(S,1), возвращённый EAX заменяет local inset. Затем IsSpectateOnly вызывается снова. Только при его nonzero выполняются следующие две группы, независимо от ранее проверенного playback.

При mask&2 (IN_JUMP) читает текущий global105593b8 и вычисляет requested mode: 1→2,2→4,4→3,3→5,5→6, остальные→2. Без этого bit local mode остаётся сохранённым до helper/API calls значением. Затем при mask&801 (IN_ATTACK или IN_ATTACK2) вызывает10076860(S,(mask>>11)&1): при обоих attack bits параметр1. После возврата заново проверяет global mode==3; если да, при BYTE1018d27c==0 вызывает SetViewAngles(&1055954c), затем всегда1055b5d4=1. После этой attack-группы пишет float0 прямо в spec_autodirector.value, без engine Cvar_Set; вне группы cvar не обнуляется.

После групп всегда10077540(S,localMode,localInset), даже при IsSpectateOnly0 и mask0. Следующий тест читает уже актуальный global mode, не localMode: при mode5 mask8 пишет S+126c=float0.01, затем mask10h пишет−0.01; mask200h пишет S+1270=−12.0, затем mask400h пишет+12.0. При одновременно forward/back итог−0.01; left/right итог+12.0. Если соответствующих bits нет либо mode!=5, старые значения полей сохраняются — здесь нет общего сброса скоростей. Эти поля не названы физической скоростью игрока: дальнейшие consumers отдельно.

На любом принятом пути, в том числе mask0 и без изменения mode, S+1268=float32(now+double0.2). Это одна общая задержка кнопок; ранние returns её не обновляют. Now не перечитывается после helpers. Нет stamina/HP проверки, server command, рывка или engine Move в этом теле. Порядок +use по предыдущему пакету остаётся: boatdisembark/telescopecancel → KeyDown → этот handler; его debounce не предотвращает предыдущие text sends.

## 0x10065ef0 — Studio_DrawMeshesWithMaterialOverrides

Ограниченные соседние блоки100661eb..10066301 завершают разбор раннего distance culling renderfx93/94 после renderfx92 из PASS211. Для renderfx93 (entity+304==5dh) и94 (5eh) проверяется AL10072710==0, camera10542bc0==NULL, GetLocalPlayer!=NULL. Отказ любой проверки пропускает конкретный culling block, а не скрывает модель. Ранние общие viewmodel gates PASS211 остаются прежде них.

Для обоих delta=localPlayer.renderOrigin−currentEntity.renderOrigin (b48/b4c/b50). Boat attachment cache и telescope origin в этих двух блоках не читаются. Нет cl_propdistance или фильтра имени карты: эти условия принадлежат только renderfx92. Vector_Length10094510 → float32 local → COMISS/JA: renderfx93 отсекается при distance>1000, renderfx94 при>600. Equal проходит; unordered не выбирает return при обычном masked FP окружении. Return общий1006783a. Ни дальность600, ни приоритет boat/telescope нельзя распространить на все три renderfx по аналогии.

# Остаток и навигация

[PASS211](../client-boat-view/contract.md) сохраняется как исторический packet; его вопрос о producer1018d280 теперь связан с ViewEntity и HUD+31c0, а renderfx93/94 раскрыты здесь. [Use](../client-use-input/contract.md) теперь имеет полный вызываемый button-mask body. Сохранены предыдущие renderer REVIEW/refs, новые сведения не выдаются за новую реализацию игры.

Открыты: server ViewEntity message producer/size registration и все alias resets; full owner lifecycle HUD/S; helpers10077b40/10076860/10077540, mode application/selection, readers126c/1270; gate1018f648 и BYTE1018d27c; весь studio/refdef порядок, остальные view consumers и runtime parity. Четыре C ранее отсутствовали в сохранённом корпусе, поэтому расширяют корпус/REVIEW, но не уменьшают прежние5132 pending. Остальные непроверенные функции не снимаются с очереди.

Replay: `python analysis/client-view-control/capture.py`, `python analysis/client-view-control/write_notes.py`, `python analysis/client-view-control/verify.py`. Сохранённые REA records и C сверяются, PE отображается независимо, инструкции/ABI/числа проверяются без запуска DLL.
