# CAction: служебный предмет действий игрока

Pass197. Одиннадцать новых REVIEW: factory,Deploy,ItemInfo,Holster,frame,Precache,ShouldWeaponIdle,Spawn,Idle,inventory-index и export thunk. Все11 primary C/native bodies прочитаны полностью; дополнительно полный clock helper1011ab20 и bounded dispatch общего weapon frame. Только статический анализ оригинального server hl.dll SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Игра не запускалась, перенос/изменения ресурсов не выполнялись.

W=CAction,P=[W160],V=[P4],WV=[W4],G=*10223188. Hex offsets/addresses; номера sequence/state и durations decimal. RTTI .?AVCAction@@,vptr101a990c; полная таблица118 slots сохранена как raw evidence, это не118 новых разобранных функций. Общие связи: [Deploy](../server-glock-deploy/contract.md), [item lifecycle](../server-item-lifecycle/contract.md), [world bootstrap](../server-world-bootstrap/contract.md), usermessage-registry. Режим данного предмета — FLOAT WV.frags168, не integer W128 и не health. Названия восстановлены по native bindings; точное визуальное содержимое model sequence не исследовалось.

## 0x10020010 — CAction_Factory_PrivateData

Создаёт private object0x1f8 для weapon_action и связывает entvars с vptr101a990c. Cdecl,один stack argument pev*,plain RET. Экспорт100205f0 — tail thunk сюда.

Если supplied pevNULL, engine CreateEntity10222f9c; при nonNULL result вычислить edict+80,иначе оставляетNULL. Затем БЕЗ guard читает pev+20c; failed CreateEntity не обрабатывается безопасно. Если edict nonNULL и edict.private7c nonNULL, вернуть existing pointer EAX без изменения vptr/pev. Иначе AllocPrivateData10223044(edict,0x1f8); при success записать vptr,object+4=pev; other fields здесь не инициализируются. AllocationNULL→XOR EAX,EAX→MOV[EAX+4],pev, то есть native NULL+4 write. Не превращать в безопасный constructor на основе ошибочного iRam00000004 pseudocode. Здесь нет Spawn/Precache/Deploy или проверки класса existing private object.

## 0x10020070 — CAction_Deploy_ModeDependent

Deploy имеет две ветки: при ordered exact WV.frags==3 используется общий weapon Deploy, иначе вручную устанавливает модели и запускает sequence0. ECX=W,plain RET; slot144. Докторская модель выбирается по global10222f10, который world bootstrap связывает с mapname doc_; имя глобала само по себе не доказывает текущего персонажа.

UCOMISS(frags,3.0f),LAHF,TEST AH44,JP даёт direct/manual route при non-equal ИЛИ unordered. При ordered exact3:1011c1a0(W,viewModel,"models/null.mdl",3,"crowbar",0,0), шесть DWORD, вернуть его EAX без нормализации. Viewmodel="models/weapons/v_actions_doctor.mdl" если global!=0, иначе"models/weapons/v_actions.mdl". Это общий helper с собственными guards/timing; manual route ниже его не вызывает.

Manual: выбранный literal−fresh G.stringBase98→current V.viewmodelbc;"models/null.mdl"−fresh base→fresh V.weaponmodelc0. Снова прочитать global10222f10 для SetModel(current WV.edict,selectedViewModel). После callback свежие P/V, MessageBegin(8,runtime id10226664,NULL,P.edict),MessageEnd без payload; registry связывает это с WpnDeploy fixed size0. Затем current WV.body114 передаётся третьимDWORD в virtual198(0,0,body). Возвращает полный EAX1 независимо от engine callbacks. Локально не пишет W1cc/1d0/1d8/P308, frags или owner active-item. Прямые string-base offsets, не AllocString.

## 0x10020180 — CAction_GetItemInfo

Заполняет11DWORD ItemInfo и возвращает1,RET4. Slot13c. Имя=WV.classname+G.stringBase,slot0,position0,primaryAmmo=NULL,maxPrimary−1,secondaryAmmo=NULL,maxSecondary−1,maxClip−1,id17,flags0x40,weight1.

