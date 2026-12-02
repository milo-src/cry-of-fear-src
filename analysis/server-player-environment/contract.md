# Player environment: water, timed damage, Geiger and train HUD (pass179)

Статический разбор исходного server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Семь полных primary тел, пять support тел и два ограниченных участка PreThink. Игра не запускалась, перенос отсутствует. Имена функций предложены по поведению; имена полей ниже подтверждены native save descriptors там, где явно указано. Исторические REVIEW не заменяются. Совпадение runtime с оригиналом и полнота всего PreThink не заявлены.

Обозначения: P=this, V=DWORD[P+4], G=DWORD[10223188], now=float[G]. Адреса и смещения hex. Native player vptr101a4da8: +64→100f6030 TakeDamage, +68→100f64f0 TakeHealth, +bc→10013560 IsAlive, +100→1000d5f0 EyePosition, +258→100f6ca0 UpdateClientData. Короткие IsAlive/EyePosition/TakeHealth support тела проверены; полная семантика TakeDamage остаётся в прежнем health-разборе. Вызов виртуальной функции здесь не гарантирует фактическую потерю/прибавку HP.

Порядок в ограниченном участке PreThink: 100e5000 → WaterMove100f9370 → rules+14/bit2 P2500 → player virtual258 UpdateClientData → CheckTimeBasedDamage100dce80 → UpdateGeiger100dce60 →100dca10. Это порядок только данного участка, не всех ветвей большого PreThink. Следовательно, HUD callback предшествует периодическому урону, а WaterMove может заново ставить DROWNRECOVER до обработки его счётчика.

Native descriptors: V68 punchangle, V74 v_angle, V108 movetype, V164 health, V16c weapons, V188 impulse, V1a8 flags, V1c4 waterlevel, V1c8 watertype, V1e4 dmg, V1e8 dmgtime, V1fc speed, V200 air_finished, V204 pain_finished; P30c m_bitsDamageType, P310 byte[8] m_rgbTimeBasedDamage, P249c m_tbdPrev, P24c0 m_idrowndmg, P24c4 m_idrownrestored, P21dc m_fUnderwaterBreatheTime, P21e0 m_bWasDrowning, P24d4 m_iTrain. P24a0/P24a4/P24a8 — соответственно float range, float next-update, DWORD cached byte по операциям; имён native descriptors для них здесь нет. P22d0 — счётчик расходуемого противоядия по ветви, полное происхождение/производители отдельно.

## 0x100f9370 — CBasePlayer_WaterMove_DrownRecoveryAndEnvironment

Обрабатывает запас воздуха, нарастающий урон от удушья, восстановление после него, подводный звук/пузырьки, лаву/слизь и FL_INWATER. Thiscall без stack args, plain RET; EAX не является осмысленным результатом.

Входные guards: V.movetype==8 немедленно выходит; COMISS(0,health)/JA выходит только при ordered health<0. Нулевой HP и unordered сравнение этот guard пропускают; это не универсальный IsAlive. Условия водной ветви: waterlevel==3 и signed watertype>−17. Иначе air_finished=now+12.0f, затем fresh V.dmg=2.0f. Если signed P24c0>P24c4, сбрасывает бит4000, ставит80000 и byte P314=0. Повторный кадр над водой снова обнуляет recovery counter, пока долг остаётся; это не одноразовая инициализация при всплытии.

В полном погружении сначала очищает damage bit80000 и byte314. Если now<=air_finished либо unordered, очищает также4000; иначе только при ordered now>pain_finished увеличивает V.dmg на1.0f, ограничивает сверху5.0f (NaN не зажимает). Вызывает virtual64(worldEntvars,worldEntvars,dmg,4000): два отдельных вызова100f9010(0), две отдельные caller cleanup4, затем four-DWORD member call. После callback перечитывает G/V, пишет pain_finished=now+1.0f, byteP21e0=1 и P24c0=CVTTSS2SI(float(int32(P24c0))+fresh V.dmg). Это накопление запрошенного dmg после callback, без использования возвращённого TakeDamage результата; не прибавление фактически потерянного HP. Дробная часть отбрасывается к нулю, не округляется. SSE exceptional conversion зависит от FP exception masks; при обычном masked режиме выдаёт integer-indefinite.

Далее fresh V: waterlevel==0 или signed watertype<=−17 → очистить flags bit10, если установлен, и выйти. Это FL_INWATER. При waterlevel>=3, virtualbc EAX!=0 и ordered now>P21dc: MakeVectors(punchangle+v_angle), захватить right(G34..3c)*10 и forward(G28..30)*10 до EyePosition callback; virtual100(&local) возвращает указатель EAX, concrete player target даёт V.view_ofs+V.origin и RET4. bubbleMin=(eye+forward10)−right10, bubbleMax=bubbleMin+(0,0,32), затем10117cb0(min,max,5). После пузырьков RandomLong(−5,5) и100fc9f0(V.edict,4,"player/vocal/water_breathe.wav",1.0f,0.8f,0,100+random). P21dc=fresh now+4.0f через MOVSS, не int conversion вопреки Ghidra cast. Sound wrapper может дополнительно ослаблять громкость: локальный callsite задаёт1, но это не гарантия итоговой громкости. Никакого случайного выбора между несколькими vocal files в этом теле нет.

