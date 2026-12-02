# MP5: параметры прицела, переключение и отложенный удар

Pass168; четыре новых полных локальных REVIEW из прежней очереди. Оригинальный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полные сохранённые C сопоставлены с непрерывными native ranges; DLL не загружалась и не исполнялась. Имена аналитические. Адреса и offsets hex, animation IDs и интервалы decimal. W=this weapon, P=[W+160], V=[P+4], WP=[W+4], G=[10223188], S=[G+98]. Все четыре функции: ECX=W, нет stack arguments, plain RET; EAX не является нормализованным bool.

Native RTTI `.?AVCMp5@@`, vptr101b4288: slot12c→1005a820,130→1005a550,1a8→1005bc60,1ac→1005c240,198→1011f5d0. Существующие связи: [жизненный цикл MP5](../server-mp5-lifecycle/contract.md), [полный parser параметров](../server-glock-iron-entry/contract.md), [named player animation](../server-player-animation-request/contract.md), [отложенный WeaponMelee](../server-weapon-melee/contract.md). Похожие Glock handlers использованы для навигации и contracts общих callees; поведение MP5 установлено по собственным bytes.

## 0x1005a550 — CMp5_ExitIronSights

Выход из прицела без локальных guards перечитывает четыре script-параметра, посылает IronSights с нулями и CameraZoom(350,0,0), пишет V.vuser2.x=90, запускает animation11, снимает iron-byte и выставляет три cooldown на now+0.3. Фактический idle deadline отдельно зависит от model sequence duration. Функция не проверяет owner, clip, reload, sprint, suicide state, прежнее положение прицела или cvar; это обязанности вызывающих путей.

Порядок lookup: `ironsight_forward`, `ironsight_right`, `ironsight_up`, `ironsight_zoom`. Для каждого100dff70 получает свежий ECX=P и stack(key,S+W110). Возвращённый EAX char* сканируется до NUL без NULL/bounds guard. Пустая строка сохраняет прежнее соответствующее поле. Непустая вызывает ВТОРОЙ lookup того же ключа с заново прочитанными P/S/script, и только второй результат преобразуется, без повторного empty check. Это4–8 отдельных file loads общего parser, не единый snapshot. Первые три conversion1016f5ec возвращают ST0, FSTP DWORD записывает float32 W17c/180/184. Zoom через1016b55e возвращает signed DWORD→W188. Cast-to-int и wchar_t в C — артефакты типов. Здесь нет clamp/errno/end-pointer проверки. Wrapper1016f5ec передаёт(text,NULL) в1016da44; deeper CRT/locale semantics не расширены этим packet.

Несмотря обновление W17c..188, первое сообщение передаёт именно нули: MessageBegin(1,id[10226668],NULL,current P.edict), COORD(0),COORD(0),COORD(0),BYTE(0),BYTE(0),End. Ограниченный native registration range подтверждает IronSights с variable size−1. Второй MessageBegin(1,id[102265cc],NULL,заново P.edict), COORD(350.0f=43af0000),BYTE(0),BYTE(0),End; это CameraZoom с size−1. Регистрация сохраняет EAX после подготовки аргументов следующего сообщения: нельзя приписывать id имя соседнего PUSH. Обычный engine wire этих типов даёт соответственно8 и4 bytes; код не передаёт номер сообщения как константу. Значение350 не заменяется90 и не объявляется углом FOV по одному названию.

После обоих сообщений заново P/V: MOV V274,42b40000 (90.0f). Native ENTVARS descriptor называет274 `vuser2`, то есть изменён только x-компонент вектора, не pev.fov. Затем virtual198(11,1,0)→1011f5d0: player weaponanim и SVC35, без выбора по clip. После callback BYTE W178=0. Fresh now float32 повышается CVTPS2PD, ADDSD с native double0.3@101a1378, CVTPD2PS; один результат записывается W1d4,W1d0,W1cc именно в таком порядке. Это next tertiary/secondary/primary attack по native descriptors; не ADDSS с float0.3.

P загружается до этих трёх stores. Sequence=[P.V+21c] кладётся на стек, затем GetModelPtr(WP.edict) получает только один аргумент. ADD ESP,4 оставляет sequence; PUSH model и cdecl1000f390(model,sequence), cleanup8. Таким образом используется модель weapon world entity с player weaponanim, не автоматически viewmodel. ST0 duration плюс заново прочитанное now через x87 FADD, FSTP DWORD→W1d8. Duration helper и его NULL/sequence/fps границы описаны отдельно. Callback/time/model snapshots не сливаются. Нет собственных изменений ammo/clip, reload, P308, sprint/suicide state или возврата проверки успеха анимации.

## 0x1005a820 — CMp5_EnterIronSights

Вход без локальных guards читает те же четыре script-параметра и отправляет их клиенту; назначает animation8 и BYTE W178=1, после чего обновляет три cooldown на now+0.3 и отдельно idle deadline по model duration. Native slot12c; функция самостоятельно не проверяет кнопку, прежнее iron-state, ammo/clip, owner, sprint, reload, suicide или cvar.

Весь lookup prefix1005a820..1005a9ae повторяет установленную выше структуру:4 обязательных и до4 дополнительных100dff70(key,S+W110), fresh owner/path на каждом, scan-to-NUL, пустой первый результат сохраняет поле, второй не перепроверяется. Float conversion→W17c,180,184; integer conversion→W188. Даже ошибочный/пустой второй result не заменяется придуманным default. Данные не очищаются перед lookup и не считываются атомарно.

