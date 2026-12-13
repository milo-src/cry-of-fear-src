# CShotgun — полный статический разбор оставшихся обработчиков

PASS283. Здесь собраны20 ранее pending функций оригинального server hl.dll:6669 native bytes/1597 instructions. Четыре другие собственные функции класса (Primary1006df20,Reload1006e3e0,Save1011f440,Restore1011ebe0) уже имеют REVIEW и остаются support-only. «Полный» здесь означает чтение всего тела каждого выбранного entry; это не утверждение о готовых собираемых исходниках или полной runtime parity игры.

## Быстрая навигация

- Создание и идентичность:1006ca00,1006ccc0,1006ecf0,1006ed10; [RTTI, ABI, native descriptors](audit-identity.md).
- Извлечение/убирание, прицел, ресурсы, Spawn:1006cb70,1006cd40,1006ce20,1006d0f0,1006de40,1006e720; [подробный audit A](audit-a.md).
- Кадровая логика и поштучная перезарядка, движение оружия, idle/fidget/toggle:1006cc00,1006d3e0,1006eb70,1006ec30; [audit B](audit-b.md).
- Гильза, melee, вставка патрона, scripted action персонажа:1006dc90,1006e620,1006e6f0,1006e870,1006e9f0,1006eae0; [audit C](audit-c.md).
- Обычный выстрел/Reload: [прежний разбор](../weapons/ranged.md); сериализация: [weapon persistence](../server-weapon-persistence/contract.md). Старые карточки не переписываются и не считаются новыми.

## Чтение и границы

W=this weapon; WV=[W+4],P=[W+160],PV=[P+4],G=[10223188],S=[G+98]. Адреса и offsets hexadecimal, обычные численные параметры decimal. Не переносить одинаковые смещения между этими структурами. Vtable101b8e9c,19 overrides и все118 slots проверены с actual parent101a7804; native CShotgun RTTI и четыре exports сохранены. Own persistence содержит точный дубль m_flNextReload+1fc: его нельзя «исправить» при восстановлении.

Ключевые различия: ItemInfo мутирует id4 и имеет не-ASCII ammo literal; getter180 возвращает inventory index3, не animation index. Frame проверяет clip==5 и reserve!=0, а не ограничения >=5/>0; обычное завершение непустой перезарядки имеет иной named animation и порядок callbacks. AimExit тоже перечитывает script offsets. Прицел пишет vuser2.x, не напрямую pev.fov. Нативные stores/callback freshness, floating comparison/rounding, stack staging и unsafe NULL/alias границы описаны отдельно ниже. Метки функций являются рабочими именами там, где нет оригинального symbol/export.

Проверки интерпретируют захваченные инструкции с явными внешними mocks, никогда не исполняют DLL. Четыре набора:3403cases/220295steps/1595of1597instructions; две ordered-negative CRTsqrt calls в Frame остаются static-only. Один Spawn script loop ограничен числом шагов;16 NULL-pev fault cases учитываются отдельно внутри identity total. Все runtime, floating-exception, resource, network и caller-reachability ограничения перечислены в audit и fixtures_* docs. [verify.py](verify.py) независимо проверяет PE/источники/REA/fixtures; [evidence.json](evidence.json) закрепляет SHA и происхождение; [notes.json](notes.json) создаёт20 карточек каталога. Percent source reconstruction остаётся not_assessed.

## 0x1006ca00 — CShotgun_ResolveOrCreatePrivateData

Resolves existing private data or allocates204h bytes and binds the actual CShotgun vtable and entvars pointer; returns the private pointer.

Complete92-byte cdecl body [1006ca00,1006ca5c), one caller-owned argument slot, plain RET. Incoming pev copied to ESI and back to the argument slot. NULL input calls CreateEntity via10222f9c; nonNULL result supplies pev=edict+80h. Resolved pev replaces caller argument, then pev+20c is dereferenced. A NULL CreateEntity result is not safely returned: original dereferences address20c. NonNULL edict with existing privateData+7c returns it without allocation, vptr rewrite or pev assignment, leaving caller argument=resolved pev.

Otherwise PvAllocEntPrivateData via10223044(edict,204h), caller cleans8. Returned pointer replaces caller argument. Nonzero result receives vptr101b8e9c and object+4=pev; no base constructor, Spawn, clip or deadlines initialization occurs. Failed allocation zeroes EAX and still stores pev at address4. EBP/ESI restored, EBX/EDI unaffected. Symbolic fixtures preserve those faults/low-address writes without executing the DLL.

## 0x1006cb70 — CShotgun_Deploy

Нормализует специальный clip sentinel, сбрасывает состояние движения и преобразует специальное состояние игрока с оружием в0/1 перед вызовом общего Deploy.

