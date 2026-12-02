# Standalone flare delayed actions — Pass139

Static original server analysis, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full retained REA/Ghidra C and contiguous native bodies for three primary exports; independent PE verification and pinned prior helper contracts. No target execution or second analyst claim. W=CFlare, P=W160, V=W.pev at+4, G through10223188; offsets hexadecimal. These are standalone methods, not CDualWeapon wrappers.

## 0x1003dd10 — CFlare_Ignite

Устанавливает срок горения одиночного фальшфейера, включает звуки и четыре эффекта viewmodel; состояние игрока обновляется с учётом BYTE W1f9.

Export ?Ignite@CFlare@@QAEXXZ ordinal145, thiscall ECX=W, no stack args. V.radsuit_finished208=float32(skill10226730 + G.time) через ADDSS, затем V.iuser1248=1. Producer skill global sk_flare_burn_time разобран в server-dual-flare-ignite; это не константа длительности. EmitSound100fc9f0(P.edict,channel0,"weapons/flare/flare_ignite.wav",1,.8,flags0,pitch100); затем свежий P.edict, channel1,"weapons/flare/flare_burn.wav",.3,.8,0,100. Float arguments передаются как32-bit values. После звуков W1fc=f32(double(fresh now)+6.9). BYTE W1f9 сравнивается перед вычислением deadline, flags сравнения сохраняются до JNE; если byte==0, P5d0|=0x10, иначе бит не меняется. Никаких owner/state/ammo guards здесь нет; P разыменовывается без NULL check.

Четыре отдельные Particle packets: MessageBegin(dest1,id=DWORD10226490,origin0,P.edict), SHORT IndexOfEdict(W.pev.edict), STRING effect, BYTE1, STRING "models/weapons/flare/v_flare.mdl", SHORT attachment, MessageEnd. Effect order signal.aur, blacksmoke.aur, flare_sparks.aur, flare_glow.aur (все prefix aurora/); attachments0,0,0,2. P/W.pev перечитываются перед каждым пакетом. Model string жёстко задан и не читает W16c override, в отличие от CDualWeapon::FlareDoIgnite. Последний MessageEnd — tail JMP [10223004] в1003df62, не unrecovered jumptable. W78, nextthink, ammo, weapon/player deadlines и body/renderfx этим callback не очищаются/не назначаются. Вновь вызывать Ignite без внешней защиты означает повтор этих stores/sounds/packets; идемпотентность или cancellation здесь не доказаны.

## 0x1003f110 — CFlare_ThrowRemove

После броска убирает эффекты оружия и выбирает между возвратом следующего фальшфейера и удалением опустевшего предмета из инвентаря.

Export ?ThrowRemove@CFlare@@QAEXXZ ordinal329, thiscall ECX=W, no stack args, plain RET. Сначала KillWpnPart(dest8,id10226660,origin0,P.edict), BYTE0, MessageEnd; затем V.iuser1=0 и signed compare P.ammo[W1dc] по базе2540 с1. Начальные dereferences P не защищены. Списание уже выполнено командой throwflare, здесь нет DEC/изменения ammo, Create world entity или velocity. State0 устанавливается ДО любых запросов смены оружия.

Если ammo>=1: при BYTE W1fa!=0 сразу выход после вышеуказанных effect/state operations. При W1fa==0 сначала W78=Redeploy1003eb10, потом virtual8(float .5); после scheduler свежий now+double1.5 сужается доfloat и один результат записывается P308, W1d8, W1d0, W1cc. Это отличается от dual ThrowRemove, не меняющего primary1cc. Ни здесь, ни ниже tertiary1d4 не записывается. Callback pointer устанавливается ДО schedule, тогда как launcher Holster/PrimaryAttack выполняет обратный порядок.

Если signed ammo<1: nonNULL P.lastItem2534 → RequestLast100f1c20(P,1) без проверки classname и без dual replacement logic. Иначе HasWeapon100e2380(P,"weapon_mobile"): true → RequestByName100f1a50(P,"weapon_mobile"); false → predicate100e2530(P), и только true вызывает fallback100f1df0(P). Predicate по прежнему контракту проверяет лишь шесть inventory heads, исключая ID17; весь инвентарь рекурсивно не обходит. Возвраты request helpers игнорируются. Эта последовательность предшествует очистке slots/weapon bits/list; P загружается заново после selection callbacks.

Если свежий P ненулевой: сравнить три NUL-terminated quickslot строки P204c/P20cc/P214c с classname W.pev.classname + G.stringBase, case-sensitive побайтово. При совпадении сначала обнулить только первый BYTE строки, затем QSlotClear(dest1,id10226634,origin0,P.edict), BYTE slot1/2/3, BYTE0, End, затем DWORD P3dc/3e0/3e4=0. После совпадений P и classname перечитываются; при несовпадениях сохраняются предыдущие значения. Между первым и вторым сравнением G обновляется после успешной очистки первого; перед третьим G загружается безусловно. Строковые buffers целиком не затираются.

После slots: убрать бит W168&31 из P.pev.weapons16c посредством register BTR; вызвать GUI-remove100e2240(fresh P,G.stringBase+W110,1); затем fresh P.virtual90(W). После этого, а также если P оказался NULL после selection, W.virtual160() вызывается в любом случае на empty-ammo ветке. CFlare slot160=vtable101a7bbc+160→1011dfd0: disable pickup/назначение SUB_Remove, а не немедленный free. Direct deletion/StopSound отсутствует в ThrowRemove, но внешний virtual160 имеет собственные flare effects. Нет дополнительного удаления CDualWeapon, очистки lastItem или переназначения callback при ветке ammo>=1/W1fa!=0; lifetime и callbacks остаются внешним контрактом.

## 0x1003eb10 — CFlare_Redeploy

Очищает состояние горения одиночного фальшфейера, запускает анимацию доставания и назначает задержки следующего действия.

Export ?Redeploy@CFlare@@QAEXXZ ordinal237, thiscall ECX=W, no args, plain RET. Без NULL/state guards: KillWpnPart(dest8,id10226660,origin0,P.edict), BYTE1, End → P5d0&=~0x10 → BYTE W1fa=0, BYTE W1f8=0 → V.renderfx160=0, V.iuser1248=0, V.teleport_time1b8=0, V.radsuit_finished208=0. Каждое последующее entvars поле получает свежий W.pev. W1f9, W1fc, body и ammo локально сохраняются. No direct EmitSound call: прекращение эффектов здесь выражено пакетом и полями.

Далее virtual198(0,1,0) и fresh now+double.86 (101ae0b8), сужение доfloat, один результат в P308,W1d8,W1d0,W1cc. Конкретный animation slot1981011f5d0 имеет RET0xc: три аргумента, не произвольный varargs. Unlike dual Redeploy10031bb0, здесь меняется также primary1cc; tertiary1d4 не меняется. Сам W78 не обнуляется, virtual8/scheduler не вызывается и Think timer не отменяется: решение о повторном dispatch принадлежит внешней системе. Callback не создаёт предмет, не восполняет ammo и не назначает новый срок горения.

Связи: PrimaryAttack/Holster→Think Ignite/ThrowRemove, animation5051→server throwflare→ammo debit/world Spawn, ThrowRemove→Redeploy либо inventory removal теперь имеют статические контракты. Остаются standalone ItemPostFrame1003df70, secondary/idle/deploy/persistence и исходные writers W1f9/W1fa; runtime порядок command/Think и client Aurora/renderfx не объявлены доказанными. Исторические неизвестные в старых packets — snapshots; текущая очередь находится в WORKBOARD каталога.
