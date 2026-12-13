# PASS285 B — CRifle zoom chain and idle

Полностью прочитаны четыре canonical C и все native инструкции оригинального hl.dll: **4 тела /1 251 байт /290 инструкций**. SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Анализ использует исходный PE только как данные; DLL и игра не выполнялись.

W=this, WV=[W+4], P=[W+160], V=[P+4], G=[10223188], S=[G+98]. Смещения hexadecimal. Native own descriptor1021b680 и inherited Item descriptor1021b2c8 связывают W106 с `m_bRaised`, type12/count1; эти тела используют только BYTE. Общий serializer type12 имеет ширину4, а не1. Стандартные iron slots12c/130 CRifle наследует; рассматриваемый Zoom/PostZoom — собственная цепочка. Actual CRifle vptr101b7470: slot1ac→100682a0,1c4→10068490. PostZoom и Zoom подтверждены exported member names (ordinals226/371) в root identity.

**Не путать поле с обычным fov:** native descriptor1021b0d0/name101e5484/type7/offset274 говорит `vuser2`, значит writes30/85/90 идут в **V.vuser2.x**, не в entvars.fov. Descriptor1021ac00/name101e51c0/type16/offsetbc — `viewmodel`. W16c здесь остаётся числовым override string_t: ноль означает использовать default literal−S, любой ненулевой DWORD записывается напрямую. Связь P3bc с hold-breath подтверждена прежним частичным Frame-разбором и фактическим сообщением ниже; native имя поля не выдумывается.

Нативные bounded registration slices доказывают dynamic globals: `102265cc=CameraZoom` (variable size−1; 100e65e0..100e65fe), `10226668=IronSights` (−1;100e6843..100e685c), `102266c4=HoldBreath` (size1;100e69e5..100e6a03). Каждый показанный global получает EAX своего RegUserMsg10223074 **после staging аргументов следующей регистрации**. Это адреса хранилищ ID, не фиксированные сетевые номера. Initializer100b4aa0 и eiface.h закрепляют base10222f48, engine cells MessageBegin10223000, End10223004, WriteByte10223008, WriteCoord1022301c, GetModelPtr10223070. Здесь описаны точные аргументы отправителя, а не доказанная полная клиентская интерполяция/отрисовка.

## 0x10066f60 — CRifle_PostZoom

Завершает переход к оптическому прицелу либо возвращает обычную viewmodel. Входной raised BYTE выбирает ветку один раз; сообщения, смена модели и Fade имеют различный порядок для включения и выключения.

Полный диапазон `[10066f60,10067153)`,499 байт. Thiscall ECX=W, no stack args, обычный RET; EBP/ESI сохранены. Сначала сравнить BYTE W106, загрузить current P/V и заранее PUSH edict+origin0, затем ветвиться по сохранённым flags. У обоих MessageBegin **четыре DWORD** `(mode,id,origin,recipient)`, несмотря на пропавшие аргументы в Ghidra C.

При raised!=0 последовательность:

1. CameraZoom: MessageBegin(1,dynamicID,0,saved initial V.edict), WriteCoord(float666/raw44268000), WriteByte1, WriteByte1, End.
2. После первого End fresh P/V.edict: IronSights MessageBegin(1,dynamicID,0,edict), WriteCoord0 три раза, WriteByte30, WriteByte1, End.
3. После второго End fresh P/V: `V274=30.0f`. Fresh G/S формирует modulo32 `"models/weapons/rifle/v_rifle_scope.mdl"@101b7768−S`; ещё fresh P/V получает `Vbc=that string_t`. Между этими прямыми чтениями нет внешнего вызова.
4. Fade10119c00 `(fresh P,&local black,0.2f,0,255,0)`,six-DWORD cdecl,cleanup18h. Все RGB DWORD локального вектора равны0. Model и vuser2.x записаны **до Fade**. Поздние изменения callback не откатываются. Полный EAX Fade остаётся наружу.

Нативный stack reuse существенен: после первого Begin ADD ESP,0c удаляет три из четырёх аргументов, оставшийся recipient slot переиспользуется под Coord666; последующие BYTE arguments остаются на стеке до следующего Begin. ADD ESP,18 после второго Begin вместе удаляет его четыре аргумента и два byte-slot предыдущего сообщения, оставляя один slot для трёх переиспользований координаты0. Финальные three slots очищаются ADD ESP,0c до второго End. Нельзя приписывать эти лишние слова аргументам End или уменьшать исходный Begin ABI.

