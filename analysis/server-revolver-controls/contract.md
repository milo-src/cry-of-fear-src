# CRevolver — разбор оставшихся обработчиков оригинала

PASS284. Двадцать ранее pending функций server hl.dll:6496 native bytes/1548 instructions. Четыре другие собственные функции класса (Primary10064c60,Reload10065270,Save1011f380,Restore1011eb60) уже REVIEW и остаются support-only. В каждом выбранном entry прочитаны все C/native инструкции; это не утверждение о готовых собираемых исходниках или полной runtime parity игры.

## Быстрая навигация

- Создание и идентичность:10063a80,10063c90,10065d80,10065da0; [RTTI, ABI и native descriptors](audit-identity.md).
- Извлечение/убирание, прицел, ресурсы, Spawn:10063bc0,10063d10,10063de0,10064070,10064b90,100657a0; [audit A](audit-a.md).
- Кадровая логика, фактический перенос патрона, движение оружия, toggle/idle:10064320,10065c10,10065ce0; [audit B](audit-b.md).
- Планирование вставки и поворот барабана, melee и scripted действия:10065430,10065660,10065760,100656a0,10065910,10065a90,10065b80; [audit C](audit-c.md).
- Обычный выстрел/начало Reload: [прежний разбор](../weapons/ranged.md); сериализация: [weapon persistence](../server-weapon-persistence/contract.md). Старые карточки не переписываются и не считаются новыми. Глубокая проверка Primary/Reload по native остаётся отдельной задачей.

## Чтение и важные связи

W=this weapon; WV=[W+4],P=[W+160],PV=[P+4],G=[10223188],S=[G+98]. Адреса и offsets hexadecimal, обычные численные параметры decimal. Не переносить одинаковые смещения между структурами. Vtable101b703c,18 overrides/118 slots проверены с actual parent101a7804; CRevolver RTTI и пять exports закреплены. Свой Fidget отсутствует: slot1d4 унаследован. Gameplay flags1fc/1fd/1fe имеют BYTE-доступы и WORD clear первых двух; serializer BOOLEAN12 работает четырьмя байтами и создаёт перекрывающиеся диапазоны — эти особенности описаны отдельно.

ReloadInsert планирует BYTE1fe и time200, но не переносит ammo. Frame при strict now>time200 сначала снимает flag, затем проверяет reserve!=0 и signedclip<5, увеличивает clip/уменьшает reserve, вызывает TabulateAmmo и посылает AmmoX. Early reload end и full-cylinder end имеют разные Think/scheduler/deadline пути. Reset/SetCylinder проверяют InfiniteAmmo BYTE P21ea; rotation — wrapping int32 clip*72, затем signed conversion в player vuser4.z, не view angles. Поэтому нельзя заменить связку одним обработчиком пополнения clip.

Обе функции прицела перечитывают четыре script key; четыре deadlines выставляются одним MOVUPS16B после time+double0.3. ItemInfo id21, slot4 и inventory index1 — разные величины. Native ammo literal хранит non-ASCII bytes без доказанной кодировки. Melee этой модели не читает stamina: эффект внешнего Player::WeaponMelee рассматривается отдельно. Jump-exit duration узнаётся до смены animation, в других motion-путях после неё; порядок сохранён.

Проверки интерпретируют захваченные инструкции с явными внешними mocks, DLL никогда не исполняется. Четыре набора:3678cases/239865steps/1546of1548instructions; две CRTsqrt calls в Frame остаются static-only. Один Spawn script loop ограничен числом шагов;16 NULL-pev fault cases входят в identity total. Все runtime, floating-exception, resource, network и caller-reachability ограничения перечислены в audit и fixtures docs. [verify.py](verify.py) независимо проверяет PE/источники/REA/fixtures; [evidence.json](evidence.json) закрепляет SHA и происхождение; [notes.json](notes.json) создаёт20 карточек каталога. Percent source reconstruction остаётся not_assessed.

## 0x10063a80 — CRevolver_ResolveOrCreatePrivateData

Resolves existing private data or allocates208h bytes and binds the actual CRevolver vtable and entvars pointer; returns the private pointer.

Complete92-byte cdecl body [10063a80,10063adc), one caller-owned argument slot, plain RET. Incoming pev copied to ESI and back to the argument slot. NULL input calls CreateEntity via10222f9c; nonNULL result supplies pev=edict+80h. Resolved pev replaces caller argument, then pev+20c is dereferenced. A NULL CreateEntity result is not safely returned: original dereferences address20c. NonNULL edict with existing privateData+7c returns it without allocation, vptr rewrite or pev assignment, leaving caller argument=resolved pev.

Otherwise PvAllocEntPrivateData via10223044(edict,208h), caller cleans8. Returned pointer replaces caller argument. Nonzero result receives vptr101b703c and object+4=pev; no base constructor, Spawn, clip or deadlines initialization occurs. Failed allocation zeroes EAX and still stores pev at address4. EBP/ESI restored, EBX/EDI unaffected. Symbolic fixtures preserve those faults/low-address writes without executing the DLL.

## 0x10063bc0 — CRevolver_DeployWithFirstBodyAndModelSelection

Сбрасывает движение и два флага перезарядки, нормализует специальное состояние, при первом извлечении переносит clip в body и выбирает модель перед общим Deploy.

