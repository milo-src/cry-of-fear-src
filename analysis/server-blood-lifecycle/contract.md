# CBlood: настройки, позиция, направление и два разных эффекта

Статический разбор оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Шесть новых сохранённых C-файлов: пять методов CBlood и shared blood-stream sender. Фабрика/export разобраны в [environment-exports](../server-environment-exports/contract.md) и повторно не засчитываются. Игра/DLL не исполнялась; код игры и ресурсы не менялись.

[evidence.json](evidence.json):17 C/18 ASM, CBlood RTTI/vtable,13 ENTVARS descriptors, литералы и numeric wrapper19 bytes без отдельного C. [capture.py](capture.py) воспроизводит свидетельства, [verify.py](verify.py) независимо проверяет PE mapping, каждый byte row, raw tables и ABI anchors. Первичные C/native bodies прочитаны автором. Отдельный аналитик и runtime эквивалентность не заявляются.

## Структура и маршрут

E=private object, V=[E+4], G=[10223188], S=[G+98h]. Адреса и смещения hex. Числа в формулах десятичные; f32 — округление до float32. FP corner cases описаны для продолжающегося исполнения при masked exceptions.

RTTI CBlood → CPointEntity → CBaseEntity, mdisp=0; vtable101c174c +2c=1009c690 Spawn, +34=100951c0 KeyValue, +e8=100a1d80 Use. Native descriptors: movedir44h, angles50h, solid10ch, movetype108h, effects118h, frame134h, view_ofs178h, impulse188h (цвет), spawnflags1a4h, target1cch (позиция), netname1d4h (направление), dmg1e4h (amount).

```text
KeyValue → color/amount
Spawn → angles→movedir, default color247
Use(activator):
  Direction(out,activator) → random OR calc_velocity(netname) OR movedir
  Position(out,activator) → player eye+jitter OR calc_position(target) OR origin
  bit2 ? blood stream10117800 : Aurora wrapper10117770
  bit8 ? recompute Direction/Position → trace → blood decal10117700
```

Flags в этих телах:1=random direction,2=stream branch,4=player position,8=decal trace. Это наблюдаемые branch bits, не утверждение о любых других handlers. Direction и Position имеют thiscall(out*,activator), возвращают out в EAX, RET8; их Ghidra declarations теряют часть arguments. Reference vector10222f34/38/3c находится в virtual-only PE tail; runtime значение не доказано неизменяемым нулём.

## 0x100951c0 — CBlood_KeyValue

Принимает case-sensitive color и amount, остальные ключи передаёт CBaseEntity_KeyValue1000dba0. Thiscall(KeyValueData*), RET4; собственного диапазонного clamp нет.

color: atoi1016b55e(value)==1 записывает V.impulse=195 (C3h); любой другой integer результат даёт247 (F7h). Это не произвольный palette index и не сравнение текста с единственным символом "1". amount: narrow numeric wrapper1016f5ec(value), ST0→FSTP32 в stack slot, затем SSE copy в fresh V.dmg1e4h. Native wrapper19 bytes передаёт(value,NULL) в1016da44; wchar_t* из Ghidra не является доказанным типом строки. Полная CRT grammar/locale/overflow policy остаётся отдельной границей.

Обе собственные ветви выставляют handled=1. Unknown вызывает1000dba0(E,kv) без предварительного изменения handled. Здесь нет нормализации направления, изменения spawnflags, проверки NULL/NaN/знака amount или немедленного выпуска эффекта.

## 0x1009c690 — CBlood_Spawn

Ставит solid=0, movetype=0, effects=0, frame=+0.0f; затем10102b80(V) вычисляет movedir из angles и сбрасывает angles к runtime reference vector. Thiscall, RET, без base Spawn и Precache.

Support SetMovedir10102b80 передаёт angles.xyz by value в101021d0(out,...): ordered(0,−1,0)→(0,0,1), ordered(0,−2,0)→(0,0,−1), иначе engine MakeVectors и копирование G.forward. После этого movedir записывается вV+44h, angles копируются из10222f34/38/3c. Не заменять на сохранение Euler angles или безусловный memset0.

