# CEnvFunnel: выбор спрайта, calc_position и отправка эффекта

Статический разбор трёх новых C-файлов оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json) содержит 8 C/8 native ASM, RTTI/vtable, шесть ENTVARS descriptors, литерал спрайта и engine API slots. [capture.py](capture.py) воспроизводит свидетельства, [verify.py](verify.py) независимо проверяет PE mapping, каждый byte row, таблицы и ABI anchors. Три primary bodies прочитаны автором целиком в C/native. Отдельный аналитик, исполнение DLL и runtime эквивалентность не заявляются.

## Структура и связи

E=private CEnvFunnel, V=[E+4], G=[10223188], S=[G+98h]. Адреса и смещения hex. RTTI CEnvFunnel → CBaseDelay → CBaseEntity, mdisp=0. AllocationF0h и factory/export уже закрыты в [environment exports](../server-environment-exports/contract.md). Vtable101c1c3c связывает Spawn1009e610, Precache10099520, Use100a8d90. Private E+ec хранит runtime sprite index.

Inherited slots +34/+38/+3c указывают на CBaseDelay KeyValue101023c0, Save10102ac0, Restore10102850; собственных overrides в этих slots нет. Они уже REVIEW и не дают нового credit. Само наличие CBaseDelay не означает, что Use вызывает отложенные targets: такой вызов в его native body отсутствует.

```text
Spawn → virtual Precache → solid0, effects=EF_NODRAW
Precache → netname!=0 ? S+netname : sprites/flare6.spr → sprite index E+ec
Use(activator) → message!=0 ? calc_position(E,activator,message) : origin
  → broadcast TE_LARGEFUNNEL(center,sprite,bit1)
  → bit2 absent ? Think=SUB_Remove, schedule(0) : retain current callback/timer
```

## 0x1009e610 — CEnvFunnel_Spawn

Вызывает virtual Precache+30, затем записывает fresh pev.solid=0 и pev.effects=128. Thiscall без stack arguments, RET; effects полностью заменяется EF_NODRAW, не OR с предыдущими флагами.

Native order: virtual call1009e615; fresh V load; full DWORD solid store1009e61b; ещё один fresh V load; full DWORD effects store1009e629. Нет base Spawn, SetModel, SetSize, изменения movetype, назначения Think/Use pointers или auto-schedule. EF_NODRAW скрывает сам entity; отправка сетевого эффекта происходит позже в Use и не требует видимой brush geometry.

## 0x10099520 — CEnvFunnel_Precache

Выбирает имя спрайта из V.netname1d4, если string_t ненулевой, иначе использует sprites/flare6.spr; результат10116990 сохраняет в private E+ec. Thiscall, RET; fallback зависит только от string_t==0, не от успешности загрузки.

Для ненулевого netname передаёт S+netname даже при пустой строке или отсутствующем файле. Возврат0 также записывается в sprite index; повторной попытки с flare6 нет. Для нулевого netname native literal находится101c1d58. Netname здесь ресурс спрайта, а не calc_velocity, имя target или выражение позиции.

Support10116990 подтверждён native code: LoadFileForMe(name,NULL) → при успехе FreeFile → PrecacheModel; при отказе0. NULL/empty имена предупреждаются, brush '*' отклоняется. API slots и поведение helper также описаны в [CBubbling](../server-bubbling-lifecycle/contract.md). Нет изменения V.model, callback/timer или проверки диапазона index.

## 0x100a8d90 — CEnvFunnel_Use

Вычисляет центр эффекта, отправляет MSG_BROADCAST0/SVC_TEMPENTITY23, TE_LARGEFUNNEL100 и при отсутствии spawnflags bit2 назначает отложенное удаление. Thiscall(activator,caller,useType,value), RET10h; caller/type/value не читаются, ShouldToggle отсутствует.

V.message1d8!=0 вызывает cdecl100b8110(out,E,activator,S+message), четыре stack arguments. Ghidra здесь ошибочно показывает только out. Returned pointer EAX копируется в локальный snapshot xyz. Нулевой message просто копирует raw V.origin8/c/10. Здесь нет использования V.target, box center или view offset. [Calc_position contract](../server-calculation-resolvers/contract.md) определяет expression/entity resolution; failure выдаёт runtime reference vector, и Use всё равно продолжает. Он не отменяет эффект и не заменяет failure собственным origin.

MessageBegin(0,23,NULL,NULL), WriteByte100, WriteCoord(snapshot.x), WriteCoord(snapshot.y), WriteCoord(snapshot.z), WriteShort(full E+ec), затем WriteShort((fresh V.spawnflags&1)!=0), MessageEnd. Broadcast предназначен всем получателям, не фильтруется через PAS/PVS вокруг центра. Центр зафиксирован до MessageBegin; sprite и flags читаются позже между callbacks. В отличие от CBubbling, sprite argument здесь полный DWORD без предварительного MOVSX low16; дальнейшая ширина задаётся WriteShort engine API.

Bit1 передаётся числом0/1 в поле flags эффекта; его клиентская интерпретация этим caller не доказана. После MessageEnd заново читает V.spawnflags и проверяет bit2. Если bit2 отсутствует, E.Think78=101028e0 CBaseEntity_SUB_Remove, затем virtual+8(0.0f). Это постановка callback через scheduler, не немедленный RemoveEntity и не гарантированный синхронный вызов в тот же кадр. Если bit2 установлен, метод ничего не меняет в callback/timer: он не отменяет удаление, назначенное раньше другим вызовом.

Virtual+8=1000e1f0 вызывает virtual+4=10017110(delay,correctionMode0). Parent-aware timing описан в [scheduler](../server-queue-b/contract-parent.md); clock может быть pev.ltime или globals.time. Будущий SUB_Remove сначала вызывает10102c50 cleanup, при ordered health>0 обнуляет health и пишет warning, затем engine RemoveEntity(edict). Его существующий REVIEW не засчитывается повторно.

Нет проверки sprite0, useType, success calc_position, cooldown, вызова FireTargets/DelayThink, использования inherited delay/killtarget, собственного damage или освобождения private memory. Повторный Use до фактического удаления может снова отправить эффект и снова назначить Think. Настоящее client поведение flags и частиц остаётся отдельной границей.

## Состояние очереди

Три CEnvFunnel primary methods закрыты статическим разбором; пять support bodies повторно не засчитываются. Client temp-entity consumer и полный save/load pipeline sprite index не считаются восстановленными этими тремя методами. Исходники игры, ресурсы и запуск не менялись.

Далее CEnvSound Spawn100fe960, KeyValue100fd470, Save100fe710, Restore100fde30, Think100ff800. Перед credit сверить актуальный REVIEW. CBlood, CBubbling, CEnvSpark, CEnvFunnel и их уже описанные exports/factories исключены из новой очереди lifecycle.
