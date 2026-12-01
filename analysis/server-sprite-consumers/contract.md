# Потребители CSprite: магнитофон, env_shooter, env_warpball

Статический контракт трёх новых адресов оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 23 C и 23 native ranges: три primary, остальные — подтверждение зависимостей без новых REVIEW. Игра не запускалась, ресурсы не менялись.

Навигация: [свидетельства](evidence.json), [карточки](notes.json), [CSprite](../server-sprite/contract.md), [CBeam creation](../server-locus-beam/contract.md), [удаление](../server-entity-fade/contract.md). Воспроизведение: `python -X utf8 analysis/server-sprite-consumers/capture.py`, затем `write_notes.py`, `verify.py` из этой папки.

`E` — this producer, `P` — созданный объект, `V=*(object+4)`, `G=*(10223188)`. Float арифметика описана по native, не по ошибочным integer casts Ghidra. Ссылки на строки вычисляются относительно G.strings без owning copy там, где это делает код. Следует сохранять повторные чтения V после helpers и не считать сохранённый before-call pointer актуальным автоматически.

## Связи классов и данных

RTTI: CTapeRecorder→CBaseAnimating→CBaseDelay→CBaseEntity; CEnvShooter→CGibShooter→CBaseDelay→CBaseEntity; CEnvWarpBall→CBaseEntity; CShot→CSprite→CPointEntity→CBaseEntity. Все mdisp=0. В capture сохранены нужные префиксы vtable, а не утверждение о полном числе методов всех этих классов. CEnvShooter vtable `101c14d0` +11c=`10093910`; CEnvWarpBall `101c2218` +e8=`100a92d0`; CShot `101c13b0` наследует Sprite Spawn/Precache/Save/Restore/Use. Tape Blink записывается в +78 из Spawn `1007c830` после назначения начального таймера 1.0; это exported Think, не виртуальный слот с тем же адресом.

Save descriptors дают точные имена: CTapeRecorder+100 `m_flGlintTime` TIME; CGibShooter+100 `m_flGibLife` FLOAT, +f4 `m_iGibMaterial`, +118 `m_iBloodColor`; CEnvShooter+11c/+120 `m_iszTouch`/`m_iszTouchOther`, +124 `m_iPhysics`, +128 `m_fFriction`, +12c vector3 `m_vecSize`. Поле +100 нельзя называть одинаково у Tape и Shooter. Entvars+120 — friction, +5c — avelocity, +164 — health, +168 — frags. Own field name m_fFriction соответствует копированию в entvars.friction, не gravity.

Границы: полный TapeUse/save-game механизм, Shooter dispatch/counting/KeyValue и CShot collision callbacks ещё требуют отдельных карточек; здесь изучены конкретные consumer bodies. RNG, collision physics, model frame data, renderer и фактический вид вспышек не проверялись исполнением. Нет утверждения о полной визуальной или игровой эквивалентности.

## 0x1007c440 — CTapeRecorder_BlinkThink

BlinkThink магнитофона создаёт красный glow sprite над origin при наступлении m_flGlintTime, затем отодвигает следующий blink на одну секунду; сам обработчик проверяется через 0.1 секунды.

Native thiscall без аргументов, экспортное имя `?BlinkThink@CTapeRecorder@@AAEXXZ` сохранено в C. COMISS(deadline,G.time) и JBE: только ordered deadline>time даёт ранний virtual +8(0.1) и RET. Равенство и NaN любой стороны создают glow; безуспешная ветвь не обновляет deadline. Создание: snapshot origin с Z+4.0, `CSprite_Create("sprites/glow01.spr",&position,1)`. Проверки NULL результата нет.

Свежими P.V пишет scale=0.1, P.think=AnimateUntilDead `10092660`, framerate=10.0, dmgtime=ADDSS(DIVSS(P.maxFrame,10.0),fresh G.time). Virtual +8(0.0) вызывается до установки render parameters. Затем rendermode=5, RGB=(192,0,0), renderamt=255, renderfx=0. После этого повторно читает origin магнитофона и ещё раз присваивает P.origin=(E.origin.x,E.origin.y,E.origin.z+4.0); это не гарантированно те же координаты, что до Create и scheduler callbacks, и SetOrigin не вызывается.

