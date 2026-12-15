# CCycler family — карта разбора

Статический анализ оригинального серверного `hl.dll`, SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Пакет охватывает десять полных тел: 1152 байта / 311 инструкций.
Это разбор поведения, не внедрение в игру и не восстановленные исходники.

## Где искать нужную часть

| Задача | Входы | Подробный контракт |
|---|---|---|
| Общая настройка модели и обработка отсутствующего имени | 100b3d90 | lifecycle_contract.md |
| Инициализация базового cycler | 100b41f0 | lifecycle_contract.md |
| Варианты CGenericCycler и CCyclerProbe | 100b4440, 100b42f0 | lifecycle_contract.md |
| Save / Restore и поле анимации | 100b4010, 100b3f50 | lifecycle_contract.md |
| Реакция на урон: последовательность или шаг кадра | 100b4620 | actions_contract.md |
| Think и завершение последовательности | 100b4700 | actions_contract.md |
| Use: переключение анимации | 100b49c0 | actions_contract.md |
| Постоянный результат метода slot bch | 100b3e90 | actions_contract.md |
| Независимая сверка байтов и выводов | Все десять входов | review.md, check.py |

## Связи с уже разобранными частями

RTTI-владельцы и таблицы закреплены в
`../server-linked-capability-variants/links.json`: CCycler `101d03f4`,
CGenericCycler `101d0644`, CCyclerProbe `101d088c`. Общий ObjectCaps
`100b3ea0` уже разобран там и не считается новым адресом здесь.

Анимационные зависимости описаны в `../server-animation-state/contract.md`:
`1000e8d0` инициализирует bone controllers, `1000e9e0` пересчитывает
параметры последовательности. Для `1000eda0` искать карточку
`Animating_AdvanceFrameWithElapsedFallback` в FUNCTION_CATALOG.txt и
`../server-studio-events/contract.md`.
Порядок вызовов и повторных чтений сохраняется в подробных контрактах:
получение параметров последовательности не равно обнулению её кадра.

В захваченных таблицах slot130 ведёт к `100bcdc0`, уже разобранному
`Monster_ChangeYawWithIntegerSpeedAndOptionalController`; аргумент Spawn
`168h` означает integer 360. Slot10 ведёт к `1000d3b0`
(`Entity_SetNextThink_DefaultFlag`, `../server-entity-defaults/contract.md`),
slot8 — к `1000e1f0` (`Entity_ScheduleRelative_DefaultFlag`,
`../server-entity-predicates/contract.md`). Эти связи объясняют конкретные
таблицы; виртуальный dispatch для иных overrides не заменяется прямым вызовом.

Базовые Save/Restore `100c1ec0` / `100c19a0` разобраны в
`../server-monster-state/contract.md`, а сериализация — в
`../server-serializer/contract.md`. Локальные методы cycler дополняют этот
слой, не заменяя его и не гарантируя атомарность сохранения.

Собственный descriptor `10216a18` подтверждает имя `m_animate`, смещение
`368h`, тип 10, count 1 и flags 0. Это имя из DLL. Остальные интерпретации
обработчиков нужно читать вместе с их ABI и условиями в подробных контрактах.

## Границы и воспроизводимость

Два файла `*_native.json` содержат полные тела, хеши и supporting pins;
`*_capture.py --verify` повторяет захват из оригинального файла, не запуская
DLL. `check.py` — независимая проверка выбранных инструкций и связей.
`verification.json` фиксирует проверки интеграции и сохранности прежних REVIEW.

Наличие классов в DLL не доказывает их использование на конкретных картах.
Присвоение имени обработчику по виртуальному слоту отделяется от настоящих
RTTI/descriptor строк. Полная динамика engine callbacks и эквивалентность
будущей игровой реализации не проверялись. Ресурсы и код игры не менялись.
Проценты покрытия относятся только к сохранённому декомпилу; актуальные
счётчики находятся в `decompiled/PROGRESS.json`.
