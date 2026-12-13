# Original Flashlight / Flare boundaries — PASS277

18 ранее pending адресных записей,3259 bytes,19 native ranges; PrimaryAttack1003fce0 состоит из двух разнесённых участков. Полный C/native read всех18, свежие REA procedure_info всех18, независимые PE/provenance checks и peer review. Ничего не перенесено в игру; original binaries read-only, не исполнялись. Это REVIEW статического поведения, не процент восстановленных компилируемых исходников.

## Навигация

- audit-identity.md/.json: actual RTTI,497slots пяти таблиц,57 существующих savefields, два exports; Ammo functions не приписаны Flashlight. W1f4=m_iDefaultAmmo, slot180=inventory index.
- audit-lifecycle.md/.json: Deploy, Fidget, ItemInfo, Holster, Precache, disjoint PrimaryAttack toggle; timings, callbacks, ABI.
- audit-frame.md/.json: sequential ItemPostFrame, melee preview vs delayed damage, Spawn and Idle; exact FP/NaN/owner reload boundaries.
- audit-flare.md/.json:451-byte five-packet sender; real caller/membership unproven, no invented CFlare vslot.
- fixtures_*.py/.md, review-*.md: bounded interpreted original instructions with explicit external mocks; target not executed.

Original behavior remains authoritative including unusual descriptor overlap, unsafe factory failure paths, exact timer boundaries and duplicated reads. Previously reviewed TurnOn/TurnOff, generic weapon helpers, serializer, player melee, flare lifecycle and client effects are support only; not credited again. The server weapon bodies do not establish original shader reconstruction.

## 0x1003e780 — Flare_SendWorldParticleSetIfLit

Если полный DWORD entvars+248 равен1, отправляет пять глобальных Particle сообщений для world-модели flare в фиксированном порядке.

Thiscall M, без stack arguments. [1003e780,1003e943),451B,106 инструкций. M.pev читается один раз для начального CMP [V+248],1. Любое другое значение, включая2/ffffffff/10001, выходит через POP ESI;RET без engine вызовов. Это точное равенство, не truthiness/bit test. EAX на этом выходе содержит исходный V, отдельный bool result не создаётся. NULL guards отсутствуют.

Lit path пять раз выполняет MessageBegin(2,current [10226490],NULL,NULL), IndexOfEdict(current [M.pev+20c]), WriteShort(full EAX index), WriteString(effect), WriteByte(0), WriteString("models/weapons/flare/w_flare.mdl"), WriteShort(0), MessageEnd(). Эффекты по порядку: aurora/signal.aur, aurora/blacksmoke.aur, aurora/flare_sparks.aur, aurora/flare_glow.aur, aurora/flare_extinguish.aur. Последний extinguish действительно отправляется на lit path; не удалять его исходя из названия. Перед каждым Begin перечитывается global message id. ПОСЛЕ каждого Begin заново читаются M.pev и edict, поэтому callback может изменить адрес следующего recipient index. State248 после входного gate не проверяется повторно. Model всегда фиксированный literal, не custom entity model. Никаких health/expiry/owner gates, writes state или отдельного сброса эффекта в этом теле нет.

API slots закреплены engine table10222f48: MessageBegin46→10223000, MessageEnd47→10223004, WriteByte48→10223008, WriteShort50→10223010, WriteString54→10223020, IndexOfEdict71→10223064. Последний не PEntityOfEntOffset: это именно index conversion. Raw fullDWORD передаётся WriteShort без явной маскиffff; сетевое сужение принадлежит engine API. Название Particle связывается существующим world/client-effects контрактом; runtime delivery/client Aurora processing здесь не исполнялись.

Аргументы cdecl снимаются объединённо: ADD ESP40h на1003e80f после второго WriteShort(index), ADD ESP48h на1003e8a7 после четвёртого Begin, ADD ESP40h на1003e937 перед последним End. Итого200 bytes аргументов. POP ESI на1003e93a восстанавливает register, затем1003e93b JMP [10223004] передаёт исходный return frame последнему MessageEnd. Это IAT tail call, не неразобранная jump table. Четыре предыдущих End — обычные CALL. Всего40 API invocations; последний API return value, если он имеется, не нормализуется. Изменение IAT между сообщениями влияет и на последний tail target.

