# CCoFDocument: открытие, архив игрока и повторное чтение

Pass104. Статический разбор оригинального server hl.dll, SHA-256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Сохранённые REA/Ghidra C сопоставлены с полными native диапазонами десяти новых карточек. Игра не запускалась, игровые исходники и ресурсы не изменялись. Обозначения: D — CCoFDocument private data, P — player private data, V — entvars; смещения шестнадцатеричные.

Маршрут: CPasswordNote из analysis/server-password-note/contract.md создаёт D и назначает P+630. Обычный D.Use также назначает этот EHANDLE и отправляет NoteDoc. Команда closedocument вызывает Player_AddDocument, затем очищает EHANDLE независимо от результата добавления. Команда recalldocument отправляет сохранённый слот через Player_RecallDocument. Жизненный цикл самой записки и архива — разные цепочки.

Native dispatch 1001a01c..1001a0d5 сохранён отдельно, без заявления о полном закрытии ClientCommand10018d60. recalldocument получает atoi(Cmd_Argv(1)), затем передаёт этот int при ECX=GetPlayer(V); собственной проверки argc или NULL P в этой ветке нет. closedocument проверяет P, проверяет валидность EHANDLE P+630 через serial, разрешает private pointer, вызывает factory10018560 с его pev и AddDocument100da6d0 при ECX=P. После обычного возврата всегда HandleSet(P+630,NULL). Валидный edict с NULL private здесь всё ещё приводит к чтению [EAX+4] до factory: проверка serial не равна проверке private. Удаления D, обнуления CPasswordNote.document/issued, установки P+1ea0, изменения контроля игрока или удаления мирового предмета в этих двух локальных ветках нет.

RTTI .?AVCCoFDocument@@ и vtable101a7d98 подтверждают: +2c Spawn, +30 Precache, +34 KeyValue, +38 Save, +3c Restore, +40 ObjectCaps, +e8 Use. Factory10018560 уже разобрана в pass103, повторно не засчитывается. NoteDoc — переменный user message id[10226588]; AddNote — переменный id[10226648]. Регистрация обоих сохранена в native evidence. Чтение клиентом девяти строк NoteDoc описано ранее в analysis/menu/vgui.md, client10047550; это маршрут к существующему разбору, не новая проверка клиентского бинарника.

## 0x100aa2a0 — cof_document_ExportFactoryThunk

Публичный экспорт cof_document — пятибайтовый JMP10018560. PE name/ordinal/function tables связывают имя с этим адресом; vtable и размер private 210h устанавливает целевая factory. Сохраняет cdecl аргумент entvars* и результат EAX.

Развёрнутое C экспортного thunk не является второй независимой реализацией factory. Сам thunk не вызывает Spawn, не создаёт модель и не выполняет инициализацию страниц.

## 0x10095670 — CCoFDocument_KeyValue

Thiscall D, KeyValueData* K, RET4. По ключу K+4 распознаёт page1..page4, note1..note4, turnsound и label; сравнения чувствительны к регистру. Значение K+8 записывается в соответствующее поле D, затем K+0c=1. Нераспознанный ключ передаётся base KeyValue1000dba0 при том же D.

page1..4 расположены по dc/fc/11c/13c, note1..4 — 15c/17c/19c/1bc. Все восемь полей имеют save-descriptor FIELD_CHARACTER14, count32. label по1e0 имеет FIELD_CHARACTER14, count48. Native копирует каждый входной байт до NUL без ограничения длины, несмотря на эти размеры; это не strncpy32/48. Не переносить ошибочно размеры сериализации в описание безопасного копирования.

turnsound: AllocString(K.value) -> DWORD D+1dc; descriptor FIELD_SOUND17, count1. Здесь не проигрывается и не precache-ится звук. Первые три сравнения встроены; остальные вызывают equality helper1000aba0, возвращающий 1 при равенстве. Base fallback обрабатывает movewith/skill/style либо handled0. NULL аргументы и допустимость путей не проверяются локально.

## 0x10099110 — CCoFDocument_PrecacheTurnSound

Thiscall D, plain RET. Если DWORD D+1dc ненулевой, вызывает SafePrecacheSound10116a30(global.stringBase + D.turnsound). Нулевой string_t пропускается.

Полное тело не вызывает EmitSound, не precache-ит page/note/label, не загружает модель и не меняет страницы. Звучание при перелистывании относится к клиентской цепочке; сам факт precache не доказывает воспроизведение.

## 0x1009cd30 — CCoFDocument_SpawnHiddenDocument

Thiscall D, plain RET. Сначала виртуальный Precache+30. Затем strlen(D.label): при длине 0 или 1 заменяет строку на gfx/vgui/notes/hiddennote1.tga вместе с NUL; при длине больше1 сохраняет заданную строку. Далее V.solid=0, V.effects=80h, V.movetype=0.

