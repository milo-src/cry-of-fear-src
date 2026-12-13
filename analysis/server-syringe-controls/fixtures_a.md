# PASS281 A — bounded actual-instruction fixtures

Запуск: `python -X utf8 analysis/server-syringe-controls/fixtures_a.py`; JSON `audit-a.json` должен находиться рядом. Capture отдельно: `python -X utf8 analysis/server-syringe-controls/author_capture_a.py`. ROOT определяется через parents[2]. DLL читается как PE data; загрузки/исполнения целевого кода нет.

Результат **PASS: 233 случая / 7695 шагов / 169 из169 инструкций**, пять полных native bodies /697 байт. По телам: Deploy73, GetItemInfo24, Holster7, Precache55, Spawn74. Один Spawn case намеренно bounded: выполнены начало и одна итерация zero-handle loop, включая взятый JE backedge; остановка до следующей итерации. Не утверждается, что этот case вернулся. Все остальные232 cases проходят actual RET/RET4 с проверкой callee-saved регистров, caller sentinel и следующего DWORD.

Перед моделированием независимо сверяются исходный PE SHA256, PE32 section mapping, полные native bytes/SHA256, fresh objdump instruction records, C hashes и22 raw pins. Подключается immutable `analysis/server-customdecal-senders/native_vm.py` SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`; локальный подкласс добавляет только отсутствующие ADD double и conversion double→float32, не редактируя исторический VM.

Mocks допускают только явно названные внешние границы: ProFont10119810, rules virtual20, DefaultDeploy1011c1a0, animation virtual198, модели10116990/10116940, sound10116a30, virtual Precache, engine SetModel и FallInit1011d150. Пуловый adapter mock воспроизводит известную перезапись argument slot. Неизвестный call — ошибка. Проверяются точные stacks/order, полный возвращаемый EAX, custom/fresh reads, уничтожение volatile registers, BYTE latch и индексы. Mutation probes являются контролируемыми adversarial changes, не заявлением о штатных эффектах каждого helper.

Spawn NaN/Inf/overflow обрабатываются при обычных masked SSE exceptions: CVTTSS2SI выполняется даже на rejected branch, но unordered результат затем заменяется1. Holster model использует host binary64 и явное float32 округление; не моделируются альтернативные rounding modes, немаскированные exceptions, payload signalling NaN и полный hardware status. Captured original instructions, а не Python C-реконструкция, принимают branch decisions.

Не исполняются реальный FallInit/Deploy/ProFont, файлы ресурсов, engine audio/rendering, player state consumers или script infinite-loop environment. Набор не доказывает полную runtime эквивалентность либо готовность исходников к сборке. Подробный native контракт находится в audit-a.md.
