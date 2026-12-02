# CFuncShine и оставшиеся малые brush callbacks

Статический pass82 оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 12 новых primary, 19 полных C/ASM с support, семь RTTI/vtables, два PE exports, десять native ENTVARS descriptors. Все primary C и native bodies прочитаны. Capture/verify не загружают DLL для исполнения. Исторические contracts/notes сохранены, игра и ресурсы не менялись. Здесь восстанавливается поведение server producer, не внешний вид эффекта и не весь client renderer.

E=private entity,V=[E+4],parent=[E+14],G=[10223188],S=[G+98]; смещения/адреса hex. CFuncShine vtable101a3c6c, allocation dc, RTTI CFuncShine→CBaseEntity с mdisp0. Slots0→10010150,2c→100116d0,40→10010950,44→1000fec0,e0→10011f70. В отличие от callback dispatcher1000e2a0, Think здесь реализован непосредственно в virtuale0. Прочие семь таблиц закрепляют owners малых callbacks; не утверждается полный размер всех vtables по захваченному prefix.

Native ENTVARS: model+b8 MODELNAME16,absmin+c4/absmax+d0 POSITION_VECTOR8,nextthink+104 TIME15,solid+10c/effects+118 INTEGER10,frame+134/scale+148/renderamt+150 FLOAT0,message+1d8 STRING1. Все count1, model.flags1, остальные flags0. Значение message используется как путь к ресурсу; поле renderamt используется для допуска планирования и отдельного числового параметра wire. Эти роли доказываются consumer, не подменой сохранённых имён.

## 0x10012540 — func_shine_ExportThunk

Named PE export func_shine, ordinal593, ровно пятибайтовый JMP1000fce0. Передаёт существующий stack pev аргумент factory, не вызывает Spawn и не создаёт эффект сам.

Ghidra разворачивает factory в псевдокод thunk; native E9 и export directory являются основаниями этой границы. Не считать дублированный псевдокод второй реализацией allocation.

## 0x1000fce0 — CFuncShine_Factory

Один stack pev pointer, plain RET с EAX private object. При NULL pev вызывает CreateEntity10222f9c; успешный edict даёт pev=edict+80h. Затем pev.edict20c; если edict ненулевой и private edict+7c ненулевой, возвращает его без проверки типа, изменения vtable или pev.

Иначе PvAllocEntPrivateData(edict,dch); success записывает vtable101a3c6c и private+4=pev, возвращает allocation. Остальные поля не инициализируются этим телом, base constructor/Spawn не вызываются. При CreateEntity failure pev остаётся NULL и позднее разыменовывается; при allocation failure EAX обнуляется и native всё равно пишет [EAX+4]=pev. Ghidra iRam00000004 не является настоящей отдельной глобальной переменной. Эти ошибки не исправляются незаметно в описании оригинала.

## 0x1000fec0 — CFuncShine_ActivateAndRequestDesiredSlot0

ECX=E, no args, plain RET. Сохранить E в ESI, вызвать10017250(E), затем cdecl100c47f0(сохранённый E) и снять один stack DWORD. Нет собственного model/renderamt guard и нет прямого вызова Think или slot0; EAX после helper не обещан как нормализованный статус.

Base Activate10017250 выполняет свою parent/assist/link policy и once-latchE74; собственный pending request вызывается ПОСЛЕ его нормального возврата. Support100c47f0 OR-ит E60 с800h, tail-jump100c48b0 OR-ит80h. При doingDesired1022318c!=0 тот сразу вызывает100c3e50, иначе добавляет entity в AssistList через100c44e0. Dispatcher снимает80, затем800 и вызывает virtual0 на E. Таким образом deferred либо immediate/reentrant dispatch приводит к concrete10010150; нельзя утверждать всегда отложенный ровно на кадр вызов. Полные общие contracts уже в server-queue-b/contract-parent.md, без нового зачёта supports.

## 0x10010150 — CFuncShine_DesiredSlot0ScheduleThink

