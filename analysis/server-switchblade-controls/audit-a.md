# PASS282 A — CSwitchblade: Deploy, ItemInfo, Holster, Precache и Spawn

Проверены пять полных canonical C и все оригинальные native инструкции: 1 231 байт, 304 инструкции. Native является основанием ABI, порядка операций и граничных случаев; псевдокод не считается исходниками. Target DLL только прочитана. Ни сборки, ни игры, ни ресурсов этот этап не меняет.

Система обозначений: W — объект оружия, V=[W+4], P=[W+160], G=[10223188], S=[G+98], R=[10222ee4]. Смещения и адреса — hexadecimal, явные десятичные интервалы отдельно обозначены. Native vtable101bb808 связывает Deploy+144, ItemInfo+13c, Holster+14c, Precache+30, Spawn+2c с пятью адресами ниже. Inherited +198=1011f5d0, +19c=1011f640. Полная RTTI/иерархия проверяется root identity и не добавляет здесь новые функции.

Точное native имя V114 — `body`, не skin: descriptor1021acc0(type10,name101e5218,offset114,count1,flags0). V1b4 — `max_health`, descriptor1021aee0(type0,name101e5370); V160 — `renderfx`, descriptor1021adb0(type10,name101e52b8). Native weapon descriptors:1021b700(type12,name101e5b20 `b_KnifeStance`,offset204,count1,flags0) и1021b710(type10,name101e5b30 `m_iBloodAmount`,offset1f8,count1,flags0). Эти тела читают W204 младшим байтом, W1f8 — DWORD; это не сужает сериализацию FIELD_BOOLEAN до байта. Поле P1f08 здесь называется по смещению: native descriptor имени не найден. Уже REVIEW `analysis/server-player-branch-knife/contract.md` доказывает его увеличение при body hits: варианты1/2 требуют BloodColor==247, вариант3 не требует; Deploy является consumer, а Holster decrement. Эти связи не заменяют точные signed условия и не превращают BloodFingerprint (пустой экспорт) в producer.

## 0x100792e0 — CSwitchblade_Deploy

Выбирает вариант модели оружия по счётчику игрока, при необходимости сообщает новый body, проигрывает соответствующий звук извлечения и вызывает полный общий Deploy с обычной либо полицейской моделью.

Полный диапазон `[100792e0,10079557)`, 631 байт. Thiscall ECX=W, явных stack arguments нет, plain RET; ESI сохраняется. Сначала сохранить P из W160, затем обнулить W128, затем прочитать DWORD P1f08. Signed интервалы десятичные: меньше2→0, 2..5→1, 6..8→2, от9→3. Отрицательные значения, включая INT_MIN, относятся к первому интервалу; unsigned сравнения не подходят. W1f8 записывается только при отличии от выбранного значения. Далее сравнивается текущий V.body114; только при отличии сначала обновляется body, затем вызывается W.virtual19c(current P,current V.body), два DWORD/RET8. Между store и перечитываниями аргументов внешнего вызова нет. Реальный inherited sender1011f640 отправляет WeaponBody BYTE явно переданному игроку, не меняет body сам; его полный ранее REVIEW контракт — внешняя граница. Нельзя называть body поле skin или добавлять resend при равенстве.

После sender заново читается R. NULL пропускает rules callback; иначе вызывается R.virtual20(), и любой ненулевой полный EAX выбирает police-модель. Текущее BYTE[W204] проверяется уже после этого callback: ноль выбирает sequence1 и `weapons/switchblade/switchblade_draw.wav` (101bbab4), любой ненулевой байт — sequence6 и `...switchblade_draw2.wav` (101bbae0). Старшие три байта W204 выбора не меняют. Затем читается текущий V.max_health1b4. Последовательность UCOMISS/LAHF/TEST AH,44h/JNP подавляет звук исключительно при ordered exact1.0; NaN и любые другие значения звук допускают. Здесь sentinel не сбрасывается, RNG отсутствует.

Sound call100fc9f0 получает ровно семь cdecl DWORD: `(fresh P.V.edict,1,sample,1.0f,0.8f,0,100)`, cleanup1ch; результат игнорируется. Body sender и rules callback способны поменять данные, которые читаются после них. Напротив, выбранная ветвь model/sequence/sample не пересчитывается после sound callback, даже если тот изменяет R или W204. Сам sound wrapper имеет ранее разобранные attenuation/sentence semantics, которые не исполняются локальными fixtures.

