# Original CoF: visibility origin and legacy spectator callbacks — PASS163

Static analysis of original server hl.dll, SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Six saved C bodies, including all their noncontiguous ranges, are reviewed here.
DLL was not executed. No game/source-port/resource changes. Native byte capture,
callback table, field descriptors and a separate PE verifier are retained.

Use `evidence.json` to locate source C, ASM and pinned prior contracts. Review of
these callbacks does not establish engine PVS/PAS algorithms or runtime parity.
E=edict, V=entvars at E+80h, P=private object, P.pev=*(P+4).

## 0x1001eaa0 — SetupVisibility_SelectAttachedOriginAndFatSets

Выбирает edict для расчёта PVS/PAS: при отсутствии входного view использует клиента, затем может заменить его лодкой, прикреплённой камерой, креслом или pDeathScene. Proxy-клиент получает NULL sets; для остальных передаёт origin+view_ofs выбранного edict в SetFatPVS/SetFatPAS с поправкой−18 по Z при duck.

DLL_FUNCTIONS slot37/10211a8c=1001eaa0, cdecl(viewEdict,clientEdict,pvsOut,pasOut). GetEntityAPI/GetEntityAPI2 binding и таблица50DWORD ранее разобраны в server-dispatch. NULL view заменяется client посредством CMOVE. Сам client не проверяется на NULL, output pointers также не проверяются; это вызывающий ABI, не безопасный nullable wrapper.

Native metadata: P380=m_pBoat, P388=m_pAttachedCamera, P390=m_pWheelchair (EHANDLE/type4), P5ac=pDeathScene (raw entity/type3). Gate: client.flags228&FL_CLIENT8, client.private7c!=NULL, player factory100125e0(private.pev) !=NULL. Если gate не проходит, остаётся supplied view или client. Входной view может быть ненулевым и всё равно замениться специальной сущностью.

Предварительная short-circuit проверка HasMatchingEdict10017780 идёт **380 → 390 → 388 → raw5ac**. Если всё отсутствует, выбор не меняется. При наличии хотя бы одного пути начинается повторное чтение с последовательными IF в другом порядке: valid380→ResolvePrivate100177a0→entity.pev.pContainingEntity; затем valid388 аналогично; затем valid390; последним nonnull5ac→entity.pev.pContainingEntity. Последний успешный IF побеждает: death scene > wheelchair > attached camera > boat > supplied view/client. Это не else-if и не приоритет первого valid handle.

HasMatchingEdict подтверждает edict/serial, но не ненулевой private pointer (server-handles). После ResolvePrivate нет нового NULL guard перед чтением+4. Raw death-scene pointer не проходит serial validation. Этот callback не очищает handles/scene pointer, не выбирает живого observer target, не проверяет модель/видимость и не возвращается к client при плохом private pointer. Полный owner lifetime отдельно.

Только после выбора проверяется **client.flags** &FL_PROXY100000h. Если установлен, *pvsOut=0 и затем *pasOut=0, без вызова SetFatPVS/PAS; предварительные player/handle обращения всё же уже могли состояться. Proxy проверяется у client, а duck далее у выбранного view. Не переносить proxy-gate в начало при точном восстановлении side effects.

Обычная ветвь читает selected edict1f8/1fc/200 (native V.view_ofs178) и88/8c/90 (V.origin8). SSE ADDSS вычисляет view_ofs+origin по каждой оси. Если selected.flags228&FL_DUCKING4000h, Z-=18.0, X+=+0.0 и Y+=+0.0; последние операции реально присутствуют и могут влиять на signed-zero/FP исключения. Нет использования angles, hull bounds, flashlight, клиентского attachment-cache или midpoint между двумя viewers.

Один stack vec3 передаётся engine[10223138]=SetFatPVS, результат сразу пишется в*pvsOut; затем тот же указатель передаётся[1022313c]=SetFatPAS, результат пишется в*pasOut. Caller cleanup8. В теле нет очистки или копирования возвращённых наборов, проверки результата, объединения sets старой/новой точки либо SetView. Даже если output pointers совпадают, второй store будет последним; это не atomic pair update. Владение/формат/срок действия наборов и engine consumption остаются за границей DLL callback.

## 0x1001ec80 — SpectatorConnect_DispatchExistingPrivate

DLL_FUNCTIONS slot30: при ненулевых edict и edict.private7c передаёт private object в ECX и tail-JMP в10100aa0. Иначе просто возвращается.

Полный native диапазон1001ec80..1001ec99. Cdecl один аргумент, EBP снимается до JMP. Не вызывает factory, IsPlayer, виртуальный метод, allocation или SetView. Класс private object здесь не проверяется; назначение этого пути установлено callback slot, а не только именем соседней функции.

## 0x1001eca0 — SpectatorDisconnect_DispatchNoOp

DLL_FUNCTIONS slot31: проверяет edict и private7c; при наличии tail-JMP10100ad0, который содержит только RET0. В этом локальном пути освобождения, сброса spectator flags или spawn cursor нет.

Saved C содержит два диапазона:1001eca0..1001ecb9 и10100ad0..10100ad3 exclusive. Оба захвачены. Guard-ветви без private возвращаются напрямую, valid private передаётся через ECX, но конечная заглушка его не читает. RET0 здесь означает нулевой stack cleanup, не возвращаемый integer0. EAX не задаётся отдельным результатом; callback void. Не считать пустое тело доказательством отсутствия cleanup во всём engine.

