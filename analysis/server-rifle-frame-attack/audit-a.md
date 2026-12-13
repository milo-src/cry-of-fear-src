# PASS286 A — CRifle PrimaryAttack: полный native refinement

Статический разбор **одного полного тела `10067260`, 1 615 байт / 364 инструкции**, диапазон `[10067260,100678af)`. Canonical C и весь native прочитаны. Исходный `hl.dll` SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` только читался как данные; игра/DLL не запускались. Это углубление существующей REVIEW, **новый credit = 0**. Старые ranged summaries не редактируются и не выдаются за полный контракт.

W=this, WV=[W+4], P=[W+160], V=[P+4], G=[10223188]. Смещения hexadecimal. ABI thiscall ECX=W, нет явных stack arguments, plain RET, сохраняет EBP/ESI/EDI и не меняет EBX. Остаточный EAX не является доказанным bool результата. Обычный полный путь оставляет G; Reload сохраняет результат virtual; отказы оставляют разные промежуточные указатели.

## Вход, вода и пустой магазин

1. Один snapshot float `now=G.time`. COMISS(W1cc,now)/JA отклоняет только ordered deadline>now; equality и masked unordered NaN проходят. Затем DWORD W128==0, DWORD W140==0, затем **BYTE[P+22b0]&1 !=0**. Другие биты/соседние байты не заменяют bit1. Это конкретное поле кнопок, без присвоения неподтверждённого имени. Нет локальных HP/stamina, secondary/tertiary/idle deadline, W106, W208 или shell-pending gates.
2. Current V.waterlevel+1c4 **ровно3** направляет в dry-путь **до проверки патронов**. Значения2,4,отрицательные сами по себе не блокируют выстрел.
3. Вне этого случая signed DWORD clip W1e4>0 открывает выстрел. При clip<=0, включая отрицательные, DWORD W1b8==0 вызывает fresh virtual1c0 Reload и немедленно возвращает; здесь не добавляется dry timer или attack deadline. Ненулевой W1b8 направляет в dry-путь; его полное значение не нормализуется.
4. Dry требует COMISS(snapshot now,W1b0)/JBE **не** сработать: строго ordered now>W1b0. Равенство и NaN с любой стороны запрещают dry. Вызвать virtual198(18,1,0), затем fresh virtual190() и записать W1b0=`float32(double(fresh G.time)+0.25)`; других сроков не меняет. Ghidra недостаточно передаёт три animation arguments и правила NaN.

## Particle, расход патрона и muzzleflash event

Полный успешный путь сначала посылает Particle через MessageBegin(1,dynamicID[10226490],0,initial current player edict). Последующие значения: WriteShort(IndexOfEdict(fresh weapon WV.edict)), WriteString(`aurora/gunsmoke.aur`@101ab5e4), WriteByte1, WriteString(`models/weapons/rifle/v_rifle.mdl`@101b76c8), WriteShort0, End. IndexOfEdict получает **weapon** edict, не player edict получателя. Combined ADD ESP,28h удаляет десять накопленных DWORD перед End. Begin4, Index1, WriteShort1/String1/Byte1/String1/Short1 — различные реальные calls; испорченные stack temporaries в C не являются сигнатурами.

После End **fresh P** проверяется BYTE[P+21ea] InfiniteAmmo. При0 делает `DEC32 W1e4` без повторной проверки clip>0; изменение clip в предыдущем callback может привести к отрицательному/wrapping результату. Ненулевой low byte сохраняет clip; высокие соседние байты сами по себе не включают режим. Счётчик reserve здесь не уменьшается и AmmoX не посылается.

Из этого же P перед первым GunPosition сохраняется DWORD P2814 в ESI. Затем player.virtual228(&local) с RET4 возвращает vector. Concrete CBasePlayer slot228→100e01e0 подтверждён raw vtable и полным support body: origin+view_ofs. Но сам caller допускает virtual override; fixture явно моделирует только заданную boundary.

Далее fresh G даёт **v_right+40/+44/+48**, умножение каждого компонента на float32 32.0 и float32 сложение с первым GunPosition. Это global **right**, не up. Здесь **ещё не вызван MakeVectors**; нельзя автоматически заменить basis направлением текущего взгляда. PlaybackEvent123@10223134 получает двенадцать DWORD:

| Аргумент | Native значение |
|---|---|
| flags | integer `(cached P2814 != 1)` — ровно0/1 |
| invoker | fresh player V.edict |
| eventindex | zero-extended WORD[10231f50] |
| delay | float32 +0 |
| origin | pointer fresh V+8 |
| angles | pointer local `GunPosition + G.v_right*32` |
| fparam1 / fparam2 | +0 / +0 |
| iparam1 | DWORD W168 |
| iparam2 / bparam1 / bparam2 | 0 / 0 / 0 |

Оба vector pointers временные/borrowed; callback должен потребить их до возврата. Caller cleanup30h=48B. P2814 snapshot не перечитывается после GunPosition, а receiver, event index, weapon id и G basis берутся позднее. Producer slice10120125..10120145 вызывает PrecacheEvent(1,`events/muzzleflash.sc`@101e64d4) и сохраняет AX→10231f50 после staging следующего event. Это dynamic event index, не literal flags. Particle producer100e6136..100e6154 связывает10226490 с RegUserMsg(`Particle`,-1), тоже dynamic ID.

## Анимация, импульс и ScreenShake

После event fresh P получает named request100ea240(`rifle_shoot`@101b7834,0), RET8. Затем W106 low BYTE выбирает RNG/recoil ветку **до RandomLong**:

| raised | RandomLong inclusive bounds переданные engine | ViewImpulse100f91b0(P,x,y,z), RET12 |
|---|---|---|
| 0 | -9,9 | float32(signed EAX),4.0,4.0 |
| nonzero | -4,4 | float32(signed EAX),3.0,2.0 |

Точные RNG распределение/гарантия результата принадлежат engine. Возврат преобразуется CVTDQ2PS signed32→float32 без clamp. Receiver impulse заново читается после RNG. Ветка уже выбрана: изменение raised внутри RNG не изменяет y/z этого вызова. Известный helper при singleplayer обычно меняет pev.vuser3 с scale20, а при другом rules path посылает viewpunch event; **Primary не пишет напрямую punchangle или view angles**.

Затем W106 читается **снова**, и fresh V.flags+1a8&4000 выбирает ScreenShake10119de0(origin=fresh V+8,amplitude,frequency,duration,radius). Пять caller-cleaned DWORD,20B:

| raised | flag4000 | amplitude | frequency | duration | radius |
|---|---|---:|---:|---:|---:|
| 0 | 0 | 7 | .4 | .3 | 6 |
| 0 | 1 | 5 | .3 | .2 | 4 |
| 1 | 0 | 5 | .25 | .15 | 2 |
| 1 | 1 | 2 | .1 | .1 | 2 |

Все значения здесь float32 literals. Это аргументы общего radius-based ScreenShake sender, не непосредственная запись единственного игрока. Далее fresh W virtual198(3,1,0), затем fresh player100f2a50(5), RET4. Результаты helpers не проверяются; уже потраченный патрон не возвращается при внешних ошибках.

## Направление, разброс и фактический bullet ABI

После selector fresh V.effects+118 OR2; затем новое чтение P/V и последовательные float32 суммы `V.punchangle+68 + V.v_angle+74` по XYZ в local. MakeVectors10119320(&local) → engine. После возврата новый player.virtual228(&secondLocal) получает **второй** GunPosition, а100dfea0(P,&forward,raw3e31d0d4) RET8 копирует G.v_forward. Delta argument этим known helper игнорируется: это не autoaim/trace.

Перед bullet call W19c=`f32(W198+W19c)` и W1a0=`f32(double(fresh G.time)+1.8)`. Не подменять accumulator вычислением per-shot spread: в этом caller он отдельно обновляется, а spread читается из других полей.

Fresh P2288 seed и P.pev attacker staged заранее; float global10226864 преобразуется **CVTTSS2SI signed32**. Бounded producer100afd47..100afd57 вызывает100fc6c0(`sk_cof_rifle`@101ce09c), FSTPfloat→10226864. Имя skill подтверждено, но весь loader не объявляется новым primary. Отрицательный damage допускается, fraction truncates toward zero; NaN/Inf/out-of-signed32 при masked invalid дают integer-indefinite80000000. Никакого clamp/max/min здесь нет.

Raised снова читается. При lowBYTE0 spreadXYZ — три raw float DWORD W18c/W190/W194; при nonzero все три равны raw3c0f0846 (около0.008726). Helper может делать собственные последующие преобразования, поэтому это **входной spread**, не доказанный конечный разброс попаданий.

10088ca0 — thiscall fresh P, **17 DWORD / RET44h**:

`hidden Vector*out, count=1, sourceXYZ(second GunPosition), directionXYZ(global forward copy), spreadXYZ, distance=8192.0, kind=0x17, tracerFrequency=2, signed damage, staged attacker pev*, staged seed`.

Source/direction/spread передаются **по значению**, не pointers. Выходной vector накладывается на бывший local angles; caller его дальше не использует. Ghidra показывает неполный вызов и ошибочно теряет часть аргументов. Сам bullet helper ранее отдельно разобран в server-bullet-traces; damage/penetration/statistics callbacks остаются его контрактом, а не новым доказательством runtime попадания в этом проходе.

## После выстрела: звук, отложенные флаги, сроки

Сразу после bullets сначала читается W106, затем fresh clock; W1d8 временно=`f32(double(now)+0.58)`. По выбранному BYTE branch fresh P получает100f9100(ViewKnock) с float5 unraised или3 raised, RET4. Этот helper отправляет byte(int(float)), не vector. **Промежуточный idle+.58 виден поздним callbacks**, хотя нормальный финал его перепишет.

Для PlaySFX caller заранее stages sendToAll1, source=current P и 12B XYZ, затем P.virtual104(&stagedXYZ), RET4. Concrete slot104→1000d5a0 также origin+view_ofs, не bbox center. Далее три PUSH добавляют path,operation0,byteArg1 и вызывается10116a40 с **8 DWORD**: `"weapons_new/rifle/rifle_fire.wav",0,1,XYZ,staged P,1`; cleanup20h. Source P остаётся тем, что staged **до** virtual104, даже если callback меняет W.owner. Полный sender выбирает сеть/MP fanout отдельно; это не локальный EmitSound.

После SFX W106 читается заново. При nonzero записывает DWORD W1f8=1, W1fc=`f32(double(fresh now)+0.66)`; при0 оба прежних поля сохраняются. Их точный дальнейший consumer разбирается Frame-проходом; этот audit не переименовывает их произвольно в finished zoom. Сам Primary не вызывает Zoom/PostZoom, не меняет raised и viewmodel.

Всегда DWORD W200=1 и W204=`f32(double(fresh now)+0.76)` — собственная пара shell pending/time, названная native descriptor в PASS285. Здесь гильза ещё **не выбрасывается** и RifleEjectBrass напрямую не вызывается. Затем player DWORD2298=1, fresh player float22a0=`f32(double(fresh now)+0.2)`. Назначение этих двух player полей не придумывается по одному writer.

Наконец W1cc/W1d0/W1d4/W1d8 по очереди получают `f32(double(fresh G.time)+exact double1.66)`. Double1.66 заранее загружен в XMM1 и переиспользуется; **четыре отдельных clock loads/store**, а не один SIMD broadcast. Между этими четырьмя чтениями нет callbacks: обычный стабильный глобальный clock даёт одинаковые значения, но восстановленный код должен сохранять реальный порядок. Никакого finite clamp нет. Последняя запись заменяет idle+.58, если выполнение дошло до конца. W78 Think в этом теле не назначается; отложенные actions опрашиваются отдельно.

## Проверки и ограничения

`author_capture_a.py` самостоятельно mapping PE32→raw, проверяет 1 615 байт/364 инструкции через свежий bounded objdump,37 raw pins,20 dependency hashes и45 exact checkpoints. Поддерживающие три малых тела имеют отдельные raw pins, но не считаются новыми primary/credit. Canonical C остаётся provider pseudocode, не исходником автора.

`fixtures_a.py` — decoded instruction interpreter с явными внешними mocks. **592 cases /101 439 steps /364 из364 primary PCs**, все три RET покрыты. Полный event/ABI/order oracle проверяет все четыре recoil/shake ветви, signed ammo/damage, gates, equality/NaN, pending flags, transient/final deadlines, raw stack cleanup и reentrant state reads. Описание границ в `fixtures_a.md`. Не выполняет DLL и не доказывает визуальную/сетевую/full-game эквивалентность.

Открыты actual engine/client effects, ресурсные animation outputs, ambient FP traps/rounding/FTZ/DAZ, invalid pointers/lifetime, вызовы через другие derived player vtables и полный Frame/Reload lifecycle вне этого primary. Существующая краткая REVIEW сохраняется как историческое scoped evidence. Процент компилируемых восстановленных исходников не выводится из этих тестов и остаётся неизвестным. Ничего не перенесено в игру.
