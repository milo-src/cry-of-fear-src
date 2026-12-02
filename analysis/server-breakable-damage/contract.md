# Разрушаемые объекты — урон, звук, разрушение и возрождение

Pass64. Статический разбор10 новых адресов оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.24 C /26 ASM; дополнительные133 байта100ac336..100ac3ba восстановлены по native switch, потому что Ghidra исключил их из тела DamageSound. [Доказательства](evidence.json), [карточки](notes.json), [проверка](verify.py). Это не перенос кода и не runtime проверка.

E — текущий private object, V=`[E+4]`, O — другой объект, I/A — entvars inflictor/attacker. Смещения hex; f32 — отдельное округление binary32. G=`[10223188]`; S=`[G+98]`. D — общий runtime vector10222f28/2c/30, используемый направленным разлётом. Никакой неизменяемости D не предполагается.

Связи: [фабрики/Move/Precache](../server-pushable-foundation/contract.md), [KeyValue/Spawn/Save](../server-pushable-lifecycle/contract.md), [targets](../server-targets/contract.md), [базовые vtable методы](../server-entity-defaults/contract.md), [scheduler](../server-queue-b/contract-parent.md). CBreakable vtable101cb060: +60 TraceAttack100adf00, +64 TakeDamage100adbf0; CPushable101cb3ec наследует +60, но +64→100ade60. У обоих +8→1000e1f0→virtual4 (10017110), +fc Center→1000d4a0. Относительные задержки нельзя везде заменить на globalTime+delay: scheduler учитывает movetype/parent state.

Таблицы подтверждают E.dc=m_flDelay, E.104=m_iRespawnTime, E.108=m_iInitialHealth, E.10c=m_iInitialRenderAmt, E.110=m_iInitialRenderMode, E.118=m_iszWhenHit и callbacks E.78/7c/80. У V.118 другое значение — effects. Не смешивать private и entvars offsets.

После пакета открыт downstream ExplosionCreate100aa9a0 и конкретные env_explosion lifecycle/effects, другие writers D/косвенные вызовы, engine message rendering/physics и проверка ресурсов. Support функции не получают новый REVIEW. Возрождение здесь не названо исправленным или визуально проверенным.

## 0x100ac080 — CBreakable_BreakTouch

Разрушение от столкновения игрока или давления сверху;348 байт, thiscall(other*), RET4. Сначала сохраняет O.V до вызова O.virtual+d0 IsPlayer; NULL other не проверяется. Неигрок либо IsBreakable100acb80==0 (material7) немедленно возвращают.

При свежем V.spawnflags&2 вычисляет полную скорость из снимка O.V: float-квадраты, сумма `(x²+y²)+z²` с float округлениями, double sqrt (CRT fallback только для ordered отрицательной суммы), затем округляет длину во float. Dmg=`f32(double(floatLength)*double0.01)`, то есть коэффициент0.01 применяется в double, а не float multiply. Если Dmg ordered>=свежего V.health, обнуляет E.touch и вызывает E.virtual64(I=O.V,A=O.V,Dmg,type1). После возврата без проверки результата/удаления вызывает O.virtual64(I=свежий E.V,A=тот же V,damage=f32(Dmg*float0.25),type4). Исходный Dmg хранится в stack local и переживает callback. Ghidra значение1.4013e-45 для ответного damage — ошибка восстановления stack, native использует сохранённый Dmg.

После impact-ветки, даже если она уже вызвала Die через TakeDamage, проверяется spawnflags&4 текущего V. Для давления достаточно ordered O.V.absmin.z >= f32(V.maxs.z−float2). Сравнение использует именно local maxs.z, не absmax.z и не maxs+origin; дополнительной проверки groundentity/ONGROUND нет. Если условие выполнено, вызывает DamageSound100ac290, читает свежий E.m_flDelay, назначает think=Die100ac440 и touch=NULL. Только ordered delay==0 заменяется float0.1 и сохраняется в E.dc; NaN/отрицательные значения сохраняются. Затем virtual8(delay). При NaN в сравнении высоты давление не запускается. Не добавлять ранний return после удара, иначе исчезнет эта вторая ветка оригинала.

## 0x100ac1e0 — CBreakable_BreakUse

Прямой запуск разрушения с восстановлением yaw и направлением из MakeVectors;95 байт, thiscall(activator,caller,useType,float value), RET16.

Если E.respawnTime!=0 и useType==1 (USE_ON), возвращает без действий. Иначе IsBreakable100acb80 должен вернуть неноль. Activator, caller и value не используются. Копирует E.m_angle в V.angles.y, вызывает10119320(&свежий V.angles) → engine MakeVectors, после callback копирует свежий G.v_forward(+28/2c/30) в D и прямо вызывает Die100ac440. Нет сравнения health, takedamage или текущей видимости; это не toggle собственного состояния.