Полное тело `[10063bc0,10063c86)`,198 байт. ECX=W, no args, plainRET, ESI сохраняется; наружу передаётся полный EAX1011c1a0. Native порядок: XOR EAX; CMP W140,666; W128=0; SETE AL; **WORD W1fc=0**; CMP clipW1e4,−666; W140=полный0/1 по прежнему сравнению; при clip−666 записать clip0. WORD затрагивает ровно bytes1fc/1fd: InsertBullet1fe и byte1ff сохраняются. MOV/SETE не подменяют flags последующих branches. Иные отрицательные clip остаются прежними.

Затем загрузить idW168 и P; проверить BYTE[P+3f4+id] с modulo32 адресной арифметикой без bounds. При ненуле ничего не переписывать. При нуле поставить byte1, затем свежий WV.body114=текущий clipW1e4. Это именно BYTE stride1, не4 из serializer. Здесь нет hint callback или WeaponBody sender; indexed latch и body устанавливаются до любого внешнего rules/Deploy callback. Отказ общего Deploy их не откатывает.

Свежий R: NULL либо virtual20()==0 ведут в обычную ветвь; любой ненулевой полный EAX ведёт прямо к police model. В police ветви view=`models/weapons/revolver/v_revolver.mdl`101add64, player=`police/models/weapons/revolver/p_revolver.mdl`101b72a8. Global10222f10 здесь вообще не читается. В обычной ветви свежий DWORD10222f10==0 выбирает тот же обычный view, иначе `models/weapons/revolver/v_revolver_doctor.mdl`101b7278; player всегда null.mdl101a9af4. Имя doctor доказано literal, но более широкая семантика global этим body не устанавливается.

Вызов1011c1a0(W,selectedView,selectedPlayer,1,`onehanded`101ab5d8,0,0): шесть DWORD, callee RET18h. Callback может менять поля/global; нормализации не повторяются, выбор doctor после rules использует свежий global только на zero-result ветви. Дальнейший helper может заменить view по custom model и выполнить свои сообщения/таймеры, согласно существующему REVIEW. Нет дополнительных guards owner validity, alive, ammo или reload deadline.

## 0x10063c90 — CRevolver_GetItemInfo_AndSetWeaponId

Fills the native ItemInfo output and sets this weapon's id to21; returns DWORD1 with RET4.

Complete113-byte thiscall body [10063c90,10063d01), ECX=W and one stack pointer. It reads V.classname+S before any output writes, including when output aliases W. Exact store order: output18=name pointer;08=101b72d8 ammo literal;0c=50;10=NULL;14=-1;1c=5;00=4;04=0;24=0; W168=21;output20=21;output28=5. These are eleven ItemInfo DWORDs plus one weapon field write. Existing item metadata/layout gives name/primary ammo/maxammo/secondary ammo/maxsecondary/maxclip/slot/position/flags/id/weight respectively. No secondary-ammo lookup or capacity validation occurs here.

The ammo literal is non-ASCII: NUL-terminated bytes f0e5e2eeebfce2e5f0e0. CP1251 interpretation would be «револьвера», but the code stores the exact pointer and does not declare or convert an encoding. Do not substitute a generic SDK ammo string. All12 writes, their order, return channel and stack cleanup are checked. Aliasing output=W+140 makes the final weight5 overwrite W168; output=W+160 makes W168=21 overwrite the earlier ammo-pointer output08. There is no alias guard or final id repair. EBP/ECX/EBX/ESI/EDI preserved; EDX contains the resolved name pointer. NULL/invalid output behavior is not sanitized or exhaustively modeled.

## 0x10063d10 — CRevolver_HolsterAndClearThink

Проигрывает анимацию2, назначает игроку задержку0.5 и всегда снимает Think; при ненулевом suicide state выполняет fade и условное обнуление fuser3.

Полное тело `[10063d10,10063dde)`,206 байт. PlainRET, EBP/ESI сохранены. Первым W.virtual198(2,1,0), три DWORD/RET0ch. После callback свежие G.time и P: `float32(float64(float32time)+double0.5@101a1e48)`→P308. Далее CMP W140,0; **безусловный MOV W78=0**; JE использует flags предыдущего CMP, поскольку MOV их сохраняет. Поэтому Think снимается также при W140==0, а W148 на этом пути сохраняется.

При ненулевом W140 очистить W148, затем W140. RGB local(128,128,128), cdecl10119c00 `(fresh P,&RGB,0.5f,0f,255,0)`, cleanup24 bytes. Callback видит уже очищенные Think/state/count. После него fresh P/PV, UCOMISS(PV260,10f),LAHF,TEST AH44,JP: store0 только при ordered exact10. NaN и остальные значения сохраняются. Timer и поздний fuser3 могут относиться к разным owners при callback mutation; повторного W140 guard нет.

Нет local resets InsertBullet/reload bytes, clip, aim или четырёх weapon deadlines. На пути без fade EAX остаётся P pointer; fade путь LAHF перезаписывает AH свежего P pointer, поэтому residual EAX не bool и не стабильный returned pointer. Engine/ScreenFade ошибки не дают rollback.

## 0x10063de0 — CRevolver_ExitIronSightsAndBroadcastDeadlines

При выходе заново читает четыре настройки прицела, отправляет reset сообщений, возвращает серверный vuser2.x к90 и одним SIMD store назначает четыре одинаковых deadline.

Полное тело `[10063de0,10064068)`,648 байт. ECX=W, no args, plainRET, EBP/ESI сохраняются. Нет entry guard по старому aim, ammo, reload, cooldown или NULL owner.

