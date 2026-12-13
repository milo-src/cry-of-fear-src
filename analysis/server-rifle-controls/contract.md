# CRifle — черновик восстановления поведения оригинала

PASS285. Полностью прочитаны19 ранее неразобранных canonical C/native тел:4769 байт/1120 инструкций. Factory10065db0 дополнительно проверен как existing support92B/35instructions; нового credit за него нет. Это проверенный статический разбор для будущей реконструкции, не восстановленные собираемые исходники.

## Навигация

- Deploy/Fidget/Holster/Precache/Spawn: [аудит A](audit-a.md).
- PostZoom/ToggleZoom/Idle/Zoom: [аудит B](audit-b.md).
- DoReload/InsertBullet/EjectBrass/Melee/scripted controls: [аудит C](audit-c.md).
- ItemInfo, inventory index, export, RTTI и поля: [идентичность и ABI](audit-identity.md).
- Подтверждение: [evidence.json](evidence.json), [verify.py](verify.py), независимые peer reviews и [notes.json](notes.json).

## Связи и открытые задачи

W=оружие; WV=[W+4],P=[W+160],PV=[P+4],G=[10223188],S=[G+98]. Адреса и offsets hexadecimal, обычные численные параметры decimal. CRifle vptr101b7470,118 slots/17 overrides,7 exports,allocation210h. ItemInfo id11,slot4,position0 отличаются от inventory index1. Standard aim slots12c/130 унаследованы; Zoom/PostZoom — отдельные callbacks.

DoReload проверяет signed clip<5, BYTE105==0 и reserve!=0, включая отрицательный reserve. Он планирует InsertBullet через0.3s, но сам ammo не переносит. InsertBullet без повторного guard делает wrapping INCclip/DECreserve, TabulateAmmo, звук и назначает DoReload через0.5s. У обоих scheduler вызывается до записи Think. Finish перезарядки очищает WORD104/105, сохраняя raised106. Дополнительно замеренные дедлайны и порядок fresh reads описаны в отдельных карточках ниже.

Прицел: Toggle enter→schedule0.1→Zoom; Zoom отправляет CameraZoom400/1/1, пишет PV.vuser2.x85 и schedule0.15→PostZoom. Raised PostZoom отправляет CameraZoom666/1/1, IronSights0,0,0,30,1, пишет vuser2.x30 и scope-model до Fade. Выход восстанавливает модель после Fade; Toggle/Holster завершают CameraZoom666/0/0 и vuser2.x90. Это не прямые записи entvars.fov. У реальных MessageBegin четыре DWORD, хотя Ghidra иногда показывает меньше.

Гильза использует оружейные origin/view_ofs, а полученный из player virtual228 вектор отбрасывается. Melee имеет stamina gate с native NaN-поведением и планирует Player::MeleePushBack; сам debit стамины находится во внешнем обработчике. Deploy использует буквальный animation extension `shotgun`, его нельзя «исправлять» по названию винтовки. Holster очищает Think лишь при ненулевом scripted state.

**OPEN: старый REVIEW Frame10066540 охватывает только hold-breath/HP/stamina subset; полное2577-byte тело ещё не закрыто.** Также нужен глубокий аудит Primary10067260 (1615B) и Reload100678b0 (721B). Save/Restore и Factory остаются support-only. Наличие REVIEW не автоматически означает полное восстановление функции; текущий пакет не заявляет завершение всего класса.

Четыре fixture-набора:4376 cases/133336 decoded steps, все1120 primary instructions плюс35 factory support instructions. Включены16 modeled NULL-pev fault cases и один bounded Spawn no-progress loop. Все внешние engine/helpers mocked; нет DLL execution, visual/runtime parity или полного перебора входов. FP/environment/alias ограничения перечислены в fixtures docs. Процент восстановленного собираемого исходного кода остаётся not_assessed.

## 0x10065ef0 — CRifle_Deploy

Deploy нормализует исходные состояния, всегда запрашивает подсказку о дыхании и выбирает обычную либо первую анимацию поднятия винтовки; multiplayer-ветвь использует отдельную player-модель и обходит first-deploy latch.

Полный диапазон `[10065ef0,10065fd6)`, 230 байт. Только clip W1e4==signed−666 меняется на0. Затем очистить BYTE208, сравнить исходный DWORD140 с666, обнулить DWORD128, очистить BYTE105 и записать в DWORD140 нормализованное0/1 по сохранённому сравнению. Высшие байты около105/208 сохраняются. BYTE106, shell fields200/204, clip других значений и Think78 здесь не сбрасываются.

Всегда вызвать100f3d90 на свежем P с двумя DWORD `(101b7804−S,0)`, thiscall RET8. Литерал — `weaponfunctionsniperbreathe`; вычитание string pool wrapping32. Из ранее REVIEW helper известно, что это запрос локализованного hint с памятью показанных подсказок; сам вызов не доказывает фактический показ. Результат игнорируется. После hint заново прочитать R; при ненулевом R вызвать virtual20 и проверить полный EAX. Любое ненулевое значение выбирает police-модель и sequence1, не читая и не записывая first-deploy latch.