В хвосте fresh G.time+1.0→E.m_flGlintTime, затем E.virtual+8(0.1). Нет цикла догоняющих вспышек при большом пропуске времени. LastTime P не переинициализируется после Create: его состояние зависит от CSprite::Spawn/TurnOn и количества кадров модели. Lifetime использует maxFrame=ModelFrames-1 и строгую проверку `time>dmgtime` из AnimateUntilDead; не подменять продолжительностью frameCount/10 или удалением на равенстве.

## 0x10093910 — CEnvShooter_CreateGibOrShot

CEnvShooter создаёт CGib для signed m_iPhysics<2 и CShot для остальных значений, копируя origin/velocity, параметры отображения и выбирая исходный способ анимации и удаления.

Native thiscall(Vector origin by value,Vector velocity by value), RET18h, EAX=созданный объект. Две 12-байтовые структуры передаются на стеке, не четыре произвольных аргумента из C. Factory и engine-return ошибки не проверяются. Начальный signed compare <=1 включает отрицательные режимы. Создание не запускает targets и не уменьшает счётчик shooter внутри этого тела; это обязанности внешнего dispatcher.

Ветка CGib: `1002a8e0(NULL)`, копирует origin и velocity, затем вызывает `1008ac80(G.strings+E.V.model)` с this=P. Этот initializer назначает movetype=10, friction≈0.55, solid=1, zero size, SetModel, think через 4 секунды, WaitTillLand и BounceGibTouch. После него повторно читает E.m_iPhysics; любое !=0, включая отрицательное, меняет movetype=6, solid=2, size=(0,0,0)..(0,0,0), P.touch=StickyGibTouch `1008bac0`. Initializer не обнуляет заданную velocity в своём теле.

При E.V.body>0 выбирает P.V.body=RandomLong(0,E.V.body-1); иначе body не переписывает. P+dc получает E.m_iBloodColor, кроме нуля: тогда -1. P+e4 получает E.m_iGibMaterial. Последовательно копирует rendermode, renderamt, RGB, renderfx, scale, skin, заново читая E.V/P.V между полями. До RandomFloat фиксирует remaining=SUBSS(P+58,G.time). Затем RandomFloat(float bits3f733333≈0.95,bits3f866666≈1.05), x87 FMUL(E.m_flGibLife), FSTP32→lifetime и P+e8. Только ordered remaining>lifetime переназначает P.virtual+8(lifetime), после чего P+e8=0. Equality и NaN не сокращают таймер. Далее два независимых RandomFloat: [100,200]→P.V.avelocity.x, [100,300]→avelocity.y; Z не записывает. Возвращает P.

Ветка CShot: `100921a0(NULL)` выделяет класс CShot размером e4 с vtable101c13b0. Назначает classname=`"shot"-G.strings`, solid=3, origin/velocity, engine SetModel. Spawn/Precache/TurnOn CSprite на этом пути не вызываются. SetSize получает mins=-E.m_vecSize, maxs=E.m_vecSize; минусы образуются XOR signbit80000000 для каждого float, сохраняя различие signed zero и NaN payload.

Копирование CShot: renderamt, rendermode, RGB, renderfx; E.m_iszTouch→P.V.netname, E.m_iszTouchOther→P.V.message; затем skin, body, scale, frame, framerate и E.m_fFriction→P.V.friction. Switch повторно читает m_iPhysics: mode2→movetype8 и solid0; 3→movetype9; 4→11; 5→6; 6→10. Прочие значения оставляют movetype как получено от allocator/factory; default=8 не существует. Даже после раннего выбора CShot callback может изменить mode, поэтому switch не заменяется исходным snapshot. Таблица переходов `10093e2c` сохранена отдельно.

