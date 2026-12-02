# CCoFCredits: создание, Spawn и финальные события c_cof_cabin

PASS228. Только статический реверс оригинального server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Три новых полных C/native тела; три support тела не пересчитываются. Use100a2710 уже подробно разобран в [server-unlock-callers](../server-unlock-callers/contract.md); его карточка и исторические доказательства не изменены. Игра и ресурсы не изменялись, DLL не исполнялась.

T=объект, V=[T+4]=entvars. Адреса и offsets hex; величины и индексы карты decimal. Названия методов предложены для навигации; RTTI сохраняет точное CCoFCredits.

## 0x1008f9e0 — GetClassPtr_CCoFCredits

Полное92-byte cdecl(pev) тело. При NULL pev вызывает CreateEntity10222f9c, при успехе использует edict+80. Если edict.private7c уже ненулевой, возвращает его в EAX без проверки класса, перезаписи vptr или Spawn. Иначе PvAllocEntPrivateData10223044(edict,0xdc), затем object.vptr=101c8a70, object+4=pev; native возвращает object в EAX, хотя C показывает void. Отказ CreateEntity оставляет NULL для dereference; отказ allocation приводит к store[NULL+4]. Безопасный fallback здесь отсутствует.

RTTI COL101fe750, TypeDescriptor1021e940, name `.?AVCCoFCredits@@`. Slots2c→1009cb20 Spawn,30→1000df90 inherited empty Precache,34→1000dba0 inherited KeyValue,38/3c→10018000/10017f30 base Save/Restore,40→1000df40, e0/e4→1000e2a0/1000e2b0, **e8→100a2710 direct Use**. Factory не вызывает Spawn/Use и не записывает собственные callbacks или данные титров. Inherited ObjectCaps1000df40 при T14!=NULL сначала вызывает parent.virtual40 ради side effect, затем всегда возвращает0. Это не FCAP_IMPULSE_USE entity для взаимодействия кнопкой игрока; внешний dispatch virtualUse остаётся возможным.

## 0x1009cb20 — CCoFCredits_Spawn

Полное101-byte thiscall тело: SetOrigin helper10119fe0(T,&V.origin8); freshV.solid10c=0/SOLID_NOT; freshV.effects118=80h/EF_NODRAW полным присваиванием; V.v_angle74..7c копируется из runtime vector10222f34..3c. Затем читает float V.fuser1(+258): если ordered value>700.0, записывает700.0. Native COMISS/JBE оставляет equal, меньшие значения и unordered NaN неизменными при обычной маскированной FP exception; +infinity ограничивается700, -infinity сохраняется. Локального lower clamp нет. Float700 имеет bits442f0000; константа по101a1f3c подтверждена raw bytes.

Порядок включает перечитывание V после SetOrigin и между stores; effects присваивается, а не OR. Shared vector в BSS не объявляется прочитанным runtime нулём. Support SetOrigin сначала вызывает T.virtuald0; при ненулевом результате копирует origin в T618..620, затем вызывает engine SetOrigin10222fb8(V.edict,origin). Сам Spawn не вызывает virtual Precache, не меняет movetype/model/message/iuser1/spawnflags и не назначает Think/Touch/Use callbacks, не планирует титры и не отправляет Credits. Число700 ограничивает fuser1, а не iuser1 и не доказанный здесь таймер длительности титров; последующий consumer fuser1 ещё требует отдельного поиска.

## 0x100aa240 — cof_credits_ExportThunk

Полный5-byte E9 tail jump→1008f9e0, export ordinal430. Развёрнутое C описывает фабрику, но машинное тело только передаёт управление и исходный stack argument. Не считать его вторым отдельным созданием объекта или запуском титров. Цепь export→factory→RTTI/vtable→Spawn/directUse установлена по оригинальным bytes.

Use100a2710 проверяет ненулевой activator, но не требует, чтобы он был игроком, и не разыменовывает этот аргумент; caller/type/value игнорирует. Затем обходит клиентские player slots и посылает каждому найденному объекту Credits. Его полный reward/write/protocol контракт закреплён в прежнем пакете и сюда не дублируется. Spawn сам Use не запускает; наличие объекта на карте не доказывает отправленное сообщение.

