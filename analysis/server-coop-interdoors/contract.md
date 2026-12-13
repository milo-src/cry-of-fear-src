# Original cooperative interdoors — PASS273

Статический разбор исходной server hl.dll: 30 существующих адресных записей, 5574 байта, без запуска DLL и изменений игры. Это материал для восстановления исходников; собираемые исходники и runtime equivalence не заявлены.

## Навигация

Конфигурация/сохранение/создание: KeyValue1004b0f0/1004b440, Restore1004b6d0, Save1004b710, Spawn1004ba00/1004bad0/1004bb50. Действия: Use1004bf00, Unlock1004be50, BeginSequence1004bb90 → EndSequence1004ad10; EndGame1004ace0 и ChangeLevelThink1004aca0. DisableUse1004c360. Полная RTTI/таблица из 13 полей: audit-identity.md/.json. Уже разобранные1004c100 (changelevel Use) и10047fd0 (CPointEntity factory) — зависимости без нового счёта.

Основной цикл: Use проверяет игрока, disabled и cooldown, может сначала разблокировать связанную дверь. BeginSequence создаёт/настраивает временную модель игрока, блокирует управление и назначает окончание через3 секунды. EndSequence либо переносит owner к target и восстанавливает управление/HUD, либо выполняет closegame1..4. Ошибочные выходы имеют разные остаточные состояния. Для совместимости сохраняются странности оригинальных receivers, unsafe factories, форматные строки, fresh reads и IEEE сравнения.

Все адреса/offsets ниже шестнадцатеричные, если не оговорено иное. M — private object, P/pev — entvars; в EndSequence буква P отдельно обозначает player object. Полные исходные инструкции сохранены в отдельных ASM; assertions проверяют их побайтно с неизменной DLL и свежими30 ответами REA/Ghidra.

## 0x10049650 — CInterDoorCoop_GetOrCreatePrivateData

Возвращает существующие private data сущности либо выделяет объект CInterDoorCoop размером 0x134 и связывает его с entvars.

Full range `[10049650,100496ac)`, 92 bytes. cdecl(entvars*), plain RET, full EAX result. Caches input P in ESI. NULL input calls engine CreateEntity through `10222f9c`; a non-NULL edict becomes P=edict+80. Reads P.edict at +20c, then existing edict.privateData at +7c if edict is non-NULL. Existing private data is returned unchanged without RTTI/vtable validation or initialization.

Otherwise calls engine PvAllocEntPrivateData through `10223044` with `(edict,0x134)`, cdecl cleanup 8. Success writes vptr `101b1060` and object+4=P; no constructor, clearing, Spawn or class-name assignment occurs. Native failure behavior is unsafe: NULL CreateEntity reaches the P+20c read at `10049671`; NULL allocation sets EAX=0 then reaches `[EAX+4]=ESI` at `100496a6`. A NULL edict is passed to the allocator rather than rejected. The apparent void signature in saved C does not discard the actual EAX return.

## 0x100496b0 — CInterDoorCoopChangeLevel_GetOrCreatePrivateData

Возвращает существующие private data или выделяет объект CInterDoorCoopChangeLevel размером 0x184.

Full range `[100496b0,1004970c)`, 92 bytes. Same complete cdecl factory protocol as `10049650`: cache P, optional CreateEntity, unchecked existing private data, then PvAllocEntPrivateData(edict,0x184). New-object writes are vptr `101b1300` and object+4=P. It performs no constructor, field reset or Spawn. NULL CreateEntity faults at P+20c read `100496d1`; NULL allocation still reaches `[EAX+4]` at `10049706`. Full EAX and plain RET are preserved; caller owns argument cleanup.

## 0x10049710 — CInterDoorDisableCoop_GetOrCreatePrivateData

Получает private data контроллера отключения двери или создаёт объект CInterDoorDisableCoop размером 0xdc.

Full range `[10049710,1004976c)`, 92 bytes. Same cdecl protocol and unsafe failure paths as the preceding factories. Existing edict.privateData is returned without type checks. Allocation receives `(edict,0xdc)` and writes vptr `101b11d0`, object+4=P only. NULL CreateEntity reaches `10049731`; NULL allocation reaches the write through EAX=0 at `10049766`. There is no constructor, clearing or Spawn in this body, and no hidden success normalization.

## 0x1004aca0 — CInterDoorCoopChangeLevel_ChangeLevelThink

Передаёт текущий pev.message как имя новой карты в engine ChangeLevel без дополнительных условий.

33 байта [1004aca0,1004acc1), thiscall без stack args, plain RET. Загружает исходный V, читает message+1d8, прибавляет текущий S modulo32 и вызывает cell10222f60 с двумя cdecl DWORD `(mapString,NULL)`, cleanup8. Нулевой handle не отфильтровывается: передаётся S+0, а не NULL. Нет проверки пустоты, допустимости карты, player/master/owner, callback clearing, retry или установки game-over state. EAX — побочный engine result, не bool success.

Идентичность API подтверждают existing ABI evidence `server-changelevel-activation/evidence.json` и `server-coop-gameover/evidence.json`: engine table10222f48, slot6=offset18→pfnChangeLevel10222f60. Прототип в `external/hlsdk-portable/engine/eiface.h`: два const char pointers.

Setup связан с уже REVIEW1004c100 CInterDoorCoopChangeLevel::Use: после собственных gates/player preparation он пишет M.Think+78=1004aca0 **до** virtual+8(2.0f). Сам callback ничего из тех gates не повторяет. Это связь с предыдущим полным контрактом, не новая review-кредитная единица.

