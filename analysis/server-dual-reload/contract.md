# Dual weapon: gated reload and delayed magazine transfer

Pass184. Static original server hl.dll only; no target execution, reconstruction or resource changes. Five new primary bodies, five full support bodies and one bounded CRT wrapper. SHA256 and exact bytes are retained in evidence.json. This packet describes the saved reload entry and callbacks, not a claim that every ordinary gameplay reload reaches them.

W=CDualWeapon, P=[W+160], WV=[W+4], R=global102118c0; offsets/addresses hex. RTTI .?AVCDualWeapon@@ at vptr101ad704 binds virtual1c0 to10034540, virtual8 to1011f680, virtual198 to1011f5d0. Existing dual-deploy/frame contracts distinguish W200/P5e0 (main viewmodel, exported callback named Right) from W204/P5dc (DualAnim route, exported callback named Left). Keep these actual bindings instead of swapping offsets to match visual left/right terminology.

## 0x10034540 — CDualWeapon_Reload_CwdGateAndDelayedTransfer

Запускает особую двухфазную перезарядку Glock/P345/VP70 в паре с ID6; перед этим проверяет строку рабочего каталога, состояния и оба attack deadlines.

ABI ECX=W, no stack args, plain RET; status не определён. На стеке buffer260 поEBP-108h, cookie поEBP-4. Сначала100dff40(buffer), затем1013f5f0(buffer,"editor321@planethalflife.com"). Это case-sensitive substring search, не strcmp: EAX==NULL сразу выход. Строка должна встретиться где угодно в buffer; не требуется равенство всего пути. Getcwd return не проверяется, buffer заранее не обнуляется. Это условие реально присутствует в native1003455d..578; мотив, достижимость при обычной установке и обход другими reload routes не выдумываются. Полный CRT/OS failure contract остаётся внешним.

Далее отклоняет W128==1 или signed W128>2; аналогично DWORD R110=102119d0. Отрицательные значения и0/2 проходят. Одно чтение now изG используется для двух COMISS/JA: если W1cc>now или W1d0>now, выход. Равенство допускается; unordered не даёт JA при masked FP exception. Затем predicate10032e20(W204); только при AL!=0 вызывает тот же predicate(W200), и только оба true дают выход. Второй вызов short-circuit, не безусловный. W140, W1f0, owner health, W1a4 и P308 на входе не проверяются.

Сначала ветка W200. Поддержаны ID3=glock,7=p345,19=vp70; прочие идут к проверке W204. Для поддержанного ID: lookup100dfe60(ammo), signed reserve=P[2540+4*index]>0, затем W204==6. Отказ любой проверки завершает всю функцию, а не переходит ко второй руке. Далее новый lookup, delta=capacity-P5e0 (32-bit subtraction); если signed delta>=reserve, ещё один lookup и delta=свежий reserve. Только delta==0 запрещает запуск: отрицательный delta не clamp-ится. Capacity для ID3=15,7=8,19=8; VP70 здесь действительно8, не18 из одиночного оружия. Not-found index−1 не проверяется перед прямым доступом: адрес получается P253c.

Для ID3/7 W.virtual198(sequence,1,0): clip P5e0==0→9, иначе8, включая отрицательный clip. Для19 всегда sequence3. После animation callback заново читает owner и обнуляет P5e0, не возвращая оставшиеся патроны в reserve. Считывает fresh now; ADDSS с float2.0, один результат→W1d8 затем W1d0. Sound100fc9f0(WV.edict,channel0,weapon magout,volume1.0,attenuation0.0,flags0,pitch100); источник именно weapon edict. После звука назначает W78=10034de0 (ReloadFinishRight), затем virtual8(1.0f). При типичном concrete scheduler это W58 и WV.nextthink=now+1; callback устанавливается ДО scheduler, в отличие от некоторых других weapon paths. На стеке после sound сохраняется один DWORD под delay: ADD ESP18h затем overwrite[ESP], call virtual8/RET4.

