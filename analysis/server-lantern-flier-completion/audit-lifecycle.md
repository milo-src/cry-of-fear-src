# PASS278 — CLantern lifecycle

Полностью прочитаны семь canonical C и native тел:808 bytes /208 instructions оригинальной server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Каждый диапазон, C/hash, raw literals и28 exact semantic points закреплены в JSON. DLL не запускалась. W=this, P=[W+160], V=[W+4], G=[10223188], S=[G+98]; смещения/адреса hex, числовые величины decimal. FP-ветви описаны для masked exceptions. Идентичность фактической таблицы и наследование закрепляет отдельный identity audit root; сходство Flashlight использовано только как сравнение после полного чтения собственных тел.

Actual identity: CLantern vptr101b2024, allocation1f8,118 slots against actual CBasePlayerWeapon101a7804. Собственные слоты этих семи тел:2c→Spawn,30→Precache,13c→ItemInfo,144→Deploy,14c→Holster,1c4→Idle,1d4→Fidget. Save/Restore1011ede0/1011e7a0 унаследованы; собственных PrimaryAttack+1a4 и Reload+1c0 overrides нет. Здесь не приписывается lantern Toggle от Flashlight по сходству расположения функций.

## 0x100500b0 — CLantern_Deploy

Сбрасывает sprint state и разворачивает lantern viewmodel через общий Deploy.

Thiscall W, no stack args, plain RET. Сначала помещает шесть аргументов, пишет W128=0, затем1011c1a0(W,`models/weapons/lantern/v_lantern.mdl`,`models/null.mdl`,0,`crowbar`,0,0), callee RET18h. Полный EAX helper сохраняется. Нет сброса W140, установки Think, scheduling или самостоятельного включения света: это существенные отличия от Flashlight Deploy. Custom models, owner validation и дальнейшие effects принадлежат уже REVIEW helper. Отказ helper не откатывает W128.

## 0x100500e0 — CLantern_TryIdleFidget

При допустимых таймерах и спокойном состоянии случайно выбирает одну из трёх fidget-анимаций.

Thiscall(),RET. Один snapshot G/time, далее ordered-greater COMISS/JA gates по W1cc,W1d0,W1d8; равенство и NaN проходят, а не соответствуют буквальному ordered<= из C. После них DWORD W128==0 и W140==0. RandomLong(0,599) должен вернуть ровно50; тогда второй RandomLong(0,2). Только результаты0,1,2 вызывают fresh virtual198(8,1,0), (9,1,0), (10,1,0). Другие значения ничего не отправляют. Selector2 получает третий argument0 из EAX после двух SUB. RNG callbacks не приводят к повторному чтению таймеров или state gates; vptr для animation читается после RNG. Никакой deadline не обновляется, отдельного bool результата нет. В отличие от Flashlight используются animations8/9/10, не7/8/9.

## 0x100501a0 — CLantern_GetItemInfo

Заполняет ItemInfo без ammo types и magazine, устанавливает weapon id10 и weight5.

Thiscall(out*),RET4, полный EAX1. Сначала snapshot V.classname+S modulo32 и out+18=name. Далее точный порядок: out+08=NULL, +0c=-1, +10=NULL,+14=-1,+1c=-1,+00=4,+04=0,+24=80h; W168=10; out+20=10,+28=5. Это одиннадцать DWORD стандартного ItemInfo: slot4,position0,оба ammo pointersNULL,maxAmmo1/2=-1,maxClip=-1,id10,flags80h,weight5. Native flags80h здесь не заменён выдуманным именем. Нет guard для NULL out, classname0 или bounds; нулевой handle даёт S, не NULL. Aliasing out с объектом сохраняет буквальный store order, включая более позднюю W168 write.

## 0x10050220 — CLantern_Holster

Отправляет анимацию убирания и задерживает следующее действие текущего владельца на секунду.

Thiscall(),plain RET. Fresh virtual198(4,1,0), затем свежие G/time и P=[W+160]. P308 получает float32(now+1.0f) через ADDSS. ESI восстанавливается перед последним store; EAX сохраняет freshly loaded P. Нет owner NULL guard или clamp NaN/Inf. Animation callback может заменить владельца/время до чтения. Тело не пишет W78, не вызывает scheduler/TurnOff и не очищает световые flags; не переносить сюда поведение Flashlight Holster.

## 0x100506a0 — CLantern_Precache

Загружает default модели, звук получения и оба ненулевых custom model handles.