По порядку четыре keys: ironsight_forward101aec48, ironsight_right101aec5c, ironsight_up101aec6c, ironsight_zoom101aec7c. Каждый lookup100dff70 получает current P в ECX и два stack DWORD `(key,S+W110)` с wrapping32 сложением, callee RET8. Первый EAX сканируется до NUL без NULL/length checks; empty оставляет прежнее поле. Nonempty вызывает **второй lookup** с заново прочитанными P/G/S/script. Второй string используется для conversion без повторного nonempty test. Borrowed shared token и диагностические пути относятся к существующему parser contract, не новому REVIEW.

Первые три вторых результата проходят cdecl1016f5ec, один char*, ST0→FSTPfloat32 в W17c/180/184, cleanup4. Это не wchar_t и не integer cast из Ghidra. Zoom через cdecl1016b55e даёт полный DWORD EAX→W188 после cleanup4. Нет local clamp/errno/end-pointer/finite validation. Exit сохраняет перечитанные настройки, не обнуляет поля. Глубокие CRT locale/grammar/traps находятся за этой явно указанной границей.

IronSights engine API: MessageBegin10223000 `(1,id[10226668],0,fresh P.PV.edict)`, три WriteCoord1022301c(raw0), два WriteByte10223008(0), MessageEnd10223004. Потом отдельный fresh-recipient Begin `(1,id[102265cc],0,P.edict)`, Coord350f(raw43af0000),Byte0,Byte0,End. Ранее проверенная registry связывает эти globals с IronSights и CameraZoom; здесь фиксируются полные engine arguments, не исполняется client decoder.

Stack cleanup намеренно объединён: первый Begin ADD ESP0ch оставляет slot под три Coord; два Byte arguments остаются до следующего Begin. Второй Begin ADD ESP18h, затем Coord slot и два Byte args снимаются0ch перед End. Это cdecl chain, не дополнительные параметры MessageEnd.

После второго End fresh P.PV274=vuser2.x получает90f; затем virtual198(17,1,0). Лишь после animation BYTEW178=0, high24bits сохраняются. Fresh G.time→CVTPS2PD→ADDSD double0.3@101a1378→CVTPD2PS, одно округление кfloat32. **SHUFPS xmm0,xmm0,0; MOVUPS XMMWORD[W1cc],xmm0** записывает одинаковые значения в W1cc/1d0/1d4/1d8 одним16-byte native store. Нельзя описывать четыре раздельных callback-visible stores или duration-based idle. GetModelPtr/duration здесь отсутствуют; никакого дополнительного time snapshot после вычисления нет. MOVUPS допускает unaligned адрес; атомарность по отношению к другим потокам не заявляется. Последний EAX=G pointer, не status. P308 непосредственно не меняется.

## 0x10064070 — CRevolver_EnterIronSightsAndBroadcastDeadlines

Читает параметры прицела, посылает их текущему владельцу, численно преобразует zoom для серверного поля и включает прицел с sequence15 и общим четырёхкомпонентным deadline.

Полное тело `[10064070,10064317)`,679 байт. Все инструкции отдельно прочитаны; это не предположение о сходстве с Exit или другим оружием. ECX=W, plainRET, no stack args; EBP/ESI сохраняются. Локальных guards нет.

Все четыре lookup блока полностью подтверждены: forward→right→up→zoom; first NUL scan, optional fresh second lookup, три ST0→float32 stores и один full EAX integer store. Empty first сохраняет старое значение, changed/empty second всё равно преобразуется. Calls используют свежие owner/script/pool; нет общего immutable snapshot файла.

IronSights Begin `(1,id,0,current P.edict)`; Coord(W17c),Coord(W180),Coord(W184),Byte(full W188),Byte1,End. Каждый последующий параметр читается отдельно после предыдущего engine callback. Wire low8 zoom не означает байтовую ширину серверного integer. Далее CameraZoom на заново прочитанного recipient: Coord350,Byte0,Byte0,End. Cleanup0ch/18h/0ch отдельно подтверждён native.

После последнего End fresh P, затем MOVD freshW188/CVTDQ2PS численно преобразует **signed int32** zoom в float32, storePV274=vuser2.x. Это не bitcast/low8; zoom может отличаться от ранее отправленного значения из-за callback. Затем virtual198(15,1,0), BYTEW178=1, fresh G.time+double0.3→float32, SHUFPS0 и единственный MOVUPS16B→четыре deadlines1cc..1d8. Старшие bytes aim сохраняются. Никаких ModelPtr/duration и fixed animation-length deduction, P308 store или проверки результатов сообщений здесь нет. Остаточный EAX=G; изменения до внешнего отказа не откатываются.

## 0x10064320 — CRevolver_ItemPostFrame

Кадр обслуживает отмену вставки патронов, подготовку особого действия, удерживаемое прицеливание, запрос перезарядки и анимации движения; затем независимо завершает отложенную вставку одного патрона, уведомляет клиента AmmoX и вызывает общий обработчик оружия. Это последовательность независимых блоков с повторными чтениями, а не взаимоисключающий switch.

Полный диапазон `[10064320,10064b81)`, 2 145 байт. Сначала при BYTE W1fc!=0, W1fd==0 и младшем бите BYTE[P+22b0] ставится W1fd=1. Условий числа патронов нет. Затем W140==2 вызывает `10119c00(P,&black,.5,.5,128,0)` с локальным нулевым RGB и six-DWORD cdecl. После вызова владелец читается заново. При pressed DWORD22b0 & 0x801 счётчик W148 увеличивается с wrap32. Два RNG(5,9) преобразуются как signed integer в float и передаются в обратном порядке в `10119de0(fresh PV+8,float(second),float(first),.15,2)`. Часть аргументов shake лежит на стеке уже во время RNG; ADD ESP,1c после третьего RNG(0,2) завершает общий cleanup. Если этот RNG вернул ровно2, дополнительный RNG(0,15) формирует pitch90+result для `100fc9f0(fresh PV.edict,0,"weapons/mobile/punch_swing.wav",1,.8,0,pitch)`. Signed W148>=W144 вызывает virtual17c. Никакого насыщения счётчика нет.