После успешной первой ветки нет return: свежий W204 проверяется отдельно. При неизменных IDs это6 и вторая ветка ничего не делает; при изменении ID через callbacks возможен второй запуск и перезапись W78. Поэтому ветки нельзя слить в mutually-exclusive dispatch с cached IDs. Ветка W204 поддерживает те же3/7/19 и требует W200==6. Та же последовательность reserve>0, repeated lookup, signed delta=min(capacity-P5dc,reserve), только zero reject. Для3/7 animation=8 при nonzero P5dc,9 приzero; для19=3. Посылает10038f10(R,current P,sequence), то есть P418 плюс DualAnim, а не W.virtual198.

После второй animation заново читает P и ставит P5dc=0; fresh now ADDSS2.0→W1d8,W1cc,затем global Rfc=102119bc, одни биты в этом порядке. Magout через weapon edict с теми же семью аргументами; затем W78=10034b50 (ReloadFinishLeft), virtual8(1.0f). Первая ветка не пишет Rfc или W1cc, вторая не пишет W1d0. Ни одна не расходует reserve до callback, не вызывает TabulateAmmo, не устанавливает W1f0=1 и не использует generic DefaultReload. Старый Think заменяется без собственной отмены другого отложенного действия. Cookie check1013dbb3 выполняется на всех обычных выходах; exceptional failure backend отдельно.

## 0x10034b50 — CDualWeapon_ReloadFinishLeft_TransferP5dc

Завершает перезарядку стороны W204/P5dc: пересчитывает количество из текущего резерва, обновляет legacy ammo mirrors, посылает DualAnim и звук вставки магазина.

Экспорт ?ReloadFinishLeft@CDualWeapon@@QAEXXZ, ordinal240. ECX=W, plain RET. Свежий W204 выбирает ID3/glock/cap15,7/p345/cap8,19/vp70/cap8; прочие сразу выходят без очистки callback. Не повторяет cwd/state/deadline/ID6/reserve>0 проверки из начала; может быть вызван независимо. Однажды выбранный branch не переключается после callbacks.

Lookup100dfe60(name), current P, EDI=capacity-P5dc с wrap32. Signed EDI<reserve сохраняет разность; иначе повторный lookup/current P и EDI=fresh reserve. Затем P5dc+=EDI, ещё один lookup/current P и reserve-=тот же сохранённый EDI. При неизменных данных обычный min(capacity-clip,reserve); при reentrant mutation не атомарная операция и не один cached index/owner. Ни minimum0, ни проверки overflow/неизвестного index, ни проверки наличия/состояния оружия нет. Например clip>capacity даёт отрицательный перенос обратно в reserve; отрицательный reserve может уменьшить clip. Zero transfer всё равно продолжает анимацию/звук. Не использует количество, вычисленное при начале reload: оно не сохранялось.

После двух ammo stores свежий P→100f5eb0 TabulateAmmo; это14 legacy mirrors, не посылка DualAmmo и не синхронизация inventory weapon clips. Затем W1f0=0 и10038f10(R,current P,sequence): ID3/7→6,19→1. Конкретно native push P выполняется перед reset W1f0, оба до animation call; animation API требует два stack DWORD и RET8. После animation fresh now ADDSS1.0→W1d8,W1cc,global102119bc, одни биты в этом порядке. EmitSound(WV.edict,0,соответствующий magin,1.0,0.0,0,100), ADD ESP1ch, RET.

Не очищает W78, W58/WV.nextthink, W1d0 или R110; не назначает новый Think. Engine dispatch/внешняя отмена определяют последующий вызов, поэтому один лишь plain RET не доказывает одноразовость callback. Start/finish вместе дают nominal1s до transfer и ещё1s attack lock, но реальный delay/tick/drift и stale callback после смены оружия требуют runtime/lifecycle анализа.

## 0x10034de0 — CDualWeapon_ReloadFinishRight_TransferP5e0

Завершает сторону W200/P5e0 с теми же тремя ammo типами и пределами15/8/8; использует основную weapon animation вместо DualAnim.

Экспорт ?ReloadFinishRight@CDualWeapon@@QAEXXZ, ordinal241. ECX=W, plain RET. Branch ID snapshot=W200; unknown ID→return. Lookup/current P, capacity-P5e0, signed JL comparison, optional повторный lookup reserve, ADD clip, третий/второй lookup, SUB reserve сохранённым EDI — тот же порядок, wrap32 и отсутствие clamps/guards, что у Left. Вначале второй фазы не проверяется ID6 партнёра, положительность reserve или была ли первая фаза; ammo registry index−1 используется прямо какP253c. Не превращать оба callback в один helper с одной cached reserve/owner выборкой без сохранения порядка.

