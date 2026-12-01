# CLightning: постоянные лучи, разряды и срабатывание целей

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 22 первичных адреса: 21 функция/экспорт CLightning и общий UseTargets wrapper. Полные ограниченные диапазоны машинного кода, исходная декомпиляция, RTTI, экспорты и поля сохранения закреплены в [evidence.json](evidence.json). Названия функций навигационные, кроме имён из экспортов/RTTI/дескрипторов. Проверка статическая; запуск игры и восстановление компилируемых исходников не заявляются.

Связи: [CBeam lifecycle/damage](../server-beam-lifecycle/contract.md), [упаковка концов и геометрия CBeam](../server-locus-beam/contract.md), [поиск и FireTargets](../server-targets/contract.md), [таймеры](../server-queue-b/contract-parent.md), [Activate и base Save/Restore](../server-parent-tree/contract.md), [сериализация](../server-serializer/contract.md). CLaser и клиентское построение/отрисовка луча этим пакетом не закрываются.

## Обозначения и карта

`L` — CLightning; `V=*(L+4)` — entvars; `G=*10223188`; `S=*(G+98h)`. Все смещения шестнадцатеричные. `V.spawnflags=1a4`, `V.flags=1a8`: это разные поля. Ordered equality означает равенство с исключением NaN; ±0 равны. SSE comparisons и округление сохраняются, NaN не заменяется нулём. Параметры engine callback не означают, что его реализация проверена здесь.

| Участок | Адреса |
|---|---|
| Создание / экспорты | 10091f60, 100aa660, 100aa760 |
| Spawn / Precache / Activate / GetState | 1009ed60, 100997d0, 100923c0, 10094ce0 |
| KeyValue / Save / Restore | 10097d30, 1009b4d0, 1009a9d0 |
| Постоянный луч | 10092a80, 10092930, 10095190, 100a1480, 100a16d0 |
| Сетевые вспышки | 100a0360, 1009ff20, 1009a090, 10099a50, 10099e90, 100a9f80 |
| Общий target wrapper | 10102a80 |

RTTI: CLightning → CBeam → CBaseEntity, primary vtable `101c0d5c`, 71 слот, allocation `110h`. Слоты `2c Spawn`, `30 Precache`, `34 KeyValue`, `38 Save`, `3c Restore`, `44 Activate`, `5c GetState`. Наследуются `40 CBeam ObjectCaps`, `fc Center`, timer `4/8`, Use dispatch `e8`; слот `48` — отдельный пустой override hook, не Activate.

Собственная save table `10214260`: 13 записей, count=1, flags=0. `dc m_active` type10; `e0 m_iszStartEntity`, `e4 m_iszEndEntity` type1; `e8 m_life` type0; `ec m_boltWidth`, `f0 m_noiseAmplitude`, `f4 m_brightness`, `f8 m_speed` type10; `fc m_restrike` type0; `100 m_spriteTexture` type10; `104 m_iszSpriteName` type1; `108 m_frameStart` type10; `10c m_radius` type0. `m_brightness` сохраняется, но рассматриваемая отправка берёт яркость из `V.renderamt`, а не из `L+f4`.

## Общий формат сетевого разряда

`MessageBegin(0, 23, NULL, NULL)` → subtype/концы → WriteShort(spriteTexture) → WriteByte(frameStart) → WriteByte(trunc(V.framerate)) → WriteByte(trunc(double(float(life))*10.0)) → WriteByte(boltWidth) → WriteByte(noiseAmplitude) → три WriteByte(trunc(rendercolor XYZ)) → WriteByte(trunc(renderamt)) → WriteByte(speed) → MessageEnd.

Subtype 0: start XYZ, end XYZ через WriteCoord. Subtype 1: start entity index через WriteShort, end XYZ. Subtype 8: два entity index. Subtype 24: два entity index для ring. Native использует CVTTSS2SI, а для life — CVTTSD2SI после MULSD с `101a46f8=10.0`. Без clamp и предварительного byte mask; на обычной маскированной SSE exception configuration неконвертируемые значения дают integer indefinite, но exception policy процесса отдельно не доказывается. Engine encoding/транспорт/клиентское декодирование не устанавливаются самим списком вызовов.

