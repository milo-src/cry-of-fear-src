# CDualWeapon: Holster, CanHolster и собственные Save/Restore

Pass133. Четыре новых REVIEW по полным REA/Ghidra C и native ASM. Исходный server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это статический анализ; игра/ресурсы не менялись, runtime equivalence не заявлена. Vtable101ad704 из ранее проверенной фабрики: +38 Save1011f1a0, +3c Restore1011ea20, +148 CanHolster10018d30, +14c Holster10032b30, +8 schedule1011f680, +198 animation1011f5d0.

W — CDualWeapon, P=[W+160], WV=[W+4], G=*10223188, R — вспомогательный CDualWeaponRight global102118c0. Адреса и offsets hex. Native descriptors называют W200 m_iRightWeaponID, W204 m_iLeftWeaponID. Название вспомогательного класса Right не переопределяет эти имена: в проверенных call sites W204 управляет R, а W200 — основной анимацией W. Физическое отображение рук клиентом отдельно.

## 0x10018d30 — Weapon_CanHolsterAlways

Безусловно разрешает Holster: возвращает полный EAX=1, не проверяя состояние игрока, перезарядку, stamina или активный Think.

Native body ровно MOV EAX,1; RET (b8 01 00 00 00 c3), без stack arguments и чтения ECX. В этом пакете доказана привязка CDualWeapon virtual148; процедура может быть общей для других классов, поэтому имя не ограничено одним классом. Это не доказательство, что любой caller обязательно переключит предмет: другие guards находятся у вызывающего кода. Сам метод не вызывает Holster и не отменяет отложенные атаки.

## 0x10032b30 — CDualWeapon_Holster

Проигрывает анимации убирания для двух ID, при активном основном фальшфейере назначает ThrowRemove, затем всегда задерживает idle вспомогательной руки и следующую атаку игрока; общего сброса отложенных действий здесь нет.

ABI ECX=W, без stack args, plain RET; EAX не оформлен как boolean. Сначала switch(W204) через table10032da4/remap10032dc4, затем заново switch(W200) через10032ddc/10032e00. Оба unsigned range guards принимают IDs1..21. Сторона R вызывает10038f10(ECX=globalR,P,seq); сторона W вызывает virtual198(W,seq,1,0). В native vtable это1011f5d0 с RET0c: два последних arguments не используются, но обязательны для ABI. Вспомогательный helper пишет P418 и посылает DualAnim, основной пишет P418/pev.weaponanim и отправляет message35(sequence,body). Поэтому это два разных network paths, не один общий byte message.

| ID | R: W204, ammo P5dc | Main: W200, ammo P5e0 |
|---|---|---|
| 1,12,21 | sequence2 | sequence2 |
| 2 | P1e98==0:3; ==1:9; иначе пропуск | то же |
| 3,7 | ammo!=0:8; иначе9 | то же |
| 6 | 7 | 7 |
| 10 | 4 | 4 |
| 16 | 18 | 18 |
| 19 | 3 | 3 |
| 13 | без анимации/throw path | специальная ветка ниже |
| остальные/out-of-range | пропуск | пропуск |

Ammo проверяется на nonzero, включая отрицательные sentinel. Phone state читается один раз для каждого switch, сравнения0/1 взаимоисключающие в пределах одной стороны; state P может быть перечитан между сторонами после callbacks. Right default лишь переходит к main switch, main default всё равно выполняет общий хвост. Нет local owner NULL guard; null-aware right helper не делает весь Holster безопасным при P==NULL.

Main ID13 вызывает Player_FindWeaponById100e0310(P,13), полученный F сохраняется в EDI. При F!=NULL и F.pev.iuser1(+248)==1: animation8; virtual8(W,0x3f666666=0.9f); W78=10036100 (CDualWeapon::ThrowRemove); BYTE F1f8=1; T=float32(now+1.0f) через ADDSS, затем P308=T, W1d8=T, W1d0=T, W1cc=T именно в таком порядке. Virtual8 связан с1011f680: x87 now+delay с одним float32 округлением, одинаковые биты в W58 и WV.nextthink104. Callback pointer заменяется ПОСЛЕ scheduler, не до него. Сам ThrowRemove в этом теле не вызывается; имеющийся старый REVIEW10036100 не заменяет будущего полного native разбора его ветвей.

После active branch F.pev перечитывается. F отсутствует либо current iuser1==0: animation6, P308=float32(double(fresh now)+0.5). Если F отсутствует, переход сразу к общему хвосту; если есть, снова прочитать F.pev.iuser1. При current state2 ещё раз P308=float32(double(fresh now)+0.5). Это последовательные проверки, поэтому callbacks, изменившие state1→0→2, могут провести несколько веток. Другие значения пропускают соответствующие операции. F pointer не переизвлекается из inventory после callbacks; lifetime защиты нет.