Полный диапазон `[1006cb70,1006cbf7)`,135 байт. Thiscall ECX=W, no stack args, plain RET, ESI сохраняется. Только W1e4==fffffd66 (signed−666) заменяется0; остальные значения, включая−1, сохраняются этим wrapper. Затем W128=0. W140 получает полный DWORD1 исключительно при прежнем W140==29ah (666), иначе0. XOR EAX перед SETE AL гарантирует именно0/1, а не сохранённые старшие байты. Это не общее преобразование «любое ненулевое→true».

Свежий R: NULL либо R.virtual20()==0 выбирает models/null.mdl; любой ненулевой полный EAX выбирает police/models/weapons/shotgun/p_shotgun.mdl. Далее1011c1a0(W,`models/weapons/shotgun/v_shotgun.mdl`,selectedModel,6,`shotgun`,1,0), шесть DWORD, callee RET18h. Полный EAX общего Deploy передаётся наружу. Нормализации выполнены до rules callback, не повторяются после него и не откатываются при отказе общего Deploy. Wrapper не очищает reloadW1f0, ThinkW78, ammo reserve, aim state или deadlines; дополнительные эффекты1011c1a0 остаются его ранее REVIEW контрактом. No owner/weapon lifetime checks.

## 0x1006cc00 — CShotgun_Fidget

При свободных таймерах и нулевых состояниях иногда запускает одну из трёх коротких анимаций оружия; собственные таймеры эта функция не продлевает.

Полное тело `[1006cc00,1006ccbc)`, 188 байт; slot1d4. Один now snapshot используется для последовательных W1cc/W1d0/W1d8: только ordered deadline>now возвращает. Затем требуются W128==0 и W140==0. Нет локальных clip/reserve/reload-request gates. RandomLong через102230b0 cdecl(0,599); только exact50 продолжает. После RNG свежо читается BYTE W178: любой nonzero запрещает fidget. Второй RandomLong(0,2): значения0/1/2 вызывают virtual198(W,11/12/13,1,0), остальные возвращают без анимации. В варианте2 третий ноль берётся из EAX после двух SUB1; это не случайный ненулевой argument. Виртуальный call снимает12bytes, RNG аргументы caller-cleanup8. Ни deadlines, ни состояния после callback не перезаписываются; callback effects сохраняются. Результат callback не оформлен как контракт return.

## 0x1006ccc0 — CShotgun_GetItemInfo_AndSetWeaponId

Fills the native ItemInfo output and sets this weapon's id to4; returns DWORD1 with RET4.

Complete113-byte thiscall body [1006ccc0,1006cd31), ECX=W and one stack pointer. It reads V.classname+S before any output writes, including when output aliases W. Exact store order: output18=name pointer;08=101b91e0 ammo literal;0c=50;10=NULL;14=-1;1c=5;00=5;04=0;24=0; W168=4;output20=4;output28=20. These are eleven ItemInfo DWORDs plus one weapon field write. Existing item metadata/layout gives name/primary ammo/maxammo/secondary ammo/maxsecondary/maxclip/slot/position/flags/id/weight respectively. No secondary-ammo lookup or capacity validation occurs here.

The ammo literal is non-ASCII: NUL-terminated bytes e4f0eee1eee2e8eae0. CP1251 interpretation would be «дробовика», but the code stores the exact pointer and does not declare or convert an encoding. Do not substitute a generic SDK buckshot string. All12 writes, their order, return channel and stack cleanup are checked. Aliasing output=W+140 makes the final weight20 overwrite W168; output=W+160 makes W168=4 overwrite the earlier ammo-pointer output08. There is no alias guard or final id repair. EBP/ECX/EBX/ESI/EDI preserved; EDX contains the resolved name pointer. NULL/invalid output behavior is not sanitized or exhaustively modeled.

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

## 0x1006d3e0 — CShotgun_ItemPostFrame

Управляет отменой вставки патронов, состояниями суицида, отложенной перезарядкой и анимациями прыжка/движения; затем всегда передаёт управление общему обработчику оружия. Последовательность блоков важна: изменения callback видны более поздним проверкам того же кадра.

Полное тело `[1006d3e0,1006dc82)`, 2210 байт; slot158. Stack выравнивается на8, собственные locals18h; эпилог восстанавливает ESP через EBP. Здесь НЕТ автоматического сброса state2: он позже блокирует motion. Алгоритм не тождественен M16, ножу или фонарю.

**1. Запрос отмены специальной перезарядки.** Если W1c8!=0, BYTE[P+22b0]&1, текущий WV24c==0 и signed W1e4>=1, записать WV24c=1. Проверка clip использует CMP1/JL, то есть отрицательный clip не проходит. Это выполняется до любых suicide/deadline gates. Остальные ненулевые значения WV24c не нормализуются здесь.