Поля и координаты читаются последовательно между callback, не из единого snapshot. Reentrant callback может менять последующие значения. Это важно и при проверке оригинальных побочных эффектов, и при будущей реконструкции.

## 0x10091f60 — CLightning_Factory

Создаёт private data размером 272 байта для CLightning либо возвращает уже существующий указатель; это общая фабрика env_beam и env_lightning.

cdecl `(entvars*)`, RET без callee pop, 92 байта. При NULL вызывает CreateEntity, при успехе V=edict+80h. Затем читает V+20c; existing edict.private(+7c) ненулевой — возврат без проверки класса и без записи vtable. Иначе PvAllocEntPrivateData(edict,110h), запись vtable101c0d5c и V в +4. Локальной инициализации полей dc..10c нет; нули аллокатора здесь не гарантируются.

Ошибка CreateEntity оставляет NULL V и следующий dereference небезопасен. Ошибка private allocation приводит к записи V по адресу 4. Это подтверждённые native ветви, а не странная конструкция `iRam00000004` из декомпилятора. Будущий исправленный код нельзя выдавать за точное поведение этого оригинала.

## 0x100aa660 — env_beam_Export

Экспорт env_beam, ordinal 531, является пятибайтовым tail JMP на фабрику CLightning 10091f60.

Передаёт исходный стек без собственного frame/RET. Декомпилятор разворачивает тело фабрики внутрь C-вывода, но отдельной второй реализации allocator нет. ABI и ошибки фабрики наследуются полностью.

## 0x100aa760 — env_lightning_Export

Экспорт env_lightning, ordinal 551, является пятибайтовым tail JMP на ту же фабрику CLightning 10091f60.

Имя экспорта отличается, private class и размер одинаковы. Исходный аргумент V и возврат фабрики сохраняются; экспорт не устанавливает отдельные defaults для lightning.

## 0x10097d30 — CLightning_KeyValue

Обрабатывает одиннадцать собственных ключей CLightning, сохраняет распознанные значения и передаёт неизвестный ключ базовому KeyValue 1000dba0.

thiscall `(KeyValueData*)`, RET4. Регистрозависимые ключи: LightningStart→e0 AllocString; LightningEnd→e4 AllocString; life→e8 atof; BoltWidth→ec atoi; NoiseAmplitude→f0 atoi; TextureScroll→f8 atoi; StrikeTime→fc atof; texture→104 AllocString; framestart→108 atoi; Radius→10c atof; damage→V+1e4 atof. Первые три сравнения inline strcmp, остальные 1000aba0. Каждый собственный успешный match устанавливает KVD+0c=1. Нет локального clamp, валидации диапазона, NULL guard или параметра brightness.

atoi 1016b55e возвращает integer; atof wrapper1016f5ec возвращает x87 значение, FSTP32 округляет для float-полей. Для damage результат сначала сохраняется в stack float и затем копируется SSE в свежий V. Парсер locale/overflow и полная CRT политика не восстанавливаются этой карточкой.

## 0x1009b4d0 — CLightning_Save

Сначала сохраняет базовую сущность, затем собственный блок CLightning из тринадцати полей таблицы 10214260.

thiscall `(save*)`, RET4. Base10018000 возвращает 0 — немедленно вернуть 0, собственного writer вызова нет. Иначе writer1011adc0 получает display name `S+(V.targetname !=0 ? V.targetname : V.classname)`, block literal101c0e78=`CLightning`, L, table, count13. Возвращается результат writer. Имя вычисляется после base callback; локального rollback нет. Beam дополнительных собственных полей между base и этим блоком не сериализует.

## 0x1009a9d0 — CLightning_Restore

Восстанавливает base через 10017f30 и при успехе читает собственный блок CLightning с теми же тринадцатью дескрипторами.

thiscall `(restore*)`, RET4. Base failure возвращает 0. Далее ReadFields10117010(`CLightning`,L,10214260,13), результат возвращается без дополнительных локальных проверок. В этом теле нет повторного ConfigureEndpoints, сброса active/latch или принудительного scheduling. Побочные эффекты base restore/precache описаны в отдельном контракте.

