# Двойное оружие: Spawn, Deploy, патроны и исходные настройки

Pass131. Четыре новых REVIEW по полным C/native телам. Только статический анализ оригинального server hl.dll, SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Игра и ресурсы не менялись. Vtable101ad704 связывает Spawn+2c→10035d60, Precache+30→10034460, Deploy+144→10031020; это дополняет frame/attack contracts server-dual-frame, server-dual-item-frame и server-dual-vp70.

W — CDualWeapon; WV=[W+4]; P=[W+160]; G=*10223188; R — global102118c0. Адреса и offsets hex. R.e4=weapon ID, R.ec=empty sound deadline, R.f0=idle deadline, R.fc=другой deadline, R110=state, R114=state, R118=deferred code, R11c=deferred deadline, R120/124=idle durations, R12c/130=idle sequences. Имена последних полей привязаны к уже разобранному right frame, не выведены только из значения offset.

## 0x10035d60 — CDualWeapon_SpawnFromEntvarsWeaponIds

Создаёт невидимый контейнер двойного оружия и копирует два ID из entvars в поля, используемые маршрутами атак.

ABI ECX=W, без stack args. WV.classname0=literal weapon_dualweapon минус G.stringBase98; без AllocString. Затем W.virtual30() (concrete Precache10034460), engine SetModel10222f50(WV.edict,models/null.mdl). После callbacks записывает W168=15, BYTE W107=1, BYTE W13c=1, W10c=literal models/null.mdl минус fresh stringBase; DWORD W1f8=0. Два byte stores не превращаются в DWORD resets соседних полей.

После SetModel/Precache читает свежий WV: DWORD WV.iuser1(+248)→W204; DWORD WV.iuser2(+24c)→W200. Нет validation ID, clamp, сортировки или чтения player P1e70/P1e74. Primary route читает W204, Secondary W200; сами маршруты не определяют эти IDs. Полные upstream producers entvars iuser1/iuser2, alias/bulk/save writers остаются отдельной очередью. W160/owner и ammo/damage/right state этот body не назначает.

Эпилог восстанавливает ESI и tail-jumps1011d150(W), а не обычный вызов с дополнительным return. Общий FallInit по прежнему контракту назначает movetype6/solid2, нулевые bounds, Use/условный Touch, FallThink и virtual8(0.1). Это world-item initialization; сама Spawn не вызывает Deploy и не показывает viewmodels. Generic lifecycle side effects не заменены предположением, что models/null.mdl означает отсутствие collision/pickup.

## 0x10034460 — CDualWeapon_PrecacheShellModel

Получает индекс models/shell.mdl через общий precache wrapper и сохраняет его для будущих shell effects.

ABI ECX=W, без stack args, plain RET. PUSH literal101ab528 models/shell.mdl →cdecl10116990→ADD ESP4→DWORD W21c=EAX. Store выполняется и для результата0; собственной проверки success, retry, fallback model или отдельного precache звуков нет. Поле W21c затем используется VP70Shoot при отправке TE_MODEL.

Вспомогательный10116990 закреплён native: NULL/empty name→AlertMessage(1,warning) и0; leading '*'→0; иначе engine LoadFileForMe102230c4(name,NULL). При NULL buffer→0, иначе FreeFile102230c8(buffer), PrecacheModel10222f48(name), вернуть его EAX. Engine names сопоставлены с закреплённым eiface.h; фактическое существование/индекс модели в текущей игре не проверялось. Wrapper здесь support, отдельная прежняя карточка не пересчитана как новая.

## 0x100358c0 — CDualWeapon_LoadInventoryClipsAndSendDualAmmo

Обновляет два ammo counter игрока из inventory weapons или sentinel -1, затем отправляет DualAmmo с двумя DWORD.

ABI ECX=W, stack args нет; в конце tail jump engine MessageEnd, не C switch. Сначала W204→P5dc, потом заново прочитанный W200→P5e0. Для каждого ID1,2,5,6,10,12,13,16 соответствующий counter=-1 (ffffffff). Для3,7,14,19,21 полный поиск inventory; для прочих ID, включая0/вне1..21, counter сохраняется прежним. Первая таблица10035cc4 имеет21 direct target, вторая10035d18+remap10035d30 объединяет7/21, но итоговый набор правил одинаков. ID5/14 присутствуют в ammo initialization, хотя primary/secondary route не обязаны иметь для них attack case.

