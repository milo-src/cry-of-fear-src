# PASS277 — small identity native fixtures

PASS: 142 случая / 330 шагов / все 8 инструкций четырёх полных тел (27 байт). Entries: 1003f5f0, 1003fc60, 1003fd20, 100402a0.

`fixtures_identity.py::run()` использует оригинальные decoded instructions из `audit-identity.json` (portable: `audit-identity.json`) и SHA-pinned interpreter `server-customdecal-senders/native_vm.py`. Проверяются точные RET 4, RET 0, RET cleanup, полный EAX, ignored receiver/arguments, сохранность памяти и non-result registers; для MOV/RET — flags, для OR — raw result со всеми одиночными bits и их дополнениями. Внешних calls в этих четырёх телах нет.

Factory 1003f530 и оба export thunks полностью прочитаны статически, но fixtures их не исполняют. Native caller windows в audit не становятся full-body fixture coverage. DLL не загружается, игровая эквивалентность не заявляется.