## 0x100ac290 — CBreakable_DamageSound

Выбирает звук удара по материалу, pitch и volume; полное native тело384 байта100ac290..100ac40f. Сохранённая C-декомпиляция не восстановила switch: её формальная граница пропустила133 байта реальных ветвей, которые добавлены отдельным проверяемым ASM диапазоном.

Материал E.ec сохраняется до первого RNG. Сначала RandomLong(0,2): при0 ещё RandomLong(0,34) и pitch=result+95, при любом ненуле pitch100. Затем RandomFloat(float0.75,float1) с FSTP32 сохраняет volume. Эти вызовы происходят даже для бесшумного материала5. Для material6 дополнительно RandomLong(0,1):0 выбирает стеклянный набор, любой неноль — металлическую ветку.

Raw switch100ac410: material0/7 и material6 при выборе0 → glass1/2/3.wav, count3;1→wood1/2/3,count3;3→flesh1/2/3/5/6/7,count6;4/8→concrete1/2/3,count3;5→return. У всех префикс debris/. Material2 и material6 при ненулевом дополнительном выборе записывают массив metal1.wav, metal3.wav, metal2.wav, но задают count2. Поэтому при обычном контракте RandomLong доступны только metal1 и metal3: третий записанный элемент не входит в диапазон выбора.

Затем RandomLong(0,count−1); после callback выбирается stack sound pointer, считывается свежий E.V.edict и100fc9f0 получает channel2,volume,attenuation float0.8,flags0,pitch. Native stack заранее размещает звуковые аргументы до RNG; это не вызов RandomLong с шестью аргументами, как показывает дефектный Ghidra C.

Для unsigned material>8, включая отрицательные, default100ac3bb загружает EAX из raw DWORD сохранённого volume и проверяет integer bits на0. При bit pattern0 возвращает; иначе использует эти bits как count, декрементирует и вызывает RandomLong, хотя sound array не инициализирован. Это небезопасная ветка оригинала, а не корректный silent default. Material9 допускается KeyValue из предыдущего пакета. Не заменять здесь native поведение предположениями о допустимости enum и не трактовать integer count как float.

## 0x100adbf0 — CBreakable_TakeDamage

Модифицирует damage по типу, записывает направление разлёта, уменьшает health и выбирает звук либо Die;622 байта, thiscall(I*,A*,float damage,int bits), RET16. Возвращает1 при ветке выживания,0 при разрушении или material7; это не просто «урон принят».

До IsBreakable вычисляет вектор от центра объекта к I.origin: по каждой компоненте `r=f32(I.origin−f32(f32(V.size*float0.5)+V.absmin))`. I/A не защищены от NULL. Если I==A, у A.flags есть8 (FL_CLIENT), у текущего V.spawnflags есть0x100 и младший byte damage bits имеет знак (bit0x80/DMG_CLUB), исходный damage заменяется текущим V.health. При I!=A это исключение не применяется. Порядок вычисления компонент: при равных I/A X,Y,Z, иначе Y,Z,X.

Если IsBreakable==0, return0 без изменения D/health (но предшествующие чтения уже выполнены). Иначе bit0x80 удваивает damage через float ADDSS; затем bit0x20000 (DMG_POISON) применяет double0.1 к float значению и округляет обратно. Если присутствуют оба бита, сначала удвоение, потом масштаб. Нет общего guard по takedamage, health, положительности damage или другим типам.

Нормализация r: float сумма `(y²+x²)+z²`, double sqrt с fallback только для ordered отрицательной суммы, длина округляется во float. Ordered длина==0 даёт(0,0,1); иначе float reciprocal1/L и отдельные float multiply. NaN идёт в reciprocal-ветку. Результат записывается в D до чтения текущего E.V.health. Затем health=f32(health−damage).

Развилка native100ade34 сравнивает0 с новым health и делает JB: положительный health И NaN переходят в DamageSound100ac290 и return1. Ordered health<=0 вызывает Die100ac440 и return0. Это отличается от обычного C `if(health>0)...else Die` для NaN; Ghidra потерял это различие. Отрицательный damage может увеличивать здоровье, clamp отсутствует. Дополнительного base TakeDamage или FireTargets в этом теле нет.

## 0x100ade60 — CPushable_TakeDamage

Gate повреждения ящика: при spawnflags0x80 делегирует CBreakable_TakeDamage, иначе возвращает1 без damage side effects;53 байта, thiscall(I,A,damage,bits), RET16, CPushable vtable+64.