**2. Suicide state2.** При W140==2 всегда cdecl ScreenFade10119c00(P,&localBlack,0.5,0.5,128,0), шесть DWORD; black — три локальных нуля. После callback P перечитывается. Если DWORD[P+22b0]&0x801, W148 увеличивается wrap32, затем два cdecl RandomLong(5,9), каждый signed int превращается CVTDQ2PS в float. Вызов ScreenShake10119de0 получает пять DWORD `(fresh P.V+8, float(second RNG), float(first RNG), 0.15f, 2.0f)`. Поздние аргументы staged на стеке ещё до RNG; их неверно считать дополнительными параметрами RandomLong. Затем RNG(0,2); только2 вызывает RNG(0,15) и sound100fc9f0(fresh P.V.edict,0,"weapons/mobile/punch_swing.wav",1.0,0.8,0,90+result). Shared cleanup после третьего RNG равен1ch; звук отдельно1ch. Ни один RNG result не валидируется этим caller. После всех callbacks свежие W148/W144 сравниваются signed; при count>=threshold virtual17c(W). Увеличение счётчика может переполниться; threshold может быть отрицательным. Сам wrapper не очищает state после virtual17c.

**3. Suicide state1.** W140 перечитывается после возможного virtual17c. При1 сохраняется W128 в ECX. Если saved state!=0 и ordered now>W12c: W1cc=f32(f64(now)+0.33), W1d8=f32(f64(fresh now)+0.35), W128=0, W12c=f32(f64(fresh now)+0.33), затем animation198(10,1,0). В этих трёх формулах настоящие double literals, не float0.33/0.35. Иначе повторно читается now и при strict now>W12c и saved state==0 сначала W140=2, затем virtual178. Между snapshot state и повторной проверкой callback нет; NaN deadline не включает ни одну ветвь. После этих calls выполнение продолжается.

**4. Pending reload.** BYTE W1a4!=0, W1c8==0, BYTE[P+1ee8]==0; один now snapshot сравнивается с P1ee4 и W1cc/W1d0/W1d4 через future-only JA. Equality и maskedNaN разрешают. Затем W128==0,W140==0. Если BYTE W178!=0: сначала W178=0, затем virtual130 (выход из прицела), запрос1a4 остаётся. Иначе сначала W1a4=0, затем virtual1c0 Reload. Поля и player после callback не откатываются. Поздний блок уже видит изменённое reload state и время.

**5. Продолжение/конец вставки.** Только strict ordered now>W1d8 и W1c8!=0. Double0.5 сохраняется локально независимо от исхода gate. При WV24c==0 и exact clip!=5 и DWORD reserve[P+2540+4*W1dc]!=0 вызвать virtual1c0 и сразу перейти к motion без finish cleanup. Это не clip<5 и не reserve>0: clip6 и negative reserve также продолжают. Индекс/адрес арифметика без bounds check. Иначе завершение выбирается по текущему WV248 (любой nonzero — empty variant) и факту cancellation:

| WV24c | WV248 | Порядок | Primary deadline |
|---|---|---|---|
| 0 | 0 | cached P named("shotgun_reloadend",0) → animation4 → deadline | fresh now + double0.5 |
| 0 | !=0 | animation5 → deadline → fresh P named("shotgun_reload_endempty",0) | fresh now + double0.6 |
| !=0 | 0 | animation4 → deadline → fresh P named("shotgun_reload_end",0) | fresh now + double0.5 |
| !=0 | !=0 | animation5 → deadline → fresh P named("shotgun_reload_endempty",0) | fresh now + double0.6 |

Все animation calls имеют полные три DWORD `(sequence,1,0)`, даже когда C теряет аргументы. Named helper100ea240 thiscall P,(name,0),RET8. Первый путь имеет иное строковое имя без underscore перед end и публикует deadline после named callback; другие публикуют до named. В первом пути cached owner загружен при проверке clip и до него нет callback; после animation owner для следующей работы перечитывается. Time deadline на всех путях свежий после animation, округляется после double addition. Затем свежо взять WV, записать W128=0,WV248=0,W1c8=0, прочитать now, W1d8=f32(now+1.0f), на свежем WV записать24c=0. Это cleanup только завершения; callback return status не проверяется. W1d0, W1fc и Think callback здесь непосредственно не сбрасываются.

