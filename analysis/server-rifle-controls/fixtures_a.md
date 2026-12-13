# PASS285 A — bounded original-instruction fixtures

Запуск из корня: `python -X utf8 analysis/local/author_capture_a.py`, затем `python -X utf8 analysis/local/fixtures_a.py`. Capture выполняет только статический PE/objdump read; fixture не загружает DLL.

Финальный результат: **PASS 1 372 случая / 49 885 шагов / все335 инструкций** пяти полных native bodies /1396 bytes. Deploy439, Fidget573, Holster245, Precache49, Spawn66. Один из Spawn cases намеренно ограничен после настоящей no-progress backedge: при string-pool base равном inventory literal W110 остаётся0; case не объявлен успешно вернувшимся из полного тела.

Привязка независима от доверия JSON: fixture повторно отображает оригинальный PE, проверяет SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, все native bytes, canonical C SHA,61 raw pins и новую bounded objdump последовательность. Затем выполняются декодированные оригинальные инструкции. Общий VM `analysis/server-customdecal-senders/native_vm.py` имеет immutable SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6. Локальный subclass добавляет только SETE, ADDSD и CVTPD2PS; исторический VM не изменён.

Проверки включают:

- Deploy sentinel−666, exact666 state normalization, сохранение соседних BYTE, hint-before-rules, full EAX, NULL/nonzero rules, police bypass latch, first-deploy sequence19, wrapping индексы без bounds, mutation owner/id/state после hint и отсутствие повторных reset.
- Fidget три future-only таймера с equality/NaN, отсутствие tertiary gate, state gates, первый draw0..599 до iron/raised, второй draw0..2, три animation варианта и неожиданный RNG output, свежий raised после первого draw и отсутствие повторной проверки прежних gates.
- Holster conditional Think clear, fade args и ordered exact10/NaN fuser3, double+.5→float32, raised-before-PostZoom, exact CameraZoom666+Byte0+Byte0, HoldBreath destination8, release sound ABI и последовательность owner rereads. Callback rearming намеренно остаётся видимым: caller не сбрасывает flag повторно.
- Precache точный порядок13 обязательных resource calls, optional custom/police calls, zero/full shell result, сохранение W20c до следующей модели, свежие custom/R reads и восстановление ESI до rules-call.
- Spawn old weapon id на SetModel, свежий cached pev после callback, ammo fractions/NaN/Inf/overflow, sentinel−2, BYTE13c и сохранение BYTE107/body, script/override, tail FallInit и bounded no-progress loop.

Все обычные пути проверяют EBP/EBX/ESI/EDI и исходный ESP, sentinel return address, соседний caller DWORD; native RET выполняется как pop4 с проверкой конечного ESP/IP. Spawn сначала проходит настоящий E9 до внешнего FallInit boundary, проверяет тот же стек/nonvolatile state, затем mock возвращает полный EAX. Интерпретатор не добавляет несуществующий собственный RET Spawn. FPU depth должна остаться0, RNG scripts полностью потребляются. Expected field/event assertions написаны отдельно от interpreter. Ограниченный цикл исключён из утверждения о balanced return.

Внешние mocks: hint100f3d90 (два stack DWORD/RET8), gamerules virtual20, общий Deploy1011c1a0 (6DWORD/RET24), animation198 (3DWORD/RET12), RNG, Fade, PostZoom10066f60, engine messages, EmitSound, resource wrappers, virtualPrecache, SetModel и FallInit. Они clobber EAX/ECX/EDX и соблюдают соответствующий cleanup. Resource pooled wrapper моделирует переписывание своего caller-аргумента, как ранее разобранный native adapter. Callback mutations — искусственные тесты caller freshness, не утверждение, что штатные helpers обязательно изменяют эти поля.

Никакой реальной отправки сообщений, загрузки ресурсов, проигрывания звука, показа подсказки или PostZoom implementation здесь не исполняется. Masked floating-point flags и явные float32/double округления моделируются, но не полный MXCSR/x87 control state, signaling-NaN traps, NaN payload, FTZ/DAZ или немаскированные исключения. Нет runtime validation произвольных невалидных pointers, потоков, heap lifetime или клиентского renderer. Полное static body coverage и335 model-instruction coverage не равны полной игровой эквивалентности и не означают готовые исходники.
