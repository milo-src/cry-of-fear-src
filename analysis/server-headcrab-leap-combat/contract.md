# CHeadCrab / monster_ruben: прыжок, контакт и задачи атаки

Статический разбор 7 функций оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json) сохраняет полный C и native каждого primary, вспомогательные тела, исходные байты, RTTI, descriptors, schedules и engine API. [capture.py](capture.py), [write_notes.py](write_notes.py) и независимый PE mapper в [verify.py](verify.py) воспроизводят пакет. Игра и DLL не исполнялись; ресурсы и реализация порта не менялись.

Адреса, offsets, masks, slots, task/activity IDs и числовой schedule type ниже записаны в hex, обычно с префиксом `0x`. Event ID, ordinal, количества, размеры в bytes и обычные float значения — decimal. `M` — private object, `V=[M+4]` — entvars, `G=[10223188]` — engine globalvars. `f32(x)` обозначает округление отдельной операции до float; double операции указаны отдельно. Все замечания об unordered/NaN описывают native control flow при продолжении исполнения, не обещая поведения при включённых FP exceptions.

## Владение, маршрут чтения и точные границы

Raw RTTI vtable `101d5644` — `.?AVCHeadCrab@@`; сохранены 148 slots и hierarchy. Factory `100c2ae0`, вызываемая JMP-export `monster_ruben` (`100c3560`, ordinal 697), выделяет `0x368` bytes и записывает эту vtable. Уже существующий private object возвращается без проверки класса. При NULL edict/allocation сохранены опасные native dereferences, а не безопасный выдуманный return. Имена модели и карт не следуют из export. `LeapTouch` (`100c3070`) имеет собственный C++ export ordinal 165 и назначается callback, а не virtual slot.

| Slot / callback | Функция | Роль |
|---|---|---|
| `11c` | `100c2d10` | animation event 2 запускает прыжок |
| `170` | `100c2bf0` | проверка grounded, distance и dot |
| `180` | `100c32e0` | поиск schedule по имени |
| `184` | `100c34b0` | StartTask, назначение LeapTouch |
| `188` | `100c3290` | RunTask, завершение прыжковых tasks |
| `18c` | `100c2cd0` | выбор schedule по числовому type |
| `M+7c` | `100c3070` | контактный damage и очистка callback |

Native descriptors подтверждают `M+f8=m_fSequenceFinished`, `M+180=m_afConditions`, `M+184=m_hEnemy`, `M+214=m_Activity`, `M+218=m_IdealActivity`, `M+22c=m_iTaskStatus`, `M+308=m_flNextAttack`; `V+8=origin`, `V+20=velocity`, `V+50=angles`, `V+170=takedamage`, `V+178=view_ofs`, `V+1a8=flags`. Descriptor type у flags не переопределяет реальный DWORD bit-test. `M+7c` здесь подтверждён непосредственными callback writes.

Общий fallback RunTask/StartTask остаётся в [scheduler](../server-monster-scheduler/contract.md), числовой base selector — в [monster state](../server-monster-state/contract.md), base animation handler — в [events](../server-monster-events/contract.md), base schedule-name lookup и sound wrapper — в [shared hooks](../server-monster-shared-hooks/contract.md). Их полные bodies сохранены как support, но этот пакет не добавляет для них REVIEW и не заменяет прежние контракты. Engine physics, доставка Touch, проигрывание model events, генерация случайных значений и фактическая слышимость не наблюдались.

## Общие support: handles, origin, sounds и schedules

`10017ba0` возвращает edict только при ненулевом pointer и совпадении serial с edict+4; `10017780` нормализует это в EAX 0/1; `100177a0` заново проверяет edict и возвращает его private+7c либо 0. Валидность handle не доказывает ненулевой private data и не гарантирует неизменность между отдельными вызовами. В primary ниже дополнительные null guards отсутствуют.

SetOrigin helper `10119fe0(M,Vector*)` сперва вызывает virtual `d0`. При ненулевом результате копирует Vector в `M+618..620`, затем перечитывает V и вызывает engine SetOrigin(V.edict,Vector*). Concrete CHeadCrab `d0 → 1000db80` возвращает EAX 0 без аргументов, поэтому эта дополнительная копия локально пропускается. `10119320` — прямой JMP в engine MakeVectors, без инверсии pitch. GiveFnptrsToDll `100b4aa0` связывает 144 engine slots и G; offsets basis в globalvars: forward `28..30`, up `34..3c`.