## 0x1001ecc0 — SpectatorThink_DispatchExistingPrivate

DLL_FUNCTIONS slot32: при ненулевых edict/private7c передаёт private в ECX и tail-JMP10100bd0; при отсутствии возвращается без работы.

Native1001ecc0..1001ecd9. Не планирует nextthink, не вызывает стандартный player PreThink, не фильтрует impulse и не проверяет FL_SPECTATOR в wrapper. Все перечисленные ниже эффекты принадлежат вызываемому nonvirtual body10100bd0; engine частота spectator callbacks здесь не установлена.

## 0x10100aa0 — Spectator_InitializeNoclipState

Thiscall spectator initialization: полностью заменяет pev.flags на FL_SPECTATOR04000000h, ставит SOLID_NOT0 и MOVETYPE_NOCLIP8, затем записывает0 в private+0c.

Native10100aa0..10100acf. Для каждого pev store заново читает this+4. Это присваивание flags, не OR: прежние FL_CLIENT, FL_PROXY и остальные bits стираются. Никаких allocations, health/origin/view_ofs changes, message sends или reset global10230d74 в этом теле нет. Имя/назначение private+0c не установлено данным consumer; не называть его spawn-index без дополнительного producer/layout evidence.

## 0x10100bd0 — Spectator_ThinkNoclipAndCycleSpawnImpulse

Поддерживает spectator noclip/solid state и при impulse1 перемещает наблюдателя к следующему info_player_deathmatch через общий глобальный cursor. Другой ненулевой impulse пишет диагностическое сообщение и сбрасывается. Разбор включает общий tail-блок10100ae0, потерянный при чтении только диапазона вокруг entry.

Native ranges10100bd0..10100c14 и10100ae0..10100bc2 exclusive. Если pev.flags&04000000h уже установлен, остальные flags сохраняются. Если отсутствует, flags целиком заменяется04000000h. Затем каждый вызов ставит solid0 и movetype8. Impulse0→RET; ненулевой→JNE10100ae0 с тем же this в ECX (не CALL и не новый argument frame).

Tail-блок читает impulse заново. Для значения!=1 вызывает AlertMessage(type1,"Unknown spectator impulse\n"), затем перечитывает pev и очищает impulse. При impulse1 start=global10230d74 ? global.edict.private7c : NULL. Глобал хранит **edict**, а поиск10118460 принимает **private object**. Нет EHANDLE serial check, поиска по engine index или фильтрации пригодности current cursor по classname.

Сначала FindNextByClassname(start,"info_player_deathmatch"). Проверяется equality result==start **до** проверки NULL: совпадение → AlertMessage(type1,"Could not find a spawn spot.\n"), impulse0, return. Ненулевой отличный result выбирается. При NULL выполняется FindNextByClassname(NULL,class) и повторяется тот же equality/NULL цикл. Start не обновляется внутри цикла. Поэтому единственный spawn, совпадающий с прежним start после wrap, отклоняется; начальный startNULL/resultNULL сразу считается неуспехом. Если start остаётся nonNULL, а обе формы поиска постоянно возвращаютNULL, цикл не имеет собственного лимита и продолжает повторный поиск. Это следствие ветвей, не воспроизведённое зависание игры.

У выбранного result берёт result.pev.pContainingEntity и записывает в общий global10230d74 **до** SetOrigin10119fe0(this,&edict.origin88). После callback перечитывает global и копирует его edict.angles d0/d4/d8 в this.pev.angles50/54/58. Это angles, не v_angle. Затем this.pev.fixangle a0=0 и impulse188=0. Вызов SetOrigin сохраняет engine spatial side effects; прямое присваивание position неэквивалентно. Установление visibility view не вызывается здесь непосредственно.

Глобальный курсор общий для этого кода: не поле отдельного spectator. Успех сохраняет cursor даже если последующий внешний callback изменит состояние; неуспех оставляет прежнее значение. Нет локального сброса velocity, фиксации камеры клиента, проверки alive/spawnflags/team или serial-validity global. Connect и Disconnect из этого packet также не сбрасывают cursor. Другие writers/level-reset и engine spectator lifecycle требуют отдельного поиска.

## Boundary ledger / next work

- Закрыты для этих тел: DLL callbacks30/31/32/37, выбор visibility origin,
  native handle order/priority, proxy/duck semantics, spectator guards/init/impulse loop.
- Native P5ac действительно имеет имя `pDeathScene`, но применяется и к общим
  сценам/камерам; имя save descriptor не доказывает ограничение только смертью.
- SetupVisibility выдаёт PVS/PAS, а не клиентский camera transform. Связать
  engine consumption с AddToFullPack/CheckVisibility и PAS audio отдельно.
- Следующий saved pending callback: UpdateClientData1001ed60. Он не закрывается
  этим packet; clientdata extension layout/conditional stale fields требуют native audit.
- Глобал spectator cursor10230d74: остальные writers, очищение между уровнями,
  engine calling conditions и фактическая достижимость старого spectator mode остаются.
- Никакие файлы игры не менялись, исходные ресурсы не переупаковывались.
