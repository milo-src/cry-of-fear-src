# CChangeLevel lifecycle, parser and exported callbacks

Статический пакет оригинального hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Восемь primary, 16 C и18 native ranges (две CRT support ranges без сохранённого C). Игра не запускалась, ресурсы/порт не менялись. evidence.json фиксирует RTTI CChangeLevel101e2664, descriptors, строки, два именованных экспорта и engine ABI. Проверка bytes независимым PE mapper не является runtime проверкой.

E — CChangeLevel, V=[E+4], K — KeyValueData. Native CHANGELEVEL1021a1f0: map180 CHARACTER14[32], landmark1a0 CHARACTER14[32], changeTarget1c0 STRING1, changeTargetDelay1c4 FLOAT0; все flags0. BASE descriptors называют parent14=m_pMoveWith, Touch7c=m_pfnTouch, Use80=m_pfnUse. ENTVARS закрепляет angles50, movedir44, modelb8, movetype108, solid10c, effects118, spawnflags1a4, targetname1d0. Vtable slots: Spawn2c→101105d0, KeyValue34→1010bd90, Save38→1010f9d0, Restore3c→1010f3b0, ObjectCaps40→1010e940.

Связь с server-transition-selection: конфигурационные строки здесь создают вход BuildChangeList; inherited InitTrigger задаёт физику/скрытие; экспортированные Use/Touch лишь адаптируют вызов основного10109d40. Основная активация/выбор карты10109d40 пока support, не новая REVIEW. Полный CRT locale/atof и engine SetModel остаются внешними контрактами.

## 0x1010bd90 — CChangeLevel_KeyValue_MapLandmarkTargetDelay

thiscall(KeyValueData*), RET4. Обрабатывает точные case-sensitive ключи map, landmark, changetarget, changedelay; остальные передаёт inherited Toggle KeyValue10102480. Нет NULL guard K/key/value; локальный handled перед обработкой не обнуляется.

map: считает длину value до NUL; unsigned length>=32 выдаёт AlertMessage(4,"Map name '%s' too long (32 chars)\n",value), затем заново читает value и всё равно копирует всю строку с NUL в E+180. Обрезки/возврата на ошибке нет. После копии каждый ненулевой byte расширяет MOVSX в signed int и передаёт1016d8cb (_tolower wrapper), записывает младший byte обратно. В default CRT ветке только ASCII A..Z превращаются в a..z; другая ветка зависит от locale helper1016d69c. Это не Unicode case folding. Пустая строка тоже выставляет K.handled+c=1.

landmark: та же unsigned length>=32 диагностика и неограниченная копия с NUL в E+1a0; регистр НЕ меняется. Ровно32 видимых символа уже требуют33 bytes с терминатором и выходят за соответствующий32-byte descriptor. Не следует превращать диагностический текст в доказанный строгий лимит. При нормальной обработке handled=1; переполнение может повредить соседние поля, корректный возврат тогда не гарантируется.

changetarget: pfnAllocString(value), slot67, записывает полный string_t в E+1c0, handled=1 без проверки результата. changedelay проверяется helper1000aba0, который возвращает bool равенства, а не strcmp difference. При совпадении1016f5ec(value) передаёт(value,NULL locale) в1016da44; x87 ST0 округляется FSTP в float32 E+1c4. Нет local nonnegative/finite clamp или parsing error branch; handled=1. Детальная семантика decimal/locale/ошибок нижнего parser не объявляется закрытой. Прочие ключи вызывают10102480(E,K), без собственного изменения handled.

## 0x101105d0 — CChangeLevel_Spawn_CheckNamesAndAssignCallbacks

thiscall без stack args, RET. Проверяет map/landmark на пустое содержимое, сообщает о пропуске, затем всё равно инициализирует trigger и условно назначает callbacks. Предупреждения не блокируют spawn.

Сравнения точные с literal пустой строкой101a2496. Пустой map→AlertMessage(1,"a trigger_changelevel doesn't have a map"); пустой landmark→AlertMessage(1,"trigger_changelevel to %s doesn't have a landmark",E+180). При V.targetname!=0 записывает E.Use+80=10115af0; иначе прежний Use не очищается. Вызывает inherited1010ba80(E). После него перечитывает V; если (BYTE V.spawnflags&2)==0, пишет E.Touch+7c=101135e0; иначе прежний Touch не очищается.

Use назначается ДО InitTrigger, Touch ПОСЛЕ; callbacks/engine side effects не переставлять. Не вызывает собственный Precache, не очищает Think, не валидирует существование destination map/landmark, не инициирует смену карты. Установка callbacks не равнозначна немедленному вызову.

## 0x1010e940 — CChangeLevel_ObjectCaps_ParentSideEffectThenZero

thiscall без stack args, RET. Если E.parent+14 ненулевой, вызывает parent.virtual40 и игнорирует результат; затем всегда возвращает полный EAX0.

