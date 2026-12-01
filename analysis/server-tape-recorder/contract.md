# CTapeRecorder: interaction and persistent state

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять новых тел, 23 C и 23 native ranges с зависимостями. Игра и ресурсы не изменялись; запуск и запись сохранений не выполнялись.

Навигация: [свидетельства](evidence.json), [карточки](notes.json), [BlinkThink](../server-sprite-consumers/contract.md), [проверка GUI-инвентаря](../server-inventory-drop/contract.md), [ProFont/ScreenFade](../server-client-effects/contract.md), [клиент ProFont](../client-profont/contract.md), [протокол переключения меню](../menu/switching.md). Последний документ содержит также сведения о прежнем порте; настоящий пакет опирается на оригинальные адреса и байты, не утверждает совместимость реализованного порта с оригинальными save files.

`T` — this CTapeRecorder; `P` — private player после factory/resolver; `V=*(object+4)`; `G=*(10223188)`. Порядок callbacks и повторных чтений сохраняется. `virtual+8(delay)` — общий scheduler, не эквивалент безусловной прямой записи nextthink.

## Layout, state and protocol

RTTI `CTapeRecorder→CBaseAnimating→CBaseDelay→CBaseEntity`, mdisp=0; allocation110h, vtable101bc250. Сохранены первые 71 слота, не полная длина производного vtable. +2c Spawn1007c830, +30 Precache1007c730, +34 KeyValue1007c5b0, +38 Save1007c7d0, +3c Restore1007c790, +40 ObjectCaps1007c710. Use routed через базовый dispatch и private callback T+80, который Spawn назначает на1007c930; Blink callback T+78=1007c440 уже описан в Pass56.

Own save table10212f10, count4: m_useTime+104 TIME15, m_flGlintTime+100 TIME15, m_bTapeReminder+10c BOOLEAN12, custommessage+108 STRING1. Все count1/flags0. Базовые descriptors дают m_MoveWith+18, m_iLFlags+60, m_iStyle+64, m_pfnThink+78, m_pfnUse+80. Player table10217fe8 подтверждает m_bHasSaved BYTE+21d8 и m_iTapes INTEGER+1ef4. Имя m_bHasSaved не означает, что файл уже записан: TapeUse выставляет его и после первого информационного текста.

Важное распределение состояния: m_bHasSaved и m_iTapes принадлежат конкретному игроку; m_useTime и m_bTapeReminder принадлежат магнитофону и общие для его пользователей. Здесь нет per-player reminder map. На denied/no-tapes пути reminder не обнуляется. Own Restore восстанавливает reminder и оба TIME поля, не возвращает их к defaults.

Открытие меню: RegUserMsg("SaveLoad",-1) по literal101dae50, callback10223074, результат native100e6619→global102265d4. TapeUse отправляет MessageBegin(dest1,id=runtime[102265d4],originNULL,recipient=P.V.edict), BYTE0, STRING area, MessageEnd. Ghidra без аргументов у второго MessageBegin — потеря типизации; native формирует все четыре аргумента до ветвления. Area: ненулевое T.V.message или literal `Unknown area`. Нулевой string_t отличается от string_t пустой строки; latter не заменяется fallback. Затем black ScreenFade(duration0.1,hold10,alpha255,flags5).

