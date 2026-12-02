# AttachCam → studio attachments → view и CoopCamAnim

Продолжение [AttachCam decode](../client-camera-attach/contract.md). Оригинальный client.dll SHA256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`; два новых полных тела REA/Ghidra12.1.4 и два ограниченных участка ранее сохранённых больших функций. Portable Evidence, нормализованные C и native bytes закреплены хешами. Игра и DLL как target не запускались; речь о статическом поведении, не проверенной визуальной эквивалентности.

Адреса/offsets hex, углы и индексы attachment decimal. Два новых C расширяют сохранённый корпус; прежняя очередь без REVIEW этим не уменьшается. Большие функции1008cee0/100af790 остаются частично разобранными: данный пакет не объявляет восстановленными все их ветви.

## 0x100945e0 — VectorAngles_PositiveDegrees

Преобразует входной float[3] direction в float[3] (pitch,yaw,0), cdecl(input,output), plain RET. Input/output могут совпадать: все чтения входа предшествуют трём финальным записям. Название отражает обычный конечный ненулевой вход; произвольные NaN/Inf не валидируются и не дают обещания диапазона.

Если x и y — ordered zero, yaw=+0; pitch=90 при z>0, иначе270. Поэтому zero vector возвращает (270,0,0), а не (0,0,0). В native COMISS/JBE z=NaN также выбирает270. ±0 у x/y допускается; unordered x/y идут в общую ветвь через UCOMISS/LAHF/TEST44/JP.

В общей ветви yaw=float32((double(atan2(y,x))*180)/pi); если yaw<0, добавляет float32 360. Горизонтальная длина получается из **float32** x*x+y*y, затем double sqrt, затем округление обратно float32 и расширение в double. Pitch=float32((double(atan2(z,horizontal))*180)/pi), затем при pitch<0 добавляет360. Выходной roll всегда+0. Здесь pitch положителен вверх; вызывающий studio camera block отдельно меняет его знак. Нет нормализации входа, epsilon, clamp или гарантии atan2(0,0) в общей ветви.

Ghidra теряет аргументы обоих100f7c30: native загружает y,x и z,horizontal в x87 stack перед CALL. Wrapper100f7c30 задаёт runtime descriptor10162920 с именем `atan2` и JMP10119130; константы pi/180/90/270/360 и sign mask проверены из PE. Это устанавливает операцию и ABI, но полный CRT dispatcher, floating-point environment, исключения и особые значения не объявлены побитово восстановленными. Negative square-sum branch вызывает100f84f0; обычная неотрицательная сумма проходит SQRTSD. Округления нельзя бесшумно заменить полностью double hypot, если нужна точность оригинала.

## 0x100b3240 — MsgFunc_CoopCamAnim

Обработчик `CoopCamAnim`, cdecl(name,size,buffer), plain RET/EAX1 во всех обычных путях. Hook block100b3053..100b3063 передаёт этот entry и literal1015a5f0 в engine pfnHookUserMsg[101b2650]. Имя не доказывает multiplayer-only gate: проверки числа клиентов в этом теле нет.

Всегда вызывает BeginRead(buffer,size)10080850. Только если attached entity pointer10542bc0!=NULL, читает один unsigned byte100808b0. При результате>=0 вызывает engine GetClientTime[101b26e0], заново читает global camera pointer и записывает float time в entity+30c; ещё раз читает pointer и пишет sequence в entity+2dc. SDK32 layout связывает эти поля с curstate.animtime и curstate.sequence. Два чтения pointer после API-call не заменяются сохранённым указателем, дополнительного NULL guard нет.

При отсутствии camera payload даже не читается: BeginRead уже сбросил cursor/bad, затем return1. При недостатке данных reader возвращает−1, выставляет bad и не двигает cursor; sequence/time остаются прежними, return1. Byte255 является допустимым результатом чтения и записывается как sequence255; sentinel−1 получается от ошибки reader, не из wire0xff. Проверки числа model sequences, frame reset, latched sequence, ready-byte10542bb3 или producer authority нет. Лишние bytes игнорируются. Это локальная замена полей client entity, не самостоятельный server command.

## Ограниченный producer:1008cee0, native1008d958..1008daa2

При camera10542bc0!=NULL и renderer.currentEntity(+30)==camera копирует attachment[0] (+b60,b64,b68) в cached origin10550324..2c. Берёт attachment[1]−attachment[0], вызывает100945e0 in-place, меняет sign bit pitch и записывает pitch/yaw/roll в1055033c..44. Затем берёт **attachment[3]−attachment[0]** (+b84,b88,b8c), снова VectorAngles in-place и заменяет cached roll на полученный pitch. После всех вычислений BYTE10542bb3=1.

Итог: origin=A0; angles=(-VectorAngles(A1−A0).pitch, VectorAngles(A1−A0).yaw, VectorAngles(A3−A0).pitch). Это конкретная формула оригинала, а не стандартное восстановление ортонормального basis с arbitrary-up. Attachment[2] не используется этим блоком. Первоначальный roll0 перезаписывается; нет проверки ненулевых vectors, NaN, количества attachments или frame freshness. При несовпадении entity блок не очищает старый cache/ready. Момент получения attachments, draw/event gates и все ранние выходы родительской функции не покрываются данным диапазоном; нельзя обещать обновление в каждом кадре.

## Ограниченный consumer:100af790, native100afe25..100afefc

ESI указывает на ref_params, ECX — viewangles (+c), установленные предшествующим кодом. При camera!=NULL, ready10542bb3!=0 и special-byte104ce4a3==0: origin=cache10550324..2c, angles=cache1055033c..44, mode10542bc8=0. Если special-byte!=0, выполняет **angles+=cached angles** независимо от camera/ready; origin этим additive путём не изменяется. Если special-byte==0 и camera отсутствует либо ready0, пропускает обе подстановки. Семантическое имя special-byte пока не установлено.

После replace/add, если BYTE10559514==0, устанавливает его1 и вызывает SetViewAngles[101b2694] с уже изменёнными ref.viewangles. Повторный проход при byte1 этот call пропускает. При пропуске replace/add latch тоже не меняется. AttachCam decoder из предыдущего пакета сбрасывает latch и ready; другие writers/lifecycle остаются отдельной задачей.

На общем выходе рассматриваемого блока mode10542bc8 **безусловно обнуляется**, в том числе если camera/ready не позволили применить cache. Здесь нет чтения timers10542bcc/d0/d4, snapshot105431b4..d4, dt-dependent blend или интерполяции между snapshot и attachment. Следовательно, нельзя восстанавливать плавный переход только из названий ранее найденных полей. Это ограниченное утверждение о данном блоке; косвенные consumers/другие участки бинарника не объявлены отсутствующими. Дальнейший проход100af790 ещё изменяет view, поэтому эти cache значения не объявляются окончательной матрицей кадра.

## Что закрыто и что остаётся

Подтверждена цепочка server AttachCam → client pointer/reset → studio attachment cache/ready → view replacement/one-shot SetViewAngles; также CoopCamAnim → client curstate time/sequence и точная утилита VectorAngles. Сохранены необычные zero-vector и sequence255 случаи, не заменены привычными SDK ожиданиями.

Открыты: условия и порядок полного studio/refdef вызова, writers special-byte104ce4a3, frame lifetime attached entity, остальные reset/writers snapshot/timers и их косвенные consumers, фактические model attachment definitions и events, server producers CoopCamAnim, CameraZoom/SetFOV. Полнота game reconstruction и runtime parity не заявлены.

Replay: `python analysis/client-camera-view/capture.py`, затем `write_notes.py`, `verify.py`. Ghidra повторно не нужен; сохранённое Evidence сверяется с C, native ranges — с исходным DLL.