## 0x1004acd0 — CInterDoorCoop_SetDisabledByte

Записывает младший байт переданного значения в private поле100 без нормализации к bool.

16 байт [1004acd0,1004ace0), thiscall(M, DWORD), RET4. `MOV AL,[EBP+8]; MOV BYTE[M+100],AL`; нет чтения/сохранения прежнего значения, scheduling или validation. Значение100h записывает0; ffffffff записываетff. EAX upper24 bits остаются входными, поэтому полный EAX не является bool-результатом. Use позже проверяет byte100 на ненулевость.

## 0x1004ace0 — CInterDoorCoop_EndGameFirstPlayerCommand

Находит первого player и передаёт ему команду перехода на карту меню.

43 байта [1004ace0,1004ad0b), no stack args, plain RET; входной ECX/this вообще не читается. Cdecl10118460(NULL, literal101a2130=`player`), cleanup8. Если полный EAX равен0, выходит. Иначе читает returned object.pev.edict+20c и вызывает свежую cell10222fec `(edict,literal101b0cb8)`, cleanup8. Exact command bytes: `map c_game_menu1\n\0`. Это **ClientCommand**, table slot41/offseta4, не ServerCommand и не прямой ChangeLevel.

Нет перечисления всех игроков, IsPlayer/connected/alive check, null pev/edict guard или использования owner двери. Берётся первый результат engine classname search. Доставка/исполнение команды клиентом и успех map change вне wrapper. На null lookup EAX остаётся0; на send — побочный engine output, без нормализации.

В EndSequence1004ad10 demo-target ветка сначала отправляет ProFont, затем virtual+8(2.0f), **после scheduler** ставит M.Think=1004ace0 и вызывает QueueMusicStop(1.0f). Последовательность отличается от ChangeLevelThink setup. Полный EndSequence принадлежит отдельному аудиту parent.

## 0x1004ad10 — CInterDoorCoop_EndSequence

Завершает кооперативный переход: убирает вспомогательную сущность, находит сохранённого владельца и либо завершает один из четырёх demo chapters, либо переносит игрока к найденной цели, возвращает управление, вызывает выходные targets и ставит музыку в очередь. Ошибочные выходы различаются очисткой owner; операция не атомарная и не имеет rollback.

Полностью прочитаны canonical C и все 971 native bytes / 279 инструкций `[1004ad10,1004b0db)`. Original hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; body SHA256 `9d02abba4ca0f1f4ec818dfa903053f4ad7bfc16f5ff226509ada0486d5b5544`. Source `decompiled/server/partial-pass/functions/0x1004ad10.c`, SHA256 `07abb3c5f918ecedb4fee71735dfc30cb204dc17d143dba17be2bce5bccb8c66`. До PASS273 REVIEW отсутствовал. JSON содержит весь native, инструкции, исходные bytes строк/FP и hashes dependencies. DLL не загружалась и не исполнялась.

### ABI и обозначения

ECX=M, thiscall без stack arguments, обычный RET; EAX не bool и не стабильный статус. M — дверь, V=M.pev(+4), P — результат player factory, T — найденная target entity. Возвраты:1004ad79 (No PLAYER),1004adea (demo),1004ae7c (No TARGET),1004b0b8 (успешный обычный путь),1004b0da (нет owner/No USER). Все восстанавливают nonvolatile регистры и caller stack. G=[10223188], S=[G+98]; owner=V19c, target=V1cc, spawnflags=V1a4, noise1=V1f0. M110 трактуется как string_t, а не указатель на объект. Native descriptors10212540/580/5c0/600 подтверждают M110=m_sMusic(type1), M120=m_sProperTarget(type1), M130=m_iMusicFadeIn(type0 float, несмотря на префикс i), M10c=pWalkEnt(type3). Все count1/flags0; bytes перепроверены непосредственно в PE и закреплены в JSON. BeginSequence1004bb90 создаёт pWalkEnt как временный env_model; producer разбирается другим участником PASS273.

### Начальная очистка и gates

Сначала при M10c!=0 cdecl10119900(M10c), затем M10c=0 **после** callback. Это deferred UTIL_RemoveWithBossBarCleanup, не immediate delete; callback replacement поля будет затёрт. Затем заново V и V.owner19c. NULL owner: записать0 в тот же cached V.owner и return, без Alert. Ненулевой owner: `[owner+7c]` private, без free/serial/type checks. NULL private: Alert(1,"No USER!\n"), затем свежий M.pev.owner=0. Иначе cdecl100125e0(private.pev)→P; PNULL: Alert(1,"No PLAYER!\n") и return **без очистки owner**.

100125e0 уже reviewed: повторно использует edict.private без RTTI либо создаёт player private281c; это не безопасный cast. Его allocation failure способен обратиться по адресу4 до возврата, поэтому локальный PNULL branch не доказывает безопасный отказ factory. До P нет IsPlayer/IsAlive gates. M10c к моменту любой такой ошибки уже очищен, прежнее состояние не восстанавливается.

### Четыре специальных завершения demo

После P сохраняется raw target handle. При ненуле один раз вычисляется target string pointer из текущего S и сохранённого handle; **тот же указатель** используется до четырёх cdecl StringEqualsBytes1000aba0 в порядке closegame1,2,3,4. Это case-sensitive равенство NUL-строк (nonzero=match), не strcmp и не prefix. На совпадении ProFont10119810(P,text,2,0), где тексты соответственно `End of apartment demo chapter!`, `End of city demo chapter!`, `End of subway demo chapter!`, `End of forest demo chapter!`. Это style2, не duration2 и не CenterPrint.

