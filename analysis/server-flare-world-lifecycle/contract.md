# World flare lifecycle — static contract, Pass137

Original server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full retained REA/Ghidra C and contiguous native bytes reviewed for four primary entries. Source/export/vtable/literals are pinned in evidence.json; verify.py uses a separate PE section reader. No game execution, runtime equivalence, or second analyst claim.

Notation: W = CFlare private object; V = W.pev at +4; G = globals via 10223188; offsets hexadecimal, constants decimal unless prefixed 0x. CFlare vtable101a7bbc binds +8→1011f680 scheduler, +2c→1003ee20 Spawn, +30→1003e950 Precache, +40→1001e600 ObjectCaps. Server throwflare branch and its owner/expiry handoff are documented in server-flare-world-throw. Support helper contracts are reused without counting them as new reviews.

## 0x1003da40 — CFlare_FlareThink_World

Обрабатывает горение мирового фальшфейера, повтор звука и готовность к подбору после приземления; при окончании горения отключает собственный Think.

Export ?FlareThink@CFlare@@QAEXXZ, native thiscall ECX=W, no stack args, plain RET. Первая проверка V.owner19c: если nonNULL, EmitSound100fc9f0(V.edict,channel1,"weapons/flare/flare_burn.wav",volume0,attenuation0,flags0x20,pitch100) и немедленный выход. Ни schedule, ни clearing Think/state в этой ветке нет. Это проверка OWNER, не воды. Соответственно throwflare очищает owner перед повторным Spawn положительного iuser1; данный callback сам owner не обнуляет.

При owner==NULL сначала W.virtual8(float32 .1): конкретный slot1011f680 записывает W58 и V.nextthink104 как now+delay. Затем snapshot G.time проверяется против V.radsuit_finished208 через COMISS now,expiry / JBE: истечение только при ordered now>expiry и V.iuser1==1. Равенство и unordered не проходят при обычном masked FP режиме; сам COMISS может сигнализировать FP exceptions согласно MXCSR. При истечении порядок: V.renderfx160=0, V.iuser1248=2, V.body114=0, stop burn с указанными выше аргументами, затем W.Think78=NULL и RET. Уже назначенные W58/nextthink104 не обнуляются. Нет удаления entity, непосредственного KillWpnPart/Particle packet или явного запуска эффекта extinguish на этой ветке.

Если нет выхода по истечению, тот же snapshot now сравнивается с V.teleport_time1b8 через COMISS/JBE. Только ordered now>deadline вызывает burn channel1, volume float32(.3), attenuation float32(.8), flags0, pitch100. После EmitSound перечитываются G.time и W.pev, затем новый deadline=f32(double(now)+6.9), где 6.9 — double101ab018; не float ADDSS. В этой ветке НЕТ дополнительной проверки iuser1==1: если callback установлен при другом state, повтор звука зависит только от deadline. V.pev перед grounded-check перечитывается после sound path; иначе используется указатель, полученный после scheduler.

Если DWORD V.flags1a8 не имеет 0x200, обычный выход с назначенным следующим Think. На земле V.angles.x50 и z58 становятся +0.0, yaw54 сохраняется. Если младший byte effects118 имеет bit0x80 (TEST CL/JS), effects &=~0x80, затем |=2; без этого бита эффект2 здесь не добавляется. После этого V.solid10c=1; SetOrigin10119fe0(W,&V.origin08) обновляет размещение в движке. Далее W.Use80=10017ac0 DefaultUse; W.currCaps108=(W.parent14 ? parent.virtual40()&2 : 2)|8. Только если свежий V.iuser4254==1, W.Touch7c=1011c7d0 DefaultTouch, иначе старый Touch сохраняется. DefaultUse передаёт activator в DefaultTouch и сам не доказывает успешность подбора. Think не отменяется на земле; эти операции могут повторяться каждые .1. Нет локального изменения velocity, gravity, ammo или срока горения.

## 0x1003ee20 — CFlare_Spawn

Инициализирует мировой weapon_flare, падающий предмет и ветку эффектов по iuser1; горящий state1 заменяет FallThink на FlareThink и отправляет пять Particle packets.

Native thiscall ECX=W, no args, plain RET. V.classname0 = literal "weapon_flare"101a8ab8 минус G.stringBase98; затем virtual30 Precache. W.weaponID168=13; SetModel [10222f50](V.edict, W170 ? stringBase+W170 : "models/weapons/flare/w_flare.mdl"). После этого FallInit1011d150(W) — V.movetype108=6, solid10c=2, SetOrigin, нулевые bounds, DefaultUse/условный DefaultTouch, currCaps, Think78=FallThink1011d220 и scheduler float32 .1. FallInit не очищает owner/expiry/effects. Повторный Spawn повторяет эти операции и precache, даже если объект уже был инициализирован.

