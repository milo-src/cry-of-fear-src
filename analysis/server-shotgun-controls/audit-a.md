# PASS283 A — CShotgun: извлечение, убирание, прицел, ресурсы и Spawn

Проверены шесть полных canonical C и оригинальный native каждого тела: **2 267 байт /549 инструкций**. Только чтение неизменённого hl.dll, SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Никаких game/build/resource changes или выполнения DLL. Сохранённый C используется как вспомогательное представление; ABI, FP и порядок действий установлены по native.

Смещения/адреса ниже hexadecimal, номера sequence и численные параметры указаны десятичными. W — оружие, WP=[W+4], P=[W+160], V=[P+4], G=[10223188], S=[G+98], R=[10222ee4]. Vtable101b8e9c связывает Deploy+144, Holster+14c, Exit+130, Enter+12c, Precache+30, Spawn+2c с адресами ниже. Inherited animation+198=1011f5d0. Полная RTTI root identity — отдельное evidence без повторного подсчёта.

Native ENTVARS:1021adb0(type10,name101e52b8,offset160)=renderfx;1021add0(type0,name101e52cc,offset168)=frags;1021b0a0(type0,name101e546c,offset260)=fuser3;1021b0d0(type7,name101e5484,offset274)=vuser2. Последний store в aim затрагивает лишь vuser2.x, не pev.fov. Уже проверенные weapon contracts дают script110,m_bIronSights178 и параметры прицела17c/180/184/188; BYTE gameplay не меняет ширину native persistence type.

## 0x1006cb70 — CShotgun_Deploy

Нормализует специальный clip sentinel, сбрасывает состояние движения и преобразует специальное состояние игрока с оружием в0/1 перед вызовом общего Deploy.

Полный диапазон `[1006cb70,1006cbf7)`,135 байт. Thiscall ECX=W, no stack args, plain RET, ESI сохраняется. Только W1e4==fffffd66 (signed−666) заменяется0; остальные значения, включая−1, сохраняются этим wrapper. Затем W128=0. W140 получает полный DWORD1 исключительно при прежнем W140==29ah (666), иначе0. XOR EAX перед SETE AL гарантирует именно0/1, а не сохранённые старшие байты. Это не общее преобразование «любое ненулевое→true».

Свежий R: NULL либо R.virtual20()==0 выбирает models/null.mdl; любой ненулевой полный EAX выбирает police/models/weapons/shotgun/p_shotgun.mdl. Далее1011c1a0(W,`models/weapons/shotgun/v_shotgun.mdl`,selectedModel,6,`shotgun`,1,0), шесть DWORD, callee RET18h. Полный EAX общего Deploy передаётся наружу. Нормализации выполнены до rules callback, не повторяются после него и не откатываются при отказе общего Deploy. Wrapper не очищает reloadW1f0, ThinkW78, ammo reserve, aim state или deadlines; дополнительные эффекты1011c1a0 остаются его ранее REVIEW контрактом. No owner/weapon lifetime checks.

## 0x1006cd40 — CShotgun_Holster

Проигрывает анимацию убирания, задерживает следующую атаку игрока и при ненулевом специальном состоянии сбрасывает связанные callback/поля и отправляет ScreenFade.

Полный диапазон `[1006cd40,1006ce12)`,210 байт. ECX=W, no stack args, plain RET; EBP/ESI восстановлены. Первым W.virtual198(7,1,0), три DWORD/RET0ch. Только после callback читаются свежие G.time и P, вычисляется `float32(float64(time)+double0.5)` и записывается P308. Equality/NaN/Inf не фильтруются, старый deadline не сравнивается.

После записи проверить свежий полный W140. Ноль завершает wrapper, сохраняя W78 и W148. При любом ненуле очистить W78, W148 и W140 именно в таком порядке. Построить local Vector(128.0f,128.0f,128.0f); cdecl10119c00 получает шесть DWORD `(current P,&color,0.5f,0.0f,255,0)`, cleanup18h. Это отдельный ScreenFade helper, не произвольное локальное изменение камеры; его renderer/wire semantics не исполняются здесь. Поля очищены уже до callback, rollback отсутствует.

