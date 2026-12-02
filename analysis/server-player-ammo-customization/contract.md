# Player: AmmoX delta sync, fallback weapon, framerate and custom decal callbacks

Статический разбор оригинального hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Семь новых REVIEW, 16 сохранённых C и 16 диапазонов ASM. Целевой DLL не запускался; файлы игры не изменялись. Полные тела семи primary сверены с native bytes. У больших Spawn/UpdateClientData/weapon callers рассматриваются только явно сохранённые окна, а не все ветви этих функций.

Навигация: синхронизация патронов — 100f1ec0; запасной выбор оружия — 100f1df0; восстановление host_framerate — 100f2d00; пользовательская декаль — setter100f2df0/getter100dff60, подключение игрока1001d830 и customization callback1001e6e0. Предыдущий разбор изменения патронов/strip: `analysis/server-weaponstrip/contract.md`; клиент AmmoX: `analysis/client-queue/contract-extra.md`; DLL_FUNCTIONS: `analysis/server-dispatch/contract.md`.

| Поле | Подтверждение / смысл |
|---|---|
| P+2514, шесть pointer slots | descriptor m_rgpPlayerItems, type3, count6 |
| P+252c / P+2534 | descriptors m_pActiveItem / m_pLastItem |
| P+2540, 32 int | descriptor m_rgAmmo, type10, count32 |
| P+25c0, 32 int | previous-sent comparison cache по native100f1ec0; отдельного descriptor в 207 записях PLAYER нет |
| P+2660 | custom decal frame count по setter, customization и потребителю; отдельного descriptor в PLAYER нет |
| P+2818 | descriptor m_iMoValue, type10, count1 |
| Item+160 / Item+164 | descriptors m_pPlayer / m_pNext |
| V+0 / V+118 / V+134 / V+19c | descriptors classname / effects / frame / owner |

Имена cache и custom decal frame count описательные; имена оригинальных C++ members для них не найдены в этой таблице. Отсутствие descriptor не доказывает отсутствие иного сохранения. V — entvars*, P — private player object. Везде 32-битная Windows ABI. Native player vtable101a4da8: slot2c→100f4090, slot258→100f6ca0; полный размер vtable не утверждается.

## 0x100f1ec0 — CBasePlayer_SendChangedAmmoX_CacheBeforeClamp

Thiscall P, без стековых аргументов, RET: проходит все 32 m_rgAmmo, включая индекс0. Для изменённого значения сначала пишет исходный int в cache+25c0, затем при установленном sign bit обнуляет текущий ammo и отправляет MSG_ONE AmmoX: BYTE index, SHORT текущий ammo.

Native100f1ed0 загружает DWORD current, сравнивает с [currentPointer+80h]; JE100f1f1b пропускает и clamp, и message. MOV cache100f1eda предшествует TEST/JNS100f1ee0..ee2 и MOV current=0 при negative. Индекс EDI0..31, указатель ESI+=4, signed JL после CMP32; this сохранён в EBX. Ни верхнего clamp, ни проверки msg ID102264e8, recipient, живого состояния игрока или класса здесь нет. Определённого возвращаемого EAX нет.

MessageBegin(1,global102264e8,NULL,P.pev.edict+20c), WriteByte(index), WriteShort(*ESI), MessageEnd. Native100f1f0a заново читает текущий ammo после MessageBegin и WriteByte, поэтому cache хранит значение до этих внешних вызовов, а отправляемое значение читается позднее. Утверждение о повторной отправке предполагает отсутствие внешнего изменения состояния между вызовами. Данные не проходят преобразование к BYTE count: используется engine slot50 WriteShort. AmmoX зарегистрирован с размером3: PUSH3, PUSH101dac54="AmmoX", callRegUserMsg100e628c, storeID100e6294. Результат регистрации другого сообщения до этого store не перепутан с AmmoX.

Пограничные случаи: current=-2/cache=5 → cache=-2,current=0,send0; следующий вызов без внешних изменений → cache=0,send0 повторно; третий ничего не отправляет. current=-2/cache=-2 → нет ни clamp, ни send, отрицательное значение сохраняется. current=70000/cache=0 → server current/cache остаются70000, WriteShort получает70000 без верхнего ограничения. Это статические примеры ветвления, не наблюдение сетевого трафика. Клиентский handler1001b110 ранее разобран: BYTE index и abs(signed SHORT), см. указанный клиентский пакет; совпадение полного server int с отображаемым клиентом не гарантируется.

Связь с обновлением игрока: native100f8552 выставляет ECX=EBX, call100f8554→100f1ec0; затем условно вызывает object(P+230c).virtuale8(P,P,2,3.0) и начинает обход шести item heads. Это подтверждённое окно внутри100f6ca0, а не завершённый разбор всей функции. Предыдущий strip-пакет уже связал P.virtual258 с100f6ca0; теперь известен конкретный путь его ammo sync.

## 0x100f1df0 — CBasePlayer_FallbackWeapon_CountNodesThenIndexHead