Concrete hooks: virtual `50 → 100c2c50` возвращает EAX 8; `244 → 100c2cc0` загружает float 5.0 в ST0; `248 → 100c2d00` возвращает EAX 100; `24c → 100c2cf0` выполняет FLD1 и возвращает ST0. Все имеют RET без stack cleanup. Их вызовы с уже накопленными аргументами звука/damage на стеке не означают, что эти аргументы передаются hooks. Ни один primary не читает skill cvar для damage.

Sound wrapper `100fc9f0` имеет 7 cdecl аргументов: `(edict, channel, sample, float volume, float attenuation, flags, pitch)`. Для всех рассматриваемых вызовов attenuation=2.0, flags=0; concrete volume=1.0, pitch=100. Wrapper при ненулевом BYTE `10226489` и sample pointer, не равном literal `player/morphine_dream.wav`, преобразует volume float→double, умножает на double 0.25 и округляет до float. Сохранённые headcrab literals идут по обычной ветви engine EmitSound, не sentence parser; реальный глобальный режим здесь неизвестен. Pending lifecycle и отдельные Idle/Pain/Death hooks не включены в новые 7 карточек.

Raw class schedules: `HCRangeAttack1` в `1021770c`, `HCRAFast` в `10217740`; массив указателей `10217754` содержит ровно эти 2 records. Обе имеют interrupt mask `0x21`, sound mask 0. Первая содержит `(task 0x57,0), (0x1e,0), (0x24,0), (0x3b,1), (0x1e,0), (0x55,0.5)`; вторая — первые 4 tasks. Параметры float, IDs hex. Имя Fast не доказывает отдельный вычислитель скорости; здесь различается последовательность tasks.

## 0x100c2d10 — HeadCrab_HandleAnimEvent_Leap

Event 2 снимает grounded flag, поднимает origin на 1, вычисляет скорость прыжка к enemy eye либо fallback basis, затем ставит velocity и next-attack time; остальные events передаются base handler.

ABI: ECX=M, один event pointer на стеке, RET4; native 767 bytes. Event pointer и V не проверяются на NULL. При `event.id != 2` вызывается `100bf310(M,event)` и немедленный return. При 2 очищается `V.flags & 0x200`, затем из заново прочитанного V собирается `(f32(origin.x + +0), f32(origin.y + +0), f32(origin.z + 1.0))`; значения сначала сохранены в stack Vector. `10119fe0(M,&Vector)` вызывается до MakeVectors по заново прочитанному `V.angles`. Даже X/Y сложены с +0, а не просто побитно скопированы; знаки нуля не следует обещать сохранёнными.

После MakeVectors вызывается `10017780(&M.enemy)`. При true, `g` берётся из float `[[10222ed8]+0xc]` через `MAXSS(1.0,g)`: это ограничение снизу для ordered значений, но второй операнд NaN сохраняется. Имя cvar, его writer и текущее runtime значение не доказаны данным пакетом. Отдельный `100177a0` даёт enemy view_ofs.z, следующий даёт enemy origin.z; `delta = f32(f32(enemy.origin.z + saved view_ofs.z) - fresh self.origin.z)`, `height = MAXSS(16.0,delta)`. Второй NaN также сохраняется. Ни после одного get нет null guard.

Сначала `q=f32(height*f32(g+g))`, затем q расширяется в double. `UCOMISD 0,q; JA` направляет только ordered negative q в helper `1016be90`; обычный путь, включая unordered, выполняет SQRTSD. Оба сходятся на `vz=f32(result)`. Точное поведение внутренностей helper/CRT остаётся внешней границей; отрицательные/нечисловые inputs не заменены выдуманным безопасным результатом. Ещё два независимых `100177a0` сохраняют соответственно enemy V для view_ofs.xy и enemy V для origin.xy. `t=f32(vz/g)`, `inv=f32(1.0/double(t))`; `vx=f32(f32(f32(enemy.origin.x+saved view_ofs.x)-fresh self.origin.x)*inv)` и аналогично vy. Нет горизонтального prediction по enemy.velocity.