## 0x100997d0 — CLightning_Precache

Получает индекс sprite через безопасный model-precache helper, сохраняет его в L+100 и продолжает CBeam Precache.

thiscall, RET через tail JMP10099010. Helper10116990 получает `S+L104`; возвращённый EAX сохраняется даже если он нулевой. Helper отдельно проверяет pointer/пустую строку/`*`, пробует engine LoadFileForMe/FreeFile/PrecacheModel. Сам CLightning не проверяет наличие ресурса. CBeam затем перепривязывает owner/aiment к упакованным индексам; Relink здесь не вызывается.

## 0x1009ed60 — CLightning_Spawn

Выбирает постоянный серверный луч при ordered life==0 и отсутствии spawnflag8; во всех остальных случаях настраивает периодические сетевые разряды.

thiscall, 461 байт. Если L104==0, только L78=SUB_Remove101028e0 и RET: таймер не назначается. Иначе V.solid=0, virtual30 Precache, свежий G.time→свежий V.dmgtime. Если rendercolor XYZ ordered-равны mutable vector10222f34..3c, устанавливает (255,255,255). Этот вектор нельзя подменять неизменным нулём. Ordered V.frags==0 заменяется float1024; NaN/другие значения сохраняются.

Постоянный режим: L78=0; если dmg не ordered0 (включая NaN) либо target!=0, L78=TripThink100a16d0, virtual8(0.1f). При targetname==0 сразу завершает: Lactive и L80 в этой ветви не инициализируются. При targetname!=0 и flag1 ставит active=1; иначе **V.effects=80h целиком**, active=0, CancelThink10017ad0. Обе именованные ветви устанавливают L80=ToggleUse100a1480. CancelThink не стирает сам think pointer.

Режим разрядов: active=0. При targetname!=0 устанавливает L80=StrikeUse100a0360; если повторно прочитанный targetname всё ещё ненулевой и flag1 отсутствует, RET без очистки прежнего think/timer. Иначе L78=StrikeThink1009ff20 и virtual8(1.0f). ConfigureServerBeam здесь не вызывается: его путь проходит через Activate. Trip latch80000 локально не сбрасывается.

## 0x100923c0 — CLightning_Activate

В постоянном режиме выполняет ConfigureServerBeam10092a80, затем всегда передаёт управление базовому Activate10017250.

thiscall, 49 байт. Gate: ordered L.life==0 и !(V.spawnflags&8). NaN/неzero/flag8 обходят configure. После configure tail JMP base с ECX=L. Это virtual44; virtual48 относится к другой стадии базовой активации. Base выполняет assist/alias/parent linking согласно прежнему контракту; здесь его результат не подменяется собственной логикой.

## 0x10094ce0 — CLightning_GetState

Возвращает числовое состояние 0 при ненулевом m_active и 2 при нулевом m_active.

thiscall без аргументов, RET, 17 байт. Читает только L+dc, не effects, таймер или реальное наличие видимого луча. В частности, нет проверки успешности разрешения концов; состояние не доказывает видимость.

## 0x10095190 — CLightning_IsPointEntity

Классифицирует сущность как точку, если modelindex==0 либо установлен V.flags bit20000000; иначе возвращает 0.

cdecl `(entity*)`, 41 байт, RET без pop. Никакого classname, solid, spawnflags или NULL guard. Флаг читается из V+1a8, modelindex из V+b4. Название «точка» описывает используемый способ кодирования конца, а не доказанную геометрию модели.

## 0x10092930 — CLightning_RefreshEndpoints

Разрешает LightningStart и LightningEnd и выбирает кодирование entity/entity, point/point или point/entity, после чего обновляет bounds через CBeam Relink.

thiscall, 323 байта. Resolver10118590(NULL,S+Le0), затем resolver(NULL,S+Le4): оба вызова выполняются до проверок NULL, activator не передаётся. Отсутствие хотя бы одного конца — RET без локальных изменений. Иначе обе сущности классифицируются IsPointEntity.

