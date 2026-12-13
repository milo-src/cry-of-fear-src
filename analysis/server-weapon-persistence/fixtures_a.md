# PASS280 — group A native instruction fixtures

Запуск: `python -X utf8 analysis/server-weapon-persistence/fixtures_a.py`. Переносимый скрипт ищет `audit-a.json` рядом с собой; ROOT — parents[2]. Capture выполняется отдельно: `python -X utf8 analysis/server-weapon-persistence/author_capture_a.py`.

Результат **PASS: 10 255 случаев / 205 010 шагов / 300 из 300 инструкций**, десять полных тел / 720 байт. Каждый Restore имеет 1026 случаев, каждый Save 1025. Пять пар проверены по индивидуальным оригинальным диапазонам; параметры меняются лишь в fixture inputs и oracle, не в исполняемых инструкциях.

Перед исполнением модели проверяются оригинальный PE SHA256, PE32 section mapping, все body bytes/SHA256, свежий objdump против всех JSON instruction records, десять C hashes и 25 raw pins. Импортируется immutable `analysis/server-customdecal-senders/native_vm.py` с SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`. Подкласс добавляет только наблюдение reads/writes и внешние call mocks; instruction semantics общего VM не меняются. Оригинальный DLL не загружается и не исполняется.

Матрица использует четыре parent EAX, четыре serializer EAX, четыре targetname DWORD, два classname и восемь независимых комбинаций замены caller context, M.pev и global G внутри parent mock. Дополнительно при early fail удаляются M/V/G из mapped model memory; успешный Restore также проходит без этой памяти. Ненулевые high-bit результаты не нормализуются. Нулевые handles, high-bit handles и wrapping pool addition проверены без подмены на строковый поиск. Recorded reads подтверждают точный порядок V→G→targetname→S→optional classname. Native writes ограничены собственным stack frame.

Явные mocks: parent Restore1011e7a0/Save1011ede0 с RET4, generic reader10117010 с RET16, writer1011adc0 с RET20. Они фиксируют полный thiscall ABI и могут по настройке менять caller slot или object/global pointers. Эти изменения являются adversarial probes, не утверждением о штатных эффектах родителя. Каждый normal return применяет actual RET4 и проверяет ESP, EBP, EBX, ESI, EDI, return sentinel и следующий caller DWORD. Неизвестный external call приводит к ошибке.

Это проверка только полных wrapper bodies. Реальные parent/serializer internals, field payload encoding, overlapping-field replay, сохранение файлов, engine memory faults и runtime восстановление объектов не исполняются. Overlap Bomb доказан raw descriptors и существующим serializer contract, а не данным mocked serializer. Покрытие 300/300 не доказывает все возможные внешние состояния или готовность восстановленной игры.
