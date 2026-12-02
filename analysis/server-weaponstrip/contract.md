# CStripWeapons / player_weaponstrip and ammo mutation — pass96

Original server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static saved REA/Ghidra C and complete native bodies for 9 new entries, 12 support entries. No game execution or modification. RTTI, descriptors, export and raw byte anchors are retained in evidence.json; capture.py is replayable and verify.py independently maps PE bytes. This is author semantic review, not a second analyst or proof of runtime equivalence. Numeric offsets are hexadecimal; explicit counts are decimal.

CStripWeapons RTTI vtable101dbfd4 derives from CPointEntity and CBaseEntity at displacement0. Slots34/38/3c/e8 bind KeyValue/Save/Restore/Use. CBasePlayer vtable101a4da8 binds d0=100135b0 (constant1),258=100f6ca0 (large update callback, not fully re-reviewed here). Rules slot24 is constant0 in captured CHalfLifeRules and constant1 in CHalfLifeMultiplay. Their consumer gate is established, not every possible rules subclass.

Native CStripWeapons table10218ce8 stores19 INTEGER fields, each count1 flags0. Key strings and the separate ammo-registry strings are intentionally different. The table below follows field/argument order; KeyValue tests groza before rpk, while reserve mutation tests uranium before rockets. Ammo101b91e0 contains raw bytes `e4 f0 ee e1 ee e2 e8 ea e0` (displayed as «дробовика» using CP1251). That display choice is not runtime transcoding or proof of an English "buckshot" alias.

| Offset | KeyValue key | Native save field | Reserve/clip ammo lookup bytes |
|---|---|---|---|
| dc | bullets | m_i9mm | 9mm |
| e0 | magnum | m_i357 | 357 |
| e4 | shotgun | m_iBuck | дробовика (raw bytes above) |
| e8 | crossbow | m_iBolt | bolts |
| ec | argrenades | m_iARGren | ARgrenades |
| f0 | rockets | m_iRock | rockets |
| f4 | uranium | m_iUranium | uranium |
| f8 | satchels | m_iSatchel | Satchel Charge |
| fc | snarks | m_iSnark | Snarks |
| 100 | tripmines | m_iTrip | Trip Mine |
| 104 | handgrenades | m_iGren | Hand Grenade |
| 108 | hornetgun | m_iHornet | Hornets; reserve only |
| 10c | aps | m_iAps | aps |
| 110 | barret | m_iBarret | barret |
| 114 | ak | m_iAk | ak |
| 118 | asval | m_iAsval | asval |
| 11c | rpk | m_iRpk | rpk |
| 120 | groza | m_iGroza | groza |
| 124 | painkillers | m_iPK | painkillers; reserve only |

Important reconstruction boundary: the native list traversal applies the clip helper to a predecessor/last-retained node while testing/removing a different node. This mismatch is visible in ECX, not preserved in the untyped decompiler call. Do not silently rewrite it into a conventional remove-and-refund loop. Likewise reserve write-back is assignment, not addition. Derived callbacks, object lifetime, HUD update and map configuration remain external to these bodies.

## 0x100da200 — GetClassPtr_CStripWeapons_128

Получает private object CStripWeapons либо выделяет0x128 байт для переданного entvars. Native cdecl(entvars*) возвращает object pointer в EAX, plain RET; Ghidra void и iRam00000004 не отражают нормальную ABI.

NULL entvars вызывает CreateEntity slot21; ненулевой edict даёт entvars=edict+80. Далее entvars+20c → edict, при ненулевом private+7c возвращается существующий объект без проверки его класса, перезаписи vtable или entvars. Иначе PvAllocEntPrivateData slot63(edict,0x128); на успехе записывает только vtable101dbfd4 и object+4=entvars. Значения19 настроек этим телом не устанавливаются; нулевую инициализацию allocator нельзя выдавать за явный код конструктора.

