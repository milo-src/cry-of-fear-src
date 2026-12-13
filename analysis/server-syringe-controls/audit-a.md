# PASS281 A — CSyringe: Deploy, ItemInfo, Holster, Precache, Spawn

Все пять canonical C и все оригинальные native тела прочитаны полностью: **697 байт / 169 инструкций**. `audit-a.json` закрепляет правые исключённые границы, PE bytes/SHA256, полный objdump, C hashes, 22 raw pins, пять собственных vtable slots и 12 dependencies. Исходный серверный DLL имеет SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; он читался только как данные. Справочник использован для ранее REVIEW общих Deploy/FallInit, ProFont и resource wrappers. Эти зависимости не получают повторного primary credit.

W — weapon this; V=[W+4], P=[W+160], G=[10223188], S=[G+98], R=[10222ee4]. Адреса и object offsets hexadecimal; обычные числовые параметры decimal. Native vptr `101bbb70` связывает slots 144→Deploy, 13c→ItemInfo, 14c→Holster, 30→Precache, 2c→Spawn с рассматриваемыми адресами. Root identity audit рассматривает остальную RTTI/vtable; здесь полный extent и все методы класса не заявлены.

По уже закреплённым общим native descriptors W168=m_iId, W128=m_iSprintState, W1f4=m_iDefaultAmmo, W16c/170/174 — custom view/world/script string handles, W110 — script handle, W10c — strwmodel. W1f8 ниже оставлено raw полем: эти тела лишь обнуляют его. P308 — deadline атак владельца по прежним contracts. Для V168 и V160 отдельно закреплены оригинальные ENTVARS descriptors: frags (`1021add0`, type0) и renderfx (`1021adb0`, type10). Нельзя переносить одинаковые смещения между V и W.

## 0x1007a670 — CSyringe_Deploy

Обнуляет локальное состояние шприца и движения, при первом выборе отправляет подсказку владельцу, затем передаёт показ оружия общему Deploy с выбранной player model. Plain RET, thiscall W без явных stack arguments; возвращает полный EAX общего helper.

Полное тело `[1007a670,1007a70b)`, 155 байт. Сначала сохраняет W в ESI и читает W168 в EDX, P в EAX. Затем пишет W1f8=0, W128=0. Проверка BYTE[P+3f4+W168] использует эти сохранённые P/id; при нуле туда записывается1 ДО внешнего вызова. Индекс и wrap32 адрес не ограничены, NULL P не защищён. Recipient для `10119810` отдельно загружается из W160 непосредственно при PUSH; между исходным latch-чтением и этим PUSH нет внешнего callback.

Hint ABI cdecl: `(current P, literal101bbe40, style5, broadcast0)`, cleanup16. Литерал закреплён как raw bytes, CP1251 интерпретация начинается «Похоже, что это морфин.»; имеющийся байт0x60 внутри слова сохранён, текст не исправляется. Это ProFont, не TextMsg. Сам известный sender может отвергнуть неподходящего recipient, но latch уже установлен; ошибка дальнейшего Deploy также его не откатывает. Ненулевой latch, включая255, не нормализуется и пропускает подсказку. В этом теле нет звука получения предмета.

После hint либо его пропуска свежий R проверяется на NULL. Если R существует, вызвать R.virtual20() без явных аргументов и проверить полный EAX. Любое ненулевое значение выбирает `police/models/weapons/syringe/p_syringe.mdl` (`101bbe0c`); нулевой R или callback EAX0 выбирает `models/null.mdl` (`101a9af4`). Здесь доказывается этот selector, а не весь режим работы game rules.

Обе ветки вызывают `1011c1a0` с ECX=W и шестью DWORD: `(models/weapons/syringe/v_syringe.mdl, selectedPlayerModel, 1, crowbar, 1, 0)`. Callee RET18h снимает24 байта; ESI восстанавливается, полный EAX сохраняется до RET. Общий helper самостоятельно проверяет возможность Deploy, custom view override, синхронизацию моделей/боезапаса/анимации и deadlines. Этот wrapper не добавляет fixed deploy time и не гарантирует success после предварительных resets/hint.

## 0x1007aa00 — CSyringe_GetItemInfo

