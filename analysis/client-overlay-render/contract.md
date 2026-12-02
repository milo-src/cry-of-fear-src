# Общая экранная модель: HeadShield, DualWield, книга и пользовательская модель

Pass236. Три ранее отсутствовавших тела client.dll:1008bab0,1008bce0,1008c7e0. REA/Ghidra12.1.4 C + observed procedure_info body ranges + native ASM; original SHA e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Только статический анализ. Поддержка1004bb80/1008cee0 уже имела REVIEW, повторно в процент не включена. Новые read/branch findings дополняют client-scene-messages и client-dual-messages без изменения их исторических пакетов.

# Общая структура вместо разрозненных globals

E=10550348 — x86 cl_entity_t, размерbb8 (3000 decimal), конец10550f00 не включён. Структурные offsets вычислены по закреплённым SDK headers с32-bit pointers; они сверены с native stores, без компиляции игры. R — renderer this изECX; wrapper10053800 передаёт101ba540.

| Absolute | E offset | Поле |
|---|---|---|
|10550608|2c0|curstate.origin|
|10550614|2cc|curstate.angles|
|10550624|2dc|curstate.sequence|
|10550654|30c|curstate.animtime|
|10550658|310|curstate.framerate|
|1055065c|314|curstate.body|
|10550e90|b48|render origin|
|10550e9c|b54|render angles|
|10550edc|b94|model pointer|

Следовательно, ранее названные mode/sequence10550624 и start10550654 — именно поля общей entity. Byte105458b4 из DualWield — вход для body, а не skin: применяется к E.curstate.body при достаточной длине строки. Flash latch/type/state/deadline и строки находятся вне E. ModelAttach cache10550f00 начинается точно после E, поэтому reset E его не очищает.

## 0x1008bab0 — Overlay_AdvanceTransitionAndTestVisibility

Вычисляет видимость по общему type/state и завершает переходы по deadline; это функция с побочными эффектами, не чистый predicate. Полное cdecl тело183 bytes, возвращает EAX0/1.

Один GetClientTime101b26e0 сохраняется в локальный float32 now. Если pointer1018d578!=NULL и type105458b0==3, требует DWORD[pointer+9c]==15; иначе return0 до state-переходов. При NULL pointer ограничение по15 не действует. Если type==7, сразу возвращает boolean BYTE1018a3fc, обходя state/deadline целиком. Точный владелец pointer1018d578 здесь не переименован по одному offset.

| State1054586c | Правило | Stores и результат |
|---|---|---|
|0|без deadline|return1|
|2|now>deadline ordered|state=0; E.animtime=now; E.sequence=(type==2?2:0);return1|
|2|now<=deadline или unordered|без stores,return1|
|3|now>deadline ordered|state=1;return0; start/sequence сохраняются|
|3|now<=deadline или unordered|без stores,return1|
|1 и другие|всегда|return0|

COMISS/JBE подтверждает поведение NaN: при masked FP exception unordered не завершает переход; это отличается от буквального прочтения декомпилированного <=. Равенство deadline ещё активно. Нет обновления самого deadline, выбора модели или flash reset. Ранее HeadShield action1 пишетstate2,action0 обычноstate3,action2state0; теперь их дальнейшая семантика связана с потребителем.

В bounded refdef100af790 участок100afa3c..100afa97 вызывает predicate до трёх раз в короткозамкнутой проверке, а не кеширует результат. Проверяются type6/7 либо signed refparams.viewentity<=maxclients; при успехе writes refparams.nextView=1 (offsete0). Первый входной EAX и остальной refdef — граница данного slice. Повторные вызовы могут увидеть уже изменённый state и новое время. Не утверждать единственный update за кадр или что сама1008c7e0 всегда вызывает predicate: такого call в её теле нет.

## 0x1008bce0 — Overlay_ResetSharedEntityAndTransitionState

Обнуляет ровно3000 bytes общей entity10550348, затем назначает framerate1, state1, deadline0 и type0. Полное тело61 byte, plain RET; EAX не оформлен как boolean.

