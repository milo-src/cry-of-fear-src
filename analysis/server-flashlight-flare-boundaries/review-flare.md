# PASS277 — независимая проверка sender1003e780

Проверены `audit-flare.json`, `p277_flare_capture.py`, `fixtures_flare.py`, полный canonical C и весь native диапазон `[1003e780,1003e943)`: 451 bytes / 106 instructions. Семантических ошибок не найдено. Оригинальная DLL не запускалась; файлы автора не менялись.

Независимая PE-проверка подтвердила SHA256 исходной DLL `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, все451 bytes и native SHA256 `2310a3f33aca714d509acc48350ff2d3f44c1d23fb1255a738fc034c17883d05`, canonical C hash, все106 записей инструкций после повторного objdump, шесть literal pins,13 точных semantic points и hashes support sources. Скрипт capture действительно сверяет непрерывное покрытие инструкционных байт с независимым PE mapping, включая завершающие tail JMP и nonlit RET.

## Подтверждённое поведение

- Один начальный full DWORD guard `[initial pev+248]==1`. Значения10001h/другие ненулевые не равны1. После внешних callbacks guard не повторяется. Нет собственного state write. На отвергнутом пути полный EAX остаётся исходным pev, ESI восстанавливается, plain RET.
- Ровно пять сообщений в порядке `aurora/signal.aur`, `aurora/blacksmoke.aur`, `aurora/flare_sparks.aur`, `aurora/flare_glow.aur`, `aurora/flare_extinguish.aur`. Последнее extinguish присутствует даже при исходном state1; не заменять предполагаемым исправлением.
- Каждый MessageBegin получает `(2,fresh [10226490],NULL,NULL)`. После Begin перечитывается M.pev и edict, затем IndexOfEdict. В WriteShort передаётся полный EAX индекса; narrowing принадлежит engine writer. После индекса: WriteString(effect), WriteByte(0), WriteString(`models/weapons/flare/w_flare.mdl`), WriteShort(0), MessageEnd.
- Импортные slots проверены против native: Begin10223000, End10223004, Byte10223008, Short10223010, String10223020, IndexOfEdict10223064. Каждый indirect call читает текущий slot; ID/pev не кешируются на всю серию.
- Caller cdecl cleanup объединён: ADD ESP,40h на1003e80f после второго WriteShort(index); ADD ESP,48h на1003e8a7 после четвёртого Begin и загрузки свежего pev; ADD ESP,40h на1003e937 после последнего Short(0). Далее POP ESI и **JMP DWORD PTR [10223004]**, не CALL и не jump table. Последний MessageEnd возвращается напрямую первоначальному caller, сохраняя собственный EAX. Не добавлять лишний return address или cleanup.

## Fixtures и границы

Повторный запуск fixtures: PASS **240 cases / 6336 interpreted steps / all106 instructions**. Проверены exact-state guard, high-bit/full EAX индекса, свежие message ID/pev/edict при мутациях Begin/End, отсутствие повторного state gate, все пять payload порядков, замена End IAT перед финальным tail JMP, восстановление saved registers/ESP и возврат через исходный sentinel. Сценарий tail корректно моделирует отсутствие дополнительного return address. Единственная непройденная область — внешнее исполнение engine/network/client; mocks это не доказывают.

Fixtures читают инструкционный список из evidence JSON: самостоятельный runner закрепляет исторический VM hash и форму тела, но не перечитывает PE. Поэтому доказательная связка требует capture/проверки evidence bytes и инструкций — выполнено здесь независимо и должно сохраняться в packet verifier. Это ограничение standalone runner, а не найденное несоответствие native семантике.

Принадлежность CFlare и реальная достижимость sender не доказаны данным телом или fixtures. Название модели и aurora resources не являются RTTI/caller доказательством. Утверждение capture о raw E8/E9 scan не воспроизводилось этим review; его нельзя расширять до отсутствия indirect callers. Дополнительного REVIEW/primary зачёта review не создаёт.
