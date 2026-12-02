# CBubbling: brush volume, течение, FizzThink и сохранение

Статический разбор оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь новых сохранённых C-файлов; десять support bodies не дают нового REVIEW. Игра и DLL не исполнялись, исходники порта и ресурсы не менялись. Фабрика и env_bubbles export уже разобраны в [environment exports](../server-environment-exports/contract.md).

[evidence.json](evidence.json) содержит 18 C/18 native ASM, RTTI/vtable, три собственных save descriptors и 12 ENTVARS descriptors, литералы и настоящий PE export FizzThink. [capture.py](capture.py) воспроизводит capture; [verify.py](verify.py) независимо проверяет PE mapping, байты, поля и ABI anchors. Это авторский semantic review с машинными проверками, без отдельного аналитика и без доказательства runtime эквивалентности.

## Данные и маршрут

E=private CBubbling, V=[E+4], G=[10223188], S=[G+98h]. Адреса и смещения hex; числа в формулах десятичные. RTTI CBubbling → CBaseEntity, mdisp=0, allocation ECh установлен предыдущим пакетом. Vtable101c0be4: +2c Spawn, +30 Precache, +34 KeyValue, +38 Save, +3c Restore, +40 ObjectCaps, +e8 Use. Think хранится в E+78 как callback10094a00; это не замена virtual Think slot.

| Поле | Подтверждённое назначение |
|---|---|
| E+dc | m_density, integer; передаётся WriteByte без собственного clamp |
| E+e0 | m_frequency, integer; определяет задержку следующего эффекта |
| E+e4 | runtime model index sprites/bubble.spr; имя поля не восстановлено из own save table |
| E+e8 | m_state, integer; Use нормализует только при разрешённом переключении |
| E+78 | Think callback |
| V+1fc | speed: сюда KeyValue current пишет float от atoi |
| V+154/158/15c | rendercolor: high magnitude, low byte, negative-current marker |
| V+14c/150/10c | rendermode / renderamt / solid |

```text
KeyValue density/frequency/current → private integers / pev.speed
Spawn → Precache → SetModel brush → invisible rendering → encode current
  start-off bit1 ? state0 : Think=FizzThink, schedule2.0, state1
Use → ShouldToggle → state branch ALWAYS → schedule0.1 OR clear Think+CancelThink
FizzThink → brush bounds center → MSG_PAS TE_FIZZ(entity,sprite,density)
  → delay = frequency>19 ? 0.5f : float(2.5-double(frequency)*0.1)
```

Virtual+8=1000e1f0(delay) вызывает virtual+4=10017110(delay,correctionMode0). Планирование parent-aware: clock=pev.ltime для movetype7, иначе globals.time; подробности в [scheduler](../server-queue-b/contract-parent.md). Не подменять все эти calls прямой записью globals.time+delay в nextthink.

## 0x100952b0 — CBubbling_KeyValue

Обрабатывает case-sensitive density, frequency и current через atoi; неизвестный ключ передаёт CBaseEntity_KeyValue1000dba0. Thiscall(KeyValueData*), RET4, без собственного clamp и без изменения callback/timer.

density → E+dc, frequency → E+e0, оба сохраняют полный signed integer результата1016b55e. current → CVTDQ2PS(integer) и запись low float32 в fresh V.speed1fc. Это integer parsing с последующей float conversion, не atof и не дробная скорость из строки. SSE conversion следует текущему MXCSR rounding; значения вне точной integer области float32 могут округляться.

Каждая собственная ветвь пишет kv.handled=1. Unknown вызывает base handler без предварительного сброса handled. Собственных defaults, диапазонов 0..255/0..20, проверки NaN или обновления rendercolor здесь нет. Current, изменённый после Spawn через прямой KeyValue вызов, сам по себе не запускает повторное кодирование rendercolor.

## 0x10099060 — CBubbling_Precache

Вызывает10116990("sprites/bubble.spr") и сохраняет возвращённый integer в E+e4. Thiscall без stack arguments, RET; локального fallback sprite и проверки успешности нет.

Support helper10116990 для этого непустого внешнего имени делает engine LoadFileForMe(name,NULL) через102230c4, при ненулевом результате FreeFile через102230c8, затем PrecacheModel через10222f48. При отсутствии файла возвращает0, который также записывается в E+e4. API slots подтверждены порядком enginefuncs_s. В общих ветвях helper NULL/empty печатает warning, brush имя с '*' возвращает0; к константному bubble path эти ветви не относятся.

