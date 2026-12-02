# CFuncTrainButts: исходная цепь brush motion

Статический разбор шести новых сохранённых C-файлов server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json): 14 C/14 ASM, RTTI/vtable, два PE exports, 12 ENTVARS descriptors. [capture.py](capture.py) воспроизводит данные; [verify.py](verify.py) независимо сверяет native bytes/ABI. Автор прочитал первичные C/native; отдельный аналитик, runtime достижимость и готовая реконструкция не заявлены.

## Layout и неизменяемые границы

Все offsets/addresses hex. E=private object, V=[E+4], S=[[10223188]+98h]. Allocation180h, vtable101a4310, RTTI CFuncTrainButts → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity, mdisp=0. Slots: +8 scheduler1000e1f0, +2c Spawn10011730, +30 Precache1000df90, +34 KV10102480, +38 Save10102b20, +3c Restore10102890, +40 Caps10010960, +d0 predicate1000db80, +e0 base Think1000e2a0, +e8 Use10012370. PropThink10010cc0 ставится в E+78 как callback, не в vtable.

Native ENTVARS: origin8 POSITION_VECTOR8; mins dc/maxs e8 VECTOR7; model b8 MODELNAME16; movetype108/solid10c INTEGER10; iuser1=248 INTEGER10 (ось), iuser2=24c INTEGER10 (вычисленная граница), iuser3=250 INTEGER10 (параметр/фактически используемый порог), fuser1=258 FLOAT0 (шаг и speed), vuser1=268 VECTOR7 (исходный origin). Все count1; model/mins/maxs flags1. Сохранение унаследовано от [BaseToggle](../server-toggle-persistence/contract.md), новые собственные descriptors не добавлены.

Цепь: Use(nonNULL activator) → schedule(.1) → E.Think=PropThink → ручная запись origin/reset → LinearMove(destination,speed) → E.Think=LinearMoveNow. Последние helpers разобраны в [movement queue](../server-queue-b/contract-extra.md) и [parent scheduling](../server-queue-b/contract-parent.md). Не считать PropThink автоматически повторяющимся tick с прежним callback.

## 0x10012550 — func_trainbutts_ExportThunk

PE export func_trainbutts ordinal600 выполняет пятибайтовый JMP factory1000fd40.

E9 сохраняет аргумент pev и исходный stack. Развёрнутая Ghidra factory внутри export C — представление декомпилятора, не второе allocation. Экспорт PropThink имеет отдельное имя ?PropThink@CFuncTrainButts@@QAEXXZ и ordinal232; его адрес10010cc0 дополнительно подтверждает владельца callback.

## 0x1000fd40 — CFuncTrainButts_Factory

Выделяет180h bytes с vtable101a4310/pev либо возвращает existing private pointer без проверки класса.

92 native bytes, входной pev на stack, EAX=result, plain RET. При NULL pev вызывает CreateEntity10222f9c; success использует edict+80h. Затем pev+20c → edict, existing edict+7c возвращается без перезаписи+4. Иначе PvAllocEntPrivateData10223044(edict,180h), success пишет vptr и pev. Остальные поля здесь не инициализируются явными stores. NULL CreateEntity оставляет последующее разыменование NULL+20c, NULL allocation — XOR EAX,EAX и запись [EAX+4]=pev. Не превращать Ghidra iRam00000004 в нормальный global и не объявлять OOM безопасным.

## 0x10011730 — CFuncTrainButts_Spawn

Создаёт MOVETYPE_PUSH/SOLID_NOT brush, relink через model/size/origin и сохраняет исходный origin; отдельно вычисляет iuser2, хотя PropThink ниже использует iuser3.

Порядок native216 bytes: свежий V.movetype108=7; свежий V.solid10c=0; SetModel(own edict,S+model). Затем helper1011a030(V,&V.mins,&V.maxs) передаёт engine SetSize. После этого10119fe0(E,&freshV.origin) передаёт engine SetOrigin; concrete virtual+d0=1000db80 возвращает0, поэтому player-specific write E+618 в helper здесь не выполняется. Engine callbacks и свежие чтения pev не переставлять. Локально angles/effects не сбрасываются.