Затем вызвать1011c1a0 с ECX=W и шестью DWORD: `(models/weapons/switchblade/v_switchblade.mdl,playerModel,sequence,"crowbar",0,0)`. Player model — `police/models/weapons/switchblade/p_switchblade.mdl` при ненулевом rules result, иначе `models/null.mdl`. Callee убирает18h аргументов; его полный EAX передаётся наружу без нормализации, несмотря на void в C. Изменения W128/W1f8/body и уже отправленные сообщения/звук не откатываются при отказе общего Deploy. Отдельных NULL guards для начального P, V, vptr здесь нет. Общий Deploy может иметь дополнительные записи, сообщения и звук по своему самостоятельному контракту; это не новые инструкции данного wrapper.

## 0x100798b0 — CSwitchblade_GetItemInfo

Заполняет десять полей ItemInfo для ножа, сохраняя исходное значение поля flags; возвращает единицу.

Полный диапазон `[100798b0,10079910)`, 96 байт. ECX=W, один output pointer, RET4. До первой output store прочитаны V.classname и G.stringBase, вычислен указатель имени с wrapping32 сложением. Затем загружается output. Точный порядок DWORD stores: +18=name pointer; +08=0; +0c=ffffffff; +10=0; +14=ffffffff; +1c=ffffffff; +00=0; +04=0; +20=6; +28=1. **По +24 записи нет**: это caller-owned прежнее значение, не подразумеваемый ноль. Нельзя инициализировать всю структуру по аналогии с другими оружиями.

Полный EAX1; EBP восстановлен. Output занимает диапазон до +2b, но не все байты этого диапазона изменяются. NULL/bounds/alias checks отсутствуют. Все чтения W/V/G завершены до output writes, поэтому возможный alias с W нельзя интерпретировать как последующее перечитывание повреждённого receiver. Содержимое исходной classname-строки и корректность string_t не проверяются; нулевой handle означает S, а не NULL.

## 0x10079920 — CSwitchblade_Holster

Уменьшает счётчик игрока, выбирает анимацию убирания ножа и после неё ставит игроку задержку в полсекунды.

Полный диапазон `[10079920,1007998b)`, 107 байт. ECX=W, без явных аргументов, plain RET, ESI сохраняется. Через исходный owner выполняется DEC DWORD P1f08 modulo2^32; затем W160 перечитывается и уже его DWORD сравнивается signed с0. Если отрицательный, записать0. Между DEC и вторым чтением внешнего вызова нет. Это не saturating decrement: исходное INT_MIN после wrap становится INT_MAX и не обнуляется; 0 превращается вffffffff, затем в0.

BYTE W204 выбирает sequence7 при ненулевом байте, иначе2. Вызов W.virtual198(sequence,1,0) получает три DWORD и убирает0ch. После callback читаются свежие G, float32 G.time и текущий P. Вычисление `float32(float64(time)+0.5)` выполняется через CVTPS2PD/ADDSD/CVTPD2PS; store P308 идёт уже после восстановления ESI. NaN/Inf не фильтруются, задержка не сравнивается со старой. Если animation callback сменил owner/time, запись идёт новому owner с новым временем, а decrement относился к прежнему.

Остаточный EAX равен последнему P pointer, не status animation. W78, reload, собственные primary/secondary/idle deadlines, body и W1f8 этот wrapper не очищает. Animation sender по inherited1011f5d0 имеет свой известный контракт; callback mock не означает изменение owner реальным sender во всех ситуациях.

## 0x10079ea0 — CSwitchblade_Precache

Последовательно регистрирует три базовые модели и семь звуков ножа, дополнительные custom-модели и условную полицейскую модель.

