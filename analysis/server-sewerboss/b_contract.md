# PASS289 B — CSewerboss combat/state contracts

Author complete static audit, awaiting independent peer. **8 primary bodies /1,216 bytes /342 native instructions.** All complete canonical C and bounded original native bodies were read. Native instruction widths/control flow/ABI override Ghidra type/prototype artifacts. No target execution, game/resource changes, central REVIEW edits or commits.

Original server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `native.json` retains complete source/native hashes and decoded instructions; `b_support.json` retains31 raw pins and20 prerequisite hashes (17 frozen REVIEW blocks plus immutable VM and2 SDK files). `b_prior_reviews.txt` freezes the selected initial catalog evidence for standalone replay; capture/fixtures do not depend on a future mutable catalog. `identity.json` supplies independently captured RTTI/vslots/skill/export/serializer links; no support function gains new REVIEW credit here.

M=this private object, V=[M+4] entvars, G=[10223188] globalvars. Offsets/masks are hex unless explicitly decimal. Float32 operations round stepwise under the modeled masked/default FP environment. Factory vptr101b8c28, allocation370; CSewerboss RTTI→CBaseMonster. Table positions define roles, not adjacency. Own36c is named m_flElectrocuteTime by the exact type15 save descriptor; own368 remains a separately observed deadline without an invented source member name.

## 0x1006c180 — CSewerboss_CheckRangeAttack1_ReturnFalse

Первый range-attack predicate всегда возвращает ноль.

Полные5B: XOR EAX,EAX;RET8. Concrete vptr101b8c28 slot170 заменяет parent100bd850. Два DWORD аргумента dot/distance игнорируются; ECX и память не читаются. Полный EAX0, не AL-only.

Fixture проверяет различные аргументные биты и точный callee cleanup. Это локальный запрет данного predicate, не доказательство отсутствия всех способов дальнего урона у класса.

## 0x1006c190 — CSewerboss_CheckRangeAttack2_ReturnFalse

Второй range-attack predicate всегда возвращает ноль.

Полные5B: XOR EAX,EAX;RET8. Concrete slot174 заменяет parent100bd890. Пара DWORD параметров игнорируется, нет state reads/calls/effects. Полный EAX0 при любых битах входа.

Роль следует из parent dispatch и actual slot, не только соседства адресов. Две инструкции и RET8 проверены отдельно от первого predicate.

## 0x1006c1a0 — CSewerboss_Classify_CustomOrSeven

Возвращает custom classification либо число7.

Полные17B, thiscall()/RET, vslot50. DWORD M350 целиком читается один раз; ненулевой CMOVNE выбирает его в EAX, zero даёт7. High-bit/negative custom значения не нормализуются.

Имя M350=m_iClass подтверждено native Monster descriptor в общей identity; semantic enum7 не изобретается. Пять fixture входов включая80000000/ffffffff подтверждают ширину.

## 0x1006c1c0 — CSewerboss_HandleAnimEvent_MaceStrike

Событие1 наносит удар булавой, задаёт импульс игроку/цели и выбирает звук flesh, wall или swing.

Полные436B; thiscall(event*),RET4,vslot11c. Только exact DWORD[event]==1 local; прочие→CALL100bf310(M,event), затем RET4. NULL event guard отсутствует.10087950(M,float70,CVTTSS2SI(float10226790),1080h,0,0), пять stack DWORD и RET20. Native PUSH101cdc38/CALL100fc6c0/FSTP10226790 связывает skill со sk_sewerboss_melee; runtime defaults неизвестны. Conversion signed truncation, invalid masked result80000000.

Helper возвращает private hit/NULL, не факт успешно снятогоHP. Если hit!=NULL и BYTE hit.pev.flags1a8&28h: вызвать hit.virtuald0, при full nonzero100125e0(fresh hit.pev). Это GetClassPtr_CBasePlayer reuse/allocation factory, не RTTI cast; при nonNULL результате передать его как ECX в100f91b0(float-15,float60,float60),RET0c. Helper может делать event либо vuser3 impulse по prior REVIEW; это не непосредственная запись punchangle этим caller.

После player/view callbacks вновь читает hit.pev и G.v_forward28/2c/30; velocity20/24/28-=forward*100 через пошаговые float32 MULSS/SUBSS. Impulse выполняется при flags28 даже если virtuald0 или player-factory вернул0. Без flags28 ни player lookup, ни velocity не выполняются. Callback change of pev/basis проверен.