При raised==0 первое CameraZoom вообще отсутствует. Сразу IronSights `(1,dynamicID,0,saved initial edict)` и payload Coord0×3,Byte30,Byte0,End; аналогичное переиспользование Begin recipient slot под coords. Затем black Fade(.2,0,255,0) на fresh P. **После Fade** читается свежий W16c. Если0, свежий G/S вычисляет default `"models/weapons/rifle/v_rifle.mdl"@101b76c8−S`; если ненулевой, используется этот DWORD без преобразования. Fresh P/V получает viewmodel; EAX на выходе — этот V pointer. Эта ветка не записывает V274, не отправляет CameraZoom, не отменяет Think и не меняет raised.

Подмена W106 в engine callback не меняет уже выбранную ветвь PostZoom. Receiver каждого следующего сообщения/Fade может измениться из-за перечитывания owner; model override и строковая база специально берутся после exit Fade. Нулевые/недействительные P/V не проверяются; исключения engine не приводят к rollback.

## 0x100682a0 — CRifle_SecondaryAttack_ToggleZoom

Запускает отложенный вход в прицел либо выполняет выход с восстановлением модели, отпусканием дыхания и выключением CameraZoom. Это не общий iron-toggle: здесь нет проверки кнопки, cvar ironsights_toggle, ammo или reload-байтов.

Полный диапазон `[100682a0,1006848b)`,491 байт. Thiscall, no args/plain RET; EBP/ESI сохраняются. Один snapshot float now проверяет W1cc/1d0/1d4 через COMISS(deadline,now)/JA. Только ordered future блокирует; равенство и masked NaN проходят. Далее DWORD W128==0 и W140==0. W1d8 не gate. На отказе EAX остаётся исходным G pointer, флаги/таймеры не пишутся.

BYTE W106==0: загрузить current vptr, stage args(7,1,0), записать raised=1 **до** virtual198. У animation три DWORD/RET0c; Ghidra пропускает два аргумента. После callback fresh vptr virtual8(0.1f/raw3dcccccd),RET4. Лишь **после scheduler** W78=10068520 Zoom. Затем black Fade10119c00(fresh P,&black,.1f,1.0f,255,5). Изменение W78 внутри scheduler перезаписывается; изменение внутри позднего Fade сохраняется. Сам Toggle enter не отправляет CameraZoom, не меняет viewmodel/V274, не проверяет повторно raised после animation/scheduler.

BYTE W106!=0: записать raised=0 до virtual198(8,1,0), затем **непосредственный native CALL PostZoom10066f60(this)**. PostZoom снова сам читает raised: если animation callback вернул его в ненулевое состояние, внутренняя ветка будет raised, хотя внешний Toggle продолжит exit-путь. Не заменять этот вызов встроенной безусловной unzoom-последовательностью.

После PostZoom fresh P→BYTE P3bc. При ненулевом значении очищается ровно BYTE до сообщения; fresh P/V.edict отправляется HoldBreath: MessageBegin(MSG_ONE_UNRELIABLE8,dynamicID,0,edict),WriteByte0,combined cleanup14h,End. Затем fresh P/V.edict передаётся `100fc9f0(edict,2,"player/vocal/breathing/release_breath.wav"@101b7714,1.0f,0.8f,0,100)`,seven-DWORD cdecl. После sound owner снова перечитывается. При нулевом P3bc сообщение/звук пропускаются и сохранённый P из breath check используется сразу.

На обоих exit подпутях CameraZoom MessageBegin(1,dynamicID,0,current V.edict),WriteCoord666,WriteByte0,WriteByte0,End. Здесь также ADD ESP,0c после Begin оставляет slot для Coord, затем three-slot cleanup0c перед End. После End fresh P/V получает `V274=90.0f`. Exit не очищает W78 сам по себе и не проверяет helper returns; никакой rollback нет.

Общий successful финал после Fade/exit callbacks: fresh G.time переводится float→double, добавляется exact native double0.25@101a1e18, результат CVTPD2PS→float, SHUFPS broadcast и MOVUPS16 записывают сразу четыре сроки W1cc,W1d0,W1d4,W1d8. Это один результат одного fresh чтения времени; NaN/Inf не фильтруются. EAX=current G. Если engine callback изменяет время/owner/messageID, последующие native rereads сохраняют это поведение.

