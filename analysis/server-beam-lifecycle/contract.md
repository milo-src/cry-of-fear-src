# CBeam: lifecycle, touch, центр, sparks и damage по времени

Статический разбор server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять primary C/native bodies прочитаны полностью;13 supporting C/native bodies закрепляют уже разобранные endpoints и нижележащие helpers. Native ABI уточняет потери декомпилятора. Игра не запускалась, реализация и ресурсы не менялись.

## Маршрут и соглашения

Основы создания/упаковки endpoints находятся в [предыдущем контракте](../server-locus-beam/contract.md). Здесь закрыты оставшиеся CBeam overrides из сохранённой таблицы101c0524: Spawn+2c, Precache+30, ObjectCaps+40, Center+fc; дополнительно export beam, TriggerTouch, BeamDamage, endpoint sparks и hit filter. Наличие REVIEW у всех inherited slots не означает, что весь класс/все nonvirtual методы и дочерние классы полностью восстановлены.

B — beam object, V=*(B+4), G=*10223188, S=*(G+98), T — caller-owned TraceResult pointer, H — hit entity private. Адреса, offsets, masks и literals с суффиксом h шестнадцатеричные; размеры/количества decimal. TraceResult из [eiface.h](../../external/hlsdk-portable/engine/eiface.h): fraction+10h, endPos+14h/+18h/+1ch, pHit+30h. ENTVARS descriptors подтверждают solid10c, owner19c, aiment198, netname1d4, dmg1e4 и dmgtime1e8. Это не время следующего think.

Основания: [evidence](evidence.json), [capture](capture.py), [verifier](verify.py). Транзитивные границы: [normalization и базовый damage](../server-entity-damage-visibility/contract.md), [TraceAttack ABI и multidamage](../server-bullet-traces/contract.md), [predicates](../server-entity-predicates/contract.md). Названия SDK служат словарём, не заменяют native: [cbase.h](../../external/hlsdk-portable/dlls/cbase.h), [const.h](../../external/hlsdk-portable/common/const.h).

## 0x1009c670 — CBeam_SpawnSolidNotThenPrecache

Spawn slot2c: thiscall B без stack args, 18 native байт. Записывает V.solid10c=0, затем загружает B.vtable и делает tail JMP virtual30. Для concrete CBeam это10099010; отдельного RET/второго stack frame в Spawn нет.

Декомпилятор обозначает indirect jump как call и предупреждает о jumptable, но native FF60 30 — tail virtual dispatch, не switch. Нет BeamInit, загрузки sprite, relink, timer setup или установки touch callback. Для derived vtable будет вызван её Precache; результат EAX и cleanup принадлежат target.

## 0x10099010 — CBeam_PrecacheRebindEntityIndices

Precache slot30: thiscall B, RET, 67 native байт. Если V.owner19c ненулевой, IndexOfEdict71(owner), затем SetStartEntity1009bfc0(B,index); после этого перечитывает B.V. Если текущий V.aiment198 ненулевой, IndexOfEdict71(aiment), затем SetEndEntity1009be80(B,index).

При отсутствии owner использует исходный V для проверки aiment; после start callback использует свежий V. При NULL edict поле packed index не очищается. Setters повторно разрешают index через PEntityOfEntIndex и обновляют owner/aiment, включаяNULL. Их native packing сохраняется: ((old&f000)<<12)|(index&fff). Здесь нет дополнительного ANDfff, как в endpoint initializers, нет Relink, PrecacheModel или проверки serial. Название Precache обозначает lifecycle slot, не обязательную загрузку ресурса.

## 0x10098860 — CBeam_ObjectCapsDontSaveFlag

ObjectCaps slot40: thiscall B, RET, EAX — mask, 42 native байта. Снимает B.V.spawnflags и вычисляет result=80000000h при bit8000h, иначе0. При ненулевом B+14 вызывает parent.virtual40, но игнорирует его возвращённую маску; возвращает сохранённый собственный result.

Parent pointer загружен до вычисления result, mask сохраняется в callee-saved ESI. Нет OR/AND с parent caps и нет повторного чтения spawnflags после callback. Поэтому замена на обычный base ObjectCaps с объединением флагов будет отличаться от оригинала. SDK называет80000000h FCAP_DONT_SAVE; конкретная save-dispatch policy за границей метода. Recursion/cycle/lifetime guards здесь отсутствуют.

## 0x10093370 — CBeam_CenterEndpointsToOutput

Center slotfc: thiscall(B,hiddenVectorOut), RET4, EAX=output, 94 native байта. Вызывает GetEnd10094ac0 первым, GetStart10094b10 вторым; сохраняет borrowed pointers. Для каждой координаты последовательно вычисляет float32(float32(end+start)*0.5) и пишет output.