После ammo changes100f5eb0(current P), затем W1f0=0, W.virtual198(sequence,1,0); ID3/7 sequence6,19 sequence1. После animation fresh now ADDSS1.0→W1d8 затем W1d0. Global102119bc и W1cc сохраняются. EmitSound(WV.edict,0,magin,1.0,0.0,0,100). Никакого Think clear, schedule, DualAmmo message, owner reload deadline или generic DefaultReload здесь нет. Shared sound/animation downstream подробно описаны прежними контрактами; reentrant lifetime не гарантируется этими bodies.

## 0x10032e20 — DualWeapon_IsNonMagazineId_BytePredicate

Возвращает AL=1 для ID1,2,5,6,10,12,13,16 и AL=0 для остальных32-bit значений; это локальная классификация, используемая reload gate.

Cdecl stack DWORDid, plain RET; ECX не читается. EAX=id; DEC EAX; unsigned CMP EAX,14h/JA default отбрасывает всё вне1..21, включая0/отрицательные. Для допустимых21 IDs byte remap10032e50 индексирует три DWORD targets10032e44: target0→10032e3a MOV AL,1; target1/2→10032e3e XOR AL,AL. Полные table bytes закреплены; two false targets равны, не два различных действия. Верхние24 EAX не нормализуются: на out-of-range остаются от id−1, например id0 возвращает EAXffffff00 с AL0. Нельзя объявлять full-EAX bool0/1 по Ghidra undefined4; caller здесь проверяет именно AL.

Название отражает применение к magazine reload, а не универсальное свойство класса или окончательный enum всех weapons. Сам helper ничего не пишет в объект/глобальные поля, не смотрит наличие патронов, состояние, cvars или виртуальные методы. ID19/21 возвращаютfalse, что само по себе не означает поддержку обоих в10034540: там есть отдельный switch только3/7/19.

## 0x100dff40 — Getcwd260_ForwardResult

Передаёт caller buffer и постоянный размер260 в CRT __getcwd и сохраняет возвращённый EAX без проверки.

Cdecl(char*buffer), plain RET. PUSH104h, PUSH[EBP+8], CALL1017d4b9, ADD ESP8, POP EBP, RET. EAX не затирается эпилогом, хотя Ghidra показал void. Wrapper не обнуляетbuffer, не проверяет NULL, размер caller allocation или результат и не преобразует путь. Для reload фактический локальный buffer именно260bytes.

Bounded support1017d4b9..1017d4d4 подтверждает дополнительную оболочку: cdecl1017ce2a(0,buffer,260,1,0,0), cleanup18h, return EAX. Идентификация __getcwd из сохранённого Ghidra соответствует этому CRT wrapper; полный backend1017ce2a, Win32 current-directory conversion, errno/invalid-parameter и allocation-on-NULL paths в этом пакете не объявлены восстановленными. Разбор не выполняет __getcwd из оригинального DLL и не проверяет значение рабочего каталога игры.

# Reconstruction links and remaining work

| ID | ammo | cap in both phases | magout sequence | magin sequence |
|---|---|---:|---|---:|
|3|glock|15|empty9 / nonzero8|6|
|7|p345|8|empty9 / nonzero8|6|
|19|vp70|8|3|1|

Source edict for both sounds is WV.edict, channel0 and attenuation0; exact six sound paths and marker are in evidence.literals. All timer additions in the three primary bodies use ADDSS, not double/x87; scheduler separately uses the already-reviewed x87 path. Start discards prior clip, finish recomputes transfer from fresh reserve. These facts are preserved even where they look inconsistent with single VP70.

Current queue: callers and accessibility of the cwd-gated virtual1c0; alternative reload routes, inventory clip synchronization after these callbacks, Think cancellation on switch/death, CRT failure paths and runtime parity. Skill producer for single VP70 is already mapped by server-skill-refresh; event registration/other weapon actions remain separate. Historical contracts remain immutable; this new packet closes these five pending cards only.
