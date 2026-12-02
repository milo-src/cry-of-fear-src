# Doctor weapon selection: map entities → player state → boss and target routing

Статический оригинальный server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь новых полных C/native bodies; девятый ASM range — только три уже разобранные записи skill globals, без новой REVIEW. Два установленных BSP прочитаны как данные, без исполнения игры и без изменений ресурсов. Это разбор исходного поведения, не runtime parity и не готовый C++ source.

`capture.py` закрепляет hash исходного binary, full native ranges, RTTI, concrete vtable prefixes, EAT exports, четыре native ENTVARS descriptors, skill call/store links и точные records из entity lumps c_asylum1/c_attic. `verify.py` независимо проверяет PE mapping, каждый byte row, ABI anchors и оригинальные map records. Все адреса/смещения hexadecimal; значения selector и counts десятичные.

## Цепочка и различие Use/player-init

```text
cof_doctorweaponset (map iuser1)
  export100aa280 → factory1008fb00 [DCh, CCoFDoctorWeaponSet]
  Spawn1009cc90 → SetOrigin / solid0 / effects80h / v_angle=reference vector
  Use100a3ad0(any nonNULL activator) → FIRST classname player
     → player.private+5b0 = map entity.pev.iuser1 (unfiltered DWORD)

DoctorBoss Think1002d800 [Pass147]
  only if boss.selector39c==0 → first player.private5b0
  → selector1: body0/ammo8, selector2: body1/ammo6

cof_doctorweapontrigger
  export100aa290 → factory1008fb60 [DCh, CCoFDoctorWeaponTrigger]
  Use100a3b10(any nonNULL activator) → FIRST classname player
     selector1 → pev.target1cc
     selector2 → pev.message1d8
     → FireTargets(name, firstPlayer, thisTrigger, 3, 0.0)
```

RTTI: Set vptr101c77c0/COL101fe2a4/type1021e74c; Trigger vptr101c78e0/COL101fe2f4/type1021e770. Concrete slots2c — Spawn1009cc90/1009cce0; e8 — Use100a3ad0/100a3b10. Обе таблицы имеют34→1000dba0,38→10018000,3c→10017f30,40→1000df40,118→1000e1e0. Use здесь имеет RET10h с четырьмя stack DWORD; это не boss player-init118/RET4 изPass148. V+1d8 называется **message**, не netname или target2: имя закреплено original descriptor. V+74 — v_angle, не bounds/size; V+248 — iuser1, V+1cc — target.

## 0x1008fb00 — CCoFDoctorWeaponSet_ResolveOrAllocatePrivate

Cdecl(entvars* V), full EAX; выделяет DCh bytes и записывает concrete vptr101c77c0 и pev+4. Если edict.private7c уже ненулевой, возвращает его без проверки класса/повторного constructor.

При NULL V вызывает CreateEntity10222f9c, при успехе V=edict+80h; затем V.edict20c→private7c. При отсутствии private вызывает AllocEntPrivateData10223044(edict,DCh). Никакого собственного zero-fill, Spawn, записи iuser1 или player5b0 нет. CreateEntity failure приводит кNULL V dereference; allocation failure кзаписи[0+4]=V после XOR EAX,EAX. Saved C ошибочно представляет некоторые return paths через iRam00000004; точный native existing-private path возвращает EAX без такой записи.

## 0x1008fb60 — CCoFDoctorWeaponTrigger_ResolveOrAllocatePrivate

Cdecl(entvars* V), full EAX; выделяет DCh bytes, записывает vptr101c78e0 и pev+4. Существующий private возвращает без classname/RTTI проверки.

Control flow byte-identical1008fb00 за исключением конкретного vptr; размер allocation одинаковый. NULL V→CreateEntity→edict+80h, edict/private resolution и unsafe failure writes совпадают. Нет Spawn, initialization target/message или привязки player. РазмерDCh не доказывает, что все bytes сохраняются через inherited serializer.

## 0x1009cc90 — CCoFDoctorWeaponSet_SpawnHiddenPoint

Thiscall(S), plain RET; concrete Spawn2c. Сначала cdecl10119fe0(S,&S.pev.origin8), затем после callback заново читает pev и пишет V.solid10c=0 и V.effects118=80h целиком.