Заполняет все одиннадцать DWORD описания предмета: ammo `syringe`, максимум10, ID8, slot3, position0, без clip, flags0x40, weight1. Thiscall W с одним output pointer, RET4; полный EAX=1 после всех stores.

Полное тело `[1007aa00,1007aa67)`, 103 байта. Сначала читаются W.pev, V.classname, G и S, затем вычисляется wrap32(classname+S). Только после этого загружается output pointer; строка не проверяется и не копируется. Последовательность stores точная:

| Output offset | Значение |
|---|---|
| 18 | вычисленный classname pointer |
| 08 | literal101bbe38 = `syringe` |
| 0c | 10 |
| 10 | 0 |
| 14 | ffffffff |
| 1c | ffffffff |
| 00 | 3 |
| 04 | 0 |
| 20 | 8 |
| 28 | 1 |
| 24 | 40h |

Размер заполненной области44 байта. Нет предварительного memset, выхода при NULL output, bounds check или запрета alias output с W/V. После вычисления classname остальные значения константные, owner/pev/globals больше не перечитываются. Это описание inventory, не установка здоровья, урона или числа использований у конкретного экземпляра.

## 0x1007aa70 — CSyringe_Holster

Устанавливает владельцу задержку атак на now+0.5, очищает weapon Think pointer и запускает animation2. В отличие от возможной сигнатуры по SDK здесь native не принимает stack argument: thiscall W, обычный RET.

Полное тело `[1007aa70,1007aaac)`, 60 байт. Сначала берётся G; заранее PUSH(0,1,2) формируют будущие три animation arguments. Затем читается один snapshot now float32 и текущий P. Расчёт: CVTPS2PD → ADD double0.5 из `101a1e48` → CVTPD2PS; store P308=f32(f64(now)+0.5). Поле не clamp-ится, masked NaN/Inf продолжают расчёт. Это не x87 duration query, и время модели не запрашивается.

После deadline загрузить W.vptr в EAX, затем W78=0, затем вызвать сохранённый vptr+198 с ECX=W и `(2,1,0)`. Callback получает уже нулевой Think и новый P308. Здесь нет вызова общего CancelThink/scheduler, сброса pev.nextthink, W1f0, W1f8 или weapon attack timers. Сохранённый vptr читается до записи W78; между ними нет внешнего вызова. Полный EAX animation callback остаётся после RET, хотя Ghidra выводит void; это не нормализованный success flag.

## 0x1007afc0 — CSyringe_Precache

Запрашивает три стандартные модели и два звука, затем ненулевые custom model handles и условную police player model. Результаты отдельных запросов не проверяются как условие дальнейшего precache; тело не является агрегатором успешности ресурсов.

Полное тело `[1007afc0,1007b03e)`, 126 байт; thiscall W без явных аргументов, RET. ESI сохраняет W. Первые пять cdecl вызовов выполняются в порядке: `10116990(v_syringe.mdl)`, `10116990(w_syringe.mdl)`, `10116990(models/null.mdl)`, `10116a30(syringe_inject.wav)`, `10116a30(syringe_insert.wav)`. Полные пути закреплены в raw pins. Их аргументы остаются на стеке до общего ADD ESP,14h; W16c читается непосредственно перед этим cleanup, после всех пяти calls.

Если прочитанный W16c!=0, передать его в `10116940`, cleanup4. Затем свежий W170 читается в EAX, и ESI восстанавливается **до** проверки/вызова второго pooled precache. W170!=0 также передаётся в10116940, cleanup4. Shared pooled adapter заменяет собственный caller argument значением wrap32(S+offset) и хвостовым JMP переходит в10116990; вызовы здесь сохраняют исходный one-DWORD cdecl ABI. Нет fallback при ошибке custom model, и standard models уже были запрошены независимо от overrides.

Затем свежий R: NULL пропускает rules callback; иначе R.virtual20() и TEST полного EAX. При ненуле вызвать10116990(`police/models/weapons/syringe/p_syringe.mdl`); последний аргумент снимается POP ECX. Никакого scheduler/state reset или записи model indices здесь нет.

EAX не обнуляется как единый результат: при R!=NULL и его результате0 возвращается0; при ненулевом результате R возвращается полный EAX последнего police precache. При R==NULL EAX остаётся результатом второго pooled call, если W170 был ненулевой, иначе нулём из загрузки W170; успех первого custom/view или звуков этому не равен. Это описание остаточного native return, не восстановленная исходная return type.