**6. Скорость и общие motion gates.** EDI=P берётся после reload блока, горизонтальная скорость вычисляется из PV20/PV24: каждое умножение float32, сумма float32, расширение в double, SQRTSD и обратно float32; сохранена локально. UCOMISD(0,sum)/JA вызывает1016be90 только при ordered-negative sum. Для обычных floating inputs сумма квадратов не отрицательная; два таких CRT-call sites прочитаны статически, но не искусственно представлены как достижимые нормальными входами fixtures. NaN идёт в SQRTSD. Требуются W1f8==0,W140==0,W128!=2 и strict now>W1cc; нет blanket gate на W1c8, pending1a4 или iron. Иначе сразу общий frame.

**7. Прыжок.** JustJumped100f5da0 вызывается с cached EDI=P. После него свежо читаются BYTE W178 и tertiary time. Если return!=0, iron==0 и strict now>W1d4: только state0 меняется на5 ДО animation8. Иначе state5 запускает animation10 и выход из jump state. На каждом duration path после animation заново читаются P и PV.weaponanim+21c; его DWORD сначала PUSH, затем WV.edict+20c PUSH и cdecl GetModelPtr10223070(edict). После ADD ESP4 прежний sequence остаётся для cdecl1000f390(model,sequence). Поэтому применяется фактический playerweaponanim после animation, а не hardcoded8/10; изменения sequence внутри GetModelPtr уже не меняют staged argument. Duration ST0 возвращает известный helper float32; Frame дополнительно FSTP float32. Jump-entry пишет только W1cc=f32(f64(now)+f64(duration)*0.5) и W12c=f32(fresh now+duration). Jump-exit пишет W1cc=f32(now+duration), W128=0 и W1d8=f32(fresh now+duration). W1d0 не меняется. Последующая логика движения всё ещё выполняется, даже если callback поменял состояние.

**8. Движение.** Сохранённая начальная speed должна быть ordered>0, свежий playerflag PV1a8&0x40000, state не5/1: W128=1 ДО animation8; duration по фактическому свежему playerweaponanim, затем primary половинной duration в double и W12c полной duration float. После этого отдельно берётся fresh P/pev в EDI/EDX. Loop требует flag, исходную speed>0, state1 и strict now>W12c. В loop горизонтальная скорость пересчитывается по свежему PV20/24, и только ordered exact zero пропускает animation9: NaN в этом втором вычислении входит в loop через UCOMISS/LAHF/TEST44/JNP. После duration P ещё раз перечитывается в EDI и W12c=f32(fresh now+duration). Stop затем читает flag у этого сохранённого EDI. Если flag отсутствует, скорость не проверяется; если присутствует, COMISS(0,savedInitialSpeed)/JB запрещает stop для positive и NaN. Требуются strict now>W12c и state1 (не5). Animation10 и duration actual sequence; W128=0, W1cc=f32(fresh now+duration). Stop НЕ обновляет W1d8/1d0/12c. Скорость для stop остаётся исходной, а не loop recalculation. XMM1 явно возвращается к нулю на путях, где loop изменял его, включая fresh duration path; на пропуске recomputed-zero сравнения остаётся нулём.

**9. Общий tail.** Безусловно1011d560(W), затем только восстановление регистров/plainRET. Его весь механизм — отдельный существующий REVIEW, здесь external boundary; не объявляется исполненным fixtures. Известный sharedframe вызывает virtual1d4, поэтому Fidget имеет связь с этим tail. Idle reachability не следует автоматически из одного vtable binding: собственный ItemInfo id4 и общий neutral-tail gate id11h требуют отдельного пути диспетчеризации для утверждения конкретного вызова Idle.

## 0x1006dc90 — CShotgun_LolShell

Формирует позицию и скорость временной гильзы из текущих глобальных basis vectors и собственного weapon pev, затем вызывает существующий shell-message sender. Это не создание серверной physics entity и не обновление basis по направлению игрока.

Полное тело `[1006dc90,1006de38)`,424B. Thiscall W, no explicit arguments, plain RET. G читается один раз в EDX, WV один раз в EAX. G+28/2c/30 — forward F, +34/38/3c — right R, +40/44/48 — up U по существующему engine ABI. Здесь нет MakeVectors; отсутствие предшествующего обновления basis не компенсируется. Координаты origin8/c/10, view_ofs178/17c/180 и yaw54 читаются **из WV**, не из [W160].

Все арифметические этапы — MULSS/ADDSS с float32 rounding, без x87/double. Velocity.x=`(U.x*60 + R.x*200) + F.x*40`; y/z=`(R.component*200 + U.component*60) + F.component*40`, с отдельным округлением каждого multiply/add. Порядок первых двух summands x отличается от y/z. Не добавляются weapon/player velocity, random variation, normalization или clamp. Последующая position: x/y сначала view_ofs+origin, z сначала origin+view_ofs; затем +F*45, затем +U*30, также отдельные float32 операции. Basis components для position читаются заново через сохранённый G; между фазами нет внешних callbacks, но единый snapshot всей структуры не создаётся.

