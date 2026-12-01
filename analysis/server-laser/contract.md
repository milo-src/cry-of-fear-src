# CLaser: создание, два trace-пути, спрайты и переключение

Оригинальный server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Статический разбор 14 первичных адресов CLaser; [evidence.json](evidence.json) закрепляет 41 C-файл, 42 полных ограниченных диапазона ASM, RTTI, экспорты, литералы и дескрипторы. Поддерживающие функции не добавляют REVIEW. Игра не запускалась, реконструкция компилируемых исходников и runtime equivalence не заявляются.

Связанные контракты: [CBeam geometry](../server-locus-beam/contract.md), [damage/filter/sparks](../server-beam-lifecycle/contract.md), [CLightning и RandomTarget](../server-lightning/contract.md), [locus resolvers](../server-calculation-resolvers/contract.md), [target dispatch](../server-targets/contract.md), [parent movement/scheduler](../server-queue-b/contract-parent.md), [Activate/base Save](../server-parent-tree/contract.md), [serializer](../server-serializer/contract.md).

## Структура и поиск

`L` — CLaser; `V=*(L+4)` — entvars; `G=*10223188`; `S=*(G+98h)`. Смещения hex. V.spawnflags=1a4, V.flags=1a8. `ordered` исключает NaN; ±0 равны. SSE/x87 порядок операций сохраняется. Имена, кроме экспортов/RTTI/descriptors, предложены для навигации.

| Роль | Адреса |
|---|---|
| Factory / env_laser | 10091f00 / 100aa750 |
| Spawn / Precache / OverrideReset | 1009ed20 / 10099720 / 10098c90 |
| KeyValue / Save / Restore | 100979d0 / 1009b470 / 1009a990 |
| GetState / Use / Off / On | 10094cc0 / 100a9810 / 100a18b0 / 100a1a80 |
| StrikeThink / FireAtPoint | 1009fbf0 / 10094860 |

RTTI CLaser → CBeam → CBaseEntity, primary vtable101c0644, 71 слот, allocation108h. Собственные слоты: 2c Spawn,30 Precache,34 KeyValue,38 Save,3c Restore,48 OverrideReset,5c GetState,e8 Use. Slot44 наследует base Activate10017250, вызывающий slot48 при первичной привязке; нельзя подменять OverrideReset обычным Spawn. CBeam ObjectCaps40 и Centerfc наследуются.

Собственная save table10214350 содержит восемь записей count1/flags0: dc `m_pStartSprite` type3; e0 `m_pEndSprite` type3; e4 `m_iszStartSpriteName` type1; e8 `m_iszEndSpriteName` type1; ec `m_firePosition` type8 (vector); f8 `m_iProjection` type10; fc `m_iStoppedBy` type10;100 `m_iszStartPosition` type1. Используемый `L104=m_iTowardsMode` отсутствует **в этой собственной таблице**. Это факт структуры сохранения, не runtime доказательство того, какое значение получится после всех внешних стадий загрузки. Указатели type3 не следует автоматически переписывать как EHANDLE.

## 0x10091f00 — CLaser_Factory

Создаёт private data размером 264 байта с vtable CLaser либо возвращает existing private data без проверки класса.

cdecl `(entvars*)`, 92 байта, RET без pop. NULL V → CreateEntity, успех даёт V=edict+80h. Затем V+20c → edict, existing private+7c возвращается без изменений. Иначе PvAllocEntPrivateData(edict,108h), запись vtable101c0644 и V в +4. Локальной инициализации полей dc..104 нет; свойства engine allocator отдельно не установлены.

CreateEntity failure оставляет NULL V перед dereference. Allocation failure ведёт к записи V по адресу4. Странный `iRam00000004` декомпилятора отражает эту native ветвь; безопасная замена была бы изменением оригинала.

## 0x100aa750 — env_laser_Export

Экспорт env_laser ordinal550 — пятибайтовый tail JMP на CLaser_Factory10091f00.

Не имеет отдельного allocator/инициализации. Исходный stack argument и возврат фабрики сохраняются. Развёрнутое C-тело экспорта не означает вторую реализацию.

## 0x100979d0 — CLaser_KeyValue

Обрабатывает тринадцать ключей параметров лазера и передаёт неизвестный ключ базовому KeyValue1000dba0.

