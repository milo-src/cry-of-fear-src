# CFlier: damage, смерть и concrete inherited callbacks

Pass34, baseline2189 REVIEW/6466 pending. Ровно6 новых primary; full saved C/native каждой прочитаны. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static only, оригинальная игра/ресурсы не менялись и не запускались. Native ABI, callbacks, bit masks, timing и quirks имеют приоритет над удобной реконструкцией. Offsets/адреса/masks hex; RET sizes и обычные числа decimal. M=this, V=[M+4], G=[10223188].

RTTI/factory lifecycle подтверждает CFlier (export monster_nerd) vtable101afb7c. Новые слоты60/64/6c/7c/128/210 связаны с перечисленными primaries. Native save MONSTER подтверждает m_bWaitingToDie BYTE1fc; M200 подписан по точному damage writer, а player670/674 по прежнему stats writer. Поддержка не автоматически становится новой карточкой. Замкнутые generic contracts: [damage](../server-monster-damage/contract.md), [death](../server-monster-death/contract.md), [squad death](../server-derived-death/contract.md), [RunAI](../server-monster-hearing/contract.md), [reward](../server-monster-decisions/contract.md), [stats](../server-stats-lifecycle/contract.md).

## 0x100424c0 — CFlier_TraceAttack_HitgroupEightSparks

Для hitgroup8 запрашивает sparks и head-hit звук, передаёт положительный ноль damage общему TraceAttack; остальные попадания передаёт без изменения damage.

ABI ECX=M; stack(first entvars*,float damage,direction Vector BY VALUE xyz,TraceResult*TR,int bits), семь DWORD, RET28. TR сохраняется в ESI до переиспользования его stack slot. DWORD TR+34 сравнивается с8; NULL/validity/health/takedamage guards отсутствуют. Имя hitgroup8 здесь не приравнивается к голове: строки звука headhit — ресурс, не доказательство модели hitboxes.

При TR.hitgroup==8 сохранить damage=+0.0f в исходном stack slot TR, вызвать cdecl1011a290(&TR.endpos14), затем direct100410a0(M). Engine message callbacks идут до звука и до generic TraceAttack.1011a290: MessageBegin(dest4,type23,origin=&endpos,edictNULL), WriteByte9, WriteCoord текущих endpos.x/y/z последовательно, MessageEnd через tail jump. Семантика TE_SPARKS9 подтверждается const.h; сами resource/backend/transport encoding вне локального тела. Компоненты endpos перечитываются после каждого callback, это не заранее скопированный vector.

Support100410a0: RandomLong(0,3) с unsigned guard<=3 выбирает четыре jump targets10041188. Для каждого отдельный RandomLong(0,10)+95 pitch, затем100fc9f0(ownEdict,3,"faster/faster_headhitN.wav",1.0,0.8,0,pitch), N=1..4 соответственно. Вне0..3 helper возвращает без sound request. Реальная RNG distribution/volume scaling wrapper не заменяется обещанием равной вероятности или слышимости. Другого cooldown нет.

При initial hitgroup!=8 исходный float damage копируется MOVSS без arithmetic, включая NaN/signed zero. После обеих ветвей direct1008c4d0(M,исходный first,выбранный damage,исходные direction xyz,сохранённый TR,исходные bits). Никаких изменений bits или attacker. Generic EAX сохраняется epilogue, но semantic bool здесь не определён. TraceResult не копируется и может измениться при callbacks; решение о sparks основано на исходном hitgroup, а generic повторно читает hitgroup.

Sparks/sound выполняются даже если generic затем отвергнет hit по takedamage или source-player exclusion. Нулевой forwarded damage не означает гарантированное отсутствие всех downstream effects: generic вызывает TraceBleed/кровь/gore/accumulation, а его hitgroup9 заменяет damage runtime multiplier без умножения на исходный damage. Если callbacks поменяли TR.hitgroup на9, нельзя обещать абсолютную неуязвимость только из этого wrapper. Обычный неизменённый hitgroup8 в generic снова задаёт+0. Generic algorithm сохраняется в отдельном monster-damage contract, не новый primary.

## 0x10042340 — CFlier_TakeDamage_PrePainThenBase

До общего TakeDamage условно вызывает pain callback и возвращает точный EAX общего обработчика.

ABI ECX=M, stack(inflictorEntvars*,attackerEntvars*,float damage,int bits), RET16. Сначала свежий virtualbc(); при nonzero и BYTE M1fc==0 свежий virtual238() без args. Native MONSTER descriptor M1fc=m_bWaitingToDie/type12 подтверждает именно BYTE gate; верхние байты DWORD не проверяются. Concrete CFlier virtualbc→10013550 возвращает полный EAX=(V.deadflag174!=2), не health>0 и не только deadflag0.

