# VP70: Spawn, Deploy, Reload, ironsights и ItemPostFrame

Pass182: статический разбор 8 новых entry и расширение Reload10084ad0. Полные 9 primary C/native bodies, 3 support и bounded shared-frame call; target DLL не запускалась. Ресурсы, порт и исполняемая игра не изменялись. Контракт описывает оригинальный бинарник, а не авторские исходники или доказанную runtime эквивалентность.

W=CVP70, P=[W160], WV=[W4], V=[P4], G=*10223188, S=G.stringBase98. Все offsets/addresses hex; номера анимаций/величины decimal. У native vptr101be1a4 подтверждены slots2c Spawn,30 Precache,13c GetItemInfo,144 Deploy,158 ItemPostFrame,12c/130 iron enter/exit,1c0 Reload,1c4 no-op WeaponIdle,1d4 RandomIdle10083850. W128=m_iSprintState, но значение5 обслуживает jump animation; W12c=m_iNextSprintAnim хранит float deadline вопреки имени. W140/144/148 — suicide state/buttons needed/buttons pressed; W1f0 — reload-state DWORD по shared-frame, W1f8 — burst counter. Поля ironsights178/17c/180/184/188 и pending reload BYTE1a4 подтверждены native WEAPON descriptors. P1ee4/1ee8 — phone deadline/active BYTE; P22b0/22b4 pressed/released, P3aa JustJumped BYTE, P3f4 FirstDeploy byte array.

Сохранённые связи: [burst и атаки](../server-vp70-burst/contract.md), [общий deploy](../server-glock-deploy/contract.md), [общий reload](../server-glock-attacks/contract.md), [общий frame](../server-glock-frame/contract.md), [description parser](../server-glock-iron-entry/contract.md), [FallInit](../server-item-lifecycle/contract.md), [precache](../server-resource-precache/contract.md), [animation/duration](../server-weapon-animation/contract.md). Исторические ranged.json/catalog-notes.json сохранены без переписывания; сведения о порте из них не выдаются за новую проверку реализации.

## 0x100852a0 — CVP70_Spawn

Инициализирует classname, модели, weapon ID19, начальные патроны, kick-per-shot0.75 и inventory script, затем передаёт объект общему FallInit. Native slot2c; ECX=W, tail JMP1011d150 без собственных stack args.

Сначала WV.classname=literal"weapon_vp70"−S, virtual30 Precache. После callback выбрать SetModel(WV.edict,W170?S+W170:"models/weapons/vp70/w_vp70.mdl"). Затем W168=19, W158=14, W15c=666. Native ITEM descriptor повторяет имя m_iSprintIdleAnim1 на+158, поэтому отдельному+15c не присваивается выдуманное descriptor-имя.

WV.frags168 (не health) служит ammo override: COMISS(frags,0)/JBE отправляет <=0 и NaN в default branch; ordered>0 проходит CVTTSS2SI и записывается W1f4 DefaultAmmo без clamp. Default branch всегда даёт18; только ordered exact−2 дополнительно ставит clipW1e4=−666. Другие <=0/NaN clip не меняют. Положительные fractional/overflow/Inf идут через аппаратную конверсию, а не безопасное округление. При штатном входе с frags0 это18; runtime исходное значение не подменяется предположением.

W198=0.75f. Если W110 script==0, цикл пишет literal"inventoryitems/weapons/weapon_vp70.txt"−fresh S, пока результат ненулевой (SUB flags→JE loop); при совпадении S с literal цикл не становится безопасным fallback. Затем при W174!=0 W110=W174. На сохранённом WV pointer поставить renderfx160=99; BYTE W13c CanSuicide=1; W10c strwmodel=default world model−fresh S, даже когда SetModel выше выбрал custom W170. Tail FallInit1011d150 задаёт физическое состояние/pickup callbacks по отдельному контракту. В этом теле нет reset burst, полного memset или установки event index; burst reset доказан в Deploy/Reload ниже.

## 0x10084790 — CVP70_Precache

