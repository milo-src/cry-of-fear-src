# Player client-state update, view switching and auxiliary HUD reset

Два новых статических REVIEW и расширение ранее частичного REVIEW 100f6ca0 оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Основное тело 100f6ca0 прочитано полностью вместе с двумя native ranges; gap100f7589..758f — семибайтный NOP, не пропущенная ветвь. 12 C/13 ASM включают ранее разобранные support. DLL/игра не запускались; никакого переноса в порт.

P — private player, V=P.pev+4, H — проверяемый EHANDLE, Q — другой найденный player, C — camera entity. Offsets/VA hexadecimal. BYTE/SHORT/LONG/COORD/STRING означают engine Write* calls, не самостоятельно реализованный encoder; truncation/клиентская интерпретация остаются отдельным слоем. `ONE`=MessageBegin(1,id,0,P.edict), `ALL`=(2,id,0,0). Каждая приведённая посылка заканчивается MessageEnd. Native регистрация 100e5fc0 связывает 34 используемых ID globals с именами/размерами; точные call/store addresses и строки находятся в evidence.messages. Номер runtime ID не равен адресу global.

Предыдущая карточка 100f6ca0 описывала только HP и дождь. Её текст и основания сохранены в prior-review.json; этот проход расширяет охват до полного локального тела, не увеличивая счётчик новых функций за этот адрес.

## 0x100f6ca0 — CBasePlayer_UpdateClientData_InitHudAndDeltaState

Thiscall P, без stack args, plain RET. Сначала при m_fInitHUD выполняет большой блок повторной инициализации HUD/камер/слотов, затем синхронизирует изменённые значения, дождь, задачи, список оружия и боезапас. Подтверждён CBasePlayer vtable101a4da8+258. Это собственный player virtual, а не engine DLL callback UpdateClientData с другой сигнатурой.

Полнота этого REVIEW относится к локальному телу: все ветви 100f6ca0..100f8628 сверены с native. Тела virtual callbacks, клиентские декодеры сообщений, engine transport и runtime parity отсюда не следуют. Внешние callbacks могут менять P/pev/registries; код часто перечитывает поля после них, не делает транзакцию и не защищает lifetime. Смыслового bool return нет. Регистрация сообщений здесь не выполняется; кроме Clothes локальных проверок id!=0 нет.

### A. Условная инициализация, 100f6cae..100f787b

Входной DWORD P+24cc(m_fInitHUD)==0 сразу переходит к delta phase. Иначе **до внешних вызовов** пишет 24cc=0 и global10217fe4=0. Повторный fullupdate100dfb80 ставит 24cc=1, поэтому может повторить не только отправку UI, но и game_playerspawn и остальные effects этого блока. Отдельный guard24d0 защищает InitHUD/game_playerjoin, а не всю фазу.

1. FindEntityByClassname10118460(NULL,"cof_survivalmode"), затем factory10090400(found.pev). При nonnull result S, signed S.pev.iuser2+24c>0 и BYTE S+dd==1: если global10222f14!=0, копирует 32bytes `01` в P+3f4..413 (две MOVUPS из 101ddb00). Descriptor m_bFirstDeploy имеет count33; тело не пишет следующий byte414 и не делает 33-element loop. Посылает ONE Timer: BYTE1, BYTE S+f4, BYTE S+f8, BYTE S+fc, SHORT S+e8; эти четыре S-поля заранее сохранены. При global10222f20!=0 дополнительно ALL TimerPlus: BYTE0,0,3. Здесь нет Timer-message при проваленном survival gate.

2. Всегда ONE InventChck без payload. Если gameRules10222ee4 nonnull и virtual20 возвращает nonzero, цикл slots1..maxClients inclusive: helper10119680 пропускает null/free/private-null. Для Q:100e4c30(Q) nonzero→Q.pev+26c=1.0; иначе 100e4d60(Q) nonzero→2.0; иначе 0.0. ALL DevDonator: BYTE IndexOfEdict(Q.edict), BYTE CVTTSS2SI(Q.pev+26c). Затем FindWeapon100e2380 с **ECX=Q** и "weapon_syringe"; ALL Syringe: BYTE Qindex, BYTE(pointer!=NULL). Native обеих syringe ветвей имеет четыре MessageBegin args, потерянные в одной C-ветви. Поле+26c не получило native ENTVARS descriptor, поэтому здесь не переименовано по догадке.

