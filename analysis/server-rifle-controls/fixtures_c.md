# PASS285 C — границы instruction fixtures

Запуск: `python -X utf8 analysis/local/fixtures_c.py`. Target DLL только читается. Fixture закрепляет SHA оригинала, raw ranges, все canonical C/dependency hashes и заново декодирует objdump; interpreter использует только фактически подтверждённые инструкции. Historical `analysis/server-customdecal-senders/native_vm.py` загружается с SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`, не изменяется. Local subclass добавляет нужные MOVSD/ADDSD/CVTPD2PS, JAE и SHUFPS/MOVUPS semantics.

Результат: **967 cases, 33 062 interpreted steps, 7 полных native bodies / 1 998 B, 470/470 инструкций, 0 uncovered**.

| Entry | Начальных cases |
|---|---:|
|10065fe0 DoReload|254|
|100664b0 InsertBullet|216|
|10067b90 RifleEjectBrass|38|
|10067d80 SecondaryAttack|361|
|10067fa0 ScriptedStart|40|
|10068120 ScriptedStop|50|
|10068210 SuicideShot|8|

Empty SuicideShot дополнительно исполняет полный Stop через native JMP; это не отдельный initial case. Конечный RET явно снимает return address, проверяется PC sentinel, ESP8004, untouched caller word, EBP/EBX/ESI/EDI. RET считается исполненной инструкцией, а не только достигнутым mnemonic.

Oracle проверяет отдельные контрактные expectations, а не вызывает повторную Python-копию целого игрового метода. DoReload матрица включает signed clip extremes, negative/zero reserve, BYTE stop и double deadlines; callbacks меняют owner/time/gates/Think после решения. InsertBullet тестирует wrap32, indexed address wrap, unconditional transfer, RandomLong+95, after-RNG owner и combined cdecl24+RET4 cleanup. Brass проверяет NULL/zero/nonzero rules, exact P2814==1, discarded eye-vector, fresh globals/weapon pev, separate float32 arithmetic, NaN/Inf classification. Melee проверяет три deadline gates, BYTE106/соседний BYTE107, NaN stamina и SIMD16-byte deadline write. Scripted paths проверяют all sound choices plus out-of-contract RNG values, callback state publication, owner freshness, LAHF NaN gate, pooled handle wrap, loaded negative clip, hidden vector output и empty tail path.

External calls замещены явными mocks с конкретным callee cleanup: scheduler RET4; weapon animation RET0c; named player sequence RET8; hint RET8; Killed RET8; player104/228 hidden-output RET4. RNG, MakeVectors, TabulateAmmo, network/audio/fade/shake/rules helpers не исполняются как native. Моки фиксируют call packets и разрешают запланированные mutations. В частности, real MakeVectors/trigonometry и real multiplayer policy не проверяются; заданные vectors/rules outputs нужны для контракта вызывающего тела.

Число470 означает покрытие адресов текущими cases, не exhaustive proof. Нет engine execution, allocation lifetime/invalid-pointer safety proof, serialization/network frontend, runtime scheduler, оригинального ABI на реальном CPU, MXCSR exception/rounding/DAZ/FTZ model или NaN payload equivalence. FP NaN checks сравнивают классификацию, не payload. Нет теста rendering/RTX и изменений игровых ресурсов.

Для portable packet можно скопировать fixture без изменений вместе с JSON как `audit-c.json`; loader поддерживает такое имя. ROOT определяется через parents[2], историческая VM остаётся read-only pinned dependency. Путь оригинальной DLL зафиксирован для локальной статической проверки; это не упакованный executable test.
