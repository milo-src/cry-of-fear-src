# PASS286 B — полный native вход CRifle Reload

Entry **100678b0**, диапазон `[100678b0,10067b81)`, **721 байт / 161 инструкция**. Canonical C и весь native body прочитаны. DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; original DLL только читается. Это углубление существующей записи REVIEW `weapon_rifle_reload`, **не новый credit** и не изменение прежнего ranged audit или игровой реализации.

W=this, P=[W+160], V=[P+4], WV=[W+4], G=[10223188]. Смещения hexadecimal. Native CRifle vptr101b7470 +1c0 →100678b0. ABI: thiscall ECX=W, нет stack arguments; сохраняются EBP/ESI, оба выхода plain RET. EAX не оформлен как boolean/status: scoped success оставляет G pointer, ordinary success — полный результат scheduler, guard exits — промежуточный register.

## Входные guards и их порядок

1. Сохранить DWORD index=W1dc, затем P, загрузить reserve=`[P+2540+4*index]` в EDX. TEST/JLE требует **signed reserve > 0**. Нулевые и отрицательные DWORD отклоняются. Индекс не ограничен; address arithmetic modulo32.
2. Загрузить G, сравнить COMISS(float W1cc, float G.time); JA отклоняет только **ordered future deadline**. Равенство допускается. При masked FP exceptions unordered NaN в любом операнде также допускается. Псевдокод с `deadline < now || deadline == now` здесь неэквивалентен native. Secondary/tertiary/idle deadlines не проверяются.
3. Требуются DWORD W128==0, затем DWORD W140==0. BYTE104/105, waiting208, ammo capacity, owner health, ground/water, InfiniteAmmo, stamina не являются общими входными guards.
4. BYTE W106 выбирает scoped/unscoped ветку. Это native `m_bRaised`: descriptor1021b680, type12/count1, offset106. Gameplay читает BYTE, хотя serializer type12 отдельно сохраняет четыре байта.

До выбора ветки нет внешних вызовов. При любом раннем отказе нет собственных записей в игровой объект и нет вызовов scheduler/messages. Dereference P происходит ещё до reserve guard; NULL protection нет.

## Raised: сначала выход из прицела, отложенная перезарядка

Если BYTE106!=0, функция **не начинает поштучную reload chain в этом вызове**. Даже clip==5, отрицательный или overfull clip не проверяется в этой ветке.

Сначала загрузить W vptr, подготовить `(8,1,0)`, записать BYTE106=0, затем W.virtual198 — animation RET0c. После неё непосредственный CALL10066f60 PostZoom(ECX=W). PostZoom — самостоятельное ранее разобранное тело, которое снова читает raised. Если animation callback изменил BYTE106 обратно на ненулевой, PostZoom может исполнить свою raised ветку; нельзя заменить call безусловной unzoom-последовательностью. Внешний Reload всё равно продолжит свой scoped exit путь.

После PostZoom перечитать P. Если BYTE P3bc!=0, очистить **ровно BYTE** до отправки сообщения, перечитать P/V.edict и отправить:

- MessageBegin(8, dynamic HoldBreath ID `[102266c4]`, 0, current edict).
- WriteByte(0), общий ADD ESP,14h удаляет четыре DWORD Begin и один DWORD Byte; затем MessageEnd без аргументов.
- Fresh P/V.edict → EmitSound100fc9f0(edict,2,`player/vocal/breathing/release_breath.wav`,1.0f,0.8f,0,100), seven-DWORD cdecl, cleanup1ch.

После sound перечитать P. Если исходная проверка BYTE P3bc была нулевой, сообщение и sound пропускаются, и для следующего Begin используется уже загруженный P (между проверкой и использованием нет callback). Старшие байты P3bc не сбрасываются. Changes inside callbacks не откатываются.

Оба подпути затем отправляют CameraZoom: MessageBegin(1, dynamic ID `[102265cc]`, 0, current edict), WriteCoord(float666/raw44268000), WriteByte0, WriteByte0, MessageEnd. Native ADD ESP,0c после Begin оставляет четвёртый DWORD как переиспользуемый слот Coord; после двух Byte вызовов ADD ESP,0c убирает три оставшихся аргумента. Это штатное stack reuse, а не дополнительные параметры MessageEnd.

После End сначала загрузить fresh P, записать **BYTE W208=1**, затем через этот P.V записать float90 в **V274=vuser2.x**, не в обычный pev.fov. W208 имеет native имя `m_bWaitingToReload`, descriptor1021b690/type12/count1. Соседние байты209..20b сохраняются. V.vuser2 подтверждён native descriptor1021b0d0/name101e5484.

Длительность берётся по фактической текущей анимации: fresh P/V → DWORD V21c (`weaponanim` по совместимому SDK layout), этот DWORD заранее PUSH на стек. Fresh WV.edict → GetModelPtr10223070 получает **один аргумент**. ADD ESP,4 удаляет только edict; затем PUSH возвращённого model pointer, CALL1000f390(model,saved actual sequence), cdecl cleanup8. В Ghidra C staged sequence ошибочно прикреплён к GetModelPtr и исчез из duration call. Изменение V21c внутри GetModelPtr не меняет уже сохранённый аргумент; нельзя подставить запрошенную animation8 вместо actual sequence.