После возможных callbacks W140 перечитывается. При W140==1 сохраняется исходное W128. Если оно ненулевое и now строго больше W12c, primary получает f32(double(now)+.33), idle — f32(double(fresh now)+.35), W128=0, motion deadline — f32(double(fresh now)+.33), затем animation14 через virtual198 `(14,1,0)`. Иначе повторная строгая проверка срока допускает смену W140=2 и virtual178 только при сохранённом исходном W128==0. Значение W128==2 не сбрасывается отдельным универсальным правилом. Subsequent blocks may observe state changes from any called method.

Блок удерживаемого прицеливания требует W128==0, W140==0 и один snapshot now, строго превышающий все W1cc/1d0/1d4. Все эти JBE пропускают работу при равенстве и unordered NaN. Далее CVarGetFloat("ironsights_toggle") возвращается через ST0 и округляется FSTP float32. Только ordered exact zero (включая -0) допускает отпускание: свежий BYTE W178 должен быть ненулевым, а объединение свежих PV184, P22b4 и P22b0 не должно содержать bit0x40. BYTE W178=0 публикуется до virtual130. Nonzero/NaN CVar не входит в эту ветвь. Own reload W1fc здесь не проверяется.

Запрос BYTE W1a4 обслуживается при свежем P1ee8==0, W128==0 и W140==0. Один snapshot времени сравнивается с P1ee4 и W1cc/1d0/1d4; здесь JA отсекает только ordered future, поэтому равенство и masked NaN допускаются. Если свежий BYTE W178 ненулевой, очищается только W178 и вызывается virtual130, а запрос остаётся. Иначе W1a4 очищается до virtual1c0. В этом блоке нет проверки W1fc, W1f0 или clip.

Далее P кэшируется в EDI; горизонтальная скорость вычисляется из float32 PV20/PV24: отдельные MULSS, ADDSS, расширение суммы в double, SQRTSD и округление в float32. Сохранённая начальная скорость используется далее независимо от повторного расчёта. Альтернативный CALL1016be90 при `0 > sumSquares` расположен в 100646b0; при обычном входе это не достижимо для суммы квадратов под masked exceptions. NaN не выбирает этот CALL. Весь блок движения пропускается при DWORD W1f0!=0, W140!=0, W128==2 либо отсутствии strict now>primary. W1f8 (rotation) не является этим gate.

`100f5da0` JustJumped вызывается на кэшированном EDI. При ненулевом результате, свежем iron BYTE0 и strict now>tertiary состояние0 становится5 до animation12. Затем читается actual fresh player weaponanim PV21c; его DWORD остаётся staged на стеке, пока GetModelPtr10223070 получает только WV.edict. После ADD ESP,4 возвращённый model ставится перед staged sequence, а duration1000f390 получает ровно `(model,actual sequence)` cdecl. Его известный float32 результат через ST0 снова сохраняется FSTP float32. Primary = f32(double(now)+double(duration)*.5), motion deadline = f32(fresh now+duration). Запрошенный номер animation12 не подставляется вместо actual PV21c.

Если jump/iron/tertiary gate не прошёл, а W128==5, порядок другой: actual sequence, GetModelPtr и duration читаются **до** animation14. Float duration сохраняется перед callback animation14; затем primary и idle получают fresh now+saved duration с отдельными чтениями времени, W128=0 записывается перед idle. Если jump gates прошли, но W128 уже не0, эта exit-ветвь не выполняется.

Старт движения требует ordered savedSpeed>0, свежий PV1a8 bit0x40000 и W128 не1/5. W128=1 устанавливается до animation12. Actual duration берётся после animation; primary и W12c получают **полную**, не половинную длительность, с отдельными float32 additions и чтениями времени. Secondary/idle здесь не меняются.

Loop перечитывает P/PV; требует bit0x40000, savedSpeed>0, state1 и strict now>W12c. Скорость повторно вычисляется из свежих PV20/24; второй отрицательный CRT fallback — 1006497e. Ordered zero пропускает animation13, но unordered NaN после UCOMISS/LAHF/TEST44/JNP входит в неё. Duration снова опирается на actual sequence после animation; W12c=now+duration. После callbacks обновляется cached EDI для последующего stop. XMM1 явно обнуляется перед stop (ordered-zero branch приходит с уже нулевым XMM1).

Stop использует PV от текущего cached EDI и **начальную** savedSpeed. При отсутствии bit0x40000 скорость не проверяется; при наличии COMISS(0,savedSpeed)/JB отклоняет положительную скорость и NaN. Далее нужны strict now>W12c и state1. Animation14 и actual duration предшествуют primary=f32(now+duration), W128=0, idle=f32(fresh now+duration). W12c при stop не обновляется. Отрицательная duration может разрешить второй animation loop в том же кадре; никакой встроенной нормализации duration нет.

