# PASS281 — независимая проверка группы A

Вердикт: расхождений между пятью полными canonical C, оригинальными native телами, отчётом и ограниченной instruction-моделью не обнаружено. Авторские файлы не изменялись. DLL читалась только как PE data; целевой код не загружался и не исполнялся.

## Область и происхождение

Оригинал: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

Полностью прочитаны все пять `decompiled/server/partial-pass/functions/0xADDRESS.c`, полные native инструкции и соответствующие разделы `p281_a.md`. Независимо проверены PE section mapping, bytes/SHA256, свежий objdump, source hashes, 22 raw pins и 12 dependency hashes. Это 697 байт / 169 инструкций:

| Entry | End exclusive | Bytes | Назначение |
|---|---|---:|---|
| 1007a670 | 1007a70b | 155 | Deploy |
| 1007aa00 | 1007aa67 | 103 | GetItemInfo |
| 1007aa70 | 1007aaac | 60 | Holster |
| 1007afc0 | 1007b03e | 126 | Precache |
| 1007b600 | 1007b6fd | 253 | Spawn |

Пять slot bindings к CSyringe подтверждены закреплёнными DWORD: vptr101bbb70, +144/+13c/+14c/+30/+2c соответственно. Полный класс и остальные методы этим review не закрываются.

## Проверенные существенные детали

- Deploy сохраняет owner/id до resets, устанавливает BYTE hint latch до ProFont callback, затем свежий rules selector проверяет полный EAX. Общий Deploy получает шесть DWORD, снимает24 байта, а wrapper сохраняет полный EAX. ProFont не переименован в TextMsg; неизвестный индекс hint не объявлен безопасным.
- GetItemInfo вычисляет classname pointer до загрузки output и сохраняет точный порядок одиннадцати DWORD stores. RET4 и полный EAX1 верны, запрет alias или дополнительная запись W168 не выдуманы.
- Holster имеет обычный RET без явного stack argument. Float32 now расширяется до double, прибавляется0.5 и округляется обратно; deadline записан до W78=0 и animation callback. Нет вывода о CancelThink или обнулении pev.nextthink. Возвращаемый EAX callback не нормализуется.
- Precache держит пять cdecl аргументов до общего cleanup20, читает custom view после calls, затем fresh custom world. ESI восстанавливается до второго pooled call. Перезапись argument slot pooled adapter и его tail semantics учтены как известная зависимость. Условия остаточного EAX при NULL rules, нулевом callback и police precache совпадают с native.
- Spawn engine cell10222f50 соответствует SetModel при подтверждённой базе10222f48. После SetModel перечитывается pev; frags=V168 и renderfx=V160 закреплены native ENTVARS descriptors. COMISS исполняется до CVTTSS2SI, затем JA использует сохранённые integer flags: positive fractions дают0, overflow/+Inf дают80000000 при masked exceptions, NaN конвертируется, но затем заменяется1. FallInit является CALL с продолжением и свежими последующими чтениями.
- Spawn script loop проверяет flags SUB literal−S, а не повторно W110. При нулевой разности custom W174 ещё не доступен и не обеспечивает выход. MOV W158/W15c не меняют flags предыдущего CMP. Финальный W10c использует default world model даже после custom SetModel; EAX остаётся указателем G.

## Проверка instruction fixtures

Полностью прочитаны `p281_a_capture.py`, `p281_a_fixtures.py` и описание ограничений. Повторный запуск `python -X utf8 analysis/local/p281_a_fixtures.py` дал **PASS: 233 случая / 7695 шагов / 169 из169 инструкций**. Распределение: Deploy73, GetItemInfo24, Holster7, Precache55, Spawn74.

Fixtures принимают решения по реально декодированным native инструкциям, а не только по переписанной функции Python. Исторический VM закреплён SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`, не изменяется; локально добавлены ADDSD/CVTPD2PS. Проверены oracle assertions, explicit call mocks, callback mutations, caller-stack checks, callee-saved регистры и полные EAX. Один Spawn case намеренно останавливается после фактически выполненного JE backedge: normal return ему не приписан. Остальные232 cases проверяют RET/RET4, return sentinel и следующий caller DWORD.

Models/sounds, rules, ProFont, DefaultDeploy, animation, SetModel и FallInit остаются explicit mocks. Проверка не исполняет эти зависимости и не доказывает их внутренние resource/runtime эффекты. Контролируемые mutation probes не означают, что callbacks обычно выполняют именно такие изменения. Float tests ограничены обычными masked SSE exceptions и указанным host binary64/float32 округлением; не подтверждают arbitrary MXCSR, signalling-NaN payload, unmasked exceptions или полную аппаратную эквивалентность. Один bounded loop не доказывает termination. Полное покрытие этих169 инструкций не является процентом восстановленных компилируемых исходников.

## Проверенная замороженная редакция

| Файл | SHA256 |
|---|---|
| p281_a.md | 534417ee52eadb72d183069185ae4916aab22d7ae937c3acbe6a356d9ff36690 |
| p281_a.json | 80fcd2ed0325df2b0c289cc4b1708141bcf469b031e94b50789bda85e18080fa |
| p281_a_capture.py | df6289488f8a60d2445ec4c4610452a658827d9265e19065b2b3b7b558dcd5ab |
| p281_a_fixtures.py | 9cda5c28a3c7432f101a5d02fc8f27bcfd3064fe57dac1f616900e5cf6687698 |
| p281_a_fixtures.md | 5114fbe5a79e5dc53516c58a01f69716c66b420051e35f7b3e7e3471e30b7504 |

Новых primary REVIEW этим независимым review не добавляется. Исторические пакеты, центральный справочник, игра и ресурсы не изменялись.
