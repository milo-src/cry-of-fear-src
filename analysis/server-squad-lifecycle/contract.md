# Отряды: решения AI, коридор огня и сохранение состояния

Статический pass30 исходного server `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Одиннадцать новых pending-тел; игра и DLL не исполнялись и не изменялись. Названия функций описательные, не утверждение о восстановленных исходных символах. Адреса и offsets ниже hex; decimal значения отмечены либо употреблены как обычные количества. M — private receiver ECX, V=[M+4], G=[10223188]. Обычные FP-формулы описаны для masked exceptions; поведение trap/engine FP mode отдельно не восстановлено.

RTTI подтверждает CSquadMonster vtable101af8e4 и CFlier101afb7c. У обеих slots1b8/1cc/1ac/194 ведут соответственно в10100c20/10100ca0/10100ce0/101011d0. Только CSquadMonster имеет18c→10100d30,38→10101170 Save,3c→10101130 Restore; CFlier переопределяет собственные Save/Restore и schedule selector. Нельзя менять местами ReadFields10117010 и WriteFields1011adc0: native вызовы и slots подтверждают именно эти направления. CFlier support10041a40/10041b90 вызывает squad Restore/Save, затем обрабатывает свой слой; полноценные новые карточки этих support-функций здесь не заявлены.

Native MONSTER descriptors подтверждают conditions180, enemy EHANDLE184, currentState224, idealState228, schedule-associated activity/status и enemyLKP2f4. SQUAD10219a18 — пять descriptors: leader368 type4/count1, members370 type4/count4, enemyEluded398 type12/count1, lastEnemySight394 type15/count1, mySlot39c type10/count1. Aggregate mask390 не сериализуется этой таблицей. ENTVARS подтверждает origin8, absminc4, absmaxd0, sizef4, targetname1d0. G.forward28, G.up34, G.right40 привязаны к native engine ABI/header; RIGHT здесь нельзя ошибочно назвать forward.

`Valid(H)=10017780` проверяет ненулевой edict и его serial. `Resolve(H)=10017790` и отдельный100177a0 возвращают private pointer edict+7c при таком edict; private всё ещё может быть NULL. Они не проверяют alive/free/class и не удерживают lifetime. `Set(H,P)=10017740` разобран в прежнем пакете. Shared helpers и поля ниже не превращают поддержку в дополнительный REVIEW. Полные ранее закрытые связи доступны в [координации отряда](../server-squad-coordination/contract.md), [монстр-state/save](../server-monster-state/contract.md), [serializer](../server-serializer/contract.md) и [death/detach](../server-derived-death/contract.md).

## 0x10100c20 — CSquadMonster_CheckCurrentEnemyAndExchangeLkp

ABI ECX=M, один stack DWORD, RET4; этот caller argument вообще не читается. Полный EAX результата базового100bd100 сохраняется в EDI и возвращается после squad-операций. Ghidra zero-argument declaration теряет cleanup. Сначала без Valid/NULL guard Resolve(M184), затем100bd100(M,resolvedOwnEnemy). Подмена переданной снаружи цели текущим own enemy реальна; это не tail delegation исходного аргумента.

Базовый100bd100 может менять conditions/LKP, выполнять virtual callbacks, RNG и route-refresh. Его начало вызывает virtual114 с переданным pointer, затем разыменовывает этот pointer для virtualbc без NULL guard. Поэтому NULL current enemy небезопасен, даже если позже у squad нет leader. Входной результат базового тела вычисляется до всех squad checks; точная полная политика базового enemy assessment остаётся отдельной pending-функцией, а не новым контрактом в этом пакете.

После базового вызова проверить Valid(M368). При false вернуть сохранённый результат. Иначе Resolve(M368), выбрать L=resolved либо M, затем Resolve(L184) и ПОСЛЕ него заново Resolve(M184). Равенство private pointers, включая обаNULL, допускает обмен; при неравенстве ничего не копировать. Если сохранённый result!=0, вызвать10101550(M), копируя own LKP в заново resolved leader. Если result==0, вызвать10101230(M), копируя заново resolved leader LKP в own. Копирующие helpers сами повторно разрешают leader с fallback на M; этот объект может отличаться от L, использованного для сравнения enemies.

После copy вернуть исходный result из EDI, а не incidental EAX helper (raw z-компонент). Здесь нет записи enemyEluded398 или lastEnemySight394, проверки видимости/классификации/жизни, обновления slot masks или очистки leader. Базовые effects не отменяются при любом последующем squad отказе; current enemy может измениться во время базовых callbacks до повторных чтений.

## 0x10100ca0 — CSquadMonster_AcceptCoverPointOutsideMemberRadius

ABI ECX=M, один stack указатель point Q, RET4; полный EAX0/1. Если Valid(M368)==0, немедленно вернуть1, не разыменовывая Q. Иначе вызвать10101490(M,Q,float128.0), точные bits43000000; ненулевой результат helper превращается в0, нулевой — в1. Два пути возвращают literal1, не произвольное отрицание оставшегося EAX.

Helper заново проверяет leader, разрешает четыре member handles плюс самого leader и измеряет горизонтальную XY-дистанцию с inclusive radius comparison; Z игнорируется. Поэтому own M может учитываться через member slot/leader, а флаг alive/дедупликация не добавляются. При invalid leader между проверками helper может вернуть0 и wrapper принимает точку. NULL Q при valid squad не защищён; NaN/прочие FP-граничные случаи определяются прежним точным контрактом10101490. Wrapper не делает trace, не проверяет опасность/укрытие и не записывает маршрут или выбранную точку.

## 0x10100ce0 — CSquadMonster_PropagateNewEnemyBeforeIdealState

ABI ECX=M, без stack args. Сначала вызвать1000b000(M) и проигнорировать его EAX. Этот helper лишь читает schedule230 и при nonNULL возвращает schedule.interruptMask8 & M180, иначе0; у него нет записи state. После этого current M224 должен быть ровно1 либо3, а RAW DWORD M180 иметь bit10000. В отличие от базового GetIdealState этот gate не маскирует condition текущим schedule interrupt mask.

При двух пройденных gates проверить Valid(M368); при true Resolve(M184) и10101380(M,resolvedEnemy). Own enemy заранее не проверяется на valid/nonNULL. Helper снова проверяет leader и при valid squad плюс NULL enemy печатает diagnostic; при другом enemy распространяет его с history/LKP/condition effects по прежнему контракту. Никакой ошибки не останавливает последующее вычисление ideal state.

Любой путь, включая непройденные gates, заканчивается tail JMP100c27c0 с исходным M. Stack восстановлен до tail-перехода; эффективный plain RET и полный EAX=m_IdealMonsterState от базового GetIdealState, не bool. База заново вычисляет1000b000 и использует текущие conditions/schedule; распространение enemy перед ней может изменить эти поля. Таким образом squad propagation возможна даже при нулевом первом schedule-masked результате, а дальнейший base ideal transition всё ещё может отсутствовать. Сам wrapper не гарантирует переход в state2 и не очищает bit10000.

## 0x10100d30 — CSquadMonster_SelectChaseFailedScheduleOverride

ABI ECX=M, stack DWORD scheduleType, RET4; EAX schedule pointer либо результат базового selector. Только exact DWORD13 decimal (0d hex) возвращает literal10213718 без callbacks или записи M. Для любого другого DWORD восстанавливается исходный stack argument и выполняется tail JMP1008ca70(M,type); его defaults, diagnostics, virtual calls и возможный NULL остаются базовой политикой.

Native record10213718 имеет ровно пять DWORD: tasks102136d8, count8, interruptMask00033c00, soundMask00000020, namePointer101bf0b8. Строка name — `tlChaseEnemyFailed`. Восемь task записей по8 bytes сохраняют пары (integer ID, raw float data): (87,0), (1,0x3e4ccccd), (71,0), (20,0), (92,0), (90,0x40000000), (32,0), (1,0x3f800000). Numeric IDs не подменены enum иной версии SDK; этот selector не выполняет задачи, не копирует запись и не владеет её памятью.

Concrete binding доказан для CSquadMonster slot18c; CFlier использует другой override. Поэтому нельзя применять эту таблицу ко всем производным. Возврат указателя на статическую запись не доказывает runtime запуск/успех chase-failure сценария; consumers StartTask/RunTask и внешние callbacks остаются своими отдельными контрактами.

## 0x10100da0 — CSquadMonster_CheckFriendlyFireCorridor

ABI ECX=M, stack DWORD includePvsClient, RET4, полный EAX0/1. Ноль означает найденного блокирующего кандидата ЛИБО отсутствие valid enemy после стартового допуска;1 — дальнейшее выполнение разрешено этой геометрической проверкой. Если argument==0 и Valid(M368)==0, немедленно1 ДО проверки enemy, и глобальные направления не меняются. Nonzero argument обходит этот early-success независимо от наличия squad. Далее создать три local plane records через100d2bf0, обнуляя только DWORD active flags; при invalid M184 вернуть0.

После Valid(M184) отдельно100177a0 разрешает enemy private. Его NULL не проверяется. Сохранить V=[M+4] в ESI, вызвать enemy.virtualfc с local hidden output pointer и использовать возвращённый EAX как указатель Vector без NULL guard. Для конкретных CSquadMonster/CFlier fc→1000d4a0, который пишет midpoint(absmax+absmin)*float0.5 и возвращает output pointer; произвольный enemy override внешний. После callback вычесть origin из ПРЕЖНЕГО V, загруженного перед callback, с float32 округлением каждой компоненты. Это не own eye position и не enemy origin по умолчанию.

Вызвать cdecl1011a8d0(outAngles,&delta), затем10119320(returnedOutAngles). Первый helper передаёт delta engine VecToAngles10222f70 и копирует три float32 из local buffer в out; второй — tailJMP engine MakeVectors10222f94. Caller снимает суммарно12 stack bytes. Эти engine calls меняют глобальные направления; старые значения forward/right/up не восстанавливаются. Точная engine обработка zero/NaN direction и нормализация находятся вне данного native тела.

После MakeVectors заново прочитать V и current G.right40. Получить w=float32(double(V.size.x)*1.5), где1.5 — native double101a1e88; не float multiply и не abs/half-width. Построить A=origin−right*w с отдельным float32 multiply/subtract на компоненту. Заново прочитать size.x и вычислить тот же double→float масштаб для B=origin+right*w с отдельными float32 multiply/add. Сформировать Nminus=right*float(-1.0), а не побитовый XOR знака. Для произвольного отрицательного/nonfinite size нет clamp, исправления знака или раннего отказа.

Затем построить три плоскости: sideA normal=current right, through A; sideB normal=Nminus, through B; forwardPlane normal=fresh G.forward28, through fresh M.V.origin. Native local records находятся соответственно EBP−60, EBP−74 и EBP−4c. Нормали копируются, D вычисляется как float32(float32(Py*Ny + Px*Nx)+Pz*Nz) с округлением каждого multiply/add. Plane setters не вызывают engine. При обычных finite ортонормированных направлениях это полубесконечный коридор вперёд шириной2*w, без ограничения длиной до enemy и без ограничения вдоль up; это только геометрическое объяснение, не дополнительное native условие.

Resolve(M368), L=nonNULL result либо M. Обойти четыре Resolve(L370+8*i), затем пятым L; база/leader фиксируются один раз, каждый handle разрешается отдельно. NULL candidates и C==M пропускаются. Для каждого другого C проверить point=C.V.origin последовательно forwardPlane, sideA, sideB через100d2c50. Перед каждой проверкой заново читать C.V и адрес origin. Первый ненулевой результат всех трёх даёт немедленный0. Проверка inclusive ordered signed-distance>=0; equality блокирует, NaN distance не проходит. Не проверяются alive, collision hull, enemy/relationship/classification, видимость, размер кандидата или дедупликация.

Если все пять кандидатов не заблокировали и argument==0, вернуть1. При argument!=0 вызвать engine FindClientInPVS10222f8c с current M.V.edict20c. NULL edict результата →1; иначе вызвать EntOffsetOfPEntity10223060 и только ненулевой offset допускает дальнейшие проверки. Это НЕ IndexOfEdict10223064. Проверяется origin возвращённого edict напрямую по edict+88, без private lookup: те же три plane tests в том же порядке, все true→0, иначе1. Здесь не перечисляются все игроки, не сверяются team/alive/self, не проводится trace; смысл выбора одного PVS-клиента — внешняя engine граница.

Native-only wrapper10101080..10101087 имеет `PUSH0; CALL10100da0; RET`, без saved C и без новой REVIEW. Exact LE32 raw .rdata/.data search не нашёл pointer ни на основное тело, ни на wrapper; instruction-aligned static E8/E9 scan фиксирует wrapper→body. Это ограниченные статические observations, не доказательство недостижимости через indirect/computed/external вызовы. Функция не резервирует slots, не пишет conditions и не наносит damage; её side effects — local stack, engine direction globals и effects внешних callbacks.

## 0x10101130 — CSquadMonster_RestoreFiveSquadFields

ABI ECX=M, stack reader R, RET4, полный EAX. Сначала100c19a0(M,R). При EAX==0 вернуть этот0 без собственного ReadFields. При ненулевом результате вызвать10117010 с ECX=R и stack `"CSquadMonster",M,10219a18,5`; вернуть полный EAX reader, без post-cleanup и без normalization. Это Restore, не Save, несмотря на decompiler void и раннюю ошибочную навигационную подпись.

Inherited Monster Restore проходит Toggle/Animating/Base chain, затем читает свой49-field block, очищает route/schedule/taskstatus/activity и при invalid enemy conditions; эти cleanup выполняются даже при собственном reader result0. Поэтому отказ на входе squad layer не означает отсутствия изменений в M. ReadFields mismatch собственного block token возвращает0 с rewind header, но не откатывает уже прочитанные inherited layers; подробные cursor/token/field-clear semantics — в serializer.

Свой SQUAD block содержит leader368, четыре member handles370, enemyEluded398, lastEnemySight394 и mySlot39c с native типами/количествами из общей таблицы. lastEnemySight — относительное TIME type15, а mySlot — INTEGER type10. Aggregate mask390 отсутствует и здесь не вычисляется из сохранённых участников/mySlot. Нет проверки целостности squad, взаимных links, alive/serial после reader или очистки runtime aggregate occupancy. Возвращаемый1 reader также не является доказательством полной корректности каждого поля при внутренних recoverable ошибках.

## 0x10101170 — CSquadMonster_SaveFiveSquadFields

ABI ECX=M, stack writer W, RET4, полный EAX нижнего Save либо writer. Сначала100c1ec0(M,W); при0 сразу return0, не записывая собственный блок. После успешного нижнего вызова заново читать V и G.stringBase98. Выбрать diagnosticOwner=pool+V.targetname1d0, если targetname DWORD!=0, иначе pool+V.classname0. Не netname1d4 и не enum/name отряда; строки не валидируются.

Вызвать1011adc0 с ECX=W и пятью stack args: diagnosticOwner, literal`CSquadMonster`,M,10219a18,5. Возвращается полный EAX writer без постобработки; generic writer на обычном return выдаёт1 даже при некоторых overflow/warning путях. Этот status не обещает целостный сейв. OwnerLabel нужен diagnostic, имя serialized block отдельно — CSquadMonster.

Все пять native descriptors те же, что в Restore. Никакого сохранения aggregate390, пересчёта count, нормализации handles/mySlot или изменения enemyEluded/lastSight в этом wrapper нет. Сериализация inherited layers происходит раньше собственного block, так что downstream error не даёт транзакционного rollback. Concrete CSquadMonster38 binding и CFlier direct caller подтверждают связь; полный мировой save pipeline/engine relocation остаётся отдельным уровнем.

## 0x101011d0 — CSquadMonster_OnScheduleChangeReleaseSlotThunk

Всё native тело — пять bytes E9 tailJMP10101980, ECX=M, без stack args, effective plain RET. Ghidra разворачивает release implementation внутрь псевдокода, но дополнительных writes/calls в этом entry нет. Slots194 CSquadMonster/CFlier направлены сюда; смысл schedule-change hook связан с уже разобранным scheduler, а не с guessed callback signature.

Release helper при M39c==0 ничего не меняет. При ненулевом mySlot требует Valid(M368); invalid leader сохраняет прежний mySlot. При valid Resolve leader с fallback M, делает L390 &= ~M39c, затем M39c=0. Он не исключает split marker400 и не проверяет, кто фактически владеет bits; если snapshot/links повреждены, «исправление» native поведения не добавляется. Полный EAX incidental, не гарантированный bool; wrapper его не изменяет и не вызывает base hook, detach или выбор нового schedule.

## 0x100d2bf0 — HalfSpace_InitInactive

ABI ECX=P (plane record), без stack args, plain RET; EAX=P. Единственная запись DWORD[P+10]=0. Первые16 bytes normal/distance не инициализируются, allocation/constructor virtual table отсутствует. Это не zero-fill всей структуры. NULL P небезопасен. Для local geometry10100da0 именно такой inactive record создаётся трижды перед enemy validation; последующий ClassifyPoint при inactive не читает старый normal/distance или входной point.

## 0x100d2c00 — HalfSpace_SetFromNormalAndPoint

ABI ECX=P, stack normal pointer N и point pointer Q, RET8. Сначала raw MOVQ N[0..7]→P[0..7], затем DWORD N+8→P+8. После этого читать Q.x/y, умножить их на уже записанные P.normal.x/y, складывая y-product+x-product в float32. Затем читать Q.z и умножить на P.normal.z. Записать DWORD active[P+10]=1 ДО финального ADDSS z-product и записи distance[P+c]. Формула distance=float32(float32(float32(Q.y*N.y)+float32(Q.x*N.x))+float32(Q.z*N.z)).

Полный EAX на обычном return равен исходному Q pointer: последняя загрузка EAX=[EBP+c], далее arithmetic/store его не меняет. Это не P, не success bool и не float result. Normal не нормализуется, length/zero/NaN не проверяются; point/normal NULL не защищены. Сначала копируется normal, затем читается point, поэтому при alias Q с P нельзя заменять тело предварительным snapshot обоих входных vectors. Во время FP trap active уже может быть1 до финального distance store; обычный masked execution завершает обе записи.

## 0x100d2c50 — HalfSpace_IsPointOnOrInFront

ABI ECX=P, stack point Q, RET4; полный EAX0/1. Сначала integer DWORD active[P+10]==0 →0 без чтения Q/normal/distance. Любой ненулевой raw DWORD допускает calculation; ошибочное Ghidra float comparison исключило бы некоторые bit patterns, но native это обычный CMP DWORD0.

При active читать Q.x/y/z и compute float32 dot в порядке y-product+x-product, затем z-product, после чего float32 signedDistance=dot−P.distance. COMISS signedDistance,float0 (native constant101a1370), JB→0; иначе1. Таким образом ordered distance>=0 включая +0/−0 проходит; NaN (unordered CF1) и negative проходят в0. Положительная infinity допустима, кроме операций вроде inf−inf, давших NaN. EPS tolerance, normal normalization и finite guards отсутствуют. P/Q не изменяются; active0 разрешает NULL Q, active!=0 — нет.

## Доказательства и оставшиеся границы

capture.py получает bounded ASM из неизменной DLL и сверяет every byte с raw PE; сохраняет native RTTI/tables/API/schedule literals, saved C pins, instruction-aligned E8/E9 scan и exact LE32 .rdata/.data references. verify.py независимо отображает PE, воспроизводит machine bytes/raw tables/scan/pins и проверяет ABI/branch anchors. Отдельный replay проверяет воспроизводимость файлов. Native-only10101080 добавлен как support без фиктивной C-карточки.

Основные squad entry points этого прохода теперь разобраны; общая координация/recruitment находится в pass29, release/detach/death — в прежнем derived-death. Последующий [enemy-assessment пакет](../server-monster-enemy-assessment/contract.md) закрывает полный базовый CheckEnemy100bd100 и concrete callbacks100bda50/10013ef0/10013550. Отдельный [CFlier lifecycle](../server-flier-lifecycle/contract.md) разбирает свои перечисленные concrete overrides, включая Save/Restore; прежние support-описания и11 REVIEW этого squad-пакета сохранены. Дальнейшие task consumers и engine VecToAngles/MakeVectors/FindClientInPVS implementation остаются самостоятельными границами. Сохранённые runtime maps/геометрия и callbacks lifetime здесь не проверялись. Игровая реализация, parity и исправление исходных native особенностей не выполнялись.