Для nonNULL hit Classify virtual50 читается и вызывается заново: first EAX0→wall; иначе second EAX1→wall; иной second→flesh. [1,0] даёт flesh, [1,1] wall; нет cached classification. NULLhit→swing. Tables10212c54/58/5c указывают boss/sewer/mace_hitflesh.wav,mace_hitwall.wav,mace_swing.wav. Каждый путь RNG(-5,5)→pitch+100 wrap32, затем RNG(0,0) без index guard; два RNG stack arguments остаются до общего cleanup16.

Fresh own edict→100fc9f0(channel1,sample,1,.8,flags0,pitch). Затем RNG(0,1), общий cleanup36 включает sound28 и RNG8; любой nonzero вызывает direct1006c120(M) AttackSound, zero пропускает.1006c120 не собственный virtualslot. В fixtures этот внешний own-group-A sound helper mocked; реальные sound/trace/player helper effects не выполнялись.

## 0x1006c380 — CSewerboss_IgnoreConditions_ActivityDeadline

Дополняет inherited condition mask и обновляет отдельный deadline368 по activity.

Полные98B; thiscall()/RET,vslot1dc. Сначала100bf880(M), полный EAX сохраняется. Затем fresh M214 activity. При1eh только ordered M368>=G.time возвращает baseMask|300h; COMISS/JB при NaN сохраняет base.

При1ah/1bh только ordered now>M368 пишет M368=f32(now+2f). Equality, future и unordered не обновляют. Другие activity не дают own effects; возвращается полный base mask. M368 не переименован в m_flElectrocuteTime: native электрошоковый timer находится отдельно M36c. Base callback re-read fixture подтверждён.

## 0x1006c3f0 — CSewerboss_Killed_LatchCountersOwnerAndDeathState

При первой смерти обновляет счётчики, ставит latch и уведомляет owner.

Полные354B; thiscall(attackerV*,gibPolicy),RET8,vslot6c. BYTE M2ec&80h уже установлен→1008ac70(policy) и возврат. Helper exact XOR EAX,EAX/RET4, поэтому gib-action path1006c40f/411/416/417/418 недостижим;10087940 exactRET0. Эти5 instructions прочитаны, но не fixture-covered.

На первом входе attackerV20c edict, приNULL engine fallback1022305c(0), затем private7c и его virtuald0 full nonzero. M200&04000000h выбирает actorDWORD670++, иначе674++, с wrap32. Далее100befc0(M,own classname pointer,actor),RET8. Общего attackerVNULL guard до20c нет. Counter names numeric; helper first argument фактически не используется по prior REVIEW.

После award fresh ownV; ORDWORD M2ec80h ПЕРЕД sound100fc9f0(own edict,channel1,common/null.wav,1,.8,flags0,pitch100). Это проигрывание null sample, не SND_STOP flag. После sound freshV; M180|=100h,M228=8. OwnerV19c edict/fallback0/private→owner.virtual54(fresh ownV),RET4.

ShouldGib снова exact0. Если fresh V.flags lowBYTE&20h: M7c=0 (Touch, не Think), virtual144 actual100876d0, затем V перечитывается. Только ordered health164<-99 пишет0; equality/NaN сохраняет. Повторно M228=8. Внешний death callback может менять state/health; fixtures проверяют caller при mocks, а не final engine state. Звуковой callback видит уже установленный latch.

## 0x1006c560 — CSewerboss_MonsterThink_ElectrocuteSkinYawThenBase

Снимает истёкший электрошоковый skin, выбирает yaw_speed и передаёт управление базовому Think.

Полные136B; thiscall(), vslot134. Без prologue/readguards: COMISS(now,M36c)/JBE. Только ordered now>M36c и DWORD V.skin110!=0 сбрасывает skin0. Equality и любой NaN сохраняют skin; при истечении сбрасывается любой nonzero skin, включая2/ffffffff. Native descriptor10212c28: M36c=m_flElectrocuteTime,type15,count1,flags0. Producer1006c940 и consumer связаны; own368 — другой timer.

После freshV: exact skin1 и yaw_speedb0 НЕ ordered equal0→yaw+0 (NaN тоже заменяется); ±0 сохраняет исходные биты. Потом exact skin0 и yaw НЕ ordered equal120f→yaw120, NaN тоже заменяется. Другие skin сохраняют yaw. UCOMISS/LAHF/TEST44/JNP реализуют эти unequal-or-unordered ветви, не простой COMISS ordered guard.

В конце ECX=M и tail JMP100c0430, без дополнительного return address. Нет direct virtual dispatch или собственного scheduling здесь: inherited Think выполняется после обновления полей. Поэтому это pre-base state, не гарантированный final yaw/skin после base effects. Никакой velocity freeze/health check сам wrapper не делает; 160 комбинаций now/deadline/skin/yaw и exact tail-boundary проверены.

