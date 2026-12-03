# Client studio entity snapshots and deferred muzzle flash — PASS242

Статический разбор оригинального client.dll SHA256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`. Четыре новых C/native bodies; REA/Ghidra12.1.4 outputs сохранены без исправления псевдокода. Изменений реализации/ресурсов и запуска игры нет. Предлагаемые имена описывают проверенное поведение, а не утверждают восстановление оригинального исходного текста.

# Навигация

| Адрес | Назначение | Связь |
|---|---|---|
| 1008b3f0 | memberwise cl_entity snapshot | DrawPlayer/DrawModel temporary backup |
| 1008b6a0 | memberwise entity_state copy | baseline, prevstate, curstate |
| 10052aa0 | events/muzzleflash.sc producer | single global deferred slot |
| 10090130 | weapon flash model/light/shell consumer | DrawPlayer после MergeBones |

`R=this renderer`, `H=R+44`, `Light=R+40ac`, `E=R+30`. В тексте смещения — hex. Для исходного SDK32 `sizeof(entity_state_t)=154`, `sizeof(cl_entity_t)=bb8`. Пакет `client-studio-player` содержит предыдущий DrawPlayer контракт; этот пакет закрывает его helpers1008b3f0/10090130 и producer101ba474/101ba47c, не переписывая исторический pinned документ.

## 0x1008b3f0 — ClientEntity_CopyMembersSnapshot

Копирует поля cl_entity_t в переданный this-буфер и возвращает его в EAX. Это memberwise snapshot с сохранением пропусков в padding, а не memcpy(bb8). После отрисовки оружия DrawPlayer восстанавливает весь bb8 блок через REP MOVSD, поэтому padding временного снимка может попасть обратно в E; равенство всех байтов исходной сущности этим helper не гарантируется.

ABI ECX=dst, stack src*, RET4; указатели не проверяются, памяти не выделяет. DWORD0/4 (index/player) копируются прямо. `1008b6a0` вызывается для трёх entity_state_t: dst/src+8 baseline, +15c prevstate, +2b0 curstate. Каждая дочерняя копия сохраняет padding45..47 и53 относительно начала state.

DWORD404=current_position; далее ровно64 history records по1c байт в408..b07: animtime и две vec3 копируются полностью семью DWORD на итерацию. Затем b08/b0c mouth block копируется целиком DWORD-ами, включая его байты выравнивания. Latched b10..b43: prevanimtime,sequencetime,prevorigin,prevangles,prevsequence,prevframe,prevcontroller копируются; prevseqblending b18 и prevblending b40 — только WORD, оставляя b1a/b1b и b42/b43 без записи. Поэтому это не универсальное правило «всё padding всегда пропускается».

ДалееDWORD b44 trivial_accept, b48..b53 origin, b54..b5f angles, b60..b8f четыре attachments, b90..ba7 scalar/pointer tail. Последний MOVUPS переносит ba8..bb7 (floorcolor) 16 байт. Самокопирование dst==src сохраняет значения, но частичное перекрытие не имеет гарантии memmove. Полное byte provenance покрытие обоих native copy bodies проверяется ограниченным interpreter в verify.py; не исполняется DLL.

## 0x1008b6a0 — EntityState_CopyMembersPreservePadding

Копирует поля entity_state_t размером154 через последовательные scalar loads/stores; ECX=dst, stack src*, EAX=dst, RET4. Ровно четыре байта исходного padding не читаются и не записываются:45,46,47,53. Остальные336 байт переносятся по тем же смещениям.

DWORD0..37; skin38/solid3a поWORD; effects3c и scale40 DWORD; eflags44 BYTE, затем пропуск45..47. Rendermode48/renderamt4c DWORD; rendercolor50..52 через WORD50 и BYTE52, пропуск53. После этого всеDWORD54..153, включая controller/blending,velocity,bbox,player state и mod user fields. Никаких clamp/нормализации/полей по условию нет; источник не меняется. Нельзя заменять этот контракт нулевой инициализацией padding либо полным memcpy, если нужна наблюдаемая byte equivalence.

## 0x10052aa0 — EventMuzzleFlash_QueuePlayerWeaponEffect

Обработчик `events/muzzleflash.sc` сохраняет отложенный эффект в единственном глобальном слоте. Регистрация доказана PUSH callback10052aa0, PUSH literal1014e760, CALL pfnHookEvent по1006c559..1006c569. Это producer для проверки и сброса flag в DrawPlayer, а не непосредственное создание вспышки.

Cdecl(event_args_t *args), RET. index=args.entindex(+4); entity=GetEntityByIndex(index). NULL→return без изменения предыдущего слота. Затем читает entity+364 (по SDK32 curstate.weaponmodel); если0→return; иначе вызывает **GetEntityByIndex именно с этим значением**, и NULL также прекращает обработку. Второй результат дальше не используется. Не заменять этот странный validity gate на GetModelByIndex: native вызывает entity API оба раза.

На успехе по порядку:101ba474=1;101ba478=args.iparam1(+38);101ba480/484/488=args.angles(+14/+18/+1c);101ba47c=index. Это один перезаписываемый слот без очереди/счётчика. Следующее успешное событие вытесняет прежнее; неуспешный gate оставляет прежние globals как были. Параметры velocity/другие iparams в этом body не читаются.

Consumer DrawPlayer1008dad0 проверяет pending!=0 и savedindex==E.index после отрисовки оружия/attachments. Обнуляет pending **до** вызова10090130(R,weaponModel,0,0,1.0f). При отсутствии weaponmodel или несовпадении индекса этот участок не потребляет событие. Это подтверждает caller-side событие с attachment0/обычным светом; альтернативные параметры10090130 описаны по его собственным веткам, без утверждения дополнительных callers.

## 0x10090130 — StudioWeaponFlash_ModelLightAndShell

Создаёт временную видимую модель вспышки по attachment оружия, добавляет обычное или альтернативное освещение и при iparam1==3 вызывает отдельный эффект гильзы. ABI ECX=R pointer (Ghidra ошибочно float), stack(model_t *weapon,int attachmentIndex,byte alternate,float scaleMultiplier), RET10. model_t начинается с name[], поэтому строковые операции с первым аргументом обращаются к имени модели.

**Attachments и gates.** Сначала H.numattachments>d4 signed>4: Con_DPrintf("Too many attachments on %s\n",weapon),100f00d4(-1), без обычного возврата в этом body. Иначе для count>0 origin каждого attachment(H+attachmentindex, stride58, bone24,org28) преобразуется через10091790 и Light[bone] в local vec3[4] начиная[ebp-34]. Только после этого проверяется weapon!=NULL, затем GetLocalPlayer()!=NULL. Index attachment не проверяется относительно0..3/count; при недостаточном числе attachments чтение может затронуть неинициализированную local память. Эти условия не «исправлены» в описании.

**Выбор модели/размера.** Case-sensitive substring100d3cf0(weapon.name,"models/cs/") задаёт cs-флаг: это поиск в любом месте строки, не prefix test. По умолчанию CL_LoadModel("models/flash1.mdl",&index), baseSize3. Точное case-sensitive равенство имени `police/models/weapons/m16/p_m16.mdl` выбирает flash2, оставляя3; `police/models/weapons/rifle/p_rifle.mdl` выбирает flash2 и4; `police/models/weapons/tmp/p_tmp.mdl` выбирает flash1 и2. При alternate!=0 после этих проверок выбирается flash3; cs-флаг последним устанавливает baseSize2. Каждый CL_LoadModel вызывается по порядку, без проверки NULL результата; промежуточные загрузки не сворачиваются.

**Временная сущность.** RandomFloat(-1,1) добавляется к baseSize в x87 с последующим float store; вся local-player cl_entity копируется REP MOVSD(2ee) в global105499a0, включая padding. Затем curstate.scale=float(sum)*scaleMultiplier; model pointer=последний CL_LoadModel; curstate.modelindex=выходной index; origin=localAttachments[attachmentIndex]; player=0. Angles сначала копируются с локального игрока, затем roll=RandomFloat(1,359). curstate.rendermode=5 (additive), renderamt=100; alternate дополнительно yaw+=90. CL_CreateVisibleEntity(0,&global105499a0). Индекс/остальные поля, в том числе curstate.origin, из copied local player специально не сбрасываются. Локальный игрок используется даже для вспышки чужого E; не заменять на ориентацию удалённого владельца.

**Освещение.** Alternate==0:1004bb80(position), ранее разобранный warm engine/custom light. Alternate!=0: pEfxAPI+100 CL_AllocDlight(0), origin=selected attachment, radius128, RGB bytes225/96/0, die=float(GetClientTime()+double0.06). Затем1005c0f0(0) custom light: same origin/radius128, RGB floats1/float0.37/0, die+1c=float(GetClientTime()+double0.06). Это два отдельных чтения времени и две разные структуры; обе ссылки без NULL guard. Allocation/zeroing поведение1005c0f0 вынесено в graphics/lighting.md.

**Гильза.** После света pfnAngleVectors вызывается с неизменёнными углами локального игрока и тремя локальными output vectors. Эти вычисленные vectors дальше в текущем body не используются, но callback нельзя удалять из точной последовательности. Если101ba478==3: pEventAPI.EV_FindModelIndex("models/shell.mdl"); velocity-подобный аргумент=f32(global101ba480/484/488 /20) по компонентам; `1004e000(localAttachments[1],vector,0.0f,modelIndex,1)`. Источник этих globals — **args.angles**, несмотря на роль второго аргумента helper. Для гильзы всегда attachment1, независимо от attachmentIndex вспышки, без проверкиcount>=2. Полное тело1004e000 ещё в очереди; точная физика/lifetime/sound гильзы этим пакетом не объявляются восстановленными. Значение101ba478 здесь не очищается; gate pending и его очистка принадлежат caller.

# Обновление очереди и ограничения

Закрыты четыре новые функции и связка event registration → global pending slot → DrawPlayer → flash model/lighting. Очередь PASS241 по1008b3f0/10090130/101ba474/101ba47c уточнена этим пакетом. **Остаются:**1004e000 (реальный shell helper), owner/reset/caller цепочка10542bc0, другие предыдущие очереди. Наличие sprites/models и эффекты engine callbacks в живой игре пока не проверялись.

Проверки: native bytes и относительные переходы через независимый PE reader; точные REA ranges и normalized C; SDK32 event/model/entity/API layouts; byte provenance для memberwise copy и его padding; model-selection fixtures,global-slot gate fixtures и native checkpoints. Это статическая верификация описания, не тест игры и не доказательство готовности собираемых исходников.