IronSights: MessageBegin(1,id[10226668],NULL,current P.edict),COORD(W17c),COORD(W180),COORD(W184),BYTE(W188),BYTE(1),End. Поля перечитываются по одному между engine calls; WriteByte получает полный DWORD zoom (wire low8). Затем отдельный CameraZoom для заново прочитанного P.edict:COORD(350.0f),BYTE0,BYTE0,End, точно как при выходе. Подставлять zoom вместо350 нельзя. Визуальный interpolation/FOV потребителя не доказывается этим server body.

После сообщений MOVD/CVTDQ2PS численно конвертирует signed int32 W188 в float32 и записывает V274=vuser2.x. Это не bitcast и не low8: значения вне byte range способны различаться на wire и в server field; большие signed int округляются по текущему MXCSR. Затем virtual198(8,1,0), BYTE W178=1 уже ПОСЛЕ animation callback. Свежий now→double+0.3→float32, stores W1d4,W1d0,W1cc. Далее sequence current P.V21c сохраняется через одноаргументный GetModelPtr(WP.edict) для двухаргументного duration1000f390(model,sequence); fresh now+x87 ST0→W1d8. Клип не выбирает sequence. Порядок повторных owner/time reads и арифметика соответствуют выходу, конкретные addresses закреплены в verify.py.

## 0x1005bc60 — CMp5_SecondaryAttackSchedulePlayerMelee

Удар прикладом разрешён после двух attack deadlines, вне sprint/suicide и только без прицела. Он ставит player Think=100f9790 после scheduler delay0.3f, запрашивает player sequence `mp5_melee`, weapon animation18 и блокирует primary/secondary/idle до now+1.25. Само попадание выполняется отложенным Player::WeaponMelee; немедленного trace/damage в этом теле нет.

Native gate order: snapshot now, COMISS(W1cc,now)/JA return, затем W1d0 аналогично; DWORD W128==0, DWORD W140==0, BYTE W178==0. Ordered deadline>now блокирует; equality и unordered NaN при masked FP exceptions проходят. C-выражение deadline<=now не передаёт NaN-путь. Нет gate W1d4/idle/reload/ammo/stamina/buttons/alive и нет local ownerNULL guard. W128=m_iSprintState, W140=m_iSuicideState, W178=m_bIronSights.

Current P.virtual8(float bits3e99999a,0.3f), native CBasePlayer table101a4da8/+8→1000e1f0. Wrapper передаёт P.virtual4(delay,0), concrete10017110; это player scheduler, включая его linked-scheduler ветви, не weapon1011f680. После его возврата P перечитывается, P78=100f9790. Затем ещё свежий P получает100ea240("mp5_melee",0), RET8. Named lookup failure не отменяет уже назначенный callback. Далее W.virtual198(18,1,0); нет clip-dependent sequence.

После callback fresh float32 now→double+native double1.25@101a1e80→float32, stores W1d8,W1d0,W1cc. W1d4 и P308 не трогаются; патрон не расходуется. Callback100f9790 позже берёт current active weapon P252c, поэтому не следует считать W захваченным владельцем удара. Его skill/trace/hull/damage/sound/recoil контракт уже отдельный. Nominal scheduler delay не является гарантией wall-clock запуска ровно через0.3 секунды; движковый frame и cancellation остаются внешними.

## 0x1005c240 — CMp5_TertiaryAttackToggleIronSights

Обработчик нажатия кнопки прицела, не отпускания: при разрешённых таймерах и состояниях проверяет native PLAYER.m_afButtonPressed+22b0 бит0x40, читает ironsights_toggle и включает/выключает iron через virtual12c/130. Сам не отправляет сообщения, не меняет timers/animation кроме вызванных handlers.

Snapshot now; по порядку W1cc,W1d0,W1d4 COMISS/JA: ordered>now возвращает, equality/unordered NaN допускаются при masked exceptions. Далее W128==0, W140==0 и TEST BYTE[P+22b0],40 nonzero. Проверяется именно edge pressed, не pev.button и не m_afButtonReleased; старшие биты поля не читаются. Нет guard reload, clip, ownerNULL или alive.

CVarGetFloat1022302c("ironsights_toggle") возвращает ST0, округлённый FSTP float32 в local. UCOMISS с+0, LAHF, TEST AH,44, JP: ordered nonzero и NaN разрешают toggle без проверки старого iron; при ordered ±0 разрешено только W178==0. Поэтому cvar0+уже включённый прицел ничего не делает; выход по отпусканию находится в frame1005ab10, не здесь. Native NaN branch явно сохранён, FP trap режим функцией не устанавливается.

При разрешении старый BYTE W178 читается один раз, SETE нормализует новый BYTE=(old==0) и записывает ДО callback. Old0→virtual12c1005a820; любой oldnonzero→virtual1301005a550. Noncanonical старыйbyte2 тоже даёт0 и exit. Конкретные enter/exit затем повторно записывают iron byte после animation callback. Отката при ошибке callbacks нет; W1d4 здесь только проверяется, далее обновляется callee. Нельзя реализовать этот handler как прямой toggle одного client FOV.

## Остаточные границы и следующая очередь

Четыре полных локальных тела разобраны, support не получает дополнительных REVIEW. Frame1005ab10 (в том числе отпускание прицела, reload/sprint и scripted states), begin1005bf40/cancel1005c0c0/shot1005c1b0 и small1005c390 ещё требуют отдельных полных native contracts. Предыдущий queue-label `suicide/release` смешивал эти пути:1005c240 теперь доказан как pressed-edge aim toggle,1005c1b0 — отдельный scripted SuicideShot, не release. Historical packets сохранены; актуальная очередь исправляется в WORKBOARD/TOPICS.

Не заявлена полнота всей игры, всех callers, runtime parity, реальных script/model значений, deeper CRT, client camera/rendering или engine scheduling. Tests проверяют происхождение bytes, ABI/branches/data bindings и сохранность каталога; это статическая проверка, не визуальная. Исходники/ресурсы рабочей игры не изменены.
