# Telescope, cancel marker и checkbrush — PASS108

Статический анализ server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 21 новый адрес, полный сохранённый C и native; вспомогательные9 тел и3 окна регистрации сообщений. Игра не запускалась. evidence.json закрепляет исходные файлы, native bytes, PE exports, RTTI, vtables, строки и save descriptors. Поддержка partial-pass — сохранённый вывод REA/Ghidra, не оригинальные исходники. Где decompiler разворачивает экспортный thunk, приоритет у native диапазона.

B — CCheckBrush; T — CTelescope; C — CCofTelescopeCancel; V=this.pev(+4); A — activator; P — результат player factory100125e0(A.pev). Это get-or-create private data, не безопасный cast. Все3 Use имеют4 stack args и RET16, caller/useType/value не используются. Этот пакет связывает два ЧИТАТЕЛЯ P.m_iKeypadNumber(+2040); генераторы100a8e80 и100b0eb0 уже имеют REVIEW в menu/switching.md и server-generic-monster-lifecycle/contract.md, поэтому не считать их снова незакрытыми адресами.

## Поля, протокол и границы

| Объект | Поле | Подтверждение |
|---|---|---|
| B | +17c m_sMaster | save string_t1 |
| B | +180 m_flNextUse | save type15 TIME |
| B | +184 m_flNextCheck | save type15 TIME, хотя Use прибавляет как интервал |
| T | +dc m_pPlayer | EHANDLE type4 |
| T | +e4 m_pView | EHANDLE type4 |
| T | +ec m_vOriginalAngles | vector type7 count1 |
| P | +2040 m_iKeypadNumber | PLAYER descriptor integer10 |
| P | +370 | EHANDLE текущего T по native Set(handle,T/NULL); исходное имя не установлено |

PLAYER table10217fe8 (207 записей) не содержит отдельного descriptor по370; это не доказывает отсутствие другого слоя сериализации. T сохраняет два EHANDLE с serial и вектор, но Use по ним не гарантирует valid private data после каждого callback. ResolveEdict10017ba0 проверяет pointer/serial, не edict.free или private pointer;100177a0 возвращает edict.private data. Set10017740(T,NULL) очищает pointer+serial; Set(nonNULL) берёт edict из pev.containing и его serial.

Обычные поля entvars: armorvalue+164 используется T как активность; armortype+168 — как запрет повторного входа; body+114 — одноразовая подсказка; message+1d8 — имя view target; vuser2.x+274 получает35/90. Не переименовывать +274 в стандартное поле FOV: wire CameraZoom и потребитель этого custom поля — разные уровни. Углы target — V+50/+54/+58.

| Сообщение | Регистрация | Вход | Выход |
|---|---|---|---|
| CameraZoom (102265cc) | variable -1 | COORD350, BYTE1, BYTE1 | COORD350, BYTE0, BYTE1 |
| Scope (102265fc) | fixed1 | BYTE2 | BYTE0 |
| Telescope (10226630) | variable -1 | SHORT target edict index, 3 SHORT углов | SHORT -1, 3 SHORT углов |

Все MSG_ONE игроку. Telescope отправляется только при valid T.m_pView; angles берутся из ТЕКУЩЕГО target каждый раз, float→int через CVTTSS2SI, затем WriteShort. Сохранённый m_vOriginalAngles при выходе здесь не восстанавливается. CameraZoom350 — значение координатного writer, не доказанная величина угла обзора. Клиентский decoder/render/движение мыши ещё отдельно. Нет SetView в этих телах.

## 0x10028920 — CCheckBrush_GetOrCreatePrivateData

Фабрика CCheckBrush выделяет188h байт, ставит vtable101abfd0 и pev+4; существующий edict+7c private data возвращает без проверки класса. RTTI .?AVCCheckBrush@@ связывает все local virtual methods пакета.

При NULL V вызывает CreateEntity и использует edict+80h. При NULL edict/private вызывает AllocEntPrivateData; явно только vtable/pev, без Spawn и инициализации полей таймера. Ошибки не защищены: CreateEntity failure оставляет NULL V для dereference; allocator failure XOR EAX затем write[EAX+4]. Native ABI cdecl entvars* -> pointer.

## 0x10028d90 — trigger_checkbrush_ExportFactoryThunk

PE export trigger_checkbrush — единственный JMP10028920. Native5 байт E9; сохранённый C разворачивает фабрику, но отдельного исполняемого constructor body здесь нет.

Передаёт entvars* и результат без собственных Spawn/Use/проверок. PE name/ordinal/RVA и rel32 закреплены независимо от decompiler symbol.