Отказ CreateEntity при NULL input оставляет NULL для дальнейшего чтения entvars+20c. Отказ private allocation ведёт к XOR EAX,EAX и MOV [EAX+4],ESI. Это аварийные пути, а не нормальный return NULL. Если edict=NULL при существующем entvars, allocator получает NULL; его поведение не доказано локальной factory.

## 0x100e5470 — CStripWeapons_KeyValue

Распознаёт19 ключей таблицы выше и записывает полное32-bit значение parser в соответствующий INTEGER field. ECX=this, stack KeyValueData*, RET4; key=K+4,value=K+8,handled=K+c.

bullets,magnum,shotgun сравниваются встроенными case-sensitive byte loops до NUL. Остальные используют boolean StringEqualsBytes1000aba0: ненулевой результат означает равенство. Последовательность поздних ключей asval,groza,rpk,painkillers не меняет расположение полей rpk+11c и groza+120. Все распознанные ветки вызывают1016b55e(value), записывают EAX и handled=1. Никакого clamp, проверки диапазона, положительности, sentinel validation или ошибки parser в этих ветках нет.

Native atoi-подобный wrapper1016b55e передаёт radix10 и signed flag1 в1016a01f; byte source содержит value pointer и нулевое второе поле, первый аргумент parser0. Полная locale/overflow/error политика нижнего parser не объявляется закрытой. Неизвестный key передаётся1000dba0, без собственного handled store. NULL key/value guard отсутствует. KeyValue не выполняет изъятие оружия и не переводит введённый ключ в ammo index.

## 0x100f1820 — CStripWeapons_Restore

ECX=this, stack reader*, RET4: сначала CBaseEntity Restore10017f30, затем только при ненулевом EAX ReadFields10117010(reader,"CStripWeapons",this,10218ce8,19). Возвращает полный EAX последнего вызова; Ghidra void теряет статус.

При inherited failure derived reader не вызывается. Все19 native descriptors — INTEGER10,count1,flags0, offsetsdc..124. Здесь нет нормализации отрицательных настроек, изменения оружия игрока или повторной активации Use после чтения. Общие поля, включая pev.spawnflags, восстанавливает inherited слой; bounds и serializer failure semantics остаются его контрактом.

## 0x100f19f0 — CStripWeapons_Save

ECX=this, stack writer*, RET4: inherited Save10018000 должен вернуть ненулевой EAX, иначе return0 без derived section. При успехе WriteFields1011adc0 сохраняет19 настроек в секции "CStripWeapons" с таблицей10218ce8; возвращается его полный EAX без bool normalization.

Writer label выбирается по ненулевому string ID pev.targetname+1d0; при ID0 используется classname+0. Выбранный ID складывается с текущим pStringBase+98, независимо от пустоты содержимого строки. Writer ABI: this=writer, пять stack arguments label,section,this,table,count. Настройки не сбрасываются ни до, ни после записи; нет очистки sentinel values. Общая ENTVARS/BASE запись выполнена inherited Save отдельно.

## 0x100f8f20 — CStripWeapons_Use_SelectPlayerAndApply

Virtual+e8 класса CStripWeapons принимает четыре stack arguments и завершает RET10 hex. Читается только первый activator; caller/use-type/value не используются. Ненулевой activator с ненулевым полным EAX от virtual+d0 становится player непосредственно, без rules/deathmatch gate и без IsAlive test.

Если activator NULL либо virtual+d0==0: rules10222ee4 должен существовать, а rules.virtual24 вернуть0. Иначе return без действия. Затем PEntityOfEntIndex slot72(1); только если edict=NULL вызывается PEntityOfEntOffset slot69(0). Из полученного ненулевого edict берётся private+7c; privateNULL прекращает обработку, но не запускает повторный fallback. Нет проверки edict.free, serial, класса или virtual+d0 у fallback object. Это не безопасный getter10119680.

Выбранный pointer передаётся как ECX в100f0fa0. Stack содержит20 DWORD: pev.spawnflags+1a4, затем19 настроек по возрастанию offsetsdc..124. Native call100f9000 и callee RET50 подтверждают размер. Spawnflags используются как keep-mask с особой политикой бита0, а не как список оружия для безусловного удаления. В этой обёртке нет поиска всех игроков, активации целей, одноразового busy gate или очистки самой сущности.