ProFont helper10119810(P,text,style,0) использует style5 или style2, это не продолжительность в секундах. С учётом recipient virtual+d4 отправляет dest8, BYTE style, STRING text; если helper отклонил получателя, caller всё равно меняет свои флаги/таймеры. Подлинные локализованные строки сохранены как raw CP1251. В нескольких словах бинарник содержит byte60 (`), заменять его на букву при восстановлении данных нельзя без отдельного исследования оригинального font mapping.

## 0x1007c3e0 — CTapeRecorder_Factory

Фабрика CTapeRecorder возвращает имеющийся private pointer или выделяет 0x110 байт, записывает vtable101bc250 и ссылку на entvars.

Native cdecl(entvars*), RET, EAX=private pointer; decompiler void неверен на нормальном пути. NULL вход вызывает CreateEntity и на успехе V=edict+80. Из V+20c берётся containing edict, из edict+7c — существующая private data; если она есть, возвращается без RTTI/class check и перепривязки. Иначе PvAllocEntPrivateData(edict,110h), затем только `[S]=vtable`, `[S+4]=V`. Собственные timers/reminder этим телом не инициализируются.

CreateEntity failure оставляет NULL V перед доступом +20c; allocation failure ведёт к записи `[NULL+4]=V`. Это не безопасный nullable factory contract. Предположения о нулевой памяти принадлежат внешнему allocator, не восстановленному конструктору здесь.

## 0x1007cb90 — tape_recorder_ExportThunk

Экспорт tape_recorder, ordinal754, является пятибайтовым tail JMP в CTapeRecorder factory1007c3e0.

Bytes `e9 4b f8 ff ff` сохраняют ABI и результат factory. C-декомпиляция разворачивает factory повторно, но второй инициализации или отдельной логики экспорт не содержит.

## 0x1007c5b0 — CTapeRecorder_KeyValue

KeyValue распознаёт custommsg, movewith, skill и style, записывая соответствующие собственные/базовые поля; неизвестный ключ помечает необработанным без вызова base KeyValue.

Thiscall(KeyValueData*), RET4. Ключ читается из kv+4, значение kv+8, fHandled kv+c. Четыре сравнения полных NUL-terminated строк побайтовые и case-sensitive в порядке custommsg→movewith→skill→style. custommsg вызывает engine AllocString(value) и пишет T+108; movewith аналогично пишет T+18. skill вызывает atoi1016b55e(value)→T+60 (m_iLFlags), style→T+64 (m_iStyle). Каждый match пишет fHandled=1 после преобразования и возвращается. Miss пишет fHandled=0 и возвращается.

Нет trim, case folding, NULL/length guards, ограничения целого, проверки AllocateString result или назначения m_useTime/reminder. skill здесь не меняет CVAR difficulty: это базовое поле фильтра сущности. Пустое custommsg сохраняется как результат AllocString; дальнейший выбор подсказки проверяет raw string_t на ноль, не длину текста.

## 0x1007c710 — CTapeRecorder_ObjectCaps

ObjectCaps возвращает 0x0a без parent; с parent сохраняет только его бит2 и всегда добавляет бит8.

Thiscall без stack arguments. При T+14!=NULL вызывает parent.virtual+40, затем `(result&2)|8`; без parent `(2|8)`. В отличие от CSprite parent result здесь влияет на результат. Собственные spawnflags и предыдущий local caps не читаются. По SDK бит8 соответствует impulse use, но runtime dispatch взаимодействия остаётся общей логикой engine/entity.

## 0x1007c730 — CTapeRecorder_Precache

Precache загружает собственную модель или models/tape_recorder.mdl, затем glow01 и три звука сохранения.

Thiscall без аргументов. Если V.model==0, SafePrecache10116990 получает literal101b4ac8; иначе G.strings+V.model. Следом всегда SafePrecache("sprites/glow01.spr"), SafeSound10116a30("save/save_no.wav"), затем save_yes.wav и save_sequence.wav. Результаты helpers игнорируются. Это загрузка ресурсов, не воспроизведение звука; TapeUse сам эти звуки не вызывает. Ресурсы и их данные не заменялись.

## 0x1007c790 — CTapeRecorder_Restore

Restore сначала восстанавливает CBaseAnimating, затем четыре поля CTapeRecorder, возвращая результат ReadFields.

Thiscall(restore*), RET4. Base call1000ea60(this,restore) с EAX0 приводит к немедленному возврату нуля. Иначе this=restore для `10117010("CTapeRecorder",T,10212f10,4)`, EAX возвращается без нормализации. Нет собственного Spawn/Precache, сброса reminders, таймеров или нового назначения callbacks после read. Действия базового restore принадлежат отдельному контракту; здесь их не следует дублировать.

## 0x1007c7d0 — CTapeRecorder_Save

Save сохраняет базовый CBaseAnimating, затем собственный именованный блок с use/glint time, напоминанием и custommessage.

Thiscall(save*), RET4. Base1000eaa0 EAX0→return0; иначе после base читает свежий V.targetname и G.strings, выбирает ненулевой targetname либо classname для display name. Вызывает this=save, `1011adc0(display,"CTapeRecorder",T,10212f10,4)` и возвращает EAX writer. Это сериализация состояния entity, не действие пользовательского меню сохранения, и она не уменьшает кассеты.

## 0x1007c830 — CTapeRecorder_Spawn

Spawn устанавливает модель и положение магнитофона, задаёт bounding box, при разрешении опускает на пол и подключает TapeUse/BlinkThink.

Thiscall без stack arguments. Сначала virtual+30 Precache. По свежему V.model выбирает custom model либо models/tape_recorder.mdl и SetModel(V.edict,path). Затем `10119fe0(T,&fresh V.origin)` с двумя cdecl аргументами; C-декомпилятор пропустил их. Этот helper вызывает engine SetOrigin, с дополнительной player-specific ветвью по virtual+d0. Далее fresh V.solid=2; SetSize wrapper1011a030(V,mins(-10,-6,-0.5),maxs(10,6,0.5)).

Если spawnflags&2==0, V.origin.z=ADDSS(z,1.0), затем engine DropToFloor(fresh V.edict), результат игнорируется. При флаге2 не меняет Z и не вызывает DropToFloor. После этого T.use+80=TapeUse1007c930; virtual+8(1.0); fresh V загружается, T.think+78=BlinkThink1007c440; V.renderfx=0xa7. Порядок scheduler перед записью think важен и сохранён. Movetype, effects, animation fields, m_useTime, m_flGlintTime, m_bTapeReminder собственный Spawn не обнуляет.

## 0x1007c930 — CTapeRecorder_TapeUse

TapeUse проводит игрока через первую подсказку и проверку кассет на difficulty4, затем посылает SaveLoad(mode0,area) и ScreenFade; собственный cooldown составляет одну либо две секунды в зависимости от ветви.

Thiscall(activator,caller,useType,float value), RET10h, экспорт ordinal316. Caller/useType/value игнорируются: нет ShouldToggle и различия ON/OFF/SET/TOGGLE. NULL activator→return; ordered T.m_useTime>G.time→return; затем activator.virtual+d0 должен вернуть nonzero. Равенство cooldown текущему времени и NaN не блокируют. После разрешения вызывает player factory/resolver100125e0(activator.V), сохраняет результат P и использует без дополнительной NULL-проверки. Все ранние возвраты проходят security cookie и не меняют cooldown.

Если BYTE P.m_bHasSaved==0, выбирает текст: spawnflags&1 имеет приоритет и даёт literal101bc3e0; иначе custommessage!=0 даёт G.strings+custommessage, иначе literal101bc460. Через10119810(P,text,style5,broadcast0) показывает вводную подсказку, затем P.m_bHasSaved=1 независимо от того, отправил ли helper сообщение. После callback fresh G.time+1.0→T.m_useTime, return. Difficulty, tapes и открытие меню на этой первой ветви не проверяются. Флаг1 не запрещает использование магнитофона и не является одноразовым save flag.

Если P.m_bHasSaved!=0, читает engine CVarGetFloat("difficulty"), FSTP32 и сравнивает ordered equality с4.0. Любое другое значение, включая NaN, сразу идёт в открытие меню. При difficulty==4 требует DWORD P.m_iTapes!=0, не строго >0, и success `100e2240(P,"inventoryitems/cassettetape.txt",0)`. Второй аргумент0 означает поиск GUI inventory name без удаления; слоты ограничены общей inventory-функцией. Здесь нет расхода кассеты и отрицательное число само по себе не отвергается.

Если difficulty4 проверка провалилась, ProFont(P,literal101bc4c8,style2,0), затем fresh G.time+2.0→T.m_useTime. P.m_bHasSaved и T.m_bTapeReminder на этой ветви не меняются. Если проверка прошла, но BYTE T.m_bTapeReminder==0, повторно читает P.m_iTapes. При exactly1 форматирует literal101bc4ec без variadic integer; иначе literal101bc524 с signed `%i` и текущим count. Destination — local128-byte buffer, formatter1001f160, результат игнорируется. T.m_bTapeReminder=1 записывается ДО ProFont(P,buffer,style2,0); после callback fresh G.time+1.0→cooldown и return. Нет меню в тот же вызов. Reminder общий для T, не привязан к показавшему его игроку.

Открытие меню происходит для difficulty!=4 либо при difficulty4 с пройденными tape gates и уже ненулевым reminder. Сначала формирует reliable dest1 SaveLoad: recipient=P.V.edict, originNULL, ID runtime[102265d4], BYTE0 и area STRING. Выбор наличия T.V.message производится до MessageBegin; для ненулевой ветви после Begin/WriteByte перечитывает G.strings и T.V.message для actual string. Пустая fallback ветвь использует "Unknown area". После WriteString и MessageEnd вызывает10119c00(P,&zeroVector,0.1f,10.0f,255,5). Затем T.m_bTapeReminder=0, P.m_bHasSaved=1, fresh G.time+2.0→T.m_useTime.

Нет локальных save-file I/O, server save command, decrement m_iTapes, InventoryRemove, sound playback, target firing, respawn или проверки фактической записи на диск. Имя m_bHasSaved и отправка SaveLoad не доказывают успешное сохранение: дальнейший UI/action path — отдельная часть реверса. Нет отката уже выставленных flags после отказа транспорта/effect helper; callbacks выполняются до последних timer stores. Snapshot P сохраняется, а current time читается после сообщений, поэтому нельзя передвинуть cooldown computation в начало функции.
