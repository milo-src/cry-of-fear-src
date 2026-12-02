# CCamera: создание, экипировка и idle

Статический pass80 оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять новых адресов; полный сохранённый C и native ASM каждого тела прочитаны. Проверка сверяет непрерывное покрытие байтов с PE, RTTI, virtual slots, API, литералы и save descriptors. Игра не запускалась, исходники порта и ресурсы не менялись. Это описание исходного поведения, не готовая реализация и не runtime parity.

Обозначения: W=private object камеры, V=[W+4], P=[W+160], G=[10223188], S=[G+98]; смещения hex. Native RTTI CCamera@101ab67c: CBasePlayerWeapon → CBasePlayerItem → CBaseAnimating → CBaseDelay → CBaseEntity, mdisp0. Slots: 2c Spawn,30 Precache,13c GetItemInfo,144 Deploy,14c Holster,158 ItemPostFrame10026db0,198 SendWeaponAnim1011f5d0,1a4 PrimaryAttack10027280,1a8 SecondaryAttack,1c4 WeaponIdle,1cc return1,1d4 random idle. В этом пакете ItemPostFrame не закрыт; PrimaryAttack уже разобран в server-camera-photo. Имена методов — аналитическое сопоставление ролей, не найденный исходный C++ заголовок.

Native descriptors подтверждают W10c=strwmodel,W110=script,W128=m_iSprintState,W140=m_iSuicideState,W160=m_pPlayer,W168=m_iId; W1cc/1d0/1d8 — primary/secondary/idle TIME, W1e4=m_iClip. В ITEM table реально есть ДВЕ записи с именем m_iSprintIdleAnim1 и offset158: INTEGER10 и TIME15. Не исправлять одну на предполагаемое поле15c. Имена W15c/16c/170/174 не получены из этой таблицы; значения и роль описываются по обращениям. PLAYER P3f4=m_bFirstDeploy имеет type12/count33, но native Deploy обращается к BYTE[P+3f4+id], без stride4. Этот ABI нельзя заменять generic сериализацией BOOLEAN. V.classname0 STRING1,V.modelb8 MODELNAME16,V.renderfx160 INTEGER10 — отдельное пространство entvars. Имена P308 как player attack deadline и V21c weaponanim установлены связями с существующими weapon contracts/progdefs, не выдуманной save-записью.

## 0x100277d0 — CCamera_SpawnWithModelAndScriptOverrides

ECX=W, no stack args, plain RET. Сначала V.classname = literal `weapon_camera`−S, затем fresh virtual30 Precache. Это вычисление string_t смещения, не AllocString. После callback прочитать W170, затем записать W168=5. Если сохранённый W170 ненулевой, SetModel(W.edict,S+W170), иначе SetModel с literal `models/weapons/camera/w_camera.mdl`. W170 читается до записи id; S и V.edict берутся позднее.

После SetModel установить clipW1e4=-1 и вызвать inherited FallInit1011d150. Затем проверить W110, записать W158=11 и W15c=666, сохраняя flags сравнения. Если scriptW110 был0, повторять: fresh S; offset=literal `inventoryitems/weapons/weapon_camera.txt`−S; W110=offset; пока offset==0. Native обратный JE использует flags SUB, не повторный load W110. Нормально это один проход; если разность0, цикл продолжается. Не заменять на AllocString или добавлять защиту, которой в оригинале нет.

Далее ненулевой W174 заменяет W110. Независимо от всех overrides свежему V.renderfx присвоить99 и W10c=strwmodel присвоить default world-model literal−fresh S. Поэтому SetModel может использовать custom W170, но strwmodel всё равно содержит default; это наблюдаемая асимметрия. W128, P3f4 и weapon attack deadlines локально не инициализируются этим телом; эффекты FallInit описаны отдельно в server-item-lifecycle. Возврат не является стабильным bool успеха.

## 0x10027220 — CCamera_PrecacheDefaultAndOverrideModels

ECX=W, no args, plain RET. Всегда последовательно вызвать literal-model helper10116990 для `models/weapons/camera/v_camera.mdl`, `models/weapons/camera/w_camera.mdl`, `models/null.mdl`; затем literal-sound helper10116a30 для `weapons/camera/flash_charge.wav`, `weapons/camera/take_photo.wav`. Все пять вызовов выполняются до проверки custom полей.

Если W16c!=0, передать этот string_t в model helper10116940. После его возврата заново прочитать W170 и при ненулевом значении также вызвать10116940. Overrides дополняют precache defaults, а не заменяют его. Само тело не создаёт script/texture precache, не сохраняет returned model indices и не проверяет результаты; внутренняя policy helpers закреплена в server-resource-precache. Это не доказательство успешной загрузки ресурсов во время игры.

## 0x10026bf0 — CCamera_DeployFirstUseOrRedraw

ECX=W, no args, plain RET. Сначала сохранить W168=id и W160=P, затем W128=0. Если BYTE[P+3f4+id]==0, записать туда1 ДО вызова DefaultDeploy и выбрать sequence1; иначе выбрать sequence7. Нет bounds-check id, NULL guard P или проверки clip. Обычно Spawn задаёт id5, но здесь используется фактический текущий id.

Обе ветви вызывают1011c1a0(W,`models/weapons/camera/v_camera.mdl`,`models/null.mdl`,sequence,`crowbar`,0,0), шесть stack DWORD, callee RET18h. Caller сохраняет полный EAX helper при RET, хотя Ghidra пометила void. Флаг первого извлечения и W128 не откатываются при отказе helper. Общий helper вправе заменить viewmodel по W16c, выполняет свои guards/messages/model/duration операции — см. server-glock-deploy. Передача default literal здесь не означает игнорирование custom viewmodel внутри helper. Реальный смысл и вид sequence1/7 требует модели/исполнения, здесь подтверждены именно номера.

