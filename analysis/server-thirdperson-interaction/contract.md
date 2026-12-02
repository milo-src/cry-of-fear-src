# Sawer → CThirdPersonInteraction: постановочная смерть и анимационные события

Статический pass153 оригинального server `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны полные C/native 11 новых функций и указанные supporting bodies. Native bytes, RTTI, descriptors, строки, экспорт и оригинальная модель закреплены в evidence. Игра не запускалась, исходные ресурсы не менялись. Код декомпилятора не считается восстановленным исходником.

Обозначения: B — CChainsawBoss, T — CThirdPersonInteraction, V=[object+4], G=[10223188]. Смещения hex; float-значения десятичные. RTTI B: vtable101aba74/COL101f9678/type1021cc10 `.?AVCChainsawBoss@@`; slot11c=10027b60. RTTI T: vtable101abcbc/COL101f96d4/type1021cc2c `.?AVCThirdPersonInteraction@@`; slots2c/30/38/3c/11c=1007dd30/1007dbe0/1007dc50/1007dc10/1007d860. Поэтому обработчик1007d860 принадлежит постановочной сцене, а не самому боссу, несмотря на используемый звук Sawer.

Native table10212f90, три descriptors по16 байт: `m_pPlayer+36c` type4 EHANDLE, `m_pMonster+374` type4 EHANDLE, `m_bSpawnChainsawBlood+368` type12; count1/flags0 у всех. Имена m_pPlayer/m_pMonster не превращают handles в raw pointers. Handle занимает edict+serial, но generic serializer size/clear для type4 имеет ранее разобранные особенности. Type12 сериализуется DWORD; локальные записи blood используют BYTE. Не сужать автоматически save storage до одного байта.

## 0x10027a20 — CThirdPersonInteraction_Factory

Получает private object или выделяет37Ch байт для CThirdPersonInteraction; устанавливает только vtable101abcbc и V pointer. Сам не назначает участников и не запускает сцену.

cdecl(V*), RET, результат EAX. При V==NULL попытка CreateEntity через10222f9c и V=edict+80 при успехе. Далее без NULL guard читается V.edict+20c. Ненулевой existing private+7c возвращается без проверки класса и без перезаписи V. Иначе AllocEntPrivateData(edict,37Ch) через10223044. При успехе два stores: vptr и object+4. Неудачный CreateEntity ведёт к NULL dereference, неудачный allocator — к записи V по адресу4 после XOR EAX,EAX. Handles/blood/inherited state здесь не обнуляются; контракт allocator отдельно. Spawn здесь не вызывается.

## 0x10027ac0 — CChainsawBoss_AttackVoice

Проигрывает один из двух голосов атаки Sawer с отдельной случайной поправкой pitch; не изменяет атаку, анимацию или HP.

ECX=B, без аргументов, RET. Сначала engine RandomLong(-5,5) через102230b0, затем pitch=result+100. После подготовки остальных sound arguments выполняется отдельный RandomLong(0,1), который индексирует pointer table10212010: `boss/sawer/sawer_attack1.wav`, `boss/sawer/sawer_attack2.wav`. Вызов100fc9f0(B.currentV.edict,channel2,name,1.0,0.8,flags0,pitch). C-псевдокод ошибочно прикрепляет заранее уложенные sound args к RandomLong: каждый RNG имеет два cdecl args. Нет самостоятельного precache, distance, alive или повторного случайного gate внутри helper. Точное распределение RNG задаётся движком.

## 0x10027b60 — CChainsawBoss_HandleAnimEvent_CreateDeathInteraction

События1,2,3 выполняют одинаковую ближнюю трассу; при попадании создают постановочную сцену и передают ей жертву и босса. Остальные события передаются базовому обработчику.

ECX=B, один event pointer, RET4. event+0 читается без NULL guard; кроме номера другие поля не читаются. Для остальных номеров100bf310(B,event), немедленный возврат без финального RNG. Для1/2/3:10087950(B,70.0,intDamage0,bits4,playerOnly0,unused0), пять DWORD stack slots, callee RET14h. Возврат — hit private pointer, не bool успешного урона. Damage0 в разобранном melee helper не вызывает TakeDamage; playerOnly0 и отсутствие отдельного IsPlayer в этом caller не гарантируют, что hit — игрок. Геометрия и MP last-hit policy закреплены в `server-monster-melee-geometry`.

При hit==NULL сначала RandomLong(-5,5)+100 для pitch; затем RandomLong(0,0) для единственного элемента10212038 `boss/sawer/chainsaw_attack.wav`. Даже вырожденный RNG call присутствует. Послать100fc9f0(current B.edict,channel1,name,1.0,0.8,0,pitch), затем общий финальный gate. При hit!=NULL вызвать10017950("third_person_interaction",&B.V.origin,&runtimeVector10222f34,B.V.edict). Все четыре аргумента cdecl; returned T==NULL пропускает конфигурацию и removal, но не финальный gate.

При T!=NULL записать T.V.model+ b8 как pointer("models/chainsawguy2.mdl") минус fresh stringBase; затем T.V.message+1d8 как pointer("action") минус заново прочитанный stringBase. Это engine string_t offsets без отдельного AllocString. Через10027a20(T.V) получить объект и10017740(&object36c,hit) назначить m_pPlayer; отдельно снова10027a20(T.V) и10017740(&object374,B) назначить m_pMonster. Factory результаты не проверяются. Затем T.virtual2c() Spawn и10119900(B) deferred removal/boss-bar cleanup. Удаляется исходный босс, не T и не hit. После removal caller всё ещё использует B в общем финальном gate; физическое освобождение helper не выполняет немедленно.

Важно:10017950 уже делает DispatchSpawn100167d0 до возврата, игнорирует его result и возвращает сохранённый private pointer. После назначения model/message/handles caller ещё раз вызывает virtual Spawn. Это две точки Spawn, не одна. Первый вызов может видеть первоначальное состояние; zero-init полей нельзя приписать factory. Нет rollback при failure или гарантии lifetime returned T. Только после второго Spawn назначенные handles доступны описанной ветви позиционирования.

Общий конец для событий1/2/3: RandomLong(0,1); ненулевой результат вызывает10027ac0(B). Это происходит при промахе, удачной сцене и failure её создания. Нельзя объединять этот RNG с выбором voice или pitch; сохраняется порядок вызовов.

## 0x1007d860 — CThirdPersonInteraction_HandleAnimEvent

Обрабатывает три события сцены:1 — смерть,2 — звук/ScreenShake/CameraZoom,3 — кровь и body; прочие передаёт CBaseMonster. Все события используют handles сцены, а не player enumeration.

ECX=T, event pointer, RET4; event+0 без NULL guard. Event3 не проверяет handles: BYTE T368=1, V.body114=DWORD1, RET4. Body — native ENTVARS field, не skin/effects. Никакого прямого spawn крови в этом event нет: её создаёт NahThink. Остальные номера кроме1/2 идут100bf310(T,event).

Event2: один первоначальный10017780(&T36c); false→возврат. Этот helper проверяет только ненулевой edict и совпадение serial через10017ba0; не alive/free/private. При успехе100fc9f0(T.currentV.edict,channel4,"boss/sawer/chainsawed_player.wav",1.0,0.8,0,100). Затем заново100177a0(&T36c) и ScreenShake10119de0(&target.V.origin,5.0,10.0,2.0,10.0). ABI shake: origin,amplitude,frequency,duration,radius. Это запрос всем подходящим клиентам на земле в strict radius10, а не безусловный эффект только для жертвы. После него ещё одно разрешение handle для MessageBegin(MSG_ONE1,id[102265cc]=CameraZoom,originNULL,target.edict), WriteCoord70.0, WriteByte0, WriteByte0, MessageEnd. Затем ещё одно разрешение и raw float75.0→target.V.vuser2.x274. Отправлено70, сохранено75: не выравнивать эти значения. Нет повторных NULL/private guards между callbacks; stale/заменённый handle может изменить target или привести к dereference NULL. Реальный клиентский zoom отдельно.

Event1: initial10017780(&T36c), false→выход без выключения blood. При успехе fresh handle→private→100125e0(V), без IsPlayer/NULL guard, BYTE returnedPlayer+1f29=1. Поле оставлено по offset: собственное имя save descriptor в этом наборе не найдено. Далее четыре независимых read/OR/write для m_iDeathBits5b4 с masks1,2,4,20h в этом порядке. Перед чтением И перед записью каждого значения заново100177a0 и100125e0; значение после OR хранится в ESI. При неизменных объектах итог OR27h, но нельзя сжимать в один atomic OR или считать одним snapshot: intervening calls могут менять target/поле, а write использует ранее считанное значение. Старые биты обычно сохраняются, но concurrent/reentrant изменения между read/write могут теряться.

После масок fresh100177a0→V.health164=rawDWORD0, затем снова handle→player factory и `P.virtual6c(T.currentV,1)` с ECX=P. Attacker — entvars сцены, не собственные entvars жертвы и не исходного босса; это отличается от cof_killplayer. Кilled вызывается напрямую, без TakeDamage, health/alive guard и damage resistance. Затем свежий BYTE T368: если nonzero, ещё раз разрешить handle, ScreenShake(&target.origin,5.0,10.0,0.1,10.0) и BYTE T368=0 после callback. Если blood уже0, второго shake нет. Body1 не сбрасывается, T не удаляется, handles/hidden flags не восстанавливаются. Смерть или shake могут поменять lifetime; собственного защитного handle для T нет.

## 0x1007db20 — CThirdPersonInteraction_NahThink

Продвигает стандартный monster think, затем при blood latch запрашивает два кровяных эффекта из attachments модели и планирует следующий think через0.1.

ECX=T, без stack args, RET; decorated export `?NahThink@CThirdPersonInteraction@@QAEXXZ`, ordinal211. Сначала100c0430(T), который может dispatch анимационные events и менять T368. Только после его возврата один раз проверяется BYTE T368. При nonzero1000e7c0(T,1,&position,&angles), затем10117770(&position,&runtimeVector10222f34,247,80,T.currentV.velocity by value XYZ). Далее attachment2 и второй такой же вызов с заново прочитанной velocity. Angles output не используется. Blood helper имеет собственные gates и не обещает ровно80 частиц; его direction/count параметры не используются в уже разобранной ветви. Нет повторной проверки T368 между двумя запросами.

На любом обычном пути fresh T.virtual8(float0.1). Это scheduling request, не постоянная гарантия10 FPS и не синхронное исполнение. Сам NahThink не пишет think pointer, не выключает blood и не завершает сцену по sequence-finished. Нет actor-handle проверки перед inherited think/attachment calls. Support1000e7c0 — engine GetAttachment wrapper с RET0ch, не GetBonePosition.

## 0x1007dbe0 — CThirdPersonInteraction_Precache

При ненулевом model string_t вызывает общий model-precache helper10116990; своего списка звуков и fallback модели нет.

ECX=T, noargs RET. Один snapshot V.model+b8;0→выход. Иначе взять fresh stringBase и передать stringBase+model в cdecl10116990, снять4 stack bytes. Собственный `chainsawed_player.wav` здесь явно не precache-ится; возможный model/helper/другой precache — отдельная цепь. Нет самостоятельной проверки допустимости пути и результата.

## 0x1007dc10 — CThirdPersonInteraction_Restore

После успешного CBaseMonster_Restore читает три собственных именованных поля сцены, возвращая результат reader. Не повторяет Spawn и не восстанавливает видимость участников вручную.

ECX=T, stack reader*, RET4, полный EAX.100c19a0(T,reader)==0→ранний0. Иначе ECX=reader,10117010("CThirdPersonInteraction",T,10212f90,3). EAX этого вызова возвращается без нормализации, cleanup или rollback. Базовый Restore уже может сбросить route/schedule до своей ошибки. Общий reader token/field decoding, type4 relocation и type12 DWORD описаны в server-serializer; не заявлять атомарную загрузку всей сцены. Нет собственного восстановления callback или повторного запуска анимации в этом теле.

## 0x1007dc50 — CThirdPersonInteraction_Save

После успешного CBaseMonster_Save пишет три собственных поля сцены с диагностическим именем targetname либо classname.

ECX=T, stack writer*, RET4, полный EAX.100c1ec0(T,writer)==0→ранний0. Иначе fresh V/G: diagnosticOwner=stringBase+V.targetname1d0 при ненулевом ID, иначе stringBase+V.classname0. Затем ECX=writer,1011adc0(owner,"CThirdPersonInteraction",T,10212f90,3); результат возвращается. Owner не дополнительное save field. Общий writer возвращает1 на обычном пути даже после некоторых ошибок, поэтому это не проверка целостности сохранения. m_pPlayer/m_pMonster сохраняются как type4 handles; blood type12 читает DWORD несмотря на локальные BYTE stores.

## 0x1007dcb0 — CThirdPersonInteraction_SetSequenceByName

Выбирает анимацию по имени; сбрасывает frame при смене sequence или при нелупящейся текущей анимации, затем вызывает ResetSequenceInfo. При неизвестном имени пишет diagnostic и ставит sequence0.

ECX=T, stack name*, RET4.1000e9b0(T,name) возвращает signed index. Только result>=0 идёт success; index0 разрешён. Если current V.sequence12c!=result ИЛИ DWORD T.fc(m_fSequenceLoops)==0, V.frame134=raw0. Иначе frame сохраняется. Затем fresh V.sequence=result и1000e9e0(T). ResetSequenceInfo имеет свой контракт, не исполняет все event callbacks немедленно.

При result<=-1 engine AlertMessage через1022303c получает level2, literal `%s has no sequence named:%f\n`, stringBase+classname, исходный name pointer. В native именно `%f`, а передан pointer, не double: не исправлять диагностическую ошибку в описании оригинала и не гарантировать корректный текст/varargs behaviour. После callback fresh V.sequence=0. В этом failure branch нет frame reset и ResetSequenceInfo, прежние animation metadata могут остаться. EAX не bool status.

## 0x1007dd30 — CThirdPersonInteraction_Spawn

Настраивает модель сцены, скрывает её участников, располагает сцену между ними, при player target включает third-person и снимает предметы; выбирает message-анимацию и назначает NahThink.

ECX=T, noargs RET. Сначала fresh virtual30 Precache. При fresh V.model!=0 engine SetModel(T.edict,stringBase+model). Для m_pPlayer отдельно10017780 и при true100177a0→V.effects OR80h; затем такой же отдельный блок для m_pMonster. Даже если присутствует только один actor, его скрытие сохраняется. Нет rollback при отсутствии второго handle, и valid handle не гарантирует private!=NULL.

Позиционирование требует fresh проверки m_pPlayer и затем m_pMonster. При успехе cached player V=P0, monster V=M0, сохранить их originXYZ; затем ещё раз разрешить player для fresh V=P1. Вычислить по компонентам float32 `P1.origin + 0.5*(M0.origin-P0.origin)` (SUBSS, MULSS, ADDSS). При неизменных actors это midpoint; при callbacks не обязательно.10119fe0(T,&result), затем fresh T.V.origin.z +=1.0f и engine DropToFloor(T.edict) через10222fb0; return проигнорирован. После него снова monster handle, скопировать anglesXYZ в T.V; свежему yaw прибавить180.0f, если ordered yaw>360 вычесть360 один раз, затем если ordered yaw<0 прибавить360 один раз. Не полноценный modulo:360 остаётся360; очень большие величины нормализуются лишь на один оборот; NaN при masked COMISS exceptions не проходит обе ветви, unmasked exception может прервать путь.

Потом fresh player handle→private.virtuald0(). Только nonzero включает player-specific ветвь: снова handle→100125e0(V)→100f68a0(P), отправляющий ThirdPerson и пишущий view state; снова handle→V.flags OR80h; снова handle→V.flags OR1000h; снова handle→100125e0(V)→100f0ba0(P,0) RemoveAllItemsAndClearAmmoHud. Второй helper действительно снимает предметы/боезапас; это не только запрет управления. Аргумент0 сохраняет старший suit bit в weapons field по его отдельному контракту. Внешние callbacks и повторные resolutions не заменять одним pointer snapshot. Player predicate отсутствует в позднем event1, хотя есть в этой ветви Spawn.

Независимо от отсутствующих handles после этих блоков: если fresh V.message1d8!=0,1007dcb0(T,stringBase+message). Затем fresh T.virtual8(float0.1), и только ПОСЛЕ scheduler записать T.think+78=1007db20. Не менять порядок этих операций. Нет явного MonsterInit, установки solid/movetype/health/takedamage, zero-init blood/handles, восстановления hidden actors или конца сцены в данном Spawn. Первоначальное состояние и external cleanup остаются отдельно.

## 0x1007dfe0 — Export_third_person_interaction

PE export `third_person_interaction`, ordinal758, состоит из JMP10027a20 и сохраняет cdecl factory ABI. Сам не является Spawn или событием смерти.

Native длина5 байт; saved C разворачивает factory и потому не даёт отдельного второго алгоритма создания. Привязка класса подтверждена экспортом, RTTI, vtable и реальным caller10027b60. Обычный engine CreateNamedEntity/DispatchSpawn остаётся внешним участником lifecycle.

## Оригинальная модель и последовательность событий

`models/chainsawguy2.mdl`: закреплены полный hash/размер, header IDST/version10 и оба sequence descriptors. В модели3 attachments. `action` index0:30 FPS,71 frames,flags0. Native event records в файле хранятся в порядке `(frame60,event1,type0,options"1")`, `(frame8,event2,type0,options"1")`, `(frame26,event3,type0,options"1")`. Этот порядок записей сохранён; его нельзя выдавать за временной порядок исполнения. По номерам кадров обычное движение вперёд предусматривает звук/zoom на8, blood/body на26 и смерть на60, но конкретные пересечения интервалов и skipped/looped events определяются studio dispatch и runtime.

`action_idle` index1:30 FPS,71 frames,flags0,events0. В разобранных телах нет автоматического перехода на action_idle. Названия/frames из исходного mdl, не созданные реконструкцией. Полная bone animation, skin/body geometry и вид камеры этим чтением не восстановлены.

## Что остаётся проверить

- Условия выбора boss attack/activity, precache пути всех звуков и вход в сам10027b60; этот пакет закрывает handler, а не весь AI Sawer.
- Initial allocator state, повторный Spawn в конкретном engine, invalid/private-null handle случаи, cleanup сцены и восстановление видимости/камеры после смерти/загрузки.
- Client ThirdPerson/CameraZoom/FallOver, полная обычная death-think machine и другие death-bit writers (включая1007b970).
- Runtime parity и восстановление компилируемых исходников. Старые contracts остаются историческими; текущие связи/очередь обновляются в центральном справочнике.