Обе непoint: rendermode=(old&f0)|2, IndexOfEdict(start)→SetStart1009bfc0, IndexOfEdict(end)→SetEnd1009be80. Обе point: mode=old&f0, start.origin копируется в V.origin, end.origin — в V.angles (XY, затем Z). Смешанные: перестановка так, чтобы point оказался первым; mode=(old&f0)|1; его origin→V.origin, второй index→SetEnd. Затем Relink1009a0e0 во всех трёх успешных ветвях.

В отличие от некоторых init helpers, после SetStart/SetEnd нет дополнительного ANDfff: сохраняются особенности упаковки attachment bits исходного setter. owner/aiment в point ветвях не обнуляются. После resolver/engine callback нет повторной проверки жизни объектов; координаты не снимаются заранее. Configure вызывающая функция уже могла изменить поля до неуспешного Refresh.

## 0x10092a80 — CLightning_ConfigureServerBeam

Заполняет entvars постоянного луча, разрешает концы и выбирает один приоритетный render flag.

thiscall, 260 байт. Последовательно V.skin=0, sequence=0, rendermode=0, flags|=20000000; model=L104, modelindex=L100; RefreshEndpoints10092930. Даже если Refresh не нашёл конец, продолжает: scale=float(signed boltWidth); body=noiseAmplitude raw integer; frame=float(signed frameStart); animtime=float(signed speed). SetModel callback и применение Lbrightness отсутствуют.

Приоритет по V.spawnflags: bit80 → (rendermode&f)|40 и RET; иначе bit100 → (mode&f)|80 и RET; иначе bit200 → (mode&f)|20; иначе оставить. Это выбор одной ветви, не OR всех flags. Bit400 здесь не отображается. Поле flags+1a8 и spawnflags+1a4 нельзя смешивать.

## 0x10102a80 — CBaseEntity_UseTargets_ForwardAllArguments

Если у сущности есть target, вызывает FireTargets с переданными activator, useType и value, а caller назначает текущую сущность.

thiscall `(activator*, int useType, float value)`, RET0c, 60 байт. При V.target==0 возвращает без вызовов. Иначе cdecl10101ff0(`S+target`,activator,L,useType,value), caller очищает 14h байт. Value переносится MOVSS без численного преобразования. Декомпиляция показывает только один параметр, но native читает EBP+8,+c,+10 и сохраняет все три. Важно для точной реконструкции ToggleUse: исходный activator не передаётся автоматически.

## 0x100a1480 — CLightning_ToggleUse

Переключает постоянный луч, отправляет целям новое состояние и при включении возобновляет think только для положительного урона.

thiscall, четыре Use аргумента, RET10h. Only useType используется в ShouldToggle100183a0(useType,active). Gate отвергает ON при active!=0 и OFF при active==0; типы2/3 разрешает. Входные activator/caller/value не переадресуются. При выключении active=0, UseTargets(L,0,0.0), свежий effects|=80, CancelThink. При включении active=1, UseTargets(L,1,0.0), RefreshEndpoints, свежий effects&=~80, GetEnd затем GetStart, Sparks(start,end).

После sparks только ordered dmg>0 выполняет virtual8(0.0), затем свежий G.time→свежий V.dmgtime. Нулевой/отрицательный/NaN damage и target-only луч этим путём после CancelThink не возобновляют периодику. Think pointer тут не назначается, используется значение из Spawn. Неуспешный Refresh не прерывает включение; дальнейшие getters могут использовать прежние индексы. Callback FireTargets происходит до изменения effects; reentrant изменения не защищены snapshot или rollback.

## 0x100a16d0 — CLightning_TripThink

Обновляет постоянный луч каждые 0.1 секунды, отдельно трассирует урон и цель, удерживая trip latch до исчезновения подходящего попадания.

thiscall, 252 байта. Сначала virtual8(0.1f), без проверки active. Если dmg не ordered0, GetEnd затем GetStart, TraceLine(start,end,0,NULL,&56-byte trace), BeamDamage100926e0. Свежий target!=0 запускает отдельную трассу после записи G+84=1 (`trace_flags`); исходное значение не восстанавливается. Координаты снова получаются getters, результаты damage trace не переиспользуются.

