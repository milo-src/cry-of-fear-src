# PASS279 — CM16 lifecycle and iron sights

Полностью прочитаны восемь canonical C и соответствующие native тела оригинальной server hl.dll: 2769 bytes, 689 instructions. SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `audit-lifecycle.json` содержит полные диапазоны, raw bytes, ASM, хеши C, exact instruction points, literals и зависимости. DLL не запускалась. W=this, P=[W+160], V=[W+4], G=[10223188], S=[G+98]; смещения/адреса hex, остальные численные значения decimal. FP-ветви ниже предполагают masked exceptions.

Actual CM16 vptr101b2264 имеет118 slots; root identity audit сравнивает его с actual CBasePlayerWeapon101a7804. Native descriptor1021b730 называет DWORD W200 `b_BurstMode`, type12/count1; рассматриваемые тела часто читают/пишут только младший BYTE. Из восьми тел aim enter —10051250 (slot12c), aim exit —10050f80 (slot130): обратное назначение из первоначальной рабочей заявки не использовано. P.pev+274 — native `vuser2.x`, не стандартное поле `fov`.

## 0x10050c20 — CM16_Deploy

Нормализует служебные состояния, показывает подсказку и выбирает модель/анимацию разворачивания с учётом режима очереди и game rules.

Thiscall(), plain RET, полный EAX общего Deploy1011c1a0. Сначала сравнивает clip W1e4 с -666; пишет W128=0 и W1f8=0, сохраняя CMP flags, и только при совпадении обнуляет clip. W140 становится DWORD(oldW140==666), а не безусловным нулём. Затем ShowHint100f3d90(fresh P, `weaponfunctionm16`−fresh S,0), callee RET8. Подсказка вызывается без локального gating; подавление внутри helper не является отсутствием вызова.

После подсказки заново читает rules[10222ee4]. NULL означает обычную модель; иначе virtual20, любой ненулевой полный EAX выбирает police model. После callback читается fresh BYTE W200: sequence7 для ненулевого,0 для нулевого. Общий Deploy получает шесть аргументов: `models/weapons/m16/v_m16.mdl`, police `police/models/weapons/m16/p_m16.mdl` либо `models/null.mdl`, sequence, `mp5`,0,0; callee RET18h. Отказ helper не откатывает записи/подсказку. Самостоятельного сброса iron sights, owner guard или scheduling здесь нет.

## 0x10050d10 — CM16_TryIdleFidget

При допустимых таймерах и состояниях случайно отправляет одну из трёх анимаций для текущего режима очереди.

Thiscall(), RET. Один snapshot времени; COMISS/JA проверяет W1cc,W1d0,W1d8: ordered greater отклоняется, equality и NaN проходят. Затем требуются DWORD W128==0 и W140==0. RandomLong(0,599) должен вернуть ровно50; лишь после этого читается fresh BYTE W178, который должен быть нулём. Далее fresh BYTE W200 выбирает семейство перед вторым RandomLong(0,2). Оба семейства передают реальные аргументы0,2, даже где saved C теряет их.

Результаты0/1/2 вызывают virtual198(sequence,1,0): sequences26/27/28 при нулевом burst byte и29/30/31 при ненулевом. Прочие результаты не отправляют анимацию. Vptr читается после RNG, но старые gates не пересчитываются; после второго RNG iron/burst повторно не читаются. Таймеры здесь не записываются; отдельного boolean return contract нет.

## 0x10050e40 — CM16_GetItemInfo

Заполняет характеристики M16 и записывает его weapon ID в объект.

Thiscall(out), RET4, EAX=1; NULL guards отсутствуют. Все11 DWORD out в порядке layout: `[4,0,ptr("m16"),200,0,-1,S+classname,20,9,0,5]`. String handle0 означает сам S; сложение32-bit с wrap. Фактический порядок записей: out18 name, out08 ammo1, out0c max1, out10 ammo2, out14 max2, out1c clip, out00 slot, out04 position, out24 flags, W168=9, out20 ID, out28 weight. Для aliasing порядок нельзя заменять атомарным заполнением структуры. `m16` находится101b256c.

## 0x10050ec0 — CM16_Holster