3. ONE ResetHUD: BYTE0; ONE Blur: BYTE P+1ebc; ONE HealthCap: BYTE P+60c. Затем до трёх **отдельных** GetPlayerAuthId(P.edict), сравнение case-sensitive с литералами 101dbbe0/101dbbf4/101dbc08 (строки сохранены в evidence). Первое совпадение: ONE BigPrick BYTE1, P+3b8=1,100deff0(P,0); нет совпадений: P+3b8=0 **до** ONE BigPrick BYTE0. Здесь нет NULL guard у полученной строки; это фиксированный allowlist оригинала, не общая проверка developer status.

4. Две разные EHANDLE: P+388=m_pAttachedCamera, P+380=m_pBoat. Проверка 10017780 разрешает edict+serial, но не гарантирует private!=NULL. AttachCam: ONE SHORT(-1 либо IndexOfEdict(Resolve388.pev.edict)), BYTE0. Boat: ONE SHORT(-1 либо IndexOfEdict(Resolve380.pev.edict)). При положительном bool handle Resolve100177a0 вызывается **после MessageBegin**, без повторного NULL guard. Нельзя подменять эти два handle одним current camera.

5. Ровно 16 ONE AddNote: i=1..16, anchor=P+7f8+(i-1)*120h. Payload BYTE i, BYTE0, SHORT0, BYTE0, затем STRING pointers anchor+[-10,0,+10,+20,-50,-40,-30,-20,+30,+60,+a0] именно в этом порядке. Это адреса inline char buffers, не string_t IDs. Строки не пропускаются по пустоте, их длина/терминатор локально не проверяются; функция их не очищает.

6. Если gameRules nonnull/virtual20!=0, восстановление камеры. Свой H=P+2348=m_hCurrentCamera: если boolH и Resolve(H).pev.iuser1!=0, localApplied=1, UTIL_SetView10117180(P.edict,C.edict); **P**.pev.flags|=80h(FL_FROZEN), **P**.pev.takedamage=0. Флаги C.spawnflags10→P.m_iHideHUD|=8;20→P.m_DrawBars=1; C.iuser2!=0→HideHUD|=10h; spawnflags100→ONE HeadShield(BYTE1,BYTE1,STRING"",BYTE0). Никаких симметричных очисток этих битов при отсутствии flags нет.

Затем, даже после успешной собственной камеры, цикл всех player slots1..maxClients ищет первый Q с valid Q.currentCamera и camera.iuser1!=0. Находит — копирует **оба DWORD** Q+2348/+234c в P, разрешает Q.handle снова, SetView(P.edict,C.edict). **Native quirk:** FL_FROZEN и takedamage0 записывает в **Q.pev**, не P.pev (EDI=Q в 100f74b7..74d6), но HideHUD/DrawBars/HeadShield применяет к **P**. Заканчивает поиск после первого подходящего Q; это может быть сам P. Если никого не найдено и localApplied==0, SetView(P.edict,P.edict); если своя камера уже применена, fallback не вызывается. При gameRules gate false никаких SetView из этой фазы нет. Подтверждено различие ECX у handle helpers: собственный P+2348 против Q+2348.

7. Ровно 3 слота при BYTE P+1e9c(m_bThreeSlots)!=0, иначе 6:100e4360 с ECX=P, args(slot1..N, DWORD P+2200+4*(slot-1),0). Далее всегда 3 ONE QSlotClear: BYTE slot1..3,BYTE1. Для каждого ненулевого DWORD P+3dc/+3e0/+3e4 отдельный ONE QSlotUpdate: BYTE1/2/3,BYTE currentValue; нулевые значения не отправляются здесь.

8. Если P+24d0==0: ONE InitHUD без payload, gameRules.virtual38(P) **без предварительного NULL guard**, затем 24d0=1. Если заново проверенный gameRules/virtual20 nonzero, FireTargets("game_playerjoin",P,P,3,0.0). Локальное наличие Null guard после callback не делает первый вызов безопасным при NULL.

9. ONE BossBar: BYTE(P.m_bBossHealthBar+5f4!=0), STRING(base+P+5f8), STRING(base+P+5fc), SHORT P+604(current), SHORT P+600(max), независимо от enabled. FireTargets("game_playerspawn",P,P,3,0.0) вызывается всегда в init фазе. Затем 100e2f60(P) сбрасывает три поля, описанные ниже. Если P.m_iBlackAndWhite+1ef0!=0, ONE BlackWhite BYTE value; нулевое состояние здесь не посылается.