thiscall `(KeyValueData*)`, RET4,864 байта. Регистрозависимые ключи: LaserStart→L100 AllocString; LaserTarget→V.message1d8 AllocString; m_iTowardsMode→L104 atoi; width→V.scale148; NoiseAmplitude→V.body114 atoi; TextureScroll→V.animtime138 float(signed atoi); texture→V.modelb8 AllocString; StartSprite→Le4; EndSprite→Le8; framestart→V.frame134 float(signed atoi); damage→V.dmg1e4 atof rounded float; m_iProjection→Lf8 atoi; m_iStoppedBy→Lfc atoi. Все распознанные ветви ставят KVD+0c=1. Первые три сравнения inline strcmp, остальные1000aba0. NULL/range validation и clamps отсутствуют.

**width не сохраняется обычным float(atof)**: parser1016f5ec → x87 FSTP64 → CVTTSD2SI signed32 → CVTDQ2PS → float scale. Дробная часть отсекается до float conversion. На masked invalid SSE conversion NaN/overflow дают integer indefinite; exception state процесса здесь не определяется. Для damage FSTP32 и последующий MOVSS. CRT parser internals/locale остаются отдельной границей.

## 0x1009b470 — CLaser_Save

После успешного base Save записывает собственный блок CLaser с восемью дескрипторами, включая pointers на оба спрайта и firePosition.

thiscall `(save*)`, RET4,95 байт. Base10018000 вернул0 — RET0. Иначе writer1011adc0(displayName,`CLaser`,L,10214350,8), где displayName=S+(fresh V.targetname!=0 ? targetname : classname), результат writer возвращается. Literal блока101c0f28. Дополнительного own поля L104 в этих восьми descriptors нет. No local rollback; базовая сериализация отдельно описана.

## 0x1009a990 — CLaser_Restore

Выполняет base Restore и при успехе читает собственный блок CLaser с той же таблицей из восьми полей.

thiscall `(restore*)`, RET4,49 байт. Base10017f30 failure →0; иначе10117010(`CLaser`,L,10214350,8), вернуть его результат. Тело не вызывает OverrideReset, не создаёт sprites, не присваивает towardsMode и не сбрасывает latch. Возможные base restore/precache эффекты не следует путать с локальным поведением этой функции.

## 0x10099720 — CLaser_Precache

Предзагружает null sprite и модель самого луча; дополнительные StartSprite/EndSprite предзагружает только если строка содержит точку.

thiscall,165 байт. Safe helper10116990(`sprites/null.spr`) всегда первым; затем helper(S+fresh V.model), результат даже0→fresh V.modelindex. При Le4!=0 сканирует строку до первого `.` либо NUL, при точке вызывает helper на **полной исходной строке**; аналогично свежий Le8. Не проверяет расширение `.spr`, положение точки или наличие файла в этом теле. Пустая/безточечная строка не предзагружается и позже может трактоваться как target name.

CBeam Precache10099010 здесь не вызывается, owner/aiment rebind не добавляется автоматически. Sprite index отдельно в CLaser не сохраняется; основной modelindex находится в entvars.

## 0x1009ed20 — CLaser_Spawn

При наличии texture model делает сущность nonsolid, вызывает Precache и назначает StrikeThink; отсутствие model назначает Remove callback без таймера.

thiscall,61 байт. Если V.model string_t==0: L78=SUB_Remove101028e0,RET, без Schedule. Иначе V.solid=0,virtual30,свежий V;L78=1009fbf0;V.flags|=20000000. Не создаёт sprites, не сбрасывает firePosition/width/color/flags и не запускает think самостоятельно. Первичная конфигурация концов и On/Off выполняются через slot48.

## 0x10098c90 — CLaser_OverrideReset_CreateEndpoints

Разрешает или создаёт оба endpoint sprite, выбирает entity либо point режим луча и включает/выключает его по targetname и spawnflag1.

thiscall без аргументов,858 байт,virtual48. Для StartSprite Le4!=0: resolver10118590(NULL,S+Le4). Missing → CreateSprite1009f400(name,&fresh V.origin,1), сохранить дажеNULL в Ldc; nonNULL → на этом sprite thiscall10070580(3,trunc(rendercolorX),trunc(Y),trunc(Z),trunc(renderamt),renderfx). Конверсии CVTTSS2SI, helper возвращает int colors обратно во float без clamp. Found → exact classname `env_sprite`; совпал — сохранить pointer, sprite.V.movetype=8; не совпал — AlertMessage(4,diagnostic,L.targetname,name), Ldc=0. Неподходящий найденный entity **не заменяется созданным**.

Если Le4==0: spawnflag400 → CreateSprite(`sprites/null.spr`,&origin,1), иначе Ldc=0. Null-placeholder ветвь не копирует rendercolor/amt. Затем симметричная обработка свежего Le8 в Le0, со своей diagnostic. Found sprites не получают цвет/яркость лазера; меняется movetype. Ветви могут назначить один и тот же sprite обоим концам, защиты от alias нет. Повторный OverrideReset не удаляет предыдущие pointers; владение найденными и созданными объектами локально не разграничено.

