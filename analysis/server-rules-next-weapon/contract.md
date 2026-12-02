# Rules: следующий weapon, отложенный switch и flare fidget

PASS143. Полный статический разбор шести C/native bodies, original server SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Игра не запускалась, оригинальные ресурсы не менялись. Offset/masks/addresses hex. Rules vslot1c, caller1011ece0 и три последние проверенные слота CFlare связаны native bytes. Это не утверждение о полном extent vtable за offset1d4 или runtime-parity всего переключения.

## 0x100fc2d0 — SingleplayerRules_RequestNextBestWeapon_native

ECX=rules (внутри тело его не использует), stack(P,W), RET8, EAX0/1. Singleplayer vtable101de3b0+1c→этот адрес. Полностью подтверждает два аргумента caller1011ece0: player и исключаемое/старое оружие. Сначала W.virtual148() CanHolster; при EAX0 вернуть0. Нет NULL P/W guard, проверки W==P.active, наличия W в inventory или alive. У flare CanHolster10018d30 всегда1, но общий код не подменяет virtual call константой.

Начальное best=NULL, bestWeight=−1. Обойти6 inventory head DWORD по P2514..P2528; в каждом list пройти links candidate164 доNULL. Поле weight берётся как signed DWORD[102318b0+candidate168*2c], т.е. ItemInfo+28 при базе10231888. Для каждого candidate вес и ID старого W читаются заново. При candidateWeight>=0, равенстве с текущим W weight и candidate!=W: вызвать candidate.virtual140 CanDeploy. При успехе вызвать100f5e50(P,candidate), который СНОВА вызывает CanDeploy. Только его EAX!=0 немедленно завершает rules с1.

Если candidate попал в same-weight ветвь, но первая CanDeploy или RequestSwitch отказала, он НЕ рассматривается как best fallback; переход прямо к next link. Для остальных candidates: signed candidateWeight>bestWeight и candidate!=W, затем CanDeploy!=0 → best=candidate и bestWeight заново прочитать из ItemInfo ПОСЛЕ callback (вес мог измениться). Поэтому при стабильных весах лучший отрицательный вес никогда не выбирается, равные максимумы не заменяют первый; при side effects итог bestWeight не обязан совпадать с допуском до callback. Same-weight accepted candidate может немедленно победить ранее найденный более тяжёлый fallback.

После каждого callback next link164 читается у сохранённого candidate, не из предварительного snapshot; нет защиты lifetime/cycles/ID range. Между buckets хранится указатель на следующий head, списки не копируются. После всех6 buckets: если bestNULL вернуть0, иначе100f5e50(P,best) и БЕЗ проверки его результата вернуть1. В частности, повторная CanDeploy могла отказать, а rules всё равно сообщает1. No direct Deploy, ammo transfer, active252c mutation или inventory unlink в этом body. Это selection/request policy, не гарантия фактической смены.

Полный MP body100c8920 совпадает с этим после нормализации двух rel32 CALL operands на тот же100f5e50; все branches/offsets/constants совпадают, а не только pseudocode. Для конкретного flare GetItemInfo пишет weight1, но факт регистрации/поздних writers глобальной ItemInfo таблицы остаётся отдельной границей. Dynamic derived CanDeploy/CanHolster, inventory mutation during callbacks и последующий consumer pending weapon не закрыты одним поиском.

## 0x100c8920 — MultiplayerRules_RequestNextBestWeapon_native

Полный multiplayer вариант rules slot1c в vtable101d608c. ECX=rules не используется, stack(P,W), RET8, full EAX0/1. Native body побайтово эквивалентен100fc2d0 после двух relocation-dependent rel32 call displacements; прямые calls в обоих вариантах ведут100f5e50. Здесь нет добавочной проверки multiplayer flag, клиента, coop mode или ammo.

Тот же порядок: W.CanHolster→6 buckets P2514..2528 и links164. Signed weight=ItemInfo102318b0+id*2c. Nonnegative candidate с весомW и pointer!=W: CanDeploy, затем RequestSwitch(P,candidate) со второй CanDeploy, и вернуть1 только при успешном request. Отказавшийся same-weight не добавляется в best. Иначе при weight>bestWeight(initial−1),candidate!=W,CanDeploy!=0 сохранить candidate и перечитать его weight после callback. Строгое сравнение сохраняет первого из равных maxima при стабильной таблице.