Регистрирует модели/звуки VP70 и записывает индекс shell model в W1fc. ECX=W, plain RET; main model/sound helpers имеют отдельный сохранённый контракт, без обещания успешной загрузки assets.

Порядок model helper10116990: models/weapons/vp70/v_vp70.mdl; models/weapons/vp70/w_vp70.mdl; models/null.mdl. Затем если W16c!=0 и W170!=0 по очереди передать каждый string_t в10116940. При rules10222ee4!=NULL и его virtual20()!=0 дополнительно police/models/weapons/vp70/p_vp70.mdl. После этого10116990("models/shell.mdl")→полный EAX в W1fc; затем models/w_9mmclip.mdl. Custom values не заменяют precache default models.

Sound helper10116a30 вызывается последовательно для weapons/item_get.wav, weapons/vp70/vp70_cock.wav, vp70_magin.wav, vp70_magout.wav, vp70_draw_first_seq.wav, vp70_fire.wav (последние пять с каталогом weapons/vp70/). Не выполняется локальная регистрация PlaybackEvent; globalWORD10231f50 из PrimaryAttack остаётся внешним producer. W1fc связывает этот precache с shell helper из Shoot.

## 0x10083940 — CVP70_GetItemInfo

Заполняет все11 DWORD ItemInfo, принудительно ставит W168=19 и возвращает полный EAX1. ECX=W, stack(out*), RET4, без NULL guards.

Offsets output:00 slot4,04 position0,08 primary ammo literal"vp70",0c max primary ammo180,10 secondaryNameNULL,14 secondaryMax−1,18 name=WV.classname+S,1c maxClip18,20 id19,24 flags0,28 weight5. Порядок native stores:18,08,0c,10,14,1c,00,04,24,W168,20,28. Pointername вычисляется из classname, не обязательно совпадает с literal после внешнего изменения WV.

Размер/названия ItemInfo сопоставлены с локальным header и native common-frame offsets; это не автоматическое принятие всего SDK layout. Связанный producer1011fb60 копирует ItemInfo в global table при precache; для штатно зарегистрированного, затем не изменённого VP70 shared reload completion использует maxClip18,flags0,id19. Сама эта функция не копирует таблицу и не выдаёт боеприпасы.

## 0x10083740 — CVP70_Deploy

Сбрасывает sprint/burst, нормализует sentinel clip и выбирает первую/повторную анимацию доставания. Передаёт шесть аргументов общему Deploy и возвращает его EAX; обновления до helper не откатываются при его отказе.

ECX=W, plain RET. Исходный W140==666 сравнивается до stores; W128=0,W1f8=0,W140=(old==666?1:0). Только clip==−666 становится0. BYTE W178=0. Затем индексируется BYTE[P+3f4+W168] без bounds check: если0, записать1 и sequence2; иначе sequence1. Latch изменяется до проверки rules и до общего Deploy, поэтому отказ helper не восстанавливает «первый draw».

При rules!=NULL и virtual20()!=0 playerModel="police/models/weapons/vp70/p_vp70.mdl", иначе models/null.mdl. Во всех четырёх ветвях1011c1a0(W,"models/weapons/vp70/v_vp70.mdl",playerModel,sequence,"mp5",0,0), RET18h у helper. Общий Deploy может применить W16c custom viewmodel, синхронизировать textures/ammo, вызвать animation и model-derived deadline; конкретный VP70 slot140 совпадает с уже разобранным1011c020. Здесь не задаётся фиксированный draw time, не очищается W78 Think или W1f0 reload. Reset counter не эквивалентен доказанной отмене ранее назначенного callback.

## 0x10084ad0 — CVP70_Reload_DeferredIronAndMagazineReset

Уточняет прежний Reload: gates, отложенный выход из ironsights, сброс burst/магазина и точный ABI общего reload. Перезарядка не сводится к fixed timeout и не переносит резерв непосредственно в этом entry.

