# PASS276 — CFaster: оставшиеся 16 методов

Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полностью прочитаны все 16 saved C и native тел в назначенном диапазоне: **2906 байт / 791 инструкция**. KillMonster1003cf70 уже REVIEW и остаётся support. `audit-faster.json` хранит полные native/C хеши, raw/ASM, таблицы и literals; PE mapping независимо сверяет каждый байт objdump. Между ce60 и cf60 расположены padding и 16-байтная jump table1003cf48, не дополнительные инструкции функции.

Обозначения: M — CFaster, V=[M+4], G=[10223188], S=[G+98]. Runtime globals1022680c/10/14 — соответственно health и два damage float; в PE raw backing отсутствует. Их значения в работающей игре не выводятся из дискового файла. Все внешние engine/helper эффекты ограничены существующими контрактами. Объекты не защищены от удаления/переназначения callback.

## 0x1003ca60 — CFaster::AlertSound

Запрашивает один из двух alert-звуков с изменяемым pitch.

[1003ca60,1003cab2), thiscall без аргументов, RET. RandomLong102230b0(0,9), pitch=low32(result+95); затем отдельный RandomLong(0,1) выбирает указатель102122ac[index]. EmitSound100fc9f0 получает (fresh V.edict,2,name,1.0f,0.8f,0,pitch). Второй RNG имеет ровно два аргумента: четыре уже лежащих ниже слова предназначены EmitSound, а не RandomLong. Первый callback может менять pev; pev читается только после второго RNG. Индекс не ограничивается дополнительно; диапазон — контракт RNG, а не local guard.

## 0x1003cac0 — CFaster::AttackSound

Запрашивает faster/faster_attack.wav с pitch из RandomLong(-5,5)+100.

[1003cac0,1003cb12), thiscall/no args, RET. Второй, сохраняемый в оригинале вызов RandomLong(0,0) индексирует одноэлементную таблицу102122a8. После него fresh V.edict, EmitSound(channel2,volume1,attenuation0.8,flags0,pitch). Этот RNG нельзя удалять как «бесполезный» при сохранении порядка случайных выборок. Отдельных проверок результата sound helper нет.

## 0x1003cb20 — CFaster::CheckRangeAttack1False

Всегда запрещает первую дальнюю атаку.

[1003cb20,1003cb25): XOR EAX,EAX; **RET8**, то есть два аргумента dot/distance по ABI, хотя saved C показывает void parameter list. ECX/аргументы не читаются. Полное EAX=0.

## 0x1003cb30 — CFaster::CheckRangeAttack2False

Всегда запрещает вторую дальнюю атаку.

[1003cb30,1003cb35): XOR EAX,EAX; **RET8**, две неиспользуемые DWORD ячейки. Это отдельное тело/slot, не повторный зачёт предыдущего entry.

## 0x1003cb40 — CFaster::Classify

Возвращает ненулевой raw override m_iClass, иначе значение7.

[1003cb40,1003cb51), thiscall/no args, RET. Читает DWORD M350 в ECX; EAX=7, CMOVNE заменяет EAX на raw поле при любом ненулевом значении, включая отрицательные/неизвестные enum. Никакой нормализации или проверки диапазона нет.

## 0x1003cb60 — CFaster::DeathSound

Запрашивает faster/faster_death.wav с pitch RandomLong(0,9)+95.

[1003cb60,1003cbb2), thiscall/no args, RET. Второй RandomLong(0,0) индексирует102122b4; затем EmitSound(fresh V.edict,channel2,name,1,0.8,0,pitch). Порядок и staged arguments такой же, как AlertSound; ресурсы и изменения общего sound helper не подменяются прямым engine вызовом.

## 0x1003cbc0 — CFaster::HandleAnimationEvent

Обрабатывает три ближних удара, импульс и ударные звуки; остальные event ID передаёт базовому обработчику.

[1003cbc0,1003ce55), thiscall(M,event*), RET4. Читает event.ID один раз; NULL не проверяет. IDs1/2 вызывают10087950(M,55.0f,CVTTSS2SI(float10226810),4,0,0), ID3 использует10226814. Helper имеет **пять** DWORD stack arguments и RET20, возвращает hit private, а не boolean нанесённого damage. Числа damage обрезаются CVTTSS2SI; при masked invalid NaN/overflow дают INT_MIN. Положительность/конечность здесь не проверяется. Прочие IDs вызывают base100bf310(M,event) и сразу завершают метод без собственного RNG/sound.