10. Только exact mapname "c_video_stress_test": найти первые cof_stresstest и trigger_camera, сохранить оба pointers до callback; для каждого nonnull virtuale8(P,P,3,0.0) в указанном порядке. Нет повторной проверки жизни второй сущности после первой. Затем общий delta phase.

### B. Delta messages и момент обновления кэшей, 100f787c..100f7f4a

| Условие | Сообщение | Момент записи кэша |
|---|---|---|
| DWORD P+2500 != P+2504 | ONE HideWeapon, BYTE current2500 | +2504=current2500 после MessageEnd, поле перечитывается |
| DWORD P+2508 != P+250c | ONE SetFOV, BYTE current2508 | +250c обновляется только в самом конце всей функции |
| global10222f00!=0 | ONE GameTitle, BYTE0 | global=0 после MessageEnd; это общий флаг, не отдельный на P |
| P+1f14 != P+1f18 | ONE PhoneOff, BYTE P+1f14 | +1f18=current **до MessageBegin** |
| P+624 != P+628 | ONE DualWield, формат ниже | +628=current **до MessageBegin** |
| float V.health != float(int P+24f8), unordered также проходит | Health каждому найденному player | после всего цикла +24f8=CVTTSS2SI(заново V.health), без clamp |
| P+5dc != P+5e4 | ONE DualAmmo: LONG P+5dc,LONG P+5e0 | +5e4=заново P+5dc после End |
| P+5e0 != P+5e8 | ещё ONE DualAmmo с той же парой | +5e8=заново P+5e0 после End |
| float V.armorvalue != float(int P+24fc), unordered проходит | ONE Battery: SHORT CVTTSS2SI(заново V.armorvalue) | +24fc=CVTTSS2SI исходной armorvalue **до Begin** |

DualWield: при string_t P+624==0 посылает STRING"models/null.mdl", BYTE0,BYTE-1,BYTE-1,**SHORT-1**. При ненуле STRING(base+текущий 624), BYTE global102119a0, BYTE P+1e70(leftID),BYTE P+1e74(rightID); **дополнительного SHORT в этой ветви нет**. Не уравнивать длины по предположению: это исходный native формат. Trigger только изменение model string_t, а не IDs/global animation по отдельности.

Health: native MAXSS(health,+0.0) задаёт float для отправки; при NaN возвращает второй операнд 0 при masked exceptions, затем CVTTSS2SI→EDI один раз до цикла. Slots1..maxClients, helper10119680; каждому ненулевому Q — ONE(Q) Health: BYTE EDI, BYTE IndexOfEdict(P.edict), BYTE(gameRules.virtual20()!=0). Нет передачи health каждого Q и нет ограничения 255 в этом теле. GameRules вызывается без NULL guard внутри каждого сообщения. После цикла кэш использует **не отсечённый заново прочитанный** health. Fractional99.5 против intcache99 может давать повторные сообщения каждый вызов. NaN cache conversion даёт x86 indefinite INT_MIN при masked invalid; само поле V.health не изменяется. Armor также использует CVTTSS2SI, не округление к ближайшему.

DualAmmo использует **два независимых if**, поэтому изменение обеих величин обычно вызывает две одинаковые пары сообщений. Второй if выполняется после первой посылки/callbacks. FOV кэш обновляется поздно даже если после SetFOV сторонний callback изменил 2508 — это важно для порядка.

Damage gate: V.dmg_take+1dc не ordered0 **или** V.dmg_save+1e0 не ordered0 **или** P.m_bitsHUDDamage+24c8 != P+30c. NaN в любом float считается поводом отправить. Origin по умолчанию V.origin. Если V.dmg_inflictor+190 и его private+7c ненулевые: вызвать entity.virtualfc(&localVector) и скопировать 12bytes из **возвращённого EAX pointer**, не обязательно из переданного stackbuffer. Нет NULL guard возвращённого pointer или проверки edict.free.

ONE Damage: BYTE CVTT(dmg_save),BYTE CVTT(dmg_take),LONG(saved P+30c &774118h),COORD xyz выбранного origin,BYTE((текущий P+30c &20h)==0). Mask снимается до Begin, последний bit читается позже. После End dmg_take=0,dmg_save=0, HUDDamage=заново P+30c, затем P+30c &=ffffc000. Таким образом кэш хранит значение **до маски**, что может вызвать ещё одну посылку в следующем update. Регистрация Damage13 согласуется с 2BYTE+LONG+3COORD+BYTE при стандартном coord encoder; тут не симуляция encoder.

