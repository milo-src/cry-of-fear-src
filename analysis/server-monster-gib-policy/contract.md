# CBaseMonster/CGib: выбор и создание фрагментов тела

Pass38, ровно семь primary. Baseline2245 REVIEW /6410 pending. Полные saved C/native оригинальной server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Только статический анализ, без запуска/переноса игры. M=this, V=M.pev(+4), S=source entvars*, Q=созданный CGib, QV=Q.pev, G=*(10223188). Addresses/offsets hex; числа параметров, count/body и физические константы decimal, если нет0x. f32 означает каждое отдельное округление scalar SSE/FSTP float32; x87 обозначает ST0 промежуточную точность текущего FP environment, не заранее округлённый float.

[Общая смерть и одиночный producer](../server-monster-death/contract.md) → этот dispatcher/head/random family; [CFlier concrete dispatch](../server-flier-death-damage/contract.md); [death activity](../server-monster-death-activity/contract.md). Эти этапы не объявляются одним безусловным death pipeline: generic Killed вызывает отдельный no-op GibMonster10087940. Старые hash-pinned документы не меняются.

RTTI CGenericMonster101ce36c и CBasePlayer101a4da8 связывают slot210 с10089d40, slots218/21c с1008a2b0/1008a280. Конкретный d0 у Generic→0, у Player→1; у Player214→10013520(0), у Generic214→100b0690 (live custom model string_t);220 обеих таблиц→10088470. Разрешение произвольного subclass остаётся virtual. CGib factory1002a8e0 создаёт private0xec (236 bytes), vptr101ac480, pev; существующий private возвращает без RTTI test. При allocation failure есть native запись NULL+4, failed CreateEntity не защищён. Ни один producer не добавляет безопасный NULL guard. m_bloodColor=M31c подтверждён MONSTER descriptor; V.body114 не skin110, V.avelocity5c не v_angle74. Player BYTE1f29/501 ниже оставлены raw flags: names не найдены в закреплённых descriptors.

## 0x10089d40 — CBaseMonster_DispatchBodyGibsAndRemoveOrFade

Thiscall ECX=M,noargs RET. Сначала100fc9f0(V.edict,channel1,"common/bodysplat.wav",float1,float0.8,flags0,pitch100), до любого player/cvar gate. Sound helper при mutable BYTE10226489!=0 и pointer!=literal morphine_dream умножает volume через double0.25→float; поэтому здесь engine получает1 либо0.25, не безусловную громкость1. Sentence path для этой строки не выбирается.

Первый virtuald0!=0:100125e0(freshV) получает player private; при nonnull пишет BYTE1f29=1 и BYTE501=1. Затем CVarGetFloat("violence_hgibs") из ST0 округляется FSTP float32 и проверяется UCOMISS/LAHF/TEST: только ordered equal ±0 сразу возвращает. NaN, отрицательное, бесконечность и любой nonzero разрешают семь последовательных1008ad80(freshV,"models/simon_gibs.mdl",body) для body0..6. Callback mutations V учитываются между вызовами. После цикла immediate return: нет повторного d0, удаления M, fade или nonplayer branch. При cvar0 flags и звук уже выполнены; никакие gibs не создаются.

Если первый d0==0, последовательно проверяет virtual214,218,21c с early selection. Slot214 nonzero трактуется как string_t модели, кешируется DWORD в EBX: при violence_hgibs не ordered zero вызывает1008b0e0(freshV,freshG.stringBase+cachedString), затем1008b400(freshV,4,1,freshG.stringBase+cachedString). G/stringBase и V перечитываются после первого producer; string_t не запрашивается virtual214 повторно. Ненулевой custom string_t выбирает эту ветку независимо от его фактической строки.

