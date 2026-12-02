# CFade / env_fade: состояние сервера, wire эффект и финальные переходы карты

PASS230. Оригинальный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; семь новых полных C/native bodies, десять support bodies не пересчитываются. Статический анализ без запускаDLL/игры и без изменения ресурсов. Пакеты [multi-manager](../server-multi-manager/contract.md), [credits lifecycle](../server-credits-lifecycle/contract.md), [server-client-effects](../server-client-effects/contract.md) остаются неизменными.

T=объект, V=[T+4], G=[10223188], S=[G+98]. Адреса и offsets hex. duration хранится в V.dmg_take1dc, holdtime в V.dmg_save1e0; цвет V.rendercolor154..15c, alpha V.renderamt150. Tdc — локальное состояние 0/1/2, имя поля предложено по использованию, не взято из собственного save descriptor CFade.

## 0x10091cc0 — GetClassPtr_CFade

Полное 92-byte cdecl(pev) ensure-private factory размерe0h. NULL pev вызывает CreateEntity10222f9c, успех даёт edict+80. Existing edict.private7c возвращается в EAX без class check/Spawn/vptr rewrite; иначе PvAllocEntPrivateData10223044(edict, e0h), vptr101c19bc, object+4=pev. Failed CreateEntity оставляетNULL для dereference; failed allocation достигает[NULL+4]. Native EAX — объект, несмотря на void C.

RTTI COL101fce78, TypeDescriptor1021dfe4,`.?AVCFade@@`. Slots2c Spawn1009ea40,30 inherited1000df90,34 KeyValue10097500,38/3c base Save10018000/Restore10017f30,40 inherited1000df40,58 inherited context wrapper1000d9d0,5c state10094cb0,**e0 direct Think100a13e0**, e4 generic1000e2b0,**e8 direct Use100a96e0**. Scheduler4=10017110,8=1000e1f0. Нет собственных Save/Restore overrides в этой таблице; сохранность Tdc через другие пути этим утверждением не доказывается.

## 0x10094cb0 — CFade_GetState

Полное 7-byte thiscall, возвращает DWORD Tdc в EAX без преобразования, RET. Не проверяет activator, время, флаги, цвет, игрока или фактический клиентский fade. Значения не сводятся к boolean.

Inherited virtual58=1000d9d0 вызывает virtual5c без args и RET4 игнорирует переданный activator. Поэтому известный master helper, сравнивающий virtual58(A)==2, для CFade проверяет именно локальное Tdc==2. Это не доказательство завершённой отрисовки или того, что экран игрока уже очистился.

## 0x10097500 — CFade_KeyValue

Полное 212-byte thiscall(KeyValueData*), RET4. Два inline case-sensitive exact сравнения: duration(101c19a4) иholdtime(101c1ad8). Каждый вызывает atof1016f5ec(value), округляет ST0 вfloat32 и пишет соответственно V.dmg_take1dc или V.dmg_save1e0; затем handled+0c=1. Локального clamp, проверкиNaN/знака или единиц нет.

Неизвестный key передаётся base1000dba0(this, KV), не превращается вtarget. Source atof signature wchar_t* — артефакт декомпиляции; native передаёт исходныйvalue pointer. Полные CRT invalid/locale/overflow semantics не аттестованы здесь. Параметрыcolor/alpha/flags/target принадлежат обычному engine entity key path, не этим двум ветвям.

## 0x1009ea40 — CFade_Spawn

Полное 63-byte thiscall: последовательно freshV.solid10c=0, freshV.movetype108=0, freshV.effects118=0, freshV.frame134=0, Tdc=0. Effects обнуляется полностью — **не EF_NODRAW80** как у ряда других controllers. Нельзя копировать общий шаблон Spawn скрытой entity без этой разницы.

Нет SetOrigin/SetModel/Precache call, initial scheduling, screen message или callback-pointer writes. Think/Use работают через direct vtable overrides, а не T78/T80. Не сбрасываются duration/holdtime/color/alpha/spawnflags/target или nextthink. Сам факт Spawn не вызывает затемнение.

## 0x100a13e0 — CFade_Think

