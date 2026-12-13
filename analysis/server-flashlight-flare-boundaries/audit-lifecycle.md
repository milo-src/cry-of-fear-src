# PASS277 — CFlashlight: шесть lifecycle/action тел

Полностью прочитаны шесть canonical C и 206 native instructions: 777 bytes в семи диапазонах оригинального server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. PrimaryAttack состоит именно из `[1003fce0,1003fd1a)` и `[10040040,10040110)`; функции между ними не включены. JSON закрепляет каждый диапазон, точные инструкции, C/hash и literals. DLL не запускалась. W=this, P=[W+160], V=[W+4], G=[10223188], S=[G+98]; смещения и masks hex. NaN-ветви описаны для masked FP exceptions.

Identity: actual CFlashlight vptr101af2bc, 118 slots. Собственные слоты здесь:30→Precache,13c→ItemInfo,144→Deploy,14c→Holster,1a4→PrimaryAttack,1d4→Fidget. Save/Restore наследуются от CBasePlayerWeapon (1011ede0/1011e7a0), новых собственных сериализаторов эти тела не содержат. Вспомогательные 1011c1a0/10116990/10116940/100fc9f0/1011f5d0/1011f680 и TurnOn/TurnOff уже REVIEW; повторного зачёта нет.

## 0x1003f670 — CFlashlight_Deploy

Сбрасывает sprint/suicide state, ставит отложенное включение фонарика и передаёт стандартные модели общему Deploy.

Thiscall W, no stack args, plain RET; полный EAX общего helper сохраняется. Сначала загружает текущий vptr, W128=0, W140=0, W78=10040190 TurnOn, затем virtual+8(0.4f=3ecccccd). Установка callback предшествует scheduler. После scheduler вызывает напрямую1011c1a0(W,`models/weapons/flashlight/v_flashlight.mdl`,`models/weapons/flashlight/p_flashlight.mdl`,1,`mp5`,0,0), шесть DWORD / callee RET18h. Выбор actual custom models и проверка владельца принадлежат helper. Его отказ не откатывает уже выполненные writes и schedule. В этом теле нет immediate TurnOn, owner NULL guard или проверки ammo.

## 0x1003f6c0 — CFlashlight_TryIdleFidget

При допустимых таймерах и спокойном состоянии иногда отправляет одну из трёх idle-анимаций.

Thiscall(),RET. Считывает G/time один раз, последовательно сравнивает W1cc, W1d0, W1d8 с этим now через COMISS/JA. Выход только при ordered deadline>now: равенство и unordered NaN проходят, в отличие от буквального ordered `deadline<=now` в C. После всех трёх gates требует DWORD W128==0 и W140==0. Только затем RandomLong(0,599); лишь точный результат50 вызывает второй RandomLong(0,2). Результаты0/1/2 вызывают fresh virtual198(7/8/9,1,0), RET12 helper. Другие результаты, включая отрицательные, ничего не анимируют; native не зажимает RNG result.

После первого RNG таймеры/state не перечитываются. После второго RNG vptr свежий. Для selector2 третьим argument используется EAX0 после двух SUB; это действительно (9,1,0). Тело не меняет ни один deadline и не задаёт нормализованный success EAX. RNG distribution и визуальная длительность здесь не доказываются.

## 0x1003f780 — CFlashlight_GetItemInfo

Заполняет все одиннадцать DWORD ItemInfo и устанавливает id оружия1.

Thiscall(out*), RET4, EAX1. NULL guards отсутствуют. Сначала читает V.classname и S, затем пишет out+18=(classname+S) modulo32 без специального случая classname0. По порядку stores: out+08=`flashlight`,+0c=200,+10=NULL,+14=-1,+1c=100,+00=4,+04=0,+24=0; затем W168=1, out+20=1, out+28=1. В layout ItemInfo это ammo1/maxAmmo1/ammo2/maxAmmo2/maxClip/slot/position/flags, weapon id и weight. Name pointer уже записан первым. Размер44 bytes, никаких проверок capacity. Последовательность важна для alias out с W; нельзя заменять её абстрактным независимым struct assignment, если требуется сохранить такое поведение.

## 0x1003f800 — CFlashlight_Holster

Отправляет анимацию убирания, задерживает следующее действие владельца и планирует выключение фонарика.

Thiscall(),plain RET. Сначала fresh virtual198(2,1,0). После callback перечитывает G/time и P=[W+160], пишет P308=float32(now+1.0f) через ADDSS. Затем fresh vptr, W78=10040110 TurnOff и virtual8(0.25f). Здесь нет immediate TurnOff, сброса player flashlight bit или NULL owner guard. Animation может изменить владельца/time до их чтения; scheduler вызывается уже после timer store и установки Think. Late schedule callback может снова менять эти поля; повторной записи после него нет. +8 использует weapon scheduler1011f680, а не общий parent-aware entity scheduler.

## 0x1003fc70 — CFlashlight_Precache

Регистрирует view/world/player модели и дополнительно обе ненулевые custom model handles.

Thiscall(),plain RET. Три cdecl10116990 идут строго view (`101addd8`), world (`101af4a8`), player (`101af504`). Их три аргумента остаются на стеке до общего cleanup12. W16c читается после третьего callback, ещё до cleanup. Если ненулевой —10116940(handle), затем cleanup4. После этого свежий W170, и если ненулевой — второй10116940(handle). Отрицательные и wrap handles не фильтруются. Оба custom handles обрабатываются дополнительно к defaults, не вместо них. Нет локального sound precache. Результаты не используются как успех/отказ.

10116940 — уже разобранный cdecl adapter: свежий S+offset modulo32, перезапись собственного caller argument slot и tail JMP10116990. Это важно для последнего POP ECX в данном теле: он может получить преобразованный pointer, а не исходный offset. Полный EAX на выходе — последний helper result при ненулевом170, иначе загруженный нулевой170; отдельного bool результата нет.

## 0x1003fce0 — CFlashlight_PrimaryAttackToggle

После двух временных gates переключает серверный flashlight state владельца, проигрывает звук/анимацию и откладывает следующее primary действие.

Thiscall(),plain RET. Первый диапазон читает G/time один раз, отвергает только ordered W1cc>now или W1d0>now, затем ненулевые DWORD W128/W140. При успехе переходит прямо на10040040. Continuation вновь читает G/time и повторяет обе timer проверки; state128/140 там уже не проверяется. Это отдельные reads даже без intervening external callback. COMISS/JA допускает NaN в любом deadline или now. На ordinary path без asynchronous mutation эти повторные проверки избыточны, но не удалены из контракта.

После gates100fc9f0(current V.edict,1,`items/flashlight1.wav`,1.0f,0.8f,0,100), семь DWORD cdecl. Только после звука свежий P=[W+160]; его DWORD1ea8 становится полным0/1 по old==0 (любой ненулевой→0). После store свежий virtual198(3,1,0). Затем заново P=[W+160], current P1ea8 и flags P5d0: state!=0 требует bit8, state==0 снимает bit8; другие биты сохраняются. Store выполняется только при необходимости. Поэтому animation callback может заменить владельца или состояние, и flags синхронизируются с ними, а не обязательно с ранее toggled player.

Последним заново читается G/time; W1cc=float32(double(now)+double0.5). W1d0/W1d8 не обновляются. Нет вызова TurnOn/TurnOff, schedule, проверки player NULL, charge/ammo decrement или собственных rendering/shader операций. Из этих шести тел нельзя вывести законченный renderer луча. Время/NaN state и float rounding сохраняются буквально; нет clamp или finite guard.