При NULL R либо его EAX0 заново прочитать W168 и W160. Прочитать BYTE по `[P+W168+3f4]`, без умножения индекса, bounds или NULL guard. Если BYTE0, поставить1 до общего Deploy и выбрать sequence19; иначе сохранить исходный BYTE и выбрать sequence1. Native descriptor `m_bFirstDeploy` содержит33 элемента, но этот caller не ограничивает индекс диапазоном. Неверный индекс может alias произвольную память; wrap адреса не предотвращён. Неудачный общий Deploy не откатывает latch и ранние сбросы.

Все три пути вызывают1011c1a0 с шестью DWORD `(view,playerModel,sequence,"shotgun",0,0)`, ECX=W, RET18h. View всегда `models/weapons/rifle/v_rifle.mdl`@101b76c8; playerModel либо `police/models/weapons/rifle/p_rifle.mdl`@101b7740, либо `models/null.mdl`@101a9af4. Extension буквально **`shotgun`**@101b7820; переименование в rifle изменило бы оригинал. Здесь нет выбора doctor view/global10222f10 и нет записи WV.body. Полный EAX общего helper проходит через POP ESI/RET без нормализации. Изменения W/P/R внутри hint или rules наблюдаются только в местах доказанных свежих чтений; ранние сбросы не повторяются.

## 0x10065fe0 — CRifle_DoReload

Продолжает поштучную перезарядку, если signed clip меньше пяти, BYTE W105 равен нулю и reserve ненулевой; иначе проигрывает окончание. Само количество патронов этот метод не меняет.

Полный диапазон `[10065fe0,1006618e)` — 430 B. Порядок guard: signed `W1e4<5`; затем BYTE105==0; затем DWORD `[P+2540+4*W1dc]!=0`. Отрицательный reserve проходит, поскольку native проверяет лишь равенство нулю. Отрицательный clip тоже проходит signed comparison. Нет index bounds, InfiniteAmmo, health/ground/water или NULL guards.

Продолжение: cached P, использованный для чтения reserve, получает `100ea240(P,"rifle_reload_insert",0)`. После callback отдельно перечитываются G и P: `P4f4=float32(float64(G.time)+1.5)`. Затем W.virtual198(5,1,0). После него для каждого W1cc/1d0/1d4/1d8 заново загружается G/time и вычисляется `float32(float64(time)+0.83)`; constant double закреплён по101ae0b0. Между четырьмя stores внешних вызовов нет, но native не заменяет эти загрузки единым SIMD snapshot.

Затем W.virtual8(0.3f), и **после возврата scheduler** W78=100664b0 (InsertBullet). Поэтому scheduler видит старый Think, а его собственная запись W78 будет перезаписана. Branch gates после callbacks не повторяются; изменение clip/reserve/BYTE105 не отменяет выбранную ветвь. EAX после scheduler сохраняется через store/pop/RET.

Окончание: W.virtual198(6,1,0); четыре отдельные fresh G/time загрузки и double0.66→float32 в те же deadlines. Загружается свежий P, затем `WORD [W+104]=0` — очищаются ровно104/105, BYTE106 остаётся. После clear вызывается named `rifle_reload_end`,0. Нет локального Think clear или нового schedule. Вызов named может заново поменять flags/Think; это не затирается после возврата. EAX — полный результат последнего named callback, без булевой нормализации.

Обе FP ветви не проверяют finite/NaN, не clamp-ят время и не эквивалентны float32(time)+float32(delta): native сначала расширяет time в double, прибавляет double, затем округляет в float.

## 0x10066190 — CRifle_Fidget

Fidget редко выбирает одну из трёх idle-вариаций при готовности primary, secondary и idle-сроков, но только после первого случайного выбора проверяет iron и raised bytes.

Полный диапазон `[10066190,10066259)`, 201 байт. Один snapshot float32 now сравнивается с W1cc, W1d0 и W1d8 посредством COMISS(deadline,now)/JA. Отсеивается только ordered future: равенство и masked unordered NaN проходят. W1d4 не читается. Затем требуются DWORD128==0 и DWORD140==0.

Вызвать RandomLong через102230b0 `(0,599)`, cdecl8. Только полный EAX==50 продолжает. После этого свежие BYTE178 и BYTE106 должны быть0; ненулевые значения, включая255, запрещают второй draw. Затем RandomLong `(0,2)`; последовательные SUB0/SUB1/SUB1 выбирают0→animation14,1→15,2→16. Неожиданные значения не clamp-ятся и не вызывают animation. Для варианта2 третий animation-аргумент берётся из уже обнулённого EAX, а не из исходного random value.

Animation198 вызывается с `(sequence,1,0)`, ECX=W, cleanup12. Сроки и flags не записываются этим caller. Изменённые RNG callback состояния128/140 или сроки не проверяются повторно; iron/raised читаются после первого draw. На анимационном пути EAX приходит от callback, на иных путях остаётся сырым промежуточным значением: bool-return не установлен. RNG range/distribution и обычная реализация animation — внешние границы, не новое доказательство визуального поведения.