Lava watertype−5: только ordered now>V.dmgtime → virtual64(world,world,float(int32(waterlevel*10)),8). Локального dmgtime=now+... в lava ветви нет. Slime watertype−4: без предварительного сравнения времени записывает dmgtime=now+1, потом вызывает virtual64(world,world,float(int32(waterlevel<<2)),100000). Не добавлять сюда отсутствующий cooldown «по SDK». В конце, если fresh flags bit10 ещё не установлен, поставить его и fresh V.dmgtime=0; это происходит после damage callback и может перезаписать таймер slime при входе. Прочие жидкие contents проходят к этому же флагу без damage call. Операции integer multiply/shift — 32-битные, их результат затем преобразуется в float.

Все таймерные проверки water используют COMISS/JA либо JBE: unordered прекращает damage/bubble action; отличие входного health guard описано выше. Callback side effects/lifetime не защищены: код многократно перечитывает V/G. Имена CONTENTS/FL/DMG сопоставлены с SDK константами, реальные численные маски подтверждены инструкциями.

## 0x100dce80 — CBasePlayer_CheckTimeBasedDamage_EightCounters

Обрабатывает восемь типов damage с общим интервалом2 секунды, poison damage, возврат drowning damage и расходование противоядия. Thiscall без args, plain RET; локальные guards не проверяют alive, suit или waterlevel.

Если P30c&ffffc000==0, возврат. Иначе float32 delta=now−P249c, затем ANDPS abs-mask7fffffff и COMISS(2,abs(delta))/JA: возвращается только при ordered abs(delta)<2. Обратный ход времени на2 и более тоже вызывает тик; unordered проходит, а не блокируется как в красивом C условии `2<=fabs(delta)`. При выполнении пишет P249c=now float через MOVSS; не integer cast. Цикл ровно i=0..7, bit=8000<<i; чтение P30c заново на каждой итерации позволяет изменениям callback влиять на следующие биты. Маска входа включает4000 и старшие биты за пределами цикла; они сами здесь не снимаются и могут лишь продвигать общий timestamp.

Switch по индексу: i0/1/3/5/6/7 — только duration2, без собственного HP callback; i2(20000, POISON) — virtual64(V,V,2.0f,0), затем duration5; i4(80000,DROWNRECOVER) — при signed P24c0>P24c4 amount=min_signed(int32(P24c0−P24c4),10), virtual68(float(amount),0), после вызова fresh P24c4+=amount, независимо от heal result, duration4. Difference/ADD имеют машинную32-битную семантику; не подменять saturating arithmetic. Остальные именованные bits: PARALYZE8000, NERVEGAS10000, RADIATION40000, ACID100000, SLOWBURN200000, SLOWFREEZE400000. Название типа не означает дополнительный эффект в этом теле.

Effect вызывается ДО обработки byte counter P310+i. При counter==0 только устанавливает duration, не уменьшает и не очищает bit в этом тике. Иначе для i1/counter<2 либо i2/counter<5: если DWORDP22d0!=0, обнулить counter, уменьшить P22d0 на1, перечитать byte; отрицательное значение счётчика также проходит !=0. Затем nonzero byte уменьшается на1; если остаток ненулевой — оставить bit, иначе byte=0 и очистить соответствующий P30c bit. Таким образом poison уже успевает запросить damage даже в тике, когда противоядие очищает его флаг. Нулевой byte повторно запускает duration, а не снимает состояние. При независимом вызове стартовый poison counter0 даёт damage на первом тике и на пяти последующих до clear; эффект callback может изменить это. Recovery counter WaterMove может обнулять каждый кадр до исчерпания долга — не вычислять продолжительность лечения только по duration4.

## 0x100dce60 — CBasePlayer_UpdateGeiger_SuitGateAndByteDelta

Обёртка suit-bit gate и вынесенное тело100f8630..100f86d0 синхронизируют Geiger byte. Это одна карточка с двумя native диапазонами, не две функции для статистики. Thiscall без stack args.

DWORD V.weapons interpreted signed>=0 →RET; установленный bit31 переводит через JL в хвост. Если ordered P24a4>now —выход; unordered пропускает обновление. Deadline записывается как float32(double(now)+0.25), именно ADDSD после расширения, затем CVTPD2PS. Значение: q=uint8(CVTTSS2SI(float32(P24a0*0.25f))). Не saturate/clamp: например1024→256→byte0. Сравнение q с полным DWORD P24a8; при различии сохранить q ДО MessageBegin(MSG_ONE=1,id=[10226528],origin=NULL,recipient=V.edict), WriteByte(q), MessageEnd. Native message registry связывает global с Geiger и размером1; регистрации/проверки id!=0 тут нет.

После любого разрешённого таймером обновления, включая неизменённый byte, RandomLong(0,3); только return0 сбрасывает range P24a0=1000.0f. Это сброс ПОСЛЕ отправки, не отправка1000/4 немедленно. P24a8 после Precache178 равен integer1000, P24a0=float1000: при достижении timer первая проверка q250 отличается. Назначение всех producers range и клиентское звуковое проигрывание не устанавливаются одним серверным sender.

