# Клиентские сообщения сцен: ModelAttach и HeadShield

Пакет закрывает три ранее не сохранённых тела client.dll: 100b32a0, 10090860, 1008bc10. Оригинальный SHA-256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`. REA/Ghidra 12.1.4 использован через имеющийся tools/rea_ghidra.py с отдельным скрытым процессом анализа; цель не исполнялась. Исходные DLL и модели только читались. Сохранены Evidence и точные C; инструкции проверены по независимой PE-разметке.

Это дополнение к server-trigger-camera, client-camera-attach и client-camera-view. Старый analysis/network/usermessage-registry.json содержал ноль client references для этих двух сообщений; это было ограничением сохранённого C-корпуса, а не доказательством отсутствия клиента. Исторический реестр не переписан; подтверждённые hook/consumer связи находятся здесь и в новых REVIEW.

# Навигация и формат сообщений

| Сообщение | Регистрация | Handler | Payload клиента |
|---|---|---|---|
| ModelAttach | блок 100b3033..100b3043 | 100b32a0 | signed LONG entity + unsigned BYTE attachment |
| HeadShield | 1008bc10 | 10090860 | unsigned BYTE action, unsigned BYTE type, STRING path, unsigned BYTE variant |
| DualWield | 1008bc10 | 10090780 | в этом пакете не разобран |
| DualAnim | 1008bc10 | 10090670 | в этом пакете не разобран |
| DualFlash | 1008bc10 | 10090740 | в этом пакете не разобран |

Клиентский engine API 101b2608 подтверждён Initialize1001d5a0 (копирует 101 DWORD); slot18/101b2650=HookUserMsg, slot22/101b2660=PlaySoundByName, slot51/101b26d4=GetLocalPlayer, slot54/101b26e0=GetClientTime (float/ST0). Studio API 105457b0 подтверждён HUD_GetStudioModelInterface10053820: version1, копирование 43 DWORD; slot3/105457bc=Mod_ForName, slot4/105457c0=Mod_Extradata. Одни совпадающие имена API не использовались как доказательство адресов.

## 0x100b32a0 — MsgFunc_ModelAttach_DecodeEntityAndAttachment

Обработчик ModelAttach, cdecl(name,size,buffer), 44 байта, plain RET/EAX=1. Инициализирует общий reader(buffer,size), затем ReadLong100809b0 → DWORD101905e0 и ReadByte100808b0 → DWORD101905e4. Не проверяет длину, bad-read, диапазон индекса, существование entity или attachment, не очищает старый cache точки и не вызывает SetView/GetEntityByIndex.

Hook100b3033 передаёт callback100b32a0 и literal1015a5d8="ModelAttach" в HookUserMsg. PE содержит начальные значения обеих globals -1. Первый результат signed int32, второй zero-extended byte 0..255; ошибочный ReadByte даёт -1. Не заменять byte на signed char: wire255 становится255.

Reader: Init сбрасывает cursor/bad, сохраняет buffer/size. ReadLong при cursor+4>size пишет bad=1, возвращает -1 БЕЗ продвижения; иначе собирает четыре LE байта. ReadByte аналогично при недостатке возвращает -1 без продвижения, но не запрещает чтение после уже выставленного bad. Поэтому серверный сброс из UTIL_SetView10117180 (SHORT -1, BYTE -1, ровно ff ff ff) даёт entity=-1, attachment=255, cursor=1, bad=1. Это НЕ корректный пятибайтовый reset, но entity=-1 отключает обычную ветку привязки. Обычная отправка CTriggerCamera10113b60 использует LONG IndexOfEdict, BYTE attachment — пять байт, совпадающих с клиентским форматом.

Native consumers уточняют смысл. В mouse path1007b580 при обоих globals !=-1 выполняется ранний выход. В refdef100af790 участок100b0dad..100b0de7 при обоих !=-1 копирует точку10550f00..08 в output origin; при -1 идёт обычная ветка view attachment. Studio1008cee0 участок1008d711..1008d74f требует entity>-1, attachment>-1 и entity==DWORD[currentEntity+2e4]. Затем индексирует vector CURRENT ENTITY + b60 + 12*ENTITY VALUE, а не 12*attachment: LEA EAX,[EAX+EAX*2], scale4. Attachment global используется здесь только как gate. Копирует результат в10550f00..08. Нет локальной проверки числа attachments. Этот дефект/особенность не исправлялся; lifetime, допустимые индексы и визуальный исход требуют отдельной проверки.

Разные gates нельзя унифицировать: entity=-2, attachment=0 блокирует mouse и включает cached-origin path (оба !=-1), но studio не обновляет точку (entity<=-1). Это статическое следствие сравнений, не наблюдавшийся crash. Server SHORT-reset безопасно переводит первый global именно в -1, хотя parser остаётся bad. Нет обещания, что arbitrary malformed message эквивалентен штатному сбросу.

## 0x1008bc10 — Client_RegisterHeadShieldAndDualMessages

Регистрирует четыре callbacks в порядке HeadShield→10090860, DualWield→10090780, DualAnim→10090670, DualFlash→10090740. 68 байт, четыре engine HookUserMsg через101b2650; после них ADD ESP,20h и RET.

Вся функция состоит из регистраций; собственное состояние моделей/таймеров не сбрасывает. Ghidra пишет void, native после последнего вызова EAX не меняет; результат последнего HookUserMsg не следует автоматически считать успехом=1. Другие три callbacks — отдельная очередь, здесь их payload не объявляется разобранным.

## 0x10090860 — MsgFunc_HeadShield_DecodeModelOverlayTransition

Разбирает action/type/path/variant и задаёт состояние модельного эффекта от первого лица, время старта и deadline из MDL-анимации. Cdecl(name,size,buffer), native диапазон 10090860..10090c16, 950 байт; EAX=1 во всех обычных возвращающихся ветвях. Здесь нет отрисовки или универсального camera-control выключателя.

До InitReader пишет105457ac=0. Затем строго ReadByte→action(ESI), ReadByte→type global105458b0, ReadString10080a60→pointer1018a3f0, ReadByte→variant global105457ac. Name не используется, bad flag не проверяется. ReadString возвращает общий scratch105440c8, не выделенную копию; pointer остаётся заимствованным и может измениться при следующем строковом сообщении. Пустая строка имеет ненулевой pointer. Максимум2047 символов, truncation не дочитывает остаток; 0xff sign-extended ReadChar завершает строку, как и NUL. Отсутствующий входной NUL при исчерпании size сам ReadString ошибкой не помечает; последующий ReadByte может её поставить.

Сразу после чтения, до выбора action, type==6 и path pointer!=NULL вызывает Mod_ForName(path,1), Mod_Extradata и сохраняет header в EDI; копирует DWORD1018a3f4→1055065c. Проверка не эквивалентна path[0]!=0, так что пустая строка тоже передаётся загрузчику. Для других типов EDI получает сохранённое входное ECX из stack slot[ebp-4]; ABI cdecl не обещает там MDL-header. Не называть эту ветку безопасным NULL fallback. Даже action2 или неизвестный action при type6 сначала выполняет загрузку.

Action1: 1054586c=2; GetClientTime→float10550654, 10550624=(type==7?0:1). Далее выбирает/загружает model header по таблице ниже, затем deadline105458b8 = float(now + float32(float32(numframes(sequence1))/fps(sequence1))). Sequence base=header+DWORD[header+a8], strideb0; numframes берётся base+e8, fps base+d0, то есть запись №1, не №0. Деление SSE single, последующее сложение с GetClientTime в x87, конечная запись float32. Формула использует frames, не frames-1. GetClientTime вызывается дважды: start и deadline получают разные отсчёты.

Action0: если type!=7, устанавливает1054586c=3, GetClientTime→10550654,10550624=2. При type7 эти ТРИ записи пропускает, сохраняя прежние state/start/mode. Затем загружает header и вычисляет deadline по sequence2: numframes base+198, fps base+180. Никакого clamp, проверки count>=3, fps!=0 или NULL header здесь нет. Action0 для type2 не воспроизводит dead_arm sound.

Action2: 1054586c=0, GetClientTime→10550654,10550624=(type==2?2:0), return1. Deadline105458b8 сохраняется; модели стандартных типов в этой ветке не загружаются (исключение предварительная type6 загрузка). Любой action кроме0/1/2 после common decode/preload возвращает1 без state/deadline-ветвей. Это не преобразование произвольного ненулевого action в true.

Для action0/1 используются type0/1/2/5/6/7/10. Иные type не выбирают header, но всё равно достигают разыменования EDI, полученного из входного ECX; guard отсутствует. Ошибочные размеры/тип, отсутствие модели и исключения движка здесь не запускались. Не выдавать нормальный RET1 за доказательство успешного декодирования.

# Выбор модели и проверенные исходные MDL

Mod_ForName всегда получает второй аргумент1 (SDK crash_if_missing), затем Mod_Extradata. Для type6 используется path из wire; для type10 variant!=0 выбирает simon. Type2 выбирает doctor по runtime DWORD105431dc!=0. Только action1/type2 вызывает helper1007d310 и при его нулевом результате PlaySoundByName("weapons/dead_arm.wav",1.0). Helper экспортируется как CL_IsThirdPerson; тело возвращает1 при105436fc!=0 либо105593b8!=0 и105593bc==GetLocalPlayer()->index (NULL guard последнего нет), иначе0. Точные владельцы этих globals отдельно от проверки данного callsite.

| type | Модель | Seq1 frames/fps | Seq2 frames/fps |
|---|---|---|---|
| 0 | models/nv_goggles.mdl | draw,20/40 | holster,20/40 |
| 1 | models/items/tv_frame.mdl | idle,2/30 | idle,2/30 |
| 2, flag=0 | models/weapons/v_death.mdl | death1,70/30 | idle2,1/30 |
| 2, flag!=0 | models/weapons/v_death_doctor.mdl | death1,70/30 | idle2,1/30 |
| 5 | models/props/blandat/v_telescope.mdl | loose file не найден по этому пути | архивный/search-path lookup не проверен |
| 6 | path из сообщения | зависит от модели | зависит от модели |
| 7 | models/bookmenu.mdl | p1p2idle,31/30 | p1p2top3p4,31/30 |
| 10, variant=0 | models/weapons/v_gasmask.mdl | mask_on,25/30 | mask_off,25/30 |
| 10, variant!=0 | models/weapons/v_gasmask_simon.mdl | mask_on,25/30 | mask_off,25/30 |

Семь доступных MDL прочитаны как IDST version10; SHA и bytes двух sequence descriptors сохранены. Отсутствие одного loose file не объявляется отсутствием ресурса во всех архивах и путях движка. Длительности выводятся из конкретных файлов, не из имён анимаций: например tv_frame даёт около0.0667с, goggles0.5с. Реальное визуальное проигрывание и применение deadline остаются у последующих consumers.

# Связь с серверными сценами

Server CTriggerCamera флаг100 при входе отправляет HeadShield(1,1,"",0), при выходе (0,0,"",0), а не (0,1,"",0). Клиент поэтому открывает tv_frame по sequence1, а завершение обрабатывает через nv_goggles sequence2. Нельзя автоматически исправить несогласованный type на1: это поведение исследуемой версии. Это вывод по callsites, не свидетельство, что на экране гарантированно видна конкретная модель; renderer/state consumers могут дополнительно влиять.

ModelAttach attach в10114482..101144b8 отправляет LONG index + BYTE attachment только выбранному hPlayer, в то время как view циклы затрагивают всех. UTIL_SetView10117180 отправляет трёхбайтовый reset(-1,-1) перед SetView. Встроенный parser native body100809b0 и точные API WriteShort/WriteLong/WriteByte подтверждают различие; имена сообщения и комментарии C для этого недостаточны.

# Проверка и следующая очередь

verify.py проверяет полные три тела, привязку REA Evidence к новому C, две таблицы API, 15 native ranges, обе initial globals, все branch/call targets primary, семантические checkpoints, string/model constants, семь MDL headers/descriptors, server sender blocks и all canonical references. Неполные consumer slices специально не считаются полным повторным разбором их больших функций.

Осталось: полные DualWield/DualAnim/DualFlash callbacks; отрисовка/обновление HeadShield state и deadline105458b8; runtime lifetime заимствованного ReadString pointer; модельные attachment bounds и сравнение c original runtime; loose/packed telescope resource resolution. ReadLong100809b0 и CL_IsThirdPerson1007d310 разобраны здесь как native support, но без новых C-карточек в процент не включены. Процент анализа сохранённого корпуса не равен проценту восстановленных собираемых исходников.
