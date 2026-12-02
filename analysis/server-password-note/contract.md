# CPasswordNote, документ с реквизитами и передача кода навесному замку

Статический разбор оригинального hl.dll, SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Двенадцать новых REVIEW: девять собственных методов/export CPasswordNote, factory CCoFDocument, Use и GetState CItemPadlock. Полные тела этих функций прочитаны в C и native. 23 C /25 ASM включают support; ранее разобранный Player Spawn используется для точного участка генерации кода, не считается новой функцией. DLL не запускалась, перенос в игру не выполнялся.

N — CPasswordNote private; D — CCoFDocument private; L — CItemPadlock private; A — activator; P — private player; C — первый найденный cof_computer; V — entvars соответствующего объекта. Смещения hex. Native RTTI связывает vtables101bdfa4/101a7d98/101a7318 с этими тремя классами.

**Исправление прошлой терминологии:** в analysis/server-player-client-update/contract.md бит80h был ошибочно подписан FL_FROZEN. По common/const.h это **FL_NOTARGET=80h**; **FL_FROZEN=1000h**. Native EnableControl100deff0 использует1000h, а обновление камеры100f7317/100f74bf —80h. Точные значения и получатели P/Q ранее были установлены верно. Этот пакет заменяет две действующие карточки100f6ca0/10117180 и исправляет очередь; прежние notes/contract остаются историческим снимком. При восстановлении использовать текущую карточку с этим уточнением. Установка80h сама по себе не доказывает остановку движения.

## 0x10082f60 — CPasswordNote_GetOrCreatePrivateData

Cdecl(entvars*), plain RET, EAX=private. При entvarsNULL вызывает engine CreateEntity; ненулевой edict преобразуется в entvars=edict+80. Затем V.edict+20c → private через edict+7c; существующий private возвращается без проверки класса.

При отсутствии private либо edictNULL вызывает PvAllocEntPrivateData(edict,108h). При успехе записывает только vtable101bdfa4 и object.pev=V. Нет собственного Spawn или инициализации issued/document. CreateEntityNULL оставляет VNULL перед чтением V+20c; allocatorNULL приводит к записи V по адресу4 после XOR EAX,EAX. Не трактовать Ghidra iRam00000004 как настоящий игровой global и не считать этот путь безопасным отказом.

## 0x100835f0 — cof_passwordnote_ExportFactoryThunk

Экспорт cof_passwordnote — ровно JMP10082f60, пять байтов. Сохраняет cdecl аргумент и результат factory. Развёрнутое C не является независимой реализацией и не добавляет Spawn.

## 0x10082fc0 — CPasswordNote_KeyValue

Thiscall N, KeyValueData* K, RET4. Сравнения ключей K+4 с литералами чувствительны к регистру и идут до NUL. Значение берётся из K+8. Четыре распознаваемых ключа:

| Ключ | Запись | Преобразование |
|---|---|---|
| usertype | N.pev.iuser1+248 | atoi(value) |
| movewith | N.m_MoveWith+18 | engine AllocString(value) |
| skill | N.m_iLFlags+60 | atoi(value) |
| style | N.m_iStyle+64 | atoi(value) |

Каждый найденный ключ ставит K.handled+0c=1. Неизвестный ключ явно ставит0 и возвращает; base KeyValue не вызывается. Нет диапазонной проверки usertype или результата atoi. Позже NoteUse считает только usertype==0 вариантом username; любое ненулевое значение выбирает password. Разрешение m_MoveWith в m_pMoveWith выполняется вне этого метода.

## 0x10083420 — CPasswordNote_ObjectCaps

Thiscall N, plain RET, возвращает полный EAX. Если N.m_pMoveWith+14 ненулевой, вызывает parent.virtual40 и возвращает (parentCaps &2)|8. При NULL возвращает0ah. Остальные биты parentCaps не наследуются.

