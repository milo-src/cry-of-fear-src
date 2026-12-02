# PASS114 — baseline и delta callbacks оригинального сервера

Статический разбор исходного `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полностью прочитаны 10 сохранённых C и соответствующие машинные тела; ещё 3 native-only тела связывают регистрации/слоты. Игра не запускалась, реализации и ресурсы не менялись. Это описание DLL-границы, не доказательство сетевой доставки или полного восстановления multiplayer.

Навигация: предыдущая стадия — `analysis/server-fullpack/contract.md` (AddToFullPack, native ENTVARS и entity_state). Здесь `E` — edict, `V=E+80h`, `S` — entity_state, `D` — delta descriptor. Числа адресов/смещений — hex; числовые типы beam в таблице десятичные. `evidence.json` содержит байты PE, имена таблиц, ссылки/хеши C и headers; `verify.py` повторно проверяет диапазоны независимым PE mapper.

### Связь с движком

DLL_FUNCTIONS по `102119f8`: slot40 CreateBaseline→1001db50; 41 RegisterEncoders→1001e940; 42 GetWeaponData→1001e0f0; 45 ConnectionlessPacket→1001db40; 46 GetHullBounds→1001e080; 47 CreateInstancedBaselines→1001dcd0; 49 AllowLagCompensation→10018cc0. Последние два тела — только `RET 0` (без явного return value) и `EAX=1; RET` соответственно. Разрешение lag compensation не доказывает её реализацию в движке.

RegisterEncoders1001e940 делает три последовательных вызова engine API1022314c с literal names: `Entity_Encode`→1001de80, `Custom_Encode`→1001dce0, `Player_Encode`→1001e7e0, затем освобождает 18h stack bytes и возвращается. Здесь нет сброса кэшей индексов. Engine API база10222f48;10223150=GetCurrentPlayer,10223158=DeltaFindField,1022315c=DeltaSetFieldByIndex,10223160=DeltaUnsetFieldByIndex. Названия слотов проверены по eiface.h, адреса callbacks — по самому PE; SDK layout не принимается автоматически за native ABI.

### Осталось разобрать

Engine consumer CreateBaseline и передачу двух inline vectors; полную delta schema/порядок полей и reload lifetime; другие writers/reset кэшей; реальные engine реализации Set/Unset/FindField и GetCurrentPlayer; применение baseline/delta на клиенте, PVS, надёжность доставки, lag compensation. Несовпадение player/entity cache доказано статически, но его последствия зависят от порядка инициализации и схем движка. Stock weapon_data_t не устанавливает native размер элемента. Эти пробелы не закрываются зелёной проверкой байтов.

## 0x1001db50 — CreateBaseline_PartialStateAndInlinePlayerBounds

Создаёт частичное исходное entity_state для игрока или обычного edict. Сначала копирует общие поля, затем ветвится по player!=0. Не очищает S целиком: не записанные поля сохраняют входное значение. В native ABI два player bounds передаются 24 байтами непосредственно на стеке, а не указателями из stock SDK declaration.

Аргументы по EBP: player+08, eindex+0c, S+10, E+14, playermodelindex+18; mins bytes+1c..27, maxs bytes+28..33. Общие копии: origin E88..90→S10..18; angles Ed0..d8→S1c..24; frame E1b4→S30; skin lowWORD E190→S38. Render mode: lowBYTE E1cc zero-extend→S48; renderamt: CVTTSS2SI(E1d0), lowBYTE zero-extend→S4c; rendercolor float E1d4/1d8/1dc→CVTTSS2SI lowBYTE→S50/51/52; renderfx lowBYTE E1e0 zero-extend→S54. Нет saturate/clamp. Это отличается от fullpack, где mode/fx копируются целым DWORD и renderamt целым результатом преобразования. Ветка1001dbe0 использует flags от первоначального cmp1001db53: промежуточные move/SSE conversion не заменяют этот тест.

Player!=0: mins/maxs из inline stack→S7c..90; eindex→colormapS34; playermodelindex→S28; frictionS9c=1.0; movetypeS58=3 (WALK); scaleE1c8→S40; solidWORD S3a=3 (SLIDEBOX); framerateS60=1.0; gravitySa0=1.0 (literal101a1390). Player==0: mins/maxs E15c..170→S7c..90; colormap=0; modelindexE134→S28; movetypeE188→S58; scaleE1c8→S40; solid lowWORD E18c→S3a; framerateE1bc→S60; gravityE19c→Sa0. Nonplayer friction не записывается. Нет записи entityType/number, sequence, effects, animtime, velocity, custom tail или memset. Это перечисление полных stores данного тела, не утверждение, что caller оставляет эти поля неинициализированными.

## 0x1001dce0 — Custom_Encode_BeamFieldSelection

Изменяет маску delta-полей custom entity по `to.rendermode & 0x0f`, затем исключает animtime, если его целочисленная часть совпадает с from. Зарегистрирован literal именем Custom_Encode. Не изменяет сами from/to и не вызывает SetField.

Первый вызов при10222e0c==0 вызывает1001ddc0(D), затем без проверки результата ставит flag=1. Индексы берёт из custom table10211ac8 (stride24h, name32bytes+indexDWORD). Для type0 сохраняет выбор origin/angles, Unset(skin,sequence); type1 Unset(angles[0..2]), остальные перечисленные поля не меняет; type2 Unset(origin[0..2],angles[0..2]), skin/sequence не меняет; type3..15 Unset(origin,angles,skin,sequence). «Не меняет» означает сохранение входной маски движка, не принудительное включение передачи.

Последняя проверка1001dd94/99: CVTTSS2SI(from+5c)==CVTTSS2SI(to+5c), тогда Unset(animtime). Это усечение float к int, не сравнение float и не миллисекундная квантовка из AddToFullPack. Например0.2→0.9 подавляет animtime, а0.9→1.1 нет. Для NaN/out-of-range точное поведение CVTTSS2SI зависит от masked invalid exception; обычный masked результат80000000h также участвует в сравнении. Нет NULL checks, retries lookup или reset flag в этом теле.

## 0x1001ddc0 — Custom_FieldInit_NineIndices

Запрашивает через DeltaFindField девять индексов custom delta schema и сохраняет результаты без проверки; флаг инициализации изменяет вызывающий Custom_Encode, не этот helper.

Пары nameVA→indexVA:10211ac8→10211ae8 origin[0];10211aec→10211b0c origin[1];10211b10→10211b30 origin[2];10211b34→10211b54 angles[0];10211b58→10211b78 angles[1];10211b7c→10211b9c angles[2];10211ba0→10211bc0 skin;10211bc4→10211be4 sequence;10211be8→10211c08 animtime. Все initial indices в PE равны0. Один и тот же D передаётся во все9 callbacks. Ошибочные индексы не фильтруются и не заменяются fallback; смысл отрицательного результата определяется движком, который здесь не разобран.

## 0x1001de80 — Entity_Encode_OriginAnglesSuppressionAndAttachmentOverride

Обрабатывает delta обычной entity: исключает origin для локального игрока, origin/angles для параметрического движения, origin для FOLLOW с aiment; при смене привязки вне активного FOLLOW принудительно включает origin. Порядок этих веток существенен: последнее включение может отменить более раннее исключение origin.

Если10222e04==0, вызывает1001dfe0(D), затем flag=1. Если DWORD(to+4)-1==GetCurrentPlayer(), делает Unset(origin[0..2]) через индексы10211e28/e4c/e70. Затем если to.impacttime+fc и to.starttime+100 каждый НЕ ordered zero, Unset(origin[0..2],angles[0..2]). Native UCOMISS/LAHF/TEST AH,44h/JNP пропускает блок только при ordered equality одного из operands нулю; NaN проходит проверку «не ноль». Плюс и минус ноль равны для этого теста.

Если to.movetype+58==12 (FOLLOW) и to.aiment+94!=0: Unset(origin[0..2]) и ранний return1001df91. Иначе при from.aiment!=to.aiment: Set(origin[0..2]), включая случай local player и parametric entity; angles после parametric ветки остаются исключены. Если aiment равен, никаких заключительных изменений. From/to state не изменяет; другие delta fields не трогает. Cache flag/indices не привязаны к D и не обновляются при повторном входе в этом теле.

## 0x1001dfe0 — Entity_FieldInit_SixIndices

Заполняет шесть индексов entity delta table через DeltaFindField(D,name), без проверки ошибок и без собственного изменения10222e04.

Пары nameVA→indexVA:10211e08→10211e28 origin[0];10211e2c→10211e4c origin[1];10211e50→10211e70 origin[2];10211e74→10211e94 angles[0];10211e98→10211eb8 angles[1];10211ebc→10211edc angles[2]. Initial index всех шести записей0. Эти три origin индекса реально читает также Player_Encode, несмотря на его отдельную инициализацию другой таблицы.

## 0x1001e7e0 — Player_Encode_UsesEntityOriginCache

Зарегистрированный Player_Encode исключает origin для локального игрока и FOLLOW attachment; при смене aiment вне FOLLOW включает origin обратно. Существенная особенность оригинального тела: инициализирует player table, но для каждого Set/Unset читает entity origin cache10211e28/e4c/e70.

При10222e08==0 вызывает1001e8c0(D), затем flag=1. Локальность: to.number+4 минус1==GetCurrentPlayer(); тогда три Unset. Если movetype+58==12 и aiment+94!=0: три Unset и return1001e87b. Иначе если from.aiment+94!=to.aiment+94: три Set, которые могут отменить local-player Unset. В отличие от Entity_Encode не проверяет impacttime/starttime и не меняет angles. Все9 native push instructions читают entity cache; ни одного чтения10211f00/f24/f48 в этом теле нет. Не подменять эти адреса на player cache при восстановлении оригинального поведения без отдельного решения о bugfix.

Доказан доступ к общей таблице, но не доказано, что её индексы к моменту вызова уже вычислены или совпадают с player schema. В PE entity indices равны0; Player_FieldInit их не записывает. Не объявляем runtime bug воспроизведённым: порядок engine callbacks, другие writers и delta layouts ещё требуют проверки.

## 0x1001e8c0 — Player_FieldInit_SeparateUnusedByPlayerEncodeCache

Находит три origin индекса для player delta descriptor, записывая отдельную таблицу10211ee0. Эти результаты не читаются разобранным Player_Encode1001e7e0, который использует entity table.

Пары nameVA→indexVA:10211ee0→10211f00 origin[0];10211f04→10211f24 origin[1];10211f28→10211f48 origin[2]. Все initial indices0, stride24h. Три FindField с тем же D; результаты unchecked;10222e08 не меняет. Это не доказательство отсутствия всех других readers таблицы во всём бинарнике.

## 0x1001db40 — ConnectionlessPacket_RejectWithoutResponse

DLL callback slot45 обнуляет response_buffer_size через четвёртый аргумент и возвращает0. Не разбирает входные адрес/строку и не заполняет response buffer.

Полное тело1001db40..4f: EAX=[EBP+14h], DWORD[EAX]=0, EAX=0, return. NULL guard отсутствует. Это отказ обработчика game DLL, не отключение всех connectionless пакетов движка и не описание его challenge/server-info реализации.

## 0x1001e080 — GetHullBounds_AcceptThreeWithoutWritingBounds

DLL callback slot46 возвращает1 только для hullnumber0,1,2; иначе0. При этом вообще не записывает mins/maxs, несмотря на название и prototype SDK.

Native тело1001e080..9f читает только первый аргумент[EBP+8], вычитает0/1/1 с проверками равенства, выставляет EAX0 либо1. Нет reads/writes других аргументов и нет callbacks. Поэтому нельзя приписывать этому телу стандартные размеры стоящего/сидящего игрока. Реальные размеры и ожидаемые caller defaults нужно устанавливать по движку/PM-коду отдельно; исходные bounds сохраняются у вызывающей стороны.

## 0x1001e0f0 — GetWeaponData_ClearBufferAndSucceed

DLL callback slot42 вызывает библиотечно помеченную функцию _memset1013f490(info,0,0b80h), затем возвращает1. Не читает player, инвентарь или состояние активного оружия и не заполняет weapon fields.

Native push order:0b80h,0,[EBP+0c],CALL1013f490, ADD ESP,0c, EAX=1. Размер очистки2944байта установлен непосредственно из инструкции. Не интерпретировать автоматически как32 stock weapon_data_t: в сохранённом SDK22поля по4байта (58h),32 таких элемента дают0b00h, не0b80h. Native count/stride из этого тела неизвестны; полной отдельной проверки реализации CRT memset этот пакет не заявляет. Пустая выдача этого callback не доказывает, что в игре отсутствует клиентское предсказание или другие пути передачи оружия.