Полное 62-byte thiscall, direct virtuale0. Если state==1, сначала пишетstate2. Если при этом V.spawnflags&8==0, вызывает relative scheduler8 с текущим V.holdtime; еслиflag8 установлен — возвращается без нового расписания. При любом исходном state!=1 пишетstate0 и возвращается. Этот body не отправляет ScreenFade и не запускает targets.

Обычная последовательность послеUse: state1 → после duration state2 → после hold state0. Flag8 оставляетstate2 после первого Think, пока иной вызов/Use не изменит его. Внешний повторныйThink при2 даст0 даже сflag8. Нельзя пониматьstate2 как непременно конец эффекта; это отдельный server state. Hold перечитывается приThink, поэтому изменениеV междуUse иThink влияет на следующий срок. Zero/negative durations передаются scheduler без локальной коррекции; фактические engine frame callbacks не исполнялись.

## 0x100a96e0 — CFade_Use

Полное 251-byte thiscall(A, caller, type, value), RET10. Без state/useType gate: сначала Tdc=1 и relative scheduler8(current duration), затем перечитываетV/spawnflags. Вычисляет wireflags `((~sf)&1) | ((sf&2)?2:0) | ((sf&8)?4:0)`. Это FFADE_OUT1 при отсутствииspawnflag1, FFADE_MODULATE2 поspawnflag2, FFADE_STAYOUT4 поspawnflag8. Spawnflag4 — выбор адресата, не wire bit4. LONGFADE8 этим entity не выставляется; высокиеspawnflags игнорируются при создании wireflags.

При отсутствииspawnflag4 вызывает ScreenFadeAll10119c50(&V.color, V.duration, V.hold, CVTTSS2SI(V.alpha), wireflags), входнойA не читается. Приspawnflag4 **без NULL guard** разыменовываетA и вызываетA.virtuald4. Если0 — screen send пропускает; еслиненулевой — перечитываетV и вызываетScreenFadeOne10119c00(A, color, duration, hold, alpha, flags). Writer повторно проверяетvirtuald4, поэтому два вызова eligibility при успешной entity ветви — оригинальный порядок. State и первый scheduler call уже произошли до проверкиA. Null activator здесь не безопасный no-op. Caller, type, value полностью игнорируются.

После send или отказа eligibility вызывает thiscall10102a80(T, **activator=T**, type3, value0). Если собственныйV.target!=0, это FireTargets(S+target, T, T,3,0): **сам fade становится и activator, и caller**. Нет ожидания duration/hold/Think перед output. Targets вызываются даже если игрок не получил ScreenFade; исключение — abnormal failure до этой точки. Нет cooldown/remove/master gate; повторныйUse заново пишетstate1/расписание/сообщение/targets. Рекурсивный target может повторитьUse; защиты от такой reentry здесь нет.

Поддерживающий All строит одну fade структуру и обходит player slots1..freshmaxClients через10119680; writer пропускаетNULL иvirtuald4==0. Это серия individual MSG_ONE1, не одноbroadcast. Native virtuald4 здесь доказывает eligibility; нельзя без дополнительногоderived анализа считать его любой IsAlive/IsPlayer predicate. ВходнойtypeOFF тоже выполняет тот же эффект.

## 0x100aa6f0 — env_fade_ExportThunk

Полный 5-byte E9→10091cc0, PE exportordinal543. Расширенная C factory — Ghidra thunk expansion; native не содержит второй Spawn/Use implementation. Caller pev и возвращаемый EAX передаются фабрике.

Установлена цепь export→factory/RTTI→directUse/directThink/state. Общие helpers ScreenFade и base UseTargets ранее имели REVIEW; этим пакетом их число не увеличивается.

# Формат ScreenFade: время сервера и время в пакете не совпадают произвольно

Support10119cc0 строит16-byte локальную структуру:duration, hold сначала float32(value*4096), CVTTSS2SI, затем signed clamp int[0,65535], после чего float32 целого сохраняется в+0/+4. RGB отдельноCVTTSS2SI иlowbyte;alpha lowbyte входногоint;DWORDflags+8. Helper101166d0 не является clamp исходногоfloat до преобразования: invalid/overflow CVTTSS2SI даёт80000000 при обычных masked exceptions и далее0. Для нормальных конечных значений выше65535/4096, но ещё вint32 диапазоне, результат65535. Нельзя незаметно заменить этот порядок безопаснымfloat clamp.

