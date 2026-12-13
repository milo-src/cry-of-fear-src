# PASS276 — CFacelessV: полный статический разбор 15 тел

Оригинальная hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны все 15 canonical C и все 841 native instructions, 3120 bytes. Native bytes независимо сопоставлены с PE; JSON содержит полные диапазоны, C/ASM/byte hashes, raw таблицы и строки. DLL не запускалась. M=this, V=DWORD[M+4], G=DWORD[10223188], S=DWORD[G+98]. Адреса/offsets/masks hex; float-значения и количество аргументов decimal. f32 обозначает отдельное SSE/FSTP округление, а не произвольное упрощение выражения.

Identity родителя: native RTTI CFacelessV непосредственно наследует CBaseMonster, **не CFaceless**. Vptr101ae5e8,145 slots, parent101a4a3c; own bindings: 2c→1003a7d0,30→1003a690,50→10039f90,60→1003ab10,64→1003a920,6c→1003a380,11c→10039fb0,170→10039f70,174→10039f80,1c0→1003a790,1dc→1003a310,230→10039eb0,238→1003a620. AttackSound10039f10/HeadImpactSound1003a210 nonvirtual. Save38→100c1ec0 и Restore3c→100c19a0 идентичны parent; factory/export/полное RTTI закрепляет общий пакет родителя. В данном диапазоне **нет собственных Save/Restore или GetSchedule тел**; наличие 15 методов не означает, что весь inherited AI/serialization повторно разобран. Общие helpers используются по уже закреплённым контрактам, без нового REVIEW.

## 0x10039eb0 — CFacelessV_AlertSound

Выбирает один из трёх звуков тревоги faceless с отдельно выбранной высотой тона.

Thiscall без stack args, plain RET. Сначала RandomLong(0,9), pitch=result+95 с DWORD wrap; затем RandomLong(0,2), индекс таблицы10212280. Четыре старших аргумента звукового вызова уже лежат на стеке во время второго RNG, но RNG получает только два аргумента. После RNG свежий M.pev.edict передаётся в100fc9f0(edict,2,sample,1.0f,0.8f,0,pitch), cleanup28 bytes. Таблица содержит faceless_alert10/20/30.wav. Локальной проверки возвращённого RNG index нет; не доказывается distribution или audible output. Sound helper может дополнительно преобразовать volume согласно собственному контракту. Никакого осмысленного bool EAX не задаётся.

## 0x10039f10 — CFacelessV_AttackSound

Воспроизводит один из двух голосовых звуков атаки faceless.

Thiscall(),RET. RandomLong(-5,5)+100 для pitch, затем RandomLong(0,1) для таблицы10212278 (faceless_attack1/2.wav). Семь DWORD100fc9f0 как у AlertSound, channel2. Порядок RNG и staging четырёх последующих аргументов сохраняется; после обоих RNG свежий pev/edict. Этот метод вызывается напрямую HandleAnimEvent после ещё одного RandomLong(0,1), а не безусловно при любом событии.

## 0x10039f70 — CFacelessV_CheckRangeAttack1False

Всегда запрещает первый дальний тип атаки собственным predicate.

Ровно XOR EAX,EAX; RET8. Thiscall с двумя игнорируемыми DWORD (обычные dot/distance по slot contract), полный EAX0. Нет чтения this, FP сравнения или side effects. Сигнатура void(void) в Ghidra не отражает RET8.

## 0x10039f80 — CFacelessV_CheckRangeAttack2False

Всегда запрещает второй дальний тип атаки собственным predicate.

Та же отдельная реализация XOR EAX,EAX; RET8, два игнорируемых аргумента. Это отдельное тело, не alias первого. Полный EAX0; никакого обновления cooldown.

## 0x10039f90 — CFacelessV_Classify

Возвращает нестандартный classification override, если он задан, иначе native class7.

Thiscall(),RET. Единственный DWORD M+350 читается в ECX; EAX=7; TEST/CMOVNE выбирает любой nonzero DWORD override, включая отрицательные значения. Нет нормализации или внешних calls. Class7 не превращается здесь в team/friendlyfire predicate.