После helper перечитывает V; только impulse==0 заменяется247. Любое ненулевое значение, включая−1 и нестандартные palette values, сохраняется. Amount не получает default и не обнуляется. Здесь нет назначения Think/Use callback pointers: Use реализован virtual override. Очищение effects — полная запись0, не установка EF_NODRAW.

## 0x100941f0 — CBlood_Direction

Возвращает направление через caller buffer; thiscall(out*,activator), RET8, EAX=out. Приоритет: random bit1, затем netname calc_velocity, затем raw movedir.

Если V.spawnflags&1, вызывает101198a0(out): три последовательных RandomFloat дают x∈[−1,1], y∈[−1,1], z∈[0,1] при штатном RNG, каждый FSTP32. Нормализации здесь нет; результат не обязан иметь длину1 и может быть нулевым. Netname и activator в этой ветви не читаются.

Если bit1 отсутствует и V.netname!=0, вызывает100b8240(out,E,activator,S+netname) с четырьмя cdecl arguments. Это calc_velocity resolver, не entity origin lookup и не собственная normalization. Неудачный resolver возвращает reference vector согласно его контракту; вызывающий метод не отменяет эффект. Иначе raw копирует V.movedir.xyz в out. Нет out NULL guard или проверки длины/конечности направления.

## 0x10092b90 — CBlood_Position

Возвращает точку появления через caller buffer; thiscall(out*,activator), RET8, EAX=out. Приоритет player bit4 выше target expression; player branch failure падает прямо на собственный origin.

При bit4 и ненулевом activator вызывает его virtuald0 IsPlayer. Если true, берёт activator.pev.containingedict. Если activatorNULL или IsPlayerfalse, engine PEntityOfEntIndex(1) через10223068. Для ненулевого выбранного edict делает три RandomFloat(−10,10) в порядке x,y,z и округляет каждый FSTP32. Затем out.component=f32(f32(edict.entvars.origin.component+edict.entvars.view_ofs.component)+random.component). В native edict+88/8c/90 — origin, edict+1f8/1fc/200 — view_ofs, поскольку entvars начинаетсяedict+80h. Это не чтение pev.speed или monster private fields.

Edict pointer фиксируется до RNG, координаты читаются после третьего callback. Записи out идут y,z,x; отдельные суммы выполняются SSE float32, не double. Если selected edictNULL, fresh E.pev.origin копируется без target resolution и без RNG. Нет проверки edict.free, alive, наличия private data у fallback player1 или количества клиентов.

Когда bit4 отсутствует, ненулевой V.target вызывает100b8110(out,E,activator,S+target), иначе raw origin copy. Calc_position может вернуть reference vector при ошибке; здесь нет дополнительного fallback на собственный origin после неуспеха resolver. Player eye branch не учитывает target даже при провале поиска.

## 0x100a1d80 — CBlood_Use

Создаёт выбранный эффект крови и независимо, при bit8, пробует оставить decal. Thiscall(activator,caller,useType,value), RET10h; caller/type/value не читаются и не выполняют toggle gating.

Stream branch bit2: snapshot color=V.impulse; только247 преобразуется в70 (46h), остальные сохраняются. amount=CVTTSS2SI(V.dmg), с усечением к0 для нормального диапазона; NaN/out-of-range даёт native integer-indefinite при masked invalid. Этот snapshot делается до resolver callbacks. Сначала Direction(out,activator), затем Position(out,activator), затем10117800(position*,direction*,remappedColor,amount). Нет собственного разрешения насилия или amount>0 guard в Use.

Обычная ветвь безbit2: сначала snapshot runtime reference vector10222f34/38/3c как velocity by value, затем CVTTSS2SI(amount) и исходный color без247→70. Direction вычисляется перед Position, далее10117770(position*,direction*,color,count,velocity.xyz). В оригинальном support10117770 второй pointer вообще не читается: направление не передаётся частице Aurora, хотя его resolver/RNG side effects уже произошли. Wrapper проверяет blood gate, color!=−1 и count!=0, затем создаёт "aurora/blood_shot.aur" с delay0.25f и переданной reference velocity. Ни count, ни color не становятся визуальными параметрами particle. Отрицательный nonzero count также проходит wrapper.