ECX=W, plain RET. Сохранить ownerP в EDI, reserve=P[2540+4*W1dc]; signed reserve>0. W128 не1 и signed<=2 (отрицательные значения допускаются); W140==0. Один now, W1cc/1d0 COMISS(deadline,now)/JA: ordered future запрещён, equality/NaN проходят. delta=wrap32(18−clip), условие signed delta>=reserve ИЛИ delta!=0; это конкретная последовательность SUB,CMP/JGE,TEST/JE, а не безопасный min/clamp. Затем BYTE W1a4 должен быть0.

При ironsights BYTE W178!=0: поставить BYTE pending1a4=1 и вернуться, не вызывая exit callback, не сбрасывая clip/counter. Последующий ItemPostFrame опускает прицел и позже вызывает Reload. Если iron уже0: W128=2,W1f8=0; сохранённое исходное clip выбирает named animation100ea240(saved P,"vp70_reload",0) при nonzero (также отрицательном), иначе "vp70_reload_empty". После callback clip принудительно0. Ни старые патроны магазина не возвращаются reserve, ни helper failure не откатывает этот сброс.

Выбранные sequences:6 для nonzero clip,7 для zero. Native stack order сохраняет sequence через GetModelPtr(WV.edict): engine API получает ОДИН edict, ADD ESP,4; затем PUSH model для duration1000f390(model,sequence). После него снимается только model, FSTP overwrites старый sequence-slot численным float duration. Вызов1011c560(W,18,sequence,duration,0,0) имеет5 DWORD/RET14h. Общий helper использует только capacity/sequence, сам заново вычисляет duration и ставит reload-state; переданный duration игнорируется. Индекс/ABI и duplicate model lookup не следует упрощать по ошибочному C-прототипу.

Shared ItemPostFrame завершает reload после P308 и flags/item-table guards: signed transfer=min(18−clip,reserve), затем ammo mirrors и W1f0=0. При обычном положительном reserve и clip0 — до18 патронов; патологические values/clamps не выдумываются. VP70 сбрасывает W128==2 при W1f0==0 ДО shared-frame вызова, поэтому завершение refill внизу текущего кадра не приводит к этому reset задним числом.

## 0x10083cd0 — CVP70_EnterIronSights

Загружает параметры прицела из script, отправляет IronSights и CameraZoom, ставит vuser2.x, sequence8 и attack/idle deadlines. Native slot12c, ECX=W, без stack args, plain RET; собственных guards owner/ammo/timers/cvar нет.

По порядку ironsight_forward/right/up/zoom:100dff70(current P,key,S+W110), сканировать borrowed result доNUL без NULL/length guard; при непустом результате повторить lookup с заново прочитанными P/S/script. Второй результат не проверять на пустоту. Первые3 поля через1016f5ec atof-family/ST0→FSTP float32 в17c/180/184; zoom через1016b55e atoi-family→signedDWORD188. Пустой первый lookup сохраняет старое поле, не default0. Выполняются4–8 отдельных file lookups, без общего snapshot, диапазон zoom/finite/errno не проверяются; deeper CRT/locale остаются отдельной границей.

MessageBegin(1,idGlobal10226668 IronSights,NULL,current P.edict): COORD(W17c),COORD(W180),COORD(W184),BYTE(W188),BYTE1,End. Затем новый current recipient и idGlobal102265cc CameraZoom: COORD350.0f,BYTE0,BYTE0,End. Названия связаны с прежним native registration contract; ids — runtime значения globals. На обычном engine wire payload8/4 bytes; BYTE zoom использует low8, не весь int.

После сообщений signed W188 преобразуется CVTDQ2PS в float32 и записывается current V.vuser2.x274 (НЕ pev.fov и НЕ reinterpret bits). Поэтому server значение может расходиться с усечённым wire BYTE. Weapon virtual198(8,1,0); ПОСЛЕ callback BYTE W178=1. Один fresh now повышается до double +0.3, сужаетсяfloat32 и по порядку пишетсяW1d4/1d0/1cc. Далее duration(GetModelPtr(WV.edict),current P.V.weaponanim21c), x87 FADD fresh G.time и FSTP W1d8; idle не обязан совпадать с attack deadlines. Результат callback не проверяется, reserve/clip/P308 здесь не меняются.

## 0x10083a00 — CVP70_ExitIronSights