После этих записей fresh pev: MOVQ копирует первые8bytes runtime10222f34 в V.v_angle74, отдельный MOV копирует10222f3c вV7c. Это raw reference vector copy, не доказанное постоянное обнуление; между двумя чтениями нет callbacks. Не меняет V.angles50, movetype, iuser1, target/message, player state или Use pointer. ВызовSetOrigin нельзя заменить только присваиванием origin: передаёт объект и указатель текущего vector в существующий bridge; результат не проверяет. Own Precache/SetModel/Think здесь нет. PlainRET не задаёт boolean success.

## 0x1009cce0 — CCoFDoctorWeaponTrigger_SpawnHiddenPoint

Thiscall(T), plain RET; concrete Spawn2c. SetOrigin10119fe0(T,&T.pev.origin8), V.solid0, V.effects80h, V.v_angle74..7c получает runtime reference vector10222f34..3c.

Native order и операции совпадают с1009cc90, адрес direct CALL иной из-за placement. Это отдельное тело класса Trigger, не второй вызов Set Spawn. Нет выбора target/message по текущему player, изменения selector, проверки existing model, scheduling или очистки других entvars. Два вызова Spawn не доказывают, что global reference vector всегда равен нулю.

## 0x100a3ad0 — CCoFDoctorWeaponSet_UseWriteFirstPlayerSelector

Thiscall(S,activator*,caller*,useType,float value), RET10h. Читает только первый stack argument: NULL activator сразу завершает вызов; любой nonNULL служит gate, не выбирает целевого игрока. Остальные три arguments игнорируются, включая OFF/TOGGLE/value.

FindFirstByClassname10118460(NULL,"player"); еслиNULL — выйти. Перед100125e0(found.pev) сохраняет S.pev вESI. Полученный player private не проверяет наNULL и не вызывает predicateD0/IsAlive. После helper читает iuser1 из СОХРАНЁННОГО pev pointer, rawDWORD пишет вplayer+5b0. Нет clamp1..2, проверки здоровья/режима/авторства activator, FireTargets, reset boss39c или сохранения старого selector. Если helper меняетS.pev, значение всё равно берётся из прежнего pev; если privateNULL, запись адресована+5b0. Повторный Use с тем же activator снова делает поиск первого player.

## 0x100a3b10 — CCoFDoctorWeaponTrigger_UseRouteFirstPlayerChoice

Thiscall(T,activator*,caller*,useType,float value), RET10h; только nonNULL activator требуется на входе. Ищет первогоclassname player10118460, требуетnonNULL найденный объект, затем100125e0(found.pev) и безNULLguard читает егоDWORD+5b0 ровно один раз.

Selector1 читает свежий T.pev.target1cc; selector2 — T.pev.message1d8; любой другой selector возвращает без dispatch. Если выбранный string_t==0, тоже ничего не вызывает, даже если альтернативное поле заполнено. При nonzero cdecl10101ff0 получает пять arguments: G.stringbase+selectedName, activator=НАЙДЕННЫЙ player object, caller=THIS TRIGGER, useType=3, floatvalue0.0. ADD ESP14h после call, исходные четыре arguments очищаются RET10h. Saved C потерял три из пяти FireTargets arguments; native pushes не позволяют подставить оригинального activator/caller или исходный useType/value.

Нет изменения selector, one-shot latch, cooldown, удаления entity, forced UseOn или автоматической альтернативы наNULLtarget. Callback может повторяться, а downstream target обработчики могут менять мир: результатFireTargets не проверяется. В отличие от Set сохраняется private selector snapshot, но pev target/message читается уже после100125e0.

## 0x100aa280 — Export_cof_doctorweaponset_PrivateFactory

PE export cof_doctorweaponset ordinal436: native E9 tail jump1008fb00. Передаёт cdecl entvars pointer и full EAX factory вызывающему.

Не имеет отдельного constructor/Spawn и не меняет stack ABI. Раскрытый factory body в decompiled C не добавляет второго native execution. Привязка classname/export проверена по EAT, vptr/type — по factory иRTTI.

## 0x100aa290 — Export_cof_doctorweapontrigger_PrivateFactory

PE export cof_doctorweapontrigger ordinal437: native E9 tail jump1008fb60. Прозрачный cdecl factory entry.

