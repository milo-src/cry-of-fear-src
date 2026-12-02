# Wet-state producer, reset, material consumer — PASS209

Original client.dll e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360, static analysis only. Three existing large functions refined in bounded ranges. Zero new C and zero new REVIEW: this packet resolves links, not three whole-function closures. Previous cards archived verbatim in previous-reviews.json; old paragraphs/references retained, old notes hash-pinned rather than rewritten. Original resources and runtime untouched.

Quick route: waterlevel producer and wet trigger →100af790; clearing timers →1006d9e0; wet RGB consumer →10065ef0; drip scheduling already bounded in PASS208→10073610; drip creation→10085600; drop/splash/ring rendering→PASS207. These are native CoF behaviors, not RTX improvements.

## 0x100af790 — View_CalcNormalRefdefAndAttachedLights

Установлена bounded цепь wet state. Пролог100af790..100af7b0 копирует integer ref_params.waterlevel(+54h) в1054506c. Это уровень погружения, который Think сравнивает signed<3; trigger мокрого состояния при этом использует отдельный PM_PointContents по позиции viewmodel, не этот integer.

100afaf5 вызывает GetViewModel[101b26d8], EAX→EDI. В пределах100afaf5..100afb99 EDI сохраняется; после копирования render-related полей и отдельного временного model-pointer handling адресEDI+b48 передаётся PM_PointContents(position,NULL). Layout E+b48/b4c/b50 — render origin (подкреплено прежним studio-chrome contract и SDK layout); это указатель модели оружия, не GetLocalPlayer origin и не ref_params.vieworg. Точка проверяется в текущем состоянии объекта на этой стадии; последующие изменения положения viewmodel в большом refdef не переносить перед этим вызовом без отдельной проверки.

Только contents==-3(WATER) запускает/обновляет состояние: GetClientTime→float105595a0; duration105595a4=10.0; ещё один GetClientTime→float105595a8; count105595ac=0. Другие contents не очищают состояние и не продлевают его. Это не edge-trigger "вышел из воды": каждая достигнутая проверка с WATER обновляет оба времени и сбрасывает последовательность. Два timer samples не обязаны быть идентичны. Период после последней успешной проверки обусловлен downstream deadline=start+10.

Связь с PASS208: Think вызывает drip, пока float(start+duration)>now, waterlevel<3, local player существует и freshNow>nextTime; по каждой попытке count++ и nextTime=now+.05*count+RandomFloat(.1,.25). Wet probe может сбросить count/nextTime между Think вызовами. Даже при выключенном r_weather producer/reset wet state продолжают существовать, а creator сам отфильтровывает капли. Полный порядок external engine callbacks и все входные ветви огромного refdef здесь не закрыты; нельзя утверждать ровно один wet probe на видимый кадр.

## 0x1006d9e0 — HUD_InitializeVideoStateAndResources

Bounded1006dbda..1006dc02 обнуляет все четыре поля wet state: start105595a0,duration105595a4,nextDrip105595a8,sequence105595ac. Это reset в видеоинициализации HUD, а не только weather rate/timer clear10085850. Ошибочно считать interval writers неизвестными после этой цепочки.

Позже в том же body direct call1006dcd3→100860e0 сбрасывает drop/FX free lists и counts, затем weather config/timers (PASS208). Таким образом существует отдельно подтверждённая последовательность: wet cadence reset раньше pool/state reset. Старый renderer-bootstrap contract связывает body сHUD_VidInit1001d560 иHUD_Reset1001d520; здесь их wrappers повторно не объявлены новыми функциями. Оставшиеся сотни полей/дочерние методы этой видеоинициализации не входят в текущее уточнение.

## 0x10065ef0 — Studio_DrawMeshesWithMaterialOverrides

Подтверждена связь прежнего timed sleeve/glove shading с wet state, который обновляет refdef. В bounded nonchrome ветке1006747d..100676dd требуется cof_fullbrighttextures.value!=0 (unordered NaN также не отсекается нулевым gate), отсутствие совпадения name с "fullbright", (текущая entity==GetViewModel() либо10556b48!=0), И (совпадение name с "sleeve" либо "glove"). Name checks используют100d3cf0, прежний контракт определяет их как substring matches; это не равенство всей строки и не texture flag.

ABI уточнение: GetViewModel возвращает pointer; сравнение100674d6 — [renderer+30h] с EAX, а не сравнение entity indices. EDI восстановлен из[ebp-8] в1006747d; prologue10065ef0..10065f05 сохраняет thisECX туда. C с неудачными временными типами не является основанием менять pointer identity. Выходы fullbright/corona/fullbright_mess обходят wet block; chrome path здесь вообще не рассматривается заново.

Если float32(start+duration)>float32(GetClientTime()) ordered, второй time sample идёт через x87 (now-start)/duration, затем округляется float32. q=MINSS(1,t), только верхняя граница, source NaN сохраняется. Divisor=float32(float32(1-q)+2). При deadline<=now или unordered outer compare divisor=1. RGB из104ce4ac[3*signedNormalIndex+channel] делится по каждому каналу на divisor через DIVSS; alpha1018fe88 остаётся прежней. Native выдаёт Color4f через101be664. Этот gate расположен внутри nonchrome vertex path; вычисление не превращать в единственный неизменный коэффициент кадра без отдельной проверки.

Для обычных start0,duration10: вначале divisor3 (RGB/3), в5 секунд2.5, перед10 секунд приближается к2 (RGB примерно/2), при10 секунд становится1. То есть выход из эффекта скачком, не плавное RGB/1 к deadline. Это подтверждённая арифметика оригинала, не предложенный художественный эффект. При отрицательном elapsed нет lower clamp; при duration0/особых FP значениях нет отдельной normalization. Поскольку используется второй time sample, пересечение deadline между выбором ветки и расчётом также не упрощать до одного sample.

# Field map and reconstruction boundaries

| Address | Bound meaning | Writer | Reader |
|---|---|---|---|
| 105595a0 | last viewmodel WATER-probe time, float | refdef water branch; HUD reset0 | Think expiry; wet RGB |
| 105595a4 | duration float,10.0 during wet state | refdef water branch; HUD reset0 | Think deadline; RGB division |
| 105595a8 | next drip time, float | water branch second time; Think cadence; HUD reset0 | Think strict greater gate |
| 105595ac | drip sequence count, int | water/HUD reset0; Think++ | cadence count*.05 |
| 1054506c | current ref_params.waterlevel,int | refdef+54h | Think<3; other consumers previously catalogued |

Do not merge the waterlevel and point-contents tests. Do not start the ten seconds only on transition out of water. Do not tie wet shading to r_weather: this path has a different cvar gate. Do not smooth the native divisor discontinuity during source reconstruction without an explicitly separate behavior change.

Resolved queue links: interval writers, waterlevel meaning, wet reset source and shared sleeve/glove timer. Still open: full original refdef and studio mesh contracts, all engine scheduling/ordering, model-origin writes before/after wet probe, origin/name validity, complete cvar/texture/runtime parity, ungated helper incoming references, drop-pool init/CRT lifecycle and boat input/view state. No complete source reconstruction or visual verification claimed.

# Evidence

capture.py saves8 bounded native ranges,4 retained C references, load constants/literals and pinned historical contracts/notes/headers. verify.py independently maps PE and checks all disassembly bytes, native branch/call/field checkpoints, ABI slots and ref_params offset, retained card paragraphs, and limited numerical boundary examples. No new REA decompile is needed for these existing retained bodies; no failed query is hidden. Old shaders/resources are not edited.
