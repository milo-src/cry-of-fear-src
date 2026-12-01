# CFlier animation events → CAcidSpit projectile lifecycle

Pass33, baseline2169 REVIEW/6486 pending. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; только статический разбор. Все9 primary C/native прочитаны целиком. M=CFlier private, P=CAcidSpit private, V=[object+4],G=[10223188]. Offsets/masks/addresses hex; обычные расстояния и count decimal. f32 обозначает отдельное округление float32; особые FP случаи предполагают masked exceptions.

Concrete RTTI CFlier101afb7c и CAcidSpit101af7c4. CAcidSpit наследует CBaseEntity, размер allocatione0; vtable2c Spawn10041da0,38 Save10041b30,3c Restore10041a00,e4 Touch10042390,d0 zero1000db80. Saved descriptor10212400 единственное поле m_maxFrame dc/type10. CFlier event slot подтверждён native table. Global vector layout: forward28..30,UP34..3c,RIGHT40..48; оси нельзя определять по внешнему виду удара.

## 0x10040a40 — CFlier_HandleAnimationEvent

Обрабатывает события2–6: создаёт spit projectile, наносит два боковых удара или трассирует удар вдоль минус local-up; остальные события делегирует base.

ABI ECX=M, stack event*, RET4. Читает только event DWORD0 в собственной ветке. Unsigned(event−2)<=4 выбирает одну из5 ячеек10040e54:2→10040a63,3→10040bba,4→10040cd2,5/6→10040d89. Все остальные значения, включая отрицательные, вызывают direct100bf310(M,исходный event*). Нет NULL event guard, проверки состояния/enemy/cooldown или animation options перед dispatch.

Event2:10119320(&V.angles) непосредственно делегирует engine MakeVectors, затем1000e7c0(M,0,&attachmentOrigin,&attachmentAngles) вызывает GetAttachment(edict,0,...). AttachmentAngles не используется дальше. Два самостоятельных Resolve100177a0(&M184): V первого даёт view_ofs178..180, V второго origin8..10. Нет предшествующего Valid либо NULL private guard. По каждой оси d=f32(f32(firstV.view_ofs+secondV.origin)−attachmentOrigin);10017e70 нормализует локальный vector. Нулевая длина даёт(0,0,1), unordered проходит деление по семантике helper; это не LKP aim100c2150 и не lead velocity.

Затем три последовательных RandomFloat: x[-0.05,+0.05],y[-0.05,+0.05],z[-0.05,0]. Каждый возвращённый ST0 складывается x87 FADD с соответствующей normalized float32 компонентой и сразу округляется FSTPfloat32. После третьего RNG direct10040460 проигрывает attack sample: RandomLong95..105 pitch, затем RandomLong0..1 index из102122f4, EmitSound wrapper channel2,volume1,attenuation0.8,flags0. После звука сохранённые noisy components отдельно MULSS900.0f и cdecl10041ce0(fresh ownV,attachmentOrigin by value,velocity by value), семь DWORD. Повторной нормализации нет: длина скорости не обязана равняться900. Cooldown3bc здесь не записывается: eligibility проверка изменила его раньше; успешный spawn не условие той записи.

Events3/4: текущий float102267cc сначала CVTTSS2SI в signed int, затем10087950(M,55.0f,intDamage,4,0,0). Native helper RET20 принимает5DWORD, хотя Ghidra показывает4; пятый здесь не читается. Helper выбирает MakeVectors/negated-pitch variant через virtuald0, trace hull3 из origin+(0,0,double(size.z)*0.5) вперёд55, может заменить hit в multiplayer TraceModel loop; при hit и positive intDamage вызывает target.virtual64(ownV,ownV,float(intDamage),4). Возвращает hit private даже при damage<=0; callback side effects уже произошли до caller flags gate. NULL hit завершает event без slice sound.

При nonNULL hit только flags LOWBYTE &28h разрешает punch/velocity (это FL_CLIENT8 или FL_MONSTER20). Event3 пишет punchangle.z=−18, event4=+18, оба punchangle.x=5; y не меняется. Затем текущие shared G.right40..48 и G.up34..3c: event3 v[i]=f32(f32(v[i]−f32(right[i]*200))−f32(up[i]*50)); event4 v[i]=f32(f32(right[i]*200+v[i])−f32(up[i]*50)). XY записаны парой, Z отдельно. Basis читается после damage callback и может отличаться от подготовленного helper. Нет перенормировки/очистки ground flag. При flags gate false удар уже нанесён, но punch/velocity пропускаются.

