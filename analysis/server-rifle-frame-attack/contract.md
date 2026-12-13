# CRifle: полный Frame, PrimaryAttack и вход Reload

PASS286. Оригинальный server `hl.dll`, SHA256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Прочитаны полные C/native тела: Frame 2577 байт/569 инструкций,
PrimaryAttack 1615/364, Reload 721/161. Уточнена также ссылка на save descriptor
в уже разобранном getter100f5da0 (12 байт/4 инструкции).
Это **четыре уточнения существующих REVIEW, новых функций в счётчик нет**.
Ничего не реализовано и не перенесено в игру; DLL не запускалась.

Начинать с этого документа; точный порядок инструкций и границы проверок —
`audit-a.md` (Primary), `audit-b.md` (Reload), `audit-c.md` (Frame).
`review-a/b/c.md` фиксируют независимые проверки и SHA исходных авторских файлов.
`correction.json` и раздел getter ниже имеют приоритет над ошибочной исторической
ссылкой внутри `audit-c.json`/`prior-reviews.txt` и старого Glock packet.

## 0x10066540 — CRifle_ItemPostFrame_native

Полный кадровый обработчик винтовки: дыхание, затвор, отложенная гильза, scripted state, forced unzoom, deferred Reload, отмена вставки и анимации прыжка/движения перед общим weapon frame.

Порядок фаз фиксирован native. W=this; P=[W+160]; V=[P+4]; смещения hexadecimal. HoldBreath требует BYTE W106, button1000, stamina>=1, BYTE P3bc==0, строго ordered now>P3c0. Сообщение BYTE1 предшествует fresh stores P3bc=1/P3c0=now+1 и звуку. Расхода stamina или HP gate в этом методе нет; отпускание дыхания по истощению здесь не восстановлено и не предполагается.

Затвор: raised phase1 при now>W1fc ставит phase2/time+double.33, cock_back и impulse(0,0,+15); затем перечитывает phase/owner. Phase2 при новом now>deadline очищает phase, cock_forward и impulse−15. Оба действия могут произойти в одном кадре после callback. Unraised очищает только signed positive phase. Pending shell mode W200 при строго now>W204: только mode2 уменьшает clip modulo32, затем mode=0 перед RifleEjectBrass10067b90; mode1 после обычного выстрела повторно патрон не расходует.

Script2: black Fade каждый кадр; DWORD P22b0&801 увеличивает counter modulo32 и вызывает shake/RNG; signed pressed>=needed вызывает virtual Stop. Затем заново проверяется script1: state!=0 с истёкшим timer выполняет settle animation11 и deadlines, без Start в этом же подпути; state0 с истёкшим timer сначала пишет script2, затем вызывает Start. Внешние callbacks могут изменить состояние между фазами.

Forced unzoom при BYTE W106 и global10226477 сначала очищает raised, animation8, затем вызывает настоящий PostZoom, заново читающий raised. Conditional HoldBreath0/release precedes CameraZoom(666,0,0); fresh V274=90 — это vuser2.x, не fov. BYTE W208 вызывает Reload virtual1c0. После него snapshot BYTE104 управляет cancel latch105 и reset state2; W208 сам Frame не очищает.

Movement: planar speed вычисляется до gate; cached reload BYTE==0, state!=2 и строго now>primary deadline открывают ветку. Getter100f5da0 читает JustJumped, не sprint. Jump entry state0→5/animation20; exit5→0/animation21. Motion flag V1a8&40000 и скорость управляют state1/animations9,10,11. Имя flag пока оставлено числом. Loop повторно считает скорость: ordered zero отклоняется, NaN проходит native nonzero test. Cached и fresh samples не взаимозаменяемы.

Во всех пяти duration paths animation callback предшествует чтению actual weaponanim; sequence сохраняется до GetModelPtr и передаётся вместе с returned model в1000f390. Возвращённая ST0 duration округляется в float32, затем SSE sum с fresh now; requested animation number не заменяет actual sequence. Base1011d560 вызывается последним. Нет общего guard, запрещающего несколько анимаций за кадр. Подробные ветви и ABI — audit-c.md; два CRT sqrt fallback остаются статическими.

## 0x10067260 — CRifle_PrimaryAttack_native

Полный оригинальный выстрел: guards, dry/Reload routing, Particle, расход clip, muzzleflash event, recoil/shake, seeded bullet ABI, PlaySFX и отложенные cock/shell состояния.

Primary deadline COMISS/JA отклоняет только ordered future, equality/NaN допускаются; требуются W128==0, W140==0, младший BYTE P22b0 bit1. Waterlevel ровно3 выбирает dry до проверки ammo. Signed clip>0 открывает shot; clip<=0 и DWORD W1b8==0 вызывает Reload и возвращает. Dry требует строго ordered now>W1b0, animation18 и virtual190, затем fresh now+double.25. Secondary/tertiary deadlines, HP/stamina/raised не добавлять как локальные guards.

Particle отправляется раньше ammo decrement. После End fresh BYTE InfiniteAmmo21ea определяет DEC32 clip; eligibility повторно не проверяется. Event mode P2814 сохраняется до первого GunPosition; flags=(mode!=1). PlaybackEvent получает12 DWORD, event index zero-extended WORD10231f50, origin=fresh V.origin, angles=first GunPosition+global v_right*32. MakeVectors вызывается позднее, поэтому нельзя заменить этот старый global basis текущим взглядом. Producers связывают ID с Particle, event с events/muzzleflash.sc.

Named rifle_shoot→RNG/impulse→ScreenShake→animation3→player selector5→effects OR2→MakeVectors(punchangle+v_angle)→второй GunPosition→global forward copy. Raised читается независимо перед разными стадиями. Unraised impulse=(rng[-9,9],4,4), raised=(rng[-4,4],3,2). Четыре shake набора по raised/flag4000 приведены в audit-a.md; helper100f91b0 не является прямой записью punchangle.