Каждый поиск обходит шесть голов P2514..2528 в возрастающем порядке, затем item.next164. Для каждого item вызывает virtual174(). Если result!=NULL и result168==fresh W204/W200, копирует result1e4 в свежий P5dc/P5e0. Не прекращает поиск после совпадения: при дубликатах побеждает последнее дошедшее совпадение, не первое как у100e0310. Next читается из первоначального item после callback, не из returned weapon. Owner/ID перечитываются, поэтому mutation callbacks могут менять матч в середине прохода. При отсутствии совпадения начальный counter не сбрасывается, сохраняя потенциально старое значение. Нет NULL owner guard, cycle detection, длины цепи, clamp количества патронов или проверки freed item.

После обеих ветвей всегда MessageBegin(dest1,idglobal10226624 DualAmmo,origin0,current P.edict), WriteLong(fresh P5dc), WriteLong(fresh P5e0), tail MessageEnd10223004. Payload8 bytes, full signed/raw32 values, включая -1; registry у DualAmmo size=-1, не предположенный fixed8. Owner и значения читаются после промежуточных callbacks, не атомарный snapshot. Никакого changed-only cache или подавления при неизменных counters. Эта функция читает clip из inventory, а уже разобранная10036540 пишет оба counter ОБРАТНО во все matching clips; эти направления нельзя перепутать.

## 0x10031020 — CDualWeapon_DeployAndConfigureHands

Настраивает обе модели, исходный урон и ammo, запускает правую draw animation, восстанавливает активную flare и вызывает общий Deploy для основной модели.

ABI ECX=W, stack args нет, plain RET на всех обычных путях. EAX после конечного1011c1a0 не затирается: возвращается его full0/1 result, несмотря на void в Ghidra. До этого могут выполниться многочисленные stores/messages, которые при отказе общего Deploy не откатываются. Собственных owner/alive/ID/deadline guards на общем входе нет.

Сначала сравнивает W1e4 с -666 (fffffd66), DWORD W1f8=0; если sentinel совпал, W1e4=0. Затем W140=DWORD(old W140==666), то есть нормализует только exact29ah в1, все остальные значения в0. Два отдельных CVTTSS2SI читают float global10226850 и записывают signed integer W210 и W218. Native skill refresh100afd14 PUSH sk_cof_glock→100fc6c0→FSTP10226850 подтверждён: это начальный Glock skill damage для ОБОИХ полей, не выбор таблицы по ID и не sk_cof_vp70. Fractional значения trunc к нулю; masked NaN/overflow даёт INT_MIN. Runtime cvar и дальнейшие writers полей не выводятся из этого initial store.

10031f00(W,W204,1) возвращает model path; вычесть current stringBase,10038f40(R,current P,offset) устанавливает правую модель/DualWield. Затем100358c0(W) обновляет ammo и посылает DualAmmo. ПОСЛЕ этих callbacks global R110=0; загрузить W204, W128=0, сохранить загруженный ID→R.e4. Перед switch W204 читается снова. Нельзя переместить state reset перед model/ammo messages; нет own reset R118/R11c/W78, поэтому Deploy не является полной отменой отложенных действий.

Правый switch ID1..21 (table1003174c/remap10031774) записывает только перечисленные поля; знак «—» означает сохранение старого значения. Duration constants являются указанными float32 immediate; deadline d добавляется как double к свежему float now и сужается в float. В соответствующей ветке сначала10038f10(R,P,draw), затем R.fc, затем R.f0; G pointer для пары один, time загружается дважды. Не вызывается model-duration lookup для правой руки.

| W204 | R12c | R130 | R120 | R124 | draw sequence | d для R.fc/R.f0 |
|---|---:|---:|---:|---:|---|---:|
|1|0|—|1|—|1|1|
|2|0|5|6.66 (40d51eb8)|—|P1e98=0→2; =1→7|0.5|
|3,7|0|1|5|5|P5dc!=0→6, иначе7|1|
|6|5|—|5.1 (40a33333)|—|6|1|
|10|2|—|5|—|0|1|
|12|0|—|1.2 (3f99999a)|—|1|0.7|
|13|2|5|3|3|0|0.83|
|16|15|—|15|—|16|1|
|19,21|0|0|5|5|1|1|