Последний own-блок начинается в 10064aa7 независимо от предыдущего motion gate. BYTE W1fe должен быть ненулевым, now строго больше float W200 (равенство/NaN исключаются). Индекс W1dc и владелец W160 кэшируются **до** очистки BYTE W1fe. Затем проверяются DWORD reserve по `[cached P+cached index*4+2540] != 0` и signed clip W1e4<5. Отрицательные reserve и clip не отвергаются. Индекс не валидируется. Если gate провален, флаг уже очищен и возврата состояния нет.

При успехе clip увеличивается wrap32, записывается до декремента reserve по ранее вычисленному owner/index. Эти операции могут alias друг друга; native не обеспечивает независимость полей. Затем свежий P передаётся в известный `100f5eb0` TabulateAmmo: он обновляет 14 legacy mirror counters, а не выдаёт боеприпасы. После него снова читается P/PV.edict для MessageBegin10223000 `(MSG_ONE=1,[102264e8],0,edict)`. Существующий native usermessage registry связывает global102264e8 с **AmmoX, размер3**. Это именно WriteByte10223008(index) + WriteShort10223010(count), а не два byte.

Индекс WriteByte читается после MessageBegin; затем индекс перечитывается после WriteByte, объединённый ADD ESP,14 очищает аргументы Begin+Byte, владелец читается ещё раз. Текущий reserve по этому новому сочетанию owner/index signed-clamp-ится в диапазон0..254 и передаётся WriteShort; ADD ESP,4, затем MessageEnd10223004. Поэтому изменения owner/index внутри разрешённых callback boundaries могут привести к сообщению о другом слоте, чем фактически изменённый в начале. Поздний callback может заново поднять W1fe — повторной очистки нет. Исключения/ошибки внешних функций не сопровождаются rollback.

Безусловный финал `1011d560(this)` идёт после tail и сохраняет полный возвращённый EAX. Общий frame, Primary10064c60 и Reload10065270 — ранее REVIEW support, в новый счётчик не включаются. Вся политика дальнейшего вызова Idle не выводится только из наличия его slot1c4.

## 0x10064b90 — CRevolver_Precache

Загружает выбранный обычный/doctor view, custom модели, условную police model, остальные pickup/shell модели и два звука, сохраняя полный shell index.

Полное тело `[10064b90,10064c3d)`,173 байта. PlainRET, ESI сохраняется. Самый первый CMP global10222f10,0 и CMOVE выбирают обычный101add64 либо doctor101b7278 view. Этот выбор независим от будущего rules результата, поэтому doctor precache и police deploy могут выбирать разные default views; поведение не исправляется эвристически.

10116990(selectedView), затем fresh W16c nonzero→10116940, затем fresh W170 nonzero→10116940. Первый custom handle читается после model callback до cleanup4. Pooled adapter cdecl переписывает caller-owned argument offset→fresh S+offset и tail-forwards, result не проверяется. Затем fresh R; если ненулевой, virtual20; любой полный nonzero EAX→10116990(police101b72a8), cleanup4.

Далее всегда models/weapons/revolver/w_revolver.mdl101b7224, models/null.mdl101a9af4, models/shell.mdl101ab528. PUSH следующего argument models/w_9mmclip.mdl101aec10 выполняется **до** store полного shell EAX→W204; затем CALL10116990(clipmodel). Следовательно clipmodel callback уже видит shell index, даже если индекс0; его собственный result не заменяет W204. Затем sound10116a30 weapons/item_get.wav101ab53c и weapons/revolver/revolver_fire.wav101ad0d4. Эти последние четыре model плюс два sound arguments убираются одним ADD ESP18h. Нет shotgun shell/insert/pump ресурсов и aggregate success. Остаточный EAX — последний sound result. Локальных retries, rollback и abort-on-failure нет.

## 0x10065430 — CRevolver_ReloadInsert

Продолжает анимацию вставки патрона, выставляет delayed-insert flag/time либо завершает цикл перезарядки одним из двух разных путей. Само тело не переносит патрон из reserve в clip.

Полный диапазон `[10065430,1006563e)`, 526 байт. Thiscall ECX=W, stack arguments нет, plain RET, ESI сохраняется. Сначала сохранить index=W1dc, owner=W160 и сравнить **signed DWORD** `[P+index*4+2540]` с0. Index не ограничен, арифметика адреса wrapping32; проверок P нет. Если reserve<=0, сразу early end. При reserve>0: ненулевой BYTE W1fd плюс signed clip W1e4>0 также дают early end. InfiniteAmmo здесь не читается. Отрицательный clip не удовлетворяет условию want-to-end даже при ненулевом flag.

Early end: взять текущий vptr, очистить **WORD W1fc** (ровно два байта1fc/1fd, сохранив1fe/1ff), W128=0, затем virtual198(10,1,0), RET0c. После анимации fresh P→RequestNamedAnimation100ea240(`revolver_reload_end`@101b72fc,0), RET8. После named callback fresh vptr, **W78=10065760 SetCylinder до** virtual8(0.3f/raw3e99999a), RET4. Лишь после scheduler fresh G.time+1.0f через ADDSS, SHUFPS broadcast и один MOVUPS16 записывают W1cc/1d0/1d4/1d8. EAX остаётся свежим G. Callback mutation W78 после назначения не отменяется. Этот путь не очищает insert flag W1fe и не устанавливает ammo/clip/body самостоятельно.

