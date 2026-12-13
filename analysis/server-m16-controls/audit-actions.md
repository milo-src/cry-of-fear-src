# PASS279 — CM16: действия оружия

Полностью прочитаны пять canonical C и оригинальные native тела: **2683 байт /633 инструкции**. SHA256 исходного server hl.dll: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. DLL не исполнялась. W=this, P=[W+160], V=[object+4], G=[10223188], now=float[G], S=[G+98]. Смещения hexadecimal; числа формул decimal. Это поведение игровых процедур CM16, включая scripted animation/death sequence. Имена исходных C++ методов подтверждены там, где есть export; остальные имена предлагаемые. Все пять thiscall без stack arguments; обычный выход plain RET. EAX не оформлен как стабильный bool.

Native identity/save metadata (отдельный root audit) подтверждает CM16 vptr101b2264 и имена: BYTEW178=m_bIronSights; W198=m_flKickPerShot, W19c=m_flCurrentKick, W1a0=m_flNextKickReductionTime; собственный descriptor1021b730 называет W200 b_BurstMode (type12/count1, runtime читает BYTE). P21ea=m_bInfiniteAmmo, P2298=m_iExtraSoundTypes, P2814=m_iViewValue. W1b8 остаётся raw flag без придуманного сохранённого имени. P2288 — seed по bullet consumer; P22a0 — deadline по этой записи и существующим consumers. Наследуемая сериализация не анализируется повторно этими action bodies.

Существующий каталог использован для callback/sender contracts. Общие helpers не получают дополнительного REVIEW. В частности,10088ca0 — seeded bullet helper с hidden output/RET44h;10116a40 — восьмиаргументный PlaySFX sender, а не EmitSound;100dfea0 просто копирует global forward, игнорируя delta. Чтение отдельной полной native реализации каждого weapon метода выполнено независимо от аналогий с другим оружием.

## 0x10052050 — CM16_StartDelayedMeleePushback

Проверяет доступность толчка, назначает отложенный Player.MeleePushBack и запускает анимации, затем выставляет одинаковые weapon deadlines. Диапазон [10052050,1005211a),202 байта.

Один snapshot now сравнивается сначала с W1cc, затем W1d0: COMISS(deadline,now)/JA отклоняет только ordered future. Равенство и NaN разрешены. Далее нужны W128==0, W140==0, **BYTE**W178==0. COMISS(0,P21f0)/JAE отклоняет ordered stamina<=0; **NaN stamina проходит**, несмотря на C условие0<stamina. Нет требования stamina>=стоимости и немедленного debit.

Текущий P.virtual8 получает float bits3e6b851f (около0.23). После scheduler заново читается P, записывается P.Think78=100e8b40, затем W.virtual198(22,1,0). Ещё раз свежий P получает100ea240("m16_melee",0), RET8. После animation callback fresh now+float1 через ADDSS копируется в порядке W1d8→W1d0→W1cc. Не пересчитывать каждый deadline отдельным clock read. Нет trace, sound или damage непосредственно в launcher: полный ранее REVIEW100e8b40 выполняет позднюю собственную stamina проверку, debit и sphere damage. Смена owner во внешнем scheduler учитывается свежим чтением; результата callback никто не проверяет.

## 0x10052120 — CM16_Shoot

Полная реализация одиночного действия выстрела и очереди: dry/reload ветви, гильза, Particle/Event, анимации, recoil, seeded bullet request, звук и повторный Think. Диапазон [10052120,100527d8),1720 байт. Экспорт CM16::Shoot подтверждён canonical export; никаких новых primary/secondary timer checks в loaded path нет.

**Ранние ветви.** W128!=0 или W140!=0 возвращают сразу. Далее текущий P.V.waterlevel1c4==3 направляет в dry path независимо от clip. Только если waterlevel!=3 проверяется signed W1e4: >0 разрешает loaded path, <=0 при W1b8==0 вызывает W.virtual1c0() и сразу возвращает, игнорируя результат. При W1b8!=0 также dry. Dry требует strict ordered now>W1b0 через COMISS(now,deadline)/JBE; equality и unordered запрещены. Animation: BYTEW178!=0→25; иначе BYTEW200!=0→24, иначе23. Затем fresh W.virtual190(), fresh now расширяется double, прибавляется double0.25, сужается float32→W1b0. Clip/primary/secondary deadline в dry path не меняются самим телом.

**Гильза до обновления basis.** Loaded path использует существующие G.forward28/up34/right40 без предварительного MakeVectors. Для каждой координаты с отдельными MULSS/ADDSS: velocity=f32(f32(right*220+up*200)+forward*40); origin=f32(f32(f32(W.V.view_ofs+W.V.origin)+forward*80)+right*20). Векторы сохраняются локально. Cdecl1011cf70 получает `(origin*,velocity*,W.V.angles.y,W1fc,1)`. Источник позиции именно weapon V, а не player V. Helper сериализует TEMPENTITY; server shell entity здесь не создаётся. Native оставляет его пять args на стеке для позднего общего cleanup.