## 0x100f9010 — EntOffsetToEntvars_NullSafeEngineAdapter

Один cdecl DWORD arg — offset edict в понимании engine PEntityOfEntOffset, не индекс и не CBaseEntity pointer. Вызывает [1022305c](arg); NULL→EAX0, иначе EAX=edict+80h. Plain RET, caller снимает4.

WaterMove вызывает adapter дважды с0 для world entvars. Декомпил ошибочно включает уже лежащие на стеке damage/flags в аргументы этого helper; native PUSH/CALL/ADD ESP4 доказывают один аргумент. Адреса adapter return передаются virtual64 как inflictor и attacker без дополнительной проверки NULL.

## 0x10117cb0 — UTIL_Bubbles_WaterHeightAndTempEntityMessage

cdecl(minXYZ by value,maxXYZ by value,count int32), семь DWORD args, plain RET. Рассчитывает center=(max+min)*0.5f, height=WaterLevel1011aa30(&center,center.z,center.z+1024.0f)−min.z. Helper возвращает float через ST0, caller FSTP float32. Центр и bbox не нормализуются, count не ограничивается локально.

Отправка строго в таком порядке: MessageBegin(MSG_PAS=5,SVC_TEMPENTITY=23,&center,NULL), BYTE113(TE_BUBBLES), COORD min.x/y/z, COORD max.x/y/z, COORD height, SHORT sign-extended WORD[10231f1c] (sprite index global), BYTE count, COORD8.0f(speed), MessageEnd. Последнее поле — WriteCoord, не WriteByte и не raw float32 network serialization; конкретное кодирование/сужение полей делает engine callback. PAS, не PVS. Глобальный sprite index не является immediate resource ID; его producer в этот пакет не входит.

## 0x1011aa30 — UTIL_WaterLevel_PointContentsBisection

cdecl(const vector* xy,float minZ,float maxZ), возвращает float через x87 ST0 (FLD), plain RET. Копирует только x/y входного vector; исходный z игнорируется. PointContents через10119780→engine[10222ffc] сравнивается строго с−3(CONTENTS_WATER), не с диапазоном жидкостей.

Если нижняя точка не WATER, возвращает minZ. Если верхняя WATER, возвращает maxZ. Иначе lower=minZ,upper=maxZ,probeZ initially maxZ; float32 span=upper−lower. Пока ordered span>1: midpoint=float32(double(span)*0.5+double(lower)), probeZ=midpoint, PointContents; WATER→lower=probeZ, иначе upper=probeZ; пересчитать float32 span. Возврат последней probeZ, не гарантированно нижней водной границы. Если span<=1 или unordered уже до цикла, возвращается upper/maxZ. Отрицательный диапазон не переставляет endpoints. NaN останавливает цикл через JBE; infinity/округление без изменения midpoint не имеют iteration cap, так что завершение для произвольных невалидных чисел не доказано. Обычный bubble caller использует span1024, но helper сам не валидирует аргументы.

## 0x100f6a40 — TrainSpeed_HudCategory_Int32Ratio

cdecl(int32 speed,int32 maxSpeed), возвращает ПОЛНЫЙ EAX категории1..5, а не только AL как у Ghidra char. speed<0→5, speed==0→1. При speed>0 вычисляет q=float32(float32(speed)/float32(maxSpeed)), затем расширяет q в double для порогов binary64 0.33 и0.66.

Если ordered q<0.33 →2; иначе COMISD(0.66,q), SETBE AL после XOR EAX,EAX, ADD EAX,3 →3 при ordered q<0.66, иначе4 (unordered также4). Нет clamp и guards maxSpeed<=0: положительная скорость с отрицательным знаменателем даёт2, с нулевым —4 при masked FP divide-by-zero. Ровно33/100 и66/100 сначала округляются в float32, поэтому границу нельзя заменять integer percentage arithmetic. Native caller PreThink100f0440: speed CVTTSS2SI(Vtrain.speed), maxSpeed=Vtrain.impulse; результат ORc0 и сохранить P24d4. Полная train activation/movement логика этим helper не закрывается.

# Evidence, replay and remaining work

`capture.py` читает DLL, проверяет SHA256 и выгружает objdump диапазны с побайтовой сверкой. `verify.py` независимо отображает PE, сверяет каждый ASM byte row и native fields/constants/table/slots, контролирует ветви и ключевые инструкции ABI/protocol. Данные не получены запуском DLL. `write_notes.py` создаёт семь REVIEW-кандидатов; интеграция отдельным pass179 сохраняет все прежние карточки. Проверка не доказывает runtime equivalence и не заменяет семантический разбор.

Открыто: оставшиеся ветви PreThink/Spawn/PostThink, range producers и полный жизненный цикл P22d0, bubble sprite precache producer, конкретные вызовы/эффекты TakeDamage callbacks в разных game modes, engine/client delivery и поведение в настоящем игровом процессе. Связанные функции не считаются разобранными автоматически из-за наличия callsite. Файлы игры/ресурсы и прежние исторические notes не меняются.