Продолжение: ECX=clip snapshot. Signed clip<5, включая отрицательные, выставляет BYTE W1fe=1 и `W200=float32(float64(G.time)+double0.5)`. При clip>=5 прежние W1fe и W200 сохраняются. Далее `CMP ECX,4; JA` — **unsigned** dispatch: только значения0..4 идут через таблицу `10065640` из пяти DWORD. Цели по порядку `10065500,10065515,1006552a,1006553f,10065554`; таблица лежит вне полного primary диапазона и закреплена raw отдельно. Для clip k=0..4 current WV.body114=k+1, потом fresh vptr virtual198(sequence=k+5,1,0). Все остальные DWORD, в том числе отрицательные signed, пропускают эту анимацию и body store, но не дальнейшие действия.

Общий путь вызывает named100ea240 на **fresh P**, string `revolver_reload_insert`@101b7310,0. Затем fresh G.time+1.0f/ADDSS записывается fresh P4f4. Заново сравнить текущий signed clip с5, затем загрузить fresh G.time и vptr; вычислить float32(time+double0.83@101ae0b0), SHUFPS/MOVUPS16 в четыре deadlines. FP/move инструкции сохраняют flags ранее выполненного CMP. Если clip<5, virtual8(0.83f/raw3f547ae1), RET4, без переназначения W78; наружу остаётся полный EAX scheduler. Deadline double0.83 и scheduler float0.83 — разные native константы, не надо заменять одной промежуточной арифметикой.

При позднем clip>=5 очистить WORD1fc и DWORD128, animation10, fresh P named reload_end, **после named callback W78=0**. Затем новый fresh G.time+double0.83 и второй MOVUPS четырёх deadlines; EAX=G. Это не early end: SetCylinder не назначается, scheduler0.3 не вызывается, а insert named/P4f4 и первые deadlines уже произошли. Animation/named callbacks могут изменить clip между initial dispatch и late decision; старый clip определяет body/sequence, свежий — финальную ветку. Ни один путь не проверяет NaN времени, не останавливается по ошибочному return callback, не уменьшает ammo и не увеличивает clip. Owner/vptr/global перечитываются именно на указанных границах; нет lifetime/reentrancy защиты.

## 0x10065660 — CRevolver_ResetCylinder

Условно сбрасывает сохранённый поворот барабана и player vuser4.z, затем назначает ReloadInsert и планирует следующий callback.

`[10065660,1006569b)`,59 байт. ECX=W, no stack args, plain RET. Один раз загрузить P в EAX. Если BYTE P21ea==0: W1f8=0, затем из сохранённого P взять V и записать V294 raw0. При любом ненулевом BYTE эти два stores пропускаются. На обоих путях fresh vptr, **W78=10065430 до** virtual8(1.3f/raw3fa66666), RET4. Full EAX scheduler остаётся наружу. Собственных clip/ammo/reload/time writes нет, P повторно после callback не читается. Здесь callback ставится перед scheduler, в отличие от melee и scripted Start.

## 0x100656a0 — CRevolver_SecondaryMelee

При доступных cooldown/flags назначает отложенный Player::WeaponMelee, запрашивает body animation и проигрывает оружейную последовательность20.

`[100656a0,10065756)`,182 байта. ECX=W, no args, plain RET, ESI сохраняется. Один cached float G.time в XMM1 сравнивается отдельно с W1cc и W1d0; COMISS/JA отсекает только ordered deadline>time. Equality проходит, NaN в deadline/time проходит при masked exceptions. Затем полный DWORD W128, DWORD W140 и **BYTE** W178 должны быть0. **Stamina P21f0 не читается**, ammo/clip/reload/health также не проверяются этим телом. Не переносить stamina gate shotgun по похожему имени действия.

На разрешённом пути current P.virtual8(0.3f/raw3e99999a), RET4; **после scheduler fresh P78=100f9790**. Это ранее REVIEW CBasePlayer::WeaponMelee, не shotgun-specific100e8b40. Затем ещё fresh P→100ea240(`pistol_melee`@101af184,0), RET8; только **после named** fresh W vptr virtual198(20,1,0), RET0c. После animation fresh G.time+1.0f/ADDSS последовательно W1d8,W1d0,W1cc. W1d4 не записывается. На раннем return EAX остаётся начальным G; на completed — последним G. Scheduler callback может сменить owner: вызванный scheduler и записанный Think не обязаны относиться к одному P. Отсутствие local stamina store/guard не объявляет отсутствие эффектов внешнего WeaponMelee.

## 0x10065760 — CRevolver_SetCylinder

При выключенном InfiniteAmmo вычисляет угол из текущего clip, сохраняет целочисленный поворот и числовое float представление в player vuser4.z.

`[10065760,10065794)`,52 байта. ECX=W, no args, plain RET; EDX=P snapshot. BYTE P21ea!=0 даёт немедленный return, EAX вообще не записывается телом. При нуле загрузить clip в EAX, LEA `(clip+clip*8)` затем SHL3 дают **32-bit wrapping clip*72**. Сначала DWORD result→W1f8, затем MOVD/CVTDQ2PS преобразует signed int32 результата в float32, store→[saved P.pev+294]. EAX к возврату — P.pev pointer. Нельзя считать clip unsigned float, умножать сразу в float или clamp к0..5/360: отрицательные, огромные и overflowing values сохраняют native wrap и signed conversion. Scheduler, Think reset, ammo transfer и body114 здесь отсутствуют.

## 0x100657a0 — CRevolver_Spawn

Создаёт pickup с id21, исходными правилами ammo/sentinel, body из clip, kick3.15 и inventory-флагом, после чего хвостовым переходом вызывает FallInit.

Полное тело `[100657a0,100658d3)`,307 байт. Native tail E9→1011d150 без собственного RET. До перехода ECX=W, ESI восстановлен, ESP содержит исходный return address; окончательный EAX/возврат относятся к внешнему FallInit.