После ProFont читается свежая vtable M, virtual+8(M,2.0) ставит относительный срок по контракту scheduler. Native ADD ESP,0c удаляет только три из четырёх ProFont arguments; оставшийся DWORD перезаписывается2.0 и потребляется RET4 виртуального вызова. Затем M.Think78=1004ace0 (EndGame), **после scheduler**, и thiscall100ea600(P,1.0), RET4. QueueStop ставит pending music request, не выполняет немедленный stop/playback. После return owner остаётся; обычные teleport/fade/control/output/music-play ветки не выполняются. EndGame разбирается отдельно в том же проходе, не разворачивается в это тело.

### Обычный перенос

Нулевой target тоже передаётся resolver: cdecl10118590(NULL, freshS+savedTarget). После четырёх несовпадений используется сохранённый raw handle, но свежий string base; pointer предыдущих comparisons не переиспользуется. Helper уже reviewed как special-name-or-literal-targetname lookup; NULL target handle не означает обязательный ранний выход. При TNULL Alert(1,"No TARGET!\n"), return без owner cleanup и без rollback начального удаления.

Из T.pev заранее копируется origin.xyz в local vector. Первый P.virtuald0(): при fullEAX!=0 localZ=f32(localZ−freshP.pev.mins.z[e4]); затем для всех localZ=f32(localZ+1.0). Две отдельные SSE float32 операции, без ground/trace/collision/distance проверок. cdecl10119fe0(P,&localVector) — SetOrigin bridge: его собственный virtuald0 и engine spatial updates являются отдельным support contract. После helper native **безусловно** копирует local XYZ в P618..620, даже если первый outer predicate был0.

Затем копируются свежие T.pev.angles50..58 в P.pev.angles50..58. XY идут MOVQ, Z отдельным DWORD; P.pev адрес получен перед cache stores. Свежий P.pev.basevelocity2c..34 получает runtime shared vector10222f34..3c, затем вновь прочитанный P.pev.velocity20..28 получает basevelocity этого V. В PE общий vector первоначально zero-fill, но runtime неизменность не доказана: нельзя заменять копирование безусловным zero.

Второй outer P.virtuald0() независим от первого. При nonzero свежие T.angles→freshP.v_angle74..7c и ещё свежий P.fixanglea0=1. После ветки независимо от результата: P.flags1a8&=~200h, P.fixangle=1, BYTE P1ea4=0. Название неизвестного player byte не выводится из контекста. Стандартное имя clear200 — FL_ONGROUND; отсутствие второго predicate не отменяет unconditional fixangle.

### Звук, fade, управление, выход и очередь музыки

Если freshM.pev.noise1!=0: cdecl100fc9f0(freshP.pev.edict20c,channel0,S+noise1,volume1.0,attenuation0.8,flags0,pitch100), семь DWORD. Wrapper может разрешать sentence и ослаблять volume по уже reviewed global policy; прямое engine EmitSound с неизменным volume неэквивалентно.

Затем cdecl ScreenFade10119c00(P,&localRGB(0,0,0),duration0.5,hold0,alpha255,flags0), шесть DWORD; thiscall EnableControl100deff0(P,1), один DWORD/RET4. EnableControl убирает FL_FROZEN1000 и условно отменяет fall freeze, не возвращает прежнюю velocity. После него P.m_iHideHUD2500&=~9 и свежеполученный P.pev.flags&=~80 (FL_NOTARGET); P.pev загружен **до** записи hideHUD. Этот clear80 — отдельный шаг, не синоним frozen.

Если M120!=0: cdecl FireTargets10101ff0(S+M120,M,M,USE_TOGGLE3,float0), **сама дверь activator и caller**, не P. Helper имеет собственный name-prefix/override/alias protocol; это не прямой единственный Use. После него заново читаются M110 и, при ненуле, M.pev.spawnflags low byte и M130. Thiscall QueueMusic100ea5c0(P,M110,loop=(spawnflags&2)!=0,fade), три DWORD/RET12. Только ordered exact float32−1.0 заменяется +0.0; −0 сохраняет sign bit, другие отрицательные/Inf и NaN передаются. UCOMISS+LAHF+TEST AH,44+JP/JNP реализует эту проверку в обеих loop ветках; unordered не считается равенством. Masked FP exceptions предполагаются при моделировании NaN; actual MXCSR exception mode здесь не устанавливается.

Music path0 пропускает QueueMusic и не вызывает QueueStop. QueueMusic сохраняет path2310, BYTE loop231c, fade2320 и pending2314; одна перезаписываемая запись, не FIFO и не немедленный файл/playback. После music callback или пропуска свежий M.pev.owner19c=0. Если callbacks заменили owner или pev, очищается именно последняя прочитанная ссылка. Полей M110/M120/M130/Think вне demo это тело не сбрасывает.

### Ошибки, повторные входы и предел доказательств

Отсутствуют transaction/rollback, serial validation owner/auxiliary/target, повторная lifetime validation после callbacks, проверка mapper target classname, проверка safe spawnposition, кооперативный список всех игроков или проверка завершённости партнёра. Обрабатывается один owner, закешированный P и T; successive pev/string-base/field reads не следует объединять. На No PLAYER/No TARGET и demo owner остаётся, на ownerNULL/No USER/обычный success очищается. Initial removal предшествует всем этим outcomes. Reentrant mutation fixtures, если приведены ниже, показывают чтение/запись wrapper, не утверждают, что конкретный engine/helper обязательно мутирует эти поля.