Writer10119d40:MSG_ONE1, ID[10226720], originNULL, recipient.edict. SHORT durationWord, SHORT holdWord, SHORTflags, затем BYTE R, G, B, A;MessageEnd. ScreenFade size10 и ID binding закреплены в прежнемserver-client-effects. RGB/alpha не получают дополнительногоclamp0..255, значения сужаются. Duration/hold scheduler получает исходныеfloats, а wire — ограниченные слова. Экранные эффекты/гамма/alpha blending на клиенте здесь не запускались.

# Конкретные получатели c_cof_cabin

Тот же неизменный BSP изPASS228, raw entity snippets/ordered pairs и полныйhash закреплены для325,326,329,330,339,349,350. Условия таблицы: стандартное engine назначение keys/default0, обычный вызов Use, без runtime override. Byte predictions — вывод из native sender, не захват сетевого пакета.

|Index/name|Map duration / hold|spawnflags|ScreenFade words duration / hold / flags|RGB, A|
|---|---|---|---|---|
|325 fadeintowin|4 / отсутствует(default0)|отсутствует(default0)|16384 / 0 / 1|255,255,255,255|
|326 fadeinfromwin|1 / отсутствует(default0)|1|4096 / 0 / 0|255,255,255,255|
|329 fadeintowin2|4 / 2|8|16384 / 8192 / 5|255,255,255,255|
|349 fadeintowin22|3 / 666|8|12288 / **65535** / 5|0,0,0,255|
|350 fadefromcre2|1 / отсутствует(default0)|1|4096 / 0 / 0|0,0,0,255|

Для entity349 holdtime=666 не передаётся как666 секунд в16-битном слове: sender записывает ffff. Отдельно передаётся STAYOUT4. На сервере spawnflag8 после первого Think оставляет state2 и не планирует hold. У entity329 holdtime=2 также присутствует в сообщении, но второй Think не планируется по той же причине. SDK-имя STAYOUT не доказывает проверенную визуальную реакцию клиента. Все пять объектов используют All path, поскольку spawnflag4 у них отсутствует.

Связи из PASS229: multiwin324 вызывает fadeintowin325 в0 и fadeinfromwin326 в1. Multiend1 index318 вызывает fadeintowin2(329) в30 и fadefromcre2(350) в35; index315 вызывает fadeintowin22(349) в14 и тот же fadefromcre2(350) в18. Следовательно один fadefromcre2 получает события от двух ветвей. Каждый Use снова меняет состояние, планирует Think и отправляет сообщение. Это не два экземпляра fade и не одноразовый эффект. Времена считаются от фактического запуска каждого manager; порядок разных Think в одном кадре не установлен.

Дополнены два известных получателя без новых REVIEW:

* 339 scrolltext: cof_credits, message=/txtfiles/man_conclusion.txt, iuser1=20, без spawnflags. При обычных defaults Credits field1=1, путь=gameDir+message, field19=20, field20=0. В отличие от creditss347 с flag4, первый BYTE здесь1.
* 330 trigger_stats: cof_coop_stats, message=cof_manhunt_campaign, spawnflags1. По ранее разобранному Use100a24b0 назначает callback смены карты с delay30 и отправляет BeatCoop/CoopStats через существующий цикл игроков. Это применение прежнего контракта к данным карты, а не новый разбор того же метода.

Тексты txt/mp3/wav не изменялись и не интерпретировались как код.

# Проверки и остаток

Семь primary bodies, десять support C/ASM, все primary direct calls/branches, factory template,13 virtual slots, RTTI/export, два literal keys и семь точных BSP snippets сверяются без исполнения DLL. Wire stack, flags, quantization и порядок смены состояния закреплены semantic checkpoints. Проверки каталога сохраняют прежние REVIEW и проверяют идемпотентность генерации. Это анализ автора с отдельной реализацией PE mapper, не утверждение о втором аналитике или runtime паритете.

Остаток: клиентское смешивание/очередь/сохранение ScreenFade; фактический порядок кадров с другими эффектами; внешние KeyValue/default/save пути CFade; overrides eligibility адресатов; камеры, модели и audio из обеих multiend1. Серверный код связан с конкретными переходами карты; полный финальный cutscene ещё не объявляется восстановленным.