Concrete virtual238→100418a0. RandomLong(0,5), signed result>=2 завершает; иначе RandomLong(95,105) pitch, затем RandomLong(0,0) sample index10212308 (initial flygare/flygare_pain.wav), EmitSound wrapper channel2,volume1,attenuation0.8,flags0. Native stack уже содержит часть sound args во время второго RNG, но это не шестиаргументный RandomLong из Ghidra. No native time/damage threshold, waiting-byte write или dedup.

После gate всегда direct1008bc50(M,original inflictor,original attacker,MOVSS original damage,original bits). EAX возвращается без изменения, в отличие от void declaration Ghidra. Pre-pain может произойти при takedamage==0, damage0/negative/NaN или при последующем отказе generic. Этот override не блокирует/нормализует damage и не заменяет attacker.

Generic1008bc50 сначала проверяет takedamage, затем опять virtualbc, а при alive и deadflag==0 и waiting BYTE==0 вызывает virtual238 ещё раз. Поэтому при сохранении обычных gates два отдельных pain helper вызова за один TakeDamage возможны; RNG может дать0/1/2 реальных запросов звука. Их нельзя сворачивать в один вызов ради удобства. Для deadflag1/других !=2 override допускает pre-pain, но generic deadflag==0 gate второй вызов не допускает. Callback mutations должны перечитываться по native порядку. Generic remainder имеет отдельный полный contract.

## 0x10040ed0 — CFlier_Killed_BaseThenPlayerStatsReward

Сначала выполняет squad/generic смерть, затем учитывает убийство player attacker и вызывает survival reward helper.

ABI ECX=M, stack(attackerEntvars*A,gibPolicy DWORD), RET8; EAX промежуточный, не обещанный bool. Сначала direct10100d50(M,A,policy). Этот support освобождает slot10101980, проверяет leader EHANDLE и при valid вызывает10101860 с leader-private-or-self context, затем generic1008a330. Вызов base стоит ДО всех действий counters/reward. Исходные два args сохраняются, собственных health/once/dead guards нет.

После возврата base прочитать A.edict20c без NULL A guard. При edictNULL вызвать PEntityOfEntOffset(0); при итоговом NULL return. Взять edict.private7c; приNULL return. Затем attackerPrivate.virtuald0(); если0 return. Код не проверяет повторно A/edict/lifetime после callbacks, не использует V.owner и не требует flags FL_CLIENT вместо virtuald0.

При player result fresh DWORD M200 &04000000h выбирает INC DWORD player670, иначе INC player674. Полный 32-bit wrap естественный для INC. Это последний damage-type snapshot по writer1008bc50(M200=bits), не текущий gibPolicy и не weapon class. Имена counters подтверждены отдельным stats writer: monsterskilledmelee670 и monsterskilledshooting674. Любой non-melee mask, в том числе0, выбирает shooting; наличие fire/explosion/projectile типа не меняет локальный выбор. M30c накопленный m_bitsDamageType здесь не читается.

Потом заново V.classname0 и G.stringbase98, direct100befc0(M,classnameString,attackerPrivate), RET8 у callee. Его первый stack аргумент не используется; helper сам перечитывает identity и gates10222f14!=0/10222f20==0. Поэтому stats increments уже выполнены даже если survival reward gate отказал или drop creation неудачна. Полный reward/item/TimerPlus алгоритм отдельно в monster-decisions; здесь не добавляется дополнительная награда.

Generic death memory80 latch не охватывает хвост этого override: повторный вызов снова проходит base cleanup, затем при player снова increments counter и вызывает reward, даже если generic1008a330 уже вернулся по latch. Нет проверки успешности base, resetting attacker, stats dedup, local rollback или синхронного удаления. Эти особенности сохраняются буквально; фактическая достижимость повторного вызова и engine lifetime отдельно.

## 0x10041890 — CSquadMonster_ReturnThisPrivate

Возвращает входной ECX как полный EAX private pointer; concrete squad/flier identity callback.

Полное тело три байта 8b c1 c3: MOV EAX,ECX; plain RET. Нет stack args, cleanup, dereference, pointer adjustment или проверки RTTI/NULL. При ECXNULL возвращаетNULL. Сохраняет арифметические flags; MOV/RET не меняют их. Saved C void(void) и прежний автоматически выведенный template «пустая реализация» потеряли значимый return value.

Native RTTI/vtables CFlier101afb7c и CSquadMonster101af8e4 связывают virtual7c с этим адресом. Existing squad-coordination contract использует этот slot для извлечения squad-capable private; там identity верна только для этих concrete bindings. Нельзя считать все произвольные virtual7c no-op/cast либо обещать тип объекта только по этому helper. Offset7c в VTABLE не равен instance field M7c Touch: это разные адресные пространства.

## 0x10041a80 — CFlier_RunAI_TailBaseMonster