Точный layout в байтах:00=0,04=0,08=0,0c=ffffffff,10=0,14=ffffffff,18=nameptr,1c=ffffffff,20=17,24=0x40,28=1. Нет записи W168: в отличие от некоторых weapon ItemInfo здесь ID object задаётся Spawn. Flags40 не превращены в предположение о HUD/пикапе без consumer. NULL output/строка не проверяются.

## 0x100201f0 — CAction_Holster_NoOp

Holster slot14c — ровно RET0 (C20000), без чтенияECX/stack, записей или callback. EAX не задаётся, это не bool success.

Не устанавливает player/weapon deadlines,не снимает frags state,не отправляет сообщения,не сбрасывает анимации. Обычная семантика другого оружия на этот override не распространяется.

## 0x10020200 — CAction_ItemPostFrame_State20Expiry

Frame slot158 обнуляет mode20 после strict primary deadline и всегда tail-передаёт управление общему1011d560 с тем жеECX. Сам не воспроизводит анимацию.

Первый COMISS(now,W1cc)/JBE не допускает equality/NaN. Только если now ordered>deadline, читать current WV.frags и через UCOMISS/LAHF/TEST44 требовать ordered exact20.0f; тогда записатьfloat0. Дажеfrags20.5,который idle integer-dispatch преобразовал бы в20, не сбрасывается этой exact проверкой. Все остальные случаи идут тем же E9 tail1011d560. Нет resetidle/secondary/tertiary и нет пропуска shared frame.

## 0x10020240 — CAction_Precache

Регистрирует выбранную модель действий и models/null.mdl, затемRET. Global10222f10==0→v_actions.mdl, иначеv_actions_doctor.mdl; выбор CMOVE, один snapshot перед первым callback.

Два cdecl10116990,caller ADD ESP8; вторую action variant здесь не регистрирует, звуков/event scripts/shell не добавляет. Return values не используются. Из этого не следует, что переключение глобального режима после Precache автоматически precache-ит другую модель.

## 0x10020270 — CAction_ShouldWeaponIdle_True

Slot1cc, MOV EAX,1;RET. Всегда разрешает собственную проверку idle, без чтений/записей.

Bounded shared1011da74..da9b вызывает virtual1cc,приEAX0возвращается; иначе current W168==17 приводит к virtual1c4 Idle. Этот участок подтверждает назначение predicate и специальный dispatch ID17, но не означает, что весь общий frame всегда доходит сюда. Остальные входы/guards находятся в большом1011d560.

## 0x10020280 — CAction_Spawn

Spawn slot2c задаёт classname weapon_action,ID17,null model,clip−1,общий FallInit и gravity1.0f. ECX=W,plain RET; WV.frags mode здесь не устанавливается.

classname=literal101a9ae4−G.stringBase без AllocString;virtual30Precache;W168=17;SetModel(current WV.edict,"models/null.mdl");W1e4=ffffffff;CALL1011d150(W). После FallInit перечитать WV и записать gravity1b4=float1.0. Это обычный CALL с продолжением, не tail: последнее значение gravity устанавливается после побочных эффектов общего item initialization. Custom model/script/defaultammo/body/mode gates в данном body отсутствуют.

## 0x100202e0 — CAction_WeaponIdle_ModeDispatch

Idle slot1c4 выбирает анимации по усечённому к int32 WV.frags,скорости/flags игрока и deadlines; одноразовые modes10..13 переводит вfloat20. ECX=W,plain RET. Primary/secondary/idle gate и exact float mode check в frame не заменять одним общим состоянием.

1011ab20→ST0(G.time),FSTPfloat32;COMISS(W1d8,clock)/JA отсекает ordered future. Затем snapshot G-pointerESI и его now;последовательноCOMISS(W1cc,now)/JA,COMISS(W1d0,now)/JA. Equality/unordered проходят все три;нет tertiary/health/input guard. Сохранить V-pointerEBX. Speed=float32(sqrt(double(float32(float32(V.vx²)+float32(V.vy²)))));native uses20/24,неvertical28. При double sum<0 ordered вызывает1016be90,иначеSQRTSD;NaN идёт SQRTSD и далее COMISS rejection в modes1/2.

