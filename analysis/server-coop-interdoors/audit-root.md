# PASS273: native audit of configuration, persistence and spawn

Original server only. Full C and native read for the ten functions below. Static evidence, not execution of the DLL. CBaseAnimating save/restore and entity serializer contracts are supporting dependencies, not new credit. M is private object; P = *(M+4), G = *(10223188), stringBase = *(G+98), offsets hexadecimal.

## 0x1004b0f0 — CInterDoorCoop_KeyValue

Разбирает четырнадцать собственных ключей кооперативной двери; остальные передаёт CBaseDelay_KeyValue.

Thiscall(KV*), RET4. Первые opensound/closesound/music сравнивает встроенными побайтовыми strcmp-петлями, остальные — StringEqualsBytes1000aba0 с true при равенстве. Все имена чувствительны к регистру. Для string keys вызывает engine AllocString через10223054, затем пишет ID и KV.handled(+c)=1. opensound→P+1ec, closesound→P+1f0, music→M+110, lockedby→M+114, lockedmsg→M+118, lockedsnd→P+1f4, unlockedsnd→P+1f8, unlockedmsg→M+11c, propertarget→M+120, useunlock→M+124, newlevelsnd→M+104. P перечитывается после allocator для entvars записей; private writes используют исходный M.

musicfadein→M+130 и musicfadeout→M+12c: вызов1016f5ec, результат x87 ST0 сохраняется FSTP float32. silentroom вызывает atoi1016b55e, записывает только BYTE M+108 = EAX!=0. Все три тоже handled1. Нет clamps, проверок NULL, диапазонов fade или отката. Неизвестный key вызывает101023c0(M,KV); финальный handled определяется базой. Имена Ghidra wchar_t в atof не являются доказательством wide input.

## 0x1004b440 — CInterDoorCoopChangeLevel_KeyValue

Разбирает music, movewith, skill и style для кооперативного перехода уровня; неизвестные ключи помечает необработанными.

Thiscall(KV*), RET4. Четыре case-sensitive встроенных byte comparisons. music AllocString→M+180; movewith AllocString→M+18; skill atoi1016b55e→M+60; style atoi→M+64. Успех ставит KV+c=1 даже при нулевом результате allocator/parser. Неизвестный key явно ставит KV+c=0 и возвращает; CBaseToggle/CBaseDelay KeyValue здесь НЕ вызывается. Нет дополнительных range/NULL checks.

## 0x1004b5e0 — CInterDoorCoop_Precache

Последовательно загружает четыре заданных звука двери и её модель, используя штатную модель при пустом model ID.

Thiscall(), RET. Проверяет P+1ec/1f0/1f4/1f8 в этом порядке; ненулевой ID преобразует через текущую G.stringBase и вызывает10116a30, прямой thunk engine PrecacheSound10222f4c. После каждого выполненного вызова заново получает P=M+4; нулевой ID пропускается. Затем P+ b8!=0 выбирает собственную модель, иначе literal models/coop/door_coop.mdl101b1190. Вызывает10116990 (helper предварительной проверки модели), а не прямой engine SetModel. Music ID, newlevelsnd, player.mdl здесь не precache-ятся. Ошибки sound/model не обрабатываются этим wrapper.

## 0x1004b6a0 — CInterDoorCoopChangeLevel_Precache

Загружает только ненулевой entvars.noise для кооперативного перехода уровня.

Thiscall(), RET. Читает P+1ec, при0 сразу возвращает. Иначе10116a30(stringBase+noise); никаких загрузок модели или M+180 music в этом теле. EAX результата не преобразуется в гарантию успеха.

## 0x1004b6d0 — CInterDoorCoop_Restore

После успешного восстановления CBaseAnimating читает собственный блок из тринадцати дескрипторов двери.

Thiscall(reader*), RET4, возвращаемый полный EAX сохраняется несмотря на void в декомпиле. Сначала1000ea60(M,reader), zero→немедленный возврат0. Иначе reader повторно читается из caller stack slot [EBP+8] после base callback; ECX=reader,10117010("CInterDoorCoop",M,10212540,13). Нет Spawn/Precache, перепривязки анимации, нормализации или rollback. Не считать reader1 доказательством полного корректного save: ошибки низких уровней и частичное восстановление описаны в server-serializer.