**Particle и clip.** После shell callback MessageBegin(1,[10226490],NULL,fresh P.V.edict). Далее fresh W.V.edict→IndexOfEdict10223064→WriteShort; WriteString("aurora/gunsmoke.aur"), WriteByte(1), WriteString("models/weapons/m16/v_m16.mdl"), WriteShort(0). ADDESP3c снимает все накопленные cdecl аргументы, включая shell; только после cleanup вызывается MessageEnd. Затем fresh P: если BYTEP21ea==0, DEC32 текущего W1e4; никаких повторных clip>0 checks после callbacks. Ненулевой byte сохраняет clip. Из того же P snapshot сохранить ESI=(DWORDP2814!=1), затем MakeVectors10119320(&P.V.v_angle74).

**PlaybackEvent ABI.** После MakeVectors fresh P.virtual228(&localSource). Затем свежие G.right дают localEventVector=f32(localSource+right*32). Engine10223134 получает **12 DWORD**: `(savedESI,fresh P.V.edict,zeroExtended WORD[10231f50],float0,&P.V.origin,&localEventVector,float0,float0,W168,0,0,0)`. Второй pointer — вычисленный vector, хотя формальный engine parameter обычно называется angles. Нельзя заменить его нулевым angles по предполагаемому смыслу event. Origin pointer и edict берутся из одного свежего P.V, ESI остаётся snapshot до предыдущих callbacks. Cleanup30.

**Реакции игрока.** Fresh P получает named animation("m16_shoot",0), затем RNG(0,2). Только результаты0/1/2 вызывают100f91b0 с float tuples соответственно `(1,1,1)`, `(-1,1,1)`, `(1,1,-1)`; остальные значения пропускают impulse, но продолжают выстрел. Fresh P.V.flags&4000 выбирает ScreenShake(&origin,2,.1,.1,2), иначе (&origin,5,.25,.15,2), с точными pinned float32 literals. Затем W.virtual198: BYTEW178!=0→21, иначе BYTEW200!=0→9, иначе2; остальные args1,0. Свежий P получает100f2a50(5), RET4 (его формальный DWORD не читается). После callback fresh P.V.effects118 |=2.

**Направление и ballistics.** Заново P.V; localAngles=f32(V.punchangle68+V.v_angle74) покомпонентно, MakeVectors10119320(&localAngles). Fresh P.virtual228(&source); fresh P→100dfea0(&direction,raw3e31d0d4), RET8. Этот helper игнорирует delta и ECX и копирует G.forward; здесь нет дополнительного autoaim trace. Затем W19c=f32(W198+W19c); fresh now+double0.35 сужается float32→W1a0.

Bullet10088ca0 получает ECX=**снова fresh P**, 17 stack DWORD: `(&localAngles,1,source.x,source.y,source.z,direction.x,direction.y,direction.z,W18c,W190,W194,float8192,3,2,CVTTSS2SI([10226854]),cached P.V,cached P2288)`. Attacker/seed P snapshot загружен ещё перед записью W1a0 и остаётся тем же до pushes; этот snapshot обычно равен receiver, но native receiver перечитывается непосредственно перед CALL. Damage truncates float32 к signed32; masked NaN/overflow даёт80000000, не clamp0. Spread передан тремя raw DWORD; helper output перезаписывает localAngles, но caller его больше не читает и EAX результата игнорирует. RET44h снимает все68 байт. Player immunity, трассы, damage и статистика принадлежат существующему bullet contract.

**Звук, latch и очередь.** После bullets fresh P→100f9100(float3), RET4. Затем fresh P фиксируется на стеке для PlaySFX; P.virtual104 получает hidden pointer на12-byte output. Sender10116a40 получает8 DWORD `(path="weapons_new/m16/m16_fire.wav",0,1,output.x,output.y,output.z,saved P,1)`, cleanup20. Это не трёхаргументный вызов из C. После sender fresh P2298=1; ещё fresh now+double0.2→fresh P22a0. Если BYTEW200!=0, INC32 W1f8; signed comparison с3 допускает повтор только при результате<3, включая отрицательные значения после overflow. W.virtual8(float bits3d4ccccd≈0.05) вызывается до W.Think78=10052120. При count>=3, BYTEW200==0 или ранних ветвях тело не очищает старый Think и не обнуляет burst counter. Локально не записываются W1cc/W1d0/W1d8 в loaded path; другие методы и callbacks имеют отдельные timers.

## 0x10052940 — CM16_StartScriptedSuicideSequence

Назначает игровой weapon callback через4 секунды, запускает sequence17, параметры отмены, screen effects и реплику. Диапазон [10052940,10052ab9),377 байт. В теле нет собственных guards clip/owner/state/deadline.

