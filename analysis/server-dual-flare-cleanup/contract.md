# Dual flare: завершение броска, очистка и повторное доставание

Pass134. Полный native разбор двух ранее кратко описанных функций и одной новой. Старые REVIEW дословно сохранены в prior-review.txt, прежние evidence paths сохранены. Два уточнения не считаются новыми файлами. Server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это статический анализ, без исполнения игры или изменения ресурсов.

W — CDualWeapon, P=[W+160], F — найденный weapon ID13, FV=[F+4], G=*10223188. Смещения hex. Native exports подтверждают имена ThrowRemove (ordinal328) и FlareRedeploy (ordinal129). Фабричный vtable101ad704 связывает W.virtual8 с1011f680, virtual160 с1011dfd0, virtual198 с1011f5d0. Политика callbacks и runtime lifetime не выводится только из названий.

## 0x10036100 — CDualWeapon_ThrowRemove

После окончания анимации броска сбрасывает состояние фальшфейера; при оставшемся ammo назначает повторное доставание, при исчерпании выбирает предмет и очищает быстрые слоты/инвентарь перед отложенным удалением F и W.

Thiscall ECX=W, без stack args, plain RET. Если исходный P==NULL либо Player_FindWeaponById100e0310(P,13)==NULL, return без effects. F сохраняется в EBX. Затем MessageBegin(dest8,ID=*10226660,origin0,current P.edict), WriteByte(0), MessageEnd. Native registration100e681a..100e6833 связывает слот с KillWpnPart, fixed size1; ID — runtime return регистрации, не адрес глобала. После callback FV.iuser1(+248)=0. Это не создание projectile и не расход ammo: тело лишь читает signed DWORD P.ammo[ F.primaryAmmoType1dc ] по P2540+4*index; index не проверяется.

При ammo>=1: BYTE F1fa!=0 → return после уже посланного KillWpnPart и iuser1=0, без изменения W78/timers. При F1fa==0 сначала W78=10031bb0 (FlareRedeploy), затем virtual8(W,0.5f). В отличие от Holster здесь pointer устанавливается ДО scheduler. Для native W vtable scheduler1011f680 записывает одинаковое float32(now+delay) в W58 и WV.nextthink104. После возврата T=float32(double(fresh now)+1.5) записывается последовательно P308, W1d8, W1d0. W1cc/1d4 не меняются, F1f8 не сбрасывается здесь. Если callback впоследствии не исполнится, собственного запасного redeploy пути нет.

При signed ammo<1, включая отрицательное, сначала выбирается следующий предмет. Если P.lastItem2534!=NULL, его classname получается через last.pev.edict20c→edict+80→classname→G.stringBase. Inline comparator case-sensitive до NUL сравнивает с weapon_flare. При NULL edict mask формирует pointer0, который затем разыменовывается: безопасный NULL path не гарантирован. Если classname совпал и W204!=0 и !=13, вызвать FindWeaponById(P,W204); nonNULL result записать в заново прочитанный current P2534. Далее ВСЕГДА в этой lastItem ветке RequestLastItem100f1c20(P,1), даже при неподходящем classname, ID или отсутствии replacement. Аргумент1 пропускает attack timers guard этого helper, не все проверки переключения.

Если lastItem==NULL: HasWeaponClassname100e2380(P,"weapon_mobile"); nonzero → RequestItemByClassname100f1a50(current P,"weapon_mobile"). Иначе вызвать100e2530(current P); только при его nonzero вызвать100f1df0(fresh current P). Новый разбор100e2530 ниже доказывает проверку голов списков, а не наличия любого пригодного оружия. Ни отказ helpers, ни отсутствие fallback не прекращают последующую очистку. Все выборы выполняются ДО удаления F/W из inventory.

После выбора перечитать P; если NULL, пропустить quick-slot/weapon-bit/inventory-unlink блок и перейти сразу к F.virtual160(), затем W.virtual160(). Если P!=NULL, сравнить последовательно три quick-slot строки с G.stringBase+FV.classname. Сравнение точное, case-sensitive, двухбайтовый unrolled loop до NUL, без длины/UTF normalization. Для каждого совпадения: записать только первый BYTE строки=0; отправить QSlotClear(dest1,*10226634,origin0,current P.edict) с BYTE(slotNumber), BYTE0; после MessageEnd обнулить соответствующий DWORD quick-slot ID у current P. Native registry100e6751..100e676a подтверждает QSlotClear size2.

| Quick-slot string | Wire slot | Player ID field |
|---|---:|---|
| P204c | 1 | P3dc |
| P20cc | 2 | P3e0 |
| P214c | 3 | P3e4 |