## 0x100fa190 — player_weaponstrip_export_thunk

PE export player_weaponstrip ordinal732: ровно5 native bytes E9 tail-JMP100da200. Сохраняет cdecl entvars argument, return address и EAX factory.

Ghidra разворачивает factory, но экспорт не является вторым телом выделения0x128 байт. Он сам не вызывает Spawn/Use и не отнимает предметы; связь с CStripWeapons устанавливают factory vtable и native RTTI. Отдельная engine dispatch последовательность не выводится из thunk.

## 0x100f0f60 — Player_AdjustReserveAmmoByName

Thiscall ECX=player, stack(name*,amount), RET8. Amount−3 и−1 сразу сохраняют резерв без lookup. Для остальных значений вызывает AmmoRegistry_FindIndexCaseFolded100dfe60(name), затем работает с DWORD player+2540+index*4.

Если amount>0, выполняет32-bit SUB amount и сохраняет результат при JNS, то есть когда его sign bit0; иначе пишет0. Это wrap32 subtraction с проверкой SF, а не overflow-safe математическое max(old−amount,0). Amount0,−2 и все прочие неположительные значения, кроме−3/−1, прямо пишут0.

Index−1 после отсутствующего ammo name НЕ проверяется. Тогда адрес записи/вычитания равен player+253c, который native PLAYER descriptor называет m_pStoredActionItem. Это условный путь по машинному коду, а не утверждение, что каждая игровая конфигурация его достигает. При amount−3/−1 lookup вообще не вызывается и этот путь отсутствует. Helper не посылает HUD message и не меняет магазины непосредственно.

## 0x1011cd20 — Weapon_AdjustClipAndOptionallyOverwriteReserve

Thiscall ECX=weapon W, stack(player P,keepFlag,17 amounts), RET4c hex. Вызывает W.virtual168() для ammo index; index−1 сразу return. Затем последовательно сравнивает его с результатами registry lookup: 9mm,357,сырой дробовой string,bolts,ARgrenades,uranium,rockets,Satchel Charge,Snarks,Trip Mine,Hand Grenade,aps,barret,ak,asval,rpk,groza. Первое совпадение выбирает соответствующий amount. Hornets и painkillers в этом helper отсутствуют; неизвестный тип оставляет всё без изменений.

На найденном типе amount>0 вычитается из W.m_iClip+1e4 с wrap32 и JNS; negative-result обнуляется. Amount0 либо−1 обнуляет clip. Любое amount<−1 сохраняет clip, включая−2,−3 и−4. Поэтому sentinel policy отличается от резервного helper: −1 сохраняет резерв, но очищает магазин; −2 очищает резерв, но сохраняет магазин; −3 сохраняет оба на стадии корректировки.

После clip branch, если keepFlag==0, DWORD P+2540+index*4 получает ТЕКУЩИЙ W.clip через MOV. Это замена резерва остатком магазина, не прибавление и не max с уже изменённым запасом. При любом ненулевом keepFlag reserve store отсутствует. Lookup всегда возвращает1..31 либо−1; начальный index−1 исключён, поэтому успешное совпадение разрешает валидный slot. W.virtual168 callbacks и registry contents могут влиять на выбор; предположение о фиксированном ammo type не добавлено.

## 0x100f0fa0 — Player_StripByKeepMaskAndAmmoSettings_NativeTraversal

Thiscall ECX=player P, stack(keepMask,19 amounts), RET50 hex. Сначала19 раз вызывает100f0f60 в порядке bullets,magnum,shotgun,crossbow,argrenades,uranium,rockets,satchels,snarks,tripmines,handgrenades,hornetgun,aps,barret,ak,asval,rpk,groza,painkillers. Строки берутся из таблицы выше. Затем обрабатывает6 linked-list heads P.m_rgpPlayerItems+2514..2528; m_pNext у предмета+164, m_iId+168. Empty heads пропускаются. Mask проверяется через SHL EAX,CL, то есть bit(id&31), без проверки допустимости id.