## 0x10026d70 — CCamera_HolsterAnimationAndPlayerDelay

ECX=W, no args, plain RET. Без проверок вызвать fresh virtual198(2,1,0). Concrete sender1011f5d0 обновляет weaponanim игрока и отправляет animation message; два дополнительных аргумента сам sender не использует. После callback взять fresh G.time и P, вычислить float32(double(float32(now))+double0.5), записать P308.

Константа double0.5 лежит101a1e48; native CVTPS2PD/ADDSD/CVTPD2PS, не предполагаемое одно float сложение. W1cc/W1d0/W1d8, state128/140, reload flag и think callback это тело не очищает. Нет отдельной длительности модели и нет проверки NULL владельца. Результат EAX не нормализован в bool.

## 0x10026d10 — CCamera_WriteItemInfoWithoutFlags

ECX=W, один out pointer, RET4, EAX=1. Записывает borrowed pointer out18=S+V.classname; затем out08=NULL,out0c=-1,out10=NULL,out14=-1,out1c=-1,out00=6,out04=0,out20=5,out28=1. Порядок перечисления соответствует native stores. Это slot6,position0,оба ammo names NULL/maxima -1,maxClip -1,id5,weight1 по ItemInfo layout.

Out24=iFlags остаётся НЕТРОНУТЫМ; тело не обнуляет весь output и не записывает W168. Поэтому нельзя автоматически приписать camera flags0 или изменение private id по аналогии с Glock. Имя берётся из фактического classname, не непосредственно из constant weapon_camera. NULL/size guards для out отсутствуют, allocation/копирования строки нет. Возврат1 сам по себе не доказывает, что внешний caller ранее инициализировал flags.

## 0x10027760 — CCamera_SecondaryAttackNoOp

Concrete virtual1a8 содержит ровно три байта C2 00 00: RET0. Не читает ECX, stack arguments или state, не выполняет сообщений/анимации и не устанавливает EAX/ST0. Это пустое действие, не функция, возвращающая false. Внешний dispatch кнопок и его собственные эффекты сюда не включены.

## 0x100277c0 — CCamera_Virtual1cc_ReturnTrue

Concrete virtual1cc содержит MOV EAX,1; RET, шесть байтов. Возвращает полный DWORD1 без чтения состояния, ECX, времени или аргументов. Точный исходный C++ смысл slot1cc пока не установлен по caller; название оставлено структурным, без предположения о reload/autoaim/decrement. Полное локальное тело известно, роль вызывающей ветви остаётся открытой связью.

## 0x10027900 — CCamera_WeaponIdleWithDurationDeadline

ECX=W, no args, plain RET. Всегда вызвать weapon-clock1011ab20 (native FLD float G.time/RET), сохранить ST0 во float32 local. Если W1d8 ordered>этого clock — выйти. Иначе прочитать новый G.time один раз и последовательно отсеять W1cc ordered>now и W1d0 ordered>now. Все три сравнения COMISS/JA: equality допускается, unordered NaN тоже проходит при masked FP exceptions; Ghidra запись <= не точно выражает этот крайний случай.

Дополнительно нужен W128==0, но W140 не проверяется. Вызвать virtual198(0,1,0). После callback свежий P.V.weaponanim21c PUSH-ится ДО GetModelPtr(W.edict). Оставшийся на стеке sequence не является вторым параметром engine GetModelPtr: после ADD ESP,4 и PUSH returned header он становится вторым аргументом cdecl1000f390(header,savedSequence). Это длительность фактического sequence после callback, не обязательно выбранного0; model pointer получен для weapon edict.

Helper duration возвращает ST0; добавить свежий float G.time через x87 FADD, сохранить FSTPfloat32 в W1d8. Нет записи W1cc/W1d0 или player deadline. Нет clamp на минимальную длительность, finite-check или проверки успешного playback. Guards/особенности duration helper, включая отрицательный sequence и fps, уже описаны в server-camera-photo/server-glock-deploy; здесь не добавляются новые safety guards.

## 0x10026c50 — CCamera_RandomIdleAnimationWithoutRescheduling

ECX=W, no args, plain RET. Сохранить один float now; три COMISS/JA отсекают ordered future W1cc,W1d0,W1d8. Equality и masked unordered проходят. Затем требуются DWORD W128==0 и W140==0. В отличие от WeaponIdle проверяется suicide state; clock helper здесь не вызывается.

Вызвать engine RandomLong(0,599); лишь результат50 допускает второй вызов RandomLong(0,2). Его результаты0→sequence4,1→8,2→9; другие значения дают выход без animation. Во всех трёх вызовах virtual198(sequence,1,0). Для sequence9 native передаёт PUSH EAX после последовательных SUB0,SUB1,SUB1, то есть третий argument0, не исходное значение RNG2.

После animation возврат без duration lookup и без записи каких-либо deadlines. Нельзя добавлять reschedule или выводить частоту в секунду из RNG bounds: она зависит от внешнего caller/frame cadence. Полный ItemPostFrame10026db0, частота вызовов slot1d4, реальная геометрия/анимации модели и runtime behaviour остаются отдельным исследованием.

## Границы и следующий разбор

Девять primary имеют полные локальные ветви и ABI; 18 captured C/ASM включают девять support без нового зачёта. Existing10027770 уже REVIEW и здесь повторно не засчитан. Следующий приоритет — CCamera ItemPostFrame10026db0, затем caller slot1cc и связь с общим frame. Shared ObjectCaps1001e600 и прочие pending тела не закрываются автоматически по присутствию в vtable. Предыдущий camera-photo контракт и все другие исторические contracts/notes сохраняются; актуальная очередь обновляется в WORKBOARD.
