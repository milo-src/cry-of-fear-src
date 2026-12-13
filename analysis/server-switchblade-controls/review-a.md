# PASS282 — независимый peer review группы A

Вердикт: фактических расхождений не найдено. Все пять полных canonical C, все304 оригинальные native инструкции, отчёт, capture и fixture source прочитаны. Авторские файлы не изменялись. DLL читалась только как данные; game/runtime/ресурсы не запускались.

Оригинальный PE SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Независимый section mapping и fresh objdump подтвердили все1231 bytes, native/source hashes,33 raw pins,14 dependency hashes и304 exact instruction checkpoints:

| Entry | End exclusive | Bytes | Instructions |
|---|---|---:|---:|
| 100792e0 Deploy | 10079557 | 631 | 163 |
| 100798b0 ItemInfo | 10079910 | 96 | 20 |
| 10079920 Holster | 1007998b | 107 | 26 |
| 10079ea0 Precache | 10079f50 | 176 | 47 |
| 1007a360 Spawn | 1007a43d | 221 | 48 |

Подтверждённые существенные детали:

- Deploy использует signed bands P1f08: <2,2..5,6..8,>=9. Cached W1f8 и native V.body114 обновляются независимо, body sender вызывается только при отличии model body. Поле114 закреплено как body, не skin. Raw Save descriptors b_KnifeStance204 и m_iBloodAmount1f8 и семь actual vtable bindings совпадают с PE.
- После WeaponBody sender правила и mode читаются заново. Полный EAX rules выбирает player model; low BYTE mode выбирает sequence/sample. UCOMISS/LAHF/TEST44/JNP подавляет sound только при ordered exact1.0; NaN допускает его. После sound branch/model/sequence не пересчитываются. Общий Deploy получает шесть DWORD, RET18h и полный EAX сохраняются, предварительные записи при failure не откатываются.
- ItemInfo действительно пишет десять DWORD и оставляет output+24 нетронутым. RET4, EAX1, wrapping classname pointer и alias-output описаны правильно; весь массив ошибочно не обнуляется.
- Holster выполняет DEC modulo32, затем signed clamp уже после wrap. INT_MIN становится INT_MAX, а не0. Animation предшествует fresh time/owner чтениям, P308 store следует после POP ESI. Нет invented Think reset или собственных weapon timer stores. Остаточный EAX=P.
- Precache сохраняет десять cdecl аргументов до cleanup40; custom view читается перед cleanup, custom world после view callback. POP ESI предшествует второму pooled call. Argument rewriting pooled adapter, fresh rules и разные остаточные EAX отражены корректно.
- Spawn читает custom world после virtual Precache, устанавливает ID6, затем SetModel и clip sentinel−1 до FallInit. Нет syringe-подобного чтения frags или записи default ammo. После FallInit CMP W110 управляет ветвью через последующие MOV. No-progress loop действительно использует zero flags SUB literal−S; W174 проверяется лишь после выхода. Default world handle W10c и renderfx99 сохраняются независимо от выбранной custom model.

Полностью прочитаны oracle assertions и внешний mock dispatch. Повторный запуск `python -X utf8 analysis/local/p282_a_fixtures.py`: **PASS2474 cases /124059 steps /304 из304 instructions**. По телам2111/72/197/56/38. Один Spawn case выполняет обратный переход и останавливается на следующем loop entry; ему не приписан normal RET. Остальные2473 cases проверяют callee-saved регистры, ESP, return sentinel, caller canary и явное снятие return address/RET4. Immutable VM SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6` сверён; локальные ADDSD/CVTPD2PS не подменяют branches reconstructed-C моделью.

Пределы заявлены корректно: real body/animation senders, engine/model/sound calls, common Deploy/FallInit — explicit mocks; finite callback mutation cases не означают произвольную конкурентность или реальное штатное поведение helpers. Не доказаны FP traps/arbitrary rounding/signalling NaN payload, rendering/resource parity, invalid-memory безопасность либо termination отдельного loop. Полное instruction coverage этих пяти wrappers не означает готовность восстановленных исходников к сборке. Дополнительного primary credit этот review не создаёт.

## Замороженные файлы

| Файл | SHA256 |
|---|---|
| p282_a.json | 960233480c866d0e1d059d3f1ebead7e576faaa6a3a81f56b30ac044f76fd21c |
| p282_a.md | b83e1b06afd505b0bb521c425fb9f4e29be4f028da63fc3efeb2f3d10039fe01 |
| p282_a_capture.py | 4b2e0836be2ca4149a283a56912b5a6dbcefb7bc58cda72bac4ab2bab42b7a57 |
| p282_a_fixtures.md | 51632e2f01bcb9bba4841c6e9f0d00618667c895c8dac2c9058e5b6c3cecbd02 |
| p282_a_fixtures.py | 6b411feddf10c5a75112c12803a8b30243b1de70efe219aa783f59c8c2528a0f |
