# Entity use adapters, bounds, dormant flag and raw handle assignment

Статический разбор оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять новых primary; 17 C и полных native ranges сохранены для повторной проверки. Игра и DLL не исполнялись. Support1011c5e0/10109f30/1010b9c0/100612e0 ещё не получают REVIEW: ниже проверены их конкретные связи с primary, а не исчерпывающая механика всех вызывающих систем.

E — private entity, V=[E+4] — entvars; H — handle из двух DWORD; D — edict. Native ENTVARS descriptors: absmin+c4/absmax+d0 имеют type8, mins+dc/maxs+e8 type7 и flags1, sequence+12c type10. flags+1a8 в таблице имеет type0, хотя исследуемый потребитель читает DWORD и выполняет AND: числовой native descriptor не исправляется по предположению о типе C++. SDK используется только как закреплённый источник названий/layout, не вместо native поведения COF.

## 0x10017720 — NoOpCleanupThunk_A_To10116080

Пятибайтовый JMP10116080, где находится RET0 (C2 00 00). Не читает this или аргументы, не меняет память, EAX или flags; дополнительных аргументов со стека не снимает.

Исходные bytes E9 5B E9 0F 00. В сохранённом C показан только return, но отдельный entry и переход существуют в оригинале. Цель10116080 уже разобрана в analysis/server-save-dispatch/contract.md как пустой cleanup контекста сериализации. Совпадение цели не доказывает, что этот конкретный alias — destructor CSave/CRestore: его исходное имя, owner и вызывающие места пока не установлены. Освобождения памяти, обнуления контекста или передачи ownership нет. Это карточка точного ABI/alias, а не завершённой системы сохранений.

## 0x10017730 — NoOpCleanupThunk_B_To10116080

Вторая отдельная точка входа: JMP10116080 → RET0; native5 bytes E9 4B E9 0F 00. Поведение совпадает с10017720, смещение перехода отличается из-за адреса entry.

EAX/ECX/flags не определяются заново, память и переданные аргументы не читаются. Нет оснований приписывать этому alias другой cleanup или класс только по соседству адресов; исходное имя и callers остаются открыты. Цель10116080 — support, повторного зачёта её тела нет. Два thunk-файла учитываются как отдельные сохранённые entries, не как две разные игровые механики.

## 0x10017aa0 — CBaseEntity_DeadRemoveThink_SubRemoveThunk

PE export ordinal68 `?DeadRemoveThink@CBaseEntity@@QAEXXZ` указывает10017aa0, который единственным JMP передаёт ECX и исходный стек в SUB_Remove101028e0. Никакой собственной задержки или проверки deadflag у этого entry нет.

Цель сначала вызывает UpdateOnRemove10102c50, затем заново получает V. При ordered health>+0 записывает health=+0 и вызывает AlertMessage(2,diagnostic); после diagnostic перечитывает V. При health<=0 или unordered пропускает обнуление/diagnostic (COMISS/JBE). Затем всегда вызывает engine RemoveEntity с V.edict+20c и plain RET. Wrapper не гарантирует, что сущность уже мертва, и не возвращает нормализованный success. Engine lifetime/private free не раскрывается одним вызовом RemoveEntity.

Связи cleanup/parent tree: analysis/server-parent-tree/contract.md. Death-task caller, уже проверенный в analysis/server-monster-ground-probe/contract.md, назначает10017aa0 в think и планирует20.0 до вызова; эту задержку нельзя переносить в сам thunk. Native здесь5 bytes E9 3B AE 0E 00, а развёрнутое тело в Ghidra C принадлежит цели101028e0. Support повторно не засчитывается.

## 0x10017ab0 — CBasePlayerAmmo_DefaultUse_ForwardActivatorToTouch

PE export ordinal72 `?DefaultUse@CBasePlayerAmmo@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z`: thiscall ECX=ammo, четыре stack arguments (activator,caller,useType,value), RET10h. Передаёт только activator прямым CALL1011c5e0 DefaultTouch, сохраняя исходный ECX.