Existing dependency contracts: server-targets/contract.md (10118590); server-client-effects/contract.md (ProFont/ScreenFade); server-multiplayer-flow/contract.md (EnableControl); server-boat-boarding/contract.md (player/cache/control bridge); graphics/music-server-protocol.md и music-server-state-contract.md (QueueMusic/QueueStop); server-queue-b/contract-extra.md (FireTargets). Canonical C каждой зависимости существует в partial-pass/functions, новые REVIEW для них не создаются. Factory/SetOrigin/removal имеют собственные side effects, не заменены предположением из SDK. Полный native audit не равен восстановленным компилируемым исходникам или runtime equivalence.

### Bounded fixtures

`fixtures_endsequence.py`: PASS379 cases /69,005 decoded steps /all279 native instructions. Scope/explicit external mocks/FP/lifetime limitations in `fixtures_endsequence.md`. Complete instruction coverage is not runtime equivalence; no target DLL execution.

## 0x1004b0e0 — CInterDoorCoop_IsLockedDWORD

Возвращает точный полный0/1 по ненулевому DWORD private114.

12 байт [1004b0e0,1004b0ec), thiscall без args, plain RET. XOR EAX,EAX; CMP DWORD[M+114],EAX; SETNE AL. Это полный DWORD gate, не low-byte и не signed-positive condition:100h и отрицательные значения считаются locked. Нет master lookup, callback или изменения lock.

## 0x1004b0f0 — CInterDoorCoop_KeyValue

Разбирает четырнадцать собственных ключей кооперативной двери; остальные передаёт CBaseDelay_KeyValue.

Thiscall(KV*), RET4. Первые opensound/closesound/music сравнивает встроенными побайтовыми strcmp-петлями, остальные — StringEqualsBytes1000aba0 с true при равенстве. Все имена чувствительны к регистру. Для string keys вызывает engine AllocString через10223054, затем пишет ID и KV.handled(+c)=1. opensound→P+1ec, closesound→P+1f0, music→M+110, lockedby→M+114, lockedmsg→M+118, lockedsnd→P+1f4, unlockedsnd→P+1f8, unlockedmsg→M+11c, propertarget→M+120, useunlock→M+124, newlevelsnd→M+104. P перечитывается после allocator для entvars записей; private writes используют исходный M.

musicfadein→M+130 и musicfadeout→M+12c: вызов1016f5ec, результат x87 ST0 сохраняется FSTP float32. silentroom вызывает atoi1016b55e, записывает только BYTE M+108 = EAX!=0. Все три тоже handled1. Нет clamps, проверок NULL, диапазонов fade или отката. Неизвестный key вызывает101023c0(M,KV); финальный handled определяется базой. Имена Ghidra wchar_t в atof не являются доказательством wide input.

## 0x1004b440 — CInterDoorCoopChangeLevel_KeyValue

Разбирает music, movewith, skill и style для кооперативного перехода уровня; неизвестные ключи помечает необработанными.

Thiscall(KV*), RET4. Четыре case-sensitive встроенных byte comparisons. music AllocString→M+180; movewith AllocString→M+18; skill atoi1016b55e→M+60; style atoi→M+64. Успех ставит KV+c=1 даже при нулевом результате allocator/parser. Неизвестный key явно ставит KV+c=0 и возвращает; CBaseToggle/CBaseDelay KeyValue здесь НЕ вызывается. Нет дополнительных range/NULL checks.

## 0x1004b5a0 — CInterDoorCoop_ObjectCaps

Вызывает ObjectCaps связанного объекта при его наличии, затем всегда возвращает 8.

Full range `[1004b5a0,1004b5b2)`, 18 bytes. thiscall(), plain RET. Loads linked receiver from M+14. NULL skips the callback; otherwise invokes linkedObject.virtual+40 with that receiver and no stack arguments. Callback return is ignored. Final MOV EAX,8 overwrites the entire result: this is neither OR with inherited flags nor forwarding the linked object's flags. Callback side effects remain observable; there is no cycle or vtable guard.

## 0x1004b5c0 — CInterDoorCoopChangeLevel_ObjectCaps

Сохраняет побочный вызов ObjectCaps связанного объекта и возвращает постоянное значение 8.

Full range `[1004b5c0,1004b5d2)`, 18 bytes. Complete body is identical in behavior to `1004b5a0`: thiscall(), optional M+14 receiver's virtual+40, ignored callback EAX, then full EAX=8 and plain RET. It does not merge capabilities or call CBaseToggle's implementation directly.

## 0x1004b5e0 — CInterDoorCoop_Precache

Последовательно загружает четыре заданных звука двери и её модель, используя штатную модель при пустом model ID.

Thiscall(), RET. Проверяет P+1ec/1f0/1f4/1f8 в этом порядке; ненулевой ID преобразует через текущую G.stringBase и вызывает10116a30, прямой thunk engine PrecacheSound10222f4c. После каждого выполненного вызова заново получает P=M+4; нулевой ID пропускается. Затем P+ b8!=0 выбирает собственную модель, иначе literal models/coop/door_coop.mdl101b1190. Вызывает10116990 (helper предварительной проверки модели), а не прямой engine SetModel. Music ID, newlevelsnd, player.mdl здесь не precache-ятся. Ошибки sound/model не обрабатываются этим wrapper.