Сначала WV.classname=literal weapon_revolver101b7214−S modulo32, без AllocString; затем virtual30 Precache. Fresh W170 выбирает custom S+offset или default w_revolver101b7224; SetModel10222f50(freshWV.edict,model). **Id21 ещё не назначен при SetModel**. После callback взять WV в ECX, cleanup8; W168=21,W158=0,W15c=0,BYTEW13c=1. High24bits последнего поля сохраняются.

Cached WV.frags168: COMISS(frags,0)/JBE отправляет zero/negative/NaN в default. Только orderedpositive→CVTTSS2SI, truncation кнулю; positive fraction<1 даёт0, +Inf/positive overflow→80000000 при masked exceptions. Default UCOMISS(frags,−2)/LAHF/TEST44/JP: только exact ordered−2 записывает clipW1e4=−666; иначе clip остаётся прежним. Default ammo=5. DWORD результата→W1f4, затем прочитать текущий clip; W198=raw4049999a (float32 ближайший к3.15), cachedWV.body114=clip. Ни zero clip initialization, ни clamp capacity не добавлять.

CMP scriptW110,0; безусловно BYTEW107=1, сохраняя104..106; JNE использует flags CMP. При нулевом script loop загружает fresh G/S, вычисляет literal inventoryitems/weapons/weapon_revolver.txt101b724c−S и пишетW110; JE использует flags SUB. S==literal без внешнего изменения даёт no-progress loop. Уже ненулевой W174 override не спасает его, поскольку читается только после выхода. Ненулевой первоначальный script пропускает loop. Затем fresh nonzero W174 заменяет W110.

В конце **свежий** WV получает renderfx160=99; W10c=default world literal−freshS даже при custom SetModel. До этой fresh загрузки ECX из cachedWV уже мог быть перезаписан script arithmetic, поэтому перенос старого cached pointer в конец недопустим. Внутри этого участка внешних callbacks нет; fresh loads не означают произвольную callback mutation между ними. Затем POP ESI/E9 FallInit. Его отдельный REVIEW описывает дальнейшие bounds/physics/Think; они не являются stores этого wrapper. При no-progress script loop tail недостижим.

## 0x10065910 — CRevolver_SuicideStart

Запускает scripted sequence с отложенным SuicideShot, счётчиком нажатий, ScreenShake/Fade, hint и одним из трёх panic samples.

`[10065910,10065a89)`,377 байт. ECX=W, no args, plain RET; EBP/ESI сохранены. Сначала W.virtual8(4.0f), RET4. После него fresh vptr, **W78=10065b80 после scheduler**, animation21,1,0, RET0c. Затем W148=0 до engine RandomLong102230b0(10,15); full EAX→W144 без clamp. Engine base10222f48 и slot90/off168 закреплены GiveFnptrs bytes; оба RNG calls cdecl.

Два RNG argument slots остаются и перезаписываются duration2.0/radius1000.0. Добавить amplitude12.0,frequency100.0 и pointer fresh P.V.origin8; ScreenShake10119de0 получает пять DWORD `(origin,12,100,2,1000)`, cleanup14h покрывает переиспользованные slots. Потом local color float(255,0,0), fresh P, Fade10119c00 `(P,&color,2.0,0.0,125,0)`, cleanup18h. После Fade fresh P читается ещё до cleanup, его V.fuser3=10.0. Затем fresh G/S и fresh P→hint100f3d90(`suicide`@101aeab4−S modulo32,0), RET8.

Второй RandomLong(0,2), cleanup8. Нативные SUB0/SUB1/SUB1 выбирают panic1@101aeabc, panic2@101aeae4, panic3@101aeb0c; вне0..2 возвращается residual `(result−2) mod32`, пропуская только sound. Sound helper **100fc9f0** получает seven cdecl DWORD `(fresh P.V.edict,channel2,path,1.0,0.8f,flags0,pitch100)`, cleanup1ch; full EAX emitter остаётся наружу. Для third branch flags0 берётся из ставшего нулём EAX. Все текущие pointer reads сохраняются через эффекты; нет собственного store W140, health, clip, либо собственных attack deadlines. Результаты helpers не образуют aggregate success.

## 0x10065a90 — CRevolver_SuicideStop

Снимает scripted состояние, отправляет Fade, условно очищает fuser3 и возвращает оружие анимацией1 с задержками игрока и оружия.

`[10065a90,10065b79)`,233 байта. ECX=W, no args, plain RET; EBP/ESI восстановлены. Recipient P сохранён как аргумент **до** трёх stores W78=0,W148=0,W140=0. Fade10119c00 `(saved P,&local float128/128/128,0.5,0,255,0)`, cleanup18h. После Fade заново P/V; UCOMISS(fuser3,10),LAHF,TEST AH44,JP очищает V260 только при ordered exact10. NaN и другие значения сохраняются.

Fresh vptr animation(1,1,0), RET0c. После callback fresh G.time ADDSS1→fresh P308. Отдельно снова fresh G.time ADDSS1→W1d8,W1d0,W1cc. EAX=последний G. Нет очистки scheduler nextthink самим wrapper, W1d4 не пишется; повторного сброса полей, изменённых Fade/animation callbacks, нет. Owner у Fade, fuser3 и P308 может различаться.

## 0x10065b80 — CRevolver_SuicideShot

При любом ненулевом clip вызывает смерть игрока и SendPlaySFX; при пустом clip проигрывает empty callback, обновляет empty-click deadline и хвостовым переходом вызывает Stop.

