# CCoFCustomisePlayerModels: доказанная привязка класса и полный runtime Apply

PASS226. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Три новых функции (factory/Spawn/export), две расширенные прежние карточки (KeyValue/Use), пять unchanged support bodies. Все пять основных тел прочитаны целиком в C и native ASM. Это статический реверс оригинального механизма изменения моделей/текстур рук, не RTX работа, запуск игры или перенос в порт.

Исторический [custom-texture-server.md](../graphics/custom-texture-server.md) сохраняется неизменным с hash. Его открытая числовая привязка к классу закрывается здесь factory/RTTI/vtable evidence. Каталог REVIEW10095490/100a38e0 заменён расширенным контрактом с сохранением прежних evidence references; эти два адреса не увеличивают progress. Остальные прежние карточки сохраняются точно.

T=private settings entity, V=[T+4]=entvars, W=[10223190]=world object, G=[10223188], S=[G+98], P=client private by index, Rules=[10222ee4]. Адреса и offsets hex. String IDs — DWORD string_t, не char pointers. Функции записи/readback клиента подробно разобраны в pinned graphics protocol, здесь впервые доказана серверная class dispatch chain.

## 0x1008fa40 — GetClassPtr_CCoFCustomisePlayerModels

Полный92-byte cdecl(pev) ensure-private factory. NULL pev вызывает pfnCreateEntity10222f9c, успешный edict переводится в pev=edict+80. Existing edict.private7c возвращается в EAX без проверки типа, изменения vptr, установки новых полей или Spawn. Иначе pfnPvAllocEntPrivateData10223044(edict,0xf8), vptr101ca568 и [object+4]=pev. Native возвращает EAX object, несмотря на void Ghidra C.

RTTI COL101fed9c,TypeDescriptor1021eba0,`.?AVCCoFCustomisePlayerModels@@`. Selected slots:2c→1009cb90 Spawn;30→1000df90;34→10095490 KeyValue;38/3c→10018000/10017f30 base entity Save/Restore;40→1000df40; e0/e4→1000e2a0/1000e2b0 generic Think/Touch; **e8→100a38e0 direct Use override**. Связь с обоими ранее анонимными model-settings methods доказана numeric PE slots, не только размерами и соседством функций.

Factory не обнуляет семь own fields и не вызывает initialization/Apply. При allocator NULL native пишет [NULL+4]; failed CreateEntity ведёт к NULL pev dereference: safe fallback отсутствует. Inherited Save/Restore slots не доказывают сериализацию Tdc..f4; class-specific persistence остаётся отдельным вопросом.

## 0x10095490 — CCoFCustomisePlayerModels_KeyValue_SevenStrings

Полное469-byte thiscall(KeyValueData*),RET4. Обрабатывает семь exact case-sensitive keys: player1→Tdc,player2→Te0,player3→Te4,player4→Te8,sleeve→Tec,fingers→Tf0,gloves→Tf4. Первые три строки ранее были DAT labels; теперь их raw bytes101ca684/68c/694 доказаны как player1/2/3. Первые три сравнения inline двухбайтовые strcmp-подобные loops; остальные четыре1000aba0 возвращают bool equality. Никакого сопоставления по префиксу/регистронезависимого режима нет.

Для каждого match pfnAllocString10223054(K.value8), полный EAX записывается в соответствующий offset; K.handledc=1 даже при allocator result0. Пустое value передаётся allocator как есть; какой ID даст engine пустой строке, здесь не установлено. Нет prefix models/, расширений, length clamp, существования файла, model-index conversion или precache. Repeated key заменяет прошлый string_t. Unknown key передаётся1000dba0(T,K), который управляет inherited keys/handled; это не CBaseToggle parser. NULL key/value guard не установлен.

Сами ключи player1..4 не устанавливают модель какого-либо игрока при загрузке параметров. Они заполняют поля объекта для будущего Use. Старые утверждения о неизвестной vtable binding заменены проверенными slots34/e8 из этого пакета; текстурная часть прежнего контракта сохранена.

## 0x1009cb90 — CCoFCustomisePlayerModels_Spawn

Полное71-byte thiscall body.10119fe0(T,&V.origin8), затем freshV.solid10c=0/SOLID_NOT, freshV.effects118=0x80/EF_NODRAW полным присваиванием, затем runtime shared vector10222f34..3c копируется в freshV.v_angle74..7c. QWORD+DWORD copy не означает velocity reset; это viewing-angle field. Shared vector не выдаётся за извлечённую PE константу. Helper получает оба native аргумента, потерянных C декомпилятором.

Нет local model preload, SetModel/SetSize, scheduler, установки callback T80 или применения настроек к W. Use работает через direct virtuale8. Spawn не вызывает Apply, не сбрасывает own string_t, world fields, flags/latch клиента или movetype. Invisibility здесь доказана EF_NODRAW write, не предположена по point-class name.

## 0x100a38e0 — CCoFCustomisePlayerModels_Use_ApplyWorldAndNotifyClients