## 0x10039fb0 — CFacelessV_HandleAnimEvent

Обрабатывает три ближних удара с разными направлениями толчка, звуком попадания либо промаха и необязательным голосом атаки.

Thiscall(eventPointer),RET4. Читает event DWORD без NULL guard. События1/2/3 обрабатываются локально; все остальные передают исходный pointer в100bf310(M,event), затем немедленно возвращаются. Нет проверки иных полей event.

Каждый local event вызывает прямой10087950(M,55.0f,CVTTSS2SI(skillFloat),4,0,0): ровно пять DWORD, RET20 helper. Для1/2 skill slot102267b4, для3 slot102267b8. CVTTSS2SI truncates toward zero; NaN/overflow при masked invalid даёт integer-indefinite80000000, не saturating conversion. Helper возвращает hit private, а не bool нанесённого урона; см. server-monster-melee-geometry. Неизменный helper может вернуть hit и при неположительном damage.

NULL hit выбирает miss sound. NonNULL всегда выбирает strike sound, даже если его flags не позволяют локальный толчок. При lowBYTE hit.V.flags&28h (FL_CLIENT|FL_MONSTER) локально:

| event | punchangle | velocity update |
|---|---|---|
|1|z=-18, затем x=5|V.velocity -= G.v_right*100|
|2|z=+18, затем x=5|V.velocity += G.v_right*100|
|3|только x=5, z/y сохраняются|V.velocity -= G.v_forward*100|

Для1/2 между записями punch.z и punch.x повторно читается hit.pev; затем ещё раз перед velocity. Basis берётся из текущего G, который мог измениться внутри melee helper. Не делается отдельный MakeVectors. Все component multiply/add/sub — f32; XY сохраняются одним QWORD, затем Z отдельным DWORD. Нет velocity clamp/ground/alive guard. Hit private сохранён только до этих действий; нет lifetime validation.

Strike: RandomLong(-5,5)+100, затем RandomLong(0,2), таблица10212294 fist_strike1/2/3.wav. Miss: тот же pitch, затем RandomLong(0,1), таблица102122a0 fist_miss1/2.wav. После RNG свежий ownV.edict;100fc9f0(edict,1,sample,1.0f,0.8f,0,pitch). Затем ещё RandomLong(0,1); любой полный nonzero вызывает прямой10039f10(M). Никаких health/stamina/player-only gates в caller нет. При sound/RNG callbacks нет rollback.

## 0x1003a210 — CFacelessV_HeadImpactSound

Выбирает один из четырёх звуков удара по голове faster, используемых защищённой головой этого варианта.

Thiscall(),RET; nonvirtual helper вызывается TraceAttack. RandomLong(0,3), unsigned index<=3; отрицательный или слишком большой mock/result выходит без второго RNG и без звука. Таблица четырёх targets1003a2f8 находится ПОСЛЕ body end1003a2f6 и закреплена отдельно. Каждая допустимая ветвь RandomLong(0,10)+95, затем100fc9f0(fresh ownV.edict,3,corresponding faster_headhit1..4.wav,1.0f,0.8f,0,pitch). Нет guards общего pitch, никакой собственной обработки урона.

## 0x1003a310 — CFacelessV_IgnoreConditions

Дополняет общую маску игнорирования условий во время attack/flinch activity и обновляет отдельный deadline.

Thiscall(),RET, полный EAX. Сначала прямой100bf880(M), его result сохраняется в EDX; только ПОСЛЕ callback читается M.activity+214 и clock/deadline. Activity1e: COMISS(deadline=M368,now), JB пропускает OR при deadline<now ИЛИ unordered. При ordered deadline>=now возвращает baseMask|300h. Равенство входит; NaN не входит. Другие activity: только1a/1b при COMISS(now,deadline), strict ordered now>deadline пишут M368=f32(now+2.0f). При равенстве/NaN запись не выполняется. Остальные activity не читают clock и не пишут deadline. Возвращается исходная baseMask без дополнительных bits на flinch-path. Сравнения не заменены epsilon или универсальным greater-equal. Base helper имеет собственный cinematic callback; mutations activity/deadline/time от него учитываются.