Похожие сообщения присутствуют в уже разобранном CFlare Spawn1003ee20, но эта аналогия не устанавливает call edge и не позволяет объявить helper автоматически вызываемым при Spawn/Restore. Не добавлен виртуальный slot и не заявлена собственная persistence. Existing factory/Spawn/save/client contracts используются только как support и не засчитываются повторно.

## 0x1003f520 — weapon_flare_ExportFactoryThunk

Экспорт weapon_flare хвостовым переходом передаёт исходный аргумент уже разобранной фабрике CFlare.

Полное тело `[1003f520,1003f525)` — пять байт, одна инструкция `JMP 100186e0`. PE export ordinal 818 независимо прочитан из directory и закреплён вместе с name/ordinal/function-RVA cells. Нет собственного CALL, RET, преобразования аргумента, Spawn или инициализации эффектов. Сохраняются cdecl(entvars*) и полный EAX фабрики. Сохранённый C разворачивает factory pseudocode, но это не дополнительное native allocation тело.

Actual support factory `100186e0` выделяет 200 байт и ставит vptr101a7bbc только на новой успешной allocation. Уже существующий private pointer возвращается без проверки RTTI. Ошибочные CreateEntity/allocator paths остаются небезопасными по ранее подтверждённому контракту; export не исправляет их. Фабрика не учитывается повторно.

## 0x1003f530 — CFlashlight_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CFlashlight размером 0x1f8 и связывает его с entvars.

Полный диапазон `[1003f530,1003f58c)`, 92 байта / 35 инструкций. ABI cdecl(entvars*), обычный RET и полный pointer EAX; ESI/EBP сохраняются. Входной P кэшируется в ESI. При NULL вызывает engine CreateEntity через `[10222f9c]`; ненулевой edict превращается в P=edict+80. Затем P.edict+20c и edict.private+7c: ненулевой private возвращается без проверки класса, vptr, размера и без нового initialization.

Иначе cdecl PvAllocEntPrivateData через `[10223044]` получает `(edict,1f8)`, cleanup8. При успехе пишутся только vptr `101af2bc` и object+4 = сохранённый P. Caller argument slot переиспользуется под промежуточный P/allocation, но это не дополнительный output-аргумент. Constructor, memset, Spawn, модель, звуки, default ammo и таймеры самим телом не инициализируются.

При неудаче CreateEntity остаётся NULL P, далее читается `[P+20c]`. NULL edict передаётся allocator. При NULL allocation EAX явно обнуляется, после чего выполняется запись `[EAX+4]=ESI` на `1003f586`. Нормальная ветка existing private перескакивает эту запись. Ghidra void/iRam00000004 не оправдывают описание безопасного NULL-return.

## 0x1003f5f0 — CBasePlayerAmmo_AddAmmo_ConstantSuccess

Базовый ammo callback возвращает успех, не выдавая боеприпасов и не обращаясь к объектам.

Полное тело `[1003f5f0,1003f5f8)`: `MOV EAX,1; RET 4`. Один stack argument игнорируется, ECX не читается, flags не меняются. Возвращается полный DWORD1, а не только AL. Actual CBasePlayerAmmo slot11c связывает функцию с AddAmmo; она не является Flashlight predicate.

Роль подтверждена ранее разобранным native DefaultTouch `1011c5e0`: сначала O.virtuald0, resolve player и допуск `ammo.pev.iuser4==1` либо Use bit0x20 в `(button | released | pressed)`. Затем `1011c63e PUSH EDI` передаёт исходный O, receiver — ammo, `CALL [vtable+11c]`; `TEST EAX,EAX` выбирает success/failure disposition. Поэтому константа1 разрешает success-путь только после caller gates; сама не проверяет player, reserve или capacity и не прибавляет ammo. Дальнейшие respawn/remove решения принадлежат caller/правилам. Здесь повторно не засчитывается полный DefaultTouch.

