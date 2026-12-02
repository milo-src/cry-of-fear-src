# Derived ammunition: nine complete factory and pickup chains

Pass193. Static original hl.dll only; SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. 44 new primary entries plus already-reviewed Glock AddAmmo as support:45 C/45 full native ranges. No game execution, resources, port, builds or commits. Each entry is anchored to native bytes, RTTI/vtable and export where applicable. These are behavioural contracts, not recovered compilable original sources. Hex addresses/offsets; decimal quantities.

A=this ammo object, V=[A+4], O=recipient; rules=DWORD10222ee4. Slots2c Spawn,30 Precache,11c AddAmmo; all nine tables retain base Save38→1011ed20,Restore3c→1011e720,ObjectCaps40→1003fc60. Exact matrix is in groups.json/evidence.json. Factory/export are separate saved functions; the export consists of one E9 jump even where Ghidra expands the complete factory into its C output.

Read together: [base pickup and disposition](../server-ammo-lifecycle/contract.md), [Glock/reference GiveAmmo](../server-weaponbox-persistence/contract.md), [player reserve and HUD](../server-player-inventory/contract.md), [rules](../server-rules-bootstrap/contract.md). These historical contracts remain unchanged; their earlier open questions are superseded here only for the nine derived chains.

| Entity | Ammo name (CP1251 bytes preserved) | Requested | maxCarry: rules NULL/virtual20=0 | maxCarry: virtual20!=0 |
|---|---|---:|---:|---:|
| ammo_flashlightbattery | flashlight | 100 | 200 | 200 |
| ammo_g43 | g43 | 10 | 40 | 30 |
| ammo_glock | glock | 15 | 150 | 45 |
| ammo_m16 | m16 | 20 | 200 | 60 |
| ammo_p345 | p345 | 8 | 80 | 24 |
| ammo_revolver | револьвера | 5 | 50 | 15 |
| ammo_rifle | rifle | 5 | 50 | 15 |
| ammo_shells | дробовика | 9* | 50 | 27 |
| ammo_tmp | tmp | 30 | 300 | 90 |

Battery does not query rules at all. The other seven ordinary ammo types query rules.virtual20 once; NULL falls back to the zero-result column. Pinned SP target100fc430 returns0 and MP100c90b0 returns1, but arbitrary rules overrides are defined by the callback result. These are request-specific maxCarry values, not magazine capacities. Shells (*) have three branches: raw V.message!=0 → that signed DWORD and max50 without querying rules; otherwise nonzero rules20 → freshly read V.iuser1,max27; otherwise9,max50. Spawn unconditionally sets iuser1=9 after common Spawn, but other writers can change it later. No local clamp, parsing or decrement.

All AddAmmo methods call O.virtual94(requested,name,maxCarry,0); thiscall ECX=O, four DWORDs. Player implementation100e04d0 interprets fourth low byte as suppressPickupText. Their return contract is EAX1 iff result!=-1, EAX0 only for exact -1, with RET4. Consequently zero or a valid index with no actual increment is not a local failure; admission rules and player capacity logic determine reachability. Success emits100fc9f0(A.V.edict,3,"weapons/item_get.wav",1.0f,0.8f,0,100); failure emits no sound. They do not remove A, clear callbacks, change remaining quantity, validate O or recheck lifetime. This common sound/return tail is machine-checked in every body.

Base Spawn1011f7d0 sets movetype6,solid1,bounds(-4,-4,0)..(4,4,8),SetOrigin,renderfx99,Use10017ab0,caps; Touch1011c5e0 only if iuser4==1. Common DefaultTouch performs the player/use gates, calls A.virtual11c with original O, and owns subsequent disposition. Success normally disables Touch/Use and schedules SUB_Remove in0.1; only rulesb0==3 calls Respawn, while pinned SP/MP both return4. Failure can also dispose the item under separate global cleanup flags. AddAmmo success alone is not proof of actual ammo increment, immediate removal or respawn.

The original name pointer matters beyond spelling: Player GiveAmmo special HUD/text branches compare pointer equality. Here battery101a8cb0 suppresses the pickup text, and shell101b91e0/revolver101b72d8 select their localized templates. Raw bytes for names are retained; replacing them with translated English strings or newly allocated equal strings would not preserve every branch. General lookup and subsequent WpnInfo comparisons have their own case rules in the player contract.

## 0x1003f590 — CFlashlightAmmo_FactoryReuseOrAllocate

Создаёт private object CFlashlightAmmo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_flashlightbattery@100402b0; на новом объекте пишет vptr101af538, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x1003fcc0 — CFlashlightAmmo_PrecacheModelAndPickupSound