После обоих: если Ldc и Le0 ненулевые и свежий spawnflag400, сначала IndexOfEdict(end), затем IndexOfEdict(start), thiscall CBeam_EntsInit10094640(startIndex,endIndex). Иначе CBeam_PointsInit10098bf0(&V.origin,&V.origin), оба input pointers одинаковые. Init helpers делают Relink согласно контракту CBeam; нельзя обходить их упаковку индексов. После init свежий targetname!=0 и !(spawnflags&1) → tail Off100a18b0; иначе tail On100a1a80.

CreateSprite1009f400 — поддерживающая граница: factory10092200(NULL), init1009f460(model,origin), classname string_t из literal−S, solid0,movetype8, animate argument1 вызывает100a1b20. Внутренние ошибки factory/init и полный sprite lifecycle не закрыты этим разбором CLaser. Поддерживающие тела сохранены, но не посчитаны новыми REVIEW.

## 0x10094cc0 — CLaser_GetState_FromVisibility

Возвращает2 при очищенном V.effects bit80 и0 при установленном bit80.

thiscall,18 байт: `~(uint(V.effects)>>6)&2`. Использует только visibility bit, не фактический think timer/наличие endpoints. Полярность числового GetState отличается от CLightning: нельзя механически унифицировать обе реализации.

## 0x100a9810 — CLaser_Use

Проверяет ShouldToggle по сохранённому результату virtual GetState и вызывает Off либо On, игнорируя прочие аргументы Use.

thiscall,четыре Use аргумента,RET10h,63 байта. `wasOn=(virtual5c()==2)` сохраняется до ShouldToggle100183a0(useType,wasOn). Gate false →RET. Gate true и wasOn →100a18b0, иначе100a1a80. Activator/caller/value не переадресуются; FireTargets здесь нет. Не перечитывает state между gate и действием. Wrong decompiler prototype с тремя аргументами опровергается RET10h и caller convention.

## 0x100a18b0 — CLaser_TurnOff

Скрывает луч, отменяет think и отдельно выключает оба sprite, передавая каждому скорость через parent-aware helper.

thiscall,167 байт. V.effects|=80;CancelThink10017ad0. Если Ldc!=NULL: spriteOff100a1960(this=Ldc), затем100c4ed0(fresh Ldc,by-value vector10222f34/38/3c). Повторить для свежего Le0. Это mutable global vector, не неизменный literal(0,0,0). Helper100c4ed0 принимает относительную скорость, добавляет parent velocity и распространяет изменение потомкам; поэтому «просто занулить velocity» не является точной заменой.

SpriteOff100a1960 **перезаписывает** sprite.effects=80 целиком и tail CancelThink; отличие от OR80 на самом лазере сохранено. Если оба endpoint pointers совпадают, helper вызывается дважды. L78 и trip latch80000 не очищаются; sprites не удаляются, pointers не сбрасываются. CancelThink может оставить engine timer родительского дерева, как описано в scheduler contract.

## 0x100a1a80 — CLaser_TurnOn

Показывает луч и endpoint sprites, обновляет dmgtime, выбирает render flags и назначает немедленный think независимо от величины damage.

thiscall,154 байта. V.effects&=~80; optional startSprite.On100a1b20; optional свежий endSprite.On; fresh G.time→fresh V.dmgtime. Приоритет spawnflag80 →(mode&f)|40; иначе100→|80; иначе200→|20; если ни одного — сохранить mode. Затем virtual8(0.0). L78 в этом теле не назначается; используется Spawn wiring. Trip latch не очищается, FireTargets отсутствует.

SpriteOn поддержка не сводится к снятию hidden: при sprite.message!=0 resolver ищет attachment entity; missing возвращает **до** снятия hidden. При found edict!=NULL записывает skin=index,body=trunc(frags),aiment=edict,movetype12; затем effects=0 целиком. Если (framerate не ordered0 и maxFrame>1 ordered) либо flag2, назначает AnimateThink10092610,virtual8(0),lastTime=G.time; затем frame=0. Если spriteOn вернул рано, CLaser всё равно продолжает включение и scheduling.

## 0x10094860 — CLaser_FireAtPoint_UpdateEndpointsAndDamage

Обновляет геометрию концов непосредственно либо через скорость endpoint sprites, затем всегда вызывает BeamDamage и Sparks.