## 0x1003f670 — CFlashlight_Deploy

Сбрасывает sprint/suicide state, ставит отложенное включение фонарика и передаёт стандартные модели общему Deploy.

Thiscall W, no stack args, plain RET; полный EAX общего helper сохраняется. Сначала загружает текущий vptr, W128=0, W140=0, W78=10040190 TurnOn, затем virtual+8(0.4f=3ecccccd). Установка callback предшествует scheduler. После scheduler вызывает напрямую1011c1a0(W,`models/weapons/flashlight/v_flashlight.mdl`,`models/weapons/flashlight/p_flashlight.mdl`,1,`mp5`,0,0), шесть DWORD / callee RET18h. Выбор actual custom models и проверка владельца принадлежат helper. Его отказ не откатывает уже выполненные writes и schedule. В этом теле нет immediate TurnOn, owner NULL guard или проверки ammo.

## 0x1003f6c0 — CFlashlight_TryIdleFidget

При допустимых таймерах и спокойном состоянии иногда отправляет одну из трёх idle-анимаций.

Thiscall(),RET. Считывает G/time один раз, последовательно сравнивает W1cc, W1d0, W1d8 с этим now через COMISS/JA. Выход только при ordered deadline>now: равенство и unordered NaN проходят, в отличие от буквального ordered `deadline<=now` в C. После всех трёх gates требует DWORD W128==0 и W140==0. Только затем RandomLong(0,599); лишь точный результат50 вызывает второй RandomLong(0,2). Результаты0/1/2 вызывают fresh virtual198(7/8/9,1,0), RET12 helper. Другие результаты, включая отрицательные, ничего не анимируют; native не зажимает RNG result.

После первого RNG таймеры/state не перечитываются. После второго RNG vptr свежий. Для selector2 третьим argument используется EAX0 после двух SUB; это действительно (9,1,0). Тело не меняет ни один deadline и не задаёт нормализованный success EAX. RNG distribution и визуальная длительность здесь не доказываются.

## 0x1003f780 — CFlashlight_GetItemInfo

Заполняет все одиннадцать DWORD ItemInfo и устанавливает id оружия1.

Thiscall(out*), RET4, EAX1. NULL guards отсутствуют. Сначала читает V.classname и S, затем пишет out+18=(classname+S) modulo32 без специального случая classname0. По порядку stores: out+08=`flashlight`,+0c=200,+10=NULL,+14=-1,+1c=100,+00=4,+04=0,+24=0; затем W168=1, out+20=1, out+28=1. В layout ItemInfo это ammo1/maxAmmo1/ammo2/maxAmmo2/maxClip/slot/position/flags, weapon id и weight. Name pointer уже записан первым. Размер44 bytes, никаких проверок capacity. Последовательность важна для alias out с W; нельзя заменять её абстрактным независимым struct assignment, если требуется сохранить такое поведение.

## 0x1003f800 — CFlashlight_Holster

Отправляет анимацию убирания, задерживает следующее действие владельца и планирует выключение фонарика.

Thiscall(),plain RET. Сначала fresh virtual198(2,1,0). После callback перечитывает G/time и P=[W+160], пишет P308=float32(now+1.0f) через ADDSS. Затем fresh vptr, W78=10040110 TurnOff и virtual8(0.25f). Здесь нет immediate TurnOff, сброса player flashlight bit или NULL owner guard. Animation может изменить владельца/time до их чтения; scheduler вызывается уже после timer store и установки Think. Late schedule callback может снова менять эти поля; повторной записи после него нет. +8 использует weapon scheduler1011f680, а не общий parent-aware entity scheduler.

## 0x1003f850 — CFlashlight_ItemPostFrame

Обновляет jump/motion анимации фонаря, их состояния и таймеры, после чего всегда вызывает общий weapon frame. Это не реализация освещения: TurnOn/TurnOff напрямую здесь не вызываются.