При активном служебном состоянии очищает callback/флаги и отправляет серый fade, затем проигрывает holster-анимацию и задерживает следующую атаку игрока.

Thiscall(), RET. Если DWORD W140 ненулевой, сначала W78=0, W148=0,W140=0; затем cdecl10119c00(current P,&RGB(128f,128f,128f),.5f,0f,255,0), шесть аргументов, caller cleanup18h. W144 и существующий deadline не очищаются; это не вызов CancelThink. После fade fresh BYTE W200 выбирает sequence12 либо5; virtual198(sequence,1,0). После animation заново читает G/time и P. P308 получает f32(double(now)+double.5), константа101a1e48. ESI восстанавливается до double add; EAX остаётся последним P. Собственные weapon deadlines и BYTE iron state здесь не меняются.

## 0x10050f80 — CM16_ExitIronSights

Повторно читает настройки iron sights, отправляет сброс прицеливания и обновляет анимацию/таймеры.

Thiscall(), RET. Префикс разбирает четыре ключа в порядке `ironsight_forward`→W17c, `ironsight_right`→W180, `ironsight_up`→W184, `ironsight_zoom`→W188. Для каждого fresh P/S/W110 подаются в100dff70(key,S+script), RET8. Возвращённая строка полностью сканируется побайтно до NUL; ограничения длины/NULL guard нет. Пустая строка сохраняет прежнее поле. Непустая вызывает второй lookup того же ключа с fresh owner/pool/script; именно второй pointer конвертируется без повторной проверки пустоты. Первые три используют cdecl1016f5ec, результат ST0 записывается FSTP32; zoom использует cdecl1016b55e, полный EAX без clamp. Выход также перечитывает настройки, несмотря на нулевой сетевой payload. Saved C `wchar_t`/потерянные FP return не являются native контрактом.

Первое сообщение: MessageBegin(1,id[10226668]=IronSights,NULL,current P.edict), три WriteCoord(0), WriteByte(0), WriteByte(0), End. Второе: fresh recipient/id[102265cc]=CameraZoom, WriteCoord(350f), Byte0,Byte0,End. Pointer/ID каждого Begin читаются в момент его подготовки. Caller сохраняет/reuses аргументные stack words: первый Begin cleanup0c оставляет word для coord, второй Begin cleanup18, затем cleanup0c перед последним End. Это нельзя интерпретировать как дополнительные аргументы движка.

После сообщений fresh P.pev+274 получает90f до virtual198(20,1,0); BYTE W178=0 пишется после animation. Fresh G/time и P читаются после callback. f32(double(now)+double.3@101a1378) последовательно записывается W1d4,W1d0,W1cc. Из сохранённого P берётся pev.weaponanim+21c и заранее ставится на стек; затем fresh W.pev.edict передаётся GetModelPtr10223070 одним аргументом. Cleanup4 оставляет staged sequence. Результат model и staged sequence — два аргумента1000f390. Его ST0 duration складывается x87 с вновь прочитанным G/time и одним FSTP32 сохраняется W1d8. Animation mutation после staging не меняет уже переданный sequence. Здесь нет fixed duration, gates по старому iron state либо owner validity.

## 0x10051250 — CM16_EnterIronSights

Загружает текущие параметры прицеливания, передаёт их клиенту и включает iron state с отдельной анимацией.

Thiscall(), RET. Полный двухэтапный parsing/scan/conversion prefix идентичен описанному для Exit и прочитан отдельно в этом native теле. IronSights packet передаёт fresh W17c,W180,W184 по одному после каждого предыдущего engine callback, затем полный DWORD W188 в WriteByte и Byte1. Сужение zoom до байта выполняется engine boundary, локального mask нет. CameraZoom packet по-прежнему содержит350f,0,0, а не текущий zoom.

После второго End fresh W188 конвертируется как signed32 через MOVD/CVTDQ2PS в float32 и записывается fresh P.pev+274 (`vuser2.x`) до virtual198(18,1,0). Значение может быть отрицательным/большим; clamp отсутствует. Callback между сетевой записью zoom и этим чтением может дать различные значения payload и vuser2.x. BYTE W178=1 пишется только после animation. Три deadlines, staged weapon sequence, одноаргументный GetModelPtr, двухаргументный1000f390 и fresh-time x87 idle deadline имеют тот же точный порядок, что у Exit.

