# Original CoF: attack input → attached scene, heal queue and low-health suppression

Static binary evidence, PASS162. No target execution, game edits or runtime equivalence claim.
`evidence.json` pins original client.dll and hl.dll SHA-256, exact instruction ranges,
strings, captured C and supporting contracts. `capture.py` replays from the original DLLs;
`verify.py` uses a separate PE reader and checks native anchors and REA provenance.

Read this alongside `analysis/server-strangle-scene/contract.md` (PASS161) and
`analysis/client-camera-attach/contract.md`. Earlier contracts remain historical snapshots.
Here P is the server player, C is `P+0x5ac` (attached camera entity), V is `C->pev`.

## 0x10078ae0 — IN_AttackDown_SceneAndInteractionDispatch

Клиентский обработчик `+attack`: сначала прицельный zoom и ready-lobby, затем UI-переход и команда attached-camera `attack1pressed`; позднее gate состояния, wheelchair-команды, отмена телескопа и обычный KeyDown. Порядок ветвей важен: отправка scene-команды возможна без обновления обычной кнопки атаки.

Полное тело `10078ae0..10078cff` (exclusive) сопоставлено с единственным успешным REA C-export. Registry `10079bd3` передаёт адрес10078ae0 и строку `+attack` в клиентский pfnAddCommand. Header-derived slots при base101b2608: 17=AddCommand/101b264c, 19=ServerCmd/101b2654, 24=AngleVectors/101b2668. Нельзя путать текстовый ServerCmd с локальным ClientCmd или обычным usercmd.buttons.

Если BYTE10543340 ненулевой, отправляется `ironsightzoomin` и выполняется return до camera/UI/KeyDown. Иначе при наличии root101b2600, child=root+142c и BYTEchild+39c отправляется `readylobby` и также return. Значения этих UI-полей вне данного consumer остаются неименованными.

Если root+1488 существует, BYTEchild+bc!=0 и BYTEchild+bd==0: BYTE101b27b8=0, заново читаемый child+be=1, child+cc=0; объект по child+2b4 получает virtual+120 с четырьмя DWORD255. Это не early return. Класс UI-объекта и полная семантика virtual+120 здесь не установлены.

Если camera10542bc0!=NULL, отправляется `attack1pressed`. После этого signed global101b2f10 в диапазоне1..5 завершает обработчик без KeyDown, wheelchair/telescope и вызова10076a20. В остальных значениях обработка продолжается. Нельзя переносить этот gate перед camera-send.

При nonnull10542bb8: перед AngleVectors сохраняются CVTTSS2SI координат105458dc/e0/e4. AngleVectors(105595c0,forward,right,NULL); затем float32 multiply/add `currentOrigin + forward*4096`, CVTTSS2SI XYZ, формат `wheelchairendvec %i %i %i` в локальный64-byte буфер и ServerCmd. Второй локальный64-byte буфер форматирует `wheelchairfire1 %i %i %i` из сохранённых до callback целых XYZ, затем ServerCmd. Native1000c900 получает buffer,format,XYZ; явного аргумента размера64 в этих вызовах нет. Контракт formatter и серверные consumers отдельно. Разные моменты чтения origin и усечение к нулю нужно сохранять; это не передача float coordinates.

После wheelchair, если telescope105436d8!=NULL, отправляется `telescopecancel`. Затем KeyDown1007a780(&10543498), вызов10076a20 с ECX1018da88 и аргументом1; cookie-check и return. Отмена телескопа не отменяет последующий KeyDown. В полном теле нет проверки HP/stamina или EnableControl: такие ограничения нельзя добавлять сюда на основании сцены.

## Native-only callbacks: separate evidence, no invented C files

REA/Ghidra12.1.4 returned `procedure_not_found` for 10078d00,10078920,10078a10;
all three original responses are retained. The capture verification correctly remains
`queries_succeeded:false`, while `input_unchanged:true` and `target_executed:false`.
Their addresses are proved by AddCommand registrations and complete native bodies,
not inferred from a missing procedure inventory. Only 10078ae0 adds a saved C record.

| Registered command | Callback / complete exclusive range | Behaviour |
|---|---|---|
| `-attack` | 10078d00..10078d2d | KeyUp1007a7f0(&10543498), DWORD10543348=0, camera!=NULL → `attack1released`, return |
| `+attack2` | 10078920..10078a0a | KeyDown(&105434a4) **first**, UI block, zoom-out early return, camera send, state1..5 gate, telescope cancel, helper(mask800) |
| `-attack2` | 10078a10..10078a33 | KeyUp(&105434a4), camera!=NULL → `attack2released`, return |