По закреплённому cbase.h бит2=FCAP_ACROSS_TRANSITION, бит8=FCAP_IMPULSE_USE. Parent — прямой private pointer, не EHANDLE; serial/free/lifetime здесь не проверяются. Результат ограничен8 или10; это способность использования/перехода, не факт нажатия кнопки или смены карты.

## 0x10083440 — CPasswordNote_PrecacheModel

Thiscall N, plain RET. При ненулевом V.model string_t вызывает SafePrecacheModel10116990(stringbase+model), иначе регистрирует models/items/generic_note.mdl. Одна из двух ветвей, без регистрации звуков или записи модели в pev.

## 0x10083510 — CPasswordNote_SpawnUseableNote

Thiscall N, plain RET. Сначала virtual30 Precache; затем SetModel(V.edict, stringbase+V.model либо models/items/generic_note.mdl). После этого UTIL_SetOrigin10119fe0(N,&V.origin); оба аргумента, потерянные в C, восстановлены из native10083552..10083557.

V.solid=2 (SOLID_BBOX); SetSize1011a030(V,mins(-6,-5,0),maxs(6,5,1)); V.renderfx=100. Далее single-float V.origin.z +=1.0, engine DropToFloor(V.edict), его результат не проверяется. Последняя запись N.m_pfnUse+80=10083120. Родительская dispatch Use virtuale8 остаётся общей1000e2e0; NoteUse установлен именно в callback field, не как новая vtable entry.

Тело не сбрасывает issued100/document104, не ставит movetype и не назначает Touch. Bounds задаются после SetOrigin; последующее перемещение по z и DropToFloor сохраняет исходный порядок.

## 0x100834b0 — CPasswordNote_SaveIssuedFlagAndDocumentReference

Thiscall N, save context, RET4. Base save10018000(N,context) должен вернуть неноль; затем writer1011adc0 с ECX=context, args(entityLabel,"CPasswordNote",N,102130c0,2). entityLabel использует V.targetname, если ненулевой, иначе V.classname, оба через stringbase.

Два native descriptors: m_pNoteDocument+104, type3,count1; m_bIssuedNote+100, type12,count1. Type3 передаётся общему механизму сохранения entity references, а не как сохранение произвольного адреса процесса. Для флага descriptor имеет type12, тогда как NoteUse непосредственно пишет **один byte**; не превращать native запись в memset4. Остальные поля/entvars относятся к base serializer. Wrapper не создаёт документ и не повторяет выдачу; результат общего writer не заменяется собственным true.

## 0x10083470 — CPasswordNote_RestoreIssuedFlagAndDocumentReference

Thiscall N, restore context, RET4. После ненулевого base restore10017f30 вызывает reader10117010(context,"CPasswordNote",N,102130c0,2) и возвращает его результат. При неуспехе base прекращает работу.

Два поля восстанавливаются через native descriptors из Save; локальной проверки согласованности issued/document после чтения нет. Не подменять восстановленную ссылку новым документом и не вызывать Spawn из этого wrapper. Итоговое разрешение references и внешний load lifecycle остаются отдельным слоем.

## 0x10018560 — CCoFDocument_GetOrCreatePrivateData

Cdecl(entvars*), plain RET, EAX=private. По форме совпадает с factory записки: CreateEntity при VNULL, существующий edict.private возвращается без class validation; иначе PvAllocEntPrivateData(edict,210h), записи vtable101a7d98 и object.pev.

Не содержит document Spawn, копирования page/note/label и обнуления 210 байтов. Те же незащищённые пути CreateEntityNULL и allocatorNULL: разыменование V+20c либо запись V по адресу4. Поля D.page1+dc(char32), D.note1+15c(char32), D.label+1e0(char48), использованные NoteUse, подтверждены полной таблицей CCofDocument из10 descriptors. Остальные document handlers этим factory не объявлены восстановленными.

## 0x10083120 — CPasswordNote_NoteUseCreateCredentialDocument