После Fade заново прочитать P/V и проверить V.fuser3+260. UCOMISS(value,10.0),LAHF,TEST AH,44h,JP дают store0 только при ordered exact10. NaN, Inf и любые другие значения сохраняются. Callback может сменить owner: задержка P308 и поздний fuser3 reset могут относиться к разным P. Повторных проверок W140 после Fade нет. На zero-state пути EAX остаётся P pointer; на fade пути LAHF переписывает AH ранее загруженного P pointer. Поэтому остаточный EAX не является bool или стабильным pointer result. Reload/clip/aim и собственные три cooldown здесь не очищаются.

## 0x1006ce20 — CShotgun_ExitIronSightsAndReloadOffsets

Перечитывает настройки прицела даже при выходе, отправляет reset сообщений IronSights/CameraZoom, возвращает серверный vuser2.x к90 и запускает последовательность17.

Полный диапазон `[1006ce20,1006d0ec)`,716 байт. ECX=W, no stack args, plain RET; EBP/ESI сохраняются. Сам entry не проверяет owner NULL, alive, ammo, reload, cooldown, прежний aim flag или ввод игрока.

Четыре ключа строго по порядку: ironsight_forward101aec48, ironsight_right101aec5c, ironsight_up101aec6c, ironsight_zoom101aec7c. Каждый lookup100dff70 получает ECX=current P и два stack DWORD `(key,S+W110)` с wrapping32 сложением, callee RET8. Первый результат EAX сканируется побайтно до NUL без NULL/length guard; пустая строка сохраняет прежнее поле. При непустой строке второй lookup того же ключа заново читает G/S, W110 и P. Именно второй EAX идёт в conversion, даже если стал пустым; первая строка не используется для преобразования. Нет кэша одного файла/owner на четыре параметра. Known parser возвращает borrowed общий token или empty literal, может менять общий buffer при следующем lookup; его полный ранее REVIEW контракт не пересчитывается.

Первые три вторых результата передаются cdecl1016f5ec, один char*; ST0 непосредственно FSTP float32 в W17c/180/184, затем cleanup4. Это не wchar_t и не integer cast из Ghidra. Четвёртый через cdecl1016b55e получает full DWORD EAX→W188 после cleanup4. Нет local clamp/errno/end-pointer validation. Точный глубокий CRT locale/exception behavior не заявляется; fixtures подменяют conversion явно, не выдают Python parser за оригинал. Даже выход сохраняет прочитанные offsets/zoom, а не обнуляет поля.

Затем MessageBegin через10223000 `(1,id[10226668],0,fresh P.V.edict)`; три WriteCoord через1022301c с raw0; два WriteByte через10223008 с0; MessageEnd10223004. Потом отдельный Begin `(1,id[102265cc],0,заново P.V.edict)`; Coord350.0f(raw43af0000),Byte0,Byte0,End. Ранее pinned registry связывает эти globals с IronSights и CameraZoom; IDs динамические. Standard engine wire:8 и4 payload bytes соответственно, но здесь фиксируются именно API arguments.350 не заменять90 или zoom; клиентская интерпретация остаётся support boundary.

Native stack cleanup намеренно объединён: после первого Begin ADD ESP,0ch сохраняет один stack slot, перезаписываемый тремя Coord calls; Byte args остаются до следующего Begin. После второго Begin ADD ESP,18h, затем Coord slot и две Byte args убираются0ch перед End. Каждая функция cdecl; это не лишние аргументы MessageEnd и не потерянный stack leak.

После второго End fresh P.V.vuser2.x=90.0f(raw42b40000), затем W.virtual198(17,1,0). Лишь после callback BYTE W178=0, старшие байты не трогаются. Свежий float32 now повышается до double, прибавляется native double0.3@101a1378, одно округление до float32; одинаковый результат записывается по порядку W1d4,W1d0,W1cc. На этом участке P уже загружен до трёх stores.