## 0x1004b6a0 — CInterDoorCoopChangeLevel_Precache

Загружает только ненулевой entvars.noise для кооперативного перехода уровня.

Thiscall(), RET. Читает P+1ec, при0 сразу возвращает. Иначе10116a30(stringBase+noise); никаких загрузок модели или M+180 music в этом теле. EAX результата не преобразуется в гарантию успеха.

## 0x1004b6d0 — CInterDoorCoop_Restore

После успешного восстановления CBaseAnimating читает собственный блок из тринадцати дескрипторов двери.

Thiscall(reader*), RET4, возвращаемый полный EAX сохраняется несмотря на void в декомпиле. Сначала1000ea60(M,reader), zero→немедленный возврат0. Иначе reader повторно читается из caller stack slot [EBP+8] после base callback; ECX=reader,10117010("CInterDoorCoop",M,10212540,13). Нет Spawn/Precache, перепривязки анимации, нормализации или rollback. Не считать reader1 доказательством полного корректного save: ошибки низких уровней и частичное восстановление описаны в server-serializer.

## 0x1004b710 — CInterDoorCoop_Save

После CBaseAnimating пишет тринадцать полей блока CInterDoorCoop с диагностическим именем владельца.

Thiscall(writer*), RET4. Writer сохранён в EDI до вызова1000eaa0(M,writer), zero→возврат0. Иначе ownerLabel=stringBase+P.targetname(+1d0), если targetname!=0, либо stringBase+P.classname(+0). ECX=writer,1011adc0(ownerLabel,"CInterDoorCoop",M,10212540,13). Возвращает полный EAX writer, не bool, преобразованный wrapper. В этом теле нет собственной обработки ошибок. Дескрипторы закреплены отдельно; отсутствие поля в этой таблице не значит отсутствия inherited ENTVARS в сохранении.

## 0x1004b770 — CInterDoorCoop_SetSequenceBounds

Выставляет границы сущности из bbox текущей studio-последовательности модели двери.

Thiscall(), RET. GetModelPtr10223070(P.edict+20c). NULL→AlertMessage1022303c(type1,"Unable to fetch model pointer!\n") и return, без SetSize. Иначе fresh P; offset = P.sequence(+12c)*0xb0 + studioHeader.seqindex(+a8). Передаёт1011a030(P,model+offset+60,model+offset+6c), то есть последовательностные bbmin/bbmax. Helper переводит P в edict и вызывает engine SetSize. Нет проверки sequence numseq, model format, отрицательного sequence или переполнения; не подменять общим bbox заголовка.

## 0x1004b7d0 — CInterDoorCoop_SelectAnimationByName

Выбирает sequence по имени, при необходимости сбрасывает frame; при неуспехе пишет исходную diagnostic строку и sequence0.

121 байт [1004b7d0,1004b849), thiscall(M,name), RET4. Сохраняет M в ESI и вызывает thiscall1000e9b0(M,name), один callee-cleaned DWORD. После lookup перечитывает V. Signed result>=0 допускается: если V.sequence12c отличается от result **или** DWORD M+fc равен0, пишет frame134 raw0 и перечитывает V; затем пишет sequence=result и вызывает1000e9e0(M) ResetSequenceInfo. Даже unchanged looping sequence получает ResetSequenceInfo; frame в таком случае сохраняется. Null model behavior и lookup naming — existing helper boundaries, не отдельная локальная проверка.

Signed result<=-1 вызывает fresh engine AlertMessage1022303c(2,format101a988c,S+current V.classname,caller name), четыре cdecl DWORD, cleanup16. Exact format `%s has no sequence named:%f\n` содержит **%f**, хотя фактический последний аргумент — pointer DWORD; эту несовместимость нельзя молча исправлять в реверсе. После callback перечитывает M.pev и пишет sequence0; frame не очищает и ResetSequenceInfo не вызывает. Caller name перечитывается из caller stack на error path; lookup/alert могут изменять память. EAX не success contract.

## 0x1004b850 — CInterDoorCoop_ScanMonstersAndRepositionAnchor

Обходит entities около найденного destination, но после фильтра монстра перемещает объект, полученный от самого destination, а не очередного кандидата.

430 байт [1004b850,1004b9fe), thiscall без args, plain RET. Через cdecl10118590(NULL,S+V.target1cc) находит только первый anchor T и сохраняет его в stack local. Handle0 заранее не блокируется. Null T завершает вызов. Далее cdecl101186b0(previous,&fresh T.pev.origin,1024.0f raw44800000), три DWORD с cleanup12, перечисляет sphere candidates E. Радиус постоянный; pointer origin берётся заново для каждой итерации. В wrapper нет distance recheck, iteration cap, exclusion self или lifetime/serial проверки.

Для каждого E сохраняет current E.pev.classname handle в EDI; handle0 пропускается. Inline exact case-sensitive сравнение строки, полученной через E.pev.edict+80, исключает `monster_spitter`101b0df0. В этом преобразовании null edict даёт вычисленный pointer0, который затем разыменовывается: это не безопасный null skip. Затем cdecl1013f5f0(cachedClassname+cachedS,`monster_`101a60d8) требует ненулевой substring match; **не обязательно prefix**. После этого fresh E.pev.edict classname exact compare исключает `monster_generic`101a60e4. String pool и edict freshness разных проверок не следует унифицировать.