Общий хвост выполняется при любом ID и flare state: R.f0 (global102119b0)=float32(double(now)+1.5); затем P308=float32(double(fresh now)+1.0). Для двух загрузок now используется один загруженный G pointer; P перечитывается. Поэтому промежуточный flare player delay0.5 НЕ является окончательным результатом Holster: хвост перезаписывает его на1.0. Active flare weapon deadlines1cc/1d0/1d8 остаются ранним T, игрок получает более поздний отсчёт. Нельзя описывать всю функцию как задержку0.5 либо единую задержку0.9.

Полный body не записывает R118 (код отложенной атаки), R11c, R110, R.e8, R10c и не останавливает loop sound. W78 остаётся прежним за исключением active-main-flare пути, заменяющего его на ThrowRemove. Нет собственного base Holster call, очистки reload flag, удаления inventory item, actual projectile throw или уничтожения объекта. Отмена/исполнение уже назначенных атак после смены оружия требует caller/scheduler/right-frame анализа, а не предположения по имени Holster.

## 0x1011ea20 — CDualWeapon_RestoreFields

После восстановления CBasePlayerWeapon читает семь собственных полей CDualWeapon; не вызывает Restore вспомогательного CDualWeaponRight и не выполняет собственную синхронизацию рук.

Thiscall ECX=W, stack restore*, RET4. ESI сохраняет W, затем1011e7a0(W,restore). При EAX0 немедленно возвращает0. Иначе ECX=restore, stack("CDualWeapon",W,1021b610,7)→10117010, EAX reader возвращается неизменным. Все seven flags0: reader сначала обнуляет эти поля, затем заполняет records; missing fields остаются0. Block mismatch возвращает0 после уже изменённой базы, без rollback. Success не доказывает целостность payload: общий reader имеет отдельно описанные ограничения. Нет собственных NULL/bounds guards, Deploy/Precache, model message, ammo transfer, globalR assignment или callback cancellation.

Inherited27 descriptors CBasePlayerWeapon содержат primary/secondary/tertiary/idle timers type15, ammo/clip, модель/script, sound/ironsight/kick/accuracy. Они проверены в raw table1021b328 и отдельном server-spread-callers контракте. Это отдельный блок перед CDualWeapon, а не автоматически сохранённый полный объект size220. Новый wrapper не читает блок CDualWeaponRight. Его наличие у другого класса само по себе не закрывает вопрос, кто восстанавливает global102118c0.

## 0x1011f1a0 — CDualWeapon_SaveFields

После CBasePlayerWeapon Save записывает собственные ID, damage, shot delays и model string двойного оружия по семи native descriptors.

Thiscall ECX=W, stack save*, RET4. ESI=W, EDI=save;1011ede0(W,save), EAX0→return0. При успехе выбирает ownerLabel=G.stringBase+WV.targetname1d0 при nonzero, иначе G.stringBase+WV.classname0. Затем ECX=save, stack(ownerLabel,"CDualWeapon",W,1021b610,7)→1011adc0 в обоих branches. OwnerLabel лишь диагностический, строка блока101e67f4 отдельна. Возвращает полный EAX writer; тот на обычном возврате даёт1 даже при некоторых low-level ошибках. Нет транзакционного rollback предыдущих блоков.

Native table1021b610, stride16; count1/flags0 в каждой записи. Порядок и имена непосредственно из DLL:

| W offset | Native name | Type ID | Семантика |
|---|---|---:|---|
| 208 | m_sLeftHandWeaponModel | 1 | string_t→NUL string; Restore AllocString, без model precache type16 |
| 20c | m_ShotDelayL | 0 | raw32 float; не relative time |
| 210 | m_iDamageL | 10 | raw DWORD integer |
| 214 | m_ShotDelayR | 0 | raw32 float; не relative time |
| 218 | m_iDamageR | 10 | raw DWORD integer |
| 200 | m_iRightWeaponID | 10 | raw DWORD integer |
| 204 | m_iLeftWeaponID | 10 | raw DWORD integer |

Writer пропускает all-zero fields. Float delays20c/214 в отличие от deadlines1cc/1d0 не получают вычитание save time. Damage210/218 именно integer, что согласуется с Deploy CVTTSS2SI(sk_cof_glock); не заменять на float из-за имени damage. Ни эти7, ни inherited weapon27 descriptors не включают W1f8 (VP70 shot counter), W1fc (mode byte) или W21c (shell index). Данное наблюдение ограничено этими двумя таблицами; восстановление/пересоздание остальных полей другими слоями требует отдельного доказательства. Состояние R и player ammo P5dc/5e0 — отдельные объекты/потоки, а не вложенная сериализация этим wrapper.

Локальные main Holster/CanHolster/Save/Restore теперь разобраны. Открыты global right save caller/registration/lifetime, полный native ThrowRemove/FlareRedeploy, upstream ID/delay/damage writers, остальные concrete dual attacks и интеграция scheduler/client. На основании этого пакета нельзя объявлять переключение и сохранение всего двойного оружия runtime-equivalent оригиналу.
