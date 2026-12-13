# Developer commentary and door prop view — PASS275

13 full original native bodies /1924 bytes: **11 newly reviewed records and 2 refinements of existing music-only reviews**. No new C captures, no game implementation or resource changes. REVIEW is static analysis, not a reconstruction or runtime-equivalence percentage.

## Navigation

- `audit-identity.md/.json`: CCoFDevCommentary and CDoorPropView factories, original RTTI,217 derived slots against217 actual parent slots, exports433/527 and inherited persistence boundary.
- `audit-commentary.md/.json`: commentary capabilities, precache and Spawn.
- `audit-doorview.md/.json`: door view callback, constant-zero method, precache and Spawn. The named CameraUse body sends text; it does not switch a camera.
- `audit-callbacks.md/.json`: full DevThink/DevUse, completing prior music-only scope. Existing partial evidence remains in `prior-reviews.json` and every corresponding note retains its older evidence links.
- `rea/` and `rea-refinements/`: fresh read-only Ghidra body/provenance queries,11 new and2 existing records respectively.
- `fixtures_commentary.py/.md` and `fixtures_doorview.py/.md`: bounded decoded instruction interpretation with explicit external mocks. Full callbacks are statically checked, not interpreted or run in the game.
- Replay from repository root: `python analysis/server-commentary-doorview/capture.py`, then `write_notes.py`, then `verify.py` at the same path.

## Cross-method contract

Commentary factory installs CCoFDevCommentary(100h); Spawn precaches/sets model and bounds, installs DevThink before scheduler0 and DevUse after it. Existing virtual118 PlayerInitUnlockGate1002c7d0 applies initial cvar/unlock rules; this is not KeyValue. DevThink also periodically checks eligibility, and handles Enter/deadline cleanup. DevUse itself has no owner/cvar/unlock/reentry gate: it starts PlayMP3, updates immunity/FL_NOTARGET/HUD/bars, stores and scales global volume, sets a deadline and sends Chapter attribution. Keep-latches and cleanup are asymmetric; repeated use can overwrite the volume backup and owner. Preserve these source behavior constraints separately from future fixes.

DoorPropView inherits CBaseMonster persistence and callbacks, allocates368h, overrides only Spawn/Precache/virtual50. Its CameraUse is stored in M80 and only routes ProFont text after a non-null/full-EAX player predicate check. Neither class introduces an own Save/Restore body; inherited state and descriptor coverage must not be inferred to include every modified raw entvars field.

Original binary unchanged; no GetAsyncKeyState invocation, desktop input, audio, game process or target DLL execution by the verification. Addresses/offsets hexadecimal; type/slot counts decimal. Parent/helper/client behavior remains bounded by its linked existing analysis.

## 0x1002c240 — CCoFDevCommentary_GetOrCreatePrivateData

Возвращает существующие private data сущности либо выделяет объект CCoFDevCommentary размером 0x100 и связывает его с entvars.

Full range `[1002c240,1002c29c)`, 92 bytes. cdecl(entvars*), plain RET, full EAX return; ESI and EBP preserved. Caches input P in ESI. NULL P invokes engine CreateEntity through `10222f9c`; a non-NULL returned edict yields P=edict+80. Reads P.edict at +20c. If that edict is non-NULL and its privateData at +7c is nonzero, returns the exact existing pointer without a vtable/type check or reinitialization.

Otherwise invokes engine PvAllocEntPrivateData through `10223044` with `(edict,0x100)` and cdecl cleanup 8. Success writes only vptr `101aca34` and object+4=P before returning EAX. No constructor, allocation clearing, commentary unlock check, audio request, callback installation or Spawn is performed here. The original caller argument slot is reused for temporary P/allocation values, without changing the cdecl return contract.

Unsafe original paths are retained: NULL CreateEntity leaves ESI=0 and reaches `[ESI+20c]` at `1002c261`. NULL edict is forwarded to the allocator, not rejected. NULL allocation executes XOR EAX,EAX at `1002c294`, then still writes `[EAX+4]=ESI` at `1002c296`. Existing private data bypasses that write. Ghidra's void signature and apparent `iRam00000004` operation are not a safe NULL-return reconstruction.

## 0x1002c2a0 — CCoFDevCommentary_DevThink

Периодически проверяет доступность комментария разработчика, отслеживает Enter или истечение времени проигрывания, затем возвращает музыку и снимает связанные с комментарием флаги игрока. В конце каждого обычного пути повторно планирует Think с интервалом 0.