Перечитывает те же четыре script-параметра, отправляет reset прицела и CameraZoom, ставит vuser2.x90, sequence12 и сроки завершения. Native slot130, ECX=W, plain RET; вход не проверяет, включён ли прицел.

Порядок/двойные lookups/преобразования/сохранение прежнего поля при пустом первом результате такие же, как Enter: 17c/180/184 floats,188 signed int. Это реальные повторные чтения даже при выходе, хотя отправляются другие значения. IronSights(1,current owner) получает COORD0,COORD0,COORD0,BYTE0,BYTE0; CameraZoom остаётся COORD350,BYTE0,BYTE0, а не zoom0/90. Затем current V274=90.0f, virtual198(12,1,0), BYTEW178=0 ПОСЛЕ animation callback.

W1d4,W1d0,W1cc=float32(double(fresh now)+0.3) из одного чтения. W1d8 вычисляется отдельно через current weaponanim/model duration + более поздний G.time в x87/FSTP float32. Pending BYTEW1a4 не сбрасывается, refill не запускается этим телом: его повторно обслуживает ItemPostFrame. Нет восстановления original PEV fov, bounds, button flags или user setting; не подменять доказанные vuser2/message writes предполагаемой клиентской визуализацией.

## 0x10083fc0 — CVP70_ItemPostFrame

Объединяет release прицела, отложенную перезарядку, suicide-state, анимации прыжка/бега и общий weapon frame. Native slot158, ECX=W, plain RET. Блоки последовательны, не взаимоисключающий switch: mutations предыдущего блока влияют на последующие в том же входе.

1. Если W128==2 и W1f0==0, сбросить W128=0; если state2/reload!=0, пропустить только release-iron block. Любой иной nonzero W128 также пропускает его. Для release требуются W140==0, один now ordered строго>W1cc/1d0/1d4 (COMISS now,deadline/JBE отвергает equality/NaN), cvar ironsights_toggle ordered exact0, BYTE W178!=0 и ((V.button184|P22b4|P22b0)&40)==0. Записать W178=0 перед virtual130 Exit. Release-edge bit сохраняет iron на этот кадр; это не просто «кнопка не удерживается».

2. Pending reload BYTE W1a4!=0: P1ee8 phoneBYTE==0; один now сравнить с P1ee4 и W1cc/1d0/1d4 через COMISS(deadline,now)/JA — equality/NaN допускаются, в отличие от block1. Нужны W128/W140==0. Если iron!=0: сбросить его до virtual130, pending оставить. Иначе pending=0 перед virtual1c0 Reload. Изменённые Exit deadlines поэтому удерживают Reload до более позднего прохода; на отказе Reload pending не восстанавливается.

3. W140==2: ScreenFade10119c00(P,&zeroRGB,0.5f,0.5f,128,0). Если P22b0&801!=0, INC DWORD W148; два RandomLong(5,9), первый→frequency, второй→amplitude, оба численно CVTDQ2PS. ScreenShake(P.origin,second,first,0.15f,2). Duration/radius заранее лежат на стеке через оба RNG: это НЕ дополнительные аргументы RandomLong. Затем RandomLong(0,2); только==2 вызывает RandomLong(0,15)+90 и EmitSound100fc9f0(P.edict,channel0,"weapons/mobile/punch_swing.wav",1,0.8f,0,pitch). Независимо от input signed W148>=W144 вызывает virtual17c=10085570; полный callback остаётся отдельной очередью.

4. Заново W140==1: сохранить W128. Если он!=0 и ordered now>W12c, W1cc=float32(double(now)+0.33); W1d8=float32(double(fresh now)+0.35); W128=0; W12c=float32(double(fresh now)+0.33); virtual198(15,1,0). Иначе отдельный fresh now ordered>W12c и сохранённый state==0: W140=2 перед virtual178=100853f0. Новый state2 не возвращается в уже прошедший block3. Все strict JBE сравнения отсекают equality/NaN. Здесь нет непосредственного финального выстрела/убийства.

