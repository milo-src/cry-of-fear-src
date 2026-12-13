# PASS277 — flashlight frame, melee, Spawn and Idle

Полностью прочитаны сохранённые C и все инструкции четырёх оригинальных тел: 1902 байта. Это статический разбор исходного hl.dll, не восстановленные компилируемые исходники и не проверка игры. Native identity: vptr101af2bc, slots158=1003f850,1a8=1003fd30,2c=1003ff10,1c4=10040210. Inherited descriptors называют W128 m_iSprintState, W140 m_iSuicideState, W1f4 m_iDefaultAmmo; игровую семантику battery нельзя выводить только из этого Spawn. W обозначает оружие; P=W+160; V=[object+4]; G=[10223188], G+0 — time, G+98 — string base. Все четыре метода thiscall ECX=W без явных stack arguments. Нет самостоятельного NULL-owner guard. Значения NaN ниже относятся к продолжающемуся исполнению при маскированных FP exceptions; flags/NaN payload и аппаратные исключения не подменяются C-сравнениями.

## 0x1003f850 — CFlashlight_ItemPostFrame

Обновляет jump/motion анимации фонаря, их состояния и таймеры, после чего всегда вызывает общий weapon frame. Это не реализация освещения: TurnOn/TurnOff напрямую здесь не вызываются.

Полный диапазон [1003f850,1003fc5b), 1035 байт. Entry сохраняет P в EDI, читает V.velocity.x20/y24 и вычисляет speed=f32(sqrt(f64(f32(f32(x*x)+f32(y*y))))). Квадраты и сумма SSE float32; ordered negative sum идёт в CRT1016be90, остальные включая NaN — SQRTSD, затем CVTSD2SS. Скорость сохраняется в local и НЕ пересчитывается после каждого callback. Расчёт выполняется даже при закрытом последующем guard. При W1f0!=0, W140!=0, W128==2 либо отсутствии strict ordered now>W1cc custom prepass пропускается; COMISS(now,deadline)/JBE отклоняет equality и unordered.

JustJumped100f5da0 вызывается на первоначальном P snapshot; существующий контракт читает BYTE P3aa. Затем W128 читается заново. При nonzero return и state0 записать state5 ДО virtual198(W,12,1,0). После callback взять fresh P.V.weaponanim21c, положить sequence на стек, затем current W.V.edict20c передать engine GetModelPtr10223070 одним аргументом. ADD ESP4 снимает только edict: sequence остаётся для cdecl1000f390(model,sequence). Это не второй аргумент GetModelPtr. Duration возвращается ST0 и здесь сразу округляется в f32 d. W1cc=f32(f64(d)*0.5+f64(fresh now)); double0.5 по101a1e48. Далее повторно прочитать G и записать W12c=f32(d+now2). При JustJumped nonzero и state!=0 обе jump ветки пропускаются. При zero return и state5 вызвать animation13, получить d тем же способом, W1cc=f32(d+now1), затем fresh now2, state0, W1d8=f32(d+now2). W12c при jump exit не меняется.

Следующий блок последовательный: entry speed ordered>0, fresh P.V.flags1a8&0x40000, W128 не5 и не1 → записать state1 ДО virtual198(W,4,1,0). Fresh sequence/model/duration, d=f32(ST0), W1cc=f32(d+now1), W12c=f32(d+fresh now2). Primary timer здесь получает полную duration, не половину. Flag сохраняется числом, не переименовывается по стандартному SDK. После jump exit тот же вызов может сразу войти в motion start; повторного primary guard нет.

Motion loop заново читает P в ECX/EDI и его V: flag0x40000, entry speed ordered>0, state!=5 и state==1, strict ordered now>W12c. Только тогда пересчитывает fresh XY speed тем же числовым путём. UCOMISS(speed,0); LAHF; TEST AH,44; JNP пропускает animation5 только при ordered zero. Nonzero и NaN разрешают animation5. После неё fresh model/sequence/duration, затем fresh G и fresh P в EDI, d=f32(ST0); W12c=f32(d+now). W1cc/W1d8/state не меняются. Пересчитанная скорость не заменяет entry local для stop test.

Stop block использует P snapshot из начала motion loop либо P, перечитанный после loop animation/duration. Свежий P.V.flags проверяется на0x40000. При установленном flag COMISS(0,entry speed)/JB подавляет stop для positive И unordered speed. Поэтому продолжение возможно при снятом flag либо ordered entry speed<=0. Далее strict ordered now>W12c, state!=5 и state==1; animation6, fresh sequence/model/duration d=f32; W1cc=f32(d+now1), затем fresh now2, state0, W1d8=f32(d+now2). W12c не переписывается. Все блоки последовательны, callback mutations/negative durations могут менять дальнейший путь; заменять их mutually exclusive switch нельзя.

Любой нормальный путь заканчивается direct CALL1011d560(W), затем восстанавливаются EDI/ESI/EBP и plain RET. EAX после base call не нормализуется в bool. Общий frame, scheduler, model duration и JustJumped являются существующими контрактами, не новым разбором этих helpers. Нет stamina/ammo/alive guards в собственном prepass и нет независимого доказательства частоты вызова.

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

## Проверки и ограничения

Каждый byte bounded ASM будет независимо сопоставлен с оригинальным PE; source C SHA, literals и semantic checkpoints сохранены в JSON. C не является исходниками; native исправляет его NaN paths, staging sequence/model ABI, raw float stores и Spawn loop flags. Реальные scheduling, renderer/RTX, освещение, ресурсы и target execution не проверяются. Existing TurnOn10040190/TurnOff10040110 не являются новыми primary и здесь не пересчитываются.

Bounded original-instruction fixtures: 517 cases /27 474 steps, 467/469 instructions of all four bodies. Two negative-sqrt CRT calls remain static-only; one Spawn literal==base case explicitly stops after a proven backedge. External callees are ABI-checked mocks, not executed originals. Full scope and numeric limitations: fixtures_frame.md.