Events5/6:10119240 копирует angles, XORsign только pitch и вызывает MakeVectors. TraceHull start=current origin, end=f32(origin−f32(G.up*96)), noMonsters0,hull1,skip ownedict,result local56bytes. G34 — UP, не forward и не right: это нельзя переписать как выстрел назад. Если result.pHit(+30)==NULL, ранний выход. Иначе взять pHit.private+7c без NULL проверки, вызвать virtual64(ownV,ownV,текущий RAW float102267cc,4); здесь нет truncation damage, так что поведение отличается от3/4. Fraction/takedamage/owner/deadflag локально не проверяются.

Общий успешный tail3/4/5/6: RandomLong(0,0), mutable10212310[index] (исходно flygare/flygare_slice.wav),100fc9f0(fresh ownedict,1,sample,1.0f,0.8f,0,100). Он вызывается и если flags запретили knockback или TakeDamage отверг урон. Event2 идёт отдельным sound путём, unknown event — только base. Sound wrapper может менять фактическую volume глобальным режимом; это параметры запроса, не гарантированный слышимый результат. No runtime execution.

## 0x10041ce0 — CAcidSpit_Shoot

Создаёт CAcidSpit, задаёт spawn/origin/velocity/angles/owner и включает Animate на time+0.1.

ABI cdecl,7DWORD:ownerEntvars*,origin(x,y,z) by value,velocity(x,y,z) by value; plainRET,caller очищает28bytes. ECX не входной this. Factory100402d0(NULL)→P, затем немедленно P.virtual2c Spawn; allocation result не проверяется.10119fe0(P,&stackOrigin) вызывает virtuald0 и engine SetOrigin. Concrete CAcidSpit d0→1000db80 возвращает0, поэтому player-only копия в P618 не исполняется; сам wrapper поддерживает другие classes.

После SetOrigin свежий P.pev получает raw12bytes velocity20..28.1011a8d0(localAngles,&stackVelocity) вызывает engine VecToAngles и возвращает local output pointer; его12bytes пишутся в fresh V.angles50..58. Затем fresh ownerEntvars.edict20c→fresh P.V.owner19c. Owner не используется для вычисления направления или damage attribution внутри Shoot. Ни owner NULL, ни invalid vector не отфильтрованы.

P78=100403e0 Animate, freshG.time float32 расширяется в double, ADD double0.1 из101a1df8, затем округлениеfloat32→freshV.nextthink104. Это f32(double(time)+0.1), не f32(time+0.1f). Возврат EAX случайно сохраняет fresh V pointer, не P и не success bool; API фактически void-подобное. Touch function pointer вручную не ставится: callback уже concrete vtablee4. Нет lifetime timeout, ammo, muzzle tempentity, projectile ownership handle/serial или error rollback.

## 0x100402d0 — CAcidSpit_GetOrAllocatePrivate

Возвращает существующий private edict либо выделяет0xe0bytes CAcidSpit и связывает pev.

ABI cdecl entvars*E,plainRET,EAXprivate. E==NULL:CreateEntity10222f9c(),nonNULL edict→E=edict+80h. При CreateEntityNULL E остаётсяNULL и затем E20c разыменовывается; безопасного failure return тут нет. Если E20c!=NULL и edict7c!=NULL, вернуть уже имеющийся private без RTTI/classname/vptr проверки и без перезаписи pev.

Иначе PvAllocEntPrivateData(edict,0xe0). Успех пишет только P0=101af7c4,P4=E,возвращаетP; нули/конструктор остальных полей не создаются этим телом, поведение allocation engine внешнее. При allocationNULL native XOR EAX,EAX; MOV[EAX+4],ESI пытается записать по адресу4, а не нормально вернутьNULL. Saved C iRam00000004 — реальный небезопасный failure path. ОтдельныйNULL edict перед allocation допустим как аргумент engine, но не гарантируетуспех. No Spawn/Precache call в factory.

## 0x10042540 — acidspit_ExportFactoryThunk

Экспорт acidspit — прямой tail jump в CAcidSpit factory.

Полное тело5bytes E9→100402d0, без собственного frame или аргументной перестановки. Сохраняет cdecl entvars* и EAXprivate underlying factory. Ghidra дублирует большой factory pseudocode внутри export, но native не содержит второй allocator/constructor. Имя export и RTTI связывают mapper entity с CAcidSpit; Spawn выполняется отдельно, в Shoot это virtual2c. Все failure hazards factory сохраняются.

