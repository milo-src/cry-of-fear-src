# CDoctorBoss: создание, ресурсы и вспомогательные обработчики

Статический разбор оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь primary ниже; сохранённые C и полные native ranges сверены с PE. Support 1002eb40 используется для связи владельца с pain/activity helpers, 10116990/10116a30 — для ABI загрузчиков. DLL не исполнялась; исходники игры не менялись. Имена описательные, кроме экспортированного monster_doctorboss. Адреса и offsets hex, обычные числовые значения десятичные.

## Владелец и границы

PE export monster_doctorboss→1002ed50→1002c950; factory пишет vptr101acc64. COL101f9930 и type descriptor1021cd00 содержат `.?AVCDoctorBoss@@`. Проверенный префикс vtable содержит Precache+30→1002e7a0, KeyValue+34→1002d760, Killed+6c→1002d770, HandleAnimEvent+11c→1002d520; concrete damage+64→1002eb40 вызывает 1002d690 и1002d530 с тем же this. Это не утверждение о полной длине vtable. B=this, V=[B+4], G=[10223188], S=[G+98]. B214=m_Activity по ранее проверенной MONSTER таблице, не pev.sequence. См. [monster scheduler](../server-monster-scheduler/contract.md), [animation events](../server-monster-events/contract.md), [AI keys](../server-monster-hearing/contract.md).

Основные DecideWhatToDo1002ca30, Think1002d800, строковое отображение activity1002cf50, damage policy1002eb40, Spawn и сохранения ещё не закрыты этим пакетом. Sound precache не означает успешную загрузку/слышимость, отсутствие запуска не позволяет утверждать runtime parity. Нельзя считать весь бой восстановленным по этим восьми входам.

## 0x1002c950 — DoctorBoss_CreateOrGetPrivateData

Возвращает существующий private object либо выделяет 0x3a8 байт и привязывает CDoctorBoss к entvars; native failure path не является безопасным возвратом NULL.

cdecl(V), plain RET, результат EAX. Если V==NULL, вызывает engine CreateEntity через10222f9c; ненулевой edict даёт V=edict+80. При отказе V остаётсяNULL и следующий доступ V20c не защищён. При V20c!=NULL проверяет edict+7c; ненулевой private pointer сразу возвращает, без проверки класса, vptr или повторной записи pev.

Если private отсутствует, вызывает AllocEntPrivateData(edict,0x3a8), в том числе с NULL edict при V20c==0. Успех пишет [EAX]=101acc64 и [EAX+4]=V. Других инициализаций в теле нет; нулевое заполнение и lifetime задаёт внешний allocator. При EAX==NULL код явно XOR EAX,EAX и MOV [EAX+4],ESI: это попытка записи по адресу4, а не корректная обработка отказа. Ghidra iRam00000004 отражает данный native путь.

## 0x1002d520 — DoctorBoss_HandleAnimationEvent_BaseTail

Безусловно передаёт animation event общему обработчику CBaseMonster100bf310, не добавляя собственных событий босса.

Native PUSH EBP/MOV EBP,ESP/POP EBP и JMP100bf310. ECX=this, исходный stack event pointer и return address сохраняются; очистку аргумента RET4 выполняет целевой обработчик. Никаких проверок, преобразования аргументов или нормализации результата нет. C void(void) теряет ABI; это не вызов без event. Семантика общего switch уже разобрана в server-monster-events, здесь доказан только конкретный inherited маршрут.

## 0x1002d530 — DoctorBoss_PainSound_Cooldown

При строгом now>pev.fuser4 выбирает один из семи doc_ai/ouchN.wav и переносит следующий допустимый звук на полсекунды вперёд.

ECX=B, plain RET, осмысленный boolean return отсутствует. COMISS now,[V+264] и JBE пропускают тело при now<=deadline и при unordered/NaN. RandomLong(1,7) через102230b0, DEC EAX, unsigned CMP6/JA; семь DWORD jump-table1002d674 соответствуют ouch1..7. Нештатный RNG вне диапазона пропускает EmitSound, но всё равно обновляет deadline.

EmitSound100fc9f0 получает свежий V.edict(+20c), channel2, выбранный sample, volume1.0, attenuation0.8, flags0, pitch100. После callback заново читает G.time и B.pev. Timer=(float)((double)fresh_time+0.5), native CVTPS2PD/ADDSD/CVTPD2PS, записывает V264. Таймер выставляется после звука, так что повторный вход из callback не блокируется предварительной записью. Повреждение/health эта функция сама не меняет; название pain подтверждается damage caller1002eb40.

## 0x1002d690 — DoctorBoss_ClassifyBoxActivity