Далее из этого P читается V.weaponanim21c и PUSH sequence **до** GetModelPtr(current WP.edict). Engine вызов получает лишь один аргумент; caller ADD ESP4 оставляет ранее положенный sequence. Затем PUSH returnedmodel и cdecl1000f390(model,sequence), cleanup8. Нельзя брать текущий weaponanim после model callback или объявлять duration одноаргументным. Known duration возвращает float32 через ST0; fresh G.time прибавляется x87 FADD и финальный FSTP→W1d8. Это отдельный snapshot времени, не necessarily now трёх cooldown. Последний EAX — G pointer, не success bool. Нет автоматического изменения P308 самим entry.

## 0x1006d0f0 — CShotgun_EnterIronSights

Перечитывает четыре параметра прицела, отправляет их клиенту, численно преобразует zoom для серверного vuser2.x и запускает последовательность14.

Полный диапазон `[1006d0f0,1006d3db)`,747 байт. Отдельно прочитан каждый native instruction, а не объявлена эквивалентность соседнему Exit. ECX=W, no args, plain RET, EBP/ESI сохранены. Нет локальных guards прежнего aim, cooldown, reload, ammo или owner validity.

Четыре полных first-scan/conditional-second-lookup блокa идут forward→right→up→zoom. Каждый helper вызов заново получает current P, S и script110; first empty сохраняет прежний field, nonempty заставляет второй lookup с собственной fresh context. Второй string не сканируется повторно. Первые три conversion1016f5ec возвращают ST0→float32 stores17c/180/184; atoi-family1016b55e возвращает full DWORD→188. Native NUL loops/RET8 lookup/cdecl conversion подтверждены отдельно для этого тела. Нет bounds/default/clamp/error test.

Первый MessageBegin IronSights `(1,id[10226668],0,current P.edict)`; Coord(W17c),Coord(W180),Coord(W184),Byte(W188),Byte1,End. Поля загружаются **отдельно после предыдущего engine callback**, поэтому wire payload может содержать значения разных моментов, если callbacks меняют объект. WriteByte получает full DWORD zoom; wire low8 не означает byte-width серверного поля. Затем fresh-recipient CameraZoom `(1,id[102265cc],0,current P.edict)`,Coord350.0,Byte0,Byte0,End. Cleanup0ch/18h/0ch имеет тот же отдельно подтверждённый native порядок, описанный для Exit; поля первого payload отличаются принципиально.

После второго End fresh P читается отдельно, MOVD W188/CVTDQ2PS численно преобразует **signed int32** zoom в float32 и записывает P.V274=vuser2.x. Это не reinterpret bits и не low8; отрицательные/большие zoom могут давать иной wire byte и округлённое серверное число. Zoom перечитывается после сообщений, а не берётся из уже отправленного byte. MXCSR rounding/traps эта функция сама не настраивает.

Затем animation(14,1,0), после неё BYTEW178=1; старшие три байта сохраняются. Fresh time+double0.3 округляется один раз и stores W1d4→W1d0→W1cc. Owner загружен на участке до этих stores, его V.weaponanim заранее staged на стеке через GetModelPtr(current weapon edict), затем duration(model,savedsequence). После duration fresh G.time прибавляется x87, единственный финальный store W1d8. No P308 local store, no fixed-duration guess; внешние animation/model/duration/engine failures не отменяют уже отправленных сообщений и записей. EAX на нормальном return — последний G pointer, без boolean contract.

## 0x1006de40 — CShotgun_Precache

Загружает default/custom модели, условную полицейскую модель, сохраняет полный индекс модели гильзы и регистрирует шесть звуков.

Полный диапазон `[1006de40,1006defb)`,187 байт. ECX=W, plain RET, ESI сохраняется до самого конца. Сначала10116990(v_shotgun101b90d8),10116990(w_shotgun101b9084); W16c прочитан после второго callback, но до общего cleanup8. Nonzero W16c→10116940; затем свежий W170 nonzero→10116940, каждый cdecl cleanup4. В отличие от некоторых других weapons, ESI не восстанавливается перед вторым custom call. Pooled adapter преобразует offset→S+offset в caller-owned argument slot и tail-forwards; local guards отсекают0.

Свежий R NULL пропускает rules callback; иначе virtual20, любой ненулевой полный EAX→10116990(police p_shotgun101b9100) с отдельным cleanup4. Далее независимо от результатов10116990(null101a9af4),10116990(shotgunshell101b912c). Полный EAX последнего model call без проверки сохраняется в W200, включая0/отрицательные raw значения. Перед этим store уже выполнен PUSH первого sound argument, но вызов sound идёт **после** store.

