# Use input → boat exit / telescope cancel / ordinary button — PASS210

Original client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360, static only. One new saved C: KeyUp1007a7f0. Full native-only callbacks10079970 and10079a50 are independently located by AddCommand registration and instruction boundaries; Ghidra did not expose them as procedures. Four failed queries are retained, not counted as recovered C or hidden by a successful batch flag. No game execution or modifications.

Navigation: +use10079970, -use10079a50, KeyUp1007a7f0 below; held/press helper1007a780 in analysis/movement/client.md; Boat message/pointer in analysis/client-boat-bridge/contract.md; server command validation/request-exit in analysis/server-boat-steering/contract.md and server-boat-boarding/contract.md. Telescope cancel consumer already in analysis/telescope-client-bridge/contract.md. This closes the missing client sender link, not every boat camera/lifetime path.

## 0x1007a7f0 — IN_KeyUp_TwoKeySlots

Полный helper отпускания двух физических клавиш одной логической кнопки. Cmd_Argv(1); непустой текст передаётся100f9a9c (_atoi по provider), снимается только совпавший слот. Held снимается и release-bit ставится только когда оба слота пусты и прежний held-bit был1. Пустой аргумент безусловно очищает оба слота и присваивает state=4, стирая остальные bits. Теперь сохранён C с полным native подтверждением, прежнее asm-only описание не выдаётся за новую механику.

ABI cdecl button*[ebp+8], layout DWORD slot0,+4 slot1,+8 state. Пустой string: slot1=0,slot0=0,state=4,return; engine string/button pointer NULL guard отсутствует. Непустой: parsedKey через100f9a9c. Если slot0==key, сохраняет slot1,очищаетslot0; иначе slot1!=key→return, либо очищаетslot1 и при slot0!=0→return. После удачного match остающийся slot!=0→return. Если оба0, state&1==0→return без синтеза новогоrelease; иначе state=(state&fffffffe)|4. Press-bit2 и прочие bits сохраняются в последней ветке. Parser overflow/locale/invalid-string backend здесь не объявлен полностью разобранным.

Примеры при уже разобранном integer key: slots[10,20],state1,release10→[0,20],state1; затемrelease20→[0,0],state4. slots[10,0],state3,release10→state6 (press+release). Unmatched key ничего не меняет. Пустой аргумент переводит state3/5/любые bits в4 даже если held уже отсутствует. После освобождения одного из двух физических bindings logical button остаётся нажатой. Не заменять на unconditional state4 для любого release.

Native-only -use10079a50 всегда вызывает этот helper для10543480; он не проверяет FallOver,UI/input gate,boat/telescope pointers. Это позволяет отпускать ранее нажатую кнопку даже после изменения блокирующего состояния. +use отправляет text-команды до KeyDown, поэтому KeyDown duplicate suppression не подавляет эти команды. Детальный порядок ниже.

# Native-only +use10079970 (full10079970..10079a43 exclusive)

Регистрация10079c16..10079c26 передаёт callback10079970 и literal"+use" в pfnAddCommand101b264c. Сначала optional UI block, затем два блокирующих globals, затем boatdisembark,telescopecancel,KeyDown и вспомогательный mask32 handler. Это полный callback native, но не fabricated decompile.

1. Если root101b2600!=NULL,child[root+1488]!=NULL,child byte+bc!=0 иbyte+bd==0: BYTE101b27b8=0, заново читаемыйchild+be=1,child+cc=0; object[child+2b4] получает virtual+120 с четырьмя DWORD255. Нет early return послеUI; проверка blocking globals идёт после callback. Смысл UI class/virtual method не переименован по предположению; аналогичный блок есть вscene-attack-input. Если root/child/flags не подходят, UI block пропускается, обычная обработка всё равно возможна.
2. DWORD1018cb58!=0 илиDWORD101b2f10!=0 → return. Первый связан сFallOver прежним movement contract, второй остаётся input-state gate без выдуманного GUI имени. Это проверка любого nonzero, а не только1..5 как в некоторых attack callbacks.
3. Boat pointer10542bbc!=NULL → ServerCmd101b2654("boatdisembark"). Pointer здесь не очищается, entity не разыменовывается иserial/index не валидируется. Затем независимо от результата и наличияboat: telescope105436d8!=NULL → ServerCmd("telescopecancel"). Обе команды могут быть отправлены в одном вызове, порядокboat→telescope.
4. KeyDown1007a780(&10543480), затем10076a20(thisECX=1018da88,mask=20h),return. Mask handler — отдельное тело; весь spectator/UI action tree этим вызовом не закрыт. В обработчике нет gate на новый press-edge, HP, stamina или timeout. Если движок повторно вызывает +use при уже held/duplicate key, text-команды и mask handler всё равно исполняются; обычный KeyDown уже после этих send может проигнорировать duplicate. Это статическое условие, не обещание engine autorepeat frequency.

Server counterpart: dispatcher проверяет player m_pBoat serial handle/private, then10022b20 request exit; дальнейшая disembark state logic уже разобрана вPASS201/203. Text send не является мгновенным локальным detach. Положительный Boat message индекс обновляет borrowed10542bbc;отрицательный/невалидный signed SHORT сбрасываетpointer (PASS206); local +use callback не подменяет этот обмен.

# Native-only -use10079a50 (full10079a50..10079a5c exclusive)

Регистрация10079c26..10079c36: callback10079a50,literal"-use",pfnAddCommand. Body push10543480;call1007a7f0;pop caller arg;ret. Нет UI action, ServerCmd,10076a20 или boat detach. Это release логической кнопки, не команда отмены выхода из лодки.

# Ordinary use state and button bits

Structure10543480: key slots+0/+4,state10543488. Full KeyDown support1007a780 uses Cmd_Argv(1),empty→key-1, two slots, ignores duplicate, warns third key, on held0→1 writes state|3. No new REVIEW count for that already-reviewed function.

Bounded CL_ButtonBits100786bd..100786d4 loads10543488, tests lowbyte&3, adds bit20h iff nonzero. Thus same-frame press+release state6 still produces IN_USE before press is consumed. Separate bounded instruction100787da clears bit2 with ANDfffffffd; enclosing reset-argument condition is preserved in prior movement contract, not redefined here. SDK const.h IN_USE=(1<<5). Do not confuse per-button state bits1/2/4 with final usercmd mask20h or text boatdisembark.

These are three separate transports linked by one callback: text exit/cancel commands, logical use key state, and auxiliary mask20 action call. Their ordering and gates differ. No network scheduling, key delivery latency or full server PlayerUse behavior is inferred from this packet.

# Remaining queue and provenance

Resolved: concrete +use/-use registration, senderboatdisembark, exit/cancel ordering, full native release mechanics, use state→mask20 link. Still open: exact UI object semantics, full10076a20 body, borrowed boat pointer/view attachment lifecycle and renderer gates, complete PlayerUse and input state101b2f10 meaning, engine event repeat/order, runtime parity.

capture.py replays one primary body and seven support ranges; five C references, full native callbacks, literals, metadata, failed queries and prior packets are pinned. verify.py separately maps PE, compares all ASM bytes, native branches/calls/registrations/API slots, successful KeyUp REA body range and saved source, and limited key-state examples. Batch queries_succeeded=false is expected because callback inventory queries failed; only the two successful KeyUp records support the new C. No source recovery count inflation.