Native15 bytes: prologue EBP, PUSH [EBP+8], CALL1011c5e0, POP EBP, RET10h. Touch самостоятельно убирает свой4-byte argument; adapter убирает исходные16 bytes. Caller, useType и float value не читаются; USE_OFF/ON/TOGGLE сами по себе не меняют этот dispatch. Никакой собственной NULL/health/distance/capacity проверки или item transfer здесь нет. EAX после Touch не нормализуется; decorated export задаёт void, не статус подбора.

Непосредственный support1011c5e0 сначала без NULL guard вызывает activator.virtuald0, затем получает player через100125e0. До ammo.virtual11c(activator) требует player!=NULL и либо ammo.V.iuser4==1, либо bit20 в OR(player.V.button,player+22b4,player+22b0). Значит прямой Use не обходит внутреннюю проверку кнопки у ammo. Полный pickup/respawn/failure lifecycle1011c5e0 оставлен pending, включая derived11c/f0 callbacks; wrapper не выдаётся за его восстановление.

## 0x10017ac0 — CBasePlayerItem_DefaultUse_ForwardActivatorToTouch

PE export ordinal73 `?DefaultUse@CBasePlayerItem@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z`: thiscall ECX=item, четыре stack arguments, RET10h. Прямой CALL1011c7d0 DefaultTouch получает только activator; ECX сохраняется для него.

Тело15 bytes отличается от ammo adapter только относительным CALL target. Caller/useType/value игнорируются, нет собственного изменения Touch/Use/caps, проверки NULL или принудительной выдачи предмета. В отличие от ammo, target здесь другой; item DefaultTouch имеет собственный NULL guard и role/rules/inventory gates, уже разобранные в analysis/server-item-pickup/contract.md. Его результат не становится bool-return данного void экспорта.

FallInit/Materialize назначают этот адрес в item.Use+80 (analysis/server-item-lifecycle/contract.md); это callback pointer в private object, не доказательство vtable slot+80. Восстановление callback ABI требует всех четырёх исходных arguments, даже когда три из них не читаются. Existing Touch1011c7d0 не получает повторный REVIEW.

## 0x10017d80 — CBaseEntity_IntersectsAbsoluteBounds

Thiscall ECX=A, один stack entity B, RET4; возвращает полный EAX1 при пересечении axis-aligned absolute bounds либо0 при найденном разделении. Равенство границ допускается: касание гранью, ребром или точкой считается пересечением.

V_A и V_B загружаются один раз из A+4/B+4. Порядок шести проверок строго следующий: B.absmin.x>A.absmax.x, затем y,z; A.absmin.x>B.absmax.x, затем y,z. Каждая MOVSS/COMISS/JA при истинном ordered greater немедленно идёт к XOR EAX,EAX. Если ни одна не сработала, MOV EAX,1. Нет engine trace, swept collision, rotation, model/solid filtering, padding или обращения к mins/maxs вместо absmin/absmax.

COMISS/JA особенно важен для exceptional floats: при masked invalid NaN даёт unordered flags, JA не выполняется и конкретная проверка не отклоняет пару. Если остальные сравнения также не находят разделение, результат1. Псевдокод Ghidra как conjunction <= может дать противоположный результат с NaN; fidelity требует native веток, а не переписывания в шесть положительных ordered <=. При unmasked invalid возможен floating-point exception, нормальный возврат не гарантирован. Нет проверки NULL, finite values или упорядоченности собственных min/max.

Имя Intersects согласовано с SDK cbase.cpp и доказанными native полями, не заявлено как recovered debug symbol. Support1010b9c0 на1010ba4f..1010ba59 передаёт проверяемую entity как stack argument, а найденный trigger_transition — в ECX; EAX!=0 разрешает его ветку. Политика перехода между картами и все остальные callers требуют самостоятельного разбора.

## 0x10017e10 — CBaseEntity_IsDormant_ReturnRawFlagMask