HitFilter10094d70 второй трассы вернул NULL — свежий spawnflags&=~80000. Ненулевой hit и latch уже установлен — без FireTargets. Ненулевой hit и latch очищен — FireTargets(S+target,hit,L,3,0.0), затем после callback свежий spawnflags|=80000. Смена одной подходящей сущности другой без промежуточного NULL не снимает latch. При target==0 latch не очищается. Политика отбора hit/netname и damage/heal сохранена в контракте CBeam.

## 0x100a0360 — CLightning_StrikeUse

Включает либо останавливает think сетевых разрядов, а при отсутствии spawnflag2 отключает дальнейший Use callback.

thiscall, четыре Use аргумента, RET10h, 101 байт. ShouldToggle(useType,active) отверг — RET без изменений. Active!=0: active=0 и L78=0, но CancelThink не вызывается и timer поля не очищаются. Active==0: L78=StrikeThink1009ff20, virtual8(0.1f); active не ставится в 1 до самого StrikeThink. После выбранной ветви свежий spawnflag2 отсутствует — L80=0. Не вызывает FireTargets; activator/caller/value игнорируются. Повторный Use до первого think видит прежний active=0.

## 0x1009a090 — CLightning_RandomTarget

Выбирает одну сущность из последовательности target resolver с помощью reservoir-style выборки и RandomLong.

Member-compatible ECX=L у вызывающих, но само тело ECX не читает; один stack name pointer, RET4, 75 байт. chosen=NULL, counter=0, current=resolver(NULL,name). Для каждого current!=NULL вызывает RandomLong(0,oldCounter), увеличивая counter до callback; signed result<1 заменяет chosen=current. Затем resolver(current,name), пока NULL; вернуть chosen.

Uniformity требует соответствующего контракта engine RNG и конечной корректной итерации resolver; только по вызовам она не доказана. Отрицательный RNG result тоже выбирает current. Counter 32-bit, локального ограничения числа сущностей/overflow guard нет. Алгоритм не собирает список и не сохраняет его snapshot.

## 0x1009ff20 — CLightning_StrikeThink

Планирует следующий сетевой разряд, выбирает концы, посылает beam/ring сообщение и для именованных двух концов отдельно обрабатывает damage и target.

thiscall, 1085 байт. Если life не ordered0 и restrike не ordered−1, назначает delay через virtual8. При spawnflag4 delay=RandomFloat(0,restrike), FSTP32, затем ADDSS со свежим life после callback; иначе float ADDSS(life,restrike). Vtable для schedule берётся перед RNG. Нет clamp. Затем active=1 ещё до поиска, даже если всё дальше завершится неуспехом. Если schedule gate закрыт, таймер здесь не обнуляется.

Если end string_t==0: start==0 → RandomArea; иначе RandomTarget(start), NULL → AlertMessage(1,`env_beam: unknown entity "%s"\n`,startName), успех → RandomPoint(&entity.origin). Эти пути завершаются до общего damage/target участка. Если end!=0: RandomTarget(start), RandomTarget(end), оба до NULL checks; missing → RET. Если хотя бы один конец point и spawnflag8 ring — RET до MessageBegin.

После MessageBegin оба конца классифицируются заново, результаты до callback не являются snapshot. Оба entity → subtype8 либо24 по свежему flag8, два IndexOfEdict/WriteShort. Иначе если end nonpoint, переставляет start/end; повторно проверяет start: entity → subtype1+index, point → subtype0+XYZ; затем всегда end XYZ. После концов отправляет общий payload, описанный выше, MessageEnd, Sparks на свежих origin с учётом перестановки.

Если свежий dmg не ordered0 либо target!=0, делает TraceLine между этими origin с ignore0/skipNULL. При свежем dmg не ordered0 сначала V.dmgtime=G.time−1.0f, затем BeamDamage на этой trace. Если свежий target!=0, HitFilter той же trace, nonNULL→FireTargets(S+target,hit,L,3,0.0). Здесь нет trip latch80000 и нет записи G.trace_flags=1. BeamDamage callback может изменить состояние до target-фильтра; TraceResult остаётся общий. Отсутствует автоматическое active=0 после одноразовой вспышки.

