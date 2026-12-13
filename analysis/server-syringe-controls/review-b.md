# PASS281 — независимая проверка CSyringe Frame и Idle

Вердикт: фактических расхождений не найдено. Проверены оба полных canonical C и оригинальный native, отчёт, capture и полный код fixtures; авторские файлы не изменялись. Оригинальный hl.dll только читался, не загружался и не исполнялся.

## Независимая привязка

SHA256 оригинала: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Собственный PE32 mapping и новый objdump подтвердили диапазоны `[1007abc0,1007afbd)` и `[1007b700,1007b795)`: 1 170 байт, 284 инструкции. Все bytes/native SHA256, canonical C SHA256, один raw literal, восемь dependency pins и 49 адресных checkpoint совпали. Чужой capture, перезаписывающий JSON, не запускался.

## Семантические проверки

Frame сохраняет исходного owner для начальной скорости и JustJumped, затем использует доказанные свежие чтения owner. Состояние 2 блокирует собственную анимацию, но не сбрасывается. Reload, строгие ordered timing gates, различия нулевой и NaN скорости, последовательные jump/start/loop/stop ветви и общий ItemPostFrame сохранены. Не добавлены отсутствующие проверки W140/W178/W1d4/W1fc. Motion start пишет половинную длительность в primary и полную в sequence deadline, без выдуманного изменения secondary или idle. Loop и stop имеют разные записи deadline. Порядок state и deadline stores соответствует машинному коду.

Для обоих тел подтверждён staging sequence до GetModelPtr: сам GetModelPtr получает один явный аргумент, а duration — model и заранее сохранённый sequence. Native ABI, thiscall/cdecl cleanup и callback freshness описаны правильно; неверные аргументы из C не перенесены в контракт.

Idle читает свой deadline после clock helper, три future-only JA проверки допускают equality и NaN, а state должен быть ровно нулевым. Первое и второе чтения времени различаются; primary и secondary сравниваются с общим вторым snapshot. FADD выполняется до итогового FSTP. Отчёт правильно ограничивает утверждение о точности: известный duration helper уже возвращает float32 через ST0. Прямой вызов Idle в fixture не доказывает его штатную достижимость для syringe id8.

## Повторный запуск fixtures

Независимый запуск `python -X utf8 analysis/local/p281_b_fixtures.py`: PASS, 767 случаев, 26 238 шагов, 282 из 284 инструкций (Frame 497 случаев, Idle 270). Единственные отсутствующие инструкции — CRT CALL по адресам `1007abfe` и `1007aea2`; оба пути полностью прочитаны статически. Их ordered-negative predicate и ограничение masked-FP входов раскрыты явно.

Прочитан весь код модели и проверок. Используются исходные декодированные инструкции с явными внешними mocks; входные матрицы и adversarial callback mutations не объявлены реальным engine поведением. Контролируются полный EAX общего кадра, nonvolatile registers, stack cleanup, фактический RET, следующий caller DWORD и баланс ST0. Ограничения Python float64 вместо extended80, controlword/FP exceptions, signaling NaN, внешних методов и runtime parity честно указаны. Замечаний к границам покрытия нет.

## Зафиксированные версии файлов

- `p281_b.md` — `8503550cbf6eb33473effdaeaedb4cfe8e7e7fd11550d2da0239e29777c12107`
- `p281_b.json` — `38f1722dfd799f729c7427ebb62afb5575b7645d5827a2bcd7028678e5260ebf`
- `p281_b_capture.py` — `477fcfd6a5994a7895dc3f03a56a7bacaafc13251be5fa1bb7c5644c0264b5fb`
- `p281_b_fixtures.py` — `ff154b189a711ed3065cf869456b6e7ec1bb66e456115d541fc38dbb220f2122`
- `p281_b_fixtures.md` — `a8d7e2bcfec83fd04e13b2c761905461fd7217c9f4501e2134b654892ccfb05a`