Thiscall N, стандартные четыре Use args(A,caller,type,value), RET10h. Читается только A. Если ANULL или A.virtuald0()==0 — выход. Затем P=GetPlayer100125e0(A.pev), но нулевой P не останавливает всю функцию сразу. Поиск10118460(NULL,"cof_computer") берёт первый компьютер; при отсутствии Alert1 "No computer at all!\n" и выход.

Сохраняет C.pev.iuser2 как username index u и iuser3 как password index p. Если хотя бы один нулевой — Alert1 "No computer user or 3! %i %i\n", выход. Эти indices сохраняются до создания и callbacks; дальнейшие сообщения используют сохранённые значения.

Создание выполняется только при N.m_pNoteDocument==NULL **и** BYTE N.m_bIssuedNote==0. Сначала issued BYTE=1, затем Create10017950("cof_document",&N.pev.origin,&N.pev.angles,N.pev.edict). При ненулевом результате получает D через10018560(created.pev) и повторно получает CCofComputer private через100185c0(C.pev); оба результата должны быть ненулевыми. Полученный заново computer pointer используется лишь как gate, индексы из него заново не читаются.

Create10017950 сам вызывает DispatchSpawn100167d0 до возврата. Затем NoteUse после заполнения полей **ещё раз вызывает D.virtual2c**. Это последовательность оригинала: не заменять её единственным Spawn без изучения document side effects. После первоначального Create проверка удаления/жизни объекта отсутствует.

| Условие | D.page1, копирование32 | D.note1, копирование32 | D.label, копирование48 |
|---|---|---|---|
| N.pev.iuser1==0 | "user%i" с u | username[u]+".txt" | gfx/vgui/notes/hiddennote2.tga |
| N.pev.iuser1!=0 | "pass%i" с p | password[p]+".txt" | gfx/vgui/notes/hiddennote1.tga |

Для обеих строковых ветвей **оба индекса должны быть1..8**, через unsigned(index−1)<=7. Если они ненулевые, но вне этого диапазона, заполнение пропускается, однако D.virtual2c и последующая запись document/handle всё равно выполняются. Это отличается от раннего отказа при индексе0.

Форматирование использует local buffer128 для user/pass и32 для filename, helper1001f160; копирование — strncpy. Для штатных таблиц из analysis/server-computer-login/contract.md все строки помещаются. Нет проверки успешности форматирования/strncpy, восстановления issued при неудаче или явного очищения остальных страниц документа.

После D.virtual2c пишет N.m_pNoteDocument=D. Если Pnonnull, EHANDLE::Set10017740 с **ECX=P+630**, аргументD. Дескриптор отдельного имени P+630 не установлен; не смешивать его с m_pPadlock+2350 или camera handles. Если PNULL — документ уже создан/запомнен, но выдача клиенту не выполняется.

Общие paths после создания или пропуска: при Pnonnull посылает MessageBegin(1,idUserDoc,0,P.pev.edict), затем BYTE1,BYTE u при usertype0, иначе BYTE2,BYTE p; MessageEnd. Native registration связывает global102265f0 с **UserDoc, size2**. C теряет аргументы Begin в password ветви; native10083369..10083382 подтверждает все четыре. Ненулевые out-of-range indices также доходят до WriteByte; runtime truncation относится к engine.

Если Create/factory не сработали, issued остаётся1, а UserDoc всё равно может быть отправлен. При последующем Use существующий document **не присоединяется повторно к P+630**: setter вызывается только сразу после успешного нового D.virtual2c. Таким образом нельзя приравнивать каждое UserDoc сообщение к успешной новой выдаче документа. Условия m_pNoteDocument!=NULL/issued!=0 отдельно блокируют повторное создание, без проверки lifetime. NoteUse не вызывает Delete/Remove для N, не устанавливает P+1ea0, не замораживает игрока и не проверяет useType/distance сам.

## 0x100b6230 — CItemPadlock_GetStateFromBody