Для непустой цепи H: EBX=H, ESI=&H.next, candidate=*ESI. Внутренний цикл проверяет ID candidate, но MOV ECX,EBX на100f110e передаёт1011cd20 ПРЕДЫДУЩИЙ retained node. При отсутствии бита mask helper(previous,P,0,17amounts), затем заново прочитанный candidate.virtual15c(), сравнение P.last2534 с текущим *ESI и при совпадении last=0, после чего *ESI=(*ESI).next. EBX остаётся previous. При наличии бита helper(previous,P,1,...), затем EBX=*ESI. В обоих случаях следующий candidate=EBX.next. Это не вызов clip helper для проверяемого candidate.

После обработки всех successors код заново читает slot head для его mask test, но MOV ECX,EBX на100f11af снова использует последний retained node. Head removal/keep выбирает keepFlag0/1 для helper на этом EBX. При удалении вызывается current head.virtual15c(), очищается matching last, затем slot=head.next; при сохранении head только helper. Даже в обычной цепи из двух retained предметов clip-коррекция применяется к predecessor при проходе и к последнему retained при head-phase. При удалениях один retained предмет может корректироваться несколько раз. Исходные Hornet amount[ebp+38] и painkiller amount[ebp+54] уже использованы резервной стадией, затем slots переиспользуются под pointer текущей головы и счётчик6; в17 аргументов clip helper они намеренно не входят.

Символьный пример, не runtime test: H=A→B, mask сохраняетA и удаляетB, A.clip=12, reserveA=20, настройкаA=3; lookup успешен, callbacks не меняют цепь, индексы/ID различны. Резервная стадия даёт reserveA17. Child B test вызывает helper наA: clip9, reserveA=9, затем удаляетсяB. Head A keep вызывает helper наA ещё раз: clip6, reserveA остаётся9. Поэтому обычный «вычесть по3 у каждого оружия и сложить остатки» не эквивалентен оригиналу. При произвольных callbacks нужен их фактический контракт; ни target pointer, ни next не защищены snapshot/serial guard, чтения после virtual15c сохранены.

После всех списков берёт oldWeapons=pev.weapons+16c, очищает bit31, пересекает с keepMask. Если oldWeapons.bit31 был1 и keepMask.bit0==0, восстанавливаетbit31. Итог для обычной неизменной pev: ((oldWeapons&7fffffff)&keepMask) | ((oldWeapons&80000000) при !(keepMask&1)). Bit0 тем самым управляет удалением старого high-bit состояния; имя «suit» не выводится из одной арифметики. Mask.bit31 сам по себе не сохраняет этот бит.

Если active=P+252c ненулевой и его ID не сохранён mask: ResetAutoaim100f1440(P), затем повторно прочитанный active.virtual14c(), pev.viewmodel+bc=0, pev.weaponmodel+c0=0, active=0, P.virtual258(), затем MSG_ONE CurWeapon(global102264cc,size3) с BYTE0,BYTE0,BYTE0 и return. Нет вызова выбора следующего оружия. Last уже обрабатывался в цепях; pending P+2538 и storedAction P+253c напрямую не очищаются этой финальной веткой. Однако ранний invalid ammo lookup может затронуть253c, а произвольные callbacks могут менять другие поля.

Если active сохранён mask: active.virtual1a0(); при EAX0 global time1011ab20 через x87 ST0 записывается в ПОВТОРНО прочитанный active.m_flTimeWeaponIdle+1d8. Затем P.virtual258(). При исходном activeNULL сразу virtual258. Native CBasePlayer binding258=100f6ca0; полный HUD/update и indirect side effects остаются отдельным разбором. Нет локальной очистки всех ammo, unconditional refill, нормализации linked-list inconsistency или rollback. Существование helper и символический пример не доказывают, что карта вызывает этот режим с конкретными настройками.