Здесь не создаются частицы и не назначается Think. Этот method не меняет brush V.model: модель объёма устанавливается отдельно в Spawn.

## 0x1009c6f0 — CBubbling_Spawn

Вызывает virtual Precache, затем engine SetModel(V.containingedict,S+V.model), делает brush несолидным и невидимым через solid0, renderamt+0.0f и rendermode2. Thiscall, RET; кодирует current в rendercolor и выбирает первоначальное состояние по spawnflags bit1.

Native order: virtual+30 → fresh V.model/edict → SetModel → fresh V.solid=0 → fresh V.renderamt=0 → fresh V.rendermode=2. Это kRenderTransTexture с нулевым alpha. Здесь нет установки EF_NODRAW, movetype, размера brush, touch callback или проверки нахождения в воде. SetModel остаётся engine callback, его полные побочные эффекты не выводятся из этого caller.

Кодирование current:

```text
x = V.speed
mag = ordered(x>0) ? x : flipSignBit(x)
n = CVTTSS2SI(mag)
rendercolor.r = float32(signed(n)>>8)
rendercolor.g = float32(n & 255)
rendercolor.b = ordered(0 > fresh V.speed) ? 1.0f : 0.0f
```

FlipSignBit подтверждён XORPS mask80000000 для каждой lane. Это не saturation и не unsigned absolute integer. Для обычных конечных скоростей схема передаёт модуль и отдельный знак; −0 даёт b0. Unordered comparison тоже попадает на flipSignBit; при masked invalid CVTTSS2SI для NaN/out-of-range даёт80000000, SAR8 даёт−8388608, low byte0, а знак NaN даёт b0. Native instruction sequence важнее идеализированного abs/clamp. Режимы FP exceptions не устанавливаются самим методом.

При отсутствии bit1 записывает E.Think=10094a00, вызывает virtual+8(2.0f), только после возврата пишет m_state=1. При bit1 пишет только m_state=0: не очищает старый callback и не вызывает CancelThink. Нельзя добавлять очищение в эту ветвь при точном восстановлении повторного Spawn. Density и frequency здесь не получают defaults; initial allocation policy остаётся отдельной границей.

## 0x100a1f00 — CBubbling_Use

Вызывает ShouldToggle100183a0(useType,m_state), при разрешении заменяет state на логическое отрицание, затем всегда выполняет ветвь нового/сохранённого состояния. Thiscall(activator,caller,useType,value), RET10h; activator/caller/value не читаются.

ShouldToggle отклоняет OFF0 при state0 и ON1 при ненулевом state; SET2, TOGGLE3 и другие integer типы проходят остальные ветви helper. При успешном gate m_state становится строго0 или1. При отказе значение не нормализуется, но Use НЕ возвращает сразу.

Ненулевой state: записывает Think10094a00 и планирует0.1f через virtual+8. Нулевой: пишет ThinkNULL и вызывает10017ad0 CancelThink. Значит повторный ON уже включённого генератора также заново ставит таймер0.1; повторный OFF снова отменяет Think. USE_SET здесь переключает состояние независимо от value — не устанавливает число value как state. Это поведение оригинала, которое нельзя заменить распространённым early-return шаблоном ShouldToggle.

CancelThink всегда очищает E.desiredDeadline58; только без parent14 и child1c также очищает V.nextthink104 и E.cachedDeadline5c. Сам helper не очищает callback: это уже сделал caller. Нет вызова FizzThink непосредственно из Use, target firing, удаления entity или проверки density/sprite index.

## 0x10094a00 — CBubbling_FizzThink

Отправляет MSG_PAS5/SVC_TEMPENTITY23, TE_FIZZ105 с entity index, sprite index и density; затем планирует следующий вызов по frequency. Подтверждён настоящий PE export ?FizzThink@CBubbling@@QAEXXZ, ordinal127, target10094a00. Thiscall без stack arguments, RET.

Сначала10012420(out,V) вычисляет каждую координату центра f32(f32(absmax+absmin)*0.5f). Это world absolute bounds, не V.origin и не локальные mins/maxs. Caller передаёт указатель на временный center в MessageBegin(5,23,center,NULL). Центр задаёт область получателей PAS и не записывается как координаты payload.

