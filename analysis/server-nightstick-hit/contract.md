# Дубинка: три попадания, правые обёртки и запуск двойной атаки

Pass126. Семь новых REVIEW по полному C и native body; original server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это статический разбор, не восстановленные компилируемые исходники и не проверка поведения в игре. Игра и ресурсы не менялись. capture.py сохраняет байты, исходные C, экспорты, литералы и зависимости; verify.py повторно проверяет PE независимо от capture mapper и ключевые ветки. Полный dispatcher10038fc0 сохранён как support, но здесь проверен только путь отложенных nightstick событий; его остальные состояния остаются в очереди.

## Общий контракт попадания

P — ECX CBasePlayer, V=[P+4], G=*10223188. Смещения и адреса hex, обычные числа decimal. Все три player callback без stack args, plain RET; EAX не определён как bool. Их собственный код не проверяет stamina, alive/active weapon, не списывает stamina, не обнуляет P78 и не меняет nextthink. Поэтому эти функции нельзя самостоятельно использовать как полную политику разрешения атаки.

Порядок: swing vocal100f5db0(P), MakeVectors10119320(&V.v_angle74), virtual228(&start). У конкретного player vtable101a4da8 слот228=100e01e0: start=f32(view_ofs178+origin08) покомпонентно, hidden output pointer, RET4. Затем fresh G.forward28/2c/30 и end=f32(start+f32(forward*32)); 32.0 хранится по101a9728. Это не дальность40 топора.

TraceLine1011a800(start,end,0,current V.edict20c,&trace), затем ViewImpulse100f91b0(P,x,y,z), затем проверка fraction. TraceResult начинается EBP-68: fraction+10, endPos+14, pHit+30. После cdecl trace частично освобождаются8 bytes, оставшиеся12 переиспользуются под recoil, который делает RET0c. Recoil и vocal выполняются даже при полном промахе.

COMISS(fraction,1)/JB пропускает hull при ordered fraction<1 и unordered. Иначе TraceHull1011a7e0(start,end,0,3,current edict,&trace). Оба trace wrapper сводят ignore-monsters arg к (arg==1), здесь0, и tail-jump engine callback. Hull fraction>=1 или NaN идёт в завершение варианта; только ordered<1 проходит refinement. pHit=NULL разрешается PEntityOfEntOffset(0) через1022305c; private=[edict+7c]. Если нет edict/private или virtualc0()!=0, вызвать FindHullIntersection100df820(start,&trace,mins(-16,-16,-18),maxs(16,16,18),current edict), RET14. Если private существует и virtualc0()==0, refinement пропускается. На успешном hull-пути trace.endPos копируется в end; direct-line путь этого не делает. Полный общий helper закреплён в server-punch-resolution: extended ray и восемь углов, а не произвольное расширение damage range.

Финальная проверка допускает только ordered fraction<1. Снова resolve pHit через world offset0. Если private отсутствует — default hit effects без TraceAttack. Иначе ClearMultiDamage1011c070 обнуляет target/amount/type10231f34/38/3c; затем T.virtual60(current V,damage,forward по значению,&trace,0x04001000). Native stack — семь DWORD/28 bytes: pev, float damage, три компоненты Vector, trace*, mask. Damage=f32[10226838], fresh после Clear; producer100afc84→100fc6c0("sk_cof_nightstick")→FSTP100afc8e. Нет int cast, clamp или фиксированного значения skill. Направление заново берётся из G после Clear, не обязательно равно сохранённому лучу при side effects callbacks. ApplyMultiDamage1011b8f0(fresh V,fresh V) читает текущий accumulator, вызывает его target.virtual64 при nonNULL и сам accumulator не очищает.

Сохранённый T используется после damage без lifetime guard. Первый T.virtual50()==0 → default. Иначе второй, отдельный T.virtual50()==1 → default; всё остальное → body. Нельзя заменить это одним закэшированным Classify: например first!=0, second==0 попадает в body. Default включает world и объекты без private; это не исключительно стена.

Звуки: emitter100fc9f0(current player edict,channel1,sample,1.0,float32(0.8),flags0,pitch100). Pitch фиксирован, в отличие от axe. RandomLong(0,1): ровно1 выбирает hitbody1 или hitwall1; любой другой результат выбирает suffix2. Литералы:101b4e18=weapons/nightstick/nightstick_hitbody1.wav,101b4e44=hitbody2.wav,101b4dc0=hitwall1.wav,101b4dec=hitwall2.wav. Общий emitter дополнительно масштабирует volume до25% при10226489; конкретное звучание не наблюдалось.

Shake10119de0 получает &fresh V.origin, amplitude5, frequency0.25, radius2; body duration0.1, default0.15. Общий helper фильтрует клиентов по ground/radius и кодирует сообщение; факт call не гарантирует видимую тряску. Порядок Shake/RNG/Sound у вариантов различается и указан ниже. FP unordered-пути описаны при masked exceptions, это не обещание поведения при unmasked invalid operation.