## 0x1003a380 — CFacelessV_KilledAndDropValve

При первой смерти учитывает убийство, скрывает bodygroup и пытается создать ключ-клапан; затем уведомляет owner и завершает обычный monster-death переход.

Thiscall(attackerEntvars,gibPolicy),RET8. Если lowBYTE M.memory2ec&80 уже установлен, вызывает прямой1008ac70(M,gibPolicy). В неизменном бинарнике это always0/RET4, поэтому немедленный return, без bodygroup/counters/drop. Сохранённая true-ветвь вызывает10087940(M), отдельный no-op RET0. SDK gib logic не подставляется.

На первом входе сначала1000eb40(M,group0,value1), затем читает attacker.edict20c без NULL attacker guard. NULL edict→engine PEntityOfEntOffset(0), cell1022305c; NULL результат/private пропускает reward. NonNULL private Q.virtuald0 полный EAX!=0 разрешает INC Q670 при M200&04000000h, иначе INC Q674. DWORD wrap, имена counters не выводятся из соседства. Затем100befc0(M,current own classname+freshS,Q); первый arg helper не использует по старому контракту, reward зависит от его собственных survival gates. Эти callbacks выполняются ДО dead latch, поэтому повторный reentrant Killed здесь не блокируется.

Если свежий V.iuser1+248==0:1000e7c0(M,1,&localOrigin,&localAngles) через GetAttachment. Локальные outputs заранее не обнулены; их координаты полагаются на engine contract. Затем cdecl100179f0("item_key",literal("inventoryitems/valve.txt")-freshS,&localOrigin,&globalVector10222f34,currentOwnEdict,0), шесть DWORD. Не подставлять в качестве angles attachmentAngles: используется именно globalVector. На successful returned private K заново вычисляет literal−freshS→freshKV.message1d8; KV.angles.x=0; повторно KV.angles.z=0; y не меняется. Затем10119320(&freshOwnV.angles) устанавливает basis. FreshG и ownV дают для каждой оси KV.velocity=f32(f32(f32(G.forward*50)+ownVelocity)+f32(G.up*10)), порядок как SSE. Destination KV перечитывается непосредственно перед XY/Z stores. Даже при CreateNULL свежий M.V.iuser1=1; failed drop больше не повторяется обычным следующим Killed. Ненулевой исходный iuser1 пропускает всю попытку без нормализации значения.

После drop (либо skip) M.memory|=80h; cached currentV.edict используется для100fc9f0(channel1,"common/null.wav",1.0,.8,0,100). После sound свежий ownV, M.conditions180|=100h, M.idealState228=8. Raw owner19c либо engine offset0→private; при nonNULL вызывает owner.virtual54(fresh ownV), без IsPlayer/serial/alive gate. Затем снова прямой ShouldGib1008ac70; его constantfalse ведёт дальше, true stub path статически недостижим.

Если freshV.flags lowBYTE&20h: заранее загружает M.vptr, M.Touch7c=0, virtual144(M) BecomeDead, затем freshV. COMISS(-99.0,health), JBE пропускает запись при health>=-99 и unordered; только ordered health<-99 пишет+0.0. В конце M.idealState228=8 ещё раз. Owner callback не обнуляет owner здесь. Нет общей очистки Think, immediate free или undo уже выданного предмета. Возвращаемый EAX не определяется как bool успеха смерти/выдачи.

## 0x1003a620 — CFacelessV_PainSound

С вероятностным gate воспроизводит один из двух звуков боли faceless.

Thiscall(),RET. Сначала RandomLong(0,9)+95 независимо от будущего gate; затем RandomLong(0,5). Signed result>=2 сразу выходит, сохранив уже израсходованный RNG. При result<2 (включая anomalous negative) RandomLong(0,1) индексирует1021228c и вызывает100fc9f0(freshV.edict,2,faceless_pain1/2.wav,1.0,.8,0,pitch). Реальные вероятности определяются внешним RNG, здесь нет timer/debounce.

## 0x1003a690 — CFacelessV_Precache

Предзагружает текущую либо стандартную модель twisterv и полный набор используемых звуков.