Wire calls в порядке: WriteByte105; IndexOfEdict(fresh V.containingedict), CWDE от AX и WriteShort; MOVSX от WORD(E+e4) и WriteShort; WriteByte(full E.m_density); MessageEnd. Оба short arguments sign-extended из low16, а density передаётся целым без собственного lower/upper clamp. Отсутствие sprite или density0 не подавляет сообщение. Client particle generation и конечное engine byte encoding — отдельные consumer contracts, не доказанные этим sender.

Только после MessageEnd перечитывает m_frequency. Signed frequency>19 вызывает schedule0.5f. Для frequency<=19: integer→double без промежуточного float, MULSD на double0.1 из101a1df8, double2.5 из101b8e90 минус результат, затем CVTPD2PS в float и schedule. Точная формула f32(2.5-double(frequency)*0.1), не float32 multiplication/subtraction. При штатном FP: frequency0→2.5, 10→1.5, 19→примерно0.6, 20 и выше→0.5; отрицательные значения увеличивают задержку, не clamp к0.

Здесь нет проверки m_state, Think pointer, воды, alive, model index или диапазона density. Прямой вызов FizzThink у выключенного объекта всё равно отправит сообщение и запланирует время; обычное выключение предотвращает вызов через очищение callback. Каждый engine callback отделён от следующих свежих чтений: entity index, sprite, density и frequency не являются одним атомарным snapshot.

## 0x10098890 — CBubbling_ObjectCaps

Всегда возвращает0, но при ненулевом E.parent14 предварительно вызывает его virtual ObjectCaps+40. Thiscall, RET; значение родительского вызова отбрасывается.

Native flow: загрузить parent; NULL branch; иначе call[parent.vtable+40]; затем XOR EAX,EAX независимо от результата. Поэтому side effects parent callback сохраняются, а его flags не наследуются. Нет вызова CBaseEntity_ObjectCaps для самого CBubbling, OR/AND mask или DONT_SAVE flag. Полнота всей системы capability consumers остаётся вне этого метода.

## 0x1009abc0 — CBubbling_Save

Сначала CBaseEntity_Save10018000(writer); при нулевом EAX немедленный возврат, иначе запись блока CBubbling по трём native descriptors1021422c. Thiscall(writer*), RET4.

Own fields имеют type10 integer, count1, flags0: m_density+dc, m_frequency+e0, m_state+e8. Runtime sprite index+e4 в этой таблице отсутствует. E+78 callback и inherited timing поля относятся к base serialization; pev.speed/rendercolor — к ENTVARS, а не к этим трём private descriptors. Нельзя сериализовать всю ECh allocation одним blob вместо штатных полей.

После base success fresh V.targetname1d0!=0 выбирает ownerLabel=S+targetname, иначе S+classname0. Вызывает1011adc0 на writer в ECX с пятью stack args(ownerLabel,"CBubbling",E,table,3). Owner label отличается от имени блока. Native EAX после helper просто проходит к возврату; успешная ветвь не ставит принудительно1 и не доказывает транзакционность/rollback. Контракт сериализатора: [serializer](../server-serializer/contract.md), caller: [save dispatch](../server-save-dispatch/contract.md).

## 0x1009a3d0 — CBubbling_Restore

Сначала CBaseEntity_Restore10017f30(reader); при нулевом результате возвращает0, иначе читает блок CBubbling с той же таблицей трёх integer fields. Thiscall(reader*), RET4; EAX read helper передаётся наружу.

Native read call10117010 имеет ECX=reader и четыре stack args("CBubbling",E,1021422c,3). Нет собственного clamp m_state к0/1 или проверки frequency/density. Успешная ветвь не вызывает Spawn, FizzThink, собственный Precache или повторное вычисление rendercolor. Base Restore имеет свои ENTVARS/model/bounds side effects; полный restore dispatcher и восстановление bubble sprite index не считаются доказанными только этим методом.

## Границы и следующая очередь

Восемь primary bodies прочитаны в C и native ASM. Scheduler, ShouldToggle, precache helper и base Save/Restore — support без повторного credit. Состояние/таймер/байтовые поля доказаны для server caller, но клиентская форма пузырей, скорость по rendercolor, water clipping и engine PAS не проверялись исполнением. Частота не означает точное количество частиц в секунду без consumer и scheduler.

Следом CEnvFunnel Spawn1009e610, Precache10099520, Use100a8d90; затем CEnvSound Spawn100fe960, KeyValue100fd470, Save100fe710, Restore100fde30, Think100ff800. Перед credit сверить REVIEW: сохранённый pending перечень не заменяет актуальный каталог. Environmental factories/exports, CBlood и CEnvSpark не возвращать в очередь.