## 0x100a9f80 — CLightning_EmitPointStrike

Посылает сетевой разряд subtype0 между двумя координатами и вызывает Sparks для этих же указателей.

thiscall `(startVector*,endVector*)`, RET8, 338 байт. MessageBegin(0,23,NULL,NULL), byte0, start XYZ, end XYZ, общий payload с double life*10, MessageEnd, Sparks(start,end). Нет trace, урона, FireTargets, active или scheduling. Координаты читаются из переданных pointers между callback; не копируются заранее. Этот helper используют обе random геометрические функции.

## 0x10099e90 — CLightning_RandomPoint

Делает до десяти попыток подобрать случайную точку столкновения на достаточном расстоянии от заданного начала, затем отправляет один point strike.

thiscall `(startVector*)`, RET4, 508 байт. На каждой попытке три RandomFloat(−1,1) с float spill. Норма: ADDSS(X²,Y²), затем +Z², перевод в double, SQRTSD (exceptional helper1016be90 только при ordered отрицательном квадрате), округление в float. Ordered length==0 даёт направление (0,0,1); иначе float reciprocal и component multiply, включая unordered. End=start+direction*свежий radius; TraceLine(start,end,1,L.V.containingEdict,&trace). Игнорирование нормализуется wrapper1011a800 до bool(mode==1).

После trace расстояние считается от **свежего start pointer** до trace.endpos, сумма квадратов Y²+X²+Z², sqrt double→float→double. Если double(radius)*double0.1 > distance (ordered), повтор. Иначе trace.fraction ordered==1 → повтор; любое другое, включая NaN при обычных masked exceptions, проходит к EmitPointStrike(start,&trace.endpos). Счётчик 0..9, после десятой неудачи RET. Start не snapshot: engine/RNG callback могут менять underlying coordinates. Нет проверки startsolid/allsolid, clamps radius или damage path.

## 0x10099a50 — CLightning_RandomArea

Делает до десяти внешних попыток найти два случайных попадания вокруг origin и свободный отрезок между ними; при успехе отправляет point strike.

thiscall без аргументов, RET, 1082 байта. В начале **каждой** внешней попытки снимает snapshot L.V.origin. Три RandomFloat(−1,1), float normalization с суммой Y²+X²+Z², double sqrt→float и нулевым fallback(0,0,1). Первый TraceLine(origin,origin+dir1*radius,1,ownEdict,&trace1); ordered fraction==1 → следующая внешняя попытка, unordered не отвергается.

Внутренний подбор dir2: три RNG, float dot в порядке Y1*Y2+X1*X2+Z1*Z2; **пока dot ordered>0 повтор без счётчика/лимита**. Затем normalize dir2 тем же способом, второй TraceLine от сохранённого origin с заново прочитанным radius. Ordered fraction==1 отвергается. Расстояние между trace1.endpos и trace2.endpos: SSE Y²+X²+Z², double sqrt→float→double; ordered double(radius)*0.1 > distance отвергается. NaN сам по себе не проходит ordered comparison, не заменяется нулём.

Третья TraceLine(trace1.endpos,trace2.endpos,1,ownEdict,&trace2) **переиспользует trace2 как output, хотя её endpos передан как input**. Успех требует ordered trace2.fraction==1; затем EmitPointStrike(&trace1.endpos,&trace2.endpos), то есть второго конечного значения уже после третьего trace. При провале счётчик внешних попыток увеличивается; максимум десять. No startsolid/allsolid checks, damage/target callbacks отсутствуют. Все trace skip-edict читаются заново, но origin snapshot внутри одной попытки сохраняется. Поведение engine при alias input/output остаётся внешней границей; нельзя незаметно заменить endpoint на старую копию.

## Границы и следующий участок

Локальная схема CLightning прослежена до названных границ: RNG/trace/сообщения engine, получатели FireTargets, inherited timers, serializer и CRT exceptional sqrt. Число файлов с REVIEW не означает проверенную игровую эквивалентность. Следующий потребитель CBeam — CLaser (в том числе 10094860); его поведение не выводится из сходства с lightning. Игровые ресурсы, рендер и исполняемые сборки этим этапом не изменялись.