## 0x100e7140 — CBasePlayer_MeleeHitThinkNightStick2

Основной callback одиночной дубинки: trace32, recoil(-3,-8,0), обязательный swing sound и затем условные hit effects.

Export ordinal181. Полный body100e7140..100e7487. TraceLine100e71d5 → ViewImpulse100e71f6 с x=-3,y=-8,z=0. В local ветви общего impulse это delta vuser3=(+60,-160,0); event-ветвь передаёт исходные(-3,-8,0). В server-nightstick подтверждён launcher1005d210: все три sequences3/4/5 назначают именно этот P78 с задержкой float32(0.31), а не три разных callback.

Первый JB100e7207 и hull-failure JBE100e723a ведут100e72c3. Этот блок ВСЕГДА отправляет weapons/nightstick/nightstick_swing.wav (101b4e70), включая полный miss и initial NaN. Только после emitter100e72e9 COMISS/JBE100e72fd отвергает отсутствие hit. Поэтому замена на ранний return после hull потеряет swing sound. Hull refinement100e72ae; successful hull end-copy100e72b3..100e72c0.

Clear100e7327 → TraceAttack virtual60 at100e7366 → Apply100e736e → Classify100e737a/100e7389. Body: Shake100e73ba(5,.25,.1,2), RandomLong100e73c3(0,1), выбор suffix по cmp1/cm ovne, Sound100e73ff, RET100e740c. Default: Shake100e7436(5,.25,.15,2), RNG100e743f, Sound100e747a, RET100e7487. На одном hit вызывается только одна из этих Shake; обязательный swing предшествует damage и обоим hit effects. Нет собственного stamina debit.

## 0x100e7490 — CBasePlayer_MeleeHitThinkNightStick3

Третий вариант двойной дубинки: recoil(6,2,0), trace32 и hit effects без безусловного swing sample.

Export ordinal183; body100e7490..100e77b1. TraceLine100e7525 → impulse100e7546 с(6,2,0), local vuser3 delta=(-120,+40,0). Initial JB100e755b→100e7624. Hull failure/NaN JBE100e758e→100e77ac: сразу epilogue, нет swing emitter. Refinement100e7602 и копирование endPos100e7607..100e7621; final JBE100e7627 также return.

Clear100e7651 → TraceAttack100e7690 → Apply100e7698 → Classify100e76a4/100e76b3. Body: Shake100e76e4(5,.25,.1,2) → RNG100e76ed → Sound100e7729 → RET100e7736. Default: Shake100e7760(5,.25,.15,2) → RNG100e7769 → Sound100e77a4 → RET100e77b1. Damage, branch policy и sound args общие, но обязательного nightstick_swing нет. Launcher10033a40 выбирает этот callback при RNG2, sequence5, delay float32(.35); right event code7 также ведёт сюда через10038fc0. Это не вариант, который выбирает обычный CNightstick Primary при RNG2.

## 0x100e77c0 — CBasePlayer_MeleeHitThinkNightStick

Ненумерованный вариант двойной дубинки: recoil(1,1,8), trace32, а на body-hit звук идёт перед тряской.

Export ordinal185; body100e77c0..100e7ae1. TraceLine100e7855 → impulse100e7876 с(1,1,8), local delta=(-20,+20,+160). Initial JB100e788b→100e7954; hull failure JBE100e78be→100e7adc. Refinement100e7932; final JBE100e7957→epilogue. Обязательного swing sample нет. Clear100e7981 → TraceAttack100e79c0 → Apply100e79c8 → Classify100e79d4/100e79e3.

Отличительный порядок body: RNG100e79ef(0,1) → Sound100e7a2b → fresh player origin → Shake100e7a59(5,.25,.1,2), RET100e7a66. Default сохраняет Shake100e7a90(5,.25,.15,2) → RNG100e7a99 → Sound100e7ad4, RET100e7ae1. Перестановка body effects меняет порядок engine callbacks и момент чтения origin. Launcher10033a40 RNG0: sequence3, delay float32(.4); right event code5 через10038fc0 ведёт сюда.

## 0x10038df0 — CDualWeaponRight_MeleeHitThinkNightStick2

Пятнадцатибайтовая обёртка: берёт owner изthis+e8 и при nonNULL tail-переходит в player NightStick2.

Export ordinal182. Полный native: MOV ECX,[ECX+e8]; TEST ECX,ECX; JNE100e7140; RET. Нет stack args, пролога, отдельных trace/damage/RNG или own stores. Saved C разворачивает тело целевого callback, но в этих15 bytes дублирования реализации нет. NULL owner даёт тихий return; nonNULL сохраняет исходный return address и ABI player callback. Это свойство обёртки не переносится на прямой dispatcher call, который читает owner и вызывает target без такого NULL guard.