## 0x10066260 — CRifle_GetItemInfo_AndSetWeaponId

Fills ItemInfo and sets the native weapon id11. Complete113-byte thiscall body [10066260,100662d1), ECX=W, one output pointer, DWORD EAX1 and RET4.

Before any output write, loads V.classname and adds S with 32-bit wrap. Exact ordered DWORD stores: out18=name;08=101b77fc (`rifle\0`);0c=50;10=NULL;14=-1;1c=5;00=4;04=0;24=0;W168=11;out20=11;out28=5. Eleven output fields are name, primary ammo, max ammo, secondary ammo, max secondary, max clip, slot, position, flags, id, weight. There is no ammo lookup or capacity validation. Native store100662b0 writes0xb to W168 between output flags and output id.

The code has no alias guard: out=W140 makes the final weight5 overwrite W168; out=W160 makes the id11 weapon write overwrite output ammo pointer08. Because all input dereferences precede stores, out=W does not cause a later pev reload. EBP/ECX/EBX/ESI/EDI preserved; EDX resolved name pointer. Fixtures compare full byte memory and all12 store events, including wrapped names and aliases. Invalid-pointer behavior is not sanitized or exhaustively enumerated.

## 0x100662e0 — CRifle_Holster

Holster отменяет ожидающую перезарядку, отправляет анимацию убирания, условно сбрасывает scripted-состояние и отдельно завершает поднятый прицел вместе с задержкой дыхания.

Полный диапазон `[100662e0,100664a9)`, 457 байт. BYTE208=0 публикуется до animation198 `(2,1,0)`. После callback свежие G/time и P дают `P308=f32(double(float32 now)+0.5)`. Это не простое описание без промежуточной double-точности. Animation может изменить owner, время и последующие state gates; BYTE208 не очищается второй раз.

Только при свежем DWORD140!=0 очищаются Think78, DWORD148 и DWORD140. При нулевом140 Think и счётчик сохраняются — здесь нет unconditional Think clear. Далее10119c00 получает `(fresh P,&localRGB128,.5,0,255,0)`, cdecl24. После Fade перечитать P/PV; только ordered exact fuser3@260==10 очищается на0. UCOMISS/LAHF/TEST44/JP сохраняет NaN и любые другие значения; это fuser3, не HP. Сравнение и последующая запись используют один PV после callback.

Независимо от scripted branch проверить свежий BYTE106. При нуле возврат без PostZoom, сообщений, release sound и записи PV274. При ненуле сначала BYTE106=0, затем прямой thiscall10066f60(W), без stack arguments. PostZoom может иметь собственные эффекты; его внутренний код вынесен в соседний полный контракт. После callback raised не проверяется повторно и не очищается повторно.

Далее свежий P/PV.edict получает MessageBegin `(1,[102265cc],0,edict)`. Native регистрация связывает global с **CameraZoom**, variable size−1. Payload: WriteCoord raw44268000, то есть **666.0f**, WriteByte0, WriteByte0, MessageEnd. Не350 и не90. ADD ESP,0c после Begin оставляет один аргументный слот; caller перезаписывает его Coord-значением. Второй ADD ESP,0c очищает Coord+два Byte перед End. Это явная cdecl-граница, не три независимых cleanup4 после каждого writer.

После первого End перечитать owner в EAX. Только его BYTE[P+3bc]!=0 запускает release: очистить ровно этот BYTE до внешних вызовов, затем снова читать P/PV.edict и отправить MessageBegin `(8,[102266c4],0,edict)`, WriteByte0, combined cleanup20, End. Native регистрация подтверждает **HoldBreath**, fixed size1. Destination8 не заменяется destination1. Затем свежий edict передать100fc9f0 с семью DWORD `(edict,2,"player/vocal/breathing/release_breath.wav",1.0f,0.8f,0,100)`, cleanup28.

После sound опять перечитать P; если breath branch не выполнялась, использовать owner из чтения непосредственно после первого End. Записать в соответствующий PV.vuser2.x@274 float90. Это native vector component, не основание объявлять запись в поле entvars.fov. Callback может изменить owner или снова поднять raised/breath; caller не даёт rollback/общего позднего reset. Возврат EAX неоднородный и не объявлен success. Семантика клиентских zoom/breath обработчиков и реальное проигрывание звука остаются внешними.

## 0x100664b0 — CRifle_InsertBullet

Безусловно переносит один патрон из reserve в clip, обновляет ammo mirrors, проигрывает звук вставки и назначает следующий DoReload через полсекунды.

Полный диапазон `[100664b0,10066531)` — 129 B. До изменения clip захватываются W1dc и P. Затем INC DWORD W1e4 и DEC DWORD `[savedP+2540+4*savedIndex]`, оба wrap32. Нет capacity/reserve/InfiniteAmmo проверки, даже при прямом вызове на нулевом reserve или переполненном clip. После transfer P перечитывается для `100f5eb0(P)`; существующий REVIEW устанавливает TabulateAmmo как обновление14 legacy mirrors, не выдачу патронов.