Затем E.virtual+bc() должен дать полный ненулевой EAX. **Следующий virtual+78 вызывается с ECX=T, сохранённым anchor**, а не E. Его result R проверяется на null. Читается private vector R+1e4..1ec и сравнивается покомпонентно с mutable shared vector10222f34..3c. UCOMISS/LAHF/TEST AH,44h/JP считает unequal **или unordered NaN** причиной выполнить cdecl10119fe0(R,&R+1e4), cleanup8. Только все три ordered-equal компонента подавляют SetOrigin. Это не сравнение исключительно с literal нулями: shared vector может меняться.

При неизменённом anchor несколько подходящих candidates могут многократно переместить один и тот же R. Loop continuation использует E как previous, fresh T.pev.origin как центр; callback может сдвинуть дальнейшую область поиска. Candidate virtual+bc и anchor virtual+78 имеют отдельные polymorphic contracts; этот wrapper не доказывает, что returned R всегда E или безопасен. Исходный странный receiver не заменять предполагаемым исправлением.

## 0x1004ba00 — CInterDoorCoop_Spawn

Создаёт твёрдую модель двери, ставит её на пол и задаёт исходные задержки музыкальных переходов.

Thiscall(), RET. Если BYTE P.spawnflags(+1a4)&4, пишет BYTE M+100=1; иначе существующий byte не очищает. Затем virtual+30 Precache. Fresh P.solid(+10c)=3 (SOLID_SLIDEBOX); P.origin.z(+10)+=float32(1). DropToFloor10222fb0(P.edict) вызывается ДО SetModel10222f50. Собственный P.model(+b8) выбирается при ID!=0, иначе models/coop/door_coop.mdl. Далее1004b770(M) выставляет sequence bounds.

После bounds сначала загружает M+130, получает G, выполняет UCOMISS(M+130,0), читает G.time и записывает raw float bits M+128 (cooldown); branch/default store следует после этого. При unmasked FP exception UCOMISS может прервать путь до записи cooldown; функция MXCSR не устанавливает. M+130 и M+12c сравниваются с+0 через UCOMISS/LAHF mask44: только ordered zero, включая -0, заменяется float3.0(40400000); nonzero/NaN остаются. Первая проверка130, затем12c. Никаких Think/Touch callback, movetype или frame здесь не назначает. Вызовы могут менять P: точный порядок свежих чтений сохранён в ASM.

## 0x1004bad0 — CInterDoorCoopChangeLevel_Spawn

Настраивает кооперативный переход как BSP-сущность с MOVETYPE_PUSH и текущей brush-моделью.

Thiscall(), RET. virtual+30 Precache; fresh P.solid(+10c)=4, fresh P.movetype(+108)=7. SetOrigin10119fe0(M,&fresh P.origin), затем1011a030(fresh P,&P.mins(+dc),&P.maxs(+e8)), затем SetModel10222f50(fresh P.edict,stringBase+P.model). Все три cdecl cleanup объединены в ADD ESP,1c после SetModel; Ghidra потерял аргументы SetOrigin. После callback fresh P.frame(+134)=0. Нет проверки model ID, установки Think или изменения скорости. Порядок SetSize до SetModel — оригинальный.

## 0x1004bb50 — CInterDoorDisableCoop_Spawn

Делает контроллер отключения кооперативных дверей неподвижным, нетвёрдым и невидимым.

Thiscall(), RET. virtual+30 Precache, затем три свежих чтения P: solid(+10c)=0, effects(+118)=80hex (EF_NODRAW), movetype(+108)=0. Effects присваивается, не OR-ится: другие биты стираются. Base Precache здесь наследуемый; нет model, callback или trigger volume.

## 0x1004bb90 — CInterDoorCoop_BeginSequence

Подготавливает владельца двери и временную модель игрока, ограничивает управление, настраивает music state и планирует EndSequence.

691 байт [1004bb90,1004be43), thiscall без args, plain RET. M сохраняется в ESI. Загружает V.owner19c edict; если null либо owner.private7c null, пишет owner=0 в ранее загруженный V и выходит. Иначе вызывает cdecl100125e0(ownerPrivate.pev), сохраняет result P в EDI. При resultNULL выходит без очистки owner. Helper является existing CBasePlayer factory/reuse, а не dynamic_cast или IsPlayer check; unsafe allocation failure остается его контрактом.

Пишет BYTE P+1ea4=1 (известный ранний damage-rejection gate), затем SelectAnimation(M,`door_open`101b11ac). После него fresh V.angles pointer передаёт cdecl10119320 MakeVectors, cleanup4. После callback свежие G.forward(+28/+2c/+30) и V.origin дают local O = float32(origin - float32(forward*16.0f)), отдельно по компонентам. Это local snapshot; NaN/Inf не фильтруются.

Если M+10c отсутствует, вызывает10017950(`env_model`101b11b8,&O,&current V.angles,current V.edict), четыре cdecl args; сохраняет полный returned pointer в M+10c. Null creation не отменяет дальнейшие sound/player/music/scheduling действия. Для ненулевой модели (новой или прежней): SetModel10222f50(model.edict,`models/player.mdl`101a8464); затем10119fe0(current M+10c,&O). Обе группы args снимаются вместе16 байт. Затем fresh model.pev.origin.z +=36.0f, **без второго SetOrigin в этом теле**; BYTE controller140..143 последовательно устанавливаются7f, с повторными model/pev reads. В model angles копируется shared vector10222f34..3c, затем yaw54 заменяется текущим door yaw. На current model вызывается100c20c0(`door`101b11c4), thiscall один arg. Поздние field writes используют fresh M+10c, а не сохранённый pointer до engine callbacks; lifetime guard после callback нет.