Пятибайтовый tail thunk передаёт CFlier в существующий общий RunAI без дополнительных эффектов.

Полный native диапазон10041a80..10041a84: E9 eb0e0800→100c2970. ECX/stack/return address/flags передаются без локальных записей; effective ABI ECX=M, без stack args, plainRET целевого тела. Нет отдельного call frame и нет собственного RNG, scheduling или состояния. Длинный saved C — развёрнутый целевой100c2970, не инструкции внутри этих5bytes.

Target100c2970 полно прочитан как support и ранее REVIEW в monster-hearing: states1/3→RandomLong0..99 и conditional virtual234; state!=0/5/8→Look(CVTTSS2SI viewDistance),Listen,conditions mask IgnoreConditions,GetEnemy,validated/re-resolved enemy callback,virtual1d8; всегда trigger,virtual204,scheduler,затем clear conditions100/200,states2/3/4→M344=1. Порядок callbacks и свежих reads не меняется thunk. Concrete callbacks продолжают брать CFlier vptr: это не перевод объекта в CGenericMonster и не hardcoded Generic stubs.

Slot128 CFlier указывает на thunk, а не непосредственно на generic target. Это различие важно для native binding/xrefs и адресов function pointers. Target уже закрыт отдельной карточкой и не считается новым primary. Другие derived virtual overrides и engine effects остаются внешними contracts.

## 0x10040a30 — CFlier_GibMonster_TailSharedHandler

Пятибайтовый tail thunk связывает CFlier slot210 с shared body-gib handler10089d40, сохраняя concrete dispatch.

Полное native тело E9 0b930400→10089d40, effective ECX=M,no stack args,plainRET. Не дополнительный producer/constructor и не вызов generic stub10087940. Saved C разворачивает всё целевое тело; это support boundary, не ещё один новый REVIEW. В частности связь vtable не доказывает, что normal CFlier Killed автоматически вызывает этот slot: его direct generic path использует отдельный false ShouldGib1008ac70/no-op10087940.

Полный target C/native прочитан: сначала sound common/bodysplat.wav channel1,volume1,attenuation0.8,flags0,pitch100, затем virtuald0. Concrete CFlier d0→0,214→10013520(0),218→1008a2b0,21c→1008a280,220→10088470. Classify50→10040770(5);218/21c сначала требуют class!=0/1, потом M31c==247/195 соответственно. Поэтому при обычном Spawn M31c=247 выбирается human-blood branch, имя CFlier не заставляет выбрать alien gibs. При изменённом bloodColor195 выбирается alien branch, при остальных значениях fade branch. Нельзя заменять live M31c постоянным247 после Spawn.

Human branch читает violence_hgibs через CVarGetFloat, ST0 округляет вfloat32; только ordered zero пропускает producers, NaN/nonzero проходят. При разрешении1008b0b0(V),затем1008b390(freshV,4,1). Alien branch аналогично violence_agibs и1008b390(V,4,0). В обеих branches local marker=1 ставится ДАЖЕ при cvar0. Затем свежий virtuald0; при0 иmarker1 M78=101028e0 SUB_Remove, fresh virtual8(float+0). Поэтому cvar0 подавляет producers, но не дальнейшее scheduling removal в этом пути. Source contents/spawn results данных producers не закрыты этим thunk.

Если оба blood predicates false,marker0 и fresh IsPlayer0→virtual22010088470: framerate0,velocity копируется из shared10222f34..3c, movetype0,avelocity копируется из того же shared vector,animtime=now,effects|20h, затем StartFadeOut1008ac50 и diagnostic. Эти shared values не объявляются гарантированными нулями из одного чтения PE. Fade scheduler/renderer отдельно. При изменённых overrides shared target поддерживает player/custom-model ветви; его direct player branch включает7 simon body pieces0..6 при violence_hgibs!=ordered0. Никакой новый hitbox/death/gib эффект не добавлялся.

## Границы и воспроизведение

Связаны [lifecycle](../server-flier-lifecycle/contract.md), [combat](../server-flier-combat/contract.md), [tasks/movement](../server-flier-tasks-movement/contract.md) и [projectile](../server-flier-projectile/contract.md). Закрыты именно6 primary, включая identity и два exact tail thunk, а не весь target call graph. Общие gib producers, callbacks lifetime/reentrancy, текущие globals, engine audio/rendering/trace и runtime parity не доказаны запуском. Нет дедупликации повторной смерти/pain или «исправления» оригинальных quirks.

capture.py сохраняет bounded25C/ASM, native PE bytes/RTTI/descriptors/API/strings, limited LE32 data refs и lexical saved-C navigation. Отсутствие данных refs не доказывает отсутствие indirect/dynamic calls. verify.py независимо отображает PE sections без index_evidence. capture→write_notes→verify воспроизводим; initial pending blocks сохраняются при дальнейшей интеграции каталога.
