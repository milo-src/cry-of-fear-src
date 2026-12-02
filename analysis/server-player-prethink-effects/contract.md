# PreThink effects and weapon kick state — pass180

Статический анализ оригинального server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Шесть новых тел и уточнение factory100125e0; два support тела и четыре ограниченных участка PreThink. Игра не запускалась, перенос отсутствует. Hex addresses/offsets/masks; counts decimal. P=player, W=weapon, V=entvars через object+4, G=DWORD[10223188], now=float[G]. Большие PreThink/Spawn и вторичные библиотечные helpers не закрыты автоматически.

Native descriptors подтверждают: W160 m_pPlayer, W168 m_iId, W18c m_AccuracyVector, W19c m_flCurrentKick, W1a0 m_flNextKickReductionTime; ITEM106 m_bRaised,128 m_iSprintState,140 m_iSuicideState; P2278 m_bIsTripping, P2270 m_fVomitTime, P2814 m_iViewValue. P2280 читается/пишется как byte; native descriptor name здесь не найден. ENTVARS20 velocity, b8 model,1a8 flags,268 **vuser1** (первый float компонента), не fuser2. Native type12 у m_b полей не заменяет фактические byte instructions данного caller.

## 0x1011bb50 — PlayerWeapon_UpdateKickAndAccuracyFromMovement

Thiscall ECX=W, no stack args, plain RET. Проверяет только W.m_pPlayer!=NULL, затем изменяет kick, accuracy vector и deadline. PreThink100ef7b2 загружает ECX=P.activeItem252c и вызывает этот helper лишь при nonNULL: this здесь оружие, не игрок. Это обновление состояния разброса; само по себе оно не двигает камеру и не стреляет.

Сначала speed=float32(sqrt(double(float32(float32(V.velocity.x²)+float32(V.velocity.y²))))). Native SUB/сравнения здесь отсутствуют; Z velocity игнорируется. UCOMISD(0,sum)/JA вызывает1016be90 только при ordered отрицательном sum, иначе SQRTSD; runtime math helper отдельно. Для finite входов сумма квадратов неотрицательна, но fallback instruction существует. Ни sqrt routine, ни управление FP exceptions не восстановлены этим пакетом.

Четыре независимые фазы идут строго последовательно. L=DWORD global10231f5c (минимум kick), M=BYTE10231f0a, S=BYTE10231f0f, C=BYTE10231f0e, A=BYTE10231f0b. Это **глобальные**, не поля W/P: нет выделения по клиентам. Полный reset/lifetime этих globals отдельно. Нельзя автоматически превращать их в per-player state при точном восстановлении.

1. Если ordered speed>10 и !(V.flags&44000): если ordered kick<3, L=3,kick=3; если M==0, kick=float32(double(kick)*1.5), M=1. Иначе M=0. L не обязательно перезаписывается3: при kick>=3 сохраняет прежний floor. При unordered speed проходит ветка M=0. 4000 соответствует crouch; 40000 связан с sprint в предыдущем movement-разборе CoF, хотя vanilla SDK называет этот бит FL_IMMUNE_SLIME. Восстанавливать численные маски из бинарника, не поведение по имени SDK.

2. При flags40000: если ordered kick<7, L=7,kick=7; если S==0, S=1,kick=float32(kick*3.0f). При отсутствии бита S=0. Умножение только при смене latch; промежуточный kick может быть21 до позднего clamp. 3. При flags4000: если C==0, C=1,kick*=0.5f; затем если ordered speed>10 и kick<2, L=2,kick=2. При отсутствии бита C=0. 4. Без flags200(ONGROUND): если A==0, A=1,kick+=8.0f; если ordered kick<8, L=8,kick=8. На земле A обнуляется. Когда A/M/C/S все нулевые, L=0; при активном одном из latch прежний L может сохраняться. Порядок фаз важен при сочетании флагов.

После фаз, ДО уменьшения и clamp, формируется accuracy. При W.id==15 принудительно kick=7 и vector band7 независимо от прежнего kick; название оружия для15 здесь не выводится по догадке. Иначе ordered kick<1 копирует mutable12bytes global10222f34..3f; это не утверждение, что runtime всегда нулевой. Для intervals[n,n+1), n=1..9, все3 компонента получают одинаковую native float constant; kick>=10 получает band10. Ни sin/tan, ни округление kick к ближайшему integer в этом теле не вызываются.

| Band | Interval | Float32 bits каждого компонента |
|---:|---|---|
|1|[1,2)|3c0f0846|
|2|[2,3)|3c8ef34d|
|3|[3,4)|3cd67770|
|4|[4,5)|3d0ef34d|
|5|[5,6)|3d32aae3|
|6|[6,7)|3d566278|
|7|[7,8), также id15|3d7a0f91|
|8|[8,9)|3d8ede55|
|9|[9,10)|3da0afa3|
|10|[10,+inf]|3db280f1|