Thiscall L, plain RET. Читает DWORD L.pev.body+114; возвращает EAX=0 при body0, иначе EAX=2. Native NEG/SBB/AND задаёт результат по всему32-битному значению, не только младшему byte, несмотря на byte return в C.

Эта функция стоит в CItemPadlock virtual5c. Use100b6520 отказывает при результате2; для этого класса это означает любое ненулевое body. Она не читает iuser1..4 или fuser1..4, не сравнивает код и не воспроизводит анимацию.

## 0x100b6520 — CItemPadlock_UseBindPlayerCodeAndView

Thiscall L, четыре Use args, RET10h; Ghidra отображает только A. Возврат без действий при ANULL, A.virtuald0()==0, L.virtual5c()==2 либо пустом V.message string_t. Затем camera=FindEntityByTargetname10118590(NULL,stringbase+V.message), P=GetPlayer100125e0(A.pev); оба должны быть ненулевыми. Никакой проверки класса camera здесь нет.

Порядок native: EHANDLE::Set(P+2350,L) (PLAYER descriptor m_pPadlock); EnableControl100deff0(P,0); OR P.HideHUD+2500,8; OR P.pev.flags,80h. EnableControl уже ставит **FL_FROZEN1000h**, переписывает velocity из global10222f34/3c и при необходимости сбрасывает поля движения. Дополнительный80h здесь — **FL_NOTARGET**, отдельное действие.

Затем четыре SetBoneController1000eb70 с **ECX=L**, args(0,0.0),(1,0.0),(2,0.0),(3,0.0). Каждый float результат снимается из x87 через FSTP. Helper получает model pointer через GetModelPtr и передаёт модель/pev/index/value в1000f880; это сброс контроллеров модели замка, не сброс четырёх цифр игрока.

Записывает V.iuser4=0,iuser3=0,iuser2=0,iuser1=0 в указанном порядке. Копирует signed int P+235c/2360/2364/2368 в V.fuser1/2/3/4 через CVTDQ2PS→MOVSS, без ограничения диапазона. Далее SetView10117180(P.edict,camera.edict), затем MessageBegin(1,idPadlock,0,P.edict), BYTE1,End. ID global102265d0 зарегистрирован "Padlock",size1.

Use не решает головоломку, не меняет body, не очищает P digits и не выставляет P+1ea0. Нет локальной ветви выхода из интерфейса или проверки попытки кода; это вход и подготовка состояния. Камера/управление после завершения, вращение колец и проверка кода относятся к другим handlers.

### Откуда берутся четыре числа P

Сохранённый Player Spawn100f4090: native100f45c7..100f462d проверяет четыре DWORD P+235c/2360/2364/2368. Если **любое равно0**, все четыре заново получает через четыре независимых RandomLong(1,9) и записывает по порядку. Если все ненулевые, оставляет даже значения вне1..9 без исправления. EDI=P установлен100f40be, тело этого support закреплено целиком.

Обычный свежий путь даёт четыре цифры1..9 без нуля; это связывает строку Computer, atoi(code) для AddNote и float поля Padlock. Установление одного normal producer не доказывает отсутствие alias/bulk/save writers и не делает локальный sprintf автоматически безопасным для любых ранее сохранённых данных. Также native100f4677 обнуляет P+1ea0 в Spawn; это отдельный источник снятия ограничения команд, а не действие NoteUse.

## Остаточные связи

Собственная цепочка CPasswordNote закрыта локально; CCoFDocument factory закрыт, но его Spawn/Use/сохранение и передача страниц в каталог ещё требуют разбора. CItemPadlock GetState/Use закрыты; остальные lifecycle и обработка колец/успеха/выхода остаются. Player code имеет подтверждённый direct producer в Spawn; alias/bulk/restore writers и клиентские декодеры UserDoc/Padlock отдельно. Символическая ошибка80h исправлена в текущем каталоге без переписывания исторических пакетов. Статический контракт не является проверкой поведения запущенной игры.