Для framerate!=0, включая NaN, вызывает ModelFrames(P.V.modelindex), сохраняет float maxFrame=CVTDQ2PS(result)-1.0. Только ordered maxFrame>1 открывает animation branch. При ordered m_flGibLife==0 назначает AnimateThink; иначе, включая NaN/negative life, dmgtime=ADDSS(life,fresh G.time), callback=AnimateUntilDead. В обоих случаях P.virtual+8(0), затем fresh G.time→P.lastTime, RET. Frame на этом пути остаётся скопированным от shooter, а effects не обнуляется вызовом TurnOn.

Если animation branch не выбран, ненулевой или NaN life назначает SUB_Remove `101028e0` и P.virtual+8(life). При ordered нулевом life не назначает callback/таймер. Не следует добавлять animation callback для maxFrame<=1 или обнулять duration/frame как удобные defaults; исходные пути различаются. Физические столкновения CShot, отправка touch targets и распределение RNG здесь являются внешними границами.

## 0x100a92d0 — CEnvWarpBall_Use

Use env_warpball создаёт случайные короткоживущие лучи вокруг origin, проигрывает beamstart2 и создаёт два анимированных спрайта вспышки; затем назначает своему объекту таймер 0.5 секунды.

Native thiscall(activator,caller,useType,float value), RET10h; все четыре Use arguments игнорируются. Это virtual+e8 класса CEnvWarpBall, хотя Ghidra показал void без аргументов. Нет ShouldToggle, damage или target dispatch в собственном теле. Счётчики attempts/hits начинаются с нуля. Вход в цикл только при ordered frags>0. Перед каждой попыткой требует ordered float(attempts)<MULSS(frags,3.0); после попытки увеличивает attempts и продолжает только при ordered float(hits)<fresh frags. Frags читается повторно после callbacks. Дробные значения не усекаются заранее до integer; отсутствуют безопасный cap и overflow guard для патологически больших значений.

Каждая попытка вызывает три RandomFloat(-1,1) и сохраняет результаты в float. Длина: float sum=((x*x)+(y*y))+(z*z), конверсия double, SQRTSD, либо CRT sqrt helper `1016be90` только при ordered negative sum; затем CVTSD2SS. При ordered length==0 direction=(0,0,1), иначе (включая NaN) reciprocal=DIVSS(1,length) и три MULSS. Это нормализация точки из куба; равномерное распределение направлений по сфере не доказано. Endpoint=origin+direction*health с исходным float rounding. TraceLine helper `1011a800(&E.origin,&end,1,NULL,&trace)`; G.trace_flags этот consumer сам не меняет.

Если fraction ordered==1, луч не создаёт; любое !=1, включая NaN, увеличивает hits ещё до factory. Создаёт BeamCreate("sprites/lgtning.spr",200), PointsInit(fresh E.origin,trace.endpos). Настройки beam entvars: RGB=(197,243,169), body=0x41, renderamt=150, scale=18, animtime=35. Callback=SUB_Remove, virtual+8(1.0). Локального вызова BeamDamage нет. Helpers и engine physics остаются отдельными контрактами.

После цикла всегда вызывается sound helper `100fc9f0(E.V.edict,channel4,"debris/beamstart2.wav",1.0,0.8,flags0,pitch100)`, даже при frags<=0/NaN или отсутствии попаданий. Затем последовательно Create("sprites/Fexplo1.spr",fresh E.origin,1) и Create("sprites/XFlare1.spr",fresh E.origin,1). Для каждого: callback=AnimateUntilDead, framerate=10, dmgtime=ADDSS(DIVSS(maxFrame,10),fresh G.time), virtual+8(0), затем rendermode=3, renderamt=255, renderfx=14. Первый RGB=(77,210,130), второй=(184,250,214); scale здесь не устанавливается. Нет проверок NULL, rollback первого sprite при сбое второго и синхронного удаления после одного кадра.

В хвосте E.virtual+8(0.5), но собственный E.think не устанавливается. Поэтому этот факт не доказывает автоматическое повторение эффекта каждые полсекунды. Поддерживающий Spawn `1009ea30` лишь tail-jumps в Precache, а Precache загружает три sprite и два звука, включая не используемый этим Use beamstart7. До/после выполнения callbacks состояние не откатывается; rendering и model frame counts требуют отдельных данных оригинала.