Полный диапазон `[10079ea0,10079f50)`, 176 байт. Thiscall receiver нужен для двух custom offsets, plain RET; ESI сохраняется. Сначала три cdecl10116990 в порядке v_switchblade (101adcf0), w_switchblade (101bb9f4), null.mdl (101a9af4). Затем семь10116a30: hitwall1 (101aed08), hitwall2 (101aed38), hitbody1 (101bba54), hitbody2 (101bba84), swing (101ade60), draw (101bbab4), draw2 (101bbae0). Полные строки зафиксированы raw pins. Все десять аргументов остаются на стеке до общего ADD ESP,28h. Первый W16c читается **до** этого cleanup, но после последнего sound callback.

Ненулевой W16c передаётся pooled adapter10116940; после его return отдельно перечитывается W170. ESI восстанавливается ещё перед вторым условным pooled call, поэтому второй callback видит исходный caller ESI. Каждый custom аргумент убирается caller отдельно. Adapter переписывает свой caller stack slot на S+offset и tail-jump вызывает model precache; эта мутация аргумента учитывается fixture. Нулевые custom handles здесь не вызывают adapter.

В конце свежий R: NULL→без rules call; иначе virtual20, ненулевой полный EAX→дополнительный10116990(police p_switchblade). Его аргумент убирается POP ECX. Никакого суммарного success status или abort при ошибке предыдущего ресурса нет. Остаточный EAX при NULL R равен результату world pooled call, если он был, иначе0 от загрузки W170; при rules result0 равен0; при ненулевом result равен последнему model result. Failures ресурсов не подавляют последующие вызовы.

## 0x1007a360 — CSwitchblade_Spawn

Создаёт pickup ножа с id6, выбирает world model, задаёт clip sentinel и параметры inventory, затем назначает renderfx99.

Полный диапазон `[1007a360,1007a43d)`, 221 байт. Thiscall ECX=W, plain RET; ESI сохраняется. Сначала V.classname=`weapon_switchblade` (101bb9e0) минус текущее S modulo2^32 — без AllocString. Затем W.virtual30() Precache. После callback читается свежий W170, записывается W168=6; custom offset ненулевой→fresh S+сохранённый offset, иначе literal w_switchblade. Вызов SetModel через10222f50 получает свежий V.edict и selected pointer, два cdecl DWORD/cleanup8. Ошибки callback не проверяются.

После SetModel W1e4=ffffffff, затем1011d150(W) FallInit. Здесь нет чтения frags, вычисления ammo или присваивания W1f4: сравнение с syringe Spawn это не заменяет. После FallInit CMP fresh W110,0; MOV W158=0bh и W15c=0eh не меняют flags, поэтому ветвь следует именно тому CMP.

Если W110 был нулевым, цикл каждый раз читает G/S, вычисляет `inventoryitems/weapons/weapon_switchblade.txt` (101bba24) минус S, записывает W110 и JE по флагам SUB повторяет цикл при нулевом результате. Не выделяется строка, не проверяется прогресс, не кэшируется pool между итерациями. При S==literal и неизменном окружении цикл не заканчивается; последующий W174 override не может вывести из него. Fixture для этого случая честно bounded после фактического обратного перехода, без утверждения о возврате.

После цикла/пропуска читается свежий W174; ненулевой заменяет W110. Затем свежий V.renderfx160=99 и W10c=**default** world literal101bb9f4 минус свежий S, даже если SetModel использовал custom model. Последний EAX — G pointer, не success bool. Helpers могут менять поля между вызовами, и порядок последующих fresh reads зафиксирован; произвольная callback mutation в fixture остаётся проверкой wrapper, не утверждением о штатном FallInit.

## Доказательства и ограничения

`author_capture_a.py` заново читает PE32 с фиксированным SHA256, проверяет canonical ranges и hashes, запускает bounded objdump и сверяет каждый байт всех пяти тел. `audit-a.json` хранит полный ASM, native bytes/hashes, все304 адресных checkpoints, raw literals/ENTVARS/slots и pins уже REVIEW dependencies. Исторический справочник использован для1011c1a0,1011f640,100fc9f0,10116940/990,10116a30 и1011d150; они не пересчитываются как новые тела.

Fixtures исполняют именно decoded native instructions на локальном subclass неизменённого VM с явными внешними mocks. Полные проверки и границы вынесены в `fixtures_a.md`. Это статический анализ и bounded модель, а не проверка реального движка, ресурсов/анимаций, visual parity, компилируемых исходников, FP traps или безопасного поведения при произвольных невалидных указателях.