ECX=E, no args, plain RET. Сохранить V=[E+4]. Нужны messageV1d8!=0 и renderamtV150 не ordered exact0. UCOMISS с literal+0/LAHF/TEST AH,44h/JNP пропускает scheduling для +0/-0; ненулевые значения и unordered NaN допускаются при masked FP exceptions. Это не условие renderamt>0: отрицательное значение тоже проходит.

При допуске V.nextthink104=float32(double(fresh G.time)+double1.5), native double constant101a1e88. Используется сохранённый V, callback между guard/store отсутствует. При отказе прежний nextthink не обнуляется. Нет записи E78 think callback, desiredE58 или local deadline через виртуальный scheduler; назначается непосредственно entvars.nextthink. Само тело не отправляет AddShine и не меняет renderamt/message. Именование slot0 функциональное, не восстановленный оригинальный C++ identifier.

## 0x100116d0 — CFuncShine_SpawnHiddenBrushAndPrecacheMessageModel

ECX=E, no args, plain RET. V.solid10c=0, затем сохранить свежий V и SetModel(V.edict,S+V.modelb8). После callback перечитать E.pev и OR effects118 с80h (EF_NODRAW), сохраняя остальные bits. Затем fresh S и E.pev.message1d8 → literal model helper10116990(S+message).

Helper получает char pointer, не string_t и не sound filename. Spawn не проверяет message==0, не ограничивает длину пути, не сохраняет model index и не проверяет результат precache; условия slot0 не распространяются назад на Spawn. Нет записи movetype, render mode, nextthink, frame или callback E78. SetModel может поменять bounds, а дальнейшие чтения E.pev после engine callback сделаны заново. Игра/наличие model resource здесь не проверялись.

## 0x10011f70 — CFuncShine_ThinkBroadcastAddShine

ECX=E, no args; decorated PE export ?Think@CFuncShine@@UAEXXZ ordinal321 и concrete virtuale0. Без guards вызывает MessageBegin(destination0,id=[102264c0],originNULL,recipientNULL). Native registry100e5fc0 связывает эту переменную с RegUserMsg(`AddShine`,-1): PUSH size/name100e6124/126, CALL100e6130, store EAX100e613d. Это runtime message id, не адрес как wire number. Destination0 соответствует MSG_BROADCAST, без отдельного recipient/PVS origin.

Payload строго в порядке: WriteByte(CVTTSS2SI(V.scale148)); WriteByte(CVTTSS2SI(V.renderamt150)); WriteCoord(float32(V.absmin.x+2.0f)); WriteCoord(float32(V.absmax.x−2.0f)); WriteCoord(float32(V.absmin.y+2.0f)); WriteCoord(float32(V.absmax.y−2.0f)); WriteCoord(float32(V.absmin.z+2.0f)); WriteString(S+V.message1d8); tail JMP MessageEnd10223004. ШЕСТОЙ координаты absmax.z нет. ADDSS/SUBSS используют raw float2 по101a1380, не double. Во всех payload calls V перечитывается; строка читает fresh S и V после координат. Snapshot bounds на весь пакет отсутствует.

CVTTSS2SI усекает finite в сторону0; masked invalid/out-of-range даёт native integer indefinite80000000h. До WriteByte нет local clamp0..255 или валидации NaN; дальнейшая wire truncation — ответственность engine writer. Координаты также не ограничиваются, inverted box при малых размерах не исправляется. Native stack частично переиспользуется между writes; final ADD ESP,8/POP ESI восстанавливают caller stack перед tail JMP, это не Ghidra unrecovered jumptable. Функция не пишет nextthink и не планирует повтор; позднейшее повторение возможно только через внешнее scheduling. Client handler AddShine1006e460 отмечен registry, но его полное renderer/particle поведение не выводится из этого server body.

## 0x10010930 — CFuncIllusionary_ObjectCapsParentSideEffectThenZero

ECX=E, no args, plain RET, полный EAX0. Concrete CFuncIllusionary@101a3b40 slot40. Считать parentE14; если ненулевой, вызвать parent.virtual40 с ECX=parent, затем безусловный XOR EAX,EAX.

