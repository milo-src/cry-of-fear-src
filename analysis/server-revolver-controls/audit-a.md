# PASS284 A — CRevolver: Deploy, Holster, aim, Precache и Spawn

Полностью прочитаны все шесть canonical C и каждое соответствующее native тело: **2211 байт /535 инструкций**. Оригинальный hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` только прочитан. Это статический разбор исходных машинных инструкций; game/runtime/source reconstruction не заявляются. Игра, ресурсы и исторические пакеты не изменялись.

Смещения hex; обычные численные величины/sequence номера decimal. W=this, WV=[W+4], P=[W+160], PV=[P+4], G=[10223188], S=[G+98], R=[10222ee4]. Vptr101b703c связывает собственные2c/30/12c/130/144/14c и inherited198=1011f5d0. Полная RTTI проверка относится к root identity. Все шесть методов thiscall без stack arguments. Пять заканчиваются plain RET, Spawn — настоящим E9 tail JMP.

Native descriptors отдельно перечитаны: body114, renderfx160, frags168, fuser3 260, vuser2 274; player m_bFirstDeploy3f4(count33,type12 decimal); weapon m_flKickPerShot198. ITEM128/140/148 — m_iSprintState/m_iSuicideState/m_iSuicideButtonsPressed. Собственные save records1021b590..5d0: m_bReloading1fc, m_bWantToEndReload1fd, m_bInsertBullet1fe, m_flInsertTime200, m_iRotation1f8. Generic serializer type12 имеет ширину4, несмотря на BYTE gameplay и перекрытие описателей; новый pass не меняет уже REVIEW persistence.

## 0x10063bc0 — CRevolver_DeployWithFirstBodyAndModelSelection

Сбрасывает движение и два флага перезарядки, нормализует специальное состояние, при первом извлечении переносит clip в body и выбирает модель перед общим Deploy.

Полное тело `[10063bc0,10063c86)`,198 байт. ECX=W, no args, plainRET, ESI сохраняется; наружу передаётся полный EAX1011c1a0. Native порядок: XOR EAX; CMP W140,666; W128=0; SETE AL; **WORD W1fc=0**; CMP clipW1e4,−666; W140=полный0/1 по прежнему сравнению; при clip−666 записать clip0. WORD затрагивает ровно bytes1fc/1fd: InsertBullet1fe и byte1ff сохраняются. MOV/SETE не подменяют flags последующих branches. Иные отрицательные clip остаются прежними.

Затем загрузить idW168 и P; проверить BYTE[P+3f4+id] с modulo32 адресной арифметикой без bounds. При ненуле ничего не переписывать. При нуле поставить byte1, затем свежий WV.body114=текущий clipW1e4. Это именно BYTE stride1, не4 из serializer. Здесь нет hint callback или WeaponBody sender; indexed latch и body устанавливаются до любого внешнего rules/Deploy callback. Отказ общего Deploy их не откатывает.

Свежий R: NULL либо virtual20()==0 ведут в обычную ветвь; любой ненулевой полный EAX ведёт прямо к police model. В police ветви view=`models/weapons/revolver/v_revolver.mdl`101add64, player=`police/models/weapons/revolver/p_revolver.mdl`101b72a8. Global10222f10 здесь вообще не читается. В обычной ветви свежий DWORD10222f10==0 выбирает тот же обычный view, иначе `models/weapons/revolver/v_revolver_doctor.mdl`101b7278; player всегда null.mdl101a9af4. Имя doctor доказано literal, но более широкая семантика global этим body не устанавливается.

Вызов1011c1a0(W,selectedView,selectedPlayer,1,`onehanded`101ab5d8,0,0): шесть DWORD, callee RET18h. Callback может менять поля/global; нормализации не повторяются, выбор doctor после rules использует свежий global только на zero-result ветви. Дальнейший helper может заменить view по custom model и выполнить свои сообщения/таймеры, согласно существующему REVIEW. Нет дополнительных guards owner validity, alive, ammo или reload deadline.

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

## 0x10064b90 — CRevolver_Precache

Загружает выбранный обычный/doctor view, custom модели, условную police model, остальные pickup/shell модели и два звука, сохраняя полный shell index.

Полное тело `[10064b90,10064c3d)`,173 байта. PlainRET, ESI сохраняется. Самый первый CMP global10222f10,0 и CMOVE выбирают обычный101add64 либо doctor101b7278 view. Этот выбор независим от будущего rules результата, поэтому doctor precache и police deploy могут выбирать разные default views; поведение не исправляется эвристически.

10116990(selectedView), затем fresh W16c nonzero→10116940, затем fresh W170 nonzero→10116940. Первый custom handle читается после model callback до cleanup4. Pooled adapter cdecl переписывает caller-owned argument offset→fresh S+offset и tail-forwards, result не проверяется. Затем fresh R; если ненулевой, virtual20; любой полный nonzero EAX→10116990(police101b72a8), cleanup4.

Далее всегда models/weapons/revolver/w_revolver.mdl101b7224, models/null.mdl101a9af4, models/shell.mdl101ab528. PUSH следующего argument models/w_9mmclip.mdl101aec10 выполняется **до** store полного shell EAX→W204; затем CALL10116990(clipmodel). Следовательно clipmodel callback уже видит shell index, даже если индекс0; его собственный result не заменяет W204. Затем sound10116a30 weapons/item_get.wav101ab53c и weapons/revolver/revolver_fire.wav101ad0d4. Эти последние четыре model плюс два sound arguments убираются одним ADD ESP18h. Нет shotgun shell/insert/pump ресурсов и aggregate success. Остаточный EAX — последний sound result. Локальных retries, rollback и abort-on-failure нет.

## 0x100657a0 — CRevolver_Spawn

Создаёт pickup с id21, исходными правилами ammo/sentinel, body из clip, kick3.15 и inventory-флагом, после чего хвостовым переходом вызывает FallInit.

Полное тело `[100657a0,100658d3)`,307 байт. Native tail E9→1011d150 без собственного RET. До перехода ECX=W, ESI восстановлен, ESP содержит исходный return address; окончательный EAX/возврат относятся к внешнему FallInit.

Сначала WV.classname=literal weapon_revolver101b7214−S modulo32, без AllocString; затем virtual30 Precache. Fresh W170 выбирает custom S+offset или default w_revolver101b7224; SetModel10222f50(freshWV.edict,model). **Id21 ещё не назначен при SetModel**. После callback взять WV в ECX, cleanup8; W168=21,W158=0,W15c=0,BYTEW13c=1. High24bits последнего поля сохраняются.

Cached WV.frags168: COMISS(frags,0)/JBE отправляет zero/negative/NaN в default. Только orderedpositive→CVTTSS2SI, truncation кнулю; positive fraction<1 даёт0, +Inf/positive overflow→80000000 при masked exceptions. Default UCOMISS(frags,−2)/LAHF/TEST44/JP: только exact ordered−2 записывает clipW1e4=−666; иначе clip остаётся прежним. Default ammo=5. DWORD результата→W1f4, затем прочитать текущий clip; W198=raw4049999a (float32 ближайший к3.15), cachedWV.body114=clip. Ни zero clip initialization, ни clamp capacity не добавлять.

CMP scriptW110,0; безусловно BYTEW107=1, сохраняя104..106; JNE использует flags CMP. При нулевом script loop загружает fresh G/S, вычисляет literal inventoryitems/weapons/weapon_revolver.txt101b724c−S и пишетW110; JE использует flags SUB. S==literal без внешнего изменения даёт no-progress loop. Уже ненулевой W174 override не спасает его, поскольку читается только после выхода. Ненулевой первоначальный script пропускает loop. Затем fresh nonzero W174 заменяет W110.

В конце **свежий** WV получает renderfx160=99; W10c=default world literal−freshS даже при custom SetModel. До этой fresh загрузки ECX из cachedWV уже мог быть перезаписан script arithmetic, поэтому перенос старого cached pointer в конец недопустим. Внутри этого участка внешних callbacks нет; fresh loads не означают произвольную callback mutation между ними. Затем POP ESI/E9 FallInit. Его отдельный REVIEW описывает дальнейшие bounds/physics/Think; они не являются stores этого wrapper. При no-progress script loop tail недостижим.

## Evidence, fixtures и границы

author_capture_a.py заново читает оригинальный PE и полный objdump, сверяет canonical ranges/hashes и every native byte. JSON содержит535 instruction checkpoints (ключевые имеют конкретные semantic labels),58 raw pins и23 зависимости/сохранённых scoped REVIEW excerpts. Использованы текущий FUNCTION_CATALOG, scout и существующие contracts glock-iron-entry/actions/deploy, client-effects, resource-selectors, item-lifecycle, persistence. Первичные методы других классов/старые helper REVIEW не пересчитываются.

Actual decoded-instruction fixtures: **1531 cases /112530 steps /535 из535 инструкций**. Normal cases проходят native RET либо настоящий Spawn E9 до явного external FallInit mock. Один sample ограничен после реального script-loop backedge; успешный return для него не заявлен. Проверены порядок действий, pointer/field freshness, alias widths, NaN/Inf, exact ABI и caller cleanup. Полные ограничения перечислены в fixtures_a.md. Исчерпывающая runtime/FP parity и процент восстановленных компилируемых исходников этим результатом не устанавливаются.