При ненулевом current V.noise1ec вызывает100fc9f0(P.current pev.edict,channel0,S+noise,1.0f,0.8f,flags0,pitch100), семь cdecl DWORD. Затем100deff0(P,0) запрещает control; после него OR P.hideHUD2500 с9 и fresh P.pev.flags1a8 с80h. Существующий control helper также касается fall-freeze state; это не только установка одного bit.

Music logic использует current P.path2310, BYTE M+108, desired M+110 и fade M+12c:

| Условия | Действия |
|---|---|
| P.path==0, desired==0 | Ничего |
| P.path==0, desired!=0 | Только записать P.path=desired, **без pending/play helper** |
| P.path!=0, stopByte==0, desired==0 | Ничего |
| P.path!=0, stopByte!=0 | QueueMusicStop(fade), exact ordered fade==-1 заменяется1; затем fresh desired→P.path даже если0 |
| P.path!=0, stopByte==0, desired!=0 | QueueMusicStop(fade), exact ordered fade==-1 заменяется+0; затем fresh desired→P.path |

UCOMISS/LAHF mask44 делает подстановку только при ordered equality с-1.0f; NaN и иные значения передаются без исправления. QueueMusicStop пишет path0/loop0/stopFade/pending1; последующая запись desired поверх path означает, что downstream PostThink может интерпретировать queued state как play, а не stop. Нельзя заменить это простым независимым stop/play FIFO.

В конце вызывает1004b850(M), затем свежий virtual+8(M,3.0f), **после scheduler** пишет M.Think78=1004ad10 EndSequence. Нет rollback, owner cleanup в успешном BeginSequence, немедленного EndSequence или повторной проверки owner/player после callbacks.

## 0x1004be50 — CInterDoorCoop_UnlockForActivator

При ненулевом activator проигрывает разрешённые unlock feedback, очищает lock и locked message и ставит cooldown.

170 байт [1004be50,1004befa), thiscall(M,A), RET4. A==NULL — полный no-op. При current V.noise3+1f8!=0 вызывает100fc9f0(current V.edict,4,S+noise3,1.0f,0.8f,0,100). Затем заново читает M+11c; если ненулевой, ProFont10119810(caller-slot A,S+message,5,0). Caller slot перечитывается после sound callback, а не заранее кешируется.

После feedback независимо от их результатов пишет DWORD M+114=0 и M+118=0; unlocked message11c сохраняет. Затем fresh G.time+1.0f через ADDSS записывает M+128. Нет проверки IsPlayer, прежнего lock, disabled byte, cooldown или master. При callbacks lock ещё старый; mutation lock/lockedMessage перезаписывается поздними zeros, новый G/time используется для deadline. Результат EAX побочный, не bool.

## 0x1004bf00 — CInterDoorCoop_UseUnlockPeerOrBegin

Обрабатывает использование двери: проверяет player и cooldown, может снять lock с связанной inter_door либо показать отказ/занятость или запустить собственную sequence.

506 байт [1004bf00,1004c0fa), thiscall(M,activator,caller,useType,value), **RET16**. Saved C показывает только реально читаемый activator, остальные три DWORD игнорируются. ESI=M, EDI=original A, stack128 message buffer и cookie. Последовательность ранних gates: A!=NULL; fresh A.virtual+d0() full EAX!=0; BYTE M+100==0; COMISS(M.deadline128,G.time)/JA. Последний отказывает только при ordered deadline>time, equality и unordered NaN допускаются. Ранний отказ не ставит cooldown, но cookie проверяется всегда.

Если M+124 ненулевой, ищет10118590(NULL,S+handle). Null result либо неуспех1000aaf0(found.pev,`inter_door`101b0c84) переходят к обычной собственной ветке, сохраняя124. При exact classname match вызывает10049650(found.pev), factory/reuse CInterDoorCoop: при новом allocation устанавливается её vptr, существующие private data возвращаются без проверки типа. Ненулевой returned peer с IsLocked(peer)!=0 получает Unlock(peer,original A). Затем **при любом результате factory/lock в этой recognized-class ветке** очищает own M+124=0, переходит к общему fresh cooldown и не начинает собственную sequence в этом Use. Classname gate остаётся exact inter_door, несмотря на CInterDoorCoop factory; это не RTTI-проверка и не проверка lock текущего M. Callback mutation124 перезаписывается zero.

Обычная ветка читает current V.owner. Ненулевой owner приводит к прямому dereference owner.private→pev.netname без null-private guard. Формирует через unbounded1001f160 local128 и literal101b0c90: cp1251 «Не получитс`, пока %s пользуетс` этим» (в raw string сохранены backtick-байты вместо предполагаемых букв; authoritative bytes в JSON). Затем ProFont(original A,buffer,5,0); cleanup28 включает12 formatter+16 ProFont args. Owner не проверяется на alive/connected/IsPlayer; возможный переполненный текст не ограничивается128, cookie не заменяет bound.