Engine RandomLong через102230b0 получает (0,10), затем результат+95 modulo32 становится pitch. Owner/pev/edict для звука перечитываются **после RandomLong**. `100fc9f0(edict,1,"weapons/rifle/rifle_insert.wav",1.0f,0.8f,0,pitch)`: путь действительно старый `weapons/rifle`, не заменять на `weapons_new/rifle` по аналогии с fire sound.

Sound call — cdecl с семью DWORD. Native удаляет24 байта, переиспользует оставшийся DWORD под0.5f и вызывает fresh W.virtual8 с RET4. Только после scheduler пишет W78=10065fe0. Это комбинированная очистка стека, не утечка аргумента. Scheduler видит старый Think; его запись W78 перезаписывается DoReload. EAX возвращается от scheduler целиком.

## 0x10066f60 — CRifle_PostZoom

Завершает переход к оптическому прицелу либо возвращает обычную viewmodel. Входной raised BYTE выбирает ветку один раз; сообщения, смена модели и Fade имеют различный порядок для включения и выключения.

Полный диапазон `[10066f60,10067153)`,499 байт. Thiscall ECX=W, no stack args, обычный RET; EBP/ESI сохранены. Сначала сравнить BYTE W106, загрузить current P/V и заранее PUSH edict+origin0, затем ветвиться по сохранённым flags. У обоих MessageBegin **четыре DWORD** `(mode,id,origin,recipient)`, несмотря на пропавшие аргументы в Ghidra C.

При raised!=0 последовательность:

1. CameraZoom: MessageBegin(1,dynamicID,0,saved initial V.edict), WriteCoord(float666/raw44268000), WriteByte1, WriteByte1, End.
2. После первого End fresh P/V.edict: IronSights MessageBegin(1,dynamicID,0,edict), WriteCoord0 три раза, WriteByte30, WriteByte1, End.
3. После второго End fresh P/V: `V274=30.0f`. Fresh G/S формирует modulo32 `"models/weapons/rifle/v_rifle_scope.mdl"@101b7768−S`; ещё fresh P/V получает `Vbc=that string_t`. Между этими прямыми чтениями нет внешнего вызова.
4. Fade10119c00 `(fresh P,&local black,0.2f,0,255,0)`,six-DWORD cdecl,cleanup18h. Все RGB DWORD локального вектора равны0. Model и vuser2.x записаны **до Fade**. Поздние изменения callback не откатываются. Полный EAX Fade остаётся наружу.

Нативный stack reuse существенен: после первого Begin ADD ESP,0c удаляет три из четырёх аргументов, оставшийся recipient slot переиспользуется под Coord666; последующие BYTE arguments остаются на стеке до следующего Begin. ADD ESP,18 после второго Begin вместе удаляет его четыре аргумента и два byte-slot предыдущего сообщения, оставляя один slot для трёх переиспользований координаты0. Финальные three slots очищаются ADD ESP,0c до второго End. Нельзя приписывать эти лишние слова аргументам End или уменьшать исходный Begin ABI.

При raised==0 первое CameraZoom вообще отсутствует. Сразу IronSights `(1,dynamicID,0,saved initial edict)` и payload Coord0×3,Byte30,Byte0,End; аналогичное переиспользование Begin recipient slot под coords. Затем black Fade(.2,0,255,0) на fresh P. **После Fade** читается свежий W16c. Если0, свежий G/S вычисляет default `"models/weapons/rifle/v_rifle.mdl"@101b76c8−S`; если ненулевой, используется этот DWORD без преобразования. Fresh P/V получает viewmodel; EAX на выходе — этот V pointer. Эта ветка не записывает V274, не отправляет CameraZoom, не отменяет Think и не меняет raised.

Подмена W106 в engine callback не меняет уже выбранную ветвь PostZoom. Receiver каждого следующего сообщения/Fade может измениться из-за перечитывания owner; model override и строковая база специально берутся после exit Fade. Нулевые/недействительные P/V не проверяются; исключения engine не приводят к rollback.

## 0x10067160 — CRifle_Precache

Precache обходит фиксированные модели, необязательные custom models и звуки винтовки в строгом порядке, сохраняет полный индекс модели гильзы и лишь затем выбирает дополнительную police-модель.

Полный диапазон `[10067160,1006723c)`, 220 байт. Первые три10116990 идут с `models/weapons/rifle/v_rifle.mdl`@101b76c8, `models/weapons/rifle/w_rifle.mdl`@101b767c и `models/null.mdl`@101a9af4; cleanup12 после всех трёх. После них свежий W16c!=0 вызывает pooled-model10116940(handle), cleanup4; затем независимо свежий W170!=0 вызывает тот же helper. Это handle wrapper с собственной string-pool логикой, а не прямое чтение файла этим caller.

