# Base ammunition: pickup, materialization, respawn and persistence

Статический разбор оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Шесть primary, 25 сохранённых C и native ranges. Игра не запускалась, ресурсы и реализация порта не менялись. Поддерживающие методы правил и CGlockAmmo не получают новый REVIEW только за присутствие в evidence.

A — объект боеприпаса, V=[A+4], P — player, O — исходная сущность, переданная в Touch. Native descriptor1021b4d8: `m_iCurrCaps` по A+dc, type10 INTEGER, count1, flags0. Это не item caps+108: две структуры различаются. BASE descriptors подтверждают parent+14 и callback fields Think+78/Touch+7c/Use+80. PLAYER descriptors называют P+22b0 m_afButtonPressed, P+22b4 m_afButtonReleased; V.button+184 — отдельное текущее состояние кнопок.

CGlockAmmo factory100455e0 запрашивает E0h и записывает vptr101b08d8. RTTI цепочка включает CBasePlayerAmmo и CBaseEntity с mdisp0. Проверены slots: Spawn2c→100478b0 (Precache, SetModel clip.mdl, tail JMP1011f7d0), Save38→1011ed20, Restore3c→1011e720, ObjectCaps40→1003fc60, IsPlayer d0→1000db80 (0), Respawn f0→1011e5a0, AddAmmo11c→10045640. Последний target обозначает зависимость: выдача конкретного количества/типа патронов этим пакетом не восстанавливается. Getter1003fc60 возвращает A.m_iCurrCaps|2, поэтому сохранённые caps и реально возвращённые ObjectCaps не всегда равны.

Связанные контракты: [Use adapter](../server-entity-use-bounds/contract.md), [item pickup](../server-item-pickup/contract.md), [parent/scheduler](../server-parent-tree/contract.md), [serializer](../server-serializer/contract.md), [rules ownership](../server-rules-bootstrap/contract.md). Наличие callback или engine SetSize/SetOrigin не доказывает runtime результат.

## 0x1011c5e0 — CBasePlayerAmmo_DefaultTouch_PickupAndDisposition

PE export ordinal70 `?DefaultTouch@CBasePlayerAmmo@@QAEXPAVCBaseEntity@@@Z`. Thiscall ECX=A, stack O, RET4; полный локальный выбор допуска, AddAmmo callback, respawn либо отключение/отложенное удаление. В отличие от item DefaultTouch, NULL O не проверяется до чтения vptr.

Сначала вызывает O.virtuald0; EAX0 выходит. Затем100125e0(O.V) получает P; P==NULL выходит. Factory возвращает уже существующий private pointer без RTTI-проверки, поэтому её имя не заменяет проверку типа. Допуск к AddAmmo: A.V.iuser4==1 ИЛИ bit20 присутствует в `(P.V.button | P.m_afButtonReleased | P.m_afButtonPressed)`. Проверяется также отпускание Use, а не только удержание/нажатие. Если допуск не пройден, никаких локальных изменений callbacks/caps нет. A.virtual11c получает именно исходный O, не переменную P; полный EAX этого callback определяет успех.

**AddAmmo вернул ненулевой EAX.** Если rules10222ee4!=NULL, вызывается rules.virtualb0(A). Только точное EAX==3 вызывает свежий A.virtualf0 и немедленно завершает Touch. При NULL rules или другом результате: сначала A.Touch=0 и A.Use=0; затем при parent!=NULL вызывается parent.virtual40 и берётся EAX&2, иначе2; это значение записывается в A.m_iCurrCaps. После этого A.Think=101028e0 SUB_Remove, и свежий A.virtual8 получает float32 0.1 (raw3dcccccd). Удаление запланировано, не выполняется самим Touch. Generic scheduler, parent assist и engine dispatch — отдельные зависимости.

**AddAmmo вернул0.** Если оба DWORD1022647c и10226480 нулевые, возврат без отключения. Если хотя бы один ненулевой, Touch/Use обнуляются и caps обновляются тем же parent-правилом. Их смысл здесь оставлен адресным: бинарный потребитель доказывает условие, но не имя режима. Затем берётся V=[A+4] в EBX и D=V.edict в EDI; сравнивается classname из D+80/stringbase с exact case-sensitive `weapon_flare`. При NULL D native mask получает0, который затем разыменовывается: безопасного NULL guard в этой ветке нет.