Для axis iuser1=0/1/2 читает соответствующий origin X/Y/Z и вычисляет float32(CVT int32 iuser3 + origin[axis]); CVTTSS2SI сохраняет trunc-toward-zero int32 в iuser2. Int32→float использует CVTDQ2PS и текущий FP rounding mode. Invalid/out-of-int32-range результат при masked exceptions даёт INT_MIN. Для иной оси iuser2 остаётся прежним. Затем при любой оси копирует все12 bytes freshV.origin в vuser1. Нет schedule, PropThink assignment, axis clamp, positive-speed guard или поправки iuser3 на вычисленную границу.

## 0x10010cc0 — CFuncTrainButts_PropThink

Для оси0/1/2 добавляет fuser1 к координате, пока та меньше float(iuser3), и сбрасывает весь origin к vuser1 при достижении порога; затем передаёт LinearMove вектор, у которого локально заполнена лишь одна координата.

303 native bytes, thiscall без stack args, RET. Native comparison COMISS threshold,coordinate / JBE пропускает прибавление при coordinate>=threshold либо unordered. Иначе выполняется ADDSS coordinate+fuser1 и свежий E.pev reload. После этого сравнение COMISS coordinate,threshold / JB пропускает reset при coordinate<threshold или unordered; equality сбрасывает весь XYZ посредством QWORD+DWORD copy vuser1→origin. Ни положительность fuser1, ни delta-time, ни длина frame не участвуют. Threshold всегда signed iuser3→float, **не iuser2**, вычисленный Spawn. Поэтому не исправлять код на origin+distance или подразумеваемый endpoint.

Для оси вне0..2 обе coordinate/reset ветви пропускаются, но финальная indexed store выполняется всё равно. Функция резервирует12 bytes локального stack [EBP-c..EBP-1], нигде не инициализирует вектор целиком, затем пишет только [EBP+axis*4-c]=float(iuser3). После этого читает все три slots и передаёт XYZ BY VALUE плюс fuser1 в101025c0, callee RET10h. Для валидной оси два slots содержат прежние stack bytes; их фактические runtime значения этим статическим разбором не определены. Для невалидной оси store выходит за трёхэлементный local vector; возможность повреждения stack подтверждена отсутствием guard, достижимость с карт не проверена. Это native факт, а не только uninitialized local в Ghidra.

LinearMove сохраняет destination в private E+158/+15c/+160, speed E+164, заменяет E+78 на101026e0 и вызывает100c4850. PropThink не восстанавливает свой callback, не записывает completion callback E+154 и не задаёт свой следующий interval. Ручная запись origin/reset здесь не вызывает SetOrigin напрямую; последующий helper имеет отдельную lifecycle-семантику. Ни один результат helper не проверяется. Из этого кода нельзя обещать корректный циклический поезд: описана исходная последовательность, включая незаполненные данные.

## 0x10012370 — CFuncTrainButts_UseArmPropThink

При ненулевом первом аргументе activator запрашивает relative schedule0.1 и только затем устанавливает PropThink callback; NULL activator ничего не делает.

Thiscall(activator,caller,useType,value), RET10h, native37 bytes. Проверяет только DWORD[EBP+8]!=0, без player/alive predicate или разыменования activator. Caller/useType/value не читает: OFF также включает callback, если activator ненулевой. Вызов own virtual+8 получает float32 bit pattern3dcccccd; concrete slot1000e1f0 использует parent-aware scheduler. После callback выполняет E+78=10010cc0, перезаписывая изменения этого поля, сделанные scheduler. Порядок schedule→assignment существенен. Никаких targets, speed/axis guards или остановки движения в этом теле нет.

## 0x10010960 — CFuncTrainButts_ObjectCaps

Всегда возвращает полный EAX0 после необязательного parent.virtual40.

15 native bytes: parent=[E+14], NULL пропускает callback; иначе ECX=parent, virtual40, затем XOR EAX,EAX и RET. Side effects сохраняются, parent result отбрасывается. Не FCAP_DONT_SAVE: методы сериализации CBaseToggle остаются подключены. Это отдельный слот конкретного класса, не alias на похожие соседние caps bodies.