Вызывает10116990("models/weapons/flashlight/flashlight_battery.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101af538+30 связывает метод с CFlashlightAmmo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x10040010 — CFlashlightAmmo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/weapons/flashlight/flashlight_battery.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101af538+2c→10040010.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x1003f600 — CFlashlightAmmo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101a8cb0="flashlight", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101af538.

Без обращения к rules передаёт requested100,maxCarry200. Это ammo reserve типа flashlight, не прямое переключение света и не запись свойства оружия/заряда в pickup. Player GiveAmmo через данный точный pointer подавляет pickup text, хотя fourth argument0 разрешает обычную обработку HUD.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x100402b0 — ammo_flashlightbattery_ExportTailFactory

PE export ammo_flashlightbattery,ordinal379; весь native body — один E9 JMP1003f590. Передаёт исходный cdecl entvars argument в CFlashlightAmmo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract1003f590; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x100433f0 — CG43Ammo_FactoryReuseOrAllocate

Создаёт private object CG43Ammo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_g43@10045560; на новом объекте пишет vptr101b03d0, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x10044670 — CG43Ammo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/ammo_g43.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101b03d0+30 связывает метод с CG43Ammo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x10045060 — CG43Ammo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/ammo_g43.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101b03d0+2c→10045060.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x10043450 — CG43Ammo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101b0394="g43", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101b03d0.

Проверяет rules10222ee4: NULL сразу выбирает maxCarry40; иначе rules.virtual20() с полным EAX0 выбирает40, любой nonzero выбирает30. Requested всегда10. Нет чтения quantity из A.V/message/iuser1; специальная политика дробовика сюда не переносится.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x10045560 — ammo_g43_ExportTailFactory

PE export ammo_g43,ordinal380; весь native body — один E9 JMP100433f0. Передаёт исходный cdecl entvars argument в CG43Ammo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract100433f0; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x100455e0 — CGlockAmmo_FactoryReuseOrAllocate

Создаёт private object CGlockAmmo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_glock@10047e80; на новом объекте пишет vptr101b08d8, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x10046da0 — CGlockAmmo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/clip.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101b08d8+30 связывает метод с CGlockAmmo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x100478b0 — CGlockAmmo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/clip.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101b08d8+2c→100478b0.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x10047e80 — ammo_glock_ExportTailFactory

PE export ammo_glock,ordinal381; весь native body — один E9 JMP100455e0. Передаёт исходный cdecl entvars argument в CGlockAmmo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract100455e0; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x10050b40 — CM16Ammo_FactoryReuseOrAllocate

Создаёт private object CM16Ammo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_m16@10052e00; на новом объекте пишет vptr101b2588, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x10051d30 — CM16Ammo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/ammo_m16.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101b2588+30 связывает метод с CM16Ammo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x10052910 — CM16Ammo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/ammo_m16.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101b2588+2c→10052910.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x10050ba0 — CM16Ammo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101b256c="m16", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101b2588.

Проверяет rules10222ee4: NULL сразу выбирает maxCarry200; иначе rules.virtual20() с полным EAX0 выбирает200, любой nonzero выбирает60. Requested всегда20. Нет чтения quantity из A.V/message/iuser1; специальная политика дробовика сюда не переносится.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x10052e00 — ammo_m16_ExportTailFactory

PE export ammo_m16,ordinal382; весь native body — один E9 JMP10050b40. Передаёт исходный cdecl entvars argument в CM16Ammo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract10050b40; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x1005d8b0 — CP345Ammo_FactoryReuseOrAllocate

Создаёт private object CP345Ammo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_p345@1005fb30; на новом объекте пишет vptr101b5754, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x1005ec70 — CP345Ammo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/p345_clip.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101b5754+30 связывает метод с CP345Ammo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x1005f630 — CP345Ammo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/p345_clip.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101b5754+2c→1005f630.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x1005d910 — CP345Ammo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101adf40="p345", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101b5754.

Проверяет rules10222ee4: NULL сразу выбирает maxCarry80; иначе rules.virtual20() с полным EAX0 выбирает80, любой nonzero выбирает24. Requested всегда8. Нет чтения quantity из A.V/message/iuser1; специальная политика дробовика сюда не переносится.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x1005fb30 — ammo_p345_ExportTailFactory

PE export ammo_p345,ordinal384; весь native body — один E9 JMP1005d8b0. Передаёт исходный cdecl entvars argument в CP345Ammo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract1005d8b0; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x10063ae0 — CRevolverAmmo_FactoryReuseOrAllocate

Создаёт private object CRevolverAmmo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_revolver@10065d90; на новом объекте пишет vptr101b732c, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x10064c40 — CRevolverAmmo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/ammo_revolver.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101b732c+30 связывает метод с CRevolverAmmo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x100658e0 — CRevolverAmmo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/ammo_revolver.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101b732c+2c→100658e0.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x10063b40 — CRevolverAmmo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101b72d8="револьвера", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101b732c.

Проверяет rules10222ee4: NULL сразу выбирает maxCarry50; иначе rules.virtual20() с полным EAX0 выбирает50, любой nonzero выбирает15. Requested всегда5. Нет чтения quantity из A.V/message/iuser1; специальная политика дробовика сюда не переносится.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x10065d90 — ammo_revolver_ExportTailFactory

PE export ammo_revolver,ordinal385; весь native body — один E9 JMP10063ae0. Передаёт исходный cdecl entvars argument в CRevolverAmmo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract10063ae0; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x10065e10 — CRifleAmmo_FactoryReuseOrAllocate

Создаёт private object CRifleAmmo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_rifle@100685b0; на новом объекте пишет vptr101b7880, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x10067240 — CRifleAmmo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/ammo_rifle.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101b7880+30 связывает метод с CRifleAmmo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x10067f70 — CRifleAmmo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/ammo_rifle.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101b7880+2c→10067f70.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x10065e70 — CRifleAmmo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101b77fc="rifle", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101b7880.

Проверяет rules10222ee4: NULL сразу выбирает maxCarry50; иначе rules.virtual20() с полным EAX0 выбирает50, любой nonzero выбирает15. Requested всегда5. Нет чтения quantity из A.V/message/iuser1; специальная политика дробовика сюда не переносится.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x100685b0 — ammo_rifle_ExportTailFactory

PE export ammo_rifle,ordinal386; весь native body — один E9 JMP10065e10. Передаёт исходный cdecl entvars argument в CRifleAmmo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract10065e10; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x1006ca60 — CShotgunAmmo_FactoryReuseOrAllocate

Создаёт private object CShotgunAmmo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_shells@1006ed00; на новом объекте пишет vptr101b92ac, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x1006df00 — CShotgunAmmo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/ammo_shotshells.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101b92ac+30 связывает метод с CShotgunAmmo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x1006e830 — CShotgunAmmo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/ammo_shotshells.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101b92ac+2c→1006e830.

Отличие CShotgunAmmo: используется CALL1011f7d0, затем свежий V=[A+4] и INTEGER V.iuser1+248=9,plain RET. Запись после parent/engine callbacks общего Spawn безусловна; она заменяет прежний iuser1, но не меняет V.message+1d8. Это источник начального количества для nonzero-rules ветки AddAmmo, не универсальная константа для каждого будущего подбора.

## 0x1006cac0 — CShotgunAmmo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101b91e0="дробовика", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101b92ac.

Первым snapshot читает DWORD V.message+1d8 в EDX. При любом nonzero, включая отрицательное, не вызывает rules и передаёт этот DWORD как integer requested,maxCarry50. Это не atof/atoi, не разыменование stringbase+message и не битовая конверсия float. Native ENTVARS descriptor называет поле message,type1 STRING; эта функция переиспользует его raw32 как количество. Producer и корректность message при сохранении/загрузке остаются отдельным вопросом.

Если исходный message==0, смотрит rules: NULL либо virtual20()==0 →requested9,maxCarry50. Ненулевой callback →заново получает A.V,берёт iuser1+248 как requested,maxCarry27. Callback не приводит к повторной проверке message; свежий iuser1 может отличаться от9. Neither requested nor maxCarry is locally clamped; исходные message/iuser1 не уменьшаются при успехе или отказе.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x1006ed00 — ammo_shells_ExportTailFactory

PE export ammo_shells,ordinal387; весь native body — один E9 JMP1006ca60. Передаёт исходный cdecl entvars argument в CShotgunAmmo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract1006ca60; native size5 и целевой относительный displacement проверены по оригинальному PE.

## 0x1007dff0 — CTMPAmmo_FactoryReuseOrAllocate

Создаёт private object CTMPAmmo размером0xe0 по entvars argument V; cdecl(V), plain RET. Связан с export ammo_tmp@100801a0; на новом объекте пишет vptr101bcec4, затем A+4=V. Spawn/Precache здесь не вызываются.

При V==NULL вызывает engine CreateEntity10222f9c; только при nonNULL edict получает V=edict+80h. Затем без дополнительного guard читает D=V.pContainingEntity+20c. При D!=NULL и D.private7c!=NULL сразу возвращает существующий pointer в EAX, не меняя vptr/pev/остальные поля и не проверяя RTTI. Иначе вызывает AllocEntPrivateData10223044(D,0xe0); при успехе инициализирует ровно vptr/pev, EAX остаётся новым A. Zero-fill прочих полей — не локальный код этой функции.

При отказе CreateEntity V остаётсяNULL и далее читается address20c. При отказе AllocEntPrivateData явный XOR EAX,EAX затем MOV [EAX+4],ESI пытается писать address4. Это native ветви без безопасного выхода, не обработка ошибки. Ghidra iRam00000004 не является глобальной записью на обычной ветке существующего private pointer: native JNE сразу идёт в epilogue.

## 0x1007f050 — CTMPAmmo_PrecacheModelAndPickupSound

Вызывает10116990("models/ammo/ammo_tmp.mdl"), затем10116a30("weapons/item_get.wav"); один argument на каждый cdecl helper, общий ADD ESP,8,plain RET. Vtable101bcec4+30 связывает метод с CTMPAmmo.

Порядок model→sound фиксирован; не вызывает SetModel, не пишет ammo count и не проверяет результаты helpers. ECX не используется. Это регистрация через существующие resource helpers, а не доказательство успешного чтения ресурса или runtime аудио.

## 0x1007fbe0 — CTMPAmmo_SpawnModelAndBasePickup

Thiscall ECX=A, no arguments. Сначала A.virtual30(), затем по свежему A.V.edict engine SetModel10222f50(edicт,"models/ammo/ammo_tmp.mdl"). После cdecl cleanup восстанавливает ECX=A и передаёт управление общему CBasePlayerAmmo Spawn1011f7d0. Vtable101bcec4+2c→1007fbe0.

После восстановления ESI выполняется E9 tail JMP1011f7d0, своего epilogue после base Spawn нет. Отдельного количества, Think/deadline, DropToFloor или добавления в player inventory этот derived body не задаёт. Не выводить из tail jump Ghidra-аннотации о nonreturn; возврат выполняет общий helper.

## 0x1007e0b0 — CTMPAmmo_AddAmmoExactNativePolicy

Thiscall(A,O),RET4; вызывает O.virtual94 с точным pointer101bce94="tmp", fourth argument0, затем преобразует только -1 в отказ. Это AddAmmo slot11c vtable101bcec4.

Проверяет rules10222ee4: NULL сразу выбирает maxCarry300; иначе rules.virtual20() с полным EAX0 выбирает300, любой nonzero выбирает90. Requested всегда30. Нет чтения quantity из A.V/message/iuser1; специальная политика дробовика сюда не переносится.

После virtual94 сравнивает полный EAX сFFFFFFFF. Exact -1→EAX0 без звука. Иначе перечитывает A.V.edict, вызывает100fc9f0 с channel3,weapons/item_get.wav,volume1,attenuation0.8,flags0,pitch100 и возвращаетEAX1. Звук относится к ammo entity, а не O; result0 и прочие отрицательные значения от override проходят эту локальную проверку. Нет проверки реальной прибавки, локального удаления, очистки callbacks, respawn, IsAlive/IsPlayer/NULL guards; внешний DefaultTouch и player GiveAmmo описаны выше и в связанных контрактах.

## 0x100801a0 — ammo_tmp_ExportTailFactory

PE export ammo_tmp,ordinal388; весь native body — один E9 JMP1007dff0. Передаёт исходный cdecl entvars argument в CTMPAmmo factory, не создавая дополнительного stack frame или второго объекта.

Раскрытый Ghidra C повторяет тело фабрики, но это не второй независимый allocator или Spawn. Для восстановления ABI использовать отдельный export entry и factory contract1007dff0; native size5 и целевой относительный displacement проверены по оригинальному PE.

# Очередь после Pass193

Закрыты 44 прежних pending записи девяти derived ammo цепочек. Glock AddAmmo10045640 остаётся прежней REVIEW и использован только как проверенный support; ни он, ни base ammo lifecycle повторно не засчитаны. Next: неразобранные weapon/monster classes, remaining ammo exports вне этой девятки (при наличии в corpus), event/spread producers. Для shell quantity отдельно найти всех writers V.message/iuser1 и проверить save/restore/string_t interactions; статический consumer не доказывает intended map semantics. Runtime parity, реальные assets/audio/HUD delivery остаются непроверенными.