Spread accumulator W19c+=W198 и deadline W1a0=now+double1.8 предшествуют10088ca0. Bullet ABI: thiscall fresh P,17DWORD/RET44h с hidden Vector*out, count1, by-value source/direction/spreadXYZ, distance8192, kind17h,tracer2, CVTTSS2SI(sk_cof_rifle), staged attacker/seed. Scoped spread raw3c0f0846 по всем осям; unraised W18c/190/194. Нет damage clamp. Outputs/внешние helpers здесь mocked, actual hit/penetration не доказаны этим проходом.

После bullet временный idle now+double.58 виден ViewKnock и PlaySFX callbacks, но финал переписывает все четыре deadlines отдельными fresh now+double1.66. PlaySFX имеет8DWORD с XYZ и source, staged до virtual104; concrete104 возвращает origin+view_ofs. Raised после SFX ставит cock phase1/time+.66; всегда shell mode1/time+.76 и player2298=1/time22a0+.2. Think не назначается; именно Frame потребляет эти пары. Последовательность и callback mutations — audit-a.md.

## 0x100678b0 — CRifle_Reload_native

Полный вход перезарядки: положительный signed reserve и primary deadline/state guards; scoped deferred exit либо unscoped запуск отдельной цепи вставки патронов.

Сначала signed reserve[P+2540+4*W1dc]>0, без index bounds. COMISS(W1cc,now)/JA отклоняет ordered future, equality/NaN проходят; W128/W140 должны быть0. Scoped branch не проверяет clip capacity. Сначала raised0/animation8/PostZoom; затем conditional HoldBreath0/release, CameraZoom666/0/0, BYTE W208=1 и fresh V.vuser2.x=90. Timer=actual sequence duration+fresh now с x87 FADD и final float32; один MOVUPS пишет четыре deadlines. Нет schedule/DoReload/transfer ammo в этой ветке.

Unraised capacity quirk при уже positive reserve отвергает ровно clip==5: отрицательный и overfull clip проходят, arithmetic wrap32. W208 очищается только если был ненулевым. Любой nonzero clip ставит shell mode2/time+double.4; clip0 оставляет прежнюю пару. Затем W138=0,W128=2,BYTE104=1 до animation4; BYTE105 сохраняется. Четыре scalar now+float1 writes, named rifle_reload_start, fresh P4f4=now+double1.5, scheduler float.66, и лишь после scheduler W78=DoReload10065fe0.

Frame вызывает Reload по waiting208, но callback может остаться заблокирован guards. DoReload отдельно использует signed clip<5/reserve!=0/BYTE105; InsertBullet отдельно делает wrap transfer и callback chain. Поэтому этот вход нельзя заменить magazine refill или считать завершённой reload по одному таймеру. Actual callee contracts сохраняются в server-rifle-controls; данный этап уточняет полный caller и Frame.

## 0x100f5da0 — Player_GetJustJumpedByte_native

Исправлена provenance-ссылка существующего getter: настоящий native descriptor m_bJustJumped находится по10218c98, имя по101da58c, offset3aa; адрес10217fe8 относится к m_flFlashLightTime на22a4.

Полный getter12B: XOR EAX,EAX; CMP BYTE[ECX+3aa],AL; SETNE AL; RET. Возвращает полный EAX0/1, не очищает latch и не проверяет grounded/velocity/timer; NULL guard отсутствует. Correct descriptor tuple=(type12,name101da58c,offset3aa,count1,flags0). Старый адрес имеет tuple=(type15,name101d96fc,offset22a4,count1,flags0). Оба descriptor и обе строки независимо закреплены в correction.json.

Gameplay BYTE не доказывает BYTE serialization: type12 native serializer работает с DWORD. Уже известный caller10046220 и нынешний10066540 используют getter для state5 jump animation. Producers/lifetime latch требуют отдельных evidence; это уточнение их не объявляет восстановленными. Исторический server-glock-frame packet сохранён неизменным, ошибка ссылки явно исправлена здесь и в текущем REVIEW.

# Проверки, история и открытые границы

Авторские fixtures: Primary592/101439steps/364instructions, Reload654/45255/161,
Frame813/68383/567of569. Итого2059 сценариев/215077 шагов/1092 из1094 инструкций
трёх больших тел. Неисполнены только CALL sqrt_precise10066b4f/10066e0f;
они прочитаны и проверены статически. Getter correction — полный native byte audit,
без добавления его инструкций к fixture coverage. Peer B дополнительно проверил
capacity/NaN и NULL-owner fault.

Это bounded интерпретация decoded instructions с явными внешними mocks;
не запуск игры и не доказательство всей сети, ресурсов/анимаций, физики, save/load,
FP trap/rounding/DAZ/FTZ или эквивалентности восстановленных исходников.
Собираемые original-equivalent исходники здесь не создаются; их процент неизвестен.

`prior-reviews.txt` хранит старые scoped claims для воспроизводимости capture.
`superseded-notes.json` закрепляет прежние notes, которые нельзя импортировать
вместо четырёх уточнений из данного `notes.json`. Повторный импорт старых weapon
или Glock notes следует завершать импортом этого packet. Старые ошибки и partial
claims не удаляются из исторических пакетов; текущие REVIEW и маршруты заменены.
`support/p285_b.md` и `p285_c.md` — точные исходные author snapshots, не новые версии.

Закрыт прежний локальный пробел полного Frame/Primary/Reload. Открыты runtime
parity, реальные модели/сетевые effects, lifetime игроков и оружия, остальные
неразобранные адреса корпуса. Три уже учтённых метода не увеличивают процент
статического покрытия; getter correction также не даёт нового credit.