## 0x1006c940 — CSewerboss_TakeDamage_ExactShockElectrocuteAndFlinch

Пропускает только exact damageBits100h и запускает электрошоковую реакцию перед базовым уроном.

Полные165B; thiscall(inflictorV*,attackerV*,damage float32,bits DWORD),RET16,vslot64. Только bits==100h целиком; остальные, включая101h/1100h, возвращают полный EAX0 без reads/calls/state writes после проверки. Это не bitmask inclusion. Actual virtualbc10013550 проверяет rawdeadflag!=2, не health>0.

Для exact100h: virtualbc full nonzero плюс fresh BYTE M1fc==0 разрешают virtual238 actual1006c5f0 PainSound. Alive/Waiting gate относится ТОЛЬКО к Pain: даже false/dead продолжает timer/skin/activity/base damage. После callbacks вновь G/time и ownV. M36c=f32(f64(float32 time)+double2.5@101b8e90), затем current V.skin110=1. Ghidra int cast — артефакт типизации, native сохраняет float bits.

Далее strict order virtual16c→100c1a70→virtual1b0(18h). Actual16c=100155d0 лишь назначает idealActivity из virtual168 (actual10013510), сам не останавливает velocity.100c1a70 сбрасывает route state, тоже не полная physics stop. Actual1b0=100c1f50 SetActivity(18h),RET4, с собственными model/yaw callbacks; эффект всей цепи не заменяется простым freeze flag.

Последним1008bc50(M,current stack inflictor,current stack attacker,current stack damage,LITERAL100h),RET16; полный base EAX возвращается. Значения трёх args заново читаются после callbacks; при обычном неизменённом caller stack это исходные значения, при synthetic stack mutation берутся новые. Bits100h push literal не перечитывается; нет local damage scaling/force. Callback probes подтверждают fresh time/pev, порядок timer/skin перед16c и stack rereads. No finite/sign/NULL guards; base/mock boundary explicit.

## Verification and explicit limits

`python -B -X utf8 analysis/server-sewerboss/b_fixtures.py` prints JSON only. **978 cases /32,970 decoded steps /337 of342 primary instructions reached.** Cases by entry: c1803,c1903,c1a05,c1c0266,c38065,c3f0149,c560160,c940327. The only five uncovered addresses are c40f,c411,c416,c417,c418, excluded by exact original zero ShouldGib. They were read statically; no changed helper result manufactures coverage. The c560 tail JMP is executed to the100c0430 boundary; its external body is a named mock, not credited as primary instructions.

Every run independently remaps original PE, checks all raw/source/dependency hashes, canonical bounds, frozen REVIEW snapshots and freshly decoded objdump instructions. Only a local subclass of immutable native_vm.py SHA `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6` supplies missing scalar/MOVQ/UNPCKLPS/ADDSD/CVTPD2PS/JB operations. No shared VM edits. Each normal primary exit checks original return-address contents, saved ESP/EBP/EBX/ESI/EDI and explicit expected RET cleanup; no x87 values remain. Calls clobber volatile registers/XMM, so live values must survive in real native storage.

Explicit mocks: engine RNG/edict fallback, melee RET20, GetClassPtr cdecl, player view impulse RET12, sound cdecl, direct AttackSound, base event RET4, base condition mask, exact-zero ShouldGib RET4, award RET8, owner virtual RET4, inherited death, alive/player/classification callbacks, PainSound, ideal-activity selection, clear route, SetActivity RET4, base damage RET16 and tail base Think. Unrecognized calls fail. RNG queues record actual two-argument bounds; no uniform-distribution assumption or resource playback. Native double Classify is tested with changing results. Model memory covers allocated synthetic objects, not arbitrary malformed addresses.

Fixtures distinguish every event sound branch, conditional view impulse and unconditional eligible velocity impulse; signed skill conversion; low-byte flags and waiting state; full-EAX predicates; deadline equality/NaN, skin variants and negative zero; death latch/owner/counter thresholds; exact damage type versus combined flags; fresh target/own pev, basis/time reads; timer/skin-before-callback ordering; caller-stack mutation versus literal damage bits. Tests make no claim that synthetic callback mutations occur in the live engine. Parent/helper internals, actual scheduling, visibility, model validity, save/load roundtrip, sound, physical movement and player camera rendering remain separately reviewed/external, not runtime-validated here. Alternate FP modes, signaling-NaN traps, allocator behavior, dangling pointers and reentrant lifetime safety are not established. These are reconstruction contracts, not recovered original source files or full game equivalence.