Полный диапазон [1003f850,1003fc5b), 1035 байт. Entry сохраняет P в EDI, читает V.velocity.x20/y24 и вычисляет speed=f32(sqrt(f64(f32(f32(x*x)+f32(y*y))))). Квадраты и сумма SSE float32; ordered negative sum идёт в CRT1016be90, остальные включая NaN — SQRTSD, затем CVTSD2SS. Скорость сохраняется в local и НЕ пересчитывается после каждого callback. Расчёт выполняется даже при закрытом последующем guard. При W1f0!=0, W140!=0, W128==2 либо отсутствии strict ordered now>W1cc custom prepass пропускается; COMISS(now,deadline)/JBE отклоняет equality и unordered.

JustJumped100f5da0 вызывается на первоначальном P snapshot; существующий контракт читает BYTE P3aa. Затем W128 читается заново. При nonzero return и state0 записать state5 ДО virtual198(W,12,1,0). После callback взять fresh P.V.weaponanim21c, положить sequence на стек, затем current W.V.edict20c передать engine GetModelPtr10223070 одним аргументом. ADD ESP4 снимает только edict: sequence остаётся для cdecl1000f390(model,sequence). Это не второй аргумент GetModelPtr. Duration возвращается ST0 и здесь сразу округляется в f32 d. W1cc=f32(f64(d)*0.5+f64(fresh now)); double0.5 по101a1e48. Далее повторно прочитать G и записать W12c=f32(d+now2). При JustJumped nonzero и state!=0 обе jump ветки пропускаются. При zero return и state5 вызвать animation13, получить d тем же способом, W1cc=f32(d+now1), затем fresh now2, state0, W1d8=f32(d+now2). W12c при jump exit не меняется.

Следующий блок последовательный: entry speed ordered>0, fresh P.V.flags1a8&0x40000, W128 не5 и не1 → записать state1 ДО virtual198(W,4,1,0). Fresh sequence/model/duration, d=f32(ST0), W1cc=f32(d+now1), W12c=f32(d+fresh now2). Primary timer здесь получает полную duration, не половину. Flag сохраняется числом, не переименовывается по стандартному SDK. После jump exit тот же вызов может сразу войти в motion start; повторного primary guard нет.

Motion loop заново читает P в ECX/EDI и его V: flag0x40000, entry speed ordered>0, state!=5 и state==1, strict ordered now>W12c. Только тогда пересчитывает fresh XY speed тем же числовым путём. UCOMISS(speed,0); LAHF; TEST AH,44; JNP пропускает animation5 только при ordered zero. Nonzero и NaN разрешают animation5. После неё fresh model/sequence/duration, затем fresh G и fresh P в EDI, d=f32(ST0); W12c=f32(d+now). W1cc/W1d8/state не меняются. Пересчитанная скорость не заменяет entry local для stop test.

Stop block использует P snapshot из начала motion loop либо P, перечитанный после loop animation/duration. Свежий P.V.flags проверяется на0x40000. При установленном flag COMISS(0,entry speed)/JB подавляет stop для positive И unordered speed. Поэтому продолжение возможно при снятом flag либо ordered entry speed<=0. Далее strict ordered now>W12c, state!=5 и state==1; animation6, fresh sequence/model/duration d=f32; W1cc=f32(d+now1), затем fresh now2, state0, W1d8=f32(d+now2). W12c не переписывается. Все блоки последовательны, callback mutations/negative durations могут менять дальнейший путь; заменять их mutually exclusive switch нельзя.

Любой нормальный путь заканчивается direct CALL1011d560(W), затем восстанавливаются EDI/ESI/EBP и plain RET. EAX после base call не нормализуется в bool. Общий frame, scheduler, model duration и JustJumped являются существующими контрактами, не новым разбором этих helpers. Нет stamina/ammo/alive guards в собственном prepass и нет независимого доказательства частоты вызова.

## 0x1003fc60 — CBasePlayerAmmo_ObjectCaps_StoredOrTransitionBit

Возвращает сохранённые caps боеприпаса с принудительно установленным bit0x02, не изменяя само поле.