## 0x10068490 — CRifle_WeaponIdle

Безусловно получает глобальное направление в локальный буфер и, когда разрешают idle-срок и состояния, запускает последовательность0 с новым сроком по фактической анимации модели. Raised и обычный iron BYTE на выбор последовательности не влияют.

Полный диапазон `[10068490,10068520)`,144 байта. Thiscall/no args/plain RET. Первым идёт known100dfea0(P,&localVec,0x3db27eb6),RET8. Полный ранее проверенный helper только копирует G.v_forward и не использует receiver/delta; это не autoaim/trace, локальный vector здесь дальше не читается. После него fresh G/time: W1d8 через JA (future отклоняется, equality/unordered NaN разрешены), DWORD W128/W140 должны быть0. Отсутствуют primary/secondary/tertiary, reload, raised/iron gates.

Fresh vptr virtual198(0,1,0). После animation fresh P/V.weaponanim21c DWORD staged на стеке; fresh WV.edict передаётся GetModelPtr10223070 как **единственный** аргумент. ADD ESP,4 удаляет только edict; затем PUSH model и duration1000f390(model,staged actualsequence),cdecl cleanup8. Изменение sequence внутри GetModelPtr не меняет сохранённый argument. Не подставлять запрошенный0 вместо actual sequence.

Known duration returns float32 через ST0, включая0/negative/NaN/Inf по своему контракту. Fresh G после duration, x87 FADD DWORD[now], FSTP float32→W1d8. Другие deadlines не меняются. Full EAX — свежий G pointer на всех нормальных путях после проверки; это не bool. Наличие slot1c4 не доказывает runtime reachability Idle через всякий общий dispatcher.

## 0x10068520 — CRifle_Zoom

Промежуточный отложенный callback отправляет первую ступень CameraZoom, ставит vuser2.x=85 и планирует PostZoom. Raised, таймеры и состояние движения здесь повторно не проверяются.

Полный диапазон `[10068520,10068595)`,117 байт. Thiscall/no args/plain RET, ESI сохраняется. MessageBegin(1,[102265cc],0,current V.edict),WriteCoord400/raw43c80000,Byte1,Byte1,End. ADD ESP,0c после Begin сохраняет slot дляCoord400; after End свежий P уже загружается до ADD ESP,8, удаляющего два byte-slots. Оставшийся coord slot переиспользуется под scheduler аргумент0.15f/raw3e19999a, а fresh P/V получает `V274=85.0f` **до** вызова.

Fresh W vptr virtual8(.15),RET4; **после** этого W78=10066f60 PostZoom. Поэтому изменение Think внутри scheduler теряется; изменение owner после write85 не переносит запись на нового игрока. Full EAX scheduler возвращается без модификации. Никаких собственных записей attack deadlines, viewmodel, raised и HoldBreath нет. Native callbacks задают цепочку Toggle enter→schedule .1 + Zoom pointer→Zoom schedule .15 + PostZoom pointer, но фактическое исполнение scheduler/задержки не проверялось runtime.

## Evidence, coverage and open support

`author_capture_b.py` делает независимое PE mapping, bounded objdump и полную сверку bytes/continuations, canonical C SHA, exact instruction checkpoints, raw strings/descriptors/slots/registration slices. Fixtures `fixtures_b.py` интерпретируют actual decoded primary instructions, включая настоящий nested CALL PostZoom из Toggle. Результат **1 925 cases /48 249 steps /290 из290 инструкций**. Явные external mocks, отдельные ожидаемые события/поля и полная проверка return cleanup; подробности в `fixtures_b.md`.

Existing REVIEW Frame10066540 **покрывает только hold-breath subset и сам это оговаривает**. Поэтому прежняя пометка REVIEW не означает полный разбор большого Frame; его оставшаяся zoom/reload/motion логика остаётся открытой задачей. Existing Primary10067260,Reload100678b0,Factory10065db0,Save1011f3e0/Restore1011eba0 — support-only, без нового credit. Полная client CameraZoom/IronSights обработка, engine wire encoding, реальная смена viewmodel и visual parity здесь не заявлены. Все четыре собственных тела прочитаны полностью; успешный instruction fixture не равен восстановлению компилируемых исходников. Процент исходников остаётся неизвестным.