Длина считается с float округлением каждого квадрата и суммы в порядке `q=f32(f32(f32(vy*vy)+f32(vx*vx))+f32(vz*vz))`, затем тем же double sqrt/helper pattern и conversion к float `speed`. `COMISS speed,650.0f; JBE` оставляет скорость при ordered <=650 и unordered. Только при >650 вычисляется `scale=f32(650.0/double(speed))`; vz обновляется как `f32(scale*vz)`, затем vy как `f32(vy*scale)`, vx как `f32(vx*scale)`. Для обычных конечных значений это cap длины, но не универсальная гарантия конечной скорости и не основание нормализовать NaN/Inf.

При false исходного EHANDLE check ветка g/eye/sqrt целиком пропущена: `(vx,vy,vz)=(f32(G.forward.x*350),f32(G.forward.y*350),f32(G.up.z*350))`. Именно up.z, не forward.z и не константа. Этот fallback не проходит через cap 650.

После любой ветки вызывается engine RandomLong(0,2), ровно 2 аргумента. При результате 0 звук пропускается; при ненулевом r читается `attackSounds[r]`, где raw array содержит hc_attack1/2/3.wav. Bounds guard отсутствует: при нормальном engine диапазоне звучат только attack2 или attack3. Edict кешируется до pitch hook, потом вызываются pitch `248` и volume `24c`, затем wrapper с channel 2. После callback заново читается V, velocity записывается в порядке X,Y,Z; затем заново G, `M.nextAttack=f32(G.time+2.0)`. Эти записи происходят после звука, не до него, и не являются int cast из Ghidra.

## 0x100c3070 — HeadCrab_LeapTouch_DamageAndDisarm

Контакт с damageable объектом другого класса наносит damage только в воздухе и затем очищает LeapTouch; grounded контакт другого класса очищает callback без damage.

ABI ECX=M, target private object pointer на стеке, RET4, native 198 bytes; export `?LeapTouch@CHeadCrab@@QAEXPAVCBaseEntity@@@Z`, ordinal 165. Target, V и callbacks не проверяются на NULL. `UCOMISS target.takedamage,0; LAHF; TEST AH,44; JNP` возвращает только для ordered zero; nonzero и unordered/NaN продолжают. Затем вызывается target.virtual50, его полный EAX сохраняется; после него заново читается self vtable и вызывается self.virtual50. При равных целых EAX возврат без очистки callback. Concrete self Classify=8, однако target остаётся динамическим.

При разных классах читается self V. Если flags&0x200 установлен, sound/damage пропущены, но `M+7c=0` всё равно записывается. Иначе кешируется edict, вызываются self pitch `248`, self volume `24c`, затем RandomLong(0,0) с ровно 2 аргументами. Через массив `1021778c` выбирается `headcrab/hc_headbite.wav`; wrapper вызывается с channel 1, volume hook, attenuation 2.0, flags 0, pitch hook. API RNG/EmitSound остаются внешними вызовами; отсутствие проверки RNG index сохранено.

После звука кешируются self vtable, target vtable, self V. На стек заранее кладётся damage bits 4, затем вызывается self.virtual244 без stack args; ST0 сужается до float, после чего target.virtual64 получает `(cached self V, cached self V, damage, 4)` с ECX=исходный target. Target vtable и self V не перечитываются после damage hook; при concrete table damage=5.0. Return TakeDamage игнорируется. После него без дополнительной проверки target/self/grounded очищается M.touch7c. Ни same-class, ни ordered takedamage zero этот callback не очищают; это позволяет последующему контакту остаться активным.

## 0x100c34b0 — HeadCrab_StartTask_ArmLeapTouch

Начало task 0x24 проигрывает первый attack sound, выбирает activity 0x1c и назначает LeapTouch; остальные tasks передаются базовой реализации.

ABI ECX=M, task pointer на стеке, RET4, native 120 bytes. Всегда сначала пишет DWORD `M.taskStatus22c=1`, потом сравнивает task.id с 0x24. При несовпадении делает обычный call `1000bc60(M,task)` и возвращает; это не tail jump и не самостоятельное выполнение всех base tasks. Указатель task не защищён.

При 0x24 кешируется edict, вызывается virtual248, заново читается vtable для virtual24c; wrapper получает 7 аргументов с channel 1 и первым sample `headcrab/hc_attack1.wav` из `10217778`. RNG здесь нет. Только после wrapper пишутся DWORD `M.idealActivity218=0x1c`, затем `M.touch7c=100c3070`. Здесь не меняются velocity, grounded flag или nextAttack; они принадлежат последующему event 2. Не проверяются stamina, состояние enemy или успех звука.