Thiscall(),RET. M.V.modelb8 nonzero→freshS+string_t, иначе101ae82c="models/twisterv.mdl";10116990(model). Затем строго пять циклов10116a30: strike3, miss2, attack2, alert3, pain2; таблицы читаются при каждой итерации. Следом четыре отдельные faster_headhit1..4.wav. Итого16 sound requests, model request1. Последние четыре cdecl arguments снимаются вместе16bytes; нет ошибок/rollback по возвратам helpers. Item_key/valve.txt в этом методе отдельно не precached. После выбора model объект больше не читается. Полная загрузка ресурсов и engine effects остаются внешней зависимостью.

## 0x1003a790 — CFacelessV_SetYawSpeed

Берёт yaw-speed из cvar, отбрасывает дробную часть и записывает результат как float.

Thiscall(),RET. CVarGetFloat("cof_monsterhumanyawspeed")→ST0→FSTP float32 local→CVTTSS2SI signed32→CVTDQ2PS float32→freshV.yaw_speed+b0. Именно двукратная конверсия, не прямая запись cvar. При masked invalid NaN/Inf/out-of-range даёт80000000, затем float-2147483648; finite fractional truncation toward zero. Нет ограничения знака/диапазона. Pev перечитывается после cvar callback; не возвращает conversion как bool.

## 0x1003a7d0 — CFacelessV_Spawn

Создаёт humanoid collision hull и исходное состояние варианта twisterv с health из skill-поля только при нулевом map health.

Thiscall(),plainRET; native dynamic stack realignment восстанавливает EBX/EBP/ESI и исходный caller stack. Сначала fresh virtual30(M) Precache. После callback свежий model string_t выбирает SetModel10222f50(current edict,customS+model или models/twisterv.mdl). Затем CVarGetFloat("cof_monsterhumanscale")→FSTP32→CVTTSS2SI int a. Bounds: mins=(float(NEG32(a)),float(NEG32(a)),+0), maxs=(float(a),float(a),72.0). NEG32 INT_MIN остаётся INT_MIN, поэтому invalid conversion не даёт симметричный положительный max. Отрицательный scale не исправляется; int→float через CVTDQ2PS.1011a030(currentV,&mins,&maxs), cdecl3args; cleanup16 также удаляет оставшийся cvar argument.

После bounds freshV.solid10c=3, rereadV.movetype108=4, M.bloodColor31c=f7. Fresh health UCOMISS +0/LAHF/TEST44: только ordered ±0 заменяется raw DWORD float skill102267b0. NaN, Inf, отрицательный и nonzero map health сохраняются. После zero replacement V перечитывается. View_ofs178=(0,0,28), M.fieldOfView208=.5f, M.monsterState224=0, M.capabilities304=340h. Загружает freshvptr перед этими последними тремя stores, затем virtual13c(M) MonsterInit. После callback ничего не перезаписывает. Нет собственной записи max_health, classificationoverride, flinchdeadline368, iuser1 или schedule table. Default zero-init/factory и inherited initializer — отдельные источники их состояния.

## 0x1003a920 — CFacelessV_TakeDamage

Для damageBits, точно равных2, добавляет импульс от центра inflictor и уменьшает передаваемый базовому монстру урон до30%; остальные значения передаются без такого преобразования.

Thiscall(inflictorV,attackerV,floatdamage,DWORDbits),RET16; полный EAX результата прямого1008bc50 сохраняется, несмотря на void Ghidra. Special branch только CMPbits,2 equality, не bits&2. Дляbits3/82 импульса caller нет и effectiveDamage raw inputfloat. Нет entry health/takedamage/immunity guard; они могут находиться ниже.

При exact2 разыменовывает inflictor без NULL guard: delta.axis=f32(ownOrigin.axis-f32(f32(I.absmax.axis+I.absmin.axis)*.5f)). sq=f32(f32(dy*dy)+f32(dx*dx)), затем f32(sq+f32(dz*dz)); расширение до double. UCOMISD(0,sq), только ordered sq<0→1016be90 libm fallback, иначе SQRTSD (включая NaN); length сужается в float32. Только ordered length==±0 даёт(+0,+0,1). Иначе reciprocal=f32(1/length), direction components=f32(delta*reciprocal), включая unordered/Inf. Нет epsilon/finite/safe-normalize guard. Отдельный libm fallback не объявляется полностью восстановленным этим caller.