Если classname равен weapon_flare и сохранённый V.iuser1==1, вызывается1001e990(D,1,"weapons/flare/flare_burn.wav"). Support разворачивает его в100fc9f0(D,1,sample,0,0,20h,100): запрос остановки звука. После вызова через последовательно свежие A.V записываются renderfx=0, rendermode=5, renderamt=+0, body=0, затем возврат. Именно эта ветка не назначает новый Think и не вызывает scheduler: прежний Think/deadline может остаться, хотя Touch/Use уже очищены. Effects не присваивается. Во всех остальных случаях failure-cleanup назначает SUB_Remove и virtual8(0.1), как success без respawn.

**Правила ограничивают достижимость respawn.** Зафиксированные native CHalfLifeRules101de3b0+b0→100fc150 и CHalfLifeMultiplay101d608c+b0→100c52f0 оба безусловно возвращают4 и RET4. Следовательно при этих неизменённых таблицах успешный Touch идёт в удаление, а не в ветку3. Это не доказательство отсутствия всех других callers1011e5a0 или runtime overrides. Нельзя описывать автоматический multiplayer respawn только по существованию функции и MP timeout20.

В самом Touch нет самостоятельных health/distance/trace/CanHaveAmmo проверок, прибавления счётчика патронов, UseTargets или pickup-sound. Эти эффекты могут принадлежать derived AddAmmo, rules или engine. После callback локальные изменения не откатываются; reentrant lifetime не защищён. Возврат void по decorated export, incidental EAX не является единым статусом.

## 0x1011e150 — CBasePlayerAmmo_Materialize_EnablePickup

PE export ordinal175 `?Materialize@CBasePlayerAmmo@@QAEXXZ`. Thiscall ECX=A, plain RET. При установленном V.effects bit80 очищает только этот бит и затем OR2; при исходно снятом bit80 effects не меняет и bit2 принудительно не добавляет.

Проверка — TEST CL,CL/JNS, то есть именно bit7 младшего byte effects, не знак всего DWORD. После снятия80 перечитывает V для OR2. Затем если текущий V.iuser4==1, пишет Touch=1011c5e0; иначе старый Touch оставляет. Безусловно Use=10017ab0. Caps=(parent?parent.virtual40()&2:2)|8. Parent читается до записи Use, а вызов происходит уже после неё; caps записываются после parent callback.

Не меняет solid/movetype/renderfx/model/position, не очищает Think или nextthink и не планирует очередной вызов. Звука появления здесь нет. Вызов после Respawn может вернуть Use при Touch==0, если iuser4!=1; тогда предмет подбирается через Use→Touch adapter. EAX обычно содержит рассчитанные caps, но export void не превращается от этого в интерфейс проверки успеха.

## 0x1011e5a0 — CBasePlayerAmmo_RespawnSameEntity_ReturnThis

Thiscall ECX=A, без stack arguments, plain RET, явный EAX=A в конце. Скрывает и переставляет существующий боеприпас, отключает подбор и назначает Materialize на абсолютное время правил. Нового объекта или копирования inventory здесь нет.

Порядок: V.effects|=80; сохранить parent=[A+14], обнулить Touch/Use, вычислить caps=parent.virtual40()&2 либо2 и записать A+dc. Затем без NULL rules guard вызвать rules.virtualb8 с `(hidden Vector output[12],A)`; native PUSH A, PUSH &local. Полученный EAX используется как указатель позиции в10119fe0(A,returnedPosition), а не предполагаемый адрес локального буфера. Оба зафиксированных rules targets100fc620/100ca4f0 копируют текущий A.V.origin в output, возвращают output в EAX и RET8: отдельного сохранённого spawn origin они не читают.

После SetOrigin сохраняет текущий A.vptr в ESI, пишет Think=1011e150, заново берёт global rules и вызывает virtualb4(A). ST0 округляется в float32 непосредственно на стеке для вызова `[savedVptr+10](absoluteTime)` с ECX=A. Vptr сохранён ДО rules time callback, поэтому это не свежая перечитанная таблица после него. В конце восстанавливает EAX=A независимо от возвращённого scheduler значения. Reentrant destruction/change of class не защищены.

В конкретной CGlockAmmo таблице slot10→1000d3b0, который передаёт `(time,0)` в virtualc→100171b0. Без parent/child тот пишет абсолютный nextthink и cache/desired поля; с ними идёт в assist scheduler. Повторного прибавления now к rules time на этом уровне нет. SP virtualb4→100fc230 возвращает ST0=-1.0; MP→100c87b0 делает x87 `float(now)+float20.0`, затем caller округляет результат в float32. Отрицательная SP deadline не заменяется0; фактическое выполнение callback зависит от engine/scheduler.

