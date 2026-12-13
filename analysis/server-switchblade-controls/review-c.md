# PASS282 — independent peer review group C

Итог: **фактических расхождений не найдено**. Проверка только статическая; исходный DLL не запускался, авторские файлы не редактировались.

Прочитаны полностью все пять canonical C и native bodies:10079690..100798a6 (534B),10079f50..1007a101 (433B),1007a110..1007a2a9 (409B),1007a2b0..1007a2c8 (24B),1007a2d0..1007a348 (120B). Всего1520байт/404инструкции. Независимый PE mapper сверил исходный SHA256, native byte/hash ranges, source hashes и новый bounded objdump со всем сохранённым instruction stream. Проверены17raw pins,14dependency hashes,404exact instruction points; четыре raw vtable slots не подменены соседством адресов. Nonvirtual hull helper не назван thiscall либо virtual.

Trace: порядок float32(delta+delta)+start сохранён; extendedEnd cached, corner components reread. Проверены Z-fastest восемь углов, fraction ordered<1 и отдельный distance ordered<best с порогом1000000, first-wins равенства, NaN отказ, сумма dy²+dx² затемdz². Fast и closest copy действительно56байт/14DWORD через MOVUPS128/MOVQ64; retval на loop path EAX2, неbool. Alias/input mutation не объявлены безопасными; отдельный отрицательный sqrt CRTcall не искусственно исполнялся.

Primary: future-only JA проходит equality/NaN; нулевой mode сначала sound, затем fresh mode выбирает branch. RNG0/1/2 и внештатные значения приводят к правильным animation и всё равно к deferred player scheduling. Проверены current-owner virtual8 перед записью fresh-owner Think, primary deadline до named animation, fresh mode/time после named для secondary/idle. Weapon Think не подменяет player Think.

Rage: bool EHANDLE не гарантирует privatepointer; два resolver и IsAlive разделены перечитываниями owner. Нет NULLguard для обоих resolve dereferences. Yaw ADDSS180→CVTTSS2SI→одно signedsubtract360→exact360zero→CVTDQ2PS не превращён в modulo; maskedNaN/Inf даёт INT_MIN. Нет собственного timer/sprint gate, named animation или secondary/idle updates. Alternate result2 animation19 отличается от Primary. RNGargs(0,2) реально предварительно PUSH в обеих ветвях; scheduler→Think order совпадает.

RandomRageNeed полный EAX сохраняет без clamp; Toggle меняет лишь BYTE204, targetvirtual198 сохраняет до записи, затем fresh time +double1.5: secondary→primary, отдельное fresh time дляidle. Два самостоятельных чтения не слиты в гарантированный snapshot. b_KnifeStance descriptor type12/count1 отдельно от игровой BYTE-ширины.

Весь fixture source и финальные notes прочитаны. Повторный запуск финальной версии: **PASS1139 normal cases /100576steps /403из404instructions**, плюс2отдельных NULLfaultprobes. Единственный непокрытый CALL10079827 статически разобран, ordinary masked squares не даютnegative. Проверки восстановленного стека/nonvolatile/RET/caller words и14DWORD output корректны; trace oracle выводит ближайший результат из входов, а не только повторяет ветвление native. Подтверждены raw/source bindings финального prepare. Бounded callback mutation и FP/engine/alias limits явно перечислены; нет утверждения runtime equivalence или восстановленных компилируемых исходников.

## Проверенные финальные файлы

- `p282_c.md`: `76e22ab0255494db402b95da1c4d55770ac3fbae325a16e7382b5af8e0110984`
- `p282_c.json`: `589e8b9154079d92a60c9d86f58e7d3de03d80ca3ab4061b5355e8ee8fa12254`
- `p282_c_capture.py`: `030d1b11e6e8d8c81b3c6fa93c33f90f543981a6a4ee2800f4e0ca3c170297ce`
- `p282_c_fixtures.py`: `8a36565107c68529f943839a9c61a5c1d0bb2a1e17fdacb4e93fa03d07c2b4cb`
- `p282_c_fixtures.md`: `2579dbadacccaaca1ed024295a32d403ee9cb2c63a50596e6704406ecf77c8fd`