Константа0.5 по101a1dd8 подтверждена raw0000003f. Сначала оба getters, затем X-read/add/multiply/store, потом Y и Z. Нет snapshot трёх координат, NULL checks или overflow-safe среднего; overlapping output может изменить поздние чтения. В частности, отсутствие start entity может дать pointer88 через getter. Это центр endpoints, не absmin/absmax, и не возвращаемая по pointer ссылка на внутреннее поле.

## 0x100aa0f0 — beam_ExportThunk

Export beam, ordinal391, — пятибайтовый JMP1008f620, e9 2b 55 fe ff. Наследует cdecl(V) и EAX factory CBeam. C, развёрнутый Ghidra как allocator body, не определяет реальную границу этого thunk.

Сам export не ставит classname, не вызывает BeamInit/Spawn и не задаёт endpoints. Для программного создания с sprite/width используется отдельный100926a0 из предыдущего пакета. Native export name/address/ordinal закреплены независимо от body.

## 0x100a1680 — CBeam_TriggerTouchOwnerUse

Экспортированный CBeam::TriggerTouch, ordinal343, thiscall(B,toucher), RET4, 78 native байт. Если toucher.V.flags1a8&28h равно0, return. Иначе при ненулевом B.V.owner19c берёт ownerEdict+7c private и вызывает его virtual e8(toucher,B,3,+0.0).

Mask28h соответствует SDK FL_CLIENT|FL_MONSTER, однако eligibility здесь определяет только raw flags. Нет NULL guard для toucher или owner private, проверки player/monster virtual и поиска targetname. После успешного callback либо при отсутствии owner вызывает AlertMessage61(1,"Firing targets!!!\\n"). Диагностика не доказывает dispatch: она выполняется даже когда ownerNULL. Это прямой Use владельца, не FireTargets по строке B.target. Локально не наносит damage, не делает trace, не обнуляет touch и не проверяет повторный контакт.

## 0x10094330 — CBeam_EmitEndpointSparks

Thiscall(B,startPointer,endPointer), RET8, 64 native байта. Если исходный V.spawnflags&30h равен0, return. При bit10h вызывает1011a290(start); затем перечитывает B.V. Проверяет текущий bit20h и при нём вызывает1011a290(end). Если start branch не выполнялся, V остаётся исходным.

Два spark events независимы; start callback может повлиять на последующую проверку end flag. Helpers получают pointers, не vector-by-value. Нет проверки видимости/дистанции/нулевого endpoint и нет вычисления endpoints через getters.

Полный helper1011a290: cdecl(point), MessageBegin46(4,17h,point,NULL), WriteByte48(9), WriteCoord53 трёх текущих координат point, tail JMP MessageEnd47. SDK именует destination4 MSG_PVS и subtype9 TE_SPARKS. Это wire emission; клиентский эффект, звук и фактическое получение клиентами здесь не наблюдались. Координаты читаются после MessageBegin/WriteByte callbacks, не заранее.

## 0x10094d70 — Beam_TraceHitEntityByNetnameFilter

Thiscall(B,T), RET4, EAX=hit private или0, 140 native байт. Ordered fraction==1.0 возвращает0. Любое другое значение, включая unordered NaN, проверяет T.pHit, затем edict+7c private; NULL на любом шаге возвращает0. Функция использует готовый trace, не выполняет TraceLine.

Если B.V.netname1d4 равен0, допускает H только при H.V.flags&28h!=0. Если netname ненулевой, разрешает S+netname и сначала проверяет exact classname через1000aaf0(H.V,filter), затем при несовпадении exact targetname через1000aba0(S+H.V.targetname,filter). Достаточно любого совпадения; flags28h в этой ветке не требуются. Пустая строка с ненулевым string_t всё равно идёт в string branch.

Classname helper берёт свой свежий S, targetname использует S, сохранённый wrapper до первого сравнения. Оба сравнения case-sensitive byte equality, без wildcard/alias/resolver policy. Нет проверки takedamage/deadflag/solid или совпадения с beam/owner. Положительный результат — выбранный H, не edict; его lifetime не удерживается. Callers CLightning/CLaser и применение фильтра при trigger остаются следующим участком.

## 0x100926e0 — CBeam_ApplyTraceDamageSinceLastCall

BeamDamage: thiscall(B,T), RET4, 354 native байта. Сначала всегда Relink1009a0e0(B), затем читает trace. Ordered fraction==1.0 пропускает hit; unequal и NaN допускают проверку T.pHit и edict+7c private H. NULL edict/private пропускает hit. Все нормальные пути в конце записывают свежий G.time в свежий B.V.dmgtime1e8, в том числе miss и rejected hit.