При214==0 и218!=0: violence_hgibs nonzero/unordered вызывает1008b0b0(freshV), затем1008b390(freshV,4,1). При214==0,218==0,21c!=0: violence_agibs nonzero/unordered вызывает1008b390(freshV,4,0). Все cvar проверки округляют ST0 в float32, и только ordered±0 подавляет producer. Во всех трёх распознанных ветках local selected=true, ДАЖЕ когда cvar0 подавил создание. Если все predicates0, selected остаётсяfalse.

В конце nonplayer path повторно вызывает virtuald0. Если теперь!=0, выходит без remove/fade. Если0 и selected=true: сначала M78=101028e0 SUB_Remove, затем virtual8(+0.0f). Это relative scheduling request, не непосредственное удаление. Если0 и selected=false: вызывает virtual220; конкретный10088470 останавливает framerate/movetype, копирует shared vector10222f34/3c в velocity/avelocity, ставит animtime и effects|0x20, вызывает SUB_StartFadeOut1008ac50 и Alert("Fading monster!"). SUB_StartFadeOut сначала virtual8(0.2f), затем callbackSUB_Remove; визуального постепенного renderamt fade в этом helper нет. Shared vector не считается доказанным runtime нулём. Порядок callback/scheduling отличается от selected=true и сохранён.

Отдельного health/deadflag/ShouldGib gate и проверки успешности создания здесь нет. Нормальный compiler return не обещает значимый EAX. Engine/client rendering, убийство до этого callback и выполнение отложенного удаления остаются внешними границами.

## 0x1008a280 — CBaseMonster_IsAlienBloodGibClass

Thiscall ECX=M,noargs RET, bool full EAX0/1. Сначала virtual50 Classify; если return0 либо1, немедленно0. Для любого другого signed/unsigned значения проверяет свежий DWORD M31c==0xc3 (195 decimal), XOR EAX перед SETE AL гарантирует полный0/1. Это проверка classification и live bloodColor, не имени модели/RTTI, не health/deadflag и не cvar. Callback Classify может менять M31c до чтения.

## 0x1008a2b0 — CBaseMonster_IsHumanBloodGibClass

Thiscall ECX=M,noargs RET, bool full EAX0/1. Такой же virtual50 gate:0/1 запрещены; далее DWORD M31c==0xf7 (247 decimal). Ни normalizer, ни default blood color не подставляется. Concrete entity с class!=0/1 может сменить выбор human/alien при изменении этого поля; original naming «human» описывает palette/policy, не вид NPC. Native SETE/XOR и fresh field read сохранены.

## 0x1008b0b0 — CGib_SelectHeadModelAndSpawn

Cdecl stack(S), RET без очистки4байт. Если DWORD10222eec==1, выбирает literal models/germangibs.mdl, иначе models/hgibs.mdl. Это точное equality1, не truthiness и не доказанное здесь имя configuration field. Затем1008b0e0(S,model); NULL S передаётся как есть, cvar/доступность модели/count здесь не проверяются. Возврат не обещает указатель созданного gib.

## 0x1008b0e0 — CGib_SpawnHeadModelBodyZero

Cdecl stack(S nullable,model), plainRET. Всегда factory1002a8e0(NULL), Spawn1008ac80(Q,model), затем freshQV.body=0. Если S==NULL, сразу LimitVelocity1008a440(Q) и return: нет origin/velocity RNG/color/health scaling, но создание и Spawn callbacks уже выполнены. Model/header/body0 не валидируются.

Для S!=NULL пишет origin: x=f32(S.origin.x+S.view_ofs.x), y=f32(S.view_ofs.y+S.origin.y), z=f32(S.view_ofs.z+S.origin.z); порядок operands X отличается от других осей и одиночного1008ad80. Затем engine FindClientInPVS(QV.edict) возвращает edict C, независимо от результата вызывается RandomLong(0,100). Если signed RNG<=5 и C!=NULL, D.axis=f32(f32(C.entvars.view_ofs.axis+C.entvars.origin.axis)−cachedQV.origin.axis), где edict offsets1f8/88,1fc/8c,200/90. Нет проверки C.free/private/alive.