Полное тело `[1003fc60,1003fc6a)`: `MOV EAX,[ECX+dc]; OR EAX,2; RET`. Thiscall без stack arguments. Все остальные 31 бита сохраняются, включая старший; результат не нормализуется в bool, object+dc не записывается. NULL receiver не защищён. OR изменяет flags, поэтому no-op semantics на flags здесь не заявляются.

Actual Ammo slot40 и native descriptor1021b4d8 доказывают ObjectCaps и имя m_iCurrCaps. Тот же адрес используется другими ammo tables, в том числе CGlockAmmo; ownership не эксклюзивен. Числовой mask2 соответствует SDK имени FCAP_ACROSS_TRANSITION в закреплённом `external/hlsdk-portable/dlls/cbase.h`; само тело доказывает OR2, а не успешное выполнение перехода карты. В ранее разобранном ammo lifecycle поле может хранить2 или10, но getter сохраняет любые raw bits; нельзя заменить его выдачей одного фиксированного набора capabilities.

## 0x1003fc70 — CFlashlight_Precache

Регистрирует view/world/player модели и дополнительно обе ненулевые custom model handles.

Thiscall(),plain RET. Три cdecl10116990 идут строго view (`101addd8`), world (`101af4a8`), player (`101af504`). Их три аргумента остаются на стеке до общего cleanup12. W16c читается после третьего callback, ещё до cleanup. Если ненулевой —10116940(handle), затем cleanup4. После этого свежий W170, и если ненулевой — второй10116940(handle). Отрицательные и wrap handles не фильтруются. Оба custom handles обрабатываются дополнительно к defaults, не вместо них. Нет локального sound precache. Результаты не используются как успех/отказ.

10116940 — уже разобранный cdecl adapter: свежий S+offset modulo32, перезапись собственного caller argument slot и tail JMP10116990. Это важно для последнего POP ECX в данном теле: он может получить преобразованный pointer, а не исходный offset. Полный EAX на выходе — последний helper result при ненулевом170, иначе загруженный нулевой170; отдельного bool результата нет.

## 0x1003fce0 — CFlashlight_PrimaryAttackToggle

После двух временных gates переключает серверный flashlight state владельца, проигрывает звук/анимацию и откладывает следующее primary действие.

Thiscall(),plain RET. Первый диапазон читает G/time один раз, отвергает только ordered W1cc>now или W1d0>now, затем ненулевые DWORD W128/W140. При успехе переходит прямо на10040040. Continuation вновь читает G/time и повторяет обе timer проверки; state128/140 там уже не проверяется. Это отдельные reads даже без intervening external callback. COMISS/JA допускает NaN в любом deadline или now. На ordinary path без asynchronous mutation эти повторные проверки избыточны, но не удалены из контракта.

После gates100fc9f0(current V.edict,1,`items/flashlight1.wav`,1.0f,0.8f,0,100), семь DWORD cdecl. Только после звука свежий P=[W+160]; его DWORD1ea8 становится полным0/1 по old==0 (любой ненулевой→0). После store свежий virtual198(3,1,0). Затем заново P=[W+160], current P1ea8 и flags P5d0: state!=0 требует bit8, state==0 снимает bit8; другие биты сохраняются. Store выполняется только при необходимости. Поэтому animation callback может заменить владельца или состояние, и flags синхронизируются с ними, а не обязательно с ранее toggled player.

Последним заново читается G/time; W1cc=float32(double(now)+double0.5). W1d0/W1d8 не обновляются. Нет вызова TurnOn/TurnOff, schedule, проверки player NULL, charge/ammo decrement или собственных rendering/shader операций. Из этих шести тел нельзя вывести законченный renderer луча. Время/NaN state и float rounding сохраняются буквально; нет clamp или finite guard.

## 0x1003fd20 — CFlashlight_Reload_NoOp

Собственный Reload slot Flashlight ничего не делает и не определяет новый результат.

Полный диапазон `[1003fd20,1003fd23)` — единственная инструкция `RET 0`. Actual slot1c0 отличается от Weapon parent и соответствует reload callback в существующих weapon contracts. Ни ECX, ни память, ни stack arguments не читаются; EAX, ST0 и flags не изменяются. Это не boolean false и не нормализованный статус успешной перезарядки. Callee не снимает дополнительные аргументы, кроме return address. Название callback не означает наличие механики reload у фонаря.