С ненулевым H читает B.V.dmg1e4. COMISS(dmg,+0)/JBE отправляет ordered dmg<=0 И unordered NaN в healing branch. Только ordered dmg>0 выполняет positive damage path. Нет finite check или clamp elapsed time. Восстановление по простому C if(dmg<=0) без native NaN ветки будет неточным при обычных masked FP exceptions.

Positive path: ClearMultiDamage1011c070 обнуляет global entity10231f34, amount10231f38, bits10231f3c. После вызова берёт свежий B.V и вычисляет direction=T.endPos−V.origin поXYZ в float32. V сохраняется для последующих dmg/dmgtime reads. CVTTSS2SI(V.frags168) даёт damage bits. Normalize10017e70 получает temporary direction в ECX и пишет результат прямо в12-byte область аргументов будущего TraceAttack; это Vector BY VALUE, не pointer argument.

Normalize вычисляет float32((x*x+y*y)+z*z), SQRT вdouble и сужение вfloat32. Ordered zero length→(0,0,1); nonzero/NaN→component*(1/length), без epsilon. Exceptional sqrt path и прочие normalization детали закреплены предыдущим контрактом. После normalization считывает свежий G.time, elapsed=float32(time−cachedV.dmgtime), amount=float32(elapsed*cachedV.dmg). Затем H.virtual60(cachedV,amount,normalizedVectorByValue,T,bits). Attacker аргумент — beam entvars*, не owner, toucher или activator. Caller не использует результат TraceAttack.

После callback перечитывает B.V и вызывает ApplyMultiDamage1011b8f0(V,V), один и тот же pointer как inflictor и attacker. Этот helper при global entity!=NULL вызывает entity.virtual64(inflictor,attacker,globalAmount,globalBits); состояние накопителя не очищает. Значения могли быть изменены TraceAttack/вложенными callbacks: сохранения/восстановления accumulator, reentrancy guard или принудительного target H нет.

Затем свежий B.V.spawnflags bit40h открывает decal branch. Вызывает H.virtual c0; только ненулевой результат вызывает RandomLong90(0,4), добавляет1ch и передаёт101180b0(T,decalId). Имя IsBSPModel для slotc0 следует из ранее установленной base/SDK схемы, но конкретный H может иметь override. Нет повторного получения H из trace, проверки lifetime после damage или проверки alive.

Healing branch: использует V и dmg, загруженные перед сравнением; читает G.time, вычитает V.dmgtime и умножает на dmg, затем XORPS sign mask80000000h меняет знак float результата. Вызывает H.virtual68(negatedAmount,0), то есть TakeHealth-совместимый ABI с literal damage bits0. Нет Clear/ApplyMultiDamage и decal в этой ветке, включая zero/NaN. Положительное фактическое лечение не гарантировано: отрицательный elapsed, NaN или target override меняют эффект. Возвращаемый результат не проверяется.

Общий tail после всех callbacks заново читает B.V и G.time и обновляет dmgtime. Поэтому timestamp не является snapshot начала вызова и не меняется только при hit. Нет собственного think reschedule, генерации trace, удаления beam или прямой записи target.health. Target TraceAttack/TakeHealth/TakeDamage, engine clock и lifetime callbacks остаются внешними контрактами.

## Поддержка decals и границы

Полный support101180b0 прочитан: отрицательный decalId или отрицательный registry entry1021b944[id*8] возвращает; ordered fraction1 тоже возвращает. Верхнего bounds check для id нет. Id0bh/0ch вызывает дополнительный10117fe0(T,"scorch",0); здесь caller выбирает1ch..20h при штатном RandomLong, поэтому эти special ids не предполагаются. При pHit!=NULL проверяет private.virtualc0, если private существует; затем IndexOfEdict сужается до16бит. Zero/world index использует TE74h/75h, nonzero —68h/76h по decal index<=ffh, с вычитанием100h для high subtype. MessageBegin(0,17h,NULL,NULL), subtype byte, endPos coords, decal byte, optional signed-extended entity short, tail MessageEnd. Полная инициализация registry и реализация10117fe0 не закрываются этим пакетом.

Сверяются22 C/native bodies,15 выбранных ENTVARS descriptors, CBeam RTTI/71 slots, два exports, FP constants и engine bindings. Support functions не добавляют REVIEW. Следующий участок: CLightning::ToggleUse100a1480, TripThink100a16d0, configure10092a80, endpoint refresh10092930, их spawn/precache/think wiring и CLaser consumer10094860. Эти связи пока не считаются разобранными только потому, что используют BeamDamage.
