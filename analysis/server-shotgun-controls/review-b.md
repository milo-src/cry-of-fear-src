# PASS283 — independent peer review B, CShotgun frame controls

Вердикт: фактических расхождений не найдено. Полностью прочитаны все четыре canonical C, все native инструкции, audit, capture и весь fixture/oracle: Fidget1006cc00, Frame1006d3e0, AimToggle1006eb70, Idle1006ec30. Объём2776 байт /661 инструкция. Авторские и исторические файлы не изменялись, capture не запускался для перезаписи; исходная DLL не загружалась и не исполнялась.

## Независимое доказательство оригинальных байтов

Собственное PE32 отображение подтвердило SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, все четыре полных native ranges/byte hashes, canonical C hashes и inclusive source bounds. Свежий objdump для каждого тела совпал со всеми661 JSON instructions. Проверены11 raw constants/literals,18 dependency pins и93 точных instruction checkpoints. Собственные19 overrides CShotgun и actual parent отдельно проверены в p283_peer_identity.md; четыре проверяемых entry соответствуют slots1d4/158/1ac/1c4.

## Семантические результаты

Fidget сохраняет единственный time snapshot, три future-only JA gates допускают masked NaN; first RNG exact50, затем fresh iron byte, второй RNG0..2 и sequences11/12/13. Третий argument варианта2 действительно получается из арифметического EAX0. Собственные deadlines не записываются.

Frame разобран целиком, не по аналогии. Cancellation требует signed clip>=1 и предшествует другим блокам. Suicide2 имеет правильный staged RNG/shake ABI, counter wrap и signed threshold; owner после fade свежий. Suicide1 выполняет strict gates и три double-constant timer вычисления до animation. Поздние блоки видят callback mutations. Pending reload сначала очищает соответствующий byte, retaining request при iron exit; equality/NaN future gates сохранены.

Особенно проверен полный per-shell reload: exact clip==5, reserve!=0 включая отрицательный raw DWORD, strict idle expiry; повторный Reload обходит finish cleanup. Все четыре finish paths и строки отличаются точно как в native: normal nonempty named("shotgun_reloadend") до animation, другие named calls после animation/deadline и со свежим owner. Double0.5/0.6, поздние marker/state resets и floatnow+1 совпадают; лишних resets нет.

Motion берёт исходную speed до JustJumped, держит её для start/stop, но loop отдельно пересчитывает свежую velocity. State2 не сбрасывается автоматически. Проверены NaN/equality направления COMISS/JBE/JA/JB и UCOMISS/LAHF mask44. Loop допускает unordered recomputed speed; stop с установленным flag отвергает positive/NaN исходную speed. XMM1 явно возвращается к нулю на нужных путях. Jump/motion animation, полная/половинная duration, различия stores W1cc/12c/1d8 и последовательное продолжение после callbacks описаны точно. Все GetModelPtr calls имеют один argument; sequence заранее staged и затем вместе с model образует два аргумента duration. Общий frame вызывается безусловно и его полный EAX проходит наружу.

AimToggle проверяет pressed bit40, читает cvar через ST0→float32, разрешает NaN/nonzero; orderedzero только включает. Fresh iron byte нормализуется и записывается до callback, high24bits сохраняются. Idle сначала безусловно вызывает доказанный global-vector-copy helper, затем fresh gates, animation0/15 и duration со staged actual weaponanim. Его x87 add не означает произвольную extended80 fidelity: known callee уже возвращает float32. Отдельная оговорка о runtime достижимости Idle и отличии inventory getter180 от animation index сохранена.

## Fixture повторный запуск

PASS1758 случаев /99778 decoded steps /659 из661 инструкций. Fidget307, Frame871, AimToggle66, Idle514. Неисполнены только два exceptional CRTsqrt CALL sites1006d888/1006db67; их native инструкции и guards прочитаны статически. Обычная сумма двух float квадратов не отрицательная; искусственное вмешательство в регистры не выдаётся за законный вход.

Прочитаны весь interpreter subclass и независимые expected-value assertions. Проверки включают named callback/deadline порядок, reload clip/reserve особенности, callback mutation и staged sequence, original versus fresh velocity, suicide RNG/ScreenShake arguments, байтовое нормализованное состояние, x87 balance, actual plainRET с pop, caller sentinel/соседний DWORD, callee-saved регистры и full tail EAX. Byte binding выполняется и самим fixture. Внешние engine/animation/RNG/duration/sharedframe helpers явно mocked; это ограниченная интерпретация исходных инструкций, не тест игры, не аппаратная FP parity и не компилируемое восстановление исходников. Дополнительных замечаний нет.

## Зафиксированные файлы

- `analysis/local/p283_b.md` — `ea2d041d3814e51f79e34d8658312eac7cb92d3f137355fbf83cede8d8194290`
- `analysis/local/p283_b.json` — `6d0ec2d0402c5f152ea2fec4c7e750cb288b6a329f59bc6f26ccdc5962bd912c`
- `analysis/local/p283_b_capture.py` — `e14c78b81ef2e7e3edb7e1513ba7980ba3294c3383d0326a1a247028b1be374e`
- `analysis/local/p283_b_fixtures.py` — `7ffc1439819e3165f1250bce3631ad18d89b7691cb230d79b307494830b33059`
- `analysis/local/p283_b_fixtures.md` — `774d825051170c574ccd07507767bc7064854ce1b644b6c7a65902903003435a`