Thiscall(), plain RET; M сохранён в ESI, временный player в EDI, EBP/ESI/EDI восстанавливаются. Начальный COMISS(now,V.fuser4+264), JBE пропускает периодический блок при now<=deadline и при unordered NaN; блок исполняется только при ordered now>deadline. COMISS и FP exception mode не подменены универсальным математическим сравнением.

В периодическом блоке low byte V.spawnflags&1 обходит cvar-проверку. Иначе CVarGetFloat("dev_commentary") через1022302c, ST0 округляется в float32; только ordered ±0 вызывает UTIL_Remove10119900(M). Отрицательное значение, Inf и NaN проходят. После Remove функция **продолжает** работу: helper помечает сущность на удаление, но здесь нет раннего RET, проверки её дальнейшей жизни или очистки проигрывания.

Свежий V.euser1+298 — сырой edict, не EHANDLE. Если он NULL, FindEntityByClassname10118460(NULL,"player") и при ненулевом найденном объекте записывается его свежий V.edict в M.V.euser1. В этом же вызове только что найденный player не проходит отдельный unlock-check. Если euser1 был ненулевым, читается edict.privateData+7c; NULL пропускается, nonNULL проходит virtual+d0. Только полный EAX!=0 и свежий spawnflag1==0 ведут к чтению unlock-mask400000. Нет проверки serial, alive, корректности private type или сброса stale euser1.

ABI этого пути: заранее кладутся stack args (mask400000,0,0) для100dd000; затем отдельно entvars argument для100125e0(Q.V), после которого ADD ESP,4 удаляет только его argument. EAX становится ECX reader100dd000. Таким образом лишние параметры, приписанные декомпилятором100125e0, принадлежат **следующему** thiscall. Результат helper100125e0 не проверяется; reader тестируется по AL, не полному EAX. AL0 вызывает UTIL_Remove(M), после чего также продолжается общий путь. Сам reader уже разобран отдельно и в его текущем native ECX не используется; это не основание объявлять вызов безопасным в иной реализации.

После всех периодических ветвей заново читается G.time: float32 расширяется до double, прибавляется точная double0.5 по101a1e48, затем сужается в float32 и записывается свежему V.fuser4. Обновление выполняется даже после вызовов Remove и при отсутствии player. Затем перечитывается V для проверки owner.

Если V.owner+19c==NULL, сразу общий scheduler. Иначе вызывается импорт USER32.GetAsyncKeyState(VK_RETURN=0d); только bit8000 в AX завершает комментарий немедленно, low transition bit не используется. Если Enter не нажат, свежий COMISS(now,V.fuser1+258), JBE снова означает ожидание при равенстве, меньшем времени или unordered. Поэтому по времени завершение только при strict ordered now>deadline; никакого edge-trigger/debounce здесь нет. Это описание импортированного вызова оригинала, тесты не опрашивают клавиатуру пользователя.

На завершении owner перечитывается. Если callback изменил owner наNULL, engine PEntityOfEntIndex(0) через1022305c даёт запасной edict; NULL result пропускает cleanup. Далее edict.privateData должен быть ненулевым и virtual+d0 вернуть полный ненулевой EAX. При провале этих проверок owner и состояние игрока остаются прежними; выполняется только общий scheduler.

При допустимом Q: если свежий V.iuser2+24c!=1, BYTE Q+21e9=0; если V.iuser3+250!=1, Q.V.flags+1a8 &=~80h. Сравнения точные DWORD с1: другие ненулевые значения не сохраняют эти флаги. BYTE21e9 имеет уже доказанный consumer иммунитета в damage; flags80h соответствует FL_NOTARGET, **не FL_FROZEN**. Далее Q.musicPending+2314=1, CVarSetFloat("volume",fresh V.vuser1.x+268), после callback свежий M.V.owner=0, Q.HideHUD+2500 &=~8, Q.DrawBars+1eb4=0, свежий Q.V.fuser3+260=0. M.iuser2/iuser3 не обнуляются. Никакого PlayMP3/StopMP3/QueueMusic здесь нет: возвращение дорожки зависит от ранее сохранённой player queue и последующей доставки pending.

Общий конец перечитывает M.vptr и вызывает virtual+8(M,float0), в том числе после неудачного разрешения owner, Remove и завершения. Think-pointer не очищается; callback-изменения vptr учитываются. Доступы после внешних calls не защищены от удаления/переназначения объектов. Старый музыкальный контракт остаётся частным следствием этого полного чтения.