Никаких дополнительных input checks, writes или Spawn. Существующий private возвращается и failure paths остаются такими же, как у целевого factory; вGhidra раскрытый body не рассматривается как отдельный allocator path.

## Установленные карты: конкретные значения без заявления о runtime

Read-only entity-lump evidence хранит hashes полного BSP и lump, offsets/raw bytes выбранных records и ordered key/value pairs. Scope — ровно два файла установленной копии. Record ordinal — zero-based индекс простого `{...}` record при извлечении; проверенные selected records состоят только из quoted pairs и whitespace. Полный map parser, все карты и engine loading этим не объявляются восстановленными.

| Карта / record | Class / targetname | Значения |
|---|---|---|
|c_asylum1 /745|set /thisisp345|iuser1=1|
|c_asylum1 /746|set /thisrevolver|iuser1=2|
|c_attic /238|set /dochasrevolver|iuser1=2|
|c_attic /239|set /dochasp345|iuser1=1|
|c_attic /240|trigger /docweaponsec|target=dochasp345; message=dochasrevolver|
|c_attic /241|trigger /whatweapon|target=spawnp345; message=spawnrevolver|
|c_attic /114|trigger /triggerdocbody|message=diedoc_bodym; target отсутствует|
|c_attic /225..228|shoot /toncedeath|models*35,*36,*37,*38; iuser1 соответственно3,4,2,1|
|c_attic /232|boss /doctorboss|target=multidscene, sequence10, TriggerCondition4, TriggerTarget=multidscene|

Таким образом, map strings дают точные исходные значения selector/box и две цели маршрутизации. Отсутствующий target вrecord114 означает, что Use branch1 не имеет явно заданного map target; его фактическое runtime значение зависит от initialization/других writers. Не утверждается, что цепь targets уже была исполнена, что map sequence равен activity, или что сохранение между картами гарантировано. В выбранных records doctor_helper нет; это не доказательство отсутствия динамического создания или использования в других пакетах.

## Уже известные skill writers и bullet consumers

Три последовательные операции из полного [skill-refresh](../server-skill-refresh/contract.md) заново связаны с Doctor consumers и сверены в limited support range100afb41..100afb70:

| Base cvar | PUSH/CALL/FSTP | Destination / consumer |
|---|---|---|
|sk_doctor_health|100afb41/46/4b|102267d0 → boss/helper Spawn|
|sk_doctor_p345|100afb51/56/5b|102267d4 → boss Think P345 damage|
|sk_doctor_revolver|100afb61/66/6b|102267d8 → boss Think revolver damage|

100fc6c0 формирует base+decimal current skill index и возвращаетfloatST0; каждый FSTP сужает отдельно вfloat32. Global index10226728 обновляется Refresh сclamp1..4, но helper читает его каждый раз. Это последовательные runtime cvar reads, не константы изbinary и не доказанные текущие значения config. Registration/engine cvar storage/refresh callers и альтернативные writers остаются отдельными задачами; эти функции уже имеют REVIEW и второй раз не засчитываются.

[Bullet traces](../server-bullet-traces/contract.md) уже связывает cof_doctorshoot.iuser1 и classifier1002d690 с hit statistics: generic final hit и seeded last-pellet marker. Эти проверки НЕ заменяют actual damage gate1002ee70/1002eb40 изPass148/146. Mapbox mapping и producer permit теперь связаны явно; ранее открытый вопрос «откуда берутся health/damage globals вообще» закрыт конкретными writers выше, а не новым повторным разборомRefresh.

## Оставшиеся границы

Один producer player5b0 установлен, но остальные alias/bulk/save writers, initial/reset значения и переход между c_asylum1/c_attic не исчерпаны. Уже ненулевой boss39c не обновляется этим Set Use: Think считываетplayer только при собственномselector0, следовательно runtime поздняя смена player5b0 сама по себе не доказывает смену оружия активного босса. Inherited Save/Restore slots длядвухpoint entities ведут вCBaseEntity; player5b0 persistence и Doctor extras — отдельная незакрытая цепь.

Нужно продолжить helper owner assignment/spawn callers, полный permit writer graph, upstream target dispatch по картам, original-resource parsing/engine integration, raw pointer lifetime/global idle counter persistence и runtime parity. Никаких новых game/source implementations или resource edits этот пакет не делает.