D нормализуется10017e70 через float32 squares/sums→double sqrt→float32 length. Ordered length==0 даёт(+0,+0,1); иначе reciprocal=f32(1/length) и component*f32 reciprocal. Направление не определяется camera angles. Затем каждый компонент normalized*300.0f пишется в QV, захваченный перед helper; после записи freshQV.velocity.z=f32(currentZ+100.0f). Negative RNG вне обещанного engine диапазона тоже проходит signed<=5; lower bound0 локально не проверяется.

Иначе три RandomFloat подряд: x∈[-100,100],y∈[-100,100],z∈[200,300], каждый ST0 округляется FSTP в локальныйfloat перед vector store. Далее независимо от ветки два RandomFloat: [100,200]→freshQV.avelocity.x, [100,300]→freshQV.avelocity.y; z не записывается. Итого directed path1 integer+2 float RNG; random path1 integer+5 float RNG. Внутренние RNG Spawn/engine не включены в эти локальные количества.

Затем S.edict; еслиNULL, PEntityOfEntOffset(0), затем edict.private. Без guard private вызывается virtual70 BloodColor и return DWORD записывается Qdc. Для конкретного Generic slot70→10012910 возвращаетM31c; произвольные subclasses остаются virtual. При NULL edict/world/private native может разыменоватьNULL; исправление этой ошибки не входит в контракт.

Читает S.health один раз после BloodColor callback. Ordered health>−50:каждый velocity component MULSS *float0.7. −200<health<=−50:ADDSS v+v, не умножение на2. health<=−200 ИЛИ NaN: MULSS *4.0, поскольку обе COMISS/JBE принимают unordered. Затем всегда1008a440(Q). Origin relink/owner/solid override после Spawn отсутствуют. S и Q lifetime не перевалидируются между callbacks.

## 0x1008b390 — CGib_SelectRandomGibModelAndSpawn

Cdecl stack(S,count,humanFlag), plainRET. Если DWORD10222eec==1, вызывает1008b400(S,count,1,"models/germangibs.mdl") независимо от humanFlag. Иначе humanFlag!=0→(S,count,1,"models/hgibs.mdl"), humanFlag==0→(S,count,0,"models/agibs.mdl"). Count передаётся без проверки, включая0/отрицательные. Поле конфигурации не кешируется общим с1008b0b0: два successive producer могут увидеть разные значения из-за callbacks. Модель и cvars этот wrapper не валидирует.

## 0x1008b400 — CGib_SpawnRandomModelBodies

Cdecl stack(S nullable,count int32,skipHead int32,model), plainRET. Count==0 немедленноreturn без создания. Любой nonzero count сперва factory(NULL)→Spawn(Q,model)→GetModelPtr(QV.edict). NULL modelPtr выходит, оставляя уже созданный Q со Spawn состоянием. При nonnull modelPtr H читает DWORD H+d0=bodypartindex ДО signed count>0 gate. Поэтому count<0 тоже создаёт один Q и читает header, но не проходит body loop/LimitVelocity; это не clamp count к0. Header/bodypart bounds и number of bodyparts не проверяются.

Положительный count: первый Q уже есть. После каждого iteration Qlocal=0; следующий создаётся и Spawn вызывается заново, но GetModelPtr не повторяется. Первый H и его bodypartindex кешируются на весь цикл. Каждый раз RandomLong(skipHead!=0 ?1:0, DWORD[H+bodypartindex+0x40]−1) и результат пишется freshQV.body. Это mstudio bodypart.nummodels при нативном SDK layout; subtract32 wrap сохраняется. Пустая/одномодельная таблица может дать inverted RNG bounds при skipHead; локально не исправляется.