thiscall `(Vector start BY VALUE, TraceResult*)`,RET10h,407 байт. Gate interpolation: spawnflag400 и оба Ldc/Le0!=NULL. Тогда startSprite velocity=(start−current sprite.origin)*10.0f через cdecl100c4ed0; после callback свежий endSprite velocity=(trace.endpos−current endSprite.origin)*10.0f. SUBSS затем MULSS, float constant101a1ee0. Own V.origin/angles здесь напрямую не меняются: beam ранее привязан entity/entity, а movement выполняется отдельно. Относительность velocity helper относительно parent сохраняется, даже если наивно хотелось бы absolute delta velocity.

Иначе optional startSprite→100c4550(sprite,startXYZ), optional endSprite→100c4550(sprite,trace.endposXYZ); затем own V.origin=start (XY затемZ), свежий own V.angles=trace.endpos(XY затемZ). 100c4550 вызывает parent-aware100c4590(entity,by-value vector,updateLocal=1). Скорости в этой ветви не обнуляются.

После обеих ветвей всегда BeamDamage100926e0(trace), затем Sparks(&stack start,trace+14h). Нет локального gate active,trace fraction,damage==0. BeamDamage сам Relink и решает damage/heal; Sparks использует endpoint trace уже после callback. Endpoint pointers/positions между callback перечитываются, никакого snapshot всех сущностей не создаётся. Decompiler-прототип с тремя float отражает by-value Vector ABI, не три независимые настройки.

## 0x1009fbf0 — CLaser_StrikeThink

Вычисляет исходную и целевую точки, проводит первую трассу для damage/геометрии, отдельную трассу для trigger target и в конце назначает следующий think через0.1 секунды.

Экспорт `?StrikeThink@CLaser@@QAEXXZ`,ordinal300,thiscall,790 байт. Сначала snapshot V.origin в local start. При L100!=0 вызывает locus position100b8110(&temporary,L,NULL,S+L100); возвращённый Vector копирует в local start. Затем имя `S+fresh V.message` используется в обеих ветвях: L104==0 → reviewed RandomTarget1009a090(name); found копирует target.origin в L.firePosition, missing сохраняет **предыдущий** firePosition. L104!=0 → locus velocity100b8240(&temporary,L,NULL,name), local start+result по ADDSS записывает в firePosition. Значение L104 здесь только boolean, не enum разных modes.

Считывает signed stoppedBy=Lfc: <=1 даёт ignoreMode0; 2/3→2; >=4→1. Независимо `glassFlag=stoppedBy&1`. Native предварительно XOR EBX, SETLE BL,INC EBX, поэтому передаётся полный корректный int0/1/2, не мусор старших байтов из decompiler char. Wrapper1011a820 даёт engine flags `(ignoreMode==1?1:0)|(glassFlag!=0?100h:0)`. Следовательно значения2/3 передают mode2 в wrapper, но **не** engine bit2. Отрицательные stoppedBy используют mode0, lowbit всё ещё действует.

При Lf8==0 первый end pointer=&L.firePosition. При Lf8!=0 строит local end=start+normalize(firePosition−start)*4096.0f. Норма: float Y²+X²+Z² → double sqrt (exceptional helper только при ordered отрицательной сумме) → float. Ordered length==0 даёт (0,0,1); иначе float reciprocal/component multiply, включая NaN. Продление не перезаписывает L.firePosition. First trace1011a820(start,end,ignoreMode,glassFlag,NULL,&trace). Затем FireAtPoint получает local start BY VALUE и trace.

После FireAtPoint свежий V.target!=0: G.trace_flags(+84)=1 без восстановления; вторая TraceLine1011a800(&local start,&**свежий L.firePosition**,0,NULL,&trace). Она не использует projected end, первый hit или stoppedBy flags. HitFilter10094d70 вернулNULL→fresh spawnflags&=~80000. NonNULL и latch clear→FireTargets(S+target,hit,L,3,0.0), после callback fresh spawnflags|=80000. NonNULL при latch set не срабатывает. При target==0 latch не очищается; смена hit без разрыва не переармирует. Все побочные эффекты callback и отдельная trace сохраняются.

Наконец virtual8(0.1f), даже если FireTargets callback выключил лазер и CancelThink отменил timer: этот tail снова назначает время. Здесь нет active/effects gate и нет отмены при отсутствующем target entity. Это порядок исходного тела; интерпретировать его как исправленное безопасное поведение нельзя.

## Что остаётся отдельно

Полный CSprite lifecycle/animation/ownership, engine trace/RNG/scheduling implementation, клиентский renderer и восстановление компилируемого исходника остаются самостоятельными задачами. Следующий участок: CSprite factory10092200, init1009f460, Create1009f400, On100a1b20, Off100a1960, AnimateThink10092610 и их Save/Restore/Spawn wiring. Перечисленные support captures пока не считаются разобранными карточками, если отдельный REVIEW не существовал ранее.