Clothes: только P+428 != m_iUnlockedClothes+424 **и** globalID10226698!=0. Двенадцать вызовов CheckEndingOrUnlockable100dd000(mask,0,0), masks80h..40000h powers-of-two; проверяется AL, а ECX=P, установленный этим caller, не используется самим callee. Каждый true даёт соответствующий output bit0..11; anyFlag=0/1. ONE Clothes: LONG mask,BYTE anyFlag,BYTE P+424,BYTE0. После End кэш 428=заново 424. Вызываемый helper читает файл отдельно; здесь нет единого снимка данных для 12 запросов. При ID0 кэш не обновляется.

### C. Дождь, 100f7f4b..100f8321

Native PLAYER descriptors: текущие 27dc (drips int),27e0/e4/e8/ec (windX/Y,randX/Y float); идеальные 27f0/f4/f8/fc/2800; endFade2804,nextFadeUpdate2808. Dirty280c не именован descriptor. Если endFade не ordered>0, interpolation пропускается. Если endFade>0, COMISS(endFade,now)/JBE выбирает завершение также при unordered now: скопировать все пять ideal→current, endFade=nextFadeUpdate=0,dirty=1, Alert2 "Rain fading finished at %i drips\n".

Иначе (endFade ordered>now) COMISS(now,nextFadeUpdate)/JB пропускает шаг, включая unordered nextUpdate. При now>=nextUpdate: N=CVTTSS2SI(float(float(endFade-now)+1.0f)); drips += signed(wrap32(ideal-current))/N через IDIV, остальные четыре float += (ideal-current)/float(N), точно SSE single. Обновляет dirty1 и nextFadeUpdate=float(заново time+1.0f), печатает диагностику. Это дискретный шаг примерно раз в секунду, не непрерывный lerp по frametime; double не используется, проверки N/переполнения нет. Для обычных finite end>now N>=1; необычные значения не объявлены валидными.

При dirty!=0 ищет engine FindEntityByString(NULL,"classname","rain_settings"). EdictNULL **или EntOffsetOfPEntity(result)==0**: обнуляет 12 DWORD 27dc..2808, печатает "Clearing rain data\n",dirty=0; **RainData в этой ветви вообще не отправляется**, даже отключающий. Проверяется offset API, не IndexOfEdict.

При существующих settings private+7c берётся без NULL check. Сохраняет R+dc как float, R+e0 как int и R.pev.origin.z. Перебирает rain_modify до первого со spawnflags bit1 (edict+224), прекращая поиск также при NULL/offset0. Первый активный modifier private+7c копирует пять DWORD dc..ec в текущие Rain поля, endFade=0; ideal поля/nextUpdate не очищает. Затем ONE RainData: SHORT drips,COORD settings.dc,COORD windX,windY,randX,randY,SHORT settings.e0,COORD settings.origin.z. Размер 16. После сообщения печатает enabling/disabling по **текущему** drips==0, затем dirty=0. Snapshot settings переживает поиск modifier/engine calls; current поля перечитываются во время посылки. Клиентские правила дождя здесь не разобраны.

### D. Goal panel и завершающие синхронизации, 100f8322..100f8628

Если P+2330!=0: m_strCurrentGoalName+2324==0 → ONE TabPanel BYTE0 и diagnostic cleared. Иначе flags=1 | (title232c!=0?2:0) | (image2328!=0?4:0) | (dirty2330!=2?8:0). ONE TabPanel: BYTE flags,STRING name,опционально STRING title,опционально STRING image в этом порядке, все string_t +base; затем diagnostic set. После обеих ветвей dirty2330=0. Строковые поля не сбрасываются; значения flags фиксируются до посылки, строки адресуются позже.

Если P+2810==0, вызывается 100f1f30(P) (ранее описанный map/bootstrap helper), затем 2810=1 **даже при его раннем возврате**. После этого Train: если low byte P.m_iTrain24d4 &c0!=0, ONE Train BYTE(current&f), после End &=ffffff3f. Сохраняет прочие биты, не обнуляет весь train state.

