# CShower и общий отправитель TE_SPARKS

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Семь новых сохранённых C-файлов: шесть lifecycle CShower и общий отправитель искр. Игра и DLL не исполнялись, исходники/ресурсы игры не менялись. Продолжение [CEnvExplosion](../server-explosion-lifecycle/contract.md).

[evidence.json](evidence.json) закрепляет13 C/13 ASM, RTTI,71 слот префикса vtable,9 ENTVARS descriptors, литерал модели и FP constants. [capture.py](capture.py) воспроизводит статические свидетельства; [verify.py](verify.py) независимо сверяет PE mapping, каждый byte row, таблицы и критичные инструкции. Полные primary C/ASM прочитаны автором; отдельный аналитик не заявлен. Проверка не доказывает runtime эквивалентность.

## Маршрут и соглашения

E=private object, V=[E+4], G=[10223188]. Смещения и адреса hex. f32 обозначает округление до float32; x87 вычисления сохраняют родную последовательность FADD/FSTP. Описания unordered применяются при продолжающемся исполнении после FP operations.

```text
CEnvExplosion::Use100ab000
  → Create10017950("spark_shower",origin*,trace.normal*,NULL)
    → export100ab400 → factory100aa940 → CShower vtable101ca854
    → Spawn100aad70: angles as direction → velocity, scheduler0.1
engine dispatch virtual e0 → Think100aaef0 → Sparks1011a290 → TE_SPARKS
engine dispatch virtual e4 → Touch100aaf70 → velocity damping / speed=0
ObjectCaps100aabb0 → FCAP_DONT_SAVE
```

Native RTTI CShower → CBaseEntity, mdisp=0. Factory выделяетDCh bytes. Vtable +4=10017110, +8=1000e1f0, +2c=100aad70, +40=100aabb0, +e0=100aaef0, +e4=100aaf70; Save/Restore наследуются10018000/10017f30. Префикс заканчивается+118; следующие bytes101ca970 — строка модели, не дополнительные function pointers. Наличие inherited slots не отменяет собственного DONT_SAVE flag; полный engine save-dispatch этим пакетом не разбирается.

ENTVARS native table подтверждает origin8, velocity20h, angles50h, movetype108h, solid10ch, effects118h, gravity11ch, flags1a8h, speed1fch. Имя speed не отражает роль поля в этом классе: тут оно хранит счётчик lifetime. Global reference vector10222f34/38/3c расположен в virtual-only хвосте PE section; файл не содержит его runtime значения. Не утверждается, что это неизменяемый нулевой вектор.

## 0x100aa940 — CShower_ResolveOrCreatePrivateData

Разрешает существующий private object либо выделяетDCh bytes для CShower; cdecl(entvars*), EAX pointer. Ghidra void и iRam00000004 не описывают native success/fast path.

Если входной V==NULL, engine CreateEntity10222f9c; при ненулевом edict V=edict+80h. Затем читает V.containingedict20ch. Ненулевой edict с ненулевым private7ch возвращает existing private без проверки/замены класса. Иначе PvAllocEntPrivateData(edict,DCh), и при успехе только [E]=101ca854, [E+4]=V. Нет локального zero-fill, инициализации speed или назначения callback pointers.

При CreateEntity failure сохраняется dereference NULL+20ch. При allocation failure100aa994 обнуляет EAX и пишет [EAX+4]=V. Это не безопасный NULL-return. Нельзя при реконструкции считать фиктивные global writes Ghidra настоящими игровыми переменными.

## 0x100ab400 — spark_shower_ExportThunk

Экспорт spark_shower —5 bytes JMP100aa940. Сохраняет cdecl stack и EAX factory; развёрнутая Ghidra функция не является вторым inline-конструктором.

Этот адрес — отдельный сохранённый C-файл и отдельная карточка. Реальная логика creation находится в100aa940; остальные lifecycle функции вызываются через vtable, а не из тела thunk.

## 0x100aabb0 — CShower_ObjectCaps

Возвращает только EAX=80000000h, RET; это FCAP_DONT_SAVE по pinned SDK cbase.h. ECX не используется.

Нет base ObjectCaps call, объединения с inherited flags или runtime conditions. Само тело не выполняет сериализацию и не удаляет entity; оно сообщает capability вызывающему dispatcher.

## 0x100aad70 — CShower_Spawn

Преобразует входные angles в скорость искр, включает bounce physics, скрывает модель и запускает первый think через0.1f. Thiscall, RET; нет установки E.think/E.touch: CShower использует virtual e0/e4 overrides.

Сохраняет V pointer до RandomFloat(200,300). После callback читает angles.xyz из сохранённого V; результат RNG округляется FSTP32. Каждый velocity component=f32(angle.component*randomFloat). Destination V перечитывается из E+4 после RNG. Входные angles трактуются как три компонента направления: никаких MakeVectors, normalization или тригонометрии. Explosion producer передаёт сюда trace.planeNormal через аргумент angles функции Create.

Два следующих RandomFloat(−100,100) поочерёдно добавляются к velocity.x и velocity.y. Для каждого сохраняется свежий V до callback, затем x87 FADD mem32 прибавляет компонент к возвращённому ST0 и FSTP32 пишет результат в этот сохранённый V. Нельзя без проверки заменить этот порядок на предварительное f32(RNG)+f32(component). Затем fresh velocity.z: если ordered z>=0 (включая±0), ADDSS200.0f; если z<0 или unordered, SUBSS200.0f. Ghidra для NaN указывает не ту ветвь; native COMISS/JB однозначен.