Далее W158=10 и W15c=13 (точные stores; смысл полей не выводится только по этим значениям). W.defaultAmmo1f4 выбирается из V.health168: COMISS health,0; CVTTSS2SI; только JA сохраняет результат conversion, иначе выбирается1. При конечном положительном health применяется truncation к нулю, поэтому 0<health<1 даёт0; health<=0 и unordered дают1 при masked FP. CVTTSS2SI выполняется даже на fallback-пути; положительные overflow/+Inf дают integer-indefinite 0x80000000 при masked invalid, не clamp. Не заменять на ceil, max(1,health) или простой C if(health<=0), который иначе ведёт себя для NaN.

Если W.inventoryScript110==0, записывается literal "inventoryitems/weapons/weapon_flare.txt"101af0f0 минус stringBase; native JZ1003eed6 использует flags от SUB, поэтому повторяет цикл при нулевом полученном string offset. Ненулевой W.overrideScript174 затем замещает110. Далее читается V.iuser1248. При ==1 сначала W.Think78=1003da40, затем virtual8(float0), затем V.renderfx160=165. Срок208, repeat deadline1b8, body114 и owner19c самим Spawn не назначаются: их передаёт throwflare или иные внешние writers.

Пять отдельных Particle сообщений, каждое MessageBegin(dest2,id=DWORD10226490,origin0,recipient0): SHORT IndexOfEdict(W.pev.edict), STRING effect, BYTE0, STRING "models/weapons/flare/w_flare.mdl", SHORT attachment0, MessageEnd. Порядок effect: aurora/signal.aur → aurora/blacksmoke.aur → aurora/flare_sparks.aur → aurora/flare_glow.aur → aurora/flare_extinguish.aur. Все пять отправляются уже при Spawn state1, включая extinguish; момент визуального проигрывания внутри клиентской Aurora этим не установлен. Model string здесь ВСЕГДА стандартный w_flare, даже при W170 model override; в отличие от dual Ignite packet BYTE здесь0, и у glow attachment0. Edict перечитывается для каждого пакета. Последний MessageEnd обычный CALL, после которого функция продолжает работу.

Если iuser1!=1: state0 выставляет renderfx99, затем повторно получает W.pev; далее отдельная проверка state2 выставляет renderfx0. Для иных значений renderfx локально сохраняется. Эти пути сохраняют установленный FallInit callback; не назначают FlareThink и не отправляют пять Particle. Независимо от ветки в конце W10c = string_t стандартного "models/weapons/flare/w_flare.mdl"101af0cc, тоже без model override. W10c не путать с V.solid10c. Ни этот store, ни Particle model string не заменяют фактический model, ранее установленный SetModel.

Связь с throwflare: Create вызывает первый Spawn до переноса исходного state; при signed F.iuser1>0 команда переносит state/body/time, очищает OWNER и вызывает Spawn второй раз, после него переносит expiry208. Для state1 этот второй вызов включает FlareThink/Particle; для state2 остаётся FallThink. При повторном Spawn снова выполняется FallInit и запись defaultAmmo/script/model metadata. Очередь: клиентский producer throwflare, полная standalone attack/frame/cleanup цепь и клиентская интерпретация renderfx/Aurora остаются открыты; stock engine physics/scheduler и точный момент callback не проверены runtime.

## 0x1003e950 — CFlare_Precache

Запрашивает модели и семь звуков фальшфейера в фиксированном порядке, отдельно учитывая две model overrides; частицы и inventory script здесь не загружаются.

Native thiscall ECX=W, no args, plain RET. Через10116990 последовательно models/weapons/flare/v_flare.mdl, models/weapons/flare/w_flare.mdl, models/null.mdl; затем если W16c!=0 →10116940(W16c), если свежий W170!=0 →10116940(W170). Bridge10116940 добавляет G.stringBase98 и tail-jump10116990. Model helper проверяет NULL/empty, отклоняет '*', пробует LoadFileForMe и при успехе FreeFile, затем engine PrecacheModel; при failed file load возвращает0. CFlare игнорирует все return values и продолжает: список запросов не гарантирует наличия ресурсов.

Затем семь10116a30(sound-path), каждый tail-jump engine PrecacheSound [10222f4c]: weapons/flare/flare_burn.wav, flare_ignite.wav, flare_movement1.wav, flare_movement2.wav, flare_movement3.wav, flare_strike1.wav, flare_strike2.wav с тем же prefix weapons/flare/. Никаких guards, RNG, fallback, Particle/resource-script загрузки или assignments к собственным индексам здесь нет. Наличие precache movement3/strike1/strike2 не доказывает их использование в world Think/throwflare: там набор уже подтверждённых звуков меньше.

## 0x1001e600 — PlayerItem_ObjectCaps_StoredOr2

Возвращает сохранённые capabilities private object+108 с безусловно добавленным битом2; общий метод, используемый в том числе CFlare.

Native thiscall ECX=item, no stack args, EAX=DWORD[item+108]|2, plain RET. Три инструкции 1001e600..609; никаких вызовов, записи поля, проверки parent, owner или вида оружия. Parent masking выполняется в callers FallInit/FlareThink до записи currCaps, не в этом getter. Даже если сохранённое108 не содержит2, результат содержит2; остальные биты сохраняются. Привязка CFlare подтверждена raw vtable101a7bbc+40, метод не следует считать уникальным для flare или подменять константой10.