CVTTSS2SI(current WV.frags)→EAX;DEC;unsigned compare с12;JA→return,иначе13-entry native jump table100205a8. Дробные положительные frags усекутся:1.9→mode1,3.9→mode3;это отличается от exact frags==3 в Deploy. Invalid/out-of-range conversion при masked exceptions даёт80000000h и выходит по unsigned bound. Modes4..9 ведут к return без записи;mode0,20 и любые вне1..13 также возвращаются без reschedule.

Mode1: saved speed ordered>10 и saved V.flags bit200 отсутствует→virtual198(1,1,0). После callback перечитать current P/V flags40000:если установлен,W1d8=float32(double(fresh now)+0.8),иначе+1.6. Это не простой grounded walking-test: native требует отсутствие200. При неуспехе условий fallbackidle=float32(double(now по сохранённому G-pointerESI)+0.1),без animation/frags update.

Mode2: speed ordered>10 и saved V.flags40000 установлен→virtual198(2,1,0),W1d8=fresh now+double0.666. Ground bit200 здесь не проверяется. При неуспехе тот жеfallback+0.1. Mode3: current P50c!=0 ИЛИ (saved V.health164 ordered>0 И current P22c4 ordered>=350); затем ОБЯЗАТЕЛЬНО saved V.flags200 отсутствует. Успех→virtual198(4,1,0),idle=fresh now+double0.666;иначеfallback+0.1. P50c трактуется здесь как raw bool обхода health/fallSpeed gate;его writer/семантика не восстановлены этим body. Ни скорость,ни причина полёта на этих ветках не изменяются.

Modes10/12/13 выбирают seq6/7/9,всеvirtual198(seq,1,0). Затемidle=raw current G.time bits;fresh WV.frags=float20;primary=float32(double(ещё fresh now)+0.66). Mode11 выбираетseq8,затемidle=raw current G.time;primary=fresh now+double0.66;и только ПОСЛЕ timer store пишетfloat20 в WV,сохранённый перед arithmetic. Поэтому mode11 отличается порядком последних writes. Secondary/tertiary/P308 не меняются. Нет model-duration lookup или RNG: эти idle сроки — именно native constants0.1/0.8/1.6/0.666/0.66.

Граница mode20: после одноразовой анимации idle ужеnow,но дальнейший Idle блокирует future primary. На точном equality primary frame ещё не очищает mode20 (strict>),Idle проходит timers,но switch20 ничего не делает. Только позже frame очищает20→0;само mode0 тоже не запускает sequence. Producers новых modes и возврат предыдущего оружия живут снаружи; основной lead — частично разобранный CBasePlayer_PostThink100ead70 с многочисленными weapon_action/active-item ветками. Этот пакет не объявляет гигантский PostThink закрытым.

## 0x100205e0 — CAction_InventoryChainIndex_One

Slot180 возвращает полный EAX1: MOV EAX,1;RET. Не читаетECX/аргументы,не меняет состояние.

Через ранее captured inventory consumer100e2410..100e242b этот virtual result индексирует P[2514+4*EAX];1 выбираетP2518. Это inventory chain index,не weaponID17 и не ItemInfo.slot0. Показаны конкретный binding и consumer,не универсальная интерпретация всех const-return1 методов.

## 0x100205f0 — weapon_action_ExportThunk

PE export weapon_action ordinal809 указывает сюда; тело — E9 tail JMP10020010. Не отдельная вторая реализация constructor и не дополнительная аллокация.

Сохраняет cdecl stack argument исходного caller; все lifecycle/ошибочныеNULL-path эффекты принадлежат factory. Декомпилятор развернул factory в этом C-file, но machine code —5byte thunk; обе записи корпуса учитываются как отдельные адреса/файлы без утверждения о двух независимых логиках.

# Очередь

11 конкретных entries закрыты; общий clock и dispatch прочитаны как support,не новые REVIEW. Далее — producer modes/P50c и переходы active/previous-item в100ead70; эта ранее частичная карточка требует отдельного scoped refinement. Также открыты model sequence visuals,полные inherited attack/reload/input callers,другие weapon/monster classes и runtime parity. Нельзя считать реконструкцию игры завершённой по одному восстановленному классу.