Далее10116990(`models/556shell.mdl`@101b24c4). До вызова следующей модели `models/w_9mmclip.mdl`@101aec10 полный EAX гильзы сохраняется в W20c, даже0. Затем sound wrapper10116a30 последовательно получает `weapons/item_get.wav`@101ab53c, `player/vocal/breathing/hold_breath.wav`@101b76ec и `player/vocal/breathing/release_breath.wav`@101b7714. Общий cleanup20 покрывает shell,clip и три sound аргумента. Сразу после чтения свежего R восстанавливается сохранённый ESI; этот POP расположен **до** проверки R и его virtual20.

Ненулевой R с полным ненулевым EAX virtual20 добавляет police-model101b7740 с отдельным cleanup4. Во всех случаях затем scope-model `models/weapons/rifle/v_rifle_scope.mdl`@101b7768 и четыре звука: `weapons/rifle/rifle_cock_back.wav`@101b7790, `.../rifle_cock_forward.wav`@101b77b4, `.../rifle_insert.wav`@101b0808, `.../rifle_fire.wav`@101b77dc. Финальный cleanup20 и обычный RET сохраняют полный EAX последнего sound wrapper.

Порядок не переставляется: custom fields и R могут измениться в предыдущих разрешённых callback boundaries. Нулевые результаты не останавливают caller. Здесь нет doctor-model ветки, кеширования всех путей заранее или загрузки shader/RTX. Общие resource wrappers остаются отдельными проверенными границами; полный факт наличия/загрузки каждого ресурса в runtime этим статическим разбором не установлен.

## 0x10067b90 — CRifle_RifleEjectBrass

Формирует position/velocity для сетевой временной гильзы, с условным подавлением по rules и P2814. Полученный через player virtual228 вектор вычисляется, но для position гильзы не используется.

Полный диапазон `[10067b90,10067d7d)` — 493 B. Сначала `10119320(&initialP.pev[74])` — существующий MakeVectors engine thunk. После него P перечитывается и вызывается P.virtual228(&stackVector), один hidden output pointer/RET4. Concrete100e01e0 — player origin+view_ofs. Его результат находится в отдельном local и далее не читается. Даже при подавлении гильзы оба вызова уже выполнены, поэтому у них сохраняются побочные эффекты.

Потом загрузить rules из10222ee4. При NULL либо full EAX!=0 из rules.virtual20 проверить **свежий** P2814: ровно DWORD1 прекращает метод. При nonNULL rules и EAX0 эта field-проверка полностью пропускается. Нет проверки произвольной truthiness P2814:2/−1 не подавляют. Slot20 здесь описан как rules callback, без необходимости подменять условие предполагаемым названием режима.

После gates один раз захватываются свежие G и **оружейный** V=[W4]. Basis F=G28/2c/30, R=G34/38/3c, U=G40/44/48. Velocity.x/y вычисляется как `(R*200 + U*60) + F*40`; z как `(U.z*60 + R.z*200) + F.z*40`. Каждая MULSS/ADDSS округляется в float32. Position.x/y: `((V.view_ofs + V.origin) + F*60) + U*20`; z начинает с `V.origin.z + V.view_ofs.z`. Используются V178/17c/180 и V8/c/10; это не discarded local от player228 и не обязательный снимок позиции игрока.

Затем `1011cf70(&position,&velocity,V54,W20c,1)`, пять cdecl DWORD, caller cleanup14h. W20c — переданный model index; конкретная загрузка shell model в Precache относится к другому автору. Existing helper REVIEW доказывает TEMPENTITY106/message serialization и собственный tail MessageEnd; физика/звук клиентской гильзы вне этого body. EAX shell callback передаётся наружу. При раннем подавлении EAX остаётся свежим P, а не нормализованным false.

Нет RandomFloat, собственного jitter, finite guards, времени/Think reset или health check. Basis/global/owner могут измениться в MakeVectors/virtual228/rules callbacks и затем будут перечитаны указанным порядком. После захвата G/V до shell sender внешних вызовов нет.

## 0x10067d80 — CRifle_SecondaryAttack_Melee

Запускает delayed MeleePushBack на игроке, если проходят три deadline-проверки, состояние оружия и stamina gate. В этом launcher стамина не списывается.

Полный диапазон `[10067d80,10067e46)` — 198 B. G.time захватывается один раз. Последовательно COMISS(W1cc,time)/JA, W1d0/time/JA, W1d4/time/JA: отвергается только ordered deadline>time. Equality проходит; unordered NaN в deadline/time тоже не вызывает JA. Затем DWORD W128==0, DWORD W140==0, BYTE W106==0. W107 не участвует.

Загрузить P; COMISS(0,P21f0)/JAE отвергает ordered stamina<=0. Положительная stamina проходит; **NaN также проходит**, потому что unordered устанавливает CF=1. Нельзя заменить это обычным C `stamina>0` без изменения поведения. Не требуется stamina>=стоимости удара.

Порядок успешной ветви: P.virtual8(0x3e6b851f≈0.23f); перечитать P; записать именно этому P78=100e8b40; fresh W.virtual198(12,1,0); fresh P→100ea240(P,"rifle_melee",0). Scheduler видит прежний Think игрока, и owner mutation внутри scheduler влияет на получателя последующей Think-записи. После named перечитать G/time, ADDSS1.0, SHUFPS broadcast, MOVUPS16 bytes в W1cc/1d0/1d4/1d8. Это один float32 результат на четыре deadlines, без double и без duration lookup.

