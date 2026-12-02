# CCoFMDLCutscene: создание, параметры, отложенная цель и persistence

Статический разбор восьми новых адресов оригинальной server `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны полные сохранённые C и native ranges; 11 C / 11 ASM включают три ранее разобранных helper, не добавляемых в REVIEW. Экспорт cof_mdlcutscene — отдельный пятибайтовый thunk к factory, а не вторая реализация её логики. Игра и DLL не запускались, ресурсы не изменялись. Имена без PE export — аналитические.

Offsets/addresses/masks ниже hex; количество элементов, float и время decimal. `T` — controller ECX, `V=[T+4]`, `G=[10223188]`. Главная связь: [Use/StartNextAnimation и камеры](../server-camera-cutscene/contract.md). Для persistence: [BASE и ENTVARS](../server-parent-tree/contract.md), [serializer](../server-serializer/contract.md). Настоящие исходники, полная работоспособность сохранений и визуальное поведение не заявляются.

RTTI: CCoFMDLCutscene table101c7c7c, COL101fe3e4, type descriptor1021e7d4. Slots2c=Spawn1009d160,30=Precache10099180,34=KeyValue10095920,38=Save1009ace0,3c=Restore1009a490,e8=Use100a4670. Slot8=1000e1f0 — относительный scheduler wrapper, не непосредственный синхронный вызов think. Native собственная таблица10213d30 содержит m_iNumAnimations int+3ec, m_cAnimation string_t[33]+368, m_iCurrentAnimation int+3f0, flags0 у всех. Storage array заканчивается перед3ec; KeyValue поддерживает только индексы1..30.

## 0x1008ffe0 — CCoFMDLCutscene_GetOrAllocatePrivate

Получает существующий private object либо выделяет0x3f4 bytes (1012 decimal) и записывает vtable CCoFMDLCutscene/pev. Cdecl(entvars*), plain RET; EAX при обычном успешном пути — private pointer. Это allocation/factory, без вызова Spawn, Precache или C++ конструктора.

При входном entvarsNULL вызывает CreateEntity10222f9c; nonNULL edict→E=edict+80. Если engine возвращаетNULL, E остаётсяNULL и далее читается[E+20c], без безопасного NULLreturn. При E.edict!=NULL и его private+7c!=NULL возвращает существующий pointer без изменения vptr/pev и без проверки класса, размера или состояния. Декомпилятор объединяет эту ветку с iRam00000004 ошибочно; native JNE10090039 минует запись+4.

Иначе PvAllocEntPrivateData10223044(edict,3f4). При nonNULL результате P: [P]=101c7c7c, [P+4]=E, RET. Других инициализаций в этом теле нет: не обнуляет animations/count/current/euser1 и не доказывает zero-fill allocator. При allocationNULL исполняет XOR EAX,EAX и MOV[EAX+4],ESI — исходная запись по адресу4, а не корректный отказ. Нулевой edict также передаётся allocator без собственного запрета.

## 0x100aa460 — cof_mdlcutscene_ExportFactoryThunk

PE export ordinal472 `cof_mdlcutscene`: только JMP1008ffe0, пять native bytes. Наследует cdecl factory ABI/return и все failure/reuse условия1008ffe0; не вызывает Spawn самостоятельно.

Сохранённый Ghidra C разворачивает factory тело под этим адресом, но машинный диапазон100aa460..100aa464 содержит только tail jump. В справочнике это второй адрес/файл для навигации по экспортам, а не независимый восстановленный алгоритм. Export spelling подтверждён native EAT/name table.

## 0x1009d160 — CCoFMDLCutscene_Spawn_InitializeAndQueueTarget

Инициализирует невидимый несолидный контроллер, при наличии message планирует GetTargetEnt и поднимает signed current ниже1 до1. Thiscall/no stack arguments/plain RET; вызывает virtual Precache до остальных действий. Return не является согласованным bool.

Затем10119fe0(T,&T.V.origin): relink **самого T в собственном origin**. Это уточнение скрытых Ghidra arguments, не телепортация игрока. Свежий V.solid(+10c)=0, затем свежий V.effects(+118)=80 полной заменой DWORD, не OR. V.v_angle(+74..7c) получает runtime shared vector10222f34..3c. Эта область PE не raw-backed; без runtime не утверждается, что вектор всегда нулевой. V.angles(+50) здесь не меняется.

Renderfx(+160) сохраняется только при точном значенииb8, иначе становится46. Если свежий V.message(+1d8)!=0, сначала T.think(+78)=GetTargetEnt10094d30, затем virtual8(T,2.0f). При message0 существующий think/nextthink не очищается. После возможного scheduler callback сравнивает свежий DWORD T3f0 signed с1; при <1 пишет1, иначе сохраняет, включая значения выше размеров array. T3ec и33 string_t slots не сбрасываются. Ни model assignment, ни создание/привязка player camera, ни старт первой анимации в Spawn отсутствующих внешних вызовов не подразумеваются.

## 0x10099180 — CCoFMDLCutscene_PrecacheModel

Если V.model(+b8) string_t ненулевой, вызывает10116990(G.stringBase+model); при нуле возвращается. Thiscall/no arguments/plain RET. Не присваивает модель entity и не проверяет результат precache.

Поведение support10116990 подтверждено native: NULL/пустое имя→AlertMessage type1; имя, начинающееся `*`,→EAX0 без precache. Иначе LoadFileForMe(name,NULL) slot95; nonNULL buffer→FreeFile slot96, затем PrecacheModel slot0 с исходной строкой. Отсутствующий файл→0. По завершении Precache10099180 не нормализует EAX и не превращает его в доказательство успешного Spawn. Engine filesystem/search-path/cache поведение отдельно.

## 0x10095920 — CCoFMDLCutscene_KeyValue_AnimationSlots

Обрабатывает ровно case-sensitive ключи `animation1`..`animation30`: сохраняет AllocString(value) в соответствующий slot и отмечает KeyValueData.handled=1. Thiscall ECX=T, stack KeyValueData*, RET4 decimal. Первый pointer key из K+4 кешируется в EBX; value читается из K+8 на успешном пути. NULL K/key/value и длины строк не проверяются.

Ключи1..3 сравниваются inline unsigned bytes, включая завершающий NUL;4..30 вызывают1000aba0(key,literal), который возвращает1 только при полном побайтовом равенстве. Никаких numeric parse, case folding, prefix match или поддержки `animation01`, `animation0`, `animation31/32` нет. После всех30 отказов вызывает base1000dba0(T,K); parent обработка неизвестного ключа сохраняется, локальный handled при этом не назначается. Полный branch→literal→slot→counter index сохранён в evidence.key_branches.

Для любого распознанного N вызывает engine AllocString10223054(K.value), затем DWORD[T+368+4*N]=EAX, DWORD[K+c]=1. Для всех N, **кроме13**, после этого INC DWORD[T+3ec]; ветка13 (store10095c4b, handled10095c51, RET10095c5c) пропускает INC. Это оригинальная асимметрия, подтверждённая native, а не пропуск декомпилятора. Counter является числом обработанных учитываемых вызовов, не максимальным индексом и не количеством уникальных непустых slots.

Повторная запись одного key снова заменяет string_t и снова увеличивает counter (кроме13); пустое value тоже не исключается. Возврат AllocString0 не проверяется. Нет сброса array, дедупликации, проверки последовательности индексов, clamp counter или собственного изменения current. INC использует32-bit wrap; последующий StartNextAnimation сравнивает current/count signed. При последовательных единственных keys1..30, исходном count0 и отсутствии сторонних изменений count станет29, хотя slot30 заполнен; при одном key30 count станет1, а не30. Это вывод из локальных записей, без утверждения о фактических наборах параметров всех карт.

Native offsets: N1→36c, N13→39c, N30→3e0; массив descriptor[33] также включает0→368,31→3e4,32→3e8, которые это тело не пишет. Разрывы и повторения keys могут расходиться с порядком чтения StartNextAnimation; нельзя заменять оригинальную логику vector.push_back или числом максимального ключа при точном восстановлении.

## 0x1009ace0 — CCoFMDLCutscene_Save

Thiscall Save(writer*)/RET4 decimal. Сначала10018000(T,writer) сохраняет BASE/ENTVARS; EAX0 немедленно возвращается. При nonzero вызывает WriteFields1011adc0 на **ECX=writer**, передавая ownerLabel, blockName="CCoFMDLCutscene", base=T, descriptors10213d30, count3, и возвращает его EAX без переопределения.

OwnerLabel=G.stringBase+V.targetname(+1d0), если targetname ненулевой, иначе stringBase+V.classname(+0); это diagnostic label writer, не имя дополнительного serialized block. Значения V/G снимаются после base save. В своём блоке сериализует ровно count/current int и33 string_t slots с native flags0. String_t проходит перевод через serializer в packed NUL strings; это не запись исходных pointer/RVA и не сырые4-byte string_t на диск.

Нет проверки count/current на диапазон, уплотнения списка или устранения дыр/повторов. Base save может согласовать таймер через virtual14 и имеет собственные ошибки/эффекты. WriteFields обычно возвращает1 даже при диагностических ошибках, поэтому nonzero этого wrapper не доказывает корректный файл или roundtrip. Внешние engine mappings, archive completeness и активная camera entity остаются отдельными объектами.

## 0x1009a490 — CCoFMDLCutscene_Restore

Thiscall Restore(reader*)/RET4 decimal.10017f30(T,reader) читает BASE/ENTVARS; EAX0 немедленно возвращается. При nonzero вызывает10117010 на **ECX=reader**, arguments("CCoFMDLCutscene",T,10213d30,3), возвращая его EAX. Не вызывает Spawn, KeyValue или собственный Precache поверх base restore.

Собственные поля и типы совпадают с Save. ReadFields проверяет block token и при совпадении очищает разрешённые поля, затем декодирует records; flags0 не защищает эти поля как global overlay. Подробные failure/rewind/unknown-field особенности принадлежат serializer, а base restore может выполнять model fixup даже при собственной неудаче. Wrapper не добавляет транзакцию/rollback.

Не clamp-ит current>=1, не пересчитывает count из string slots, не запускает заново GetTargetEnt/StartNextAnimation, не очищает или создаёт player cameras. Сохранённые BASE callbacks/таймеры и ENTVARS euser1 восстанавливаются общими механизмами; именно поэтому нельзя подменять Restore вызовом Spawn. Реальная доставка AttachCam/FOV после загрузки этим телом не доказывается.

## 0x10094d30 — CCoFMDLCutscene_GetTargetEnt

Thiscall/no stack arguments/plain RET; native PE export ordinal137 `?GetTargetEnt@CCoFMDLCutscene@@AAEXXZ`. По ненулевому V.message(+1d8) ищет entity и сохраняет её edict в собственный V.euser1(+298). Spawn планирует этот callback с задержкой2.0; Use затем копирует ненулевой euser1 в созданную camera entity.

Вызывает10118590(NULL,G.stringBase+message). Helper сначала пробует special-name resolver10118980, при результате0 —10118480(NULL,"targetname",name). Поэтому здесь не только буквальный targetname lookup. Found private!=NULL→прочитать found.pev.edict(+20c), перечитать T.pev и записать euser1, включаяNULL edict, если found его содержит. Нет IsPlayer/alive/class/serial checks.

Message0 либо lookupNULL оставляет прежний euser1 без изменений. Не обнуляет цель перед поиском, не повторяет поиск, не вызывает CancelThink, не меняет callback или nextthink и не перебирает несколько целей. Что произойдёт при повторном dispatch или удалении найденной entity, определяют scheduler/engine и дальнейшие camera consumers; здесь используется edict field, не EHANDLE с локальным serial guard.

## Поддержка, границы и дальнейшая очередь

Ранее проверенные1000aba0/10118590/10116990 повторно прочитаны как support, без новых REVIEW. Native ENTVARS подтверждает classname, origin, v_angle, model, solid, effects, renderfx, targetname, message и euser1. Engine API offsets сверены с закреплённым eiface.h и исходной таблицей10222f48; это не live вызов.

Вместе с pass157 закрыты локальные factory/export, Spawn/Precache/KeyValue/Save/Restore/GetTargetEnt, Use и StartNextAnimation данного контроллера. Открыты camera_model собственные события/cleanup, client AttachCam/CameraZoom и точный flow после сохранения/загрузки; фактические map key sets, другие writers списка и engine allocation/file/model lifetime не объявляются проверенными. Исторический список открытых вопросов pass157 остаётся снимком; актуальная очередь WORKBOARD заменяет уже разобранные пункты.

Replay: `python analysis/server-cutscene-lifecycle/capture.py`, `write_notes.py`, `verify.py`. Все изменения — analysis/catalog; original resources и игровая сборка не изменяются.