S==NULL пропускает весь origin/velocity/angular/color/health/solid block и выполняет только LimitVelocity(Q), затем следующийiteration. Но body RNG и создание происходят count раз. S!=NULL: три RandomFloat(0,1) последовательно; каждый ST0 умножается x87 FMUL на свежий S.size.axis, затем FSTPfloat32. Origin.x=f32(S.absmin.x+roundedProductX),y=f32(S.absmin.y+roundedProductY),z=f32(f32(S.absmin.z+roundedProductZ)+1.0f). Нельзя заранее округлять RandomFloat перед FMUL либо заменять x87 product на два float32 operations. S pointer фиксирован, поля читаются после каждого callback.

После origin ставит velocity.axis=f32(sharedAttackDirection.axis*−1.0f) из10222f28/2c/30, без нормализации/reset. Для каждой оси перед RandomFloat(−0.25,+0.25) кешируется текущийQV; затем x87 FADD ST0+cachedQV.velocity.axis и FSTP туда же. Значение velocity читается после RNG callback, поэтому нельзя использовать прежний snapshot. Далее один RandomFloat(300,400) округляетсяfloat32 multiplier и умножает все три current velocity компонента SSE MULSS. Затем RandomFloat(100,200)→freshQV.avelocity.x, RandomFloat(100,300)→freshQV.avelocity.y; z сохраняется. Локально1 integer body RNG и9 float RNG на iteration приS!=NULL (3position+3jitter+1speed+2angular); никакой общий random seed здесь не задаётся.

Затем source edict/private resolution и virtual70→Qdc как в head producer, безNULL guard; S.health читается один раз. Ordered>−50→*0.7; −200<health<=−50→ADDSS v+v; <=−200 либоNaN→*4.0. Нативный порядок Z-scale доXY-scale и round float32 сохранён; нет общего double multiply. После scaling freshQV.solid=2 (SOLID_BBOX), SetSize(freshQV,zeroVector,zeroVector) с двумя локальными (+0,+0,+0) vectors. Только после этого LimitVelocity(Q). ДляNULL S Spawn solid1 и его размер остаются, дополнительногоSetSize нет.

После каждой положительной iteration уменьшается локальный signed count на1, цикл пока!=0; исходный count не перечитывается, model argument остаётся исходным pointer. First H может стать stale при engine/model callbacks: отсутствие revalidation является частью исходного поведения. Нет explicit owner/source linkage, lifetime rollback или удаления initial Q при header failure. Return EAX не определён как последний Q.

## Общие supports и пределы

Spawn1008ac80: movetype10,friction float0.55,renderamt255,rendermode0,renderfx0,solid1,classname="gib" через G.stringBase; SetModel и zero bounds. Потом virtual8(4.0f),Qe8=25.0f,Think1008c9c0 WaitTillLand,Touch100877a0 BounceGibTouch,Qe4=9,Qe0=5. Callback assignment происходит после scheduling. Старый death contract описывает native callbacks; здесь они не становятся новым REVIEW.

LimitVelocity1008a440 вычисляет f32(f32(vx²+vy²)+vz²),double sqrt (ordered negative отдельный libm fallback), f32length. Только ordered length>1500.0 входит в clamp; NaN/равенство пропускаются. Затем f32 reciprocal, component*reciprocal*1500 двумя MULSS. Нулевая длина имеет локальный fallback(+0,+0,1), но при неизменнойconst1500 ordered gate делает его недостижимым; infinity может дать NaN components от inf*0. Не ставится finite check. Helper10017e70 использует тот же sqrt/reciprocal порядок и возвращает hidden output pointer EAX,RET4.

SUB_Remove101028e0 сначала вызывает10102c50, потом при orderedhealth>0 пишет0 и предупреждение, затемRemoveEntity(edict). Его внутренний lifecycle callback и фактическое engine removal остаются прежней внешней границей. Этот пакет восстанавливает семь тел и их связи; он не доказывает runtime доступность каждого branch, корректность конкретных моделей, клиентский Aurora renderer или полную систему смертей всехNPC.