Existing100e8b40 REVIEW — полная delayed MeleePushBack логика со stamina debit и sphere search; она остаётся support-only, не исполняется в fixture. Здесь не переименовывается другая атака100f9790, применявшаяся револьвером. На успешном RET EAX содержит последний G pointer, на guard returns — фактический оставшийся register, без обещания boolean result.

## 0x10067e50 — CRifle_Spawn

Spawn задаёт classname и модель предмета, начальное ammo и параметры винтовки, разрешает inventory script и завершает собственную часть передачей управления общему FallInit.

Полный диапазон `[10067e50,10067f70)`, 288 байт. Записать WV.classname=101b766c−S (`weapon_rifle`), затем virtual30 Precache. Свежий W170!=0 выбирает fresh S+handle, иначе `models/weapons/rifle/w_rifle.mdl`. SetModel через10222f50 получает свежий WV.edict и выбранный model. На момент этого callback weapon id ещё старый.

После SetModel свежий WV кэшируется в EDX, затем cleanup8. Записать DWORD W168=11, W158=1, W15c=2. Читать cached WV.frags168. COMISS(frags,0)/JBE отправляет отрицательные, zero и masked NaN в default; ordered positive использует CVTTSS2SI, truncate-to-zero. Положительная дробь меньше1 даёт0; Inf/выход за signed32 при masked invalid даёт80000000. Default ammo=5; только ordered exact−2 дополнительно пишет clip−666, другие default значения прежний clip сохраняют. Выбранный ammo записывается в W1f4.

CMP W110,0 предшествует W198=5.0f и **BYTE13c=1**; MOV сохраняют CMP flags. BYTE107 здесь не записывается, WV.body не копируется. Если script отсутствует, повторять чтение G/S, вычисление101b76a0−S (`inventoryitems/weapons/weapon_rifle.txt`) и запись W110. JE опирается на SUB flags, сохранённые MOV. При S==literal полученный0 вызывает реальный бесконечный no-progress loop; отсутствие прогресса не исправлено искусственным break. Nonzero override W174 применяется лишь после выхода из этого цикла, поэтому не спасает такой случай.

После разрешения script ненулевой W174 заменяет W110. Записать renderfx99 в **cached EDX pev**, полученный после SetModel; повторного W4 чтения нет. Между этим кэшированием и записью нет внешних вызовов, поэтому гипотетическая mutation здесь не приписана штатному callback. W10c всегда получает default world-model101b767c−fresh S, даже если SetModel использовал custom world. Восстановить ESI, ECX=W и выполнить фактический E9 tail JMP1011d150. Собственного RET после него нет; дальнейшие bounds/touch/think/physics принадлежат ранее REVIEW FallInit.

## 0x10067fa0 — CRifle_ScriptedStart

Запускает scripted suicide sequence: scheduler4s, собственный shot callback, анимация17, счётчик требуемых нажатий и эффекты игрока. Метод не проверяет clip или текущую script-state.

Полный диапазон `[10067fa0,10068119)` — 377 B. W.virtual8(4.0f) вызывается до W78=10068210. Затем W.virtual198(17,1,0), W148=0, RandomLong(10,15), полный результат→W144. W140 этот метод не устанавливает. Calls используют свежие virtual table и owner reads, не один P snapshot.

`10119de0(&freshP.pev.origin,12.0,100.0,2.0,1000.0)`; затем `10119c00(freshP,&(255,0,0),2.0,0.0,125,0)`. После fade fresh P/pev260=10.0f. Затем fresh G.stringbase: `(101aeab4 - stringbase)` modulo32 и fresh P→100f3d90(handle,0), literal `suicide`. Это pool-relative handle, не прямой char pointer в данном helper call.

RandomLong(0,2) выбирает три literal `player/Vocal/Suicide/suicide_panic1/2/3.wav`. EAX0/1/2 запускает EmitSound через свежий player edict: channel2,volume1,attenuation0.8,flags0,pitch100. Другой результат пропускает звук; native дважды вычитает1, поэтому EAX такого выхода равен wrapped исходному результату−2. Helper EAX при обычной sound ветви возвращается целиком. Native переиспользует аргументы первого RNG в ScreenShake packet, но восстанавливает стек полностью.

## 0x10068120 — CRifle_ScriptedStop

Очищает Think и script counters, снимает fuser3 ровно10, проигрывает анимацию1 и выставляет player/weapon deadlines.

Полный диапазон `[10068120,10068209)` — 233 B. Fade arguments захватывают текущий P. Перед самим fade очищаются W78, W148 и W140; W144 не очищается. `ScreenFade(P,(128,128,128),0.5,0,255,0)`. После callback fresh P/pev260 сравнивается с10: UCOMISS+LAHF+TEST AH44+JP выполняет clear только при ordered equality. NaN, infinity, другие значения остаются; ordinary high-level equality здесь совпадает лишь при стандартном masked FP окружении.