## 0x1003fd30 — CFlashlight_MeleeAttack

Запускает отложенный удар игрока, выбирает анимацию попадания или промаха по коротким trace и блокирует weapon deadlines на одну секунду. Сам урон наносит уже разобранный player callback, а не это тело.

Диапазон [1003fd30,1003ff0d), 477 байт. Один entry time snapshot используется для двух guards: COMISS(W1cc,now)/JA, затем COMISS(W1d0,now)/JA; только ordered future возвращает, equality/unordered проходят. Затем W128==0 и W140==0. Idle timer, reload1f0, default ammo и stamina здесь не проверяются.

P.virtual8(float0.3, bits3e99999a) вызывается первым. ПОСЛЕ scheduler callback fresh W160 получает Think78=100f9790 (CBasePlayer::WeaponMelee); затем ещё раз fresh P становится receiver100ea240("pistol_melee",0). Далее fresh P.V.v_angle74 → MakeVectors10119320, после него fresh P.virtual228(&start). На конкретном player это уже разобранный origin+view_ofs. После virtual callback fresh G.forward28/2c/30 читается и end_i=f32(f32(forward_i*32.0)+start_i). Constant32 по101a9728. Все snapshots перечислены явно: end не пересчитывается при дальнейших callback изменениях.

TraceLine1011a800(&start,&end,0,current P.V.edict,&trace) с local TraceResult56 bytes поEBP-50, без предварительной инициализации; fraction+10, pHit+30. COMISS(fraction,1)/JB идёт напрямую к hit check для fraction<1 И NaN. Иначе TraceHull1011a7e0(&start,&end,0,3,fresh P.V.edict,&sameTrace). После hull только ordered fraction<1 устанавливает BL=1; >=1/NaN сразу fallback. Повторный hit gate COMISS(1,fraction)/JBE отклоняет >=1 и NaN. Поэтому line NaN НЕ вызывает hull и заканчивается anim11.

При ordered hit разрешить pHit: еслиNULL, engine1022305c PEntityOfEntOffset(0), cdecl1. NonNULL edict с private+7c!=NULL даёт animation10; содержимое private не вызывается. Иначе fallback: BL=1 даёт10, BL=0 даёт11. Таким образом hull hit даёт10 даже без private/edict, а line hit без private даёт11. На hull path resolve может вызываться, хотя результат уже не изменит10. Нет FindHullIntersection, no startsolid/allsolid checks, damage/texture/sound dispatch отсутствует. Ошибочные trace outputs не валидируются.

Virtual198(W,animation,1,0), затем fresh G.time+1 через ADDSS. Один и тот же float32 deadline записывается в порядке W1d8, W1d0, W1cc. Не писать три независимых чтения времени и не выполнять integer cast: decompiler (int) отражает raw store. Plain RET, EAX incidental. Отложенный100f9790 отдельно проверяет active weapon и выполняет новый trace: preview hit здесь не сохраняется как гарантированное будущое попадание.

## 0x1003ff10 — CFlashlight_Spawn

Создаёт pickup фонаря, выбирает world model и inventory script, задаёт weapon metadata и m_iDefaultAmmo из entvars.frags, затем передаёт управление общему FallInit.

Диапазон [1003ff10,10040006), 246 байт. V.classname="weapon_flashlight"101af494−G.stringBase, затем W.virtual30 Precache. Fresh W170!=0 выбирает current S+W170, иначе literal"models/weapons/flashlight/w_flashlight.mdl"101af4a8. Engine SetModel10222f50(current W.V.edict,model) вызывается до metadata writes; return не проверяется. Затем W168=1. CMP W110,0 выполняется до stores W158=5 и W15c=0x29a; MOV сохраняют flags этого CMP.