Ненулевой hit T: если low byte T.pev.flags(+1a8)&28h, изменяет punchangle и velocity. Event1: punch.z(+70)=-18, punch.x(+68)=5, velocity -=100*G.v_right(+40/44/48). Event2: punch.z=+18, punch.x=5, velocity +=100*v_right. Event3: только punch.x=5 и velocity -=100*G.v_forward(+28/2c/30); прежний punch.z сохраняется. Между отдельными punch writes pev перечитывается; до velocity загружаются свежие G и T.pev. Каждый MULSS и ADDSS/SUBSS округляет float32, XY сохраняются MOVQ, Z отдельным store. Этот код не вычисляет basis сам: использует globals после trace/damage helper и его callbacks. Не следует заменить G на заново вычисленные angles.

При hit вызывает T.virtual+50 Classify. Если первый ответ0 — wall sound. Иначе вызывает Classify **второй раз**; только второй ответ1 выбирает wall sound, остальные — flesh sound. Даже второй ответ0 после первого ненулевого попадает в flesh ветку. Flesh: pitch=RandomLong(-5,5)+100, index=RandomLong(0,3), table102122bc four faster_hit1..4. Wall: pitch=RandomLong(-5,5)+60, index=RandomLong(0,1), table102122d0 switchblade_hitwall1/2. Hit==NULL: pitch=RandomLong(-5,5)+100, index=RandomLong(0,0), table102122cc faster_miss. Gate flags28h влияет только на punch/velocity, не на последующую Classify/sound ветку.

Все три sound ветви сходятся в EmitSound(fresh M.pev.edict,channel1,name,1,0.8,0,pitch). Затем RandomLong(0,1), и **любой ненулевой** ответ вызывает own AttackSound1003cac0. Hit/miss не влияет на этот последний gate. После emit argument cleanup объединена с двумя RNG arguments (24h). Индексы таблиц, object lifetime, engine collision и успешность урона дополнительно не проверяются.

## 0x1003ce60 — CFaster::HeadHitSound

Выбирает один из четырёх headhit-звуков и отправляет его по channel3.

[1003ce60,1003cf46), thiscall/no args, RET. RandomLong(0,3), unsigned index>3 выходит без второго RNG/sound; отрицательные DWORD также исключены. Jump table1003cf48 содержит ce80/ceaf/cedb/cf07. Cases0..3 каждый вызывают RandomLong(0,10), прибавляют95 и выбирают literal faster/faster_headhit1..4.wav. Затем fresh V.edict, EmitSound(channel3,volume1,atten0.8,flags0,pitch). Математические вероятности/распределение RNG этим телом не доказываются.

## 0x1003cf60 — CFaster::IgnoreConditions

Расширяет возвращённую базовую маску игнорирования условий битами300h.

[1003cf60,1003cf6b), thiscall/no args, RET. Прямой вызов уже REVIEW100bf880(M), затем полный EAX |=300h. Это **не ObjectCaps**. Base вычисляет hunger/cinematic ignore mask; его callback и EAX сохраняются по существующему контракту. Здесь нет локальных writes или boolean reduction.

## 0x1003cf90 — CFaster::Killed

На первом входе учитывает убийство, фиксирует memory/condition/death state и уведомляет owner; повторный вход пропускает эти эффекты. Отдельная gib-ветвь в данном бинарнике блокируется helper, который всегда возвращает0.

[1003cf90,1003d0f2), thiscall(M,attacker entvars*,gibPolicy), RET8. Проверяет BYTE M2ec&80h. При уже установленном бите вызывает1008ac70(M,gibPolicy); его полный native XOR EAX,EAX;RET4 означает0 при любых параметрах. В теле есть conditional вызов10087940(M) при nonzero, но original1008ac70 до него не допускает; сам10087940 имеет RET0/no-op. Эти support entries не получают новый REVIEW.

Первый вход: attacker pointer не проверен на NULL. Берёт attacker.edict(+20c), приNULL вызывает PEntityOfEntOffset1022305c(0); nonNULL edict→private+7c, затем при private!=NULL virtual+d0. Ненулевой ответ: свежий DWORD M200&04000000h выбирает increment killer+670, иначе killer+674. INC с DWORD wrap. Затем100befc0(M,S+fresh own classname,killer), RET8; его первый argument в existing helper фактически не используется. Award helper сам проверяет survival globals. Memory80 ещё не выставлен во время IsPlayer/award, поэтому они не защищены от повторного входа этим битом.

Затем M2ec |=80h, EmitSound(own edict,1,`common/null.wav`,1,0.8,0,100); после sound fresh V, M180|=100h и M228=8. Из этого V берёт owner edict(+19c); приNULL опять PEntityOfEntOffset(0); valid private получает virtual+54(fresh M.pev), callee RET4. Это уведомление owner, не произвольный target dispatch.