На stack заранее PUSH2, затем PUSH DWORD[W200]. Следующий PUSH ECX — только резервирование yaw slot; оно перезаписывается float bits WV.yaw перед call. Реальный cdecl1011cf70 получает `(position*,velocity*,yawBits,modelIndexW200,2)`, cleanup20. W или случайный ECX не являются отдельным аргументом sender. Полный EAX sender остаётся после epilogue/RET. Сам sender передаёт TE_MODEL106 с position/velocity/angle/model и bytes2,25; серверную гильзу не создаёт. Его engine message callbacks и клиентская физика/звук остаются прежней support границей. Поля W/V/P не записываются; NULL/finite/index guards отсутствуют.

## 0x1006de40 — CShotgun_Precache

Загружает default/custom модели, условную полицейскую модель, сохраняет полный индекс модели гильзы и регистрирует шесть звуков.

Полный диапазон `[1006de40,1006defb)`,187 байт. ECX=W, plain RET, ESI сохраняется до самого конца. Сначала10116990(v_shotgun101b90d8),10116990(w_shotgun101b9084); W16c прочитан после второго callback, но до общего cleanup8. Nonzero W16c→10116940; затем свежий W170 nonzero→10116940, каждый cdecl cleanup4. В отличие от некоторых других weapons, ESI не восстанавливается перед вторым custom call. Pooled adapter преобразует offset→S+offset в caller-owned argument slot и tail-forwards; local guards отсекают0.

Свежий R NULL пропускает rules callback; иначе virtual20, любой ненулевой полный EAX→10116990(police p_shotgun101b9100) с отдельным cleanup4. Далее независимо от результатов10116990(null101a9af4),10116990(shotgunshell101b912c). Полный EAX последнего model call без проверки сохраняется в W200, включая0/отрицательные raw значения. Перед этим store уже выполнен PUSH первого sound argument, но вызов sound идёт **после** store.

Шесть10116a30 по порядку: weapons/item_get.wav101ab53c, weapons/shotgun/shoot.wav101b9144, insert.wav101b9160, pump_forward.wav101b917c, pump_back.wav101b91a0, pump_seq.wav101b91c0. Два последних default model arguments и шесть sound arguments убираются одним ADD ESP20h. Sound callbacks уже видят сохранённый shell index. Ошибки model/sound не останавливают цепочку, aggregate success отсутствует. Остаточный EAX — результат последнего sound wrapper, не shell index.

## 0x1006e620 — CShotgun_SecondaryAttack_Melee

При допустимых deadlines и состояниях назначает игроку отложенный MeleePushBack, запускает weapon и named player animation, затем ставит три weapon deadlines на now+1. Локального расхода stamina или непосредственного damage здесь нет.

Полное тело `[1006e620,1006e6ea)`,202B; thiscall W/plain RET. Один snapshot now в XMM1 используется для двух COMISS: W1cc против now, затем W1d0 против того же now. Только JA (ordered timer>now) возвращает; equality и unordered NaN проходят, вопреки apparent `<=` в C. Затем независимые guards: DWORD W128!=0, DWORD W140!=0, **BYTE** W178!=0. Старшие bytes W178 не участвуют. Нет clip/ammo/health/rules gate.

Current P загружается после flags. COMISS(0,P21f0)/JAE возвращает при ordered P21f0<=0. Положительные значения и **NaN** проходят, поскольку unordered CF=1 и JAE не берётся. Не требуется минимум15 или любая другая достаточная stamina сумма; само поле здесь не меняется. Ранее REVIEW callback100e8b40 имеет отдельную повторную gate/debit policy.

Сначала player.virtual8(rawfloat3e6b851f≈0.23), один аргумент/RET4. После callback fresh P=[W160] получает Think100e8b40. Затем W.virtual198(18,1,0), RET12; после него снова current P и thiscall100ea240(`shotgun_melee`@101b91ec,0), RET8. Scheduler видит старый Think, а при callback owner mutation scheduling и последующая Think-запись могут относиться к разным P. Named animation использует owner, перечитанный после weapon animation. W78 не записывается.

После всех callbacks fresh G/time, ADDSS1.0, stores строго W1d8→W1d0→W1cc. Все три получают одинаковые bits. EAX после completed path — новый G pointer; early returns оставляют исходный G (после загрузки P в ECX EAX всё ещё G). Звук, sphere search, stamina debit, TakeDamage и impulse принадлежат отложенному MeleePushBack, а не этому wrapper. Они не исполнялись fixtures.

## 0x1006e6f0 — CShotgun_ShellInsert

Добавляет один патрон в clip и вычитает один из owner ammo slot, после чего устанавливает DWORD W1c8=1. Локальных guards clip capacity, доступного ammo или допустимости индекса нет.