# c_cof_cabin: authored chain до титров

Проверен полный неизменный BSP hash из PASS227. Entity lump offset/size/hash, raw snippets и ordered key pairs закреплены для семи entities. Индексы с0 включают worldspawn. Это статические свойства карты, не runtime trace, не гарантия расписания или фактических callbacks.

* 354 cof_triggeron targetname=triggern_on,target=triggern → 352 trigger_once model*43,targetname=triggern,iuser1=1,target=multiwin. Контроллер лишь снимает gate; остаются условия будущего контакта, описанные PASS227.
* Единственный literal targetname=multiwin: **324 multi_manager**. Его пары: killkukljud=0,e1music223=35,killconctext=34,creditss=35,blurratilldet2=1,gaytt=0,doc_vis=0,polis1mdl_inv=0,2polis1mdl_inv=0,polis2mdl_inv=0,2polis2mdl_inv=0,fadeinfromwin=1,fadeintowin=0,multiend1=1. Числа фиксируются как authored строки; точные conversion/sort/timing/reentry semantics multi_manager этим пакетом ещё не аттестованы.
* **347 cof_credits**,targetname=creditss, message=cc4_credits.txt,iuser1=15,spawnflags=4.
* **353 cof_credits**,targetname=killconctext, без message,iuser1=20,spawnflags=1. Имя killconctext не означает remove entity: это тот же класс с другим набором полей.
* Именем **multiend1** обладают **два multi_manager:315 и318**, а не один. Raw ordered key pairs обоих сохранены. 315 содержит scrolltext=0,conccll=7,win_camera2=18,trigger_stats=100; 318 содержит win_camera=0,fadeintowin2=30,statskamera1=34 и другие пары. Поиск только первого совпадения потеряет вторую authored ветвь. Фактический all-match dispatch и порядок требуют проверки manager/FireTargets paths; здесь не утверждается, что оба уже наблюдались исполняющимися.

# Как различаются два сообщения Credits

Следующее — вывод из pinned server Use и authored keys при условии обычного engine назначения этих полей и фактического вызова Use с ненулевым activator; не клиентская визуальная проверка. Номер поля — из полной wire таблицы server-unlock-callers.

| Поле | creditss347 | killconctext353 |
|---|---|---|
|1 BYTE: message!=0 && !(spawnflags&4)|0 из-за flag4, несмотря на непустой message|0 при default message0|
|2 STRING: построенный путь|gameDir + /txtfiles/cc4_credits.txt|gameDir + /txtfiles/credits.txt при default message0|
|19 BYTE: iuser1|15|20|
|20 BYTE: spawnflag1|0|1|
|26 BYTE: Stats marker|0|0|

Следовательно flag4 у347 **не подавляет весь Credits message** и не отменяет формирование пути: он влияет на первый BYTE. Значения15/20 — именно передаваемые iuser1; не называть их секундной длительностью без проверки client consumer. У353 flag1 подавляет основной reward block и передаётся отдельно; непустое название target не заменяет отсутствующий message. Отсутствие map key означает только отсутствие ключа; default0 зависит от обычной engine entity initialization, которая данным пакетом не исполнялась. Остальные wire поля зависят от player state; их нельзя вывести из этих snippets. Путь строится на сервере, сам Use файл титров не открывает.

# Остаток и проверки

Закрыты ранее pending фабрика, Spawn и export. Пакет сохраняет старые REVIEW без изменений и не считает существующий Use второй раз. Проверки: полные C/ASM диапазоны и native bytes, все primary direct calls/branches, factory template, RTTI, virtual slots, API indices, float clamp, PE export, exact BSP snippets и multiplicity имён. Идемпотентное воспроизведение capture/notes, отдельная реализация PE mapper и проверка каталога не являются независимым вторым аналитиком или runtime equivalence.

Продолжение: multi_manager KeyValue/Spawn/Use/Think/clone и порядок двух multiend1, клиентское значение каждого Credits field и sender fuser1 consumer, назначение стандартных entity keys/aliases/runtime contacts. Цепь камер, blur, audio и текстовых событий после multiwin ещё не объявляется полностью восстановленной. Прежние пакеты227/224 остаются историческими; этот пакет дополняет их вопрос downstream receivers.