Native XY loads constants из PE, Z записывается соответствующим immediate; обе копии сверены. Для NaN kick ordered kick<1 не выполняется; каждый lower bound COMISS/JB отвергает unordered, поэтому проходит до1011bf39 **без изменения accuracy vector**. Эта ветка не равна default band0. Для finite отрицательного kick vector берётся из global до исправления kick.

Если ordered now>W1a0: kick-=1.0f, W1a0=float32(double(fresh now)+0.1). Нет catch-up loop и нет scaling decrement по frame time. Затем ordered kick<0→0; ordered kick<float(int32(L))→этот floor; ordered kick>10→10. Clamp меняет W19c, но vector второй раз не пересчитывается: vector соответствует состоянию ДО decay/clamp. NaN обходит все ordered clamps. Например id15 получает band7, затем может завершить кадр с kick6 при истёкшем deadline и floor<=6; на следующем вызове id снова выставляет7. Глобальный floor>10 сначала поднимает, затем ограничивается10. Эти детали отличают оригинал от очевидной переработки формулы.

## 0x100f67f0 — CBasePlayer_ResetThirdPersonMessageAndViewValue

Thiscall P, no args, plain RET. Отправляет MSG_ONE(1), id=DWORD10226628(ThirdPerson), originNULL, recipient=V.edict. Payload BYTE0, SHORT255, MessageEnd, затем DWORD P2814(m_iViewValue)=0. Это SHORT00ff, не BYTEff и не SHORTffff.

Порядок store после MessageEnd сохранён. Локального guard id/pev/edict нет. Само тело не меняет engine camera pointer и не вызывает SetView; конечная клиентская интерпретация255 остаётся в client handler. PreThink вызывает reset перед respawn и в другой ветви окончания режима view; здесь не добавлены их условия.

## 0x1001f0a0 — Respawn_ReloadSingleplayerOrVirtualSpawn

cdecl entry: читает только первый stack DWORD entvars; известный PreThink caller передаёт два DWORD и снимает8. Второй вычислен как (~(P22e4>>5))&1, но этим телом НЕ читается и не управляет копированием трупа. Plain RET в reload ветви, member tail-JMP в spawn ветви, исходные caller arguments остаются для caller cleanup. Не объявлять весь ABI one-arg только по Ghidra prototype.

Читает G.coop18 и G.deathmatch14 через UCOMISS/LAHF/TEST44/JP: только оба ordered нуля вызывают engine ServerCommand("reload\n"). −0 тоже равен0; nonzero или NaN в любом из двух направляет в spawn ветвь. ServerExecute тут не вызывается — команда лишь передана engine callback. Иначе100125e0(entvars), ECX=returned EAX, прочесть vptr, tail-JMP virtual2c. Concrete CBasePlayer vptr101a4da8+2c=100f4090 Spawn. NULL return не проверяется; Spawn body не разобран заново этим callsite.

## 0x100f92a0 — CBasePlayer_Vomit_ViewImpulseParticleAndVocal

Thiscall P, no args. Сначала byteP2280=1, затем100f91b0(−20.0f,0,0), RET0c callee. Эта функция не проверяет cooldown, не проверяет прежний byte и не меняет P2270. PreThink отдельно допускает вызов при byteP2278!=0, byteP2280==0, ordered now>P2270; до проверки синхронизирует global10226489 с P2278.

Particle sender: MessageBegin(MSG_ALL=2,id=DWORD10226490,originNULL,recipientNULL), SHORT IndexOfEdict(fresh V.edict), STRING "aurora/vomit.aur", BYTE0, STRING(G.pStringBase98+V.modelb8), SHORT0, MessageEnd. G/V перечитываются после callbacks; model offset прибавляется даже если0. Нет локальной загрузки aurora файла, проверки model string или allocation; это сетевой запрос. Receiver-side meaning всех fields требует отдельного клиентского разбора.

Потом RandomLong(0,0) — всё равно engine call, не удалить как бесполезный при точной последовательности — и выбор pointer table10217ee0[index]. Реальный единственный элемент "player/vocal/Vomit/vomit1.wav". Далее100fc9f0(fresh V.edict,channel2,name,1.0f,0.8f,flags0,pitch100). Ошибочные дополнительные параметры RNG в Ghidra — уже подготовленные sound args на стеке; native caller снимает только8 после RandomLong и28 после sound wrapper.

Support100f91b0: rules+20 nonzero→event с исходными тремя floats, иначе V.vuser3.x-=x*20, y+=y*20,z+=z*20; значит локальная ветка при x−20 добавляет400 кvuser3.x, не напрямую кpunchangle. Support100fc9f0: при global10226489!=0 и pointer name!=literal morphine_dream.wav умножаетvolume наdouble0.25 с float rounding; выбранный обычный wav идёт EmitSound, не sentence branch. Поэтому caller1.0 не означает итоговую громкость1.0. Полные исходные контракты support остаются в старых пакетах.