`[10065b80,10065c0a)`,138 байт. ECX=W, no stack args. Ненулевой полный W1e4 допускает также отрицательные values. Current P.V.health164=0; затем fresh P.virtual6c(P.V,1), два DWORD/RET8. Concrete Player slot6c→100e59f0, ранее REVIEW Killed. После него **fresh** P сохранить для источника: PUSH sendAll1, PUSH P, SUB ESP0c под XYZ, PUSH ESP и Player.virtual104. Этот virtual имеет только **один hidden output pointer/RET4**; пять следующих DWORD — staged args будущего SendPlaySFX, не аргументы virtual104. Actual Player slot104→1000d5a0 (origin+view_ofs), full support bytes pinned, без нового credit.

Затем PUSH byte1,operation0,path `weapons_new/revolver/revolver_fire.wav`@101adeac, cdecl10116a40 принимает **восемь DWORD** `(path,0,1,X,Y,Z,saved P,1)`, cleanup20h. Source P остаётся тем, что сохранён до position callback; возвращённый EAX getter не используется. Clip не уменьшается и не обнуляется здесь. Full EAX SFX helper проходит наружу через POP ESI/RET.

Clip==0: W.virtual190() (native inherited1011e4a0), после callback fresh G.time повысить до double и добавить0.25@101a1e18, округлить float32→W1b0. ECX=W и fresh vptr EAX загружаются **до** store deadline; POP ESI, затем настоящий **JMP[vptr+17c]**, собственный return address не добавляется. Actual CRevolver17c→10065a90; fixtures проходят из этого tail непосредственно в decoded Stop, а не подменяют его. Final return/EAX относится к Stop. Нет проверок результата empty callback, owner validity или alive.

## 0x10065c10 — CRevolver_SecondaryAttack_AimToggle

Обработчик переключает прицеливание по pressed bit0x40 при готовности таймеров и отсутствии движения/особого действия; после настройки режима прицеливания он дополнительно проверяет младший байт собственного флага перезарядки.

Полный диапазон `[10065c10,10065cd8)`, 200 байт. Один snapshot now проверяет W1cc/1d0/1d4 через COMISS(deadline,now)/JA: ordered future запрещён, равенство и masked NaN проходят. Затем W128==0, W140==0 и BYTE[P22b0]&0x40. CVarGetFloat("ironsights_toggle") — one-DWORD cdecl, ST0 округляется в float32. Nonzero и NaN разрешают переключение. При ordered exact zero разрешён только вход из свежего BYTE W178==0; выход отсюда не делается.

BYTE W1fc проверяется **после** cvar callback; соседние W1fd/W1fe не входят в этот gate, несмотря на пересекающиеся четырёхбайтовые persistence fields. Затем свежий W178 нормализуется в0/1 и публикуется до вызова свежего virtual12c для входа или130 для выхода. Внешний callback видит уже новое значение. Собственных записей attack deadlines нет. Верхние байты и сырые EAX не являются объявленным bool-return.

## 0x10065ce0 — CRevolver_WeaponIdle

Idle сначала безусловно получает в локальный буфер глобальное направление, а затем при истечении собственного idle-срока выбирает обычную или прицельную анимацию и назначает следующий срок по реальной последовательности модели.

Полный диапазон `[10065ce0,10065d7d)`, 157 байт. Первым идёт known100dfea0(P,&localVec,0x3db27eb6), thiscall RET8. Из уже разобранного helper известно: он копирует G forward; это не трассировка и не autoaim, выход здесь больше не используется. Время/состояние читаются после вызова. Проверяется только W1d8 через JA (future отклоняется, equality/NaN проходят), W128==0 и W140==0. Primary/secondary/tertiary, W1fc и ammo здесь не ограничивают Idle.

BYTE W178 выбирает animation0 или16; virtual198 получает `(sequence,1,0)`. После callback fresh P/PV.weaponanim staged до GetModelPtr(WV.edict), затем duration(model,staged actualsequence). Изменение sequence внутри GetModelPtr не меняет уже staged значение. Известный duration helper возвращает float32 через ST0; native FADD с fresh float now и FSTP сохраняют только W1d8. Сроки других атак не пишутся. Достижимость этого callback из конкретного dispatcher требует отдельного callsite evidence и не доказывается этим телом.

## 0x10065d80 — CRevolver_InventoryChainIndex1

Returns the native integer inventory-chain index1 through actual virtual slot180h.

Complete6-byte body [10065d80,10065d86): MOV EAX,1; RET. No receiver access, arguments, calls or memory side effects; arithmetic flags unchanged. It is not a suicide animation index or boolean capability. Previously reviewed consumer100e2410 has the independently reread/raw-pinned28-byte prefix [100e2410,100e242c): CALL[weapon.vptr+180] immediately followed by MOV ESI,[player+EAX*4+2514]. This establishes use as a complete inventory index, distinct from ItemInfo slot4, position0 and weapon id21. This packet does not re-review the rest of that consumer or claim exhaustive callers.

## 0x10065da0 — Export_weapon_revolver_Factory

Original PE export weapon_revolver ordinal832 forwards directly to the CRevolver private-data factory.

Complete5-byte JMP10063a80, no wrapper CALL or extra frame. Original export name, ordinal and address arrays plus relative displacement are independently pinned. Inherits factory's caller argument mutation, existing-private branch,208h allocation and unsafe NULL paths. It does not call Spawn or directly choose an alternate model.