Проверяется младший byte свежего V.spawnflags. Разрешённая ветка передаёт все четыре аргумента, damage через MOVSS с сохранением bits, и возвращает EAX базового обработчика. Запрещённая ветка не читает I/A, не изменяет health и не вызывает звук/Die, несмотря на результат1. Нельзя считать ненулевой результат доказательством потери здоровья.

## 0x100adf00 — CBreakable_TraceAttack

Материальные эффекты попадания и whenhit target перед базовым TraceAttack;343 байта, thiscall(attacker,float damage,Vector direction by value,TraceResult*,int bits), RET0x1c. CPushable наследует этот override независимо от собственного TakeDamage gate.

Первым всегда RandomLong(0,1). При0 пропускает эффекты. При ненуле читает свежий material:6 вызывает1011a290(&trace.endpos+14), RandomFloat(0.7f,1.0f), сохраняет FSTP32 volume, затем RandomLong(0,1) выбирает buttons/spark5.wav либо spark6.wav. Только результаты0/1 вызывают sound100fc9f0 с channel2,volume,attenuation0.8,flags0,pitch100; другие результаты пропускают звук. Material7 вызывает10119ad0(&trace.endpos,float(RandomFloat(0.5f,1.5f))); остальные материалы не вызывают этих эффектов. Trace pointer хранится отдельно в EDI: stack slot первоначального trace argument переиспользуется для volume, но исходный pointer не теряется.

После эффектов свежий E.whenhit(+118)!=0 вызывает FireTargets10101ff0(S+whenhit,E,E,3,0). Затем всегда прямо1008c390 с исходными attacker,damage,тремя компонентами direction,сохранённым trace pointer и bits. Здесь нет собственного guard по IsBreakable/takedamage и нет прямого вызова TakeDamage. Подробности blood/multidamage и engine визуализации принадлежат downstream; факт вызова эффекта не равен наблюдению пикселей.

## 0x100ac440 — CBreakable_Die

Звук разрушения, TE_BREAKMODEL, освобождение стоящих сверху объектов, targets, удаление/возрождение, выпадающий предмет и взрыв;1773 байта, thiscall без stack args. Нет входного guard против повторного Die или material7.

RandomLong(0,29)+95 даёт pitch; результаты98..102 заменяются100 (unsigned test r−3<=4). После этого сохраняет текущий E.V, вызывает RandomFloat(0.85f,1.0f) и сохраняет результат ST0 в double. Health читается после RNG через сохранённый V. Вычисляет `candidate=f32(abs(double(health))/double100+randomDouble)`, volume=MINSS(dest=float1,src=candidate). Для конечных чисел это верхний cap1; NaN возвращает source NaN, а не1. Материал выбирается свежим E.ec после RNG.

Switch100acb30:0→bustglass1/2 и break flag1;1→bustcrate1/2 и8;2/6→bustmetal1/2 и2;3→bustflesh1/2 и4;4/8→bustconcrete1/2 и0x40. В этих ветках RandomLong(0,1), выбор только0/1, channel2,volume,attenuation0.8,flags0,pitch. Material5 без дополнительного RNG воспроизводит bustceiling.wav через сохранённый V.edict и даёт flag0. Material7 и всё вне0..8: без bust sound, flag0. Все bust paths имеют префикс debris/. Break flags назначаются даже если RNG вернул неожиданный индекс и звук не вызван.

После sound callbacks свежий E.m_Explosion(+f0)==1 задаёт velocity=f32(D*float200) по каждой компоненте, иначе нули. D читается после callbacks, не фиксируется на входе Die. Позиция сообщения из свежего V: `(maxs.x+mins.x)*0.5+origin.x`, `(mins.y+maxs.y)*0.5+origin.y`, `(mins.z+maxs.z)*0.5+origin.z`, с отдельными float операциями.

Wire sequence: MessageBegin(4,23,&center,NULL), WriteByte108 (TE_BREAKMODEL), WriteCoord(center.x/y/z), WriteCoord(свежий V.size.x/y/z), WriteCoord(сохранённый velocity.x/y/z), WriteByte10, WriteShort(E.gibModelIndex+f4), WriteByte0, WriteByte25, WriteByte(materialBreakFlag), MessageEnd. Center и velocity — снимки, size и model index читаются позднее между callbacks; не схлопывать это в один снимок V. Engine/client interpretation и количество реально показанных обломков здесь не исполнялись.

После MessageEnd собирает slab: min=(V.absmin.x,V.absmin.y,V.absmax.z), max=(V.absmax.x,V.absmax.y,f32(V.absmax.z+8)).10118390(output[256],256,&min,&max,0x200) выбирает подходящие entity pointers. Для положительного count каждому сбрасывает flags&=~0x200 и groundentity=0, без проверки, что его groundentity был именно текущим E. Отрицательный/нулевой count пропускает цикл. Поддержка10118390 сравнивает переданный box с entity absolute bounds, а не преобразует local coordinates.