## 0x10051c70 — CM16_Precache

Кеширует обязательные и пользовательские модели, звуки оружия и при необходимости police player model.

Thiscall(), RET. Порядок: view `models/weapons/m16/v_m16.mdl`, world `models/weapons/m16/w_m16.mdl`, `models/null.mdl`. Первые три pending arguments очищаются12 bytes после чтения fresh W16c. Ненулевой custom W16c обрабатывается10116940; затем fresh W170 таким же адаптером. Каждый adapter имеет caller cleanup4. Далее `models/556shell.mdl`; полный EAX сохраняется W1fc до следующего model callback (`models/w_9mmclip.mdl`). Звуки идут `weapons/item_get.wav`, `weapons/m16/m16_cock.wav`, `weapons/m16/m16_magin.wav`, `weapons/m16/m16_magout.wav`. Шесть pending arguments очищаются24 bytes.

Только после этих sounds читается fresh rules pointer; перед virtual20 ESI уже восстановлен. Ненулевой rules и ненулевой полный результат требуют precache `police/models/weapons/m16/p_m16.mdl`. Последним всегда идёт `weapons/m16/m16_fire.wav`. Финальный POP ECX извлекает literal argument, EAX остаётся sound helper result, а не boolean. Custom model presence не отменяет обязательные defaults.

## 0x100527e0 — CM16_Spawn

Инициализирует M16, модели, burst mode, количество патронов и inventory script, затем передаёт управление общему FallInit.

Thiscall(), tail JMP1011d150. `weapon_m16`−fresh S записывается fresh W.pev.classname; вызывается virtual30 Precache. Fresh W170 выбирает default world либо S+custom handle для SetModel(current W.pev.edict,...). После SetModel V кешируется в EDX и удерживается до поздней записи V160; дальнейшего fresh W.pev для этой записи нет. W168=9,W158=15,W15c=666,BYTE W200=1 (старшие bytes сохраняются),W198=.75f.

Frags из cached V168 сравнивается COMISS с+0. JBE охватывает nonpositive и NaN. Ordered positive идёт в CVTTSS2SI: дробная часть отбрасывается, положительное<1 даёт0; masked infinity/out-of-range даёт80000000. Для остальных default ammo20; только ordered exact -2 через UCOMISS/LAHF/TESTAH44 дополнительно пишет clip W1e4=-666. NaN не равен -2. W1f4 — native m_iDefaultAmmo; это не общий clip assignment.

Если W110==0, цикл заново читает G/S и записывает `inventoryitems/weapons/weapon_m16.txt`−S. Нулевой результат повторяет цикл до проверки override, поэтому совпадение S с literal не спасает даже ненулевой W174. После выхода ненулевой W174 заменяет W110. Затем cached V160 получает raw DWORD99 (не float99), BYTE W13c=1, fresh S используется для W10c=default world−S независимо от custom model. POP ESI и tail FallInit. В промежутке между cache V и V160 нет external calls, но точный порядок памяти сохранён, а не заменён fresh accessor.

## Dependencies and limits

Все восемь исходных тел прочитаны целиком, не скопированы с Lantern/Flashlight. Уже REVIEW helpers (Deploy, ShowHint, config reader, model adapters, screen fade, sequence duration, FallInit) остаются support-only. Два CRT wrapper raw pins подтверждают1016f5ec→1016da44 и1016b55e→1016a01f; это не новый полный реверс CRT, locale/error semantics или исходников библиотеки. Message identity опирается на существующий network registry. Native Save/Restore CM16 не входят в эти восемь primary.

Fixtures интерпретируют actual objdump instructions с explicit external mocks; полный native DLL никогда не исполняется. Покрытие каждого instruction address не означает исчерпывающий перебор путей, реальную модель engine, compiler/source equivalence, полную x87/MXCSR exception semantics или проверку произвольного malformed config input. Exact raw/ASM/C evidence и самостоятельные expected contracts дополняют bounded execution.