Прямой10087da0(M,ORIGINALdamage)→ST0→FSTPfloat32 force. Direction сохранён в locals до callback. После него freshownV; velocity.axis=f32(f32(direction.axis*force)+currentVelocity.axis). XY QWORD затем Z DWORD. EffectiveDamage=f32(double(originalDamage)*double0.3), raw constant101a1378; inputstack damage сам caller не изменяет; для умножения1003aa85 перечитывает [EBP+10] ПОСЛЕ DamageForce, а не использует snapshot до helper. Force вычисляется до уменьшения damage и имеет собственные volume/cap правила.

EffectiveDamage сохраняется локально ДО freshvirtualbc(M) IsAlive. Full EAX!=0 и свежий BYTE M1fc==0 разрешают freshvirtual238(M) PainSound. После sound fresh stack attacker/inflictor/bits передаются с сохранённым effectiveDamage в1008bc50(M,...). Результат base возвращается без bool-нормализации. Нет rollback уже добавленного velocity при rejected base damage, callbacks могут менять объект/его pev, base заново выполняет свою политику. Direct helper/callback lifetime revalidation отсутствует.

## 0x1003ab10 — CFacelessV_TraceAttack

Удар по hitgroup1 создаёт sparks и звук головы, но передаёт базовому TraceAttack нулевой урон; остальные hitgroup сохраняют урон.

Thiscall(attackerEntvars,floatdamage,Vector direction BY VALUE,TraceResult*,bits), **семь DWORD/RET28**, не pointer-to-vector ABI. Trace pointer исходно сохраняется в ESI. Без NULL guard читает trace.hitgroup+34; при точном1 записываетfloat+0 во входной stack slot tracePointer, после чего1011a290(&trace.endpos+14) (уже REVIEW Sparks temp-entity sender, НЕ ricochet), затем прямой1003a210(M). Оригинальный tracePointer остаётся в ESI. После sparks/headsound1003ab72 перечитывает scratch[EBP+1c] для effectiveDamage: adversarial callback mutation этого бывшего trace slot меняет damage, но не cached trace pointer. При остальных group raw floatdamage копируется в тот же stack scratchslot.

После callbacks заново читает incoming attacker/direction threeDWORD/bits; trace argument использует cached ESI, даже если callback менял исходный caller tracePointer slot (этот слот уже scratch). Заново собирает семь DWORD для1008c4d0(M,attacker,effectiveDamage,dirX,dirY,dirZ,cachedTrace,bits), затем RET28. Base TraceAttack выполняется и при нулевом damage: это не early return/no effects и не отмена любых downstream hitgroup/blood rules. Нет отдельного alive/armor/type/bitmask guard; sparks/headsound происходят до base.

## Ограничения и зависимости

Старые contracts закрепляют10087950 melee ABI,100bf880 base ignore mask,1000eb40 bodygroup,1000e7c0 attachment bridge,100befc0 survival reward,10087da0 force,1008bc50/base1008c4d0 damage,1008ac70 constantfalse и10087940no-op,1011a290 Sparks. Engine random/precaching/model/attachment/physics/audio callbacks не исполнялись. Skill float slots — mutable runtime values, не начальные PE constants или фиксированный урон. Имена skill vars/сравнение с соседним CFaceless должны опираться на producer/identity evidence общего пакета, а не только общий префикс звуков. Все15 статически прочитаны; instruction fixtures ниже отдельно ограничены проверяемым subset, не эквивалентностью всей игры.

Проверочный subset: 2647 cases / 42352 decoded steps / все264 instructions десяти полных small bodies (913B), см. fixtures_variant.md. Остальные пять тел (four combat +Spawn) полностью статически разобраны, но native fixtures этого пакета их не исполняют. Утверждение о полном восстановлении всех исходников или runtime parity отсюда не следует.