Если текущий E.respawnTime==0, обнуляет V.targetname. Затем solid=0, effects|=0x80, takedamage=+0, и10102930(E,activator=NULL,useType3,value0) запускает base delay/targets путь. После его возврата E.respawnTime читается заново: -1 назначает E.use=RespawnUse100ad780 и не планирует новый think;0 назначает E.think=SUB_Remove101028e0 и virtual8(0.1f); любое другое значение, включая отрицательное кроме-1, назначает RespawnThink100ad660 и virtual8(float(signedTime)). Ветка-1 не очищает старый think/deadline. Эти операции не являются немедленным удалением/возрождением.

Затем свежий E.spawnObject!=0 вызывает helper10012420(out,V) для центра `(absmax+absmin)*float0.5`; через10017950 создаёт named entity(S+spawnObject,&center,&V.angles,V.edict). Owner и указатель angles подготовлены до center helper; result Create не проверяется. Это абсолютный center, не V.origin и не ранее вычисленный центр сетевого сообщения. Если после этого свежий signed V.impulse>0, вызывает E.virtual+fc Center(out), затем100aa9a0(&center,&V.angles,V.edict,impulse,1). Скрытый return buffer Center очищается callee RET4; остальные заранее размещённые args относятся к ExplosionCreate, а не к virtual Center. Downstream100aa9a0 пока поддерживающий capture, не новый законченный разбор в этом пакете.

## 0x100ad660 — CBreakable_RespawnThink

Откладывает возрождение при занятом box либо возвращает solidity, видимость и health, опционально с fade;278 байт, thiscall без stack args.

Вызов10118390(local[2],2,&V.mins,&V.maxs,0x28) передаёт именно local mins/maxs, без прибавления origin. Mask0x28 принимает FL_CLIENT или FL_MONSTER. При любом ненулевом count снова назначает RespawnThink и virtual8(2.0f), затем return. Проверок groundentity, дистанции или исключения самого E здесь нет; точная геометрия определяется этими аргументами и общим box scanner.

Если box свободен и свежий spawnflags&8, назначает think=RespawnFadeThink100ad5f0 и virtual8(0.1f) ДО сброса renderamt. После callback свежий V.renderamt=0. Если E.initialRenderMode==0, V.rendermode=2 и E.initialRenderAmt=255; иначе режим не меняется этой веткой. Без bit8 fade не назначается, имеющийся think pointer не очищается.

Далее V.solid=4 (включая вызов на CPushable; здесь не восстанавливается solid2), effects&=~0x80, health=float(signed E.initialHealth), E.use=BreakUse100ac1e0. При отсутствии spawnflags&1 задаёт takedamage=float1; при наличии не обнуляет и не перезаписывает takedamage. В конце без проверки пустого string_t вызывает FireTargets(S+V.netname,E,E,3,0). Нет восстановления E.touch, yaw, movetype или friction через Spawn. Это важные отличия от повторного создания объекта.

## 0x100ad5f0 — CBreakable_RespawnFadeThink

Увеличивает renderamt шагом50 с integer conversion и завершает fade возвратом исходного rendermode;103 байта, thiscall без stack args.

target=float(signed E.initialRenderAmt); sum=f32(V.renderamt+float50); limited=MINSS(dest=sum,src=target). Затем CVTTSS2SI(limited)→signed integer→CVTDQ2PS и запись float в V.renderamt. То есть дробная часть отбрасывается на каждом шаге. Если sum NaN, MINSS берёт конечный target. При overflow конверсии действуют native FP правила (masked invalid даёт0x80000000), не saturating conversion.

После записи заново читает target и V. Если target ordered>renderamt, virtual8(0.1f). Иначе пишет V.rendermode=E.initialRenderMode и возвращает; think pointer/nextthink не очищает. Не заменять на float clamp плюс безусловное обнуление callback: исходный код делает другое.

## 0x100ad780 — CBreakable_RespawnUse

Планирует RespawnThink по useType и respawnTime;72 байта, thiscall(activator,caller,useType,float value), RET16. Activator/caller/value игнорируются.

useType==0 (USE_OFF): только signed respawnTime>0 назначает think=100ad660 и virtual8(float(respawnTime)); иначе ничего. Для любого useType!=0, включая неизвестные enum значения, назначает тот же think и virtual8(0.1f), независимо от respawnTime. Нет проверки текущей видимости, occupancy или health: occupancy проверяется позже в RespawnThink. Несмотря на имя, этот метод не возрождает объект синхронно.