## 0x1002c4b0 — CCoFDevCommentary_DevUse

Запускает аудиокомментарий для подходящего activator, временно уменьшает общий volume, задаёт иммунитет/нетаргетируемость и интерфейс комментария, сохраняет время завершения и отправляет подпись автора. Уже играющий комментарий и повторные вызовы отдельно не блокируются.

Thiscall(M,activator,caller,useType,value), RET10h. Читается только activator; caller/useType/value игнорируются. NULL activator, virtual+d0 EAX0, NULL100125e0(activator.V) или M.V.noise+1ec stringID0 дают ранний RET без собственного запуска. Возвращённый100125e0 Q сохраняется в ESI и может отличаться от исходного activator. После проверок M.V.owner получает Q.V.edict; нет проверки существующего owner, текущего playback, cooldown, spawnflag, cvar dev_commentary или unlock bit. Эти ограничения могут обеспечиваться другими callers, но не этим телом.

Первое сообщение — MSG_ONE1, runtime ID[10226544] (PlayMP3), originNULL, свежий Q.V.edict. Последовательно WriteByte0, WriteByte1, WriteCoord(float0), WriteString(fresh S+M.V.noise), MessageEnd. Native пользуется частичной cleanup/reuse stack, но реальные API arguments именно эти; noise перечитывается после message callbacks. Нет записи queued path/loop/fade полей игрока и проверки регистрации ID/длины/валидности строки.

Затем CVarGetFloat("volume"): ST0 сохраняется в float32 свежего M.V.vuser1.x+268. Поле ещё раз читается, расширяется до double, умножается на double0.25 по101a1e18, сужается в float32 и передаётся CVarSetFloat("volume",scaled). Это глобальная cvar-операция, не per-player audio volume; значение не ограничено и старый backup при каждом повторном Use перезаписывается. Конкурентные комментарии и повторный Use могут сохранять уже уменьшенную громкость — исходный body не содержит стека восстановления или защиты от наложения.

После volume callback Q.HideHUD+2500 |=8. Затем CMP BYTE Q21e9,0 выполняется **до** unconditional DWORD Q.DrawBars+1eb4=1; ветвь использует сохранённые flags CMP. Если byte был0, он становится1; иначе свежий M.V.iuser2+24c=1. В первом случае iuser2 не сбрасывается. Далее TEST AL от Q.V.flags проверяет именно bit80h: если уже установлен, M.V.iuser3+250=1; иначе Q.V.flags|=80h, без сброса iuser3. Эти latches означают «не снимать на завершении» только при точном значении1, а не сохранённую копию всего состояния. Полное восстановление исходного HUD/bars также не производится: DevThink очищает выбранные значения без backup.

Свежие M.V.fuser2+25c и G.time суммируются ADDSS в float32 и записываются в M.V.fuser1+258. Отрицательная/нулевая/NaN длительность не нормализуется; последующий Think использует strict ordered comparison. Use не меняет Think-pointer и не вызывает scheduler.

