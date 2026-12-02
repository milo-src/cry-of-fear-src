# Player state hooks, hitgroup damage and Save return — PASS178

Original pinned server hl.dll, static only; no target execution or runtime/source equivalence claim. Nine complete primary bodies (eight new records and expansion of Player Save), three support bodies. Native bytes, literals, vtable, descriptors and jump table are replayable. Prior music notes are immutable provenance snapshots, not the current canonical Save description.

Native CBasePlayer vptr101a4da8: Precache30, Save38, Classify50, TraceAttack60, AddPoints84, AddPointsToTeam88, TeamIDd8, FBecomePronef8. RTTI and local SDK method roles corroborate names without assuming identical SDK object offsets. P is private player, V=P+4 entvars; G=DWORD10223188, engine functions originate at10222f48. Full monster/player lifecycle and generic engine behavior remain separate contracts.

## 0x100f1940 — CBasePlayer_Save_PlayerFieldsThenUnlock

Сохраняет inherited monster state и блок PLAYER из207 native descriptors, затем сбрасывает m_iPlayerSaveLock. Полный EAX writer возвращается вызывающему; Ghidra void скрывает эту часть ABI.

Thiscall P, stackwriter, RET4. Вызов100c1ec0(writer) сECX=P; EAX0 →немедленныйreturn0 без собственного PLAYER и безclear. ИначеECX=writer,1011adc0("cPLAYER","PLAYER",P,10217fe8,CFh). После вызова только MOV[P+4c8],0 и epilogue, EAX не изменяется: возвращается результат serializer. Native PLAYER descriptor10218ba8 задаёт m_iPlayerSaveLock+4c8,type10; значение записывается ДО сброса. Это не доказательство запрета save при ненулевом lock. Writer на обычном возврате всегда1, в том числе после диагностик/overflow, как установлено server-serializer; этот caller не добавляет проверки целостности или rollback.

Сохраняются прежние музыкальные доказательства: path2310 type1, stopFade2318 type0, loop231c type12, playFade2320 type0, count1/flags0; pending2314 отсутствует среди207 offsets. Type12 serialized size4, хотя музыка читает BYTE; string writer сохраняет содержимое строки черезpool+offset. Нулевые raw fields пропускаются generic writer. Полный диапазон207×16bytes таблицы повторно pin-ится, но смысл каждого поля и корректность внешнего save buffer этим caller не доказываются. Owner label cPLAYER — диагностический аргумент, имя блока PLAYER.

## 0x100f0520 — CBasePlayer_Precache_InitializeStateAndAmmoMirror

Player Precache связывает graph pointers при необходимости, задаёт начальные значения локальных состояний, maxspeed, регистрирует user messages и обновляет четырнадцать ammo mirrors. Прямых model/sound precache calls в этом теле нет.

Thiscall P, plainRET. Только приDWORD102238b0!=0 && DWORD102238b4==0 вызывает100ccde0(ECX=&102238b0), затемAlertMessage(1,result ? "**Graph Pointers Set!\n":"**Graph pointers were not set!\n"). Уже разобранный Graph_RebindLinkEntities возвращает1 на обычном выходе даже с missing model bindings; diagnostic не доказывает полную готовность graph. Обе ветви caller сохранены.

Затем в указанном порядке пишет P24a0=float1000, P24a8=int1000, m_bitsDamageType30c=0, m_bitsHUDDamage24c8=-1, P1f18=-1, P24fc=-1, m_iTrain24d4=C0h, music stopFade2318=5.0,playFade2320=5.0, P2330=2,P2810=0; V.maxspeed214=globalfloat102268b0. V загружен перед этими stores, перед maxspeed не перечитывается. Не вводим непроверенные названия для offsets без native descriptor. После LinkUserMessages100e5fc0 пишетP24f4=5, вызывает100f5eb0 сECX=P, затемP280c=1. ПриDWORD10217fe4!=0 пишет m_fInitHUD24cc=1; иначе оставляет прежнее значение, не пишет0. Нет полного memset, resetHP/stamina, music path/pending clear или проверки результата LinkUserMessages. Его собственный registration gate описан в usermessage-registry.

## 0x100f5eb0 — CBasePlayer_TabulateAmmo_LegacyMirrors

Обновляет14 legacy-полей количества боеприпасов через name→registry index→m_rgAmmo[index]. Это копирование текущего количества, не выдача ammo и не сохранение индексов.

Thiscall P, plainRET. Для каждого имени cdecl100dfe60(name), затемthiscall100db130(P,index), затем DWORDstore. Порядок name→offset: 9mm→8c;357→90;ARgrenades→a8;bolts→94;native CP1251 "дробовика"→98;rockets→9c;uranium→a0;Hornets→a4;aps→ac;barret→b0;ak→b4;asval→b8;rpk→bc;groza→c0. Именно сохранённый DLL содержит русскую строку, не следует заменять её предполагаемым английским ammo name. Raw bytes и decoding сохранены вevidence.

100dfe60 сканирует slots1..31 с case-folded comparator, пропускаетNULL names, not-found→-1. 100db130 для-1 возвращает-1; иначе читаетP+2540+4*index без собственного bounds check. Следовательно, незарегистрированное имя кладёт-1 вmirror; не0. Существующее количество не clamp-ится, отрицательные/большие DWORD сохраняются. Всеlookup/count чтения последовательны, атомарного snapshot всей ammo table нет; helper не меняет registry или m_rgAmmo. Некоторые следующие literal pushes стоят перед store предыдущего результата, но следующий lookup вызывается после этого store.