После основной ветви fresh spawnflags bit8 запускает совершенно новые Direction и Position calls, в том же порядке. Это не reuse первого snapshot: random direction/player jitter и callback effects могут дать другую точку/направление для decal. Amount теперь перечитывается как исходный float V.dmg, не integer count. Для каждой компоненты t=f32(direction*amount), end=f32(f32(t+t)+position). Сохраняется последовательность MULSS, ADDSS самого результата, ADDSS position; не подменять вычислением direction*(amount*2).

TraceLine1011a800(start=position,end,mode1,skipEdictNULL,trace*) игнорирует monsters через native bool(mode==1); собственного skip=this нет. Ordered fraction==1 пропускает decal; все остальные значения, включая NaN при продолжающемся исполнении, передают10117700(trace,fresh V.impulse). Helper отдельно проверяет blood gate и выбирает red/yellow decals. Он получает исходный impulse, не stream-remapped70. Trace/decal ветвь может выполняться при нулевом integer count и после suppression основного эффекта; Use не проверяет успешность основной ветви.

Нет FireTargets, damage по здоровью, cooldown, auto-removal или обновления собственного origin. Потоки random и expression evaluation для эффекта и decal должны остаться раздельными при реконструкции.

## 0x10117800 — UTIL_BloodStream_TempEntitySender

Общий cdecl(origin*,direction*,colorInt,amountInt) sender с blood gate; отправляет MSG_PVS4/SVC_TEMPENTITY23, TE_BLOODSTREAM101, шесть координат и два byte-поля. Это оригинальный stream, отдельный от Aurora wrapper.

Сначала1011a120(color). Helper возвращает0 для−1; color247 проверяет violence_hblood, любой другой color — violence_ablood. Float cvar после FSTP32: ordered0 выключает, nonzero/unordered включает. При gate0 sender возвращает без чтения origin/direction. Только после gate проверяет global10222eec==1 и color247: тогда wire color становится0. Значение/назначение этого runtime mode здесь не выводится из имени соседних globals.

MessageBegin(4,23,origin*,NULL), WriteByte101, WriteCoord(origin.x/y/z), WriteCoord(direction.x/y/z), WriteByte(adjustedColor), WriteByte(signedMin(amount,255)), затем tail JMP MessageEnd10223004. Координаты читаются поочерёдно между engine calls; direction pointer берётся после трёх origin writes. Signed CMOVL делает только верхнее ограничение: нулевые и отрицательные amount остаются входом WriteByte, собственного lower clamp нет. Нет normalization, range check color или проверки pointers после gate.

Связка CBlood stream247→70 имеет реальное последствие: sender проверяет violence_ablood для70, а не violence_hblood. Последующее условие globalMode/color247 тоже не срабатывает на70. Decal branch CBlood сохраняет исходный247 и использует свой blood gate. Нельзя механически объединить эти проверки в один общий human-blood guard перед Use — это изменит исходное поведение.

## Ограничения и следующая очередь

Пять CBlood methods и shared sender разобраны; одиннадцать прочих support bodies не дают нового REVIEW. Отдельный native CRT wrapper — ASM-only support, не новый C-файл. Не проверены runtime rendering/audio, окончательная particle форма, engine visibility/byte encoding и все callers sender. Existing [Aurora contract](../server-event-effects/contract.md), [calc resolvers](../server-calculation-resolvers/contract.md), [SetMovedir](../server-button-lifecycle/contract.md) остаются отдельными источниками.

Далее CBubbling: Spawn1009c6f0, Precache10099060, KeyValue100952b0, Save1009abc0, Restore1009a3d0, Caps10098890, Use100a1f00, плюс устанавливаемый think callback. Все семь основных адресов были pending при сверке Pass67; перед credit проверить актуальный каталог. Не возвращать в очередь уже закрытые CBlood factory/export и CEnvSpark lifecycle.