## 0x10041da0 — CAcidSpit_Spawn

Настраивает движущийся sprite projectile и сохраняет последний номер кадра модели.

ABI ECX=P,no args,RET. V.movetype108=5,classname0=literal acidspit101afb34−current stringpool,solid10c=2. Engine SetModel(fresh V.edict,sprites/flier_spit.spr). Нет собственного Precache вызова; CFlier Precache уже запрашивает этот sprite и acid-hit sample, но прямой mapper spawn сам не подтверждает наличие preloaded asset.

После SetModel через последовательные fresh V:rendermode14c=4,renderamt150=255.0f,rendercolor154..15c=(128.0f,0,0),renderfx160=INTEGER100,frame134=0,scale148=0.5f. Не путать renderfx100 с renderamt, lighting или100fps. Два локальных нулевых vector передаются1011a030(V,min,max)→engine SetSize(edict,zero,zero). Столкновение задаётся точечным bbox; никакой beam/model mesh геометрии здесь нет.

Затем engine ModelFrames(fresh V.modelindexb4) возвращает signed EAX; MOVD/CVTDQ2PS→f32, SUBSS1.0f, CVTTSS2SI→Pdc. Native m_maxFrame descriptor type10,count1,flags0,offsetdc. Для обычногоNэтоN−1, но native float roundtrip не эквивалентен integer subtraction для больших значений; clamp/zero-frame check отсутствуют. Spawn не назначает Animate/nextthink/owner/velocity и не делает touch pointer; Shoot добавляет их позже. EAX после возврата — вычисленный int maxFrame, не статус.

## 0x100403e0 — CAcidSpit_Animate

Планирует следующий think через0.1 и инкрементирует sprite frame с особой проверкой старого нуля.

ABI ECX=P,no args,RET; экспорт ?Animate@CAcidSpit@@QAEXXZ. Сначала nextthink104=f32(double(G.time)+double0.1). Затем old=fresh V.frame134, saved flags UCOMISS(old,0), new=f32(old+1),new записан немедленно. Если old ordered==0 (оба signedzero), выход без сравнения maxFrame. При old nonzero илиNaN читает Pdc signedinteger→float32 и fresh V.frame; если ordered frame>float(maxFrame), записать+0, иначе оставить. NaN frame никогда не сбрасывается вторым COMISS/JBE; integermax не бываетNaN.

Таким образом даже maxFrame<=0 на первом old0 шаге допускаетframe1. Проверяется уже новыйframe, а не old; maxFrame=1 даёт0→1→0. Нет elapsed frame delta, studio animation callback, time limit либо проверки Touch/removal. Think scheduling independent from renderer frame rate. EAX неоформленный временный регистр, не bool; callback не вызывает engine draw.

## 0x10042390 — CAcidSpit_Touch

Проигрывает acid impact, наносит прямой урон либо запрашивает blood decal и планирует удаление.

ABI ECX=P,stack targetPrivate*T,RET4. Первое действие RandomFloat(90,110),ST0→float32 local→CVTTSS2SI signed pitch; это float RNG плюс truncation, не RandomLong.100fc9f0(P.V.edict,1,flygare/flygare_acid_hit.wav,1.0f,0.8f,0,pitch). T/targetV проверяются лишь разыменованием после sound callback; нет пропуска owner,self,world,NULL или повторных касаний.

Ordered targetV.takedamage170==0 (включая−0) выбирает decal path. NaN/ненулевое значение выбирает damage path. В decal ветви fresh projectileV.origin=start; end[i]=f32(f32(V.velocity[i]*10.0f)+origin[i]). Это velocity*10 в worldunits, не normalized10units и не segment старого кадра.1011a800(start,end,0,ownedict,&TraceResult)→TraceLine(noMonsters0). Затем RandomLong(0,5)+13decimal→101180b0(trace,logicalDecal). Нет local fraction/hit-normal/owner gate.