## 0x1007b600 — CSyringe_Spawn

Назначает classname, вызывает virtual Precache, выбирает world model, вычисляет default ammo, запускает FallInit и заполняет script/render fields. Native quirks округления и повторяющегося script loop сохранены.

Полное тело `[1007b600,1007b6fd)`, 253 байта, thiscall W без stack args, RET. Сначала записать V.classname=wrap32(literal `weapon_syringe`−S), без AllocString. Затем W.virtual30(). После callback читать свежий W170, записать W168=8; ненулевой сохранённый W170 преобразовать в S+handle с новым чтением G/S, иначе использовать literal world model `models/weapons/syringe/w_syringe.mdl`. Engine cell10222f50 получает `(fresh W.V.edict, selectedModel)` cdecl, cleanup8. Никакой проверки SetModel result нет.

После SetModel свежий V читается один раз, W1f8=0, XMM0=V.frags168. Native порядок: COMISS(XMM0,0), **затем CVTTSS2SI**, затем JA. CVTT не меняет integer flags этого сравнения. Ordered positive frags сохраняет truncated signed conversion; ordered zero/negative и unordered NaN заменяют результат на1. Поэтому положительное 0<frags<1 даёт0, а не минимум1. +Inf и positive overflow при маскированных SSE exceptions дают integer-indefinite80000000 и проходят JA; NaN тоже сначала конвертируется, но затем заменяется1. Эти пути нельзя исправлять generic max(1,int(frags)). Полученный DWORD записать W1f4 до1011d150(W).

Общий FallInit — ранее REVIEW dependency: действительно устанавливает physics/bounds/Use/условный Touch/Think/scheduler, но сам wrapper не дублирует их и не отменяет их результат. После его возврата CMP свежего W110 с0, затем W158=7, W15c=29ah (666 decimal). Эти MOV не меняют flags, поэтому JNE опирается на предшествующий CMP.

Если W110 был0, цикл загружает свежий G/S, вычисляет `literal101bbd70` (`inventoryitems/weapons/weapon_syringe.txt`)−S, пишет W110 и JE по флагам **SUB** повторяет цикл при нулевой разности. Это не повторное чтение W110. При неизменном S, равном адресу литерала, цикл не продвигается; даже ненулевой custom W174 ещё не помогает, поскольку его проверка находится после цикла. Асинхронную замену G/S эти тела не ограничивают; модель проверяет один backedge и не обещает termination.

После выхода свежий W174 при ненуле заменяет W110. Затем свежий V.renderfx160=99; отдельно свежий G/S используется для W10c=default world model literal−S. Последняя запись всегда использует **default** w_syringe path, даже если SetModel ранее получил custom world model. Сохранение этого различия необходимо для исходного поведения. Успех не нормализуется: EAX после последних инструкций остаётся последним G pointer, а не result Spawn/FallInit.

## Проверки и остаточные границы

`fixtures_a.py`: **PASS, 233 случая / 7695 шагов / все169 инструкций**. В это число входит один явно bounded Spawn case, остановленный после фактически выполненного zero-result backedge; у него normal RET не заявляется. Остальные232 случая проверяют полные возвраты, stack cleanup, nonvolatile registers, return sentinel и следующий caller DWORD. Набор независимо связывает PE SHA, все bytes, свежий objdump, C hashes и raw pins перед интерпретацией инструкций.

Проверены latch/rules/full-EAX Deploy, owner/global mutation после hint, все ItemInfo DWORD и alias output, Holster FP edge values и порядок Think/deadline перед animation, Precache ordering/partial stack cleanup/pooled argument rewrite, Spawn frags NaN/Inf/overflow/positive fractions, custom model/script и свежие поля после callbacks. Game rules, ProFont, DefaultDeploy, precache/SetModel, animation и FallInit заменены явными mocks. Это доказательство управления/ABI этих wrappers, не исполнения реальных callbacks и не восстановления всей игры. Немаскированные FP исключения, arbitrary MXCSR/x87 modes, signalling NaN payload, rendering/audio, ресурсные ошибки и runtime parity не проверялись. Полное instruction coverage не равно проценту компилируемых восстановленных исходников.