5. Сохранить speedXY=float32(sqrt(double(float32(float32(vx*vx)+float32(vy*vy)))) изV20/24. При ordered0>sum CRTsqrt1016be90, иначе SQRTSD (включаяNaN); затем float32. Если W1f0!=0, W140!=0, W128==2 или нет ordered now>W1cc, перейти к общему frame, не возвращаться мимо него.

6. Motion gate: getter100f5da0(P) возвращает fullEAX0/1 из BYTEP3aa. При nonzero,iron==0,ordered fresh now>W1d4: только state0→W128=5, animation16. Взять float32 d=duration(GetModelPtr(WV.edict),current P.V.weaponanim); W1cc=float32(double(d)*0.5+double(now)), W12c=float32(d+fresh now) через ADDSS. Если gate прошёл при state!=0, не выполнять start или exit. Если gate не прошёл и state5: animation17, d, W1cc=float32(d+now), W128=0, W1d8=float32(d+fresh now), обе суммы ADDSS. Idle deadline при start5 не записывается.

7. Отдельно после jump block: saved speed ordered>0, current flags40000h и state не5/1→W128=1; animation13; d по current sequence/model. W1d0=W1cc=float32(double(d)*0.5+double(now)); W12c=float32(d+fresh now); W1d8=float32(float32(d*0.5f)+fresh now) через MULSS/ADDSS. Первые два вычисления half-duration используют double, idle — float32. Это отличается от Glock, где sprint entry не пишет secondary deadline тем же способом.

8. Заново P/V, flags40000h, saved speed ordered>0, W128==1, ordered now>W12c: пересчитать свежий speedXY. При not-equal-zero, ВКЛЮЧАЯ unordered (UCOMISS/LAHF/TEST44, JNP отсекает только orderedzero), animation14; d; W12c=float32(d+now). Начальный saved speed всё ещё должен быть ordered>0; новый NaN после callbacks не подменяется нулём.

9. Sprint exit: если current flags40000h отсутствует ИЛИ saved speed ordered<=0, ordered now>W12c и W128==1, animation15; d; W1d0=W1cc=float32(d+now); W128=0; W1d8=float32(d+fresh now), ADDSS. При flags set и savedNaN COMISS(0,speed)/JB не допускает exit. VP70 здесь использует MODEL DURATION, в отличие от ранее разобранного Glock exit с fixed0.33/0.35 и отброшенным duration. Старый speed snapshot не заменяется fresh velocity.

10. Все нормально завершившиеся пути call1011d560(W), затем epilogue/RET. Shared frame может завершить reload и выбрать input в том же кадре. Его начальный unconditional virtual1d4 через CVP70 table→10083850: это подтверждает caller ранее разобранного random-idle, но не гарантирует частоту в секунду. Bounded native1011d587..58e и rawslot сохранены. Shared refill читает ItemInfo maxClip/flags, а не локальный capacity аргумент Reload; связь18/flags0 условна на штатной регистрации. Full common helper уже описан отдельно, новый REVIEW ему не добавляется.

## 0x100857c0 — CVP70_WeaponIdle_NoOp

Concrete virtual1c4 состоит из RET0 (три bytes C2 00 00), stack arguments не снимает, поля/память не меняет и возвращаемый EAX не формирует. Это не random-idle10083850: тот вызывается через отдельный slot1d4 из shared frame.

Наличие WeaponIdle slot не доказывает unconditional вызов: shared-frame route имеет собственные ID/predicate guards. Не заменять noop присвоением idle deadline, случайной анимацией или возвращаемым bool.

# Что осталось

Теперь связаны Spawn/Precache→shell model, Deploy/Reload→burst reset, primary→Shoot, iron toggle→entry/exit→pending Reload, ItemPostFrame→random-idle/common refill и motion animations. Следующие локальные pending VP70 bodies: suicide begin100853f0,abort10085570,shot10085660,capability100857d0 (последний адрес shot требует отдельной проверки entry/export). Внешняя отмена burst Think при смене/удалении, полный skill/event producer, клиентские visuals и runtime parity не закрыты. W78 не очищается рассмотренными Deploy/Reload — это установленная локальная граница, не вывод об отсутствии отмены во всей игре.
