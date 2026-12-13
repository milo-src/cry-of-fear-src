# PASS277 — independent review четырёх frame bodies

Прочитаны полностью `audit-frame.md`, JSON и все сохранённые C/native инструкции четырёх тел: 1003f850 (1035 байт), 1003fd30 (477), 1003ff10 (246), 10040210 (144), всего 1902 байта / 469 инструкций. Отдельный PE32 section mapper независимо сопоставил каждый native byte/hash, все четыре canonical C SHA и восемь raw pins с исходной DLL. Авторские файлы не изменялись.

**Вердикт: фактических расхождений в статическом контракте не найдено.**

ItemPostFrame корректно сохраняет первоначальный XY speed и первоначальный owner для JustJumped, заново читает owner у следующих стадий, использует отдельный повторный speed только внутри loop и не заменяет им entry local для stop. Start/loop/stop не образуют switch: callbacks и отрицательная duration способны провести исполнение через несколько блоков. COMISS/JBE и COMISS/JB правильно различены для equality/NaN. Особая UCOMISS→LAHF→TEST AH,44→JNP ветка пропускает loop animation только при ordered zero, а не при NaN. Два CRT sqrt CALL остаются статическими альтернативами.

Все duration sequences действительно заранее кладут weaponanim на стек, затем вызывают GetModelPtr с единственным edict; ADD ESP4 оставляет sequence для второго cdecl вызова 1000f390(model,sequence). Это не двухаргументный GetModelPtr. Jump-enter primary timer применяет double 0.5 после промежуточного округления duration в float32, остальные frame deadlines используют ADDSS. Idle отличается x87 FADD без caller промежуточного float32 store duration; эти различия сохранены.

Melee использует один time snapshot для обоих early timer guards, JA пропускает unordered/equality, назначает callback после scheduler и перечитывает owner. Native Line NaN пропускает hull, но затем отвергается повторным hit gate; Hull NaN не устанавливает BL. Hull ordered hit даёт animation10 независимо от private hit, line ordered hit без private — animation11. Resolver — PEntityOfEntOffset(0), не index lookup. Три deadlines записывают один вычисленный float32 now+1. Damage здесь не наносится.

Spawn точно сохраняет flags от CMP через MOV до JNE; script loop использует flags SUB, поэтому zero computed offset может зациклиться. CVTTSS2SI выполняется перед JA и не меняет integer flags; для NaN default100, для положительного overflow masked INT_MIN, для положительной дроби меньше1 получается0. Private1f4 правильно назван native m_iDefaultAmmo, а не battery. Custom SetModel не изменяет неизменный default literal, записываемый в strwmodel10c. Завершение — tail JMP FallInit.

Ниже review дополнен после заморозки fixtures. Полный static review не объявляет target execution, whole-game equivalence, новый разбор inherited callbacks либо восстановление компилируемых исходников.


# Финальный review frozen fixtures

Полностью прочитаны `fixtures_frame.py` и `.md`, повторный запуск завершился PASS: **517 случаев / 27 474 шага / 467 из 469 инструкций**. Распределение нормально завершённых случаев: Frame248, Melee99, Spawn72, Idle97; дополнительный 517-й случай Spawn остановлен после доказанного zero-string backedge и не выдаётся за successful return. Единственные непокрытые инструкции — CRT CALLs `1003f88e` и `1003fb28` после ordered-negative суммы квадратов. Остальной coverage включает native RET либо точно проверенную границу tail JMP FallInit; callee FallInit не исполняется.

Загрузка bounded ASM проверяет каждый байт независимым PE mapper перед интерпретацией; тексты инструкций не заменяются игровой C-логикой. Локальные расширения реализуют необходимые JB, double operations, FADD и tracking FSTP. Exact decoded steps управляют ветвлением и stores. Предикаты в проверочных assertions являются ожидаемыми результатами, а не исполняемой заменой native bodies. Mocks явно отделены и контролируют ABI, последовательность событий, stack arguments и намеренные callback mutations. Все normal cases проверяют sentinel, caller word и nonvolatile/stack state. Unmasked exceptions, NaN payload, MXCSR/FTZ/DAZ и hardware x87 extended precision не моделируются, что честно указано.

Дополнение Idle о реальном duration helper независимо подтверждено чтением полного оригинального `1000f390..1000f3d8` и canonical C: CVTDQ2PS → DIVSS → MOVSS `[ebp+8]` → FLD `[ebp+8]` либо FLDZ. Поэтому собственный x87 FADD Idle не доказывает отличие штатного результата от frame только отсутствием caller FSTP: callee уже сужает duration в float32. Более точный ST0 остаётся только гипотезой подменённого callback. Fixtures используют конечные точно представимые dyadic значения и не заявляют эквивалентности аппаратной extended precision.

Фактических ошибок или завышенных coverage/runtime утверждений после этого уточнения не найдено. Review frozen; авторские и исторические файлы не изменялись.