## 0x10038e00 — CDualWeaponRight_MeleeHitThinkNightStick3

Обёртка owner+e8 → player NightStick3 с NULL guard, без отдельной реализации удара.

Export ordinal184, body10038e00..10038e0e: MOV ECX,[ECX+e8]; TEST; JNE100e7490; RET. Tail branch, не CALL; возвращается непосредственно caller. C содержит inline-подобное разворачивание hit, но raw PE подтверждает только15 bytes. Семантика recoil(6,2,0) и эффектов принадлежит100e7490; сама обёртка не выбирает sequence и не назначает задержку.

## 0x10038e10 — CDualWeaponRight_MeleeHitThinkNightStick

Обёртка owner+e8 → ненумерованный player NightStick; NULL owner ничего не выполняет.

Export ordinal186, body10038e10..10038e1e: MOV ECX,[ECX+e8]; TEST; JNE100e77c0; RET. Нет собственного damage/sound/recoil, stack args или гарантированного bool результата. Порядок body Sound→Shake получается из tail-target100e77c0. Указатель this должен быть валиден до чтения+e8; guard относится только к owner.

## 0x10033a40 — DualWeapon_LaunchNightstickAttack

Выбирает одну из трёх атак дубинкой и запускает её через player Think либо через global right-hand deferred event.

Аналитическое имя; native ECX=W, один stack DWORD, используется только low BYTE mode, RET4. mode0 читает W1d0, nonzero W1cc; COMISS(deadline,now)/JA отклоняет только ordered future, equality/NaN допускаются. Затем current owner P=[W+160], V.flags1a8: flag0x40000 запрещён,0x200 обязателен. Здесь нет owner NULL guard, проверки W128/W140/stamina и списания stamina. RandomLong(0,2). RNG0→sequence3/callback100e77c0/delay.4/code5; RNG1→sequence4/callback100e7140/delay.31/code6; RNG2→sequence5/callback100e7490/delay.35/code7.

mode0: W.virtual198(sequence,1,0) → fresh P.virtual08(delay_f32) → заново P=[W+160] → P78=callback. Delays immediate bits3ecccccd,3e9eb852,3eb33333. Далее W1d0=f32(double(fresh now)+double(.9@101a1e70)); затем fresh now и W1d8=f32(now+1). Callback присваивается после schedule, не до. Нет player attack-animation request100ea240, model-duration lookup или own EmitSound. Это отличается от1005d210 по выбору callback, delay и cooldown.

mode!=0: ECX=global right object102118c0; helper10038f10(P,sequence), RET8. У helper NULL P silently returns; иначе P418=sequence и100deec0(P,sequence). После helper global right+118(102119d8)=code; right+11c(102119dc)=f32(double(now)+double(delay)) с QWORD constants .4/.31/.35. Это double addition then narrow, в отличие от передач float32 delay в mode0. Затем W1cc=f32(double(fresh now)+.9); right+f0(102119b0)=f32(fresh now+1). W1d8 не обновляется в этом пути. Независимость глобального right object между игроками, его lifetime и producer/caller discipline здесь не доказаны.

Если engine RNG вернёт вне0..2, mode0 обновит только W1d8=now+1; nonzero только global right+f0=now+1. Ни animation, ни callback/event, ни attack deadline в таком fallback не обновляются. Все перечисленные таймеры перечитывают now в показанном порядке, а не используют единый snapshot. Ненулевой mode означает именно lowBYTE!=0, не строго1. Floating/virtual calls могут иметь side effects; owner после них не перепроверяется.

Связь consumer проверена ограниченно:10038fc0 сначала сохраняет входной P вthis+e8. Если signed[this+118]>0 и strict ordered now>[this+11c], index=code-1 и switch table1003937c. Entries для5/6/7 =1003906d/1003907d/1003908d; direct calls10039073→100e77c0,10039083→100e7140,10039093→100e7490. После callback this+118=0 at10039175; deadline+11c не сбрасывается в этом фрагменте. Equal time и NaN не dispatch. Эти calls обходят NULL-guard обёрток выше. Остальная cancellation/idle/sound логика10038fc0, callers10034480/10035800, event100deec0 и scheduler cadence требуют отдельного полного разбора. Support files не получают REVIEW автоматически.

## Очередь и границы

Локальные тела трёх hits, трёх wrappers и launcher закрыты этим пакетом. Исторический Pass125 оставляет их «следующими» как снимок прежнего состояния; актуальные WORKBOARD/TOPICS ссылаются сюда. Далее: полный CDualWeaponRight frame10038fc0, его управление состоянием/отмена и routes10034480/10035800; остальные melee/weapon families и derived damage policies. Общие engine trace, dispatch, модель/ресурс, runtime equivalence не считаются доказанными только из этих C. Все внешние зависимости и прежние карточки сохраняются, счётчик отражает лишь наличие REVIEW в сохранённом корпусе.