Шесть10116a30 по порядку: weapons/item_get.wav101ab53c, weapons/shotgun/shoot.wav101b9144, insert.wav101b9160, pump_forward.wav101b917c, pump_back.wav101b91a0, pump_seq.wav101b91c0. Два последних default model arguments и шесть sound arguments убираются одним ADD ESP20h. Sound callbacks уже видят сохранённый shell index. Ошибки model/sound не останавливают цепочку, aggregate success отсутствует. Остаточный EAX — результат последнего sound wrapper, не shell index.

## 0x1006e720 — CShotgun_Spawn

Создаёт pickup дробовика с id4, особыми ammo/clip sentinel правилами и inventory параметрами, затем хвостовым переходом передаёт управление FallInit.

Полный диапазон `[1006e720,1006e830)`,272 байта. Начальный thiscall wrapper завершается **E9 tail JMP1011d150**, собственного RET нет. До tail перехода ESI восстановлен, ECX=W, stack содержит исходный return address без новых аргументов; конечный return/EAX относится к внешнему FallInit. Ни CALL в середине, ни дополнительный искусственный RET не добавлять.

Сначала WP.classname=literal weapon_shotgun101b9074−S modulo2^32, без AllocString. Затем virtual30 Precache. Fresh W170 snapshot, W168=4; если custom handle!=0, выбрать fresh S+handle, иначе literal w_shotgun101b9084. SetModel10222f50 получает свежий WP.edict и selected pointer. После его callback **сразу сохранить текущий WP в EDX**, затем cleanup8. Этот cached WP далее используется для frags и renderfx; между этими использованиями больше внешних callbacks нет.

W158=9,W15c=29ah(666),BYTEW13c=1 (старшие байты сохраняются). Читать cachedWP.frags168. COMISS(frags,0)/JBE отправляет zero/negative/NaN в default branch; только orderedpositive выполняет CVTTSS2SI. Positive fraction<1→0, положительное переполнение/+Inf→80000000 при masked exceptions. В default branch UCOMISS(frags,−2.0)/LAHF/TEST/JP ставит W1e4=−666 **только при ordered exact−2**; в остальных случаях clip вообще не записывается. Default ammo=5, включая NaN/−Inf. Итоговый DWORD→W1f4. Никакого clamp5max или обязательного zero clip не добавлять.

Затем проверить W110. Если0, повторять fresh G/S и запись literal inventoryitems/weapons/weapon_shotgun.txt101b90ac−S в W110 до ненулевого результата; JE использует flags SUB, не повторное CMP поля. При S==literal без внешнего изменения цикл не прогрессирует. Следующий W174 override недостижим до выхода, даже если уже ненулевой. Если W110 был ненулевым, loop пропущен. После него fresh W174!=0 заменяет script.

Cached WP.renderfx160=99, W10c=**default** world literal−fresh S даже при custom SetModel. Только теперь ECX=W, POP ESI, tailJMP FallInit. Следовательно FallInit видит уже установленные ammo/script/renderfx; его собственные изменения могут поменять их позже и не являются дополнительными stores данного wrapper. Failure/rollback guards отсутствуют; no-progress loop не достигает FallInit.

## Доказательства и проверка

author_capture_a.py заново сверяет полный оригинальный PE SHA256, canonical range/источник каждого тела, весь objdump и raw байты. JSON содержит все549 native checkpoints,38 raw literals/descriptors/vtable slots,16 уже существующих dependency pins. Использованы FUNCTION_CATALOG и конкретные contracts glock-iron-entry/actions/deploy, client-effects, resource-selectors, item-lifecycle, studio-events. Ранее REVIEW helper тела и CRT boundaries не пересчитываются.

fixtures_a.py исполняет исходные decoded инструкции, не переписанный C алгоритм. PASS924 случая /100 821 шаг /549 из549 инструкций; один Spawn sample bounded после реального loop backedge. Явные external mocks, FP/ABI/time/owner/field mutation ограничения раскрыты в companion limits. Это не game runtime parity, не visual test и не готовые компилируемые исходники.