Если W110 был нулём, цикл1003ff90: fresh G/S, W110="inventoryitems/weapons/weapon_flashlight.txt"101af4d4−S; JE после MOV использует flags SUB, не новый CMP. При computed string_t0 повторяется неограниченно (без внешнего callback внутри), нельзя заменять гарантированным однократным assignment. Ненулевой initial script пропускает цикл. После него fresh W174!=0 заменяет W110. Current V.renderfx160 получает99. W10c ВСЕГДА получает default world model literal−fresh S, даже если SetModel выбрал custom W170.

Fresh V.frags168 загружается один раз. COMISS(value,0), затем CVTTSS2SI, затем JA: only ordered value>0 сохраняет результат conversion; <=0 и NaN дают integer100. Conversion фактически выполняется также до default branch, поэтому unmasked invalid может trap даже для NaN; при masked invalid default100 всё равно overwrites INT_MIN. Положительные fraction<1 дают0, нет lower clamp после truncation. Positive infinity/finite overflow при masked invalid дают INT_MIN; нет upper clamp100. Записать W1f4 и tail JMP1011d150(W) FallInit, после восстановленияESI. Собственного RET и normal success bool нет; дальше действует существующий item lifecycle.

## 0x10040210 — CFlashlight_WeaponIdle

Обновляет idle-анимацию фонаря после готовности таймера и выставляет следующий срок по реальной model sequence duration.

Диапазон [10040210,100402a0),144 байт. До guards вызвать100dfea0 на current P с hidden local vec3 output и DWORD3db27eb6. По существующему контракту helper копирует G.forward и делаетRET8, receiver/delta фактически не используются; local здесь не читается. Это не новый autoaim trace. После helper fresh G и W1d8; COMISS(deadline,now)/JA возвращает только для ordered future, equality/NaN проходят. Затем W128==0,W140==0; иных собственных guards нет.

Virtual198(W,0,1,0); после animation fresh P.V.weaponanim21c помещается на стек ДО fresh W.V.edict20c. GetModelPtr10223070 получает только edict; caller снимает4, затем pushes EAXmodel и1000f390(model,staged sequence). После duration callback fresh G; ADD ESP8; x87 FADD DWORD[G.time], FSTP W1d8. В отличие от ItemPostFrame нет caller промежуточного float32 rounding duration до сложения — используется остающийся ST0. Это различие instruction order само по себе НЕ доказывает различие результата с конкретным helper: уже разобранный1000f390 вычисляет duration в SSE float32, сохраняет float и делает FLD. Дополнительное округление caller здесь отсутствует, но штатный callee уже возвращает представимое float32 значение. Для подменённого callback, возвращающего более точный ST0, нельзя молча предполагать тот же результат. Primary/secondary deadlines и состояния не меняются. Plain RET, EAX не bool.

## 0x100402a0 — CFlashlight_InventorySlot_One

Всегда выбирает inventory chain с индексом 1.

Полное тело `[100402a0,100402a6)`: `MOV EAX,1; RET`. Receiver, память, input EAX и аргументы игнорируются; flags сохраняются. Это actual Flashlight slot180, не boolean CanDrop или CanDeploy.

Native consumer `100e2410` после `CALL [vtable+180]` на `100e241f` использует полный EAX в `[player+eax*4+2514]`. Уже разобранные WeaponBox `1011d350` / `1011e390` аналогично используют этот slot для отдельной цепочки box. Следовательно значение1 имеет доказанный смысл индекса, а не только truthiness. Сам getter не ищет и не вставляет предмет, не задаёт HUD position, не выдаёт оружие и не проверяет bounds.

## 0x100402c0 — weapon_flashlight_ExportFactoryThunk

Экспорт weapon_flashlight передаёт исходный кадр вызова фабрике CFlashlight без дополнительной логики.

Полное тело `[100402c0,100402c5)` — `JMP 1003f530`, пять байт / одна инструкция. PE export ordinal819 подтверждён оригинальными name/ordinal/function-RVA records. Cdecl argument и полный EAX, reuse/allocation branches и unsafe failures наследуются от фабрики. Expanded saved C не добавляет собственный allocation, Spawn, включение света или network effects.