Полное тело `[1006e6f0,1006e714)`,36B; thiscall W/plain RET без callee-saved изменений. Сначала EDX=W1dc (ammo index), EAX=W160 (owner), **до** записи clip. Далее INC DWORD W1e4 modulo32; DEC DWORD[EAX+EDX*4+2540] modulo32/address wrap; W1c8=1. Это точный порядок, не atomic transfer. Если ammo адрес alias-ит clip, сначала применяется increment, затем decrement к уже изменённому слову. Индекс может быть отрицательным/вне массива и умножение wrapping32; это не подтверждает безопасность таких указателей. Возвращаемый полный EAX — сохранённый owner, а не clip/ammo/result flag. EDX остаётся исходным индексом, ECX — W. Нет callbacks, звука, Think или timer updates.

## 0x1006e720 — CShotgun_Spawn

Создаёт pickup дробовика с id4, особыми ammo/clip sentinel правилами и inventory параметрами, затем хвостовым переходом передаёт управление FallInit.

Полный диапазон `[1006e720,1006e830)`,272 байта. Начальный thiscall wrapper завершается **E9 tail JMP1011d150**, собственного RET нет. До tail перехода ESI восстановлен, ECX=W, stack содержит исходный return address без новых аргументов; конечный return/EAX относится к внешнему FallInit. Ни CALL в середине, ни дополнительный искусственный RET не добавлять.

Сначала WP.classname=literal weapon_shotgun101b9074−S modulo2^32, без AllocString. Затем virtual30 Precache. Fresh W170 snapshot, W168=4; если custom handle!=0, выбрать fresh S+handle, иначе literal w_shotgun101b9084. SetModel10222f50 получает свежий WP.edict и selected pointer. После его callback **сразу сохранить текущий WP в EDX**, затем cleanup8. Этот cached WP далее используется для frags и renderfx; между этими использованиями больше внешних callbacks нет.

W158=9,W15c=29ah(666),BYTEW13c=1 (старшие байты сохраняются). Читать cachedWP.frags168. COMISS(frags,0)/JBE отправляет zero/negative/NaN в default branch; только orderedpositive выполняет CVTTSS2SI. Positive fraction<1→0, положительное переполнение/+Inf→80000000 при masked exceptions. В default branch UCOMISS(frags,−2.0)/LAHF/TEST/JP ставит W1e4=−666 **только при ordered exact−2**; в остальных случаях clip вообще не записывается. Default ammo=5, включая NaN/−Inf. Итоговый DWORD→W1f4. Никакого clamp5max или обязательного zero clip не добавлять.

Затем проверить W110. Если0, повторять fresh G/S и запись literal inventoryitems/weapons/weapon_shotgun.txt101b90ac−S в W110 до ненулевого результата; JE использует flags SUB, не повторное CMP поля. При S==literal без внешнего изменения цикл не прогрессирует. Следующий W174 override недостижим до выхода, даже если уже ненулевой. Если W110 был ненулевым, loop пропущен. После него fresh W174!=0 заменяет script.

Cached WP.renderfx160=99, W10c=**default** world literal−fresh S даже при custom SetModel. Только теперь ECX=W, POP ESI, tailJMP FallInit. Следовательно FallInit видит уже установленные ammo/script/renderfx; его собственные изменения могут поменять их позже и не являются дополнительными stores данного wrapper. Failure/rollback guards отсутствуют; no-progress loop не достигает FallInit.

## 0x1006e870 — CShotgun_SuicideStart

Запускает scripted sequence: назначает weapon callback, анимацию, визуальные эффекты, hint и случайную panic-реплику. Само это тело не изменяет health и не проверяет наличие патрона; исходное название относится к механике персонажа игры.

Полное тело `[1006e870,1006e9e9)`,377B; thiscall W/plain RET. Никаких собственных health/clip/timer/sprint/rules guards перед началом нет. W.virtual8(4.0f), RET4, вызывается **до** записи W78=1006eae0 (SuicideShot). После scheduler снова прочитан W.vptr; animation19,1,0 вызывается через его198, уже при новом W78. Затем W148=0 и RandomLong(10,15); полный EAX сохраняется в W144 без clamp. Поле W140 этим start не устанавливается и не очищается.

Stack reuse важен: после RandomLong его два cdecl arguments ещё находятся на stack. Они перезаписываются duration2.0/radius1000.0, ещё два DWORD выделяются для amplitude12.0/frequency100.0, затем PUSH currentP.pev.origin pointer. Получается ровно cdecl10119de0(origin*,12,100,2,1000), cleanup20, а не cleanup8 плюс extra20 и не семь параметров Shake. Результат RNG записан до Shake.