Подпись использует M.V.message+1d8, если stringID ненулевой: MSG_ONE Chapter(global10226658, registered variable size−1), свежий Q.V.edict, затем после MessageBegin свежие messageID и S формируют строку. Иначе unsigned V.iuser1+248 <=5 выбирает один из шести native jump-table targets1002c760; отрицательные DWORD также вне диапазона. Все шесть ветвей посылают Chapter с literal: 0 Minuit,1 ruMpel,2 Sporkeh,3 DragonNOR,4 BerZerk,5 Mr. Sunabouzu - On Sporkeh. Полные исходные bytes закреплены в evidence; в первых пяти CP1251-текст содержит байт60 вместо ожидаемой буквы в «дл`», его не исправляем предположением. После первой строки всегда WriteString(NULLpointer0), затем MessageEnd; NULL не заменён адресом пустой строки. Поведение engine WriteString(NULL) — отдельная зависимость. Вне диапазона0..5 и при messageID0 сообщение Chapter полностью пропускается, без fallback подписи.

После любой успешной ветви запуска, включая отсутствие Chapter, свежий Q.V.fuser3+260=5.0. Отправка message failure не проверяется. Use не сохраняет отдельный handle на исходного activator и не снимает состояние другого owner; повторное назначение может оставить старого player в комментарном состоянии. Пара DevUse/DevThink сохраняет исходные асимметрии: общий volume, неполные keep-latches, raw owner/euser1, постановка musicPending вместо прямого восстановления музыкального сообщения.

## 0x1002c780 — CCoFDevCommentary_ObjectCaps

Всегда добавляет возможность Use с маской8 и наследует только бит2 caps прикреплённого parent; без parent возвращает0Ah.

Полное тело `[1002c780,1002c79c)`,28bytes/11instructions. Thiscall ECX=M, без stack arguments, обычный RET, EAX полный результат. Сначала ECX=[M+14]; приNULL EAX=2, затемOR8→10decimal. При nonNULL parent: EAX=[parent], call[parent.vtable+40] **с ECX=parent**, без аргументов; затем EAX&=2 иEAX|=8. Это один вызов, не вызов virtual40 самой commentary сущности. Остальные биты результата parent теряются; допустимый итог8 или10. Parent pointer берётся один раз; его изменение во время virtual call не ведёт к повторному lookup. Нет RTTI/free/serial guard и обхода всей parent chain в этом wrapper. Рекурсия при некорректном цикле зависит от virtual implementations, собственного depth guard нет. Не путать raw parent pointer с EHANDLE.

## 0x1002c7a0 — CCoFDevCommentary_Precache

Предзагружает заданную модель или `models/developer_commentary.mdl`, не загружая аудиофайл комментария.

Полное тело `[1002c7a0,1002c7cf)`,47bytes/16instructions. Thiscall без arguments, RET. Читает V.model+b8; ненулевой string_t превращает в S+handle, нулевой выбирает literal101acb64. Оба пути вызывают cdecl10116990(name), один DWORD, снимаемый POP ECX. Это существующий PrecacheModel_IfExternalFileExists wrapper, а не прямой engine PrecacheModel или SetModel. Имя literal иterminatingNUL закреплены raw. Handle−1/другие отрицательные значения не фильтруются, addressadditionDWORD может wrap; нет собственногоNULL/file/type/length guard после выбора. Ошибка helper не вызывает fallback на стандартную модель и не обрабатывается. EAX послеhelper остаётся, но метод не формирует boolean успеха. Noise/music fields и sound precache в этом теле отсутствуют.

## 0x1002c850 — CCoFDevCommentary_Spawn

Создаёт commentary marker с выбранной моделью, фиксированными bounds и отключённой solidity; назначает DevThink/DevUse, записывает исходное время и сбрасывает анимацию. Think назначается до scheduler, Use — после него.

Полное тело `[1002c850,1002c93b)`, 235 bytes / 60 instructions. Thiscall ECX=M, без аргументов, plain RET. ESI сохраняет M; local vectors занимают 24 bytes, используется EBP frame. Сначала свежий M.vtable.virtual30 Precache. После callback читается свежий V, его model+b8 и edict+20c; model0 выбирает literal101acb64, иначе freshS+handle. Engine SetModel через10222f50 получает cdecl(edict,name), два DWORD. Precache и SetModel выбирают модель отдельно: callbacks могут менять model/pev/stringbase. Результат предзагрузки не проверяется; SetModel всё равно вызывается.

После SetModel заново читается V и вызывается cdecl10119fe0(M,&V.origin+8), два DWORD. Это reviewed SetOrigin_WithConditionalPlayerCache: virtual+d0 и engine SetOrigin внутри helper, не только memcpy. После него снова V; local maxs=(13.0,13.0,19.0), V.solid+10c=0 (SOLID_NOT); local mins=(−13.0,−13.0,+0.0). С новым V из M+4 вызывается cdecl1011a030(V,&mins,&maxs), три DWORD. Нет DropToFloor, sequence-derived bbox или collision check. Порядок model→origin→solid0→bounds сохраняется.

SetOrigin arguments остаются на стеке через SetSize. ADD ESP,10h после SetSize удаляет 16 bytes из накопленных 20: остаётся последний DWORD SetOrigin (origin pointer). Native1002c8f1 перезаписывает этот слот значением float+0 для следующего virtual8; его RET4 потребляет оставшийся DWORD. Не добавлять лишний argument scheduler и не переносить очистку стека из ошибочной C-signature.

После SetSize свежая vtable M загружается по1002c8e3; ECX=M. По1002c8ea M.Think+78=1002c2a0 (DevThink), затем virtual+8(M,+0.0) по1002c8f8. Это передача нулевой relative delay существующему scheduler wrapper; не утверждение о немедленном выполнении callback прямо внутри Spawn и не гарантия next frame. Если scheduler изменит Think, такое изменение **не перезаписывается** в конце Spawn. Здесь нет loop и ожидания Think.

После scheduler берётся свежий V по1002c8fb, затем M.Use+80=1002c4b0 (DevUse) по1002c8fe. Далее freshG.time читается как DWORD и копируется в этот V.fuser4+264 по1002c90f. Это raw float copy без арифметики/сравнения/finite guard; NaN/signzero/Inf bits сохраняются. Следом отдельно перечитывается V для sequence+12c=0 и ещё раз для frame+134=0. В конце thiscall1000e9e0(M) ResetSequenceInfo, без stack arguments. Его reviewed contract обновляет rates/speed/looping/animtime/framerate/finished/eventtime. Нельзя заменять его только frame=0 или обещать, что callback не изменит последующее состояние. Все собственные записи sequence/frame предшествуют helper.

Spawn не устанавливает movetype/effects, не назначает Touch, не сбрасывает owner/noise/chapter/private fields, не проигрывает commentary и не проверяет unlock/dev_commentary. Исходные параметры и inherited state остаются, если их не меняют внешние helpers. Нет проверки результатов Precache/SetModel/origin/bounds/scheduler, rollback и lifetime protection. Fresh reads задокументированы для восстановления порядка; adversarial callback fixtures не означают, что реальные engine callbacks обязательно мутируют эти поля.

## 0x1002c940 — cof_developer_commentary_ExportFactoryThunk

Экспорт cof_developer_commentary хвостовым переходом передаёт создание сущности фабрике CCoFDevCommentary.

Full range `[1002c940,1002c945)`, exactly five bytes `e9 fb f8 ff ff`: JMP `1002c240`. Original PE export ordinal **433**, name `cof_developer_commentary`, entry `1002c940`. No wrapper CALL, prologue, local RET, null check or additional initialization exists. Existing caller cdecl frame, factory EAX result and unsafe failure behavior carry through unchanged. Expanded saved C is presentation of the target factory, not extra native instructions.

## 0x1002f020 — CDoorPropView_GetOrCreatePrivateData

Получает private data сущности либо создаёт объект CDoorPropView размером 0x368 с базовой иерархией CBaseMonster.

Full range `[1002f020,1002f07c)`, 92 bytes. Same complete cdecl(entvars*) factory protocol: cache P in ESI; optional CreateEntity; read edict/privateData; return existing nonzero private pointer unchanged; otherwise allocate `(edict,0x368)` through `10223044`, cleanup 8. Successful new allocation receives vptr `101ad4ac` and object+4=P only. Full EAX is returned with plain RET. Existing private data is not verified to be CDoorPropView or CBaseMonster.

NULL CreateEntity reaches the P+20c dereference at `1002f041`. NULL edict is still passed to allocation. NULL allocation sets EAX=0 at `1002f074` and reaches `[EAX+4]=ESI` at `1002f076`. No clearing, monster constructor, MonsterInit, camera API, model assignment, callback installation or Spawn occurs in this factory. Its CBaseMonster RTTI ancestry alone is not evidence that these operations happen during allocation.

## 0x1002f080 — CDoorPropView::CameraUse

При активации подходящим игроком запрашивает сообщение «Raging nerd.»; само это тело не переключает камеру и не изменяет управление игроком.

Диапазон [1002f080,1002f0b0), thiscall с четырьмя DWORD аргументами Use, RET16. Входной ECX объекта вообще не разыменовывается и не используется. Activator из [EBP+8] сохраняется в ESI. NULL сразу завершает метод. Иначе вызывает activator.virtual+d0 (IsPlayer); проверяет **весь EAX** на ненулевое значение, не только AL. Нулевой результат завершает метод.

При ненулевом результате cdecl10119810 получает (сохранённый activator, literal101ad6f0 `Raging nerd.`, style2, broadcast0), затем caller очищает16 байт. Если predicate изменил исходный аргумент activator в стеке, всё равно передаётся сохранённый ESI. caller/useType/value не читаются. Нет SetView, SetOrigin, EnableControl, scheduler, target dispatch или записи состояния двери в этом теле. EAX после helper является побочным результатом void-метода, не статусом включённой камеры. Ненулевой activator и положительный predicate не доказывают lifetime объекта после callback.

10119810 — существующий UTIL_ProFontMessage, не TextMsg: broadcast0 дополнительно требует recipient !=NULL и recipient.virtual+d4 !=0; только затем MessageBegin(MSG_ONE_UNRELIABLE=8, messageID10226568,NULL, fresh recipient.edict), WriteByte(style), WriteString(text), tail JMP MessageEnd. Поэтому успешный IsPlayer в CameraUse ещё не гарантирует доставленное или показанное сообщение. UI/rendering и транспорт остаются существующими контрактами `server-client-effects`/`client-profont`.

## 0x1002f0b0 — CDoorPropView::ClassifyNone

Всегда возвращает полное целое 0 как классификацию, независимо от унаследованного поля класса.

Диапазон [1002f0b0,1002f0b3): XOR EAX,EAX; RET. Привязан к vtable+50. Не читает ECX, M350, память или аргументы и не делает callbacks. Константа соответствует CLASS_NONE; отличие от CBaseMonster parent100132a0 — постоянный ноль вместо live DWORD M350. Это не ObjectCaps и не predicate камеры.

## 0x1002f0c0 — CDoorPropView::PrecacheNullModel

Запрашивает предварительную загрузку единственного ресурса models/null.mdl через общий helper проверки существования файла.

Диапазон [1002f0c0,1002f0cc), без аргументов, plain RET. PUSH literal101a9af4, CALL10116990, POP ECX, RET. ECX после POP содержит значение со stack slot, EAX helper сохраняется; method не записывает индекс модели и не реализует fallback или реакцию на ошибку. Входной объект не читается. Имя ресурса не взято из V.model.

Helper10116990 уже REVIEW: для этого непустого имени, не начинающегося на `*`, делает LoadFileForMe(path,NULL); NULL даёт0, иначе FreeFile(buffer), затем engine PrecacheModel(path). Общие NULL/empty/brush ветви helper не достигаются с этим неизменённым литералом. Caller Spawn не проверяет возвращённое значение и продолжает SetModel даже при неудаче precache. Ресурс не изменялся, его содержимое и визуальная невидимость не выводятся из названия файла.

## 0x1002f0d0 — CDoorPropView::Spawn

Назначает null-модель, фиксированные границы, отсутствие solid-столкновений и movetype8, затем записывает начальное состояние CBaseMonster и callback CameraUse. Полноценная инициализация AI или камеры здесь не выполняется.

Диапазон [1002f0d0,1002f16c), thiscall(M), plain RET. Сохраняет M в ESI и вызывает текущий M.virtual+30 (Precache), до прочих записей. После callback перечитывает V и вызывает engine SetModel через10222f50 с ([V+20c], literal models/null.mdl). Нет проверки результата/существования модели после helper.

После SetModel формирует на стеке float32 min=(-16,-16,-36), max=(16,16,36). Перечитывает [M+4] и вызывает cdecl1011a030(V,min*,max*). Два аргумента предыдущего SetModel пока остаются ниже трёх новых; единый ADD ESP,14h после bounds очищает все пять DWORD. Это не пятиаргументный SetBounds. 1011a030 — уже REVIEW SetEntityBounds_EngineAdapter: вызывает engine SetSize через10222f5c с ([V+20c],min,max). Внешние правила relink/collision не заменяются предположением о простом копировании вектора.

После bounds снова загружает V и пишет [V+10c]=0 (SOLID_NOT). Затем ещё раз загружает V и пишет [V+108]=8 (MOVETYPE_NOCLIP). Между этими двумя stores нет callback. По сохранённому M пишет [M+31c]=FFFFFFFF (bloodColor=-1), [M+224]=0 (monster state), и **последним** [M+80]=1002f080. Callback-изменения этих трёх полей в precache/model/bounds будут перезаписаны поздними stores. Свежие чтения V после каждого внешнего этапа сохраняют перенаправление pev callback; M всё время сохранён в ESI.

Нет base Spawn/MonsterInit, записи health, сброса Think/таймера, установки frame/sequence, отдельной обработки spawnflags или начала анимации. Константы SOLID_NOT/MOVETYPE_NOCLIP подтверждаются native полями и SDK const.h; это не runtime-доказательство движения или полной невидимости. Наследуемые поля и методы CBaseMonster остаются за пределами этих четырёх тел.

## 0x1002f170 — door_prop_view_ExportFactoryThunk

Экспорт door_prop_view перенаправляет создание сущности в фабрику CDoorPropView.

Full range `[1002f170,1002f175)`, exactly five bytes `e9 ab fe ff ff`: JMP `1002f020`. Native PE lookup confirms original export ordinal **527**, name `door_prop_view`, entry `1002f170`. It forwards the caller frame unchanged and adds no call, argument transformation, initialization or error handling. The full factory ABI/result and unsafe failure branches remain applicable; the decompiler's expanded factory text is not a second allocation implementation.