Fresh W.virtual198(1,1,0); затем fresh G.time+1 через ADDSS в fresh P308. G/time отдельно перечитываются для второго ADDSS1, общий результат пишется W1d8,1d0,1cc в этом порядке. **W1d4 остаётся прежним**. Нет дополнительного scheduler call; callbacks могут заново изменить Think/state после начальных clears, последующего повторного clear нет. EAX на RET — последняя загрузка G pointer.

## 0x10068210 — CRifle_SuicideShot

При любом ненулевом clip вызывает смерть игрока и rifle fire SFX; при ровно нулевом clip делает empty-click и tail-переход в ScriptedStop. Боезапас здесь не расходуется.

Полный диапазон `[10068210,1006829a)` — 138 B. DWORD W1e4 сравнивается только с0: отрицательные значения тоже идут в loaded branch. First owner/pev.health164=0; затем fresh P получает virtual6c(P.pev,1), два DWORD/RET8. Это original Player.Killed helper, support-only; его последствия могут изменить owner. Не подразумевается damage calculation или trace.

После Killed P снова читается. На стек заранее кладутся P и1, резервируется12-byte vector, и P.virtual104 получает **один hidden output pointer** с RET4. Два уже подготовленных DWORD не являются его дополнительными аргументами. Затем `10116a40("weapons_new/rifle/rifle_fire.wav",0,1,vector.x,vector.y,vector.z,savedP,1)`, восемь DWORD/cdecl cleanup20h. SavedP фиксируется до virtual104; owner change внутри virtual104 не подменяет этот staged SFX recipient. Вектор берётся из hidden output. EAX последнего SFX helper проходит наружу.

Empty branch: W.virtual190(); fresh G.time расширить в double, прибавить0.25, округлить в float32→W1b0. Затем restore ESI и **JMP [fresh captured W.vtable+17c]**; original table ведёт в10068120. Это не CALL с добавочным return address и не локальный RET до Stop. В fixture выполняется настоящее decoded tail path и всё тело Stop. Clip не изменяется ни в одной ветви.

## 0x100682a0 — CRifle_SecondaryAttack_ToggleZoom

Запускает отложенный вход в прицел либо выполняет выход с восстановлением модели, отпусканием дыхания и выключением CameraZoom. Это не общий iron-toggle: здесь нет проверки кнопки, cvar ironsights_toggle, ammo или reload-байтов.

Полный диапазон `[100682a0,1006848b)`,491 байт. Thiscall, no args/plain RET; EBP/ESI сохраняются. Один snapshot float now проверяет W1cc/1d0/1d4 через COMISS(deadline,now)/JA. Только ordered future блокирует; равенство и masked NaN проходят. Далее DWORD W128==0 и W140==0. W1d8 не gate. На отказе EAX остаётся исходным G pointer, флаги/таймеры не пишутся.

BYTE W106==0: загрузить current vptr, stage args(7,1,0), записать raised=1 **до** virtual198. У animation три DWORD/RET0c; Ghidra пропускает два аргумента. После callback fresh vptr virtual8(0.1f/raw3dcccccd),RET4. Лишь **после scheduler** W78=10068520 Zoom. Затем black Fade10119c00(fresh P,&black,.1f,1.0f,255,5). Изменение W78 внутри scheduler перезаписывается; изменение внутри позднего Fade сохраняется. Сам Toggle enter не отправляет CameraZoom, не меняет viewmodel/V274, не проверяет повторно raised после animation/scheduler.

BYTE W106!=0: записать raised=0 до virtual198(8,1,0), затем **непосредственный native CALL PostZoom10066f60(this)**. PostZoom снова сам читает raised: если animation callback вернул его в ненулевое состояние, внутренняя ветка будет raised, хотя внешний Toggle продолжит exit-путь. Не заменять этот вызов встроенной безусловной unzoom-последовательностью.

После PostZoom fresh P→BYTE P3bc. При ненулевом значении очищается ровно BYTE до сообщения; fresh P/V.edict отправляется HoldBreath: MessageBegin(MSG_ONE_UNRELIABLE8,dynamicID,0,edict),WriteByte0,combined cleanup14h,End. Затем fresh P/V.edict передаётся `100fc9f0(edict,2,"player/vocal/breathing/release_breath.wav"@101b7714,1.0f,0.8f,0,100)`,seven-DWORD cdecl. После sound owner снова перечитывается. При нулевом P3bc сообщение/звук пропускаются и сохранённый P из breath check используется сразу.

На обоих exit подпутях CameraZoom MessageBegin(1,dynamicID,0,current V.edict),WriteCoord666,WriteByte0,WriteByte0,End. Здесь также ADD ESP,0c после Begin оставляет slot для Coord, затем three-slot cleanup0c перед End. После End fresh P/V получает `V274=90.0f`. Exit не очищает W78 сам по себе и не проверяет helper returns; никакой rollback нет.