После owner callback1008ac70(M,gibPolicy); для оригинального helper0. Fresh V.flags lowbyte&20h: очищает M7c Touch **до** virtual+144 и после него перечитывает V. Далее COMISS(-99,health): только ordered health<-99 пишет health=0; -99, большие значения и unordered NaN сохраняются при продолжающемся FP execution. В конце M228=8 ещё раз. При повторном входе и original false-gib эта late health/state ветвь не выполняется. Нет собственного вызова KillMonster1003cf70, DeathSound или base Killed в этом теле. Общий helper1003cf70 отдельно вызывает removal10119900(M) и не равен данному Killed.

## 0x1003d100 — CFaster::PainSound

Иногда запрашивает faster/faster_pain.wav, сохраняя исходный порядок RNG.

[1003d100,1003d163), thiscall/no args, RET. Сначала RandomLong(0,9)+95 вычисляет pitch **даже если звук будет пропущен**. Затем RandomLong(0,5), signed result>=2 завершает метод. Иначе RandomLong(0,0) индексирует102122b8 и EmitSound(fresh V.edict,2,name,1,0.8,0,pitch). Signed negative искусственный ответ проходит gate; дополнительного ограничения нет. При корректном диапазоне звучат0/1, но равномерность генератора не доказана.

## 0x1003d170 — CFaster::Precache

Запрашивает модель и полный набор Faster-звуков, включая повторную загрузку death-звука.

[1003d170,1003d27c), thiscall/no args, RET. Ненулевой V.model(+b8) выбирает S+handle, нулевой — literal `models/faster.mdl`101af04c. Вызов10116990, затем независимо от результата21 вызов10116a30: hit1..4; miss; attack; death; alert1/2; death **второй раз**; pain; switchblade_hitwall1/2; headhit1..4; special; step; suicide; metalfall. Точная последовательность: 4+3+2+2+2+8 = **21** sound calls. Массива loops используют текущие pointers при каждой итерации, не snapshot всего набора; таблицы/strings pinned в JSON.

10116990 проверяет внешний файл; failure не вызывает fallback, не прекращает sound precache. 10116a30 — существующий tail engine PrecacheSound. Индексы/ошибки нигде не сохраняются и не проверяются. Пользовательские sounds/model resource contents и реальный playback не установлены этими запросами.

## 0x1003d280 — CFaster::SetYawSpeed

Читает cof_monsterhumanyawspeed, обрезает значение до signed integer и записывает его обратно как float yaw_speed.

[1003d280,1003d2b4), thiscall/no args, RET. Engine CVarGetFloat1022302c(`cof_monsterhumanyawspeed`101aaf1c)→ST0→FSTP float32→CVTTSS2SI→CVTDQ2PS→fresh V.yaw_speed(+b0). Это не прямая запись исходного float. Отрицательные значения сохраняются после truncation; при masked invalid NaN/overflow становятся INT_MIN, затем float(-2147483648). Ни clamp, ни fallback, ни проверки режима движения нет.

## 0x1003d2c0 — CFaster::Spawn

Задаёт модель, размеры по cvar, начальные monster-поля и запускает виртуальную MonsterInit.

[1003d2c0,1003d40b), thiscall/no args, RET; native сохраняет EBX и выравнивает stack16. Сначала virtual+30 Precache; после callback fresh V.model выбирает custom S+handle либо faster.mdl, затем SetModel10222f50(current edict,name). CVarGetFloat(`cof_monsterhumanscale`101aaf80), ST0 округляется float32 и CVTTSS2SI даёт k. Bounds via1011a030(fresh V,mins,maxs): min=(float32(NEG32(k)),same,0), max=(float32(k),same,72). Для INT_MIN NEG32 сохраняет INT_MIN, а не положительное2147483648; проверок finite/sign нет. Scale здесь half-width, не uniform model scale.

После bounds fresh V.solid10c=3, отдельный fresh V.movetype108=4, M31c=247. Только ordered health164==±0 заменяется runtime float1022680c; NaN/ненулевые значения сохраняются. После замены перечитывает V. View_ofs178=(0,0,28), M208=.5, M224=0, M304=340h. Последним fresh virtual+13c(M) MonsterInit; его effects могут изменить эти значения. Нет оснований объявлять их окончательным runtime состоянием. Возвращаемый EAX MonsterInit не является отдельным подтверждённым spawn-success контрактом.

## 0x1003d410 — CFaster::TakeDamage