W.virtual8(float4) сначала, затем W.Think78=10052bc0 до W.virtual198(17,1,0). После animation W148=0; RandomLong(10,15), полный EAX→W144 без clamp. Fresh P.V.origin передаётся ScreenShake(origin,12,100,2,1000). Два ранее pushed RNG arguments переиспользуются под shake duration/radius; это не лишние RNG параметры. После shake cdecl ScreenFade(fresh P,&localColor(255,0,0),2,0,125,0), cleanup18.

Далее fresh P.V.fuser3(260)=float10. Из fresh S формируется32-bit string_t `literal101aeab4("suicide")−S` с wrapping, fresh P→100f3d90(offset,0), RET8. Hint helper может отказаться/локализовать; caller не проверяет результат. RNG(0,2) выбирает panic1/2/3 по точным literals `player/Vocal/Suicide/suicide_panicN.wav`; любой иной result завершает тело после уже сделанных state/effects. Это последовательные SUB EAX,0/1/1; ранний EAX не является исходным RNG на всех ветвях.

При выбранной реплике свежий P.V.edict→EmitSound100fc9f0(edict,2,path,1,.8,0,100), cleanup1c. Сам Start не ставит W140, не уменьшает clip/HP и не списывает stamina; вызывающий контекст и поздний callback остаются отдельными этапами. Уже выполненные effects не откатываются при любом внешнем отказе.

## 0x10052ac0 — CM16_CancelScriptedSuicideSequence

Снимает weapon Think и собственное состояние scripted sequence, восстанавливает анимацию и выставляет cooldown игрока/оружия. Диапазон [10052ac0,10052bb6),246 байт; собственных guards нет.

Сначала локальный цвет(128,128,128); recipient P помещается на stack. Затем записи W78=0, W148=0, W140=0 **до** ScreenFade(saved P,&color,.5,0,255,0). W144 не сбрасывается, engine nextthink не отменяется отдельным scheduler. После fade fresh BYTEW200 выбирает animation7 при nonzero либо0 при zero, W.virtual198(seq,1,0).

После animation fresh P и его V: UCOMISS(V.fuser3,10), LAHF/TESTAH44/JP пропускает очистку для неравенства и NaN. Только **ordered exact10** записывает float+0 в тот же V.fuser3 и затем перечитывает P. В иных ветвях P остаётся snapshot после animation. Fresh now+float1 через ADDSS→P308. Затем G/time читаются отдельно ещё раз; новое f32(now+1) копируется W1d8→W1d0→W1cc. Равенство player и weapon deadline не предполагается при изменяемом времени. Не чистятся burst count/W200, health и hint slots; поля не приводятся к расширенному состоянию по аналогии с другими оружиями.

## 0x10052bc0 — CM16_SuicideShotOrEmptyCancel

Игровой callback выбирает death/sound branch при любом ненулевом clip; при нуле вызывает empty sound и tail-вызов Cancel. Диапазон [10052bc0,10052c4a),138 байт, CM16::SuicideShot.

Проверка — DWORDW1e4!=0, а не signed>0. В loaded branch fresh P.V.health164=0; затем fresh P.virtual6c(P.V,1), два DWORD. После death callback заново P; его pointer сохраняется на stack, virtual104(&localOutput) отдаёт vector. PlaySFX10116a40 имеет восемь DWORD `(weapons_new/m16/m16_fire.wav,0,1,x,y,z,saved P,1)` и cleanup20, затем plain RET. Clip не уменьшается, обычный bullet helper не вызывается, output берётся после death. Внешний death handler и PlaySFX policy не подменяются прямой гарантией визуального результата.

Empty branch вызывает W.virtual190(), затем fresh now+double0.25→W1b0. Восстанавливает ESI и **JMP через свежую W.vtable+17c**, сохраняя исходный return address и ECX=W. Это tail transfer в Cancel, а не CALL с дополнительным RET. Virtual table берётся до arithmetic/store; её target используется после store. No own suicide-state/health/time guard, no cleanup rollback.

# Границы

audit-actions.json содержит весь native, C SHA, exact instruction checkpoints, raw constants/strings и ранее REVIEW dependencies. Hardware unmasked FP exceptions, NaN payload, движковые RNG/event/message implementations, renderer и игровые ресурсы здесь не исполнялись. Полная компилируемая реконструкция исходников и runtime parity не заявлены.

# Инструкционные проверки

Полные original-instruction fixtures пяти тел: **976 cases /257 730 steps /633 of633 instructions**. Проверены normal RET и empty SuicideShot tail boundary, nonvolatile registers, return/следующий caller DWORD, точные message/event/bullet/sound stack layouts, timers, signed overflow и callback snapshots/fresh reads. Все внешние engine/helper calls явно mocked. Game/runtime и аппаратная FP parity не заявлены; ограничения и условия native-byte binding перечислены в fixtures_actions.md.