Это не чистый constant stub: возможные parent callback side effects должны сохраняться. Нет OR/AND с parent caps и нет перехода на inherited default caps. Нулевые caps исключают MOVEABLE по caps bit2 в BuildChangeList, но entity с globalname и без DORMANT может отдельно получить GLOBAL flag; нельзя из этого getter вывести абсолютный запрет сохранения/переноса.

## 0x1010ba80 — CBaseTrigger_InitTrigger_AnglesModelAndShowtriggers

thiscall без stack args, RET. При несовпадении angles с shared reference vector вызывает SetMovedir10102b80(V); затем solid=1, movetype=0, engine SetModel и условный EF_NODRAW80 по showtriggers.

Три UCOMISS/LAHF/TEST AH,44/паритетных перехода сравнивают V.angles xyz с writable10222f34/38/3c. Только ordered equality всех компонентов пропускает SetMovedir; неравенство или unordered NaN вызывает его при продолжающемся FP execution. Shared reference не доказывается неизменным нулевым vector. Уже разобранный helper получает angles по значению, пишет movedir и заменяет angles текущим shared vector.

После helper V перечитывается; solid1(SOLID_TRIGGER), movetype0(MOVETYPE_NONE). pfnSetModel(V.edict,stringbase+V.model), slot2, вызывается без NULL/modelID0 gate. Затем pfnCVarGetFloat("showtriggers"), slot57, результат ST0 округляется через float32 stack slot. Только ordered == +0/-0 добавляет effects|80; ненулевое значение или NaN не меняет effects. Ненулевой showtriggers не снимает ранее установленный EF_NODRAW. Остальные effects сохраняются, SetModel/engine callbacks уже произошли до cvar проверки.

Этот метод не проверяет classname, не меняет Touch/Use/Think, не делает SetOrigin или trace и не задаёт renderfx. Название CBaseTrigger согласовано с inherited call и RTTI цепью; не заявлен отдельный recovered debug export. Статическое описание не служит визуальным тестом скрытия в порте.

## 0x1010f9d0 — CChangeLevel_Save_ToggleThenFourFields

thiscall(writer), RET4, полный EAX. Сначала inherited Toggle Save10102b20(E,writer), при EAX0 немедленный0; иначе writer1011adc0(ownerLabel,"CChangeLevel",E,1021a1f0,4), результат передаётся без нормализации.

Owner label выбирается после inherited call из свежего V.targetname при ненулевом string_t, иначе V.classname, через свежую stringbase. Это диагностический owner label, не block name. Четыре поля в порядке map[32], landmark[32], changeTarget, changeTargetDelay; последний FLOAT, не FIELD_TIME, поэтому этот descriptor не требует относительной time коррекции. Fixed CHARACTER[32] не гарантирует NUL при повреждённой/переполненной строке.

Inherited Toggle/Animating/Delay/Entity layers уже могли писать поля и timer state. Нет rollback при отказе собственного WriteFields; нет local string normalization или ограничения delay. Полный persistence graph описан в server-interdoor-lifecycle/server-serializer; наличие этих пяти уровней не означает, что весь savegame формат восстановлен данным entry.

## 0x1010f3b0 — CChangeLevel_Restore_ToggleThenFourFields

thiscall(reader), RET4, полный EAX. Сначала10102890(E,reader); при0 возвращает0. При успехе ReadFields10117010("CChangeLevel",E,1021a1f0,4) с this=reader, затем возвращает его EAX без изменения.

Owner targetname/classname аргумент отсутствует. После чтения не вызывает Spawn/InitTrigger, не меняет регистр map, не добавляет NUL, не проверяет длины/существование карты, не ограничивает delay и не назначает Use/Touch заново. Base restore имеет собственные side effects, поэтому0 не означает, что объект совсем не изменился. Runtime callback restore/resolution и дальнейшая activate фаза отдельны.

## 0x101135e0 — CChangeLevel_TouchChangeLevel_ClassnamePlayerGate

Именованный PE export ordinal337. Thiscall(other), RET4: только при exact case-sensitive other.V.classname=="player" вызывает10109d40(this,other).

Не вызывает virtual IsPlayer, IsAlive, ObjectCaps, master predicate или volume check локально. NULL other не защищён перед чтением V. Исходный ECX=this сохраняется до прямого вызова, other передаётся на стеке. Для других classname просто возврат, без изменения callback fields. Дальнейшие ограничения и активация — в10109d40, здесь не считаются разобранными только по факту вызова.

## 0x10115af0 — CChangeLevel_UseChangeLevel_ForwardActivator

Именованный PE export ordinal354. Thiscall(activator,caller,useType,float value), RET10h; передаёт только activator в10109d40 при неизменном this.

15 native bytes: frame, PUSH [EBP+8], CALL10109d40, POP EBP, RET10h. Caller/useType/value не читаются. Нет собственного player classname/NULL/death/filter gate; Use не эквивалентен Touch gate, даже когда оба приводят к одной общей функции. Экспорт задаёт void-return контракт, остаточный EAX не объявляется boolean успеха смены карты.