Known duration helper возвращает float32 через ST0; может вернуть0, отрицательное, NaN или infinity по своему отдельному контракту. После duration загружается fresh G, x87 FADD DWORD[G.time], FSTP float32 в local. Один результат SHUFPS/MOVUPS16 записывается сразу в W1cc/W1d0/W1d4/W1d8. Здесь **не фиксированный delay**, не double0.66 и не замена анимации длительностью одного из других weapons. На обычном выходе FPU stack возвращён в исходное состояние; EAX=current G.

Эта ветка сама не меняет clip/reserve, Think78, W128/W138, BYTE104/105, shell state200/time204; не вызывает schedule и не выполняет DoReload. Внешние PostZoom/engine callbacks имеют собственные side effects. Waiting208 — опубликованный запрос для дальнейшего Frame, а не доказательство немедленной вставки патрона. Полный Frame разбирается отдельно в PASS286.

## Unraised: capacity quirk и начало reload

При BYTE106==0 EDX всё ещё содержит исходный положительный reserve. Сохранить clip=W1e4 в ECX; EAX=wrap32(5−clip). CMP EAX,EDX/JGE использует signed comparison. Если signed space>=reserve — сразу продолжить; иначе TEST EAX,EAX и отказ только при exact space==0.

С учётом уже доказанного signed reserve>0 итоговая нормальная формула — **отклонить ровно clip==5**. Это не `clip>=5`, не `clip<5`, не capacity clamp. Overfull clip6, отрицательные clip и крайние signed32 значения продолжают reload-start; сами арифметические операции остаются wrap32. Поздний DoReload10065fe0 отдельно проверяет signed clip<5, BYTE105 и reserve!=0, поэтому дальнейшее поведение нельзя выводить только из этой входной ветки.

Если BYTE W208 ненулевой, очистить ровно BYTE208; нулевая ветка вообще не делает эту запись. Затем проверяется сохранённый clip ECX. Для **любого ненулевого** clip:

- DWORD W200=2 (`m_iWantToEjectShell`, native descriptor1021b6a0).
- Fresh G.time → CVTPS2PD → ADDSD native double0.4@101a1e30 → CVTPD2PS float32 → W204 (`m_flNextShellEjectTime`, descriptor1021b6b0).

При clip==0 обе shell записи пропускаются, прежние значения200/204 сохраняются. Эта функция не вызывает RifleEjectBrass непосредственно и не обнуляет clip.

Следующий порядок фиксирован: загрузить fresh vptr; **W138=0, W128=2, BYTE104=1**, затем animation virtual198(4,1,0). BYTE105 не очищается: сохранённый stop flag может повлиять на будущий DoReload. Соседний BYTE106 уже равен нулю по выбору ветки, но сама unraised ветка его не переписывает.

После animation четыре отдельных fresh чтения G/time, каждое ADDSS float1.0@101a1390 и store в W1cc,1d0,1d4,1d8. Это четыре scalar stores; не один SIMD snapshot. Между ними нет callbacks, но exact native read order сохранён.

Далее fresh P → named sequence100ea240(P,`rifle_reload_start`,0), thiscall RET8. После него fresh G/time и fresh P: CVTPS2PD, ADDSD double1.5@101a1e88, CVTPD2PS → P4f4. Это body animation hold deadline; helper named animation уже мог изменить его ранее, но caller назначает свой срок после возврата.

Наконец fresh W vptr virtual8 получает **float0.66/raw3f28f5c3**, RET4. Только после scheduler записать **W78=10065fe0 DoReload**. Scheduler видит старый Think; собственная запись scheduler в Think перезаписывается. EAX scheduler возвращается без нормализации. Guard/capacity/ammo проверки после callbacks не повторяются, transfer ammo в этом body отсутствует.

## Связи и пределы

CameraZoom/HoldBreath — dynamic ID globals, не фиксированные номера. Bounded registration slices100e65e0 и100e69e5 и literals закреплены; GiveFnptrsToDll100b4aa0 + eiface.h определяют cells MessageBegin/End/Byte/Coord/GetModelPtr. Payload описывает API calls отправителя, а не визуальное подтверждение работы клиента.

PostZoom, DoReload, InsertBullet и студийный duration имеют отдельные закреплённые native audits. В этом fixture они являются явными границами/mocks; их имена и ABI не выводятся из самих mock результатов. В частности, настоящая обработка waiting208, shell state200 и вызов Reload из Frame требуют отдельного полного контракта Frame. Исторический краткий REVIEW Frame не является доказательством всех этих переходов.

`author_capture_b.py` заново PE-maps весь721-byte body, все native instruction checkpoints, raw constants/literals/table slots/descriptors/registry и hashes canonical C/dependencies. `fixtures_b.py`: **654 cases /45 255 steps /161 из161 инструкций**, без uncovered. Проверяются guards, signed/wrap32 capacity и indices, NaN, mixed-width flags, staged sequence, callbacks меняющие owner/time/Think, stack reuse, RETURN/ESP/caller canary/nonvolatile registers и FPU depth.

Полное покрытие адресов не равно exhaustive proof. External engine/helper callbacks не исполняются; x87 fixture использует host arithmetic для sum двух float32 значений с конечным округлением, не моделирует весь80-bit x87 environment, control-word modes, exceptions или NaN payloads. SSE также не моделирует MXCSR traps/DAZ/FTZ. Допущено стандартное masked FP окружение для описанных NaN branches. Нет DLL execution, game/runtime/visual test, rebuild parity, нового REVIEW credit или процента готовых исходников. Никакие game/resources/historical/central файлы не изменены.