После обхода bestNULL→0; best!=NULL→RequestSwitch(P,best), результат проигнорировать и вернуть1. Поэтому success rules не всегда означает созданный request. Old W need not equal active; pointers/list links и ID не проверяются, callbacks могут менять данные между загрузками. Actual switch отложен: этот body не пишет P.active/не вызывает Deploy. Полное сравнение с SP зафиксировано verifier, а dependencies/caller boundaries те же, что в карточке100fc2d0.

## 0x100f5e50 — Player_RequestWeaponSwitchAfterHolster_native

Thiscall ECX=P, один stack candidateW*, RET4. Сохранить P вESI,candidate вEDI; candidate.virtual140()==0→возврат полного EAX0. Нет проверки candidateNULL, candidate==active, membership/ownership, ammo, alive или CanHolster текущего active. Rules caller делает отдельный CanHolster старого W, который не обязательно равен actual active.

При принятом candidate:100f1440(P) сбрасывает autoaim/crosshair по своему контракту; затем заново загрузить P252c active, и если nonNULL вызвать active.virtual14c Holster БЕЗ stack аргументов. Candidate не перечитывается из inventory после callbacks. После Holster записать сохранённый candidate в P2538, затем BYTE P1ef9=1; полный EAX1. Последний store может перезаписать pending selection, выставленную самим Holster; rollback/проверки lifetime отсутствуют.

Здесь не меняются P252c active, P2534 last, не вызывается candidate.Deploy и не проверяется результат Holster. Это постановка pending weapon, не немедленный switch. У flare Holster может назначить delayed ThrowRemove, а request всё равно записывается сразу после него: конкретное исполнение зависит от внешнего player-frame consumer и scheduler. Имя pending предложено по записи/связям, а не выдумано из PDB.

## 0x1001ec70 — Weapon_ShouldWeaponIdleTrue_native

Проверенный CFlare slot1cc: MOV EAX,1; RET, полный true. ECX/stack не читаются, побочных эффектов нет. Generic1011d560 вызывает этот predicate на некоторых action tails, но последующий вызов virtual1c4 дополнительно ограничен weapon ID==11h. Flare ID13decimal=0dh, поэтому true само по себе НЕ гарантирует вызов его обычного WeaponIdle1003f470 из этого shared tail. Другие callers требуют отдельной трассировки.

## 0x1001f050 — Weapon_TimerPredicateFalse_native

Проверенный CFlare slot1d0: XOR EAX,EAX; RET, полный false. Нет reads/writes объекта или float result. Shared frame передаёт результат третьим argument helper1011bfc0, который по уже разобранному caller contract читает только deadline/now. Тот же predicate участвует в выборе neutral threshold; нельзя глобально объявить его неиспользуемым только из-за одного helper.

## 0x1003d940 — CFlare_RandomFidgetAnimation_native

ECX=W, без args, plain RET; CFlare vslot1d4. Это отдельный callback случайного fidget, который generic1011d560 вызывает в начале shared frame. Обычный WeaponIdle1003f470 относится к1c4 и отдельно выбирает sequence2/5; утверждение об отсутствии RNG относилось к тому body, не ко всем idle-поведению flare.

Сохранить now один раз вXMM1. Три COMISS(deadline,now)/JA для W1cc,W1d0,W1d8 отказывают только при ordered deadline>now; equality и unordered проходят при masked FP exceptions. Затем W128==0 и W140==0. Нет W1f0/player/alive/input/expiry guards; общий/derived frame может иметь другие ограничения. При допуске engine RandomLong102230b0(0,599), только exact result50 продолжает. Затем RandomLong(0,2); значения кроме0/1/2 ничего не проигрывают. Сам native caller не доказывает uniform distribution, точную вероятность или период по секундам.

Для rng0/1/2 выбрать по fresh V.iuser1==1 lit sequence24/25/26, иначе unlit19/20/21; virtual198(sequence,1,0). В исходном v_flare.mdl именаlit_fidget1/2/3 иunlit_fidget1/2/3, все30frames/30fps; файл используется как доказательство labels, не таймера. Ни GetModelPtr/duration, ни запись W1cc/W1d0/W1d8, ни schedule/звук здесь не вызываются. Sender1011f5d0 меняет player animation и посылает message35, но сам не устанавливает длительность. Поэтому новый fidget не получает собственного cooldown в этих двух локальных bodies; последующие callbacks могут менять состояние.

Граница: все targets проверенного CFlare vtable prefix0..1d4 теперь имеют REVIEW, но это не доказательство завершённости всех методов класса или всего engine/runtime. Открыты pending switch consumer/reentrancy/cancellation, global10226477 и другие writers flags, client animation/Aurora, save roundtrip и остальные оружия. Исторические snapshots не переписываются; актуальные остатки находятся в WORKBOARD.