## 0x10028980 — CCheckBrush_KeyValue

Три case-sensitive ключа: usesound -> AllocString(value) в V.noise(+1ec), master -> AllocString в B17c, checkdelay -> float(atoi(value)) в B184. Каждый ставит handled+с=1. Неизвестный ключ передаёт CBaseToggle_KeyValue10102480; RET4.

Checkdelay не использует atof: дробная часть отбрасывается parser, отрицательные значения допускаются локально. При Spawn ровно нулевое значение заменяется2.0. Указатели KeyValueData/key/value принимаются без guards. Master может далее использовать inversion/контекстный синтаксис helper10119060; это не простой boolean field.

## 0x10028aa0 — CCheckBrush_ObjectCapsImpulseUse

При ненулевом B+14 вызывает parent/move-with virtual ObjectCaps(+40), отбрасывает его результат и всегда возвращает EAX8 (FCAP_IMPULSE_USE).

Это не OR с parent caps. Возможные побочные эффекты callback остаются; собственных проверок расстояния/видимости нет. Constant8 и conditional virtual call закреплены native.

## 0x10028ac0 — CCheckBrush_PrecacheUseSound

Если V.noise(+1ec)!=0, вызывает sound-precache10116a30(STRING(noise)); иначе ничего. This используется только для pev; без воспроизведения звука или изменения таймера.

Строка не нормализуется, существование ресурса не проверяется локально. Spawn вызывает этот virtual слот, а Use использует тот же noise для EmitSound.

## 0x10028af0 — CCheckBrush_RestoreFields

Restore сначала базовый10017f30, при0 сразу return0; иначе reader10117010("CCheckBrush",B,1021203c,3). Возвращает reader result, RET4.

Сохраняемый layout:180 m_flNextUse TIME15,184 m_flNextCheck TIME15,17c m_sMaster string1; count1/flags0. Хотя184 используется как длительность, оригинальный descriptor именно TIME, не FLOAT. Здесь не происходит повторного Spawn/default2, показа текста или precache.

## 0x10028b30 — CCheckBrush_SaveFields

Save вызывает базовый10018000, прекращает при0; затем writer1011adc0(diagnostic name,"CCheckBrush",B,1021203c,3). Name=STRING(targetname), если V1d0!=0, иначе STRING(classname V0). RET4 возвращает writer result.

Два TIME и master serialизуются собственным блоком; noise/message/геометрия — в базовом entvars. Не исправлять оригинальный type15 для184 по интуитивному смыслу интервала. Никаких callbacks Use/targets/таймера в Save нет.

## 0x10028b90 — CCheckBrush_SpawnSolidBrush

Spawn вызывает virtual Precache; ставит SOLID_BSP4 и MOVETYPE_PUSH7. Затем SetOrigin helper10119fe0(B,&V.origin), SetBounds1011a030(V,&V.mins,&V.maxs), engine SetModel(V.edict,STRING(V.model)) в этом порядке. B180=0, при ordered B184==0 назначает2.0, V.frame(+134)=0.

Не устанавливает EF_NODRAW и не делает SOLID_TRIGGER: несмотря на classname trigger_checkbrush, native создаёт solid brush для Use. SetModel следует ПОСЛЕ SetBounds, поэтому не переставлять вызовы при восстановлении. Ненулевой/отрицательный delay сохраняется; unordered compare не даёт default2. Ни body, ни код игрока, ни callback pointers здесь не меняются.

## 0x10028c40 — CCheckBrush_UseShowTextOrKeypadHint

Use требует A!=NULL и A.IsPlayer, затем Master_IsTriggeredWithInversionAndContext(B17c,A)!=0. Native COMISS B180,time + JA блокирует только B180>time; после прохождения всегда получает P=100125e0(A.pev), проверяет P. Ошибочная группировка условия Ghidra не означает обход factory при B180<time.

Если spawnflags bit1=0: ProFont(P,STRING(V.message),5,0), без локальной проверки message!=0. Если bit1=1 и P2040!=9999: форматирует в256-байтный stack buffer CP1251 "Не желаю смотреть это снова... %i ...Ну, и что мне это даёт?" с текущим кодом, затем ProFont(P,text,5,0). При code9999 текст пропускается, но последующие звук и cooldown всё равно исполняются.

При noise!=0: EmitSound(A.edict,channel0,STRING(noise),volume1,attenuation0.8,flags0,pitch100). После callbacks заново читает global time и B184, присваивает B180=time+B184. Код/type не пишет и не вызывает targets/RemoveEntity. При failure guards/master/cooldown/P не обновляет таймер. При masked unordered COMISS JA не срабатывает; точное FP exceptional поведение зависит от runtime MXCSR, не эмулировалось. Нулевой/несуществующий master helper допускает, ~ инвертирует state==2, скобки меняют context: см. server-targets, не заменять на наличие entity.

