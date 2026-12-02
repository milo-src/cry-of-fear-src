# Original CoF UpdateClientData and the extended prediction tail — PASS164

Static original server hl.dll analysis, not a game patch or runtime test.
Source C, complete native body1001ed60..1001f015, native save descriptors,
DLL_FUNCTIONS binding and bounded original client evidence are pinned in evidence.json.
`capture.py` reads DLL bytes; `verify.py` uses a separate PE reader and checks
native instructions; `layout.py` derives **reference SDK** structures separately.

E=callback edict; V=E+80h; D=output clientdata; P=resolved player private;
W=P.m_pActiveItem(+252c). All offsets below are hexadecimal.

## 0x1001ed60 — UpdateClientData_PackBaseAndConditionalWeaponTail

Серверный callback DLL_FUNCTIONS38 переносит базовые поля игрока, physics string и CoF-расширение clientdata. Он не очищает выходную структуру, игнорирует sendweapons и часть weapon-полей пишет только при наличии активного предмета либо при специальной проверке weapon_m16. Клиентский prediction-перенос отдельно подтверждает дополнительный DWORD по смещению1dc за пределами стандартного SDK clientdata.

ABI: cdecl(E,sendweapons,D), plain RET; E=[ebp+8], D=[ebp+10]. Стековый sendweapons[ebp+c] в полном native body не читается. Нет initial memset, NULL E/D guard, alive/IsPlayer check, обработки observer target либо вызова SetupVisibility. Во время обычных полей EDI=E, затем1001eec4 перезаписывает EDI=P; ESI всегда D. Не путать private, edict и entvars offsets.

Полный список обычных копирований: D.flags28←V.flags1a8; D.health40←V.health164 (raw float bits); D.waterlevel2c←V1c4; D.watertype30←V1c8; D.weapons48←V16c; D.origin0←V8; D.velocityc←V20; D.view_ofs34←V178. Векторы копируются QWORD+DWORD, без математического пересчёта. D.viewmodel18=engine ModelIndex(stringBase+V.viewmodelbc), без проверки пустой строки; source stringBase читается через globals10223188+98.

Punch: если gameRules10222ee4==NULL или virtual+20 вернул0, D.punchangle1c←V.punchangle68; иначе туда копируется общий вектор10222f34/38/3c. Не называть его постоянным нулём: writers/инициализация в этом packet не устанавливаются. Копирование в обеих ветвях QWORD+DWORD, без сглаживания. Значение game-rules callback, а не sendweapons, определяет этот выбор.

Остальные обычные native пары D←E:44←2a4(bInDuck),4c←2a8(flTimeStepSound),50←2b0(flDuckTime),54←2ac(flSwimTime),5c←294(maxspeed),60←298(fov),64←29c(weaponanim),84←2a0(pushmsec). Destination names вычислены из SDK clientdata; source names для этих несохранённых полей сопоставлены с SDK entvars и уже обнаруженным native gap+4 после128. Числовые источники подтверждены инструкциями; это не утверждение равенства CoF entvars размеру SDK. D.waterjumptime58 получает CVTTSS2SI(V.teleport_time1b8), то есть float→signed int с усечением, не memcpy и не округление к ближайшему.

Physics info: engine[1022312c]=GetPhysicsInfoString(E); возвращённая строка побайтно копируется в D+8c включая NUL. Native сначала increment source pointer, затем store[edx+eax+8b], что эквивалентно смещению8c, не8b. Нет NULL/result/length guard, локального ограничения256 или zero-fill оставшегося хвоста. SDK physinfo имеет256bytes; фактическое соблюдение этого ограничения внешним engine отдельно. Не заменять алгоритм молчаливым truncate без признания отличия от оригинала.

После обычных полей читается E+28c (native V.pContainingEntity20c). При NULL вызывается engine PEntityOfEntOffset(0); при его NULL return с уже записанной base-частью. Иначе P=resolvedEdict.private7c; PNULL также return. Используется не E.private напрямую и не player factory. Без P не записывается никакой из последующих custom-tail DWORD. Другие поля output при этом функция не очищает.

При P!=NULL: D.vuser2[1b8/1bc/1c0]←P.pev.vuser2[274/278/27c]; D.vuser4.x1d0←P.pev.vuser4.x28c. D.vuser4.y1d4=0.0, если WNULL, иначе raw float W.m_Accuracy118. D.vuser4.z1d8←P.pev.vuser4.z294. Native descriptors связывают имена m_pActiveItem/m_Accuracy; назначение прочих vector components за пределами этих копирований не угадывается.