Raw table1021b940 records13..18 имеют имена {blood1..{blood6; runtime engine decal index лежит вDWORD+4 каждого8byte record и в образе0. General helper отвергает negative index/value, ordered trace.fraction==1, а при pHit.private nonNULL требует virtualc0()!=0. Для nonzero IndexOfEdict(low16) пишет entity variant opcode68h либо76h,дляworld74h либо75h (highengineindex>255 вычитает256); MessageBegin(dest0,type17h,originNULL,recipientNULL),WriteByte(opcode),WriteCoord(endPos.x/y/z),WriteByte(index),приentity WriteShort(signextended low16 index),MessageEnd. Упомянутые logical13..18 не вызывают отдельный scorch branch11/12. Это blood-decal tempentity, не acid explosion/radius damage; фактическое отображение engine внешнее.

Damage branch вызывает T.virtual64(currentProjectileV,currentProjectileV,RAW float102267c4,damageBits0). Оба inflictor/attacker — projectileV, не V.owner; сохранённый ownerShoot здесь не читается. Нет integer damage conversion, radius falloff, team checks, poison timer или clamp; дальнейшая damage policy принадлежит target override. Возвращённый EAX проигнорирован.

Обе обычные ветви в конце перечитывают P.V, затем P78=101028e0 SUB_Remove; fresh G.time rawDWORD→V.nextthink104. Удаление запланировано на текущийtime, не выполняется синхронно Touch. Solid/velocity/touch callback остаются прежними: локальная once-only защита отсутствует, поэтому до engine think не доказана невозможность повторного Touch. SUB_Remove позже вызывает cleanup10102c50, обнуляет orderedpositive health с diagnostic и RemoveEntity; cleanup/engine scheduling отдельно. Никаких новых игровых эффектов не добавлено.

## 0x10041a00 — CAcidSpit_Restore

Восстанавливает CBaseEntity layer, затем единственное поле m_maxFrame класса CAcidSpit.

ABI ECX=P,stack restoreContext*,RET4,EAXstatus. Сначала direct10017f30(P,ctx). Нулевой результат вернуть без собственной секции; inherited restore уже мог изменить entity и даже precache/SetModel/SetSize выполнить независимо от status. Приnonzero ECX=ctx,10117010("CAcidSpit",P,10212400,1),его EAX возвращается как есть. Native descriptor m_maxFrame type10 integer,offsetdc,count1,flags0; это не FIELD_TIME, не sprite pointer. Отдельных Spawn/Animate/ModelFrames здесь нет; inherited frame/nextthink/owner/function fields обслуживает базовый serializer. Нет rollback при reader error или доказанного runtime save roundtrip.

## 0x10041b30 — CAcidSpit_Save

Сохраняет CBaseEntity layer и integer m_maxFrame под именем CAcidSpit.

ABI ECX=P,stack saveContext*,RET4,EAXstatus. Direct10018000(P,ctx) сначала включает inherited virtual14/ENTVARS/BASE serialization. При0 вернуть0. Иначе текущий V.targetname1d0!=0 выбирает stringpool+targetname,иначе stringpool+classname0; globalname4 здесь не используется.1011adc0(ctx,label,"CAcidSpit",P,10212400,1),результат EAX сохранён. Writer canonical success1 не означаетчто wrapper локально проверяет byte capacity или весь файл на диске.

CAcidSpit собственная секция содержит только m_maxFrame dc/type10. Не добавлять CFlier3bc nextSpitTime: parentclass projectile — CBaseEntity, не CFlier/CBaseMonster. Model frame/velocity/owner и scheduled function входят в inherited serialization, при отсутствии собственного поля это не доказательство потери этих состояний. Save не переназначает think/touch и не пересчитывает maxFrame; inherited effects и частичная запись до отказа сохраняются.

## Связи и оставшиеся границы

[CFlier lifecycle](../server-flier-lifecycle/contract.md) задаёт модели/звуки и собственный cooldown; [combat](../server-flier-combat/contract.md) меняет cooldown при успешном range predicate до event2. [Attack policy](../server-monster-attack-policy/contract.md) описывает общий aim, который конкретный event2 здесь обходит. [Serializer](../server-serializer/contract.md) и engine API bindings остаются отдельными слоями. Base HandleAnimEvent и target damage overrides не получают новый REVIEW этим пакетом.

Замкнута статическая конкретная цепь event→Shoot→factory→Spawn→Animate→Touch→deferredRemove, плюс собственные Save/Restore/export. Engine collision/owner suppression, model attachment generation, resource availability, actual message rendering, game rules/multiplayer helper effects, callbacks reentrancy, MXCSR/x87 exceptions и runtime parity не подтверждены запуском. Нет глобального утверждения о полной реконструкции оружия/монстров. Исходные игровые файлы не менялись.