Thiscall(),plain RET. Последовательность cdecl10116990(view lantern),10116990(world lantern),10116990(`models/null.mdl`),10116a30(`weapons/item_get.wav`). Все четыре pending arguments остаются до ADD ESP,10h после последнего callback и чтения W16c. Sound helper — существующий tail adapter к engine PrecacheSound10222f4c; это не PlaySound. Затем если freshly read W16c!=0 —10116940(handle),cleanup4; после него свежий W170 и такой же optional helper. Defaults не заменяются custom precache, обрабатываются дополнительно. Sound callback может изменить первый handle; первый custom callback может изменить второй.

10116940 — уже REVIEW pool adapter: argument slot превращается в S+handle modulo32 перед tail10116990. Поэтому последний POP ECX может получить преобразованный pointer. На выходе EAX — последний helper result при ненулевом170, иначе загруженный0; это не нормализованный success. Отрицательные/wrap handles не фильтруются, отсутствует error rollback.

## 0x10050950 — CLantern_Spawn

Присваивает classname, модели и inventory descriptor, затем хвостовым переходом запускает общий FallInit предмета.

Thiscall(),plain-return ABI через tail helper. До Precache: вычисляет `weapon_lantern`101b21fc−S modulo32, пишет в fresh V.classname, вызывает virtual30. После callback свежий W170: если0 выбрать literal world lantern101b220c; иначе fresh S+handle modulo32. SetModel10222f50 получает current V.edict и selected pointer. После SetModel перечитывает V; пишет W168=10 и cached fresh V+1a8=80h.

Сравнивает W110 с0 ДО следующих двух stores W158=666/W15c=666; MOV не меняет flags. Если исходный descriptor ненулевой — пропустить default loop. Иначе loop100509e0 перечитывает G/S, вычисляет `inventoryitems/weapons/weapon_lantern.txt`101b2234−S, пишет W110 и JE по флагу этого SUB повторяет, пока результат0. Это реальная backedge, не ошибочный while Ghidra. При стабильном S==literal получаем непродвигающийся цикл; nonzero custom W174 ещё не помогает, потому что его читают только ПОСЛЕ выхода из loop. Не заменять на безопасный однократный assignment.

После gate/loop ненулевой W174 заменяет W110. Затем fresh V+160=raw DWORDf5h; это буквальная запись245, не float245.0. Заново G/S, W10c=`models/weapons/lantern/w_lantern.mdl`−S modulo32 независимо от выбранной custom worldmodel в SetModel. Имена W110=script, W174=custom_script, W10c=strwmodel опираются на уже закреплённые native Item/Weapon descriptors; не смешивать numerically equal offsets объекта и pev.

Последним ECX=W, POP ESI, E9 JMP1011d150. FallInit получает исходный caller return address, не дополнительный CALL frame; его EAX становится итоговым. Существующий helper задаёт падающий item/нулевые bounds/Use/условныйTouch/Think schedule. Это support, не новое первичное тело. Сам Spawn не исполняет эти операции заранее и не гарантирует безопасность callbacks или lifetime.

## 0x10050a40 — CLantern_WeaponIdle

Отправляет idle-анимацию и назначает следующий idle по длительности фактической sequence модели.

Thiscall(),plain RET. Один snapshot now: ordered-greater JA по W1d8, затем W1cc, затем DWORD W128==0. Равенство и unordered NaN проходят. W1d0 и W140 не проверяются. При разрешении fresh virtual198(2,1,0). После callback свежие P/P.pev, sequence DWORD из P.pev+21c помещается на стек; затем fresh W.pev.edict помещается поверх него.

Engine10223070 — GetModelPtr с ОДНИМ cdecl argument edict. Sequence уже staged ниже; ADD ESP,4 после engine снимает только edict. PUSH returned model создаёт два аргумента для1000f390(model,stagedSequence). Sequence не перечитывается после GetModelPtr. Это важное отличие от неверной двухаргументной сигнатуры engine в saved C. Duration helper уже REVIEW: возвращает float через ST0, NULL/high-index/short sequence могут дать0, invalid fps могут дать NaN/Inf/negative; здесь нет дополнительного guard.

После duration свежий G; ADD ESP,8 чистит model+sequence. X87 FADD DWORD[G] прибавляет fresh now к ST0 без промежуточного FSTP32, затем один FSTP DWORD W1d8. Итог может быть now, прошлым временем, NaN или Inf. Это не фиксированный интервал, не обязательно duration конкретной sequence2 (animation callback мог изменить player weaponanim), и не просто float32 addition после предварительного округления суммы. Current model pointer, фактическое содержимое модели, исполнение анимации и renderer остаются внешними.