Общий successful финал после Fade/exit callbacks: fresh G.time переводится float→double, добавляется exact native double0.25@101a1e18, результат CVTPD2PS→float, SHUFPS broadcast и MOVUPS16 записывают сразу четыре сроки W1cc,W1d0,W1d4,W1d8. Это один результат одного fresh чтения времени; NaN/Inf не фильтруются. EAX=current G. Если engine callback изменяет время/owner/messageID, последующие native rereads сохраняют это поведение.

## 0x10068490 — CRifle_WeaponIdle

Безусловно получает глобальное направление в локальный буфер и, когда разрешают idle-срок и состояния, запускает последовательность0 с новым сроком по фактической анимации модели. Raised и обычный iron BYTE на выбор последовательности не влияют.

Полный диапазон `[10068490,10068520)`,144 байта. Thiscall/no args/plain RET. Первым идёт known100dfea0(P,&localVec,0x3db27eb6),RET8. Полный ранее проверенный helper только копирует G.v_forward и не использует receiver/delta; это не autoaim/trace, локальный vector здесь дальше не читается. После него fresh G/time: W1d8 через JA (future отклоняется, equality/unordered NaN разрешены), DWORD W128/W140 должны быть0. Отсутствуют primary/secondary/tertiary, reload, raised/iron gates.

Fresh vptr virtual198(0,1,0). После animation fresh P/V.weaponanim21c DWORD staged на стеке; fresh WV.edict передаётся GetModelPtr10223070 как **единственный** аргумент. ADD ESP,4 удаляет только edict; затем PUSH model и duration1000f390(model,staged actualsequence),cdecl cleanup8. Изменение sequence внутри GetModelPtr не меняет сохранённый argument. Не подставлять запрошенный0 вместо actual sequence.

Known duration returns float32 через ST0, включая0/negative/NaN/Inf по своему контракту. Fresh G после duration, x87 FADD DWORD[now], FSTP float32→W1d8. Другие deadlines не меняются. Full EAX — свежий G pointer на всех нормальных путях после проверки; это не bool. Наличие slot1c4 не доказывает runtime reachability Idle через всякий общий dispatcher.

## 0x10068520 — CRifle_Zoom

Промежуточный отложенный callback отправляет первую ступень CameraZoom, ставит vuser2.x=85 и планирует PostZoom. Raised, таймеры и состояние движения здесь повторно не проверяются.

Полный диапазон `[10068520,10068595)`,117 байт. Thiscall/no args/plain RET, ESI сохраняется. MessageBegin(1,[102265cc],0,current V.edict),WriteCoord400/raw43c80000,Byte1,Byte1,End. ADD ESP,0c после Begin сохраняет slot дляCoord400; after End свежий P уже загружается до ADD ESP,8, удаляющего два byte-slots. Оставшийся coord slot переиспользуется под scheduler аргумент0.15f/raw3e19999a, а fresh P/V получает `V274=85.0f` **до** вызова.

Fresh W vptr virtual8(.15),RET4; **после** этого W78=10066f60 PostZoom. Поэтому изменение Think внутри scheduler теряется; изменение owner после write85 не переносит запись на нового игрока. Full EAX scheduler возвращается без модификации. Никаких собственных записей attack deadlines, viewmodel, raised и HoldBreath нет. Native callbacks задают цепочку Toggle enter→schedule .1 + Zoom pointer→Zoom schedule .15 + PostZoom pointer, но фактическое исполнение scheduler/задержки не проверялось runtime.

## 0x100685a0 — CRifle_InventoryChainIndex1

Complete6-byte body [100685a0,100685a6): MOV EAX,1; RET. No receiver read, calls or memory writes; flags preserved. Actual slot180 selects an inventory chain, not animation or weapon id. Independently pinned consumer [100e2410,100e242c) includes CALL[weapon.vptr+180] immediately followed by MOV ESI,[player+EAX*4+2514]. This distinguishes index1 from ItemInfo slot4, position0 and weapon id11. The rest of the consumer remains prior support, not another new review.

## 0x100685c0 — Export_weapon_rifle_Factory

Original PE ordinal833 is exactly5 bytes: JMP10065db0, no wrapper CALL or frame. Factory support [10065db0,10065e0c) is fully read again. It copies incoming pev into ESI/caller argument. NULL input calls CreateEntity via10222f9c; nonNULL edict gives pev=edict+80h. Then dereferences pev+20c. A NULL CreateEntity result therefore faults; it does not safely returnNULL.

NonNULL edict with privateData+7c returns it without allocation or object writes, leaving caller argument=resolved pev. Otherwise PvAllocEntPrivateData via10223044(edict,210h), caller cleans8. Returned pointer replaces caller argument. Nonzero result receives vptr101b7470 and object+4=pev; no base constructor, Spawn or weapon-state initialization. Failed allocation zeroes EAX and still stores pev at address4. EBP/ESI restored, EBX/EDI unaffected, plain RET leaves caller argument. The export inherits this ABI. Symbolic fixtures retain low-address writes and sparse-memory faults without running the DLL.