WeaponList: если P+22dc==0, **сначала 22dc=1**, затем 32 records: anchor10231890..10231de4 inclusive,stride2ch, остановка<10231e10. Пропускает record с DWORD anchor+18==0. Имя=pointer anchor+10 либо "Empty" при NULL. ONE WeaponList: STRING name, BYTE AmmoIndex100dfe60(anchor+0), BYTE +4, BYTE AmmoIndex(+8),BYTE+c,BYTE-8,BYTE-4,BYTE+18,BYTE+1c. То есть восемь BYTE после строки. Registry здесь не инициализируется; строка/ID и остальные поля не валидируются, значения могут перечитываться после callbacks.

Далее 100f1ec0(P) AmmoX delta32 (отдельный контракт). Если m_pSpecTank+230c nonnull, object.virtuale8(P,P,2,3.0f). Затем ровно шесть head pointers m_rgpPlayerItems+2514..2528: каждый nonnull→head.virtual170(P). **Нет локального обхода next**; распространение по цепочке определяет virtual callback. Между головами поля перечитываются, безопасность при удалении callback не проверяется.

Если после вызовов P+24d8==0: ONE CurWeapon BYTE0,0,0; затем 24d8=1. В конце присваивает P+2530=P.m_pActiveItem+252c и FOV cache250c=current2508. Последний таймер: если COMISS(now,P+26d0) ordered greater, пишет 26d0=float(double(now)+**raw double0.2**@101a1e10); equality/less/unordered оставляют без изменения. Это не gate для всего update и не float ADD0.2; функция уже выполнила остальную работу.

### Границы восстановления и навигация

Fullupdate100dfb80→этот virtual258 теперь связан полностью. Установлены cache24f8=health,24fc=armor,628=dualmodel,1f18=phone,5e4/e8=dualammo,428=clothes,22dc=weaponlist-once,24d8=CurWeapon-initialized. Это аналитические имена, не утверждение об утраченных C++ именах. Поле 5d4, сбрасываемое fullupdate, этим телом не читается и оставлено без имени. Registry,virtual callbacks, engine movement/rendering, client msg decoders, внешние писатели каждого dirty flag остаются отдельными цепями. Локальный REVIEW не означает полное восстановление игры.

## 0x100e2f60 — CBasePlayer_ResetThreeAuxHudFields

Thiscall P, без аргументов, plain RET: ровно три записи — DWORD[P+26d4]=0, BYTE[P+26d8]=0, BYTE[P+2758]=0. Ни одного вызова, ветви, цикла или смыслового возвратного значения.

Native не обнуляет диапазон между этими полями, не делает memset128bytes и не очищает весь HUD. Две BYTE записи могут напоминать терминаторы строк, но потребители/тип не подтверждены: названия буферов не назначены. Отдельных PLAYER207 descriptors для трёх offsets нет. Known caller100f77b2 вызывает после game_playerspawn и до условного BlackWhite message; остальные callers/alias writers не закрыты.

## 0x10117180 — UTIL_SetView_ClearModelAttachAndCacheIndex

Cdecl(edict* client,edict* view), plain RET. При разрешённом private client с nonzero virtuald0 очищает ModelAttach и обновляет player.m_iViewEntIndex. **Во всех обычных ветвях** затем вызывает engine SetView с исходными client/view, в том числе при нулевом client.

Если clientNULL, только для private lookup вызывает PEntityOfEntOffset(0); иначе использует client как есть. Lookup edictNULL/privateNULL→пропуск подготовки. Nonnull private virtuald0(ECX=private) должен вернуть nonzero; конкретный derived class этой проверкой не устанавливается. Затем ONE(private.pev.edict) ModelAttach: SHORT-1,BYTE-1. Нет MessageID guard.

После MessageEnd GetClassPtr_CBasePlayer100125e0(private.pev), повторно читая pev после callback. Если returned pointer nonnull: IndexOfEdict(view), raw32 бит результат→player+2038(m_iViewEntIndex). ViewNULL не проверяется, index не clamp-ится. Factory может вернуть существующий private без class validation; его allocation failure пути описаны ранее, внешний nonnull check не устраняет их внутренние разыменования.

Финальный engine slot92/102230b8=SetView получает оригинальный client из EDI, **не подставленный offset0 edict**, и исходный view; два cdecl stack pointers очищаются здесь. Успех switching/engine validation из возврата не выводится. Helper не ставит FL_FROZEN/takedamage/HideHUD — этим занимается caller100f6ca0. Порядок ModelAttach→index cache→SetView проверен по native; client-side эффекты и runtime выводы не заявлены.