## 0x100c3290 — HeadCrab_RunTask_FinishLeapSequence

Tasks 0x24 и 0x25 ждут sequence-finished, затем очищают touch и возвращают ideal activity 1; task completion подавляется при condition 0x40000000.

ABI ECX=M, task pointer, RET4, native 77 bytes. Unsigned `(task.id-0x24)<=1` выбирает ровно 0x24/0x25. При `M.fSequenceFinishedf8==0` нет записей. При ненулевом f8 и отсутствии bit 0x40000000 в M.conditions180 сначала пишет status22c=4; независимо от этого bit затем пишет touch7c=0 и idealActivity218=1. F8 не сбрасывается, current activity214 не меняется. Остальные task IDs tail-jump `1000b2f0` с тем же this и task pointer; возврат и дальнейшее поведение принадлежат base RunTask.

## 0x100c2bf0 — HeadCrab_CheckRangeAttack1_GroundedDistanceDot

Разрешает range attack только при flags 0x200, distance <=256 и float dot, расширенном до double, >=0.65; unordered inputs отвергаются.

ABI ECX=M, два float аргумента `(dot,distance)` на стеке, RET8, EAX 0/1, native 65 bytes. Сначала проверяет V.flags1a8&0x200. Затем `COMISS 256.0f,distance; JB fail`, затем `CVTPS2PD dot; COMISD dot,0.65double; JB fail`. Обе JB включают unordered, так что NaN не допускает атаку. 0.65 — именно сохранённый double `101a1e50`, не округлённый float threshold; например ближайший float ниже double 0.65 не проходит. Нет нижней проверки distance, времени nextAttack, enemy handle, LOS или здоровья. Эти ограничения могут приходить от вызывающей общей политики, но не должны добавляться в локальный контракт.

## 0x100c32e0 — HeadCrab_ScheduleFromName_LocalThenBase

Ищет schedule по имени сначала среди двух class records, затем в общей таблице monster; возвращает pointer либо 0, не устанавливая активный schedule.

ABI ECX=M, один name pointer, RET4, EAX schedule pointer/0, native 40 bytes. Сохраняет M, вызывает `1008cd80(M,name,10217754,2)`. При ненулевом EAX сразу возвращает его. При 0 вызывает `1008cd60(M,name)`, который ищет среди 40 base entries, и возвращает его EAX. Name передаётся повторно без изменения.

Support `1008cd80` при NULL name выдаёт Alert с classname и возвращает 0; для положительного count последовательно проверяет record.name, при NULL имени выдаёт Alert и продолжает. Сравнение идёт через статически слинкованную CRT функцию `1017bcbb`, не import thunk; match возвращает первый подходящий record. Политика locale внутри CRT остаётся границей, а class ASCII literals сохранены побайтно. При NULL name этот primary вызывает оба lookup, поэтому диагностический callback может выполниться дважды. Сам primary не имеет запрета на callbacks, меняющие объект; кеширует только исходный M и name.

## 0x100c2cd0 — HeadCrab_GetScheduleOfType_RangeAttack

Числовой schedule type 0x18 возвращает HCRangeAttack1; остальные type передаются базовому selector без изменения аргумента.

ABI ECX=M, один DWORD type, RET4, EAX schedule pointer, native 29 bytes. При type==0x18 пишет EAX=1021770c и возвращает. При несовпадении tail-jump `1008ca70`, сохраняя this и исходный DWORD type. HCRAFast здесь не выбирается; наличие второго record в name lookup не означает, что числовой selector использует его. Ни active schedule pointer, ни task status, ни conditions не меняются локально. Полные base switch и его побочные эффекты находятся в прежнем monster-state контракте.

## Оставшиеся границы

Это 7 локальных contracts, не полный CHeadCrab и не вся физика прыжка. Spawn/Precache, отдельные sounds, остальные overrides, model sequence/event data и engine Touch/physics остаются отдельным исследованием. Отсутствие прямых E8/E9 ссылок на 7 entry в статическом .text не означает недостижимость: 6 привязаны к vtable, LeapTouch записан непосредственным MOV и экспортирован. Exact LE32 scan .rdata/.data и native direct scan сохранены с их ограничениями. Имена cvar за pointer 10222ed8, текущие глобальные значения, семантика внутренних CRT exceptional paths и callbacks произвольных derived classes не установлены этим пакетом.