Thiscall P, RET: считает все узлы шести списков m_rgpPlayerItems, кроме узлов с точным classname weapon_action; при ненулевом счётчике вызывает RandomLong(1,count), затем использует возвращённый int непосредственно в адресе P+2514+4*result. Ненулевому указателю вызывает virtual144 и virtual150. Это не выбор N-го подходящего узла списка.

Native100f1e05..1e7b: шесть head slots, цепочки через Item+164. String base gpGlobals+98 загружается один раз на каждый непустой список, classname читается из Item.pev+0. Inline byte comparison case-sensitive, исключает только точное "weapon_action" с терминатором. Count32-bit в EDI увеличивается на каждом несовпадении; cycle/overflow guards нет. Не проверяются ownership, ammo, доступность Deploy, active state или число узлов в слоте.

При count==0 сразу возврат. Иначе PUSH count/PUSH1, engine slot90 RandomLong102230b0; после вызова EAX без -1 и без bounds-check становится scaled index в MOV ESI,[P+EAX*4+2514]100f1e90. Если ESI==0 — возврат. Нет обхода до N-го элемента, повторного RNG или повторной проверки weapon_action. У результата1 адресslot1, результат6 адресP+252c (m_pActiveItem), результат8 адресP+2534 (m_pLastItem), а не элемент массива из шести голов. Фактические достижимые count/результаты в конкретной игровой ситуации ещё не установлены.

Оба virtual вызова получают тот же сохранённый ESI в ECX; vtable заново читается после первого вызова. Return144 игнорируется: virtual150 вызывается и при EAX0 от первого callback. Lifetime/null проверки между ними нет, P.active/last напрямую этим телом не присваиваются. Нельзя называть callbacks безусловно успешным переключением: конкретные derived144/150 и их побочные эффекты отдельная очередь. Символический пример: единственный допустимый узел в head0, остальные головыNULL, RNG вернул1 → указатель head1=NULL, callback нет, хотя count1.

Native caller windows подтверждают ECX=weapon.m_pPlayer+160 перед calls10032f8d,100362a4,1003f213. Последние два принадлежат сохранённым CDualWeapon::ThrowRemove и CFlare::ThrowRemove; в обоих окнах вызов происходит только после ненулевого результата100e2530. Их предыдущие ветви, полное удаление/выбор оружия и все остальные references не объявляются закрытыми этим пакетом.

## 0x100f2d00 — CBasePlayer_ApplyMoValueToHostFramerate

Thiscall P, RET: читает DWORD m_iMoValue+2818; при нуле вызывает CVarSetFloat("host_framerate",0.0), при любом ненуле — CVarSetFloat("host_framerate",float32 bits3ba3d70a), то есть приблизительно0.005. Меняет глобальную cvar через engine API, не поле скорости одного игрока.

Native CMP DWORD [ECX+2818],0, JNE100f2d20; это integer/bool test, не сравнение float и не проверка строго1. Оба пути создают два cdecl arguments и делают call через10223034 (engine slot59), затем ADD ESP8 и RET. Float constant передаётся непосредственными raw bits, без x87-конверсии. P+2818 не меняется. Предыдущее значение cvar не читается и не сохраняется; проверки singleplayer/multiplayer, полномочий, времени или положительности поля отсутствуют.

Native100f4681 вызывает отдельно уже разобранный ThirdPerson helper100f2d40, затем100f4686 ECX=EDI и100f4688 call100f2d00 в Spawn100f4090. Ненулевое m_iMoValue имеет одинаковый локальный эффект для1 и -1. Значение0.005 является параметром host_framerate, а не доказанным коэффициентом замедления: engine-consumer, все writers m_iMoValue и итоговый временной масштаб требуют отдельного разбора. Сохранение самого DWORD подтверждено PLAYER descriptor10218568.

## 0x100f2df0 — CBasePlayer_SetCustomDecalFrameCount_OneToSeven

Thiscall P с одним int argument, RET4: сохраняет значения1..7 в P+2660; все остальные 32-битные значения превращает в -1. Это диапазон числа кадров пользовательской декали, связанный с PlayerCustomization и последующим spray consumer.

Native100f2df3 EDX=argument; ESI=-1; LEA EAX,[EDX-1] с 32-битным wrap; CMP EAX,6; unsigned CMOVA EDX,ESI; MOV [ECX+2660],EDX. Включены оба конца1 и7; 0,8,-1,INT_MIN,INT_MAX дают-1. Это не clamp к1/7. Setter не вызывает сеть, загрузку текстур или изменение текущего entvars.frame.

Callback1001e6e0 передаёт custom+94 только для type3; ClientPutInServer1001d830 явно вызывает setter(-1) до Spawn. Дескриптор для P+2660 в данном PLAYER save table не найден, что само по себе не доказывает поведение полного save/restore. Потребитель100f66c0 получает getter владельца и использует -1 как ветку обычной декали, остальные значения как предел анимационных кадров; полный consumer остаётся support, без нового REVIEW.

## 0x100dff60 — CBasePlayer_GetCustomDecalFrameCount_Raw