## 0x100f6950 — CBasePlayer_TraceAttack_HitgroupScaleAndAccumulate

При допустимом получении урона сохраняет hitgroup, масштабирует входящий damage по таблице или заменяет его дляhitgroup8/9 и передаёт AddMultiDamage. Ghidra пустые case-блоки теряют реальные SSE вычисления.

Thiscall P, семь stackDWORD: attacker entvars+8, floatdamage+c, Vector direction+10/+14/+18, TraceResult*+1c, bits+20; RET1Ch. Если BYTE P.b_GoingThroughADoor1ea4!=0, раннийвыход безtrace deref/LastHitGroup/accumulator. Иначе UCOMISS(V.takedamage170,0)/LAHF/TEST AH,44/JNP возвращает только приordered equalzero (включая−0); unorderedNaN допускается. Отдельныхalive/health/godmode/team/damage-positive checks нет. Source direction vector не читается. TraceResult должен бытьненулевым; читаетtrace+34, пишетP.m_LastHitGroup21c, затем перечитываетtrace+34 дляdispatch. Это native slot60.

Jump table100f6a10 содержит9DWORD после unsigned rangecheck(hitgroup−1)<=8. Damage float32 формулы: hg1→D*F[10226898];hg2→D*F[1022689c];hg3→D*F[102268a0];hg4/5→D*F[102268a8];hg6/7→D*F[102268a4];hg8/9→F[10226898] БЕЗ умножения наD; остальные значения, включая0/отрицательные→D. Operand order MULSS(global,D), безclamp/finite checks. Runtime globals не принимаются за фиксированные константы PE. Названия head/chest/stomach/arms/legs для1..7 соответствуют SDK hitgroups; назначение специальных8/9 требует отдельных producer/caller доказательств, не объявлено headshot по догадке.

Native100f69f4..100f6a06 передаёт cdecl1011b640(attacker,P,computedDamage,bits), cleanup10h. AddMultiDamage OR-ит flags доpossible flush старойцели, суммируетfloatdamage, не выполняет прямойHP write; его side effects по сменеtarget описаны server-radius-damage. Здесь нет blood effects/decals, TraceBleed, direction pushback или собственного Apply/Clear. Семантика данного hitgroup path не равна всему TakeDamage.

## 0x100dd970 — CBasePlayer_Classify_Player

Classify virtual50 возвращает полный EAX2 (SDK CLASS_PLAYER), независимо от состояния игрока.

ТелоMOV EAX,2;RET, sixbytes; ECX и память не читаются. Нетalive/dead/team checks. Это классификационный код, не TeamID или режим игры.

## 0x100db090 — CBasePlayer_AddPoints_NoOp

Player AddPoints virtual84 — пустой обработчик двух аргументов: RET8, без изменения score/frags/HUD.

Ровно3bytes. Аргументы score и allowNegative не читаются, ECX не используется. EAX не устанавливается, это void/no-op, не гарантированный false/0. Вызовычерезvirtual84 всё ещё происходят в team-forwarder и могут иметь иной смысл для других derived tables; отсутствие эффекта доказано дляэтого конкретного target.

## 0x100db0a0 — CBasePlayer_AddPointsToTeam_ForwardRelationshipOne

Перебирает остальных client indices и пересылает два исходных score-аргумента ихvirtual84 только при rules relationship==1. В обычной CBasePlayer table этот получатель — no-op100db090.

Thiscall P, дваstackargs,RET8. Одинраз engineIndexOfEdict(P.V.edict)→ownIndex. Signedloop1..G.maxClients, верхняяграница перечитывается после каждого обхода. 10119680(index) должен вернутьnonnull private; index==ownIndex пропускается. Для каждой другойцели свежийrules должен бытьnonNULL; вызываетrules.virtuald0(P,target), точный полныйEAX==1 требуется (не любоеtrue). Затем target.virtual84(score,allowNegative), исходныйпорядокargs, безrevalidation послеrules callback. НетIsPlayer/IsAlive/health/distance/teamname comparison вэтом caller. Он исключаетсебя поиндексу, не privatepointer; общийrules/максимум могут изменяться междуитерациями. Семантикавсехrules overrides отдельно.

## 0x100f6510 — CBasePlayer_TeamID_BufferOrEmpty

TeamID virtuald8 возвращает P+2668 приpev!=NULL, иначе pointer на staticempty string101a2496.

Thiscall, plainRET. Возвращает адресвнутреннегоbuffer безкопирования, проверкиNUL/длины/кодировки/содержимого. Pсамнепроверяется;pev используетсятолько какnonnullgate, неисточникназвания. Это невычисление команды черезrules илиSteam.

## 0x100df690 — CBasePlayer_FBecomeProne_SetBarnacleFlag

FBecomeProne virtualf8 устанавливает bit4 в m_afPhysicsFlags22e4 и возвращаетполныйEAX1.

ТелоOR DWORD[P+22e4],4;MOV EAX,1;RET. Остальныебиты сохраняются, повторныйвызов идемпотентен дляэтого store. SDK именуетbit4 PFLAG_ONBARNACLE; здесьнетпроверки barnacle entity, alive, ladder, trace или animation, и нетclear. Это согласие/изменениеphysicsflag, неготоваяполнаямеханика захвата илиприседания.

# Remaining boundaries

These bodies are statically covered; no claim that player Spawn, graph bindings, special hitgroups8/9 producers, all rules relationship overrides, movement consumers of physics flags, or save runtime parity are complete. Existing partial Save evidence remains linked. The original game is unchanged.