PUSH bb8,0,10550348; cdecl100d2c80 memset; после возврата E.curstate.framerate(+310)=3f800000, DWORD1054586c=1, DWORD105458b8=0, DWORD105458b0=0. Native memset разобран как support: byte replication, REP STOS либо SSE/vector или scalar fill, возвращает destination; выбранная ветка зависит от CPU globals. Саму CPU-dispatch инициализацию этот пакет не восстанавливает.

Все поля E (model,sequence,animtime,body,origin,angles,attachments) сначала зануляются. Остальные перечисленные shared globals не входят в E и не очищаются: model path10545870,hand IDs10545864/68,body-source105458b4,flash105458c0/c4,cached entity10559518,HeadShield borrowed path1018a3f0,ModelAttach cache10550f00. Reset не является полным memset всей графической подсистемы. Native caller1006dd1d подтверждён, но полный жизненный цикл его владельца отдельно.

## 0x1008c7e0 — Studio_DrawSharedOverlayEntity

Готовит и рисует общую entity для экранных моделей/двойного оружия/книги; полный thiscall body1779 bytes1008c7e0..1008ced3, без stack args. Return0 только ранние gates; после подготовки возвращает1 даже при numbodyparts==0 и без draw. Не считать RET1 доказательством видимых пикселей.

Ранние gates в исходном порядке: helper10072710 low AL!=0 запрещает все type кроме6/7; bit0 BYTE1018d1dc запрещаетtype3; signed DWORD1054506c>=3 запрещаетвсе; CL_IsThirdPerson!=0 запрещаетвсе кроме6/7; type10 приstate0 запрещён; наличие любого camera pointer10542bc0/10542bb8/10542bbc запрещаетвсе кроме6/7. Helper10072710 возвращает AL1 только если первый GetLocalPlayer!=NULL, global1018d280!=0 и его значение не равно index второго GetLocalPlayer; второй pointer не проверяется. CL_IsThirdPerson native support описан в client-scene-messages. Не подменять эти predicates предположением про смерть/меню без дополнительных writers.

Выбор модели через Mod_ForName(path,1), записывает E.model: type0 goggles;1 tv_frame;2 doctor/non-doctor death по105431dc;5 telescope;6 borrowed path1018a3f0 при ненулевом pointer (пустая строка всё равно допустима на этом уровне);7 book;10 gasmask/simon поvariant105457ac;3 path10545870 при strlen>1, иначе models/null.mdl. Типы проверяются последовательно, globals перечитываются после calls. Type6 сNULL path или неподдержанный type не выбирают новую модель, оставляя прежнюю E.model. У type3 hand ID10545864==1 или10 устанавливает105458bc=1, в остальных ветках здесь не очищает.

После GetViewModel101b26d8: приtype3 и ненулевом viewmodel пропускает весь блок position/angles, сохраняя прежние значения E; не копирует viewmodel автоматически. Для остальных обычных типов иtype3 без viewmodel: render и curstate origins = globals10559638/3c/40; обе angles =(-A.x,A.y,A.z), где A=1055962c/30/34, float32 MUL(-1). Эти globals не объявлены атомарным snapshot.

Дляtype6/7 сначала t=float32(GetClientTime()*30), yaw=int32_trunc(t)%360 черезCVTTSS2SI,CDQ,IDIV; отрицательное время даёт signed remainder. Дляtype7 EDI затем переопределяется trunc(A.x), но результирующая book orientation использует исходныеfloat A, а не этот integer. Если10542bc0!=0 и ready BYTE10542bb3!=0, base position=10550324/28/2c, AngleVectors input=1055033c; иначе base=10559638/3c/40, input=A. Результат AngleVectors forward=F. В обоих случаях curstate.origin остаётсяbase, а render.origin сдвигается вперёд: type7 base+F*70;type6 base+F*float(signed DWORD101902fc). Type7 обе angles=(A.x,A.y+180,A.z), даже при attach-camera forward; type6 angles=(float(signed DWORD101b27c8),float(yaw),0). Не синхронизировать автоматически curstate.origin с итоговымrender.origin: native намеренно пишет их по-разному.