Thiscall P, RET, семь байт: MOV EAX,[ECX+2660]; RET. Возвращает полный сохранённый DWORD custom decal frame count без повторного ограничения, проверкиNULL или преобразования.

Связь установлена не по тривиальному getter отдельно: общий offset2660 с setter100f2df0, PlayerCustomization1001e6e0 и вызов100f66df внутри100f66c0. Consumer извлекает private object из своего pev.owner+19c→edict+7c; при отсутствии owner/private сам подставляет-1, иначе вызывает getter с ECX=owner.private. Native100f6765 сравнивает результат с-1. Дальше ordinary-decal branch и player-decal branch различаются, последняя преобразует entvars.frame float в int через CVTTSS2SI, передаёт его101196c0 и сравнивает предыдущее frame с float(count-1), увеличивая frame на1. Внешние decal helpers, их сеть, ресурсы и lifetime не считаются разобранными здесь.

Поскольку getter не валидирует, корректный диапазон1..7/-1 можно гарантировать только если последний writer — рассмотренный setter и не было иных записей. Все alias/bulk/save writers поля данным пакетом не исключены.

## 0x1001d830 — ClientPutInServer_ResetCustomDecalThenSpawn

DLL_FUNCTIONS slot18, cdecl(edict*), RET: получает/создаёт CBasePlayer для edict+80, сбрасывает custom decal frames в-1, вызывает player.virtual2c (для native player→Spawn100f4090), затем ставит pev.effects|=20h (EF_NOINTERP).

Таблица102119f8+18*4=10211a40 содержит1001d830; GetEntityAPI100183d0 при version140 копирует50DWORD из этой таблицы. В теле EAX=argument+80h передаётся100125e0. Native factory support при existing private возвращает его без переинициализации; при allocation0x281c устанавливает vtable101a4da8 и pev. После helper callback сохраняет P в ESI, ECX=P, PUSH -1 и call100f2df0; затем ECX=P, call[P.vtable+2c]. Effects pointer P+4 перечитывается после виртуального Spawn, OR сохраняет остальные bits.

Нет NULL проверки edict, возвращённого P, класса existing private или ветви смерти/спектатора. Helper failure не является защищённым возвратом: native10012634 делает XOR EAX,EAX и запись [EAX+4]=entvars при allocation failure. Это поддерживающее доказательство пути без graceful handling, а не утверждение, что отказ случался в игре. Callback не вызывает engine client command или загрузку custom resource, не устанавливает число кадров из настройки; он именно задаёт sentinel до Spawn. Полный Spawn и последующие engine effects не закрываются здесь.

## 0x1001e6e0 — PlayerCustomization_ValidateTypeAndSetDecalFrames

DLL_FUNCTIONS slot29, cdecl(edict*,customization*), RET: валидирует наличие edict/private и customization, принимает type0..2 без действия, для type3 передаёт nUserData2 в setter100f2df0. Иные signed type дают AlertMessage(at_console, diagnostic) через tail JMP.

Таблица10211a6c содержит1001e6e0. Сначала NULL edict или edict+7c==NULL → "PlayerCustomization:  Couldn't get player!\n". Только после этого проверяется customization: NULL → "PlayerCustomization:  NULL customization!\n". Пустой private не создаётся. Native ECX загружается из edict+7c до ветвления и остаётся this setter. Type DWORD custom+44: JS ловит отрицательные, signed CMP2/JLE принимает0,1,2 молча; CMP3/JNE отправляет unknown diagnostic, а3 вызывает setter(custom+94). Диагностика unknown: "PlayerCustomization:  Unknown customization type!\n". Предыдущее значение frame count сохраняется на no-op/error путях.

Соответствие сохранённому 32-bit SDK custom.h: customization.bInUse4bytes, resource начинается+4; resource.type расположен после64-байтного имени, итого+44. resource размер88h с 4-byte alignment; bTranslated+8c,nUserData1+90,nUserData2+94. Enum t_decal=3; это ABI-сопоставление header и native accesses, не наличие восстановленного debug type. bInUse, bTranslated, filename, md5, pInfo/pBuffer и длина структуры здесь не проверяются; типы4..6 также попадают в unknown независимо от enum SDK.

Все три error пути переписывают два входных stack slots значениями(1,literal), восстанавливают EBP и JMP DWORD[1022303c] (engine slot61 AlertMessage). Это хвостовой вызов cdecl, не Ghidra "unrecovered jumptable". Нет дополнительного вызова после AlertMessage. Нормальные пути заканчиваются plain RET, стек двух arguments очищает вызывающий. Валидация frame count происходит только setter: customization value0/8/negative превращается-1,1..7 принимаются.

Очередь после пакета: полное тело player100f6ca0, все источники и engine-consumer m_iMoValue/host_framerate, actual inventory shape и конкретные144/150 callbacks; полный spray100f66c0 и его decal helpers, alias/bulk writers2660 и cache initialization; ранее открытые strip registry/caller/removal вопросы остаются. Статические утверждения не заменяют runtime equivalence с оригиналом.