## 0x1007d160 — CTelescope_GetOrCreatePrivateData

Фабрика CTelescope выделяет F8h байт, vtable101bc660, pev+4; reuse edict.private не проверяет тип. RTTI .?AVCTelescope@@; собственные handles dc/e4 и original angles ec не инициализируются явными инструкциями фабрики.

NULL-V/CreateEntity/edict+80h и allocator failure-path с записью[EAX+4] подтверждены native. Spawn не вызывается. Save/Restore descriptors и Use отдельно задают смысл layout; нельзя считать возврат фабрики доказательством валидных handle.

## 0x1007d830 — cof_telescope_ExportFactoryThunk

PE export cof_telescope — JMP1007d160, native5 байт. Передаёт entvars* и pointer result без открытия телескопа или Spawn.

Развёрнутый Ghidra C не отражает размер thunk; семантика constructor в1007d160, параметры перехода проверены raw PE и rel32.

## 0x1007d1d0 — CTelescope_ObjectCapsDiscardParent

Если T+14!=NULL, вызывает parent virtual ObjectCaps(+40); затем безусловно возвращает EAX0.

Parent result не наследуется и не OR-ится; собственный FCAP_IMPULSE_USE отсутствует. Это не доказывает недостижимость Use: map trigger/другие callers могут вызывать virtual Use независимо от ObjectCaps.

## 0x1007d1f0 — CTelescope_PrecacheNoOp

Precache — ровно RET0 (C2 00 00), без reads/writes/calls. Отдельный vtable slot CTelescope+30 указывает именно сюда.

Не загружает модель/overlay/sound. Ресурсы UI принадлежат другим путям, и из пустого server Precache нельзя выводить отсутствие клиентских ресурсов.

## 0x1007d200 — CTelescope_RestoreHandlesAndAngles

Restore вызывает базовый10017f30; при0 возвращает0, иначе reader10117010("CTelescope",T,10212f60,3), RET4.

Три descriptor: m_pView+e4 EHANDLE4, m_pPlayer+dc EHANDLE4, m_vOriginalAngles+ec VECTOR7; count1/flags0. Это сериализация двух8-байтных handles и12-байтного вектора, не трёх указателей. Не возвращает управление игроку и не переотправляет сообщения UI.

## 0x1007d240 — CTelescope_SaveHandlesAndAngles

Save вызывает базовый10018000; при успехе writer1011adc0 с diagnostic STRING(targetname)/fallback STRING(classname), блоком CTelescope, this, table10212f60,count3. Возвращает writer result, RET4.

Сохранённые original angles не означают, что Use восстанавливает их на выходе: такого store в Use нет. Armorvalue/armortype/body лежат в entvars и в этих3 custom descriptors не продублированы.

## 0x1007d380 — CTelescope_SpawnHidden

Spawn вызывает virtual Precache, затем SOLID_NOT0, effects=EF_NODRAW80h, MOVETYPE_NONE0. Effects присваивается, не OR.

Не сбрасывает armorvalue/armortype/body, handles или original angles; не вызывает SetModel/SetSize/SetView. Штатный Precache — no-op1007d1f0. Повторный Spawn не является reset состояния телескопа по этому телу.

## 0x1007d430 — CTelescope_UseToggleViewOrReadCode

Use требует A!=NULL, A.IsPlayer и P=100125e0(A.pev)!=NULL. Если V.armortype!=0 (включая unordered) и V.armorvalue ordered==0, лишь форматирует текущий P2040 в128-байтный buffer: "Хмм. На доске написано: %i.", ProFont(P,text,5,0), return. Sentinel9999 не исключается. Это показ подсказки после запрета повторного входа, не генерация/проверка кода.

Обычный путь сначала SetEHANDLE(T.dc,P), то есть перезаписывает прежнего владельца до определения вход/выход. Если V.message!=0 и T.e4 не проходит serial-valid check, ищет10118590(NULL,STRING(message)): special name или literal targetname. При найденной entity сохраняет её angles12 байт в T.ec и SetEHANDLE(T.e4,entity). Имеющийся valid handle не обновляется даже при смене message; тип найденной entity не проверяет. При body==0 показывает одноразовую CP1251 инструкцию ИСПОЛЬЗОВАТЬ/ЛКМ/МЫШЬ и ставит body1. Затем armorvalue=float(ordered old armorvalue==0): ноль ->1, неноль/NaN ->0.

