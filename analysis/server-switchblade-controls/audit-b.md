# PASS282 — CSwitchblade Fidget / ItemPostFrame / WeaponIdle

Полностью прочитаны три оригинальных canonical C и native тела: **1716 байт /439 инструкций**. DLL не выполнялась. SHA256 исходного hl.dll `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `audit-b.json` содержит точные originalPE bytes, полный ASM, C SHA,58 смысловых адресных точек, два literal pin и старые REVIEW dependencies. Имена методов — аннотации роли, не заявленные debug symbols.

W=this,P=[W+160], V=[object+4],G=[10223188],now=float[G]. Смещения hexadecimal, номера sequence ниже decimal. W128 по известному Item descriptor — m_iSprintState, W140 — m_iSuicideState; эти тела используют их как собственные gate/state и не восстанавливают физику. W204 — b_KnifeStance, читаемый здесь как **BYTE** mode, без вывода о ширине сериализованного поля. W1f8 — m_iBloodAmount, integer body tracker в данном классе. Native names закреплены root identity таблицами 1021b700/1021b710. Поле V114 — **body**, не skin (native descriptor1021acc0). Primary/secondary/idle deadlines W1cc/1d0/1d8; W12c — deadline последовательности. Все 3 thiscall() без stackargs, plainRET. Animation virtual198 получает `(sequence,1,0)`, callee очищает 12bytes. Внешние методы могут менять fields; описанные перечитывания следуют native, не гипотетической атомарности объекта.

## 0x10079560 — CSwitchblade_Fidget

При свободных таймерах и нулевых состояниях запускает редкую дополнительную анимацию, выбирая одну из трёх последовательностей текущего режима. Сам метод не назначает длительность или новые deadlines.

Полный диапазон `[10079560,1007968a)`,298 байт. Один initial snapshot now используется для W1cc,W1d0,W1d8 в этом порядке. COMISS(deadline,now)/JA отказывает только ordered future: равенство и NaN любой стороны проходят. Затем оба **полных DWORD** W128 и W140 должны равняться 0. Ни reloadW1f0, ни tertiaryW1d4 не читаются.

Первый engine RandomLong cell102230b0 получает cdecl `(0,599)`, callerADDESP8. Только полный EAX==50 продолжает. **После** этого callback проверяется BYTEW178==0. Затем BYTEW204 выбирает ветвь; оба аргумента `(0,2)` второго RNG уже PUSH до JE и действительно присутствуют в обеих ветвях (Ghidra в ненулевой ветви теряет аргументы). Возврат 0/1/2 выбирает seq20/21/22 при исходном mode0, либо 23/24/25 при исходном mode!=0; другие значения не вызывают анимацию. Для результата 2 native дважды вычитает 1, получая EAX0 и PUSH его как третий animation аргумент. Это не передача rawRNG третьим аргументом.

Mode выбирается ДО второго RNG и не перечитывается после него: callback может изменить W204, но текущая animation останется в выбранной группе. Напротив изменения W178 и W204 в первом RNG учитываются. Timer/state gates после callbacks повторно не проверяются. Нет собственного восстановления timer,body,mode или lock; все эффекты внешней анимации остаются её контрактом. ESI сохраняется; EAX зависит от последнего пути, нет стабильного boolean return.

## 0x10079990 — CSwitchblade_ItemPostFrame

Обновляет степень окровавленности body, затем переключает прыжковые и двигательные анимации. На всех обычных путях вызывает общий weapon frame. Несовпадение animation и duration indices в нескольких ветвях — подтверждённое оригинальное поведение.

Полное тело `[10079990,10079e9e)`,1294 байта. До остальных gate: если W128==2 и W1f0==0, сбросить W128=0. При W1f0!=0 state2 сохраняется. Это отличается от шприца и не заменено общим шаблоном.

### Body до animation gates

P snapshot из W160, signed DWORD P1f08 выбирает bucket: `<2→0`, `2..5→1`, `6..8→2`, `>=9→3`. Отрицательные значения, включая INT_MIN, дают 0; сравнения не unsigned. P1f08 остаётся числовым полем без неподтверждённого имени. Existing server-player-branch-knife связывает его увеличение с body-hit callbacks: варианты1/2 требуют точный BloodColor247, вариант3 не делает color gate; данный consumer переводит этот счётчик в body variant. W1f8 обновляется только при отличии. Затем актуальный W.V.body114 сравнивается с выбранным bucket; при отличии **сначала** запись body, затем virtual19c(current owner, current body) с двумя stack DWORD и RET8 boundary, ECX=W в caller. Изменение tracker при уже правильном actual body не вызывает callback; неправильный actual body вызывает его даже при уже правильном tracker.

После body callback W160 перечитывается в EDI; без callback сохраняется исходный P. Последующие скорость и JustJumped используют этот post-body snapshot. Callback может изменить owner, reload,state или body; повторной нормализации body / reset 2 после него нет. Actual slot19c→1011f640 уже REVIEW: Weapon_SendBodyByteToExplicitPlayer. Он не использует ECX; NULL recipient даёт ранний выход, иначе MessageBegin/WriteByte/MessageEnd для WeaponBody. Caller записывает pev.body до этого sender. Клиентское применение body groups и безопасность recipient остаются его внешними границами.

### Скорость и gate

Из P.V.velocity.x/y вычисляется `saved speed=f32(sqrt(f64(f32(f32(x*x)+f32(y*y)))))`. Сумма квадратов сначала float32. `UCOMISD(0,sum);JA` уводит в CRT1016be90 только при ordered negative sum; обычные суммы квадратов при masked exceptions этого не дают. NaN обрабатывается SQRTSD и сохраняет unordered. **В loop скорость заново не вычисляется**, во всех дальнейших motion predicates используется исходный local.

Собственные jump/motion блоки требуют W1f0==0, W128!=2 и строго ordered now>W1cc. COMISS(now,deadline)/JBE исключает equal и NaN. Сами эти gate не читают W140,W178,W1d4. Getter 100f5da0 вызывается на cached post-body P; затем state W128 читается снова.

### Jump и выбор длительности

Getter!=0/state0: W128=5 до выбора mode. При mode0 animation10, затем model; при mode!=0 **animation отсутствует**, сразу model. Duration индекс соответственно 10 или 13. Getter==0/state5: animation12 при mode0 или 15 при mode!=0, duration с тем же фиксированным 12/15. Остальные сочетания не выполняют jumptransition. Getter!=0,state5 не означает автоматический exit.

Каждый GetModelPtr 10223070 получает **один** cdecl currentW.V.edict, затем callerADDESP4. После возврата explicitsequenceconstant кладётся вместе с returnedmodel для 1000f390(model,sequence); caller очищает 8. Ни player.weaponanim21c, ни фактически назначенный engine sequence здесь не читаются. Mode уже выбрал controlflow; изменение mode во время animation/model callback не меняет durationindex этой ветви. Константа sequence устанавливается **после** GetModelPtr, поэтому volatileECX callback не разрушаетеё.

Duration 1000f390 ST0 сохраняется в localfloat32 d. Jumpstart пишет primary=`f32(f64(d)*double0.5+f64(now1))`, затем W12c=`f32(d+freshnow2)`. Jumpexit пишет primary=`f32(d+now1)`, заново now2, state0, idle=`f32(d+now2)`. Secondary не меняется. Последующие motion блоки не взаимоисключающие: jumpexit может начатьдвижение в том же входе и увидит новый mode после callbacks.

### Motion start/loop/stop

| Блок | Native условия | Animation / duration index | Записи |
|---|---|---|---|
| Start | savedspeed ordered>0; freshP.V.flags40000; state!=5 и!=1 | mode0:10/10; mode!=0:13/13 | state1 перед animation; primaryhalf-double; W12c full d+freshnow. |
| Loop | freshP flags40000; savedspeed ordered>0; state!=5 и==1; strict ordered now>W12c | mode0:11/11; mode!=0:14/14 | Только W12c=d+now; freshP после duration для stop. |
| Stop | cachedP flag40000 отсутствует **или** savedspeed ordered<=0; strict ordered now>W12c;state!=5 и==1 | mode0 animation12, mode!=0 animation15; **duration всегда 11** | primary=d+now1; затем freshnow2,state0,idle=d+now2. |

При наличии flag NaNspeed отвергается stop сравнением COMISS(0,speed)/JB; отсутствие flag допускает stop независимо от NaN. Loop не требует дополнительной проверки вновь вычисленной скорости и не читает velocity после getter. Postloopowner освежается только после выполненного duration; иначе stop использует cachedP с начала loop. Ни start,ни loop не меняют idle/secondary. Stop не меняет secondary / W12c. Negativeduration может сделать start→loop достижимыми в том же входе; mode может смениться между этими блоками, что учитывается новым чтением BYTEW204. Никаких clamps duration, nullchecksmodelowner или rollback сам wrapper не добавляет.

Финальный CALL 1011d560(this) исполняется и при закрытых gate, и после всех переходов; EAX проходит без изменения. Сохраняются EBP/ESI/EDI, stackalignment8 и callerstack восстановлены. Общий frame остаётся ранее разобранной зависимостью; его атаки/кнопки/физика не объявляются частью новой реконструкции.

## 0x1007a440 — CSwitchblade_WeaponIdle

При нулевом state и не находящихся в будущем таймерах проигрывает idle0 или 5 по текущему mode и ставит следующий idle на пять секунд после нового чтениявремени. Длительностьмодели здесь не запрашивается.

Полное тело `[1007a440,1007a4bc)`,124 байта. Первый clock 1011ab20 возвращает globaltime через ST0; W1d8 читается после callback, clock сохраняется float32 local. COMISS/JA отказываеттолько ordered future. Для primary/secondary используется один второй directG/time snapshot и такиеже future-only JA; equality и NaN проходят. Требуется W128==0, но W140/W1f0/W178/W1d4 не проверяются.

ModeBYTEW204==0 выбирает animation0, иначе 5, передаёт полные `(sequence,1,0)`. После animation **второй вызов clock 1011ab20**, FADD literal float5.0@101a9724 в x87, FSTP W1d8. Поэтому callback animation изменения time учитываются; duration helper1000f390/GetModelPtr отсутствуют. Только idledeadline меняется. ESI/EBP восстановлены,plainRET,booleanEAX не обещан. Само присутствие метода в vtable и fixtures прямого вызова не устанавливают все runtimecallers.

## Доказательства и пределы проверки

Использованы existingreview100f5da0/1011d560 (server-glock-frame),1000f390 (server-studio-events),1011ab20 (server-client-effects). 1011f640 — existing server-weapon-animation sender WeaponBody, support-only; native mapping подтверждён root identity. Duration helper возвращает уже float32 через FLD, не arbitraryextendedduration; его NULLmodel/sequence/numframes/fps границы остаютсявего контракте. Два literalpins double0.5 и float5 сверены с PE. Статический model/body/RNG/animation ABI не подменён SDK реализацией.

`fixtures_b.py`: **1748 случаев /69863 шага /438 из 439 инструкций**, Fidget359,Frame999,Idle390. Полные body bytes сопоставляютсяоригиналу, исполняетсяограниченнаямодель их инструкций сявными externalmocks. Единственныйнепройденный CALL10079a95 — ordered negativeCRT sqrt path, прочитанстатическибез искусственнойинъекции невозможнойобычнойсуммыквадратов. Проверены signedbucketedges,exactanimation/durationsequences,callbackmodefreshness,NaN/gates,ABI/RET/nonvolatiles/ST0/общий EAX. Полный scope/ограничения в`fixtures_b.md`. Не выполнялись game/engine, не доказывались runtimeparity или готовыеисходники.