Далее V.movetype=10 (MOVETYPE_BOUNCE), V.gravity=0.5f; virtual8(0.1f) вызывается до последующих установок. После scheduler V.solid=0, engine SetModel(V.edict,"models/grenade.mdl") через10222f50. Здесь нет PrecacheModel и нет проверки доступности модели. Затем1011a030(V,&referenceVector,&referenceVector) → SetSize(V.edict,mins*,maxs*). Оба указателя равны10222f34; при нулевом runtime vector это нулевые bounds, но постоянство нулевого значения не доказано. Это не SetOrigin.

После SetSize OR V.effects с80h EF_NODRAW. Четвёртый RandomFloat(0.5,1.5) сохраняется FSTP32 в fresh V.speed1fch. В конце angles.xyz копируются из текущего runtime reference vector. Velocity не обнуляется. Нет immediate Sparks call, отдельного sound call, восстановления origin, base Spawn или установки абсолютного времени смерти. Движение/столкновения выполняет engine; наличие SOLID_NOT и bounce отражено как есть, собственная эмуляция physics не предполагается.

## 0x100aaef0 — CShower_Think

Сначала посылает искры в текущем origin, затем уменьшает lifetime и либо планирует следующий think, либо помечает entity на удаление. Thiscall без stack arguments, RET.

Безусловный1011a290(V.origin*) происходит даже при speed<=0 или NaN. После callback fresh speed=f32(double(speed)−double0.1), native CVTPS2PD/SUBSD101a1df8/CVTPD2PS; это не SUBSS float0.1. Сохранённое значение снова читается из fresh V. Только ordered speed>0 вызывает virtual8(0.1f); <=0 и unordered вызывают10119900(E) UTIL_Remove.

В обеих ветвях после scheduler/remove повторно получает V и очищает FL_ONGROUND200h, сохраняя остальные flags. UTIL_Remove помечает FL_KILLME40000000h и имеет собственные cleanup callbacks; последующий AND не снимает KILLME. Здесь нет немедленного free, обнуления velocity или E.think. Lifetime уменьшается на одну фиксированную величину за callback, а не на фактически прошедший frametime; задержки engine могут менять наблюдаемую продолжительность.

## 0x100aaf70 — CShower_Touch

Гасит все три компонента скорости и обнуляет lifetime при малой горизонтальной скорости; thiscall(other), RET4, аргумент other не читается. Не наносит damage и не испускает искры самостоятельно.

Если V.flags&200h, коэффициент=float0.1 из101a1dcc; иначе float0.6 из101cac24. Velocity.xyz умножаются MULSS и сохраняются f32. Затем fresh V перечитывается, h2=f32(f32(vx*vx)+f32(vy*vy)). Только ordered h2<10.0f пишет V.speed=+0.0f; h2==10, большее или NaN сохраняет текущий lifetime. Native COMISS10,h2/JBE подтверждает unordered skip. Z не участвует в пороге, SQRT не вызывается: это квадрат горизонтальной скорости, не Length2D<10.

Нет немедленного удаления, нового scheduler, записи groundentity или очистки FL_ONGROUND. Если lifetime обнулён, следующий уже запланированный Think всё равно сначала отправит одну порцию искр и только затем вызовет удаление. Это порядок вызовов, не обещание engine доставить callback после внешнего удаления.

## 0x1011a290 — UTIL_Sparks_TempEntitySender

Общий cdecl(origin*) sender: MessageBegin(MSG_PVS=4,SVC_TEMPENTITY=23,origin*,NULL), WriteByte(TE_SPARKS=9), WriteCoord x/y/z, MessageEnd. RET через tail JMP engine MessageEnd, caller очищает аргумент.

Origin pointer сохраняется в ESI. Компоненты читаются из этого указателя последовательно между engine callbacks, не копируются заранее целым Vector. Нет entity index, count, size, velocity, normal, lifetime или custom sound в payload. Проверок NULL/PVS/recipient в самом wrapper нет; PVS routing выполняет engine. Этот sender также уже встречался как support в breakable/beam эффектах, но только теперь получает собственный REVIEW.

Наличие сообщения не доказывает конкретный клиентский рисунок или звук; client TE handler и engine effects — отдельная граница. Окончательный call — indirect JMP10223004, не неизвестная jumptable Ghidra. Destination4 отличается от MSG_PAS5 у explosion/smoke; не унифицировать их при реконструкции.

## Следующая навигация

CEnvExplosion и CShower теперь имеют разобранные основные server lifecycle. Общие helpers10017950/1011a030/10119900/10017110 повторно не засчитываются. Связанные unresolved направления: client TE_SPARKS/TE_EXPLOSION/TE_SMOKE handlers, mydlight receiver и последующие engine rendering/audio, другие producers CShower, полная engine bounce physics. При переходе к любому адресу сначала проверить его REVIEW в центральном каталоге, поскольку support capture не означает ни полного разбора, ни отсутствия старой карточки.

Для scheduler/lifetime см. [entity-defaults](../server-entity-defaults/contract.md), для producer и точного Aurora ABI — [explosion-lifecycle](../server-explosion-lifecycle/contract.md). Здесь не заявляется восстановление графической части или runtime проверка.
