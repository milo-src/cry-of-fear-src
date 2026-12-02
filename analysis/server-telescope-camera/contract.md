# Камера телескопа и серверные команды — PASS109

Статический разбор оригинального server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Пять новых тел C прочитаны полностью и сопоставлены с полными native диапазонами. Дополнительно разобраны два окна уже известного ClientCommand10018d60 и три вспомогательных тела. Игра не запускалась. Это документация поведения бинарника, не готовые восстановленные исходники.

Продолжение analysis/server-telescope-checkbrush/contract.md: там установлены T=CTelescope, P=player private object, P370=EHANDLE текущего T, T.dc=player handle, T.e4=view handle, T.pev.armorvalue164=active, armortype168=запрет следующего входа. Здесь установлены реальные потребители P370 в командах; совпадения +370 у CSquadMonster относятся к другому layout и не являются связью телескопа. Смещения в тексте hex; counts и физические размеры decimal.

## 0x1007d100 — CFixedCamera_GetOrCreatePrivateData

Фабрика CFixedCamera для cof_telescope_camera: cdecl entvars* → private pointer, выделяет 368h байт, ставит vtable101bc7d8 и pev+4. Существующий edict.private(+7c) возвращается без проверки класса и без повторной инициализации. RTTI .?AVCFixedCamera@@ подтверждает наследование CBaseMonster → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity.

Если входной pev=NULL, вызывает CreateEntity и при успехе берёт edict+80. Далее использует pev.containing(+20c). При NULL containing или private вызывает AllocEntPrivateData(edict,368h). Ошибки не защищены: провал CreateEntity оставляет NULL для dereference; провал allocator приводит к XOR EAX,EAX и write[EAX+4]. Нельзя заменять это описание утверждением о безопасном RTTI cast. Native возвращает EAX, хотя Ghidra ошибочно показывает void.

Нет вызова Spawn, MonsterInit, установки позиции/углов/эффектов, связи с игроком или телескопом. Vtable slots:2c→1007d2e0 Spawn,30→1007d1e0 Precache,50→1007d1c0 Classify. Остальные связи:34→100bf970 KeyValue,38→100c1ec0 Save,3c→100c19a0 Restore,40→1000df20 ObjectCaps,e8→1000e2e0 Use. Это унаследованные slots, не новые тела данного пакета.

## 0x1007d840 — cof_telescope_camera_ExportFactoryThunk

PE export cof_telescope_camera указывает на единственную инструкцию JMP1007d100, пять байт E9 BB F8 FF FF. Это переход в фабрику CFixedCamera; отдельного продублированного constructor body здесь нет.

Экспорт сохраняет ABI аргумента pev и результат фабрики. Сохранённый C разворачивает её тело, поэтому для фактической границы функции приоритет у native. Export name/ordinal/RVA закреплены raw PE evidence. Это отдельный сохранённый файл, а не ещё одна независимая реализация фабрики.

## 0x1007d1c0 — CFixedCamera_ClassifyNone

Vtable slot50 Classify возвращает полный EAX0: XOR EAX,EAX; RET. Не читает this, pev, spawnflags или изменяемое поле m_iClass.

Это CLASS_NONE по существующему ABI Classify, а не ObjectCaps. Слот40 у этой камеры имеет другой адрес1000df20. Поведение наследуемого монстра нельзя выводить из одного возвращаемого класса: Spawn отдельно задаёт solidity/movement и не вызывает MonsterInit.

## 0x1007d1e0 — CFixedCamera_PrecacheNullSprite

Вызывает10116990 с literal sprites/null.spr, затем снимает аргумент и возвращается. This не используется, индекс модели в private/pev здесь не записывается. Native range12 bytes, обычный RET.

Полное вспомогательное тело10116990 сначала отвергает NULL/пустую строку с AlertMessage, для строки с первым символом * возвращает0; иначе LoadFileForMe(name,NULL), при успехе FreeFile и PrecacheModel(name), при провале0. Здесь фиксированный допустимый путь. Caller не проверяет результат; Spawn всё равно вызывает SetModel с тем же путём. Наличие файла на диске этим статическим разбором не подтверждается.

## 0x1007d2e0 — CFixedCamera_SpawnNonSolidNoclipCamera

Spawn последовательно вызывает virtual Precache(+30), engine SetModel(edict,"sprites/null.spr"), helper1011a030 SetSize(pev,mins,maxs), затем пишет pev.solid10c=0 и pev.movetype108=8 (MOVETYPE_NOCLIP). M.m_bloodColor31c=-1, M.m_MonsterState224=0. Bounds точно mins=(-16,-16,-36), maxs=(16,16,36).