## 0x100e6b20 — CBasePlayer_LowHealthVocal_SelectPoliceDoctorOrDefault

Thiscall P, no args. Никаких проверок HP, alive, waterlevel или времени внутри этого тела нет. Если global rules nonNULL и rules.virtual20 fullEAX!=0, RandomLong(0,3) и array10217f5c: player/police/LowHealth/lhealth1..4.wav. Иначе V268(vuser1.x) orderedzero→RandomLong(0,4), array10217ee4 player/vocal/LowHealth/lhealth1..5.wav; nonzero ИЛИ NaN→тот же RandomLong(0,4), array10217fd0 player/Doctor/LowHealth/lhealth1..5.wav. Докторская ветка имеет оба RNG аргумента, хотя Ghidra показывает пустой вызов.

Выбранный pointer передаётся100fc9f0(fresh V.edict,channel2,ptr,1.0f,0.8f,0,100). Array accesses без bounds check полагаются на contract RandomLong. Все14 литералов, case-sensitive paths и pointer tables сохранены вevidence. Ограниченный PreThink callsite показывает последующую запись P21cc=fresh now+float(RandomLong(10,30)); это cooldown caller, не самого vocal helper. Условие выбора полицейского голоса задано virtual20, не сравнением model name; полный режим rules этим телом не определяется.

## 0x10065db0 — GetClassPtr_CRifle_ReuseOrAllocate210

cdecl(entvars*), full EAX private object pointer. При NULL input вызывает engine CreateEntity[10222f9c], если результат nonNULL использует edict+80; если CreateEntity возвращаетNULL, сохраняетNULL entvars и далее всё равно читает[NULL+20c] — штатного failure return тут нет.

Читает entvars.edict20c. При nonNULL edict и nonNULL edict.private7c сразу возвращает существующий EAX, не проверяет его RTTI и не заменяет vptr/pev. Иначе вызывает PvAllocEntPrivateData(edict,210h). При успехе пишет vptr101b7470 (RTTI CRifle), object+4=entvars, возвращаетEAX. Остальные поля не инициализирует в этом теле. При allocator NULL native10065e04 XOR EAX,EAX и10065e06 MOV[EAX+4],ESI — реальная попытка записи по4, не только мусор Ghidra. Не документировать это как безопасный NULL return. Поведение engine на таком отказе здесь не наблюдалось.

PreThink caller после factory читает BYTE object106(m_bRaised); factory сам не поднимает винтовку. Проверки class name, sprint/suicide и hold-breath окружающего caller отдельно; тип возвращённого уже существующего private object не гарантирован этой фабрикой.

## 0x100125e0 — GetClassPtr_CBasePlayer_ReuseOrAllocate281c

Уточнение прежней карточки EnsurePrivateObject_CBasePlayerVtable: cdecl(entvars*), EAX pointer, 281ch allocation, vptr101a4da8 с native RTTI CBasePlayer. Control flow соответствует rifle factory: существующий edict.private7c возвращается без записей, только новый успешный объект получает vptr и pev. Старый C-only текст не доказывал return ABI; теперь он подтверждён native.

NULL entvars пытается CreateEntity и преобразует nonNULL edict в+80. NULL CreateEntity оставляет последующее чтение[0+20c]; NULL edict передаётся allocator. При allocatorNULL именно10012634 XOR EAX,EAX и10012636 MOV[EAX+4],ESI обращаются по адресу4. Таким образом Ghidra iRam00000004 ошибочно смешивает failure/reuse paths: запись на reuse отсутствует, но allocation failure instruction действительно существует. Никакого безопасного восстановления после этих отказов не заявляется. В успешной ветви no constructor chain/Spawn/Precache call; Respawn отдельно tail-dispatches Spawn. Исходное evidence C прежнего REVIEW сохранено.

# Verification and outstanding work

capture.py читает исходный PE и сохраняет C hashes, native ranges, RTTI, descriptors, literals и все band constants; DLL не загружается как программа. verify.py проверяет independent PE mapping/ASM bytes плюс semantic checkpoints для чисел, ветвей, call arguments/stack cleanup и сообщения. Replay должен быть byte-identical; прежние notes/contracts не изменяются. Верификация статическая, без второго независимого аналитика и без runtime equivalence claim.

Открыто: remaining PreThink and full Spawn/PostThink, producers/reset lifetime общих movement-kick globals, наблюдение мультиплеерного взаимодействия, downstream consumption m_AccuracyVector конкретными выстрелами, идентичность режима id15, клиентские handlers ThirdPerson/Particle, реальные отказные условия engine allocation, libm fallback. Разбор одной локальной функции не означает полное восстановление подсистемы оружия.