Полное491-byte thiscall(A,caller,type,value),RET10. Все четыре Use аргумента игнорируются. Единственный начальный gate W!=NULL; приNULL выход без копирования, пакетов и Rules callbacks. Далее семь последовательных conditional stores: ненулевые Tdc/e0/e4/e8/ec/f0/f4 записываются соответственно в We0/e4/e8/ec/f0/f4/f8. Нулевой source сохраняет прежний W field. Отрицательный/nonzero string_t не валидируется. Сравнения нового со старым ID нет. После успешных store W reread как в ASM; никаких callbacks между этими семью stores нет.

Потом signed loop indices1..fresh G.maxClients. Для каждого10119680(index): helper проверяет index bounds, edict from engine, free==0, возвращает private7c;NULL пропускается. Use не требует IsAlive, fuser4==0, team, IsPlayer vcall или совпадения с activator. W settings обновляются и при maxClients<=0; отсутствие клиентов не отменяет ранние stores. MaxClients перечитывается после каждого iteration, count не фиксируется снимком.

Для nonNULL P в порядке sleeve,fingers,gloves отдельно перечитывается соответствующий T source и если он nonzero: MessageBegin10223000(MSG_ONE1,messageGlobal,NULL,P.pev.edict20c), WriteString10223020(freshW.field+freshG.stringBase), MessageEnd10223004. Связь: Tec→message global102266e8→Wf0 (CustomSlv);Tf0→102266ec→Wf4 (CustomFng);Tf4→102266f0→Wf8 (CustomGlv). Имена сообщений устанавливаются предыдущим registration/protocol разбором; глобалы, recipient ABI и world offsets теперь дополнительно проверены native sender bytes.

Payload — ровно одна строка, без model index, count, byte/short length или ID адресата внутри payload. Получатель задаётся edict в MessageBegin; отправляется каждому найденному клиенту, не broadcast одним пакетом. WriteString читает W **после** MessageBegin, а не сохранённый T value. Source fields проверяются заново для каждого сообщения/клиента. Повторный Use с теми же nonzero texture IDs снова шлёт сообщения. Source0 не посылает clear/reset и не меняет W texture. Более поздние join/deploy clear/restore paths принадлежат прежним graphics contracts и здесь не объявляются проверенными runtime событиями.

После texture sends для каждого P: если Rules!=NULL и его virtual20 вернул nonzero, pfnGetInfoKeyBuffer102230f0(P.pev.edict); **freshRules.virtual6c(P,infoBuffer)**. Повторный Rules после engine callback не имеет нового NULL guard. Callback выполняется даже если все семь source fields0 и ни одного texture packet не было. Точное downstream обновление моделей через выбранный Rules implementation требует дальнейшей проверки; здесь не приписывается прямой SetModel. Virtual20/6c привязаны как calls/ABI, без нового полного разбора всех concrete game-rules vtables.

Нет cooldown, one-shot/remove, scheduler, FireTargets, source-field clearing, texture precache или branch по ON/OFF/USE_SET. Source model1..4 обновляют четыре world поля; локальных custom usermessages для них нет — потенциальное применение следует через Rules callback и остальные world consumers. Native O(number of client slots) loop не использует player count1..4 из225; номер4 в KeyValue — отдельная настройка модели, не ограничение числа recipients.

## 0x100aa250 — cof_customiseplayer_ExportThunk

Полный5-byte E9→1008fa40, PE export ordinal431. Native jump передаёт caller pev factory, не выполняет свой Spawn, allocation или Use. Развёрнутое C тело — Ghidra thunk expansion. Доказанная цепь export→factory/RTTI→KeyValue и Spawn→external direct virtualUse→world settings→texture messages/Rules callback.

Эта цепь закрывает конкретные прежние пробелы class identity и Use binding. Она не доказывает, когда/кем entity используется на каждой карте, какие concrete game-rules методы вызываются в разных режимах и что новые settings совпадают с итоговым rendered видом клиента. Старые protocol/client contracts читаются как отдельные доказательства, а не как end-to-end runtime test.

# Проверки и остаток

Evidence содержит10 C/ASM диапазонов, factory/RTTI/vtable literals/exports и hash-pinned прежние материалы. Независимый verifier читает PE без capture mapper, сверяет byte continuity, все direct calls/branches основных тел и semantic checkpoints, семь ключей/offsets, семь conditional world stores, три message triplets и ABI Rules calls. После интеграции ожидаются только3 новых REVIEW; два updated REVIEW имеют все прежние evidence references плюс новые. Старый graphics notes JSON не меняется и допускается как исторический дубликат строго для этих двух адресов с прежним hash.

Открыты own-field save coverage, actual map activation/callers, concrete Rules20/6c behavior и consumers world model1..4, полный engine handling empty pooled strings, network/runtime/render parity. Нельзя объявлять эти пункты закрытыми только потому, что class vtable найден. В рабочей навигации устаревшие вопросы о принадлежности этих двух методов удалены; исторические документы остаются неизменными.