`+attack2` executes the same child1488 bc/!bd transition as primary attack, but
does not check child142c/readylobby. Then BYTE10543340 causes `ironsightzoomout`
and return, **after** ordinary KeyDown. Otherwise camera10542bc0 causes
`attack2pressed`; signed state101b2f10=1..5 returns after both KeyDown and send.
Remaining path cancels telescope if present, calls10076a20(this1018da88,800h).
No wheelchair commands on this path. Release callbacks do not consult zoom/UI/state;
they do still require nonnull camera for the text command. Removing camera before
release suppresses that send; these bodies do not themselves synthesize a lost release.
KeyDown/KeyUp slot mechanics are separately documented in `analysis/movement/client.md`.

## Server bridge: four bounded ClientCommand branches

The saved C of10018d60 identifies the sender and comparison chain. Native entry
loads sender edict from[ebp+8], Cmd_Argv(0) into EDI; at100190af EBX is sender+80
(pev). `command-attack-bits.asm` is only1001a0d6..1001a20c, not a review of every
preceding command/map gate. Each matching StringEquals1000aba0 branch calls
100125e0(sender.pev), checks P!=NULL and P+5ac!=NULL, reads C->pev and modifies:

| Command | Instruction | Result in V.button (+184) |
|---|---|---|
| attack1pressed | 1001a10a | OR 1 |
| attack1released | 1001a156 | AND fffffffe |
| attack2pressed | 1001a1a2 | OR 800 |
| attack2released | 1001a1f1 | AND fffff7ff |

Other button bits survive. Missing P or C exits via1001cc40; successful update
returns directly. These four branch bodies do not validate class/state/owner,
HP or cooldown and do not call weapon attack. Upstream command filters, engine
delivery/ordering and other consumers are outside this bounded claim.

PASS161 StrangleThink reads exactly this V.button &801, after its animation
deadline. It does not consume/clear the bits on each attack. Thus a retained
pressed bit can permit another random action1..3 on a later eligible Think;
there is no requirement for a new press edge in that body. This is a static
cross-reference, not a measured input latency/repeat-rate claim. It explains
how scene input can reach the attached entity while ordinary player control
was disabled by Strangle Use. Other attached scenes may share this transport.

## Health bridge: P+21d4 is a heal queue, P+435 suppresses the low-health branch

PASS161 stage2 writes P+21d4=100, alongside HealthCap0 and stage3. The already
reviewed Player heal helper100dca10 consumes that exact offset in PreThink.
For finite, ordinary values: abs(now-float(int(P+21d0)))>=0.1 allows processing;
P21d0=int(now); if queue>0 and HP<maxHP, subtract min(5,queue), add the same
amount to float stamina21f0, call virtual+68 TakeHealth(amount,0), then cap
stamina100. If HP>=maxHP, clear queue without adding stamina. No alive check
or TakeHealth-result rollback in this helper. The scene store overwrites an
earlier queued amount; it is **not** a direct HP=100 assignment.

Native integer time storage matters: at now12.50 last becomes12, so12.51 can
pass again. Do not reconstruct a stable five HP every0.1seconds from the C
appearance. SSE overflow/NaN edges remain native: COMISD's JA skips processing
only for ordered abs(delta)<threshold; unordered falls through. COMISS HP/max JB enters healing for
unordered as well as HP<max; stamina JBE avoids clamp on unordered. The usual
finite queue description is not an exhaustive floating-point exception model.

PASS161 Use sets BYTE P435=1. Bounded PreThink100ef966..100ef9f6 compares
25 against HP; HP>=25 **or unordered** goes to low-clear100efb00. Otherwise
P435!=0 also goes to low-clear. With P435=0, a valid P390 EHANDLE whose entity
pev.iuser2=1 bypasses the rest to100efb41. Otherwise P43c is set1 if needed;
when game-rules exists and virtual20 returns0, SetPhysicsKeyValue(P.edict,"low","1").
Low-clear only acts if P43c!=0: clears it, and under the same rules guard sets
"low" to"0". This establishes P435 as a low-health suppression input here,
not its original variable name or every writer/reset/lifetime. Intervening
low-health sound/timer code is deliberately outside these two captured ranges.

## Remaining work / navigation

- Resolved for the scene: client attack commands, four server bit writers,
  retained-bit semantics, P21d4 consumer, and P435's low-health consumer.
- Still open: global input/scene pointer lifetime and release on detach;
  engine transport; full ClientCommand upstream gates; exact UI class ownership;
  full other-camera consumers; map-driven completion/unfreeze/detach/low-flag reset.
- Native-only callbacks need proper editable-analysis function definitions and
  C captures before being counted in the saved-C catalog. Their native behaviour
  is available here now; the missing inventory is not missing game code.
- Wheelchair server parsing/coordinates and formatter1000c900 remain separate
  tasks; do not infer their validation or failure semantics from these sends.
- Counts refer to saved C records with REVIEW, including partial reviews. They
  are not the number of compilable original files reconstructed or a percentage
  of full game fidelity.