Каждый слот проверяется независимо, поэтому могут очиститься все три. String pointer относится к P, выбранному перед текущим сравнением, тогда как получатель message и ID store используют свежий W.owner. После совпадений первого/второго слота заново читаются P и FV.classname для следующей проверки; при mismatch сохраняются прежний P и cached classname offset. G.stringBase перечитывается для каждого слота. После callbacks нет повторных NULL/lifetime guards. Не заменять этот порядок общим snapshot или очисткой всех128 байт slot string.

Далее у current P.pev.weapons16c очищается bit(F.id168 &31) через BTR register. Затем100e2240(fresh P,G.stringBase+F.script110,1) удаляет первое совпавшее GUI inventory имя; это script string, НЕ classname из quick-slot сравнений. После этого current P.virtual90(F). Аналогично для W: очистить bit(W.id168 &31),100e2240(fresh P,G.stringBase+W.script110,1),current P.virtual90(W). Masking index следует из BTR с register destination, а не из проверки допустимого ID. Возвраты GUI helper и virtual90 не проверяются; pointer F и W сохраняются через calls, повторной проверки владения/жизни нет.

Наконец F.virtual160(), затем W.virtual160(), даже когда P сталNULL на входе cleanup блока. Для W vtable это1011dfd0: отключение pickup callbacks и назначение SUB_Remove; это НЕ синхронный free в ThrowRemove. Target F.virtual160 не определяется одним только ID13; конкретный vptr/caller остаётся отдельной границей. Собственное тело не создаёт летящий flare, не уменьшает ammo, не сбрасывает global R118/11c и не проверяет active item. Старую формулировку «завершает бросок ракеты» следует читать как cleanup фальшфейера, не как доказательство projectile physics.

## 0x10031bb0 — CDualWeapon_FlareRedeploy

Повторно показывает оставшийся фальшфейер после отложенного ThrowRemove: очищает его служебные поля и выставляет общие player/idle/secondary deadlines через0.86 секунды.

Thiscall ECX=W, без stack args, plain RET. Начальные guards: P!=NULL, FindWeaponById(P,13)!=NULL. Нет проверки ammo, active item, F1fa или iuser1; F фиксируется в EDI. MessageBegin(dest8,KillWpnPart ID10226660,origin0,current P.edict), BYTE1, End; только затем current P5d0 &=~10h. Далее BYTE F1fa=0, BYTE F1f8=0, DWORD FV.renderfx160=0, FV.iuser1=0, FV.teleport_time1b8=0, FV.radsuit_finished208=0. Имена entvars взяты из native serializer descriptors; назначение последних двух как flare timers определяется consumers, а не SDK именем.

Вызвать W.virtual198(0,1,0); для native vtable это общий Weapon_SendAnimationAndBody1011f5d0, не DualAnim и не отдельная анимация R. После callback вычислить T=float32(double(fresh now)+double0.86), записать P308=T, W1d8=T, W1d0=T. Constant101ae0b8 является double0.86. W1cc/W1d4 остаются прежними: нельзя описывать этот метод как сброс всех attack timers. Своего Deploy/Precache/model creation, нового projectile, ammo debit, sound stop/start, W78 reset или R state reset нет. После сетевых/animation callbacks owner перечитывается без повторного NULL guard; первоначальные guards не доказывают безопасность при mutation.

## 0x100e2530 — Player_HasNon17ItemChainHead

Возвращает EAX1, если среди шести голов player item chains есть ненулевой объект с DWORD id168!=17; иначе0. Вглубь цепочек не идёт.

Thiscall ECX=P, без stack args, plain RET. EAX счётчик0; ECX=P2514. Для каждой головы [ECX]: если nonNULL и DWORD [head+168]!=11h, немедленно MOV EAX,1;RET. Иначе ++counter, ECX+=4, повтор пока signed counter<6. При исчерпании XOR EAX,EAX;RET. Проверяются offsets2514..2528 в возрастающем порядке, ID читается непосредственно, без virtual174 conversion. Все значения ID кроме17, включая0/отрицательные, принимаются; ammo/alive/deployable/classname/owner не проверяются.

Это объясняет точный guard перед fallback100f1df0 в ThrowRemove, но не гарантирует, что fallback действительно выберет пригодный предмет. Если единственный подходящий item расположен после головы с ID17, этот predicate его не увидит. Связанные полные обходы FindWeaponById/HasWeaponClassname имеют иную семантику; не заменять их этим коротким тестом или наоборот. NULL P не проверяется.

Открыты actual flare launch/trajectory и другие concrete dual attacks, global right save caller/lifetime, client KillWpnPart/QSlotClear consumers и runtime scheduler/callback ordering. Локальные ThrowRemove/FlareRedeploy bodies теперь покрыты полностью, их прежние карточки уточнены с сохранением provenance.