После выбора transform: R+30=&E. Body=type3 иstrlen(path)>1 ?105458b4 : (type6?1018a3f4:0). В результате type6 ранняя body-copy перезаписывается fresh value; неподдержанные типы получаютbody0. Затем studio GetTimes(&R+20,&R+8,&R+10),GetViewInfo(&R+408c,&R+4068,&R+4074,&R+4080),GetAliasScale(&R+4060,&R+4064). R+34=E.model;R+44=Mod_Extradata(model);StudioSetHeader(header),SetRenderModel(model). NULL guard отсутствует дляmodel/header и далееcvar/matrix/counter pointers.

Если оба float по[104cd508]+c и[104cd538]+c не равны0 (unordered тоже проходит native UCOMISS/LAHF/TEST), вызывает10068c80(R) — уже разобранный выбор texture header/T.mdl, не функцию расчёта освещения. Затем virtual+14(R,0). Приtype3 и pointer1018d578!=NULL и[pointer+9c]==15 умножает три поля rotation matrix [R+40a0]+4/+14/+24 на-1 и вызывает triangleAPI+28(1). Этот callback сопоставлен сCullFace, а enum-смысл1 отдельно от механического вызова. Текущую matrix после branch здесь обратно не переворачивает.

Инкрементирует counters по указателямR+409c иR+4098. Если header.numbodyparts(+cc)==0, сразуreturn1. Иначе вызывает virtual+18(),virtual+20(), global10545860=R+30. Снова проверяет дваcvar, не использует старый boolean. Если оба!=0/NaN:100678d0(R) custom lighting, virtual+48(),return1. Иначе последовательно StudioDynamicLight(entity,&lighting),StudioEntityLight(&lighting),StudioSetupLighting(&lighting),virtual+48(),return1. Поляlighting stack передаются как вnative, включая pointer local vector. Имена virtual slots здесь не присваиваются без доказательства конкретного runtime vtable; targets/lifetime ниже остаются отдельными контрактами. R.currentEntity/model/header, global10545860, body и counters не восстанавливаются к прежним значениям в конце.

# Вспышка и точные границы поиска ссылок

Bounded начало1008cee0..1008cf6f: GetCurrentEntity→R+30,NULL уходит в поздний выход; current==GetViewEntity и bit0 BYTE1018d1dc тоже обходят flash. Дойдя доflash, при105458c0!=0 вызывает GetLocalPlayer; только ненулевой player очищает105458c0=0 и вызывает1004bb80(&player.origin) поoffsetb48. ПриNULLplayer запрос сохраняется. Само сравнение не требует, чтобы currentEntity являлась моделью второго оружия; к этому моменту любой допустимый studio draw может потребить запрос. Кадровая частота/порядок вызовов здесь не измерялись.

1004bb80 уже был разобран. Native повторно подтверждён: engineCL_AllocDlight(0),origin=input,radius128,RGB bytes225/170/105,die=float(now+double.06); custom1005c0f0(0),та жеorigin/radius,RGBfloat .7/.43/.14,die+1c=float(secondNow+.06). Оба allocator результата безNULLguard. Это два light records в позиции локального игрока, не muzzle attachment и не flash sprite. Их дальнейшая обработка не делает этот участок RTX-кодом.

REA exact-address references:105458c4 имеет толькоwriter10090769;10559518 имеетread100907da иwrite100907ea;105458c0 имеетwriter1009075f,reader1008cf44,clear1008cf5c. Native linear .text operands согласуются сэтим. Это ограниченный результат статического анализа прямых ссылок; не доказательство отсутствия alias/bulk/indirect accesses. Поэтому flash-code пока не назван используемым параметром света, а cached entity не объявлена окончательно мёртвым кодом.

# Навигация и остаток

HUD_DrawNormalTriangles10093cf0 при10556b48!=0 tail-jumps10053800,который передаётR=101ba540 иtail-jumps1008c7e0. При0 идёт custom renderer/water suppression. Связь со всеми producers10556b48 и engine nextView lifecycle ещё не закрыта.

Пакет закрывает entity layout,full predicate/reset/render bodies и bounded flash-consumer. Открыто: точный runtime constructor/vtableR, всеwriters body/hand IDs/camera globals,поддержка type4/8/9 внеэтого body,renderer matrix/culling cleanup во внешних callbacks,полный refdef lifecycle,модели/MDL sequence ranges и runtime fidelity. Original callbacks,resources и DLL не изменены.