MONSTER save descriptors10216e08 подтверждают оба имени private-полей, integer10/count1/flags0;31c — именно m_bloodColor, не hint node. RTTI подтверждает базовый CBaseMonster. Helper1011a030 передаёт pev.containing и два указателя engine SetSize. Нет SetOrigin, AngleVectors, SetView, SetThink, MonsterInit, EnableControl, сети, изменения velocity или angles. Нет записи EF_NODRAW: невидимость модельного ресурса нельзя подменять несуществующим flags-write.

Spawn не ищет CTelescope и не связывает P370. CTelescope_Use1007d430 позже ищет view по своему message, сохраняет handle и исходные углы, а клиенту отправляет индекс и текущие углы. В том поиске нет classname/type guard, поэтому CFixedCamera — экспортируемая подходящая цель, но не принудительно единственный допустимый класс. Вход, выход, поворот/лимиты клиентской камеры — отдельные уровни.

## Команда telescopecancel — ClientCommand10018d60, окно1001c150..1001c1e3

Сравнение имени через1000aba0 case-sensitive equality (1 при равенстве). Получить P через100125e0(player pev), при NULL выйти. Проверить P370 через10017780, при invalid handle выйти. Повторно разрешить100177a0, прочитать T.pev.armorvalue164; при ordered==0 выйти, при !=0 или unordered продолжить. Ещё раз разрешить handle и вызвать virtual Use(+e8) с (activator=P,caller=P,useType=3,value=0.0). Это не прямой вызов конкретного CTelescope тела, тип не проверяется заново.

Для T из PASS108 этот Use выполняет обычный выход: CameraZoom350,0,1; Scope0; custom pev274=90; очистка P370; EnableControl1; Telescope(-1,current angles), только если view handle valid. Условие armortype не блокирует выход из активного T. Команда не чистит handle сама и не восстанавливает T.ec original angles. Ветка не обрабатывает mouse deltas и не устанавливает правила кнопок: клиентский producer команды ещё нужно разобрать. Общая семантика EHANDLE и ограничения callback re-resolve сохранены из PASS108.

## Команда telescopefinish — ClientCommand10018d60, окно1001c4d1..1001c730

Case-sensitive имя; P=100125e0(player pev), NULL→выход. СНАЧАЛА ищет первую пустую note1-строку среди16 слотов, индексы1..16: P+6c8+i*120h. Дляi=1 это P7e8. Пустота проверяется линейным поиском NUL/strlen==0, не отдельным счётчиком заполнения. Пока слот занят, i++, pointer+=120h. Отдельных bounds/termination guards для строк здесь нет.

При найденном i записывает ровно6 bytes "nerds\0" в note1(+6c8),page1(+688),sound(+708),title(+738),label(+778), каждый со смещением i*120h от P. Остальные note/page строки не очищает. Отправляет MSG_ONE AddNote(global10226648): BYTE i, BYTE1, SHORT P.m_iKeypadNumber2040, BYTE3, затем11 STRING в порядке note1..4 (+6c8,+6d8,+6e8,+6f8),page1..4 (+688,+698,+6a8,+6b8),sound708,title738,label778. Все с i*120h. Завершает MessageEnd. Registration/вариативный формат уже подтверждены PASS106; константа3 здесь фиксирована, в CCodeNote_Use бралось pev.iuser1.

ПОСЛЕ добавления записи проверяет P370, затем T.pev.armorvalue164 !=0 (unordered тоже проходит). Только при valid handle и активном T пишет T.pev.armortype168=1. При полностью заполненных16 слотах добавление/сообщение пропускается, но проверка T и установка armortype всё равно выполняются. P2040 не изменяет и9999 не исключает.

Следствия именно этого локального порядка: запись может добавиться без активного T; повторная команда не дедуплицируется и занимает следующие пустые слоты; установка armortype не требует успешного добавления записи. Ветка не сверяет направление взгляда, цель камеры, расстояние, classname или сам код; получение команды от клиента и верхнеуровневые ограничения требуют отдельного анализа. Это не заявление о наблюдавшемся сетевом обходе.

Сам telescopefinish НЕ выходит: нет Use, EnableControl, Scope/Telescope/CameraZoom и очистки P370. После него telescopecancel ещё может вызвать обычный выход. При следующем Use неактивного T с armortype1 выводится код из P2040 (PASS108). Не смешивать с entity cof_telescope_cancel: тот ищет цель по message и ставит armortype1, не создавая AddNote.

## Осталось связать

Клиентский producer telescopefinish/telescopecancel, decoder Telescope/Scope/CameraZoom/AddNote, поворот мышью и условия успешного наведения. Обработка смерти/disconnect и lifetime P370/T handles. Native поиск инструкции LEA/ADD370 дал два нужных command окна; остальные совпадения у squad layout не классифицируются как игрок. Это не доказательство отсутствия косвенных/иначе вычисленных обращений. Сам ClientCommand уже имеет REVIEW; за эти два дополненных окна не прибавляется новый файл. Старые contract/notes сохранены без переписывания.
