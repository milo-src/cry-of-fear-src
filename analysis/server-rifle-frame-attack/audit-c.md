# PASS286 C — полный локальный разбор CRifle::ItemPostFrame

Разобраны весь canonical C и все **2 577 байт / 569 инструкций** `[10066540,10066f51)` оригинального `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. PE mapper проверяет байты независимо от objdump; JSON сохраняет полные native/C hashes, текст, инструкции, constants, descriptors, registration slices, dependencies и прежний REVIEW. Это **refinement одной уже учтённой записи, новый REVIEW credit = 0**. Прежний REVIEW подтверждал только старт hold-breath и явно не покрывал остальные ветви. Исторический справочник не редактировался этим автором.

W=this, WV=[W+4], P=[W+160], V=[P+4], G=[10223188]. Смещения далее hexadecimal. Actual CRifle vptr101b7470:158→10066540,178→10067fa0,17c→10068120,198→1011f5d0,1c0→100678b0. Shared tail1011d560 — уже отдельно разобранный base weapon frame, не новый rifle метод. Полный разбор локального Frame не доказывает компилируемую реконструкцию или поведение всех overrides/engine callbacks.

## ABI, данные и порядок фаз

Thiscall ECX=W, без stack arguments, plain RET. PUSH EBP/MOV EBP,ESP,AND ESP,fffffff8 создаёт выровненный локальный frame; EBP/EBX/ESI/EDI восстанавливаются, ESP возвращается к исходному return slot. W удерживается в EDI через весь метод. Последний CALL base frame1011d560 выполняется с ECX=W; полный EAX его результата остаётся на выходе, не нормализуется в bool.

Native widths: W106 raised BYTE; P3bc held-breath BYTE; W208 waiting-to-reload BYTE; W104/105 reload-chain/cancel BYTE; W178 jump-suppression BYTE. W128 animation state, W140 script state, W144/148 counters, W1f8 cock phase, W200 shell-ejection mode, W1e4 clip — DWORD. W12c,1cc,1d4,1d8,1fc,204 и P3c0,21f0 — scalar float32. Собственные save descriptors называют W106 `m_bRaised`, W208 `m_bWaitingToReload`, W200 `m_iWantToEjectShell`, W204 `m_flNextShellEjectTime`. Serializer BOOLEAN type12 не означает ширину BYTE: gameplay widths здесь указаны по инструкции. В частности соседние high bytes не становятся флагами.

Фазы проходят в порядке: **начало задержки дыхания → cock → отложенный выброс гильзы → активный scripted counter → scripted preparation → принудительный выход из прицела → отложенный Reload → отмена reload → jump/motion animation → shared frame**. Между большинством фаз нет early return. Поэтому внешний callback может изменить состояние, и следующая фаза увидит новое значение.

NULL owner проверяется только у первой группы. NULL P перескакивает hold/cock до1006678c; он не защищает последующие script/reload/velocity accesses. Обычный минимальный путь с NULL P падает при10066b24. Это не метод, безопасный для detached weapon.

## Hold-breath: 1006654e–10066643

У начального P!=NULL проверить BYTE W106!=0, V.button184 &1000, P.stamina21f0>=1.0, BYTE P3bc==0, ordered now>P3c0. COMISS(stamina,1)/JB отвергает ниже1 **и unordered NaN**. COMISS(now,cooldown)/JBE требует строго ordered greater: equality/NaN отсекаются. Нет проверки HP и нет расхода stamina в этом body.

На успехе отправить `MessageBegin(8,[102266c4],0,initialV.edict20c)`, `WriteByte(1)`, `MessageEnd`. Native registration100e69e5..100e6a03 связывает dynamic ID storage с `HoldBreath` size1. После End перечитать owner: ровно BYTE P3bc=1. Затем свежие G/P: `P3c0=f32(G.time+1.0f)` через ADDSS. Ещё fresh P/V.edict отправить `100fc9f0(edict,2,"player/vocal/breathing/hold_breath.wav"@101b76ec,1.0,0.8,0,100)`, seven-DWORD cdecl. После sound P снова перечитывается для cock.

MessageBegin имеет четыре DWORD, Byte один; combined ADD ESP,14 после Byte очищает оба call packets, End ничего не снимает. Условия не повторяются после messaging: изменение button/stamina/raised в callback не отменяет уже выбранные stores. End может поменять owner, поэтому исходный recipient и получатель held/cooldown stores различаются. Здесь нет общего отпускания дыхания при отпускании кнопки/истощении; эта логика находится вне данного фрагмента.

## Cock phase: 10066643–1006678c

Если P валиден, но BYTE raised теперь0, обнулить W1f8 только при **signed W1f8>0**; отрицательные DWORD сохраняются. При raised!=0:

- phase1 и ordered now>W1fc: W1f8=2, W1fc=`f32(double(fresh now)+double .33@101a9900)`, sound channel1 `weapons/rifle/rifle_cock_back.wav`@101b7790, затем `Player_ApplyViewImpulse100f91b0(freshP,0,0,+15.0f)`.
- После impulse **перечитать** W1f8 и owner. Если phase2 и ordered fresh now>W1fc: W1f8=0, sound channel1 `weapons/rifle/rifle_cock_forward.wav`@101b77b4, затем impulse(freshP,0,0,−15.0f).

Для phase1, чей срок ещё не наступил/equal/NaN, native прыгает сразу к ejection. Другие phase, кроме2, не делают ничего. Каждая sound использует(1.0,0.8,flags0,pitch100); sound cdecl7DWORD, impulse thiscall3float/RET0c. Импульс helper пишет/передаёт **vuser3**, а не непосредственно pev.punchangle; полное helper-поведение закреплено прежним REVIEW.

Переиспользование стека: после sound ADD ESP,10 оставляет три слота, они заменяются float impulse arguments, затем RET0c helper очищает их. Поэтому Ghidra shorthand нельзя трактовать как повреждение стека. Во второй фазе может использоваться новый P после первой impulse. Callback, продвинувший время дальше нового deadline, допускает оба cock звука в одном Frame; явной one-phase-per-frame гарантии нет.

## Отложенная гильза: 1006678c–100667c4

Сохранить DWORD mode=W200; при mode!=0 и ordered now>W204 выполнить. **Только mode==2** делает DEC DWORD W1e4 modulo32; zero clip становитсяffffffff. Затем W200=0 **до** непосредственного CALL10067b90 `RifleEjectBrass(W)`. Другие ненулевые mode, включая отрицательные, только очищают mode и вызывают helper. Deadline W204 не обнуляется. Нет capacity/reserve/InfiniteAmmo/raised/health guards.

Полный helper разобран в PASS285 C: он может подавить фактический shell effect по rules/P2814, но DEC/clear уже произошли. Helper mutation W200 сохраняется, повторного clear нет. Fixture намеренно моделирует этот CALL внешним mock; не объявляется end-to-end проверка полёта гильзы.

## Script state2: 100667c4–100668f0

При fresh W140==2 каждый frame делает black ScreenFade10119c00(P,(0,0,0),.5,.5,128,0), six-DWORD cdecl. После Fade fresh P; при **DWORD** P22b0 &801 INC W148 modulo32. Сохранить этого P в ESI для shake, даже если последующий RNG меняет W160.

RandomLong(5,9) два раза. Первое integer→float32 идёт в **frequency**, второе в **amplitude**. Точный shake packet: `10119de0(&savedP.pev.origin, float(second), float(first), .15f, 2.0f)` — пять DWORD. Это исправляет неполный Ghidra call и видимость четырёх аргументов у первого RNG: .15/2 заранее staged для следующего helper, RNG всё равно имеет лишь low/high.

Затем RandomLong(0,2); только fullEAX==2 вызывает ещё RandomLong(0,15), после него fresh P/V.edict→sound channel0 `weapons/mobile/punch_swing.wav`@101a8b30 с pitch=result+90 modulo32,volume1,attenuation.8,flags0. На input без нужных bits нет increment/RNG/shake/sound, но Fade и проверка threshold остаются.

Сравнить **signed** W148>=W144. На успехе W.virtual17c→ScriptedStop10068120. Отрицательные/wrapped значения следуют signed branch, counter не clamped. После Stop не return: fresh W140 снова проверяется следующей фазой; callback может сделать его1 и допустить preparation в том же frame. PASS285 Stop очищает state/Think/counter до effects, но здесь это отдельная dependency, а не встроенная гарантия для произвольного vtable.

## Script state1: 100668f0–100669ba

При W140==1 сохранить W128 в ECX. Если он!=0 и ordered now>W12c: W1cc=f32(double(now)+.33), W1d8=f32(double(freshnow)+.35@101a1e28), W128=0, W12c=f32(double(freshnow)+.33), virtual198(11,1,0). **В этом кадре после такой settle-ветки нет перехода в ScriptedStart**, переход идёт к forced unzoom.

Иначе ещё раз ordered now>W12c и сохранённый state==0: записать W140=2 **перед** virtual178→ScriptedStart10067fa0. Ни clip, ни HP, ни reload/raised не проверяются. При equality/NaN nothing. Start PASS285 ставит scheduler4s→Think10068210, animation17, counters/effects; он сам W140 не ставит, поэтому эта preceding запись важна для связи.

## Forced unzoom: 100669ba–10066ac7

Если BYTE W106!=0 и BYTE global10226477!=0: записать raised0 перед virtual198(8,1,0), затем непосредственный PostZoom10066f60(W). Значение global пока описывается адресом, без недоказанного пользовательского имени. PostZoom **сам заново читает raised**: callback animation может вернуть raised1, и PostZoom возьмёт scoped branch, хотя внешний Frame продолжит exit logic.

После PostZoom fresh P→BYTE3bc. При ненулевом значении очистить BYTE до отправки HoldBreath(8,id,0,currentedict),Byte0,End; затем fresh edict→release_breath.wav@101b7714 channel2/1/.8/0/100. После sound P fresh, без release используется P от check. Далее всегда CameraZoom MessageBegin(1,[102265cc],0,currentedict),Coord666(raw44268000),Byte0,Byte0,End. Registration100e65e0..100e65fe доказывает имя `CameraZoom`. После End fresh P/V274=90.0f.

V274 — native `vuser2.x` (descriptor1021b0d0), **не entvars.fov**. Внешний Frame не восстанавливает viewmodel сам: это PostZoom. Он не очищает W78/Think и не сбрасывает raised второй раз после callbacks. Exit сообщения идут даже когда HoldBreath уже0; не ставятся новые attack deadlines этой фазой.

## Deferred reload и cancel: 10066ac7–10066b1e

BYTE W208!=0 вызывает virtual1c0 Reload100678b0 без дополнительных timer/ammo/state/raised проверок; само значение W208 тут не очищается. Последствия/gates concrete Reload остаются отдельным глубоким аудитом. **Лишь после возврата Reload** захватывается BYTE W104 в BL. Если BL!=0, младший BYTE P22b0 &1 и BYTE W105==0: W105=1. Нет clip gate, это cancel latch для поштучной цепи PASS285 DoReload/InsertBullet.

Затем W128 в ESI; если state2 и cached BL==0, W128=0 и ESI=0. Этот reset не превращается в универсальный reset всех states. BL остаётся snapshot до movement gate, хотя поздние helpers могут менять W104. Остальные части движения читают свежий BYTE отдельно.

## Jump/motion animation: 10066b1e–10066f43

Сначала всегда вычислить cached planar speed: V.velocity.x20/y24 каждый в float32, MULSS square, ADDSS sum, convert sum в double, SQRTSD и convert назад float32. Записать в local[ESP+10]. При строго отрицательном double sum предусмотрен CALL1016be90 sqrt_precise; обычные masked squares/sum не дают отрицательного finite значения, overflow даёт+Inf, NaN делает UCOMISD/JA false. Две такие library ветви сохранены статически, не заявлены покрытыми fixtures.

Movement body допускается только cached BL==0, cached ESI!=2, ordered now>W1cc. Scope/HP/state140/WaitingToReload здесь не добавляют gates. Затем `100f5da0(currentP)` — доказанный **Player_GetJustJumpedByte_native**, normalizes BYTE P3aa `m_bJustJumped`. Это **не sprint predicate**. W178!=0 или now<=W1d4/unordered делает jump неeligible.

Jump eligible и fresh W128==0: W128=5 до animation20; затем duration lookup; W1cc=duration+now и W12c=duration+freshnow. При eligible, но другом state, jump-entry не выполняется и jump-exit не пробуется. Если jump неeligible: только fresh W128==5 и свежий BYTE W104==0 дают animation21, duration lookup, W1cc=duration+now, W128=0, W1d8=duration+freshnow. W1d0/1d4 эти paths не пишут. W104, изменённый в getter, **не предотвращает jump-entry**: outer gate уже использовал BL; jump-exit fresh W104 проверяет.

Далее motion-flag ветви (точный V.flags1a8 bit40000; пользовательское семантическое имя по этому body не навязывается):

1. Cached speed ordered>0, fresh BYTE W104==0, fresh flags&40000, fresh state не5 и не1 → W128=1 до animation9, duration lookup; W1cc и W12c=duration+freshnow. Negative duration может позволить loop в этом же frame; zero duration даёт equality и loop пока закрыт.
2. Если fresh W104!=0 → сразу base. Иначе fresh flags&40000, cached speed>0, state!=5 и state==1, ordered now>W12c → **повторно вычислить** speed из текущего V.velocity. Проверка UCOMISS(speed,0),LAHF,TEST AH44,JNP пропускает только ordered zero; **NaN проходит как nonzero**. Тогда animation10, duration lookup, W12c=duration+now; W1cc не пишется. Если fresh W104 после duration стал!=0 → base.
3. Exit motion: если свежий flags&40000 отсутствует **или cached speed ordered<=0**, и ordered now>W12c, state!=5/state==1 → animation11, duration lookup, W1cc=duration+now, W128=0, W1d8=duration+freshnow. При установленном flag и cached NaN COMISS(0,cachedspeed)/JB уходит в base, т.е. NaN сам exit не вызывает. Если flag снят, speed-comparison вообще пропущено.

Cached speed сохраняется через callbacks; повторный speed только для loop nonzero test. Поэтому mutation из positive→NaN после initial sample способна запустить animation10; это не равнозначно обычному high-level `newSpeed>0`. После jump exit state0 и motion flag могут дать animation9 в одном Frame. Нет общего guard, запрещающего несколько virtual animations в кадре.

### Model duration ABI во всех пяти местах

После virtual198(seq,1,0) перечитать P/V.weaponanim21c и **заранее положить actual sequence на стек**. Затем fresh WV.edict20c→GetModelPtr10223070(edict), один аргумент cdecl. ADD ESP,4 удаляет edict, но сохраняет sequence. PUSH returned model; call1000f390(model,saved actual sequence), два DWORD cdecl. Callback model, изменивший weaponanim, не меняет staged sequence; запрошенный9/10/11/20/21 не подставляется вместо фактического.

Duration float32 возвращается через ST0, FSTP в local, затем SSE ADDSS с fresh G.time; это не x87 extended суммирование и не double .33 path. Нет finite/nonnegative clamp. Точный helper уже разобран отдельно: NULL/out-of-upper-index/short animation даёт0, negative index/fps и NaN имеют собственные native edge cases. Animation callback выполняется **до** GetModelPtr/duration. Все вызовы model/duration используют переиспользуемый stack, но к концу ветви оба слота очищаются.

## Проверки и незакрытые границы

`fixtures_c.py`: **813 случаев / 68 383 шагов / 567 из569 инструкций**, в том числе один ожидаемый NULL-owner fault. Normal paths проверяют nonvolatile registers, aligned-frame restoration, plain RET/sentinel/caller canary, final base call и EAX. Только два sqrt_precise CALL10066b4f/10066e0f остаются статическими. Полное canonical C/native чтение включает их; это не скрытое исключение из размера тела.

Fixtures — bounded Python-интерпретация реально декодированных инструкций с independent PE byte checks. Helpers/network/animation/RNG/model/duration/Reload/PostZoom/Eject/ScriptedStart/Stop/base frame **явно mocked**, а не запуск DLL/игры. Проверки связей с PASS285 основаны на статических contracts и callback argument/order probes. Не проверены весь scheduler, client handling, wire encoding, реальные модели/анимации/звук, end-to-end ammo, save-load, FP trap modes/DAZ/FTZ/NaN payloads. Не заявляется equivalence в этих границах.

Primary10067260 и Reload100678b0 требуют собственного глубокого этапа; данный Frame audit их не заменяет. Factory/persistence также остаются support-only. Никакого нового количества восстановленных исходников из этого refinement не выводится; reconstruction percent неизвестен. Portable normalization и central catalog update выполняет root после peer review; этот автор менял только пять `analysis/local/p286_c*` файлов.