Результат parent caps игнорируется, но сам callback и его side effects сохраняются. Нельзя заменить тело простым return0, который удалит вызов. NULL parent даёт0 без callback, NULL E не проверяется. Длина native15 bytes.

## 0x10010940 — CFuncRotating_ObjectCapsParentSideEffectThenZero

ECX=E, no args, plain RET, полный EAX0. Concrete CFuncRotating@101a3ebc slot40. При parentE14!=NULL вызов parent.virtual40, затем XOR EAX,EAX независимо от возвращённой маски.

Native15 bytes совпадают с10010930, но отдельный адрес и отдельная vtable binding. Проверка не утверждает отсутствие effects/recursion/exception в произвольном parent override. Возвращаемый0 не отменяет уже совершённые parent side effects.

## 0x10010950 — CFuncShine_ObjectCapsParentSideEffectThenZero

ECX=E, no args, plain RET, полный EAX0. CFuncShine@101a3c6c slot40. При parentE14!=NULL вызов parent.virtual40; затем результат перезаписывается0, без объединения с собственными bits.

Native15 bytes совпадают с10010930/40/70. Эта функция не назначает AddShine, не меняет solid/effects и не запускает scheduling сама, но сохранение parent callback обязательно. Parent lifecycle/условия вызова являются внешними границами.

## 0x10010970 — BrushWallFamily_ObjectCapsParentSideEffectThenZero

ECX=E, no args, plain RET, полный EAX0. Один и тот же target slot40 подтверждён для CFuncWall101a37e0,CFuncWallToggle101a3900,CFuncConveyor101a3a20,CFuncMonsterClip101a3d8c. При ненулевом parentE14 вызывает parent.virtual40, затем безусловно возвращает0.

Это один primary адрес, а не четыре функции по числу owners. Ни parent result, ни FCAP mask не возвращаются; side effect вызова сохраняется. Body идентичен трём предыдущим, но ссылки не объединены без сохранения исходных адресов.

## 0x10010240 — BrushWallFamily_GetStateFromFrame

ECX=E, no args, plain RET; EAX2 при ненулевом либо unordered NaN V.frame134, EAX0 при ordered +0/-0. Native35 bytes: UCOMISS frame,raw+0; LAHF; TEST AH,44h; CMOVP(2). Описание NaN предполагает masked FP exceptions, не гарантирует отсутствие trap.

Slot5c target подтверждён для CFuncWall,CFuncConveyor,CFuncMonsterClip. CFuncWallToggle имеет ДРУГОЙ target10010270, поэтому не наследует это правило только по сходству имени класса. Frame читается как float, не integer; отрицательные/дробные nonzero дают2. Функция не меняет frame/solid/effects и не проверяет parent или активность shine.

## 0x100102d0 — Shared_NoOpWithOneStackArgument

Три native байта C2 04 00: RET4, пропускает один 4-byte stack argument, не читая его или ECX. Нет записи EAX/ST0, поэтому это не return false/0. Ghidra void(void) скрывает callee stack cleanup; реконструкция с plain RET была бы несовместима с ABI.

Захваченный CFuncIllusionary vtable slot11c указывает сюда. Дополнительно evidence сохраняет все совпадения aligned DWORD pointer100102d0 в file-backed .rdata/.data; они не считаются автоматически RTTI-validated owners/callers. Семантическое имя исходного метода и назначение ignored argument пока не установлены; локальное тело и ABI полностью определены. Метод не объявляется уникальным для Illusionary.

## Границы и следующий маршрут

Закрыты 12 primary, семантика common scheduler подтверждает Activate→desired slot0→nextthink и отдельный Think message producer. Не закрыты client AddShine rendering/lifetime, все runtime writers параметров, все callers slot11c и фактический cadence повторных effects. Следующая очередь выбирается из текущего каталога, не из старого discovery snapshot с прежними pending labels. Уже REVIEW addresses не засчитываются повторно; raw/static проверки не называются visual verification.