Далее stack-local color(float255,0,0), cdecl ScreenFade10119c00(currentP,&color,2.0,0.0,alpha125,flags0), cleanup24. Получатель берётся после Shake. После Fade P перечитывается ещё до cleanup, затем его pev260=10.0f. Далее fresh G/S: wrap32(literal`suicide`@101aeab4−S), current owner получает100f3d90(offset,0), RET8. Это localized ControlHint helper с собственными suppression/slot policies, не direct console text и не named animation; hint may be skipped внутри helper. Локально owner/pev validation отсутствует.

После hint RandomLong(0,2), cleanup8. Exact0→`player/Vocal/Suicide/suicide_panic1.wav`@101aeabc,1→panic2@101aeae4,2→panic3@101aeb0c. Любой иной полный EAX пропускает только реплику: уже выполненные schedule/animation/effects/hint не отменяются. Для result2 SUB ladder оставляет EAX0 и PUSH EAX формирует flags0. Sound100fc9f0(currentP.pev.edict,channel2,path,1.0,0.8,flags0,pitch100), cleanup28; owner берётся свежим после второго RNG. Return EAX на звуковом пути — emitter result; на out-of-range path — wrapping32(RNG−2), не начальный RNG. Нет собственного изменения W1cc/W1d0/W1d8 или отмены callback после sound failure.

## 0x1006e9f0 — CShotgun_SuicideStop

Снимает weapon Think и два state DWORD, отправляет серый fade, условно сбрасывает pev260 и проигрывает возвратную анимацию. После этого отдельно обновляет player и weapon deadlines.

Полное тело `[1006e9f0,1006ead9)`,233B; thiscall W/plain RET. Color local=(128,128,128)float. Fade recipient=currentP берётся до resets; затем W78=0, W148=0, W140=0, после чего ScreenFade10119c00(recipient,&color,.5f,0f,alpha255,flags0), cleanup24. Callback видит уже обнулённые weapon fields. Это не общий CancelThink и не explicit clear pev.nextthink; helper/scheduler для отмены не вызывается.

После fade загрузить fresh P до cleanup, затем V. UCOMISS(V260,10.0)→LAHF→TEST AH,44→JP: запись DWORD V260=0 выполняется **только при ordered exact10.0**. NaN, infinities и все другие значения сохраняются. Используется тот же V, который был загружен для сравнения; перед store нет внешнего call. Следующий W.virtual198(6,1,0), RET12. W78/state могут быть изменены callbacks; после animation они повторно не обнуляются.

После animation fresh G/time + ADDSS1.0, fresh P→P308. Затем **повторное** чтение G/time, ADDSS1.0 и stores W1d8→W1d0→W1cc. При обычном неизменном окружении deadlines совпадут, но native читает время дважды, а не один общий snapshot. NaN/Inf не фильтруются. Final EAX — второй G pointer. W144, W1e4 и W1b0 это тело не изменяет. В частности, extra W1b0=.25 устанавливается empty branch SuicideShot до tail перехода сюда, а не самим Stop.

## 0x1006eae0 — CShotgun_SuicideShot

При любом ненулевом clip обнуляет health владельца, вызывает его death callback и отправляет PlaySFX с position по значению. При exact clip0 проигрывает empty-sound helper, выставляет retry time и хвостовым переходом вызывает scripted Stop.

Полное тело `[1006eae0,1006eb6a)`,138B; thiscall W, обычный RET только в loaded branch; empty branch заканчивается **indirect JMP**. CMP DWORD W1e4,0: отрицательные значения, включая−1/INT_MIN, также входят в loaded branch. Нет alive/rules/sprint/timer guard, ammo расхода или DEC clip.

Loaded: currentP.pev.health164=raw0. Затем **fresh P** и virtual6c(P.pev,1), два DWORD/RET8. Первый аргумент — собственный текущий pev как attacker, второй raw1, а не damage amount или player pointer. Actual Player binding100e59f0 — существующий Killed entry с собственной MP/SP death policy. Нельзя заменить callback простым health store или считать весь death path безусловно одинаковым.

После Killed вновь P=[W160]. PUSH1 (sendToAll), PUSH P (source), SUB ESP,12 резервирует XYZ. PUSH ESP перед virtual104 — **единственный hidden output argument**, callee RET4. Вызов Player104=1000d5a0 заполняет именно эти12 байт как origin+view_ofs. Два уже staged DWORD source/sendToAll не принадлежат vector getter. Source P сохраняется до vector callback; callback, который сменил W160, не меняет этот уже подготовленный source argument. Возвращённый EAX getter здесь не используется как position pointer.