## 0x1004b710 — CInterDoorCoop_Save

После CBaseAnimating пишет тринадцать полей блока CInterDoorCoop с диагностическим именем владельца.

Thiscall(writer*), RET4. Writer сохранён в EDI до вызова1000eaa0(M,writer), zero→возврат0. Иначе ownerLabel=stringBase+P.targetname(+1d0), если targetname!=0, либо stringBase+P.classname(+0). ECX=writer,1011adc0(ownerLabel,"CInterDoorCoop",M,10212540,13). Возвращает полный EAX writer, не bool, преобразованный wrapper. В этом теле нет собственной обработки ошибок. Дескрипторы закреплены отдельно; отсутствие поля в этой таблице не значит отсутствия inherited ENTVARS в сохранении.

## 0x1004b770 — CInterDoorCoop_SetSequenceBounds

Выставляет границы сущности из bbox текущей studio-последовательности модели двери.

Thiscall(), RET. GetModelPtr10223070(P.edict+20c). NULL→AlertMessage1022303c(type1,"Unable to fetch model pointer!\n") и return, без SetSize. Иначе fresh P; offset = P.sequence(+12c)*0xb0 + studioHeader.seqindex(+a8). Передаёт1011a030(P,model+offset+60,model+offset+6c), то есть последовательностные bbmin/bbmax. Helper переводит P в edict и вызывает engine SetSize. Нет проверки sequence numseq, model format, отрицательного sequence или переполнения; не подменять общим bbox заголовка.

## 0x1004ba00 — CInterDoorCoop_Spawn

Создаёт твёрдую модель двери, ставит её на пол и задаёт исходные задержки музыкальных переходов.

Thiscall(), RET. Если BYTE P.spawnflags(+1a4)&4, пишет BYTE M+100=1; иначе существующий byte не очищает. Затем virtual+30 Precache. Fresh P.solid(+10c)=3 (SOLID_SLIDEBOX); P.origin.z(+10)+=float32(1). DropToFloor10222fb0(P.edict) вызывается ДО SetModel10222f50. Собственный P.model(+b8) выбирается при ID!=0, иначе models/coop/door_coop.mdl. Далее1004b770(M) выставляет sequence bounds.

После bounds сначала загружает M+130, получает G, выполняет UCOMISS(M+130,0), читает G.time и записывает raw float bits M+128 (cooldown); branch/default store следует после этого. При unmasked FP exception UCOMISS может прервать путь до записи cooldown; функция MXCSR не устанавливает. M+130 и M+12c сравниваются с+0 через UCOMISS/LAHF mask44: только ordered zero, включая -0, заменяется float3.0(40400000); nonzero/NaN остаются. Первая проверка130, затем12c. Никаких Think/Touch callback, movetype или frame здесь не назначает. Вызовы могут менять P: точный порядок свежих чтений сохранён в ASM.

## 0x1004bad0 — CInterDoorCoopChangeLevel_Spawn

Настраивает кооперативный переход как BSP-сущность с MOVETYPE_PUSH и текущей brush-моделью.

Thiscall(), RET. virtual+30 Precache; fresh P.solid(+10c)=4, fresh P.movetype(+108)=7. SetOrigin10119fe0(M,&fresh P.origin), затем1011a030(fresh P,&P.mins(+dc),&P.maxs(+e8)), затем SetModel10222f50(fresh P.edict,stringBase+P.model). Все три cdecl cleanup объединены в ADD ESP,1c после SetModel; Ghidra потерял аргументы SetOrigin. После callback fresh P.frame(+134)=0. Нет проверки model ID, установки Think или изменения скорости. Порядок SetSize до SetModel — оригинальный.

## 0x1004bb50 — CInterDoorDisableCoop_Spawn

Делает контроллер отключения кооперативных дверей неподвижным, нетвёрдым и невидимым.

Thiscall(), RET. virtual+30 Precache, затем три свежих чтения P: solid(+10c)=0, effects(+118)=80hex (EF_NODRAW), movetype(+108)=0. Effects присваивается, не OR-ится: другие биты стираются. Base Precache здесь наследуемый; нет model, callback или trigger volume.