Thiscall без stack arguments: читает V.flags+1a8, возвращает EAX=(flags & 80000000h), plain RET. Это0 либо80000000h, не нормализованный bool1.

Полное тело15 bytes8B4104 8B80A8010000 2500000080 C3. SDK const.h называет bit31 FL_DORMANT, bit30 отдельно FL_KILLME; этот getter не является проверкой удаления. Он ничего не скрывает и не останавливает сам, не проверяет health/solid/private lifetime. SDK IsDormant имеет соответствующую форму маски, native byte range устанавливает точный результат.

Support10109f30 на1010a0a9..1010a0c7 проверяет V.globalname+4!=0 и затем этот getter; только EAX==0 добавляет10000000h к локальной transition mask. Отсутствие этого бита не обязательно исключает entity: другая часть маски уже получена из ObjectCaps. Полная построенная transition table и save policy остаются вне этой карточки.

## 0x10018070 — EHANDLE_SetEdictAndSnapshotSerial

Thiscall ECX=H, один stack edict D, RET4. Всегда записывает H.pointer=D; при D!=NULL дополнительно копирует DWORD[D+4] в H.serial+4. При D=NULL старый serial НЕ обнуляется. EAX на выходе — исходный D.

Полное тело22 bytes. Возврат не H и не bool. Нет проверки serial/free/private data или вызова resolver; установка и последующая валидность ссылки — разные операции. Связь со структурой H доказана ранее в analysis/server-handles/contract.md: resolver10017ba0 использует H.pointer и сравнивает [D+4] с H.serial. Для NULL pointer оставшийся serial не делает resolver валидным.

Это setter из edict; существующий10017740 принимает private entity и при NULL entity очищает оба DWORD. Не подменять эти два входа одной реализацией. SDK EHANDLE::Set в закреплённом cbase.cpp также очищает serial при NULL edict, но данный COF entry так не делает. Название описывает семантику и соответствие layout, точное исходное имя C++ не доказано. Полный набор callers10018070 и engine writers serial/free остаются открыты.

## 0x100180e0 — Entity_SetSizeFromCurrentStudioSequenceBounds

Thiscall ECX=E, без stack arguments, plain RET. Через pfnGetModelPtr74(первоначальный V.edict) получает studio header S. При S=NULL печатает AlertMessage61(1,"Unable to fetch model pointer!\n") и возвращается без SetSize.

При успехе после engine callback заново читает V=[E+4], берёт V.sequence+12c и вычисляет DWORD offset = sequence*B0h + DWORD[S+A8h]. Умножение IMUL и сложения32-bit, overflow не проверяется. Передаёт cdecl1011a030(V,S+offset+60h,S+offset+6Ch), затем снимает12 bytes. Bridge вызывает pfnSetSize5(V.edict,minsPointer,maxsPointer). Native размеры/layout соответствуют studiohdr_t.seqindex@a8 и mstudioseqdesc_t sizeb0, bbmin@60/bbmax@6c в закреплённом engine/studio.h.

Указатели bounds направлены прямо в sequence record модели, не в локальную копию. Нет проверки model ident/version/length, sequence>=0/sequence<numseq, диапазона seqindex, сортировки min/max, обработки масштаба, frame interpolation или rotation по V.angles. В отличие от SDK CBaseAnimating::SetSequenceBox с rotation expansion, данный native helper не выполняет тригонометрию и не обходит8 углов. Поэтому его навигационное имя описательное, SDK implementation не переносится в COF.

Support100612e0 на10061327..10061338 сначала ставит V.solid=2, затем вызывает helper с ECX=сохранённая entity. Это связывает размеры модели с конкретным caller, но не закрывает весь CPushableVan Spawn/lifecycle. Wrapper не возвращает устойчивый success: EAX после GetModelPtr/Alert/SetSize может оставаться результатом соответствующего вызова. Семантика engine SetSize и валидность ресурсов требуют отдельного доказательства; ресурсы здесь не изменялись.