80h здесь EF_NODRAW в поле effects+118, а не бит entvars.flags. Запись заменяет всё поле effects, не OR. Значения solid/movetype соответствуют SOLID_NOT/MOVETYPE_NONE. Поля заново читаются через D.pev между записями. Нет SetModel, SetSize, изменения origin, очистки страниц/turnsound или назначения callback use; Use доступен через vtable. Поэтому повторный Spawn из CPasswordNote сохраняет заполненные страницы и label длиной больше1.

## 0x1001e630 — CBaseEntity_ObjectCapsDiscardMoveWithResult

Thiscall object, plain RET, всегда EAX=0. Если object+14 (m_pMoveWith) ненулевой, сначала вызывает parent.virtual40 при ECX=parent, затем безусловно XOR EAX,EAX. Используется, в частности, CCoFDocument.v40; это разделяемое тело, не уникальное доказательство класса каждого caller.

Результат parent не наследуется даже частично. Нельзя заменить тело простым return0, если требуется сохранить побочный эффект виртуального вызова. Нет проверки serial, типа parent или рекурсии. В отличие от CPasswordNote ObjectCaps это тело не выдаёт FCAP_IMPULSE_USE; документ может быть вызван другими игровыми путями, но локальный ObjectCaps не делает его предметом для обычного импульсного Use.

## 0x1009ac80 — CCoFDocument_SaveFields

Thiscall D, SaveContext* S, RET4, EAX=result. Вызывает base10018000(D,S); при нуле немедленно возвращает0. Иначе вызывает writer1011adc0 при ECX=S, label=STRING(V.targetname) при ненулевом targetname, иначе STRING(V.classname), block="CCoFDocument", object=D, table10214018, count10.

Порядок десяти descriptors: page1..4, note1..4 — восемь char32; turnsound по1dc — FIELD_SOUND17,count1; label по1e0 — char48. Типы, offsets и counts прочитаны из оригинального PE, а не выведены только из соседства полей. Возвращает writer EAX без нормализации. Нет собственного сохранения P+630, runtime ID сообщения или номера активной страницы.

## 0x1009a450 — CCoFDocument_RestoreFields

Thiscall D, RestoreContext* S, RET4, EAX=result. Base10017f30(D,S) должен вернуть неноль; затем ECX=S и reader10117010("CCoFDocument",D,10214018,10). Результат reader возвращается напрямую.

Таблица общая с Save. Здесь не вызываются Spawn/Precache, не восстанавливается связь P+630 и не посылается NoteDoc. Более поздние restore callbacks движка и сериализация других объектов относятся к отдельным цепочкам. Отсутствие прямого descriptor630 в проверенной PLAYER таблице не доказывает отсутствие любых косвенных способов сохранения связи.

## 0x100a3b90 — CCoFDocument_UseOpenNoteDoc

Thiscall D, четыре стандартных Use аргумента, RET10h. Читает только activator A. Требует A!=NULL, A.virtuald0()!=0 и ненулевой результат GetPlayer100125e0(A.pev). При успехе сначала HandleSet с ECX=P+630 и аргументом D, затем MessageBegin(MSG_ONE1,NoteDoc,0,P.edict).

Payload — ровно девять WriteString: D.page1..4, D.note1..4, STRING(D.turnsound). Затем MessageEnd. Native RET16 исправляет однопараметрическую сигнатуру Ghidra. label и название архива здесь не отправляются. Не проверяются useType/value/caller, дистанция, старое содержимое P+630, номер страницы, длины или наличие файлов. Прежняя связь P+630 перезаписывается.

Не добавляет запись в архив, не удаляет D и не включает блокировку движения. Добавление выполняется позже по closedocument. Первое открытие отправляет девять строк; RecallDocument ниже отправляет одиннадцать, первые девять в том же семантическом порядке. Нельзя подменять эти два native wire payload одним общим набором без исследования совместимости клиента.

## 0x100da6d0 — CBasePlayer_AddDocumentToArchive

Thiscall P, CCoFDocument* D, RET4. D=NULL — выход. Ищет совпадающий D.note1 среди16 слотов по P+7e8+n*120h, n=0..15: сравнение case-sensitive выполняется только если существующее имя имеет длину больше1. Совпадение немедленно завершает функцию. Затем отдельным проходом выбирается первый слот с длиной имени строго0; отсутствие свободного места — выход без сообщения и изменений.

Таким образом, строка длиной1 занимает слот, но не участвует в проверке дубликата. Ни один проход не проверяет наименование других страниц, label, owner, факт чтения или виртуальный тип D. Номер выбираемого слота i=1..16; его адресная база S=P+i*120h.