Для ровно damageBits==2 добавляет направленный импульс и уменьшает передаваемый damage до30%; затем выполняет death-wait callback gate и передаёт обработку базовому monster damage.

[1003d410,1003d5fb), thiscall(M,inflictor V*,attacker V*,damage float,bits), RET16; полный EAX base1008bc50 сохраняется, несмотря на void в C. Условие — **равенство2**, не bits&2. В этой ветке inflictor не проверяется наNULL. Delta = own origin - float32((inflictor.absmax+absmin)*0.5) по каждой оси. Длина: float32(y²+x²+z²) в таком порядке→double sqrt→float32. Ordered negative sum использует CRT1016be90, иначе SQRTSD (включая unordered NaN); полное CRT здесь не восстановлено. Ordered zero length даёт направление(0,0,1), всё остальное, в том числе NaN, проходит reciprocal/MULSS.

10087da0(M,исходный damage) возвращает ST0 force; stored float32, fresh V.velocity +=direction*force в MULSS/ADDSS. Direction сохранён до callback, V читается после. Исходный damage перечитывается из caller stack после force и умножается **в double на literal0.3**101a1378, затем округляется float32. Не заменять на float32 MULSS0.3. Для остальных bits damage просто загружается без этого импульса/scaling.

Вычисленный damage сохраняется локально перед M.virtual+bc IsAlive. При nonzero и свежем BYTE M1fc==0 вызывает fresh virtual+238. Затем читает исходные inflictor/attacker/bits из caller stack заново и делегирует1008bc50(M,inflictor,attacker,локально сохранённый damage,bits). Callback может изменить аргументы и waiting byte; calculated damage не пересчитывается после IsAlive. Базовый damage имеет свои masks, extra impulse, HP/death/schedule ветви — это существующая зависимость, не заменяется этим кратким derived wrapper. Последовательность может содержать дополнительные base callbacks, не только перечисленные здесь.

## 0x1003d600 — CFaster::TraceAttack

Для hitgroup1/8 запрашивает sparks и headhit-звук, подавляет исходный damage и затем всегда вызывает базовый TraceAttack; headgroup1 проходит этот эффект дважды.

[1003d600,1003d688), thiscall(M,first V*,damage,direction Vector12,trace*,bits), **RET28**. Trace pointer сохраняется в ESI, hitgroup DWORD trace+34 читается один раз. Hitgroup1: UTIL_Sparks1011a290(trace+14), HeadHitSound1003ce60(M), затем без нового hitgroup test fallthrough в общий1/8 блок. Этот блок записывает +0 float в caller damage slot[EBP+c] **перед** вторым/единственным Sparks, затем вызывает HeadHitSound. Hitgroup8 пропускает первый блок. Остальные группы собственные effects/damage rewrite пропускают.

Таким образом1 вызывает два sparks и два независимых sound-selection RNG,8 — один; mutation hitgroup первым callback не отменяет fallthrough. Pointer trace сохранён, но компоненты endPos читаются существующим sparks helper по живому указателю между его engine calls. После effects base1008c4d0(M,first,текущий caller damage,текущие три direction DWORD,сохранённый trace,bits), RET28. Damage читается заново после sparks/sound, поэтому callback с доступом к caller slot теоретически может изменить уже записанный0; локальной защиты нет. Последующие base bleed/hitgroup scaling/gore/AddMultiDamage остаются активны даже при0. Нельзя описывать это как полный early-return иммунитет.

## Привязка класса и границы восстановления

RTTI/vtable audit root: CFaster непосредственно CBaseMonster; vptr101aee08,145 slots, конец101af04c; parent101a4a3c. Own slots: 2c→1003d2c0,30→1003d170,50→1003cb40,60→1003d600,64→1003d410,6c→1003cf90,11c→1003cbc0,170→1003cb20,174→1003cb30,1c0→1003d280,1dc→1003cf60,22c→1003cb60,230→1003ca60,238→1003d100. Save38→100c1ec0, Restore3c→100c19a0 совпадают с parent. AttackSound1003cac0, HeadHitSound1003ce60 и уже reviewed KillMonster1003cf70 — невиртуальные helpers.


Собственные scheduler-selection, StartTask/RunTask, Save/Restore в назначенном span отсутствуют; наследование/own slots закрепляются отдельным RTTI/vtable audit PASS276, а не выводятся из соседства функций. Существующие reviewed helpers перечислены в JSON dependencies с hash соответствующей catalog card. Полное runtime equivalence, оригинальные имена локальных переменных, resource contents, RNG distribution и FP exception environment не заявляются. Игра и ресурсы не изменялись.