При owner==NULL второй раз вызывает A.virtual+d0. Только этот повторный ненулевой result вместе с M+104!=0 и ненулевым100125e0(A.current pev) разрешает запись fresh M+104 в P.g_iDoorSound5ec. **Отказ второго IsPlayer не прекращает собственную door operation**: дальше всегда IsLocked(M). Если locked, optional fresh M+118 отправляется ProFont(A,S+handle,5,0), затем fresh V.noise2+1f4 может вызвать звук на door edict/channel4,1.0,0.8,0,100. При unlocked читает fresh A.pev.edict, пишет current M.pev.owner и вызывает BeginSequence(M).

После любой неранней ветки fresh G.time+1.0f→M+128 через ADDSS. Поэтому busy/locked/peer-unlock/failed BeginSequence тоже throttled; callback изменения deadline затираются, а время читается после действий. Перед запуском owner установлен, но раннего cooldown publication нет; reentrant callback может увидеть еще старый deadline. Нет useType semantics, master gate, rollback или lifetime/serial protection. Native order, оба IsPlayer calls, peer consumption и late cooldown следует сохранять отдельно от будущих исправлений.

## 0x1004c360 — CInterDoorDisableCoop_UseSetDisabledFromFrags

Для игрока-активатора находит первую сущность target с точным classname inter_door_coop и задаёт ей m_bDisabled: 1 при frags, равном нулю, иначе 0.

Full range `[1004c360,1004c44c)`, 236 bytes. thiscall(activator,caller,useType,value), RET16. Only activator is read from the four arguments. NULL activator returns; otherwise activator.virtual+d0 must return any nonzero full EAX. After that call reads fresh M.pev.target(+1cc); zero returns. Resolves exactly one candidate with cdecl `10118590(NULL,S+target)` and cleanup 8. NULL candidate returns. It neither enumerates all matches nor uses contextual resolver `10118500`.

Caches candidate.pev in EDI. Gets its edict at +20c, derives `(edict ? edict+80 : NULL)`, and unconditionally dereferences the resulting entvars.classname. Thus a NULL edict faults at `1004c3d2`, rather than safely rejecting the candidate. Classname is read from the edict's embedded entvars; cached candidate.pev remains the later factory argument. Fresh S is added to the classname ID. An inline case-sensitive byte comparison requires exact NUL-terminated literal `inter_door_coop` at `101b12ec`; ChangeLevel and other classnames fail, irrespective of RTTI. No external call occurs inside this comparison.

On match calls cdecl `10049650(cachedCandidateP)` and checks its returned EAX for NULL. That check does not repair the factory's unsafe allocation paths. No returned-vtable check occurs. Only then reads fresh controller M.pev.frags(+168). Native UCOMISS / LAHF / TEST AH,44 / JNP selects **argument 1 for ordered +0 or −0**, and **argument 0 for every ordered nonzero value and every NaN**. Literal comparison value is verified +0.0. Calls `1004acd0(door,argument)`; the independently audited helper writes only argument's low byte to M+100 (`m_bDisabled`), with RET4 and no normalization. Ignored helper EAX is not a success result.

M is retained across calls, but controller P/frags is read after the factory, so actual allocator callbacks can affect that final choice. Caller/useType/value, FireTargets, removal, master checks and direct controller state writes are absent. Return cleanup restores saved registers and discards all four Use arguments. The setter is an explicitly linked companion contract, not re-counted here.

## 0x1004db20 — inter_door_coop_ExportFactoryThunk

Экспорт inter_door_coop передаёт исходный аргумент фабрике CInterDoorCoop хвостовым переходом.

Full range `[1004db20,1004db25)`, 5 bytes, exact E9 JMP to `10049650`. Original export ordinal **639**. No prologue, CALL, extra initialization or local RET exists. Factory cdecl ABI, result and unsafe failure behavior carry through unchanged; expanded saved C is not additional native code.

## 0x1004db30 — inter_door_coop_changelevel_ExportFactoryThunk

Экспорт inter_door_coop_changelevel хвостовым переходом вызывает фабрику CInterDoorCoopChangeLevel.

Full range `[1004db30,1004db35)`, 5 bytes, E9 JMP to `100496b0`, original export ordinal **640**. It forwards the existing caller frame and adds no operation or argument conversion. Full factory contract applies unchanged.

## 0x1004db40 — inter_door_disable_coop_ExportFactoryThunk

Экспорт inter_door_disable_coop перенаправляет создание сущности в фабрику CInterDoorDisableCoop.

Full range `[1004db40,1004db45)`, 5 bytes, E9 JMP to `10049710`, original export ordinal **642**. No wrapper-side null validation, constructor, Spawn or stack cleanup is added; the target factory supplies the actual return.

## 0x1004db50 — inter_door_exit_coop_ExportPointEntityThunk

Экспорт inter_door_exit_coop создаёт обычный CPointEntity через уже разобранную фабрику.

Full range `[1004db50,1004db55)`, 5 bytes, E9 JMP to existing REVIEW `10047fd0`, original export ordinal **644**. This native binding is not a CInterDoorCoop factory and does not establish a separate exit class. The existing Point factory's vptr `101a249c`, RTTI and 71-slot table are pinned as supporting identity evidence; its body is not new PASS273 credit.

# Evidence and limits

См. audit-identity.md/json, audit-root.md/json, audit-callbacks.md/json, audit-endsequence.md/json и fixtures_*.md. Проверки fixtures интерпретируют ограниченный набор машинных инструкций с явно замещёнными внешними вызовами. Даже полное покрытие инструкций не доказывает runtime parity. Общий процент в PROGRESS относится к сохранённым уникальным записям, не к готовности игры.