SetOrigin bridge10119fe0 сначала спрашивает A.virtuald0; в CGlockAmmo он0, поэтому player-only копии origin в A+618/620 нет. Затем engine SetOrigin получает свежий V.edict и pointer результата rules. Нет DropToFloor, нового SetSize, изменения iuser4, проверки результата или rollback. В отличие от item Respawn1011e630, возвращается исходный A, не replacement. Обычная достижимость из Touch ограничена сравнением rulesb0==3, описанным выше.

## 0x1011e720 — CBasePlayerAmmo_RestoreCapsAfterBase

Thiscall ECX=A, stack reader, RET4. Сначала прямой CBaseEntity Restore10017f30(reader). При EAX0 немедленно возвращает0; иначе вызывает reader.10117010("CBasePlayerAmmo",A,1021b4d8,1) и передаёт наружу его полный EAX.

Native не соответствует Ghidra void-декларации по доступному результату: после helper стоят только POP ESI/EBP и RET4. Блок содержит ровно один INTEGER m_iCurrCaps@dc, count1, flags0. Существующий base Restore отвечает за entvars/BASE fields и model fixup; здесь повторно не вызываются Spawn/Materialize и не пересчитывается caps по parent. Успешный base Restore не откатывается, если ammo block не совпал и ReadFields вернул0. По ранее проверенному serializer return1 также не гарантирует обнаружение всех низкоуровневых ошибок чтения.

CGlockAmmo vtable3c связывает этот entry с Restore; другие derived extensions могут добавлять собственные blocks. Из одной ammo-записи нельзя сделать вывод, что Think/Touch/Use не сохраняются вообще: они принадлежат базовому блоку.

## 0x1011ed20 — CBasePlayerAmmo_SaveCapsAfterBase

Thiscall ECX=A, stack writer, RET4. Сначала прямой CBaseEntity Save10018000(writer); при EAX0 возвращает0. Иначе вызывает writer.1011adc0(ownerLabel,"CBasePlayerAmmo",A,1021b4d8,1), сохраняя его полный EAX на выходе.

OwnerLabel выбирается после base Save из свежего V: при targetname+1d0!=0 это stringbase+targetname, иначе stringbase+classname. Нет проверки пустоты C string или валидности string_t; ненулевой ID выбирает ветку. OwnerLabel нужен serializer для diagnostics и не заменяет имя блока. Аргументы передаются именно в порядке ownerLabel, blockName, object, descriptors, count; в ECX находится writer, не A.

Пишется только native m_iCurrCaps из ammo-части; callbacks/entvars уже относятся к base Save. Предыдущий serializer-контракт устанавливает, что WriteFields возвращает1 на обычном завершении даже после некоторых warning/overflow путей. Поэтому этот propagated EAX не доказывает целостность save. Никакого явного flush, исправления caps, default initialization или запуска lifecycle здесь нет. CGlockAmmo vtable38 подтверждает owner connection.

## 0x1011f7d0 — CBasePlayerAmmo_SpawnPickupBoundsAndCallbacks

Thiscall ECX=A, plain RET. Задаёт V.movetype=6, V.solid=1, bounds mins=(-4,-4,+0), maxs=(4,4,8), затем SetOrigin с текущим origin. Если V.iuser4==1, назначает DefaultTouch; безусловно ставит renderfx=99, DefaultUse и caps с bit8.

Bounds — два локальных Vector; cdecl1011a030 получает свежий V и их указатели, bridge передаёт engine SetSize. После этого заново берётся V и его &origin+8 для10119fe0(A,&origin); caller снимает20 bytes сразу за оба cdecl вызова. Нет DropToFloor или назначения Think/nextthink; физическое падение не выполняется этим телом, только задаётся movetype.

После SetOrigin снова читает V: iuser4==1 пишет A.Touch=1011c5e0, иначе сохраняет старый Touch. По этому же V пишет INTEGER renderfx99 (не intensity99.0). Затем сохраняет parent, пишет A.Use=10017ab0, вызывает parent.virtual40 при наличии и пишет A.m_iCurrCaps=(result&2)|8 либо10. ObjectCaps getter конкретной CGlockAmmo дополнительно OR2, что не следует смешивать с сырым сохранённым полем.

Precache, SetModel, имя ammo и AddAmmo здесь отсутствуют. Конкретный Spawn100478b0 отдельно вызывает virtual30, engine SetModel("models/ammo/clip.mdl"), затем tail JMP в этот общий helper. Retained Ghidra metadata называет terminal flow call, но native100478d2 имеет E9 JMP; факт завершения caller этим переходом подтверждён байтами. Никакой general nonreturn/exception семантики из этого комментария не выводится.