ВХОД (новое armorvalue1): CameraZoom(COORD350,BYTE1,BYTE1), Scope(BYTE2), resolve(T.dc).pev.vuser2.x(+274)=35.0; EnableControl(P,0); через повторный resolve/factory записывает EHANDLE P+370=T. EnableControl OR-ит FL_FROZEN1000h, копирует velocity из global10222f34 и очищает активный sprint flag/counter при необходимости; runtime значение global vector не извлекалось из файла (zero-fill storage). Если T.e4 valid, отправляет Telescope(SHORT targetIndex,SHORT trunc(angle.x),SHORT trunc(angle.y),SHORT trunc(angle.z)). Если target отсутствует, сообщения CameraZoom/Scope, поле35, freeze и P370 всё равно уже установлены.

ВЫХОД (новое armorvalue0): CameraZoom(350,0,1), Scope(0), resolve(T.dc).pev.+274=90.0, повторным resolve/factory очищает P+370, EnableControl(P,1). При valid view handle отправляет Telescope(-1,три текущих угла target). Не восстанавливает T.ec, не очищает T.dc/e4, не сбрасывает body/armortype. EnableControl1 снимает FL_FROZEN1000h, прежний control/FOV/custom35 state не сохраняется. Порядок очистки handle/EnableControl отличается от входа и закреплён native.

Callbacks и handle resolves многократные; после resolve не всегда есть NULL private guard. Нет exclusivity/player-owner сравнения, поэтому второй игрок может перезаписать T.dc и переключить общую armorvalue, оставив прежнего игрока с прежним состоянием — это локальное следствие последовательности, не проверенный multiplayer сценарий. Нет server SetView, targets, звука или native проверки input/useType. Потребитель P+370, мышь/выход ЛКМ и клиентская камера должны быть разобраны отдельно; текст инструкции сам по себе их не доказывает.

## 0x1007d0a0 — CCofTelescopeCancel_GetOrCreatePrivateData

Фабрика CCofTelescopeCancel выделяет DCh байт, ставит vtable101bca20 и pev+4, возвращает существующий private data без проверки класса. RTTI связывает Spawn1007d2a0 и Use1007d3c0.

Стандартные NULL-V CreateEntity/edict+80h, edict+7c reuse и AllocEntPrivateData; failure paths не защищены, allocator NULL приводит к write4. Не хранит handle телескопа и не вызывает его Use/выход. Имя класса Cancel не определяет автоматически функцию отмены.

## 0x1007d850 — cof_telescope_cancel_ExportFactoryThunk

PE export cof_telescope_cancel — JMP1007d0a0, 5-байтовый rel32. Собственных callbacks/выхода из view нет.

Ghidra разворачивает фабрику в псевдокоде; raw native подтверждает только переход. Map classname связан через PE, не выведен по соседству функций.

## 0x1007d2a0 — CCofTelescopeCancel_SpawnHidden

Spawn вызывает virtual Precache, затем solid0/effects80h/movetype0. Не выбирает target и не меняет чужую активность/armortype.

Этот класс использует базовые Save/Restore10018000/10017f30 и KeyValue1000dba0, собственного custom table здесь нет. Никакого forced exit/current player state в Spawn. Присваивание effects полное.

## 0x1007d3c0 — CCofTelescopeCancel_UseMarkTargetCodeReadable

Use требует A!=NULL, A.IsPlayer и ненулевой P=factory(A.pev), затем V.message!=0. Находит entity10118590(NULL,STRING(message)); при успехе ставит found.pev.armortype(+168)=1.0, больше ничего.

Не вызывает CTelescope::Use, не очищает handle игрока, не возвращает control, не отправляет сообщения, не проверяет classname найденной entity. Если это T, при активном armorvalue следующая обычная Use всё ещё может выполнить выход; когда armorvalue станет0, последующие Use показывают код вместо входа. На других типах entity просто меняет armortype. Это точное локальное действие, несмотря на название Cancel. RET16, остальные Use args игнорируются.

## Следующие связи и очередь

21 local body закрыт. Следующие обязательные связи телескопа: потребитель P+370, Mouse/USE/ATTACK exit, клиентские CameraZoom/Scope/Telescope handlers, view target angular update/restore и дополнительные death/disconnect/lifetime paths. ryesno fuser3 consumers из PASS107 ещё не закрыты. Генераторы100a8e80/100b0eb0 уже REVIEW, здесь только уточнено место их кода в общей цепочке; их прежние карточки не переписывались. Повторный обзор expanded native для100a8e80 возможен как углубление существующей карточки, не новый файл. Полнота saved corpus отдельно от всей игры.