Затем PUSH1, PUSH0, PUSH literal101b920c (`weapons_new/shotgun/shoot.wav`). Реальный cdecl10116a40 получает **восемь DWORD**: `(path,operation0,byteArg1,x,y,z,savedSourceP,sendToAll1)`. Cleanup32 снимает одновременно три новых scalar arguments и ранее staged20 bytes. Канонический C показывает только первые3, это не полный ABI. Sender формирует PlaySFX; MP policy может самостоятельно заменить XYZ через source virtual228. Wrapper не гарантирует доставку, playback, наличие файла или визуальное действие. Return EAX — sender result, без нормализации, clip остаётся исходным.

Empty: вызвать W.virtual190() без args; actual1011e4a0 выбирает empty/noclick sample и очищает свой latch, что остаётся support. После callback fresh G/time, ECX=W, **fresh W.vptr загружен в EAX до timer store**. CVTPS2PD + double0.25@101a1e18 → CVTPD2PS, W1b0. POP ESI восстанавливает caller ESI. Затем JMP DWORD[EAX+17c] с исходным caller return address/stack, не CALL с новым return address. Actual Slot17c=1006e9f0 и полный Stop входит в этот пакет. Произвольные overrides зависят от сохранённого vptr; native не перечитывает vptr после W1b0 store. Нет последующего return/cleanup в исходном entry.

## 0x1006eb70 — CShotgun_AimToggle

Переключает байт состояния прицела по pressed bit и настройке ironsights_toggle, предварительно проверяя три таймера и состояния оружия.

Полное тело `[1006eb70,1006ec2b)`,187байт,slot1ac. Один now snapshot; future-only W1cc/W1d0/W1d4 gates, W128==0,W140==0 и BYTE[P+22b0]&0x40. Никакой проверки heldbutton или tertiary input здесь дополнительно нет. CVarGetFloat1022302c("ironsights_toggle") cdecl, ST0 округляется FSTPfloat32. Nonzero либо NaN разрешает toggle. При ordered±0 toggle допустим только если fresh BYTE W178==0: режим удержания этим вызовом только включает прицел. После callback W178 читается заново; старое ненулевое значение, включая255, нормализуется в0, нулевое —1. Запись BYTE до virtual12c (старый0) либо130 (старый!=0). Старшие24bits W178 остаются прежними. Собственные deadlines здесь не назначаются; callback effects сохраняются. Нет универсального EAX return.

## 0x1006ec30 — CShotgun_WeaponIdle

Всегда копирует глобальное направление в локальный буфер, после чего при свободных состояниях запускает idle-анимацию и назначает время следующего idle по её фактической длительности.

Полное тело `[1006ec30,1006ecef)`,191байт,slot1c4. Первый вызов100dfea0(P,&localVec,0x3db27eb6) имеет два DWORD и RET8; известный helper лишь копирует G+28/2c/30, игнорируя receiver и второй параметр, EAX=out. Это не raytrace/autoaim; локальная копия после вызова не используется. Затем читаются свежие time/поля: future-only W1d8/W1cc/W1d0 относительно одного snapshot и W128==0,W140==0. Нет собственного gate на pending/reload/clip. BYTE W178 выбирает animation198(0 или15,1,0). Свежий P.weaponanim DWORD staged до GetModelPtr так же, как в Frame; duration1000f390 использует его, не исходную константу0/15. ST0 duration затем x87 FADD свежего now и FSTP W1d8; в caller нет дополнительного промежуточного округления duration, однако известный callee уже возвращает float32 через FLD. Другие deadlines не записываются. Полный native slot binding не доказывает конкретную runtime достижимость при id4 — см. пределы sharedtail выше.

## 0x1006ecf0 — CShotgun_InventoryChainIndex3

Returns the native integer inventory-chain index3 through actual virtual slot180h.

Complete6-byte body [1006ecf0,1006ecf6): MOV EAX,3; RET. No receiver access, arguments, calls or memory side effects; arithmetic flags unchanged. It is not a suicide animation index or boolean capability. Previously reviewed consumer100e2410 has the independently reread/raw-pinned28-byte prefix [100e2410,100e242c): CALL[weapon.vptr+180] immediately followed by MOV ESI,[player+EAX*4+2514]. This establishes use as a complete inventory index, distinct from ItemInfo slot5, position0 and weapon id4. This packet does not re-review the rest of that consumer or claim exhaustive callers.

## 0x1006ed10 — Export_weapon_shotgun_Factory

Original PE export weapon_shotgun ordinal834 forwards directly to the CShotgun private-data factory.

Complete5-byte JMP1006ca00, no wrapper CALL or extra frame. Original export name, ordinal and address arrays plus relative displacement are independently pinned. Inherits factory's caller argument mutation, existing-private branch,204h allocation and unsafe NULL paths. It does not call Spawn or directly choose an alternate model.