Сопоставляет сохранённый B214 с результатами восьми строковых запросов и возвращает категорию1..8 либо0.

В начале DWORD m_Activity сохраняется в EDI; затем последовательно вызывается1002cf50 с box1shoot,box2shoot,box3shoot,box4shoot,box1getup,box2getup,box3getup,box4getup. ECX=B перед каждым CALL, один pointer на стеке; native caller не делает ADD ESP между вызовами. Первый равный результат немедленно даёт1..7; восьмой CMP/CMOVE выбирает8 либо0, EAX полностью определён, plain RET. Даже если helper поменяет B214, дальнейшие сравнения используют первоначальный snapshot.

Это классификатор activity, не чтение pev.sequence и не индекс модели. Имена строк/порядок доказаны raw bytes, внутреннее отображение1002cf50 остаётся отдельной задачей; нельзя заменять его строковым поиском sequence только по названиям. Возможные одинаковые helper results разрешаются порядком первого совпадения. Сам классификатор память объекта не записывает.

## 0x1002d760 — DoctorBoss_KeyValue_BaseTail

Передаёт map KeyValue общему monster handler100bf970 без дополнительных ключей босса в этом входе.

PUSH EBP/MOV EBP,ESP/POP EBP/JMP100bf970 сохраняют ECX, stack KeyValueData pointer и return address. Inherited callee выполняет RET4; собственного return contract или handled update у thunk нет. Общая обработка AI trigger/reaction keys и fallback описана в server-monster-hearing. Этот вход не доказывает отсутствие других настроек босса в Spawn/Use/Think.

## 0x1002d770 — DoctorBoss_Killed_FireTargetAndRemove

Выставляет B36c=1, при подходящем первом player отправляет target, затем безусловно передаёт самого босса в UTIL_Remove10119900.

ECX=B, RET8: два исходных stack arguments не читаются. BYTE B36c=1 записывается первым, без guard от повторного входа. Если V.target(+1cc)==0, сразу removal. Иначе Entity_FindNextByClassname10118460(NULL,"player"); NULL либо player.virtualD0()==0 пропускают FireTargets. Второго игрока не ищет и alive/health отдельным условием не проверяет.

После player callback снова читает B.pev.target и G.stringbase, передаёт FireTargets10101ff0(S+target,player,player,3,0.0). Caller — player, не boss. target после callback заново не проверяет на0. Затем cdecl UTIL_Remove(B), ADD ESP4, RET8. Даже отсутствие target/player не отменяет remove; повторный вызов не подавляется B36c. UTIL_Remove помечает сущность на удаление и выполняет boss-bar cleanup, немедленный free и отдельный death animation здесь не заявлены. Никакого нормализованного EAX/health reset в данном теле нет.

## 0x1002e7a0 — DoctorBoss_PrecacheResources

Предзагружает заданную либо стандартную модель доктора, модель гильзы и десять звуков; индекс модели гильзы сохраняет в B38c.

ECX=B, plain RET. Ненулевой V.model(+b8) выбирает S+model, иначе models/doctor_boss.mdl. Первый10116990(path) результат игнорируется; второй10116990("models/shell.mdl") возвращённый EAX без проверки записывается DWORD B38c, включая0 при отказе. Нет SetModel, fallback при отсутствующем пользовательском файле или присвоения V.model.

Затем десять10116a30(path) в порядке doc_ai/ouch1.wav..ouch7.wav, doc_ai/p345_reload.wav, doc_ai/revolver_reload.wav, weapons/explode5.wav. Wrapper10116a30 tail-JMP[10222f4c] сохраняет stack name и EAX; native caller очищает все12 pointer arguments одним ADD ESP30h. Ошибки sound callbacks не проверяются, финальный EAX остаётся от последнего callback, но не оформляется как общий success flag.

Native support10116990 проверяет NULL/empty, отвергает первый '*', LoadFileForMe(name,NULL)→FreeFile→PrecacheModel; при отказе0. Sound wrapper — первый соседний engine slot после model precache согласно ранее установленной engine table10222f48 и eiface.h. Результат resource load не проверен запуском.

## 0x1002ed50 — monster_doctorboss_ExportFactoryTail

Экспорт monster_doctorboss является пятибайтовым tail jump в factory1002c950 и сохраняет весь его контракт.

Native E9 rel32→1002c950, без prologue, аргументов или собственного RET. cdecl(entvars*) и EAX object происходят от factory. Ghidra разворачивает factory в псевдокод экспортного thunk: это не второй allocation/constructor. PE export name, ordinal и RVA закреплены в evidence.json; возможные failure paths описаны у factory, wrapper их не исправляет.