Затем W перечитывается. Только при W!=NULL: classname строится через W.pev.pContainingEntity→edict+80.classname→stringBase, затем побайтово сравнивается с `weapon_m16`. Нет case folding/prefix matching. Преобразование NULL edict формирует0, но затем всё равно читается[0]; это не безопасный NULL guard. При совпадении Player_FindWeaponById100e0310(P,9) возвращает объект R. Если R!=NULL, D.vuser3.x1c4 получает float bits1.0 при BYTE R+200!=0, иначе0.0. Это не обязательное чтение того же W: helper ищет по inventory и возвращает первый подходящий virtual174 result. Семантическое имя байта200 здесь не установлено. При несовпадении classname, RNULL или WNULL поле1c4 этим телом **не записывается**.

После возможного inventory callback W снова читается без нового NULL guard: D.vuser3.y1c8←W.m_flCurrentKick19c; D.vuser3.z1cc←P.pev.vuser3.z288. При первоначальном WNULL этот блок пропускается, 1c8/1cc не очищаются. Перечитывание важно: вызов поиска может иметь побочные эффекты через virtual174, нельзя заменять все reads одним ранним snapshot. Native save descriptor связывает имя m_flCurrentKick; код не умножает/не ограничивает это значение.

Общий tail при P!=NULL: D.vuser1[1ac..1b4]←P.pev.vuser1[268..270], затем DWORD D+1dc←DWORD P+c4. Для последнего поля имя и тип не установлены; не выдавать его за stamina/HP/weapon mode только по соседству. Все названные копирования raw bits, кроме явных CVTTSS2SI/float0-or1 выше. Отдельных сообщений Health/Stamina или weapon animation здесь нет.

Собственные обычные stores отсутствуют в D68..83 (m_iId/ammo/m_flNextAttack/tfstate), D88(deadflag), D18c..1ab(iuser/fuser). При корректной по длине physics string эти участки остаются предоставленными caller; нельзя автоматически обещать zero либо прошлый кадр. Аналогично условные weapon поля и custom tail при PNULL. Engine предварительная инициализация, delta schema и другие producer stages не исследованы этим callback. Локальный unbounded physics copy — отдельная оговорка, а не гарантированная сохранность любых последующих байтов при произвольной строке.

## ABI comparison and client corroboration

`layout.py` calculates SDK clientdata size **1dc** (476), physinfo offset8c/size100,
vuser1=1ac, vuser2=1b8, vuser3=1c4, vuser4=1d0. Thus the original server's store
at1dc touches four bytes beyond the SDK struct. This is native evidence of an
extra field, not permission to change original resources or assume SDK binary compatibility.

Bounded original client HUD_TxferPredictionData1004de00:

- Entry1004de00..de41 binds parameter3[ebp+10] to ESI=current clientdata and
  parameter4[ebp+14] to EDI=previous clientdata.
- Tail1004df28..dfc7 copies each DWORD from previous to current at
  1ac,1b0,1b4,1b8,1bc,1c0,1c4,1c8,1cc,1d0,1d4,1d8,**1dc**.
- At1004dfbe EDI is then changed to weapon-data output, but the already loaded
  extra DWORD is stored through still-current ESI at1004dfc1, before ESI changes.

This corroborates space for at least **1e0 bytes** in the CoF-side clientdata
objects used by these routines. It does **not** prove that1e0 is the complete
engine allocation size, how the extra field is serialized, or what it means.
The saved client C was previously reviewed; these bounded blocks add no new
client REVIEW or saved-C count. Full earlier prediction semantics remain in
analysis/movement/client.md.

## Reconstruction ledger

| Condition | Writes beyond ordinary base fields |
|---|---|
| No containing edict after fallback, or no private P | None |
| P valid, W absent | vuser1, vuser2, vuser4.x/z, vuser4.y=0, extra1dc; leaves vuser3 |
| P and W valid, non-m16 or lookup9 fails | Same plus vuser3.y/z and accuracy; leaves vuser3.x |
| P and W valid, exact m16 and lookup9 succeeds | Also vuser3.x=float(bool(R+200)) |

Table assumes ordinary nonaliasing pointers and stable valid objects across external
callbacks; the body itself does not enforce those assumptions. Preserve actual
read/call/write order when reconstructing, not just this convenient finite-state summary.

Resolved: complete local server body, ignored argument, ordinary/custom mapping,
conditional untouched fields, physics copy, SDK mismatch and client preservation.
Open: P+c4 meaning/all writers; byte weapon200 identity; engine clientdata allocation,
zeroing, delta schema/transport; physics string production bounds; global punch-vector
writers; semantic consumers of CoF vuser components. No full-game completeness claim.