Для первого пустого слота строит локальный path[256]: GetGameDir(path) + "/notes/" + D.note1. Native GetGameDir получает только один аргумент: дополнительный local_14 в C — ошибка восстановления аргументов. Конкатенация не ограничена размером буфера. Создаёт stream через1002f8d0(path,1,40h,1); обрабатывает строки helper1002f550, использующий locale-widen('\n') и1002f350. После открытия и каждого чтения проверяет stream state &6. При ошибке открытия/первого чтения слот остаётся пустым, AddNote не отправляется.

Только для первой успешно прочитанной строки: выполняет служебную вставку пустого std::string в локальный vector (100da2a0/100da5e0); копирует строку до NUL в title[256]. Лишь ПОСЛЕ копирования сравнивает stored string length с256 и при >=256 вызывает noreturn rangecheck1013dd48. При обычном пути ставит title[length]=0. Это поздняя проверка, она не делает предшествующее копирование ограниченным. Форматирует точный CP1251 литерал 'В архив: "%s"' через1011a8a0(title), затем ProFont10119810(P,text,2,0). Нативные push0/push2 остаются на стеке через вызов formatter и принадлежат последующему ProFont, а не двум дополнительным аргументам format.

После уведомления записывает одиннадцать NUL-terminated строк без ограничения длины. S=P+i*120h; смещения в таблице относятся к S, не к P первого слота:

| Источник | Смещение назначения | Интервал до следующего поля |
|---|---|---|
| D.page1..4 | 688/698/6a8/6b8 | 10h каждое |
| D.note1..4 | 6c8/6d8/6e8/6f8 | 10h каждое |
| STRING(D.turnsound) | 708 | 30h до title |
| первая строка файла | 738 | 40h до label |
| D.label | 778 | 30h до следующего слота |

Эти интервалы подтверждены адресами записей и stride, но не превращают native strcpy-циклы в безопасные операции. Источники page/note имеют сериализуемые char32, тогда как шаг назначения16; длинные входные строки могут затрагивать соседние поля. Копирование идёт в порядке note1..4, page1..4, turnsound, title, label.

После записей MessageBegin(MSG_ONE1,AddNote,0,P.edict), BYTE i, BYTE0, SHORT0, BYTE0; затем11STRING в порядке note1..4, page1..4, turnsound,title,label; MessageEnd. Это обычная записка, в отличие от специального кодового AddNote компьютера с ненулевыми управляющими значениями. Остальные строки файла продолжают считываться до ошибки/eof, но не меняют слот и не повторяют сообщение. После обычного выхода освобождаются временные strings/vector и stream. Внешние STL/CRT реализации и SEH cleanup funclets не объявляются полностью восстановленными этим пакетом.

В теле нет RemoveEntity, FireTargets, reset D, изменения P+630 или возврата boolean успеха. closedocument очищает P+630 после вызова даже при дубликате, полном архиве или ошибке файла. Наличие тела и проверенных веток не доказывает runtime доступность каждого файла notes/ в конкретной установке.

## 0x100f0aa0 — CBasePlayer_RecallDocument

Thiscall P, int i, RET4. Допускает только1..16 через unsigned(i-1)<=15. Затем S=P+i*120h и strlen(S+6c8)>1. Пустое имя и строка длиной1 не открываются. При успехе MessageBegin(MSG_ONE1,NoteDoc,0,P.edict).

Payload —11STRING: S+688/698/6a8/6b8 (pages), S+6c8/6d8/6e8/6f8 (notes), S+708 (turnsound), S+738 (title), S+778 (label); затем MessageEnd. В отличие от обычного D.Use здесь нет назначения EHANDLE P+630 и чтения исходного файла notes/. Поэтому нормальное повторное чтение архива не создаёт новую ссылку на мировой D. Существующая чужая/старая ссылка630 этой функцией также не очищается.

Наличие двух последних строк не означает, что текущий клиент их использует: существующий client10047550 review описывает девять чтений. Это различие сохранено как наблюдение отправителей; клиентский native decoder/transport и runtime visual результат остаются отдельным аудитом.

## Следующие связи и границы

Закрыты десять локальных тел и native ветви двух document commands. Не повторять их как неизвестные функции. Для продолжения: клиентский NoteDoc/AddNote и действия закрытия; фактическое разрешение note paths/локализация; точные archive field declarations и Save/Restore массива игрока; остаточные writers P+630; STL stream/vector exceptional semantics. Не считать общий ClientCommand полностью разобранным по одной ветке. Следующая соседняя головоломка — оставшийся CItemPadlock lifecycle и команды вращения колец.
