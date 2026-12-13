# PASS285 A — CRifle: deploy, fidget, holster, precache, spawn

Полностью прочитаны пять canonical C и все оригинальные native-инструкции: **1 396 байт / 335 инструкций**. Семантика ниже установлена по машинному коду, а не перенесена с другого оружия. Оригинальный `hl.dll` SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` только читался.

Обозначения: W=this, WV=[W+4], P=[W+160], PV=[P+4], G=[10223188], S=[G+98], R=[10222ee4]. Смещения hexadecimal. Native own table1021b680 связывает BYTE106 с `m_bRaised`, BYTE208 с `m_bWaitingToReload`, DWORD200 с `m_iWantToEjectShell`, TIME204 с `m_flNextShellEjectTime`. Type12/count1 означает четырёхбайтовую сериализацию общего serializer; это не меняет однобайтовые инструкции этих методов. BYTE105 оставлен числовым полем без выдуманного имени. Общие named offsets и original slot pointers закреплены отдельно в raw.

Actual CRifle vptr101b7470 связывает Deploy144, Fidget1d4, Holster14c, Precache30, Spawn2c; animation198 унаследован как1011f5d0 с тремя stack DWORD и RET0c. Все пять собственных методов thiscall без stack arguments. Четыре имеют обычный RET; Spawn заканчивается реальным E9 в FallInit. Общие helpers — ранее REVIEW support без нового credit. PostZoom10066f60 — отдельное тело текущего прохода; здесь полностью установлен его callsite, а собственные эффекты не подменены предположением.

## 0x10065ef0 — CRifle_Deploy

Deploy нормализует исходные состояния, всегда запрашивает подсказку о дыхании и выбирает обычную либо первую анимацию поднятия винтовки; multiplayer-ветвь использует отдельную player-модель и обходит first-deploy latch.

Полный диапазон `[10065ef0,10065fd6)`, 230 байт. Только clip W1e4==signed−666 меняется на0. Затем очистить BYTE208, сравнить исходный DWORD140 с666, обнулить DWORD128, очистить BYTE105 и записать в DWORD140 нормализованное0/1 по сохранённому сравнению. Высшие байты около105/208 сохраняются. BYTE106, shell fields200/204, clip других значений и Think78 здесь не сбрасываются.

Всегда вызвать100f3d90 на свежем P с двумя DWORD `(101b7804−S,0)`, thiscall RET8. Литерал — `weaponfunctionsniperbreathe`; вычитание string pool wrapping32. Из ранее REVIEW helper известно, что это запрос локализованного hint с памятью показанных подсказок; сам вызов не доказывает фактический показ. Результат игнорируется. После hint заново прочитать R; при ненулевом R вызвать virtual20 и проверить полный EAX. Любое ненулевое значение выбирает police-модель и sequence1, не читая и не записывая first-deploy latch.

При NULL R либо его EAX0 заново прочитать W168 и W160. Прочитать BYTE по `[P+W168+3f4]`, без умножения индекса, bounds или NULL guard. Если BYTE0, поставить1 до общего Deploy и выбрать sequence19; иначе сохранить исходный BYTE и выбрать sequence1. Native descriptor `m_bFirstDeploy` содержит33 элемента, но этот caller не ограничивает индекс диапазоном. Неверный индекс может alias произвольную память; wrap адреса не предотвращён. Неудачный общий Deploy не откатывает latch и ранние сбросы.

Все три пути вызывают1011c1a0 с шестью DWORD `(view,playerModel,sequence,"shotgun",0,0)`, ECX=W, RET18h. View всегда `models/weapons/rifle/v_rifle.mdl`@101b76c8; playerModel либо `police/models/weapons/rifle/p_rifle.mdl`@101b7740, либо `models/null.mdl`@101a9af4. Extension буквально **`shotgun`**@101b7820; переименование в rifle изменило бы оригинал. Здесь нет выбора doctor view/global10222f10 и нет записи WV.body. Полный EAX общего helper проходит через POP ESI/RET без нормализации. Изменения W/P/R внутри hint или rules наблюдаются только в местах доказанных свежих чтений; ранние сбросы не повторяются.

## 0x10066190 — CRifle_Fidget

Fidget редко выбирает одну из трёх idle-вариаций при готовности primary, secondary и idle-сроков, но только после первого случайного выбора проверяет iron и raised bytes.

Полный диапазон `[10066190,10066259)`, 201 байт. Один snapshot float32 now сравнивается с W1cc, W1d0 и W1d8 посредством COMISS(deadline,now)/JA. Отсеивается только ordered future: равенство и masked unordered NaN проходят. W1d4 не читается. Затем требуются DWORD128==0 и DWORD140==0.

Вызвать RandomLong через102230b0 `(0,599)`, cdecl8. Только полный EAX==50 продолжает. После этого свежие BYTE178 и BYTE106 должны быть0; ненулевые значения, включая255, запрещают второй draw. Затем RandomLong `(0,2)`; последовательные SUB0/SUB1/SUB1 выбирают0→animation14,1→15,2→16. Неожиданные значения не clamp-ятся и не вызывают animation. Для варианта2 третий animation-аргумент берётся из уже обнулённого EAX, а не из исходного random value.

Animation198 вызывается с `(sequence,1,0)`, ECX=W, cleanup12. Сроки и flags не записываются этим caller. Изменённые RNG callback состояния128/140 или сроки не проверяются повторно; iron/raised читаются после первого draw. На анимационном пути EAX приходит от callback, на иных путях остаётся сырым промежуточным значением: bool-return не установлен. RNG range/distribution и обычная реализация animation — внешние границы, не новое доказательство визуального поведения.

## 0x100662e0 — CRifle_Holster

Holster отменяет ожидающую перезарядку, отправляет анимацию убирания, условно сбрасывает scripted-состояние и отдельно завершает поднятый прицел вместе с задержкой дыхания.

Полный диапазон `[100662e0,100664a9)`, 457 байт. BYTE208=0 публикуется до animation198 `(2,1,0)`. После callback свежие G/time и P дают `P308=f32(double(float32 now)+0.5)`. Это не простое описание без промежуточной double-точности. Animation может изменить owner, время и последующие state gates; BYTE208 не очищается второй раз.

Только при свежем DWORD140!=0 очищаются Think78, DWORD148 и DWORD140. При нулевом140 Think и счётчик сохраняются — здесь нет unconditional Think clear. Далее10119c00 получает `(fresh P,&localRGB128,.5,0,255,0)`, cdecl24. После Fade перечитать P/PV; только ordered exact fuser3@260==10 очищается на0. UCOMISS/LAHF/TEST44/JP сохраняет NaN и любые другие значения; это fuser3, не HP. Сравнение и последующая запись используют один PV после callback.

Независимо от scripted branch проверить свежий BYTE106. При нуле возврат без PostZoom, сообщений, release sound и записи PV274. При ненуле сначала BYTE106=0, затем прямой thiscall10066f60(W), без stack arguments. PostZoom может иметь собственные эффекты; его внутренний код вынесен в соседний полный контракт. После callback raised не проверяется повторно и не очищается повторно.

Далее свежий P/PV.edict получает MessageBegin `(1,[102265cc],0,edict)`. Native регистрация связывает global с **CameraZoom**, variable size−1. Payload: WriteCoord raw44268000, то есть **666.0f**, WriteByte0, WriteByte0, MessageEnd. Не350 и не90. ADD ESP,0c после Begin оставляет один аргументный слот; caller перезаписывает его Coord-значением. Второй ADD ESP,0c очищает Coord+два Byte перед End. Это явная cdecl-граница, не три независимых cleanup4 после каждого writer.

После первого End перечитать owner в EAX. Только его BYTE[P+3bc]!=0 запускает release: очистить ровно этот BYTE до внешних вызовов, затем снова читать P/PV.edict и отправить MessageBegin `(8,[102266c4],0,edict)`, WriteByte0, combined cleanup20, End. Native регистрация подтверждает **HoldBreath**, fixed size1. Destination8 не заменяется destination1. Затем свежий edict передать100fc9f0 с семью DWORD `(edict,2,"player/vocal/breathing/release_breath.wav",1.0f,0.8f,0,100)`, cleanup28.

После sound опять перечитать P; если breath branch не выполнялась, использовать owner из чтения непосредственно после первого End. Записать в соответствующий PV.vuser2.x@274 float90. Это native vector component, не основание объявлять запись в поле entvars.fov. Callback может изменить owner или снова поднять raised/breath; caller не даёт rollback/общего позднего reset. Возврат EAX неоднородный и не объявлен success. Семантика клиентских zoom/breath обработчиков и реальное проигрывание звука остаются внешними.

## 0x10067160 — CRifle_Precache

Precache обходит фиксированные модели, необязательные custom models и звуки винтовки в строгом порядке, сохраняет полный индекс модели гильзы и лишь затем выбирает дополнительную police-модель.

Полный диапазон `[10067160,1006723c)`, 220 байт. Первые три10116990 идут с `models/weapons/rifle/v_rifle.mdl`@101b76c8, `models/weapons/rifle/w_rifle.mdl`@101b767c и `models/null.mdl`@101a9af4; cleanup12 после всех трёх. После них свежий W16c!=0 вызывает pooled-model10116940(handle), cleanup4; затем независимо свежий W170!=0 вызывает тот же helper. Это handle wrapper с собственной string-pool логикой, а не прямое чтение файла этим caller.

Далее10116990(`models/556shell.mdl`@101b24c4). До вызова следующей модели `models/w_9mmclip.mdl`@101aec10 полный EAX гильзы сохраняется в W20c, даже0. Затем sound wrapper10116a30 последовательно получает `weapons/item_get.wav`@101ab53c, `player/vocal/breathing/hold_breath.wav`@101b76ec и `player/vocal/breathing/release_breath.wav`@101b7714. Общий cleanup20 покрывает shell,clip и три sound аргумента. Сразу после чтения свежего R восстанавливается сохранённый ESI; этот POP расположен **до** проверки R и его virtual20.

Ненулевой R с полным ненулевым EAX virtual20 добавляет police-model101b7740 с отдельным cleanup4. Во всех случаях затем scope-model `models/weapons/rifle/v_rifle_scope.mdl`@101b7768 и четыре звука: `weapons/rifle/rifle_cock_back.wav`@101b7790, `.../rifle_cock_forward.wav`@101b77b4, `.../rifle_insert.wav`@101b0808, `.../rifle_fire.wav`@101b77dc. Финальный cleanup20 и обычный RET сохраняют полный EAX последнего sound wrapper.

Порядок не переставляется: custom fields и R могут измениться в предыдущих разрешённых callback boundaries. Нулевые результаты не останавливают caller. Здесь нет doctor-model ветки, кеширования всех путей заранее или загрузки shader/RTX. Общие resource wrappers остаются отдельными проверенными границами; полный факт наличия/загрузки каждого ресурса в runtime этим статическим разбором не установлен.

## 0x10067e50 — CRifle_Spawn

Spawn задаёт classname и модель предмета, начальное ammo и параметры винтовки, разрешает inventory script и завершает собственную часть передачей управления общему FallInit.

Полный диапазон `[10067e50,10067f70)`, 288 байт. Записать WV.classname=101b766c−S (`weapon_rifle`), затем virtual30 Precache. Свежий W170!=0 выбирает fresh S+handle, иначе `models/weapons/rifle/w_rifle.mdl`. SetModel через10222f50 получает свежий WV.edict и выбранный model. На момент этого callback weapon id ещё старый.

После SetModel свежий WV кэшируется в EDX, затем cleanup8. Записать DWORD W168=11, W158=1, W15c=2. Читать cached WV.frags168. COMISS(frags,0)/JBE отправляет отрицательные, zero и masked NaN в default; ordered positive использует CVTTSS2SI, truncate-to-zero. Положительная дробь меньше1 даёт0; Inf/выход за signed32 при masked invalid даёт80000000. Default ammo=5; только ordered exact−2 дополнительно пишет clip−666, другие default значения прежний clip сохраняют. Выбранный ammo записывается в W1f4.

CMP W110,0 предшествует W198=5.0f и **BYTE13c=1**; MOV сохраняют CMP flags. BYTE107 здесь не записывается, WV.body не копируется. Если script отсутствует, повторять чтение G/S, вычисление101b76a0−S (`inventoryitems/weapons/weapon_rifle.txt`) и запись W110. JE опирается на SUB flags, сохранённые MOV. При S==literal полученный0 вызывает реальный бесконечный no-progress loop; отсутствие прогресса не исправлено искусственным break. Nonzero override W174 применяется лишь после выхода из этого цикла, поэтому не спасает такой случай.

После разрешения script ненулевой W174 заменяет W110. Записать renderfx99 в **cached EDX pev**, полученный после SetModel; повторного W4 чтения нет. Между этим кэшированием и записью нет внешних вызовов, поэтому гипотетическая mutation здесь не приписана штатному callback. W10c всегда получает default world-model101b767c−fresh S, даже если SetModel использовал custom world. Восстановить ESI, ECX=W и выполнить фактический E9 tail JMP1011d150. Собственного RET после него нет; дальнейшие bounds/touch/think/physics принадлежат ранее REVIEW FallInit.

## Проверки и остаточные границы

Capture `author_capture_a.py` заново отображает исходный PE32, проверяет canonical ranges и SHA, связывает все bytes с fresh objdump; JSON содержит335 exact instruction points,61 raw pin и29 зависимостей. Raw включает литералы, FP constants, native field descriptors, actual vtable slots, engine-table initialization и два registration fragments с межвызовным размещением stores. Ни один support не получает новый REVIEW.

`fixtures_a.py`: **PASS 1 372 случая / 49 885 шагов / 335 из335 инструкций**, из них один явно ограниченный Spawn no-progress case. Подробные внешние mocks и FP/память/ABI ограничения вынесены в `fixtures_a.md`. Не заявлена runtime equivalence, полная среда движка, восстановление компилируемых исходников или процент их готовности. Оригинальные ресурсы, игра и существующие frozen packets не изменены.