Для ID2 дополнительно signed R114>1→0, иначе сохраняется (включая отрицательное); native store выполняется всегда. Телефон проверяет P1e98==0, делает animation/timers, затем заново получает P и проверяет==1 отдельным IF. При callback mutation обе анимации могут произойти в одном Deploy; при других state values нет animation/deadline update, хотя idle fields уже записаны. Для3/7 ammo проверяется на nonzero, не >0. Остальные IDs/out-of-range обходят right animation/config table без изменения idle fields/deadlines, но предшествующие model/ammo/state operations уже сделаны.

После правой настройки повторный10031f00(W,W204,1) и вычитание fresh G.stringBase→W208. Это новое разрешение path после animation callbacks, а не сохранённый результат первой установки R128; они могут различаться. Далее snapshot W200 выбирает main draw sequence:2→P1e98 0:2,1:7,прочие:6;3/7→P5e0!=0 ?6:7;10→0;12/19/21→1;16→16; остальные→6. ID13 имеет отдельную flare ветку. Table1003178c/remap100317ac начинается с ID2 и bounds20 entries. Во всех обычных ветвях10031f00(W,selected ID,0), затем1011c1a0(W,viewModel,models/null.mdl,sequence,onehanded,0,0). Последний helper получает шесть stack DWORD, RET18h.

Для W200==13 вызывается100e0310(P,13). Нет flare либо flare.pev.iuser1!=1 →main sequence0. При активной flare sequence1; если current P==NULL, эффекты пропускаются, но путь всё равно идёт к main Deploy. Для nonNULL P последовательно отправляются четыре Particle(dest1,global10226490,origin0,current P.edict): SHORT IndexOfEdict(WV.edict), STRING effect, BYTE1, STRING model, SHORT attachment. Effects/attachments: aurora/signal.aur/0, aurora/blacksmoke.aur/0, aurora/flare_sparks.aur/0, aurora/flare_glow.aur/2. Model для КАЖДОГО пакета заново проверяет найденный flare16c: nonzero→fresh G.stringBase+offset, иначе models/weapons/flare/v_flare.mdl. Это не W16c и не один cached string для всей серии. P/WV также перечитываются; найденный flare pointer остаётся сохранённым, lifetime guards после callbacks нет.

После четырёх packets100fc9f0(current P.edict,channel1,weapons/flare/flare_burn.wav,volume0.3f,attenuation0.8f,flags0,pitch100). Затем найденный flare1fc=f32(double(now)+6.9), current P5d0 |=10h только если bit ещё не стоит. Здесь не изменяются flare.pev.iuser1, flare expiry/skin и не проверяется истечение срока; runtime flare frame имеет отдельный контракт. Даже повторный Deploy активной flare отправляет все четыре effects и sound заново. Main sequence1 сохраняется и при P==NULL, однако последующее разрешение модели/общий Deploy не гарантирует безопасный NULL путь.

Общий1011c1a0 может отказать после virtual140/owner проверки; prior effects остаются. При успехе он обслуживает custom textures, WpnDeploy/WpnInfo, sleeve sound, модели/extension, virtual198 и model-duration deadlines. W16c override внутри helper может заменить уже разрешённый viewModel. Поэтому правые фиксированные deadlines из таблицы и main model-duration timers не одно и то же; нельзя приписывать всем Deploy фиксированную задержку0.5. Этот body не сбрасывает R118/W78 и не очищает W1f0 самостоятельно; полный контракт shared helper закреплён в server-glock-deploy.

## Оставшиеся связи

Закрыты локальные Spawn/Precache/Deploy и загрузка ammo; установлены WV.iuser1/iuser2→W204/W200, Glock skill→W210/W218, W204→R.e4 и right idle fields. Далее upstream producers iuser1/iuser2, остальные writers damage/IDs, right Save/Restore/lifecycle, Holster/cancellation и прочие concrete dual attacks. Generic serializer, engine/model/client rendering и фактическая multiplayer достижимость остаются отдельными задачами. В текущем WORKBOARD снята неопределённость именно этих локальных producers, исторические snapshots не переписываются.
