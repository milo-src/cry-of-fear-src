# Observer: поиск цели, режимы и inset — PASS213

Продолжение [button mask](../client-view-control/contract.md). Оригинальный client.dll SHA256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`. Три новых C: два полных и один неполный provider C с сохранённым предупреждением о потерянной jump table. Для последнего отдельно восстановлены все шесть native ветвей, table bytes и общий tail. REA/Ghidra12.1.4 source evidence не редактируется. Три support body сохранены только в native и не засчитаны новыми C. Target не запускался; это статические контракты, не runtime parity.

Offsets и адреса hex. S — объект observer, переданный в ECX; mode105593b8/target105593bc/secondary105593c0 — кеши iuser1/2/3 из предыдущего пакета. S+f10 указывает на spec_pip, S+f0c на spec_autodirector. Имена mode1..6 не заменяют проверки по значениям.

## 0x10076860 — Observer_FindNextTarget

Полный thiscall(S,byte reverse) с RET4: при IsSpectateOnly0 форматирует `follownext %i` с zero-extended младшим byte аргумента в32-byte stack buffer и вызывает pfnServerCmd[101b2654]. Прямых изменений target/camera в этой ветке нет. Аргумент не нормализуется к0/1; например byte2 посылает `follownext 2`.

При IsSpectateOnly!=0 сохраняет старый target, сразу global target=0; start=(oldTarget!=0 ? oldTarget :1). Step=2*(zeroExtend(byte)^1)−1, то есть для0 → +1, для1 → −1. Вызывает100a8f80(this=UI root101b2600) до поиска. Затем до первого теста прибавляет step; signed candidate>64 →1, candidate<1 →64. GetEntityByIndex(candidate), затем10076e40(S,entity) проверяет AL. Успех записывает candidate в global target. Неуспех продолжает, пока candidate!=start; старый target проверяется последним, старт1 при отсутствии target первым кандидатом даёт2 для forward и64 для reverse.

Для обычного start1..64 и reverse0/1 перебирается максимум64 кандидата, включая исходный. Нельзя обещать такой bound для произвольных входов: raw byte допускает другие нечётные steps, старый ненулевой index не clamp-ится, wrap выполняется присвоением1/64, а не modulo64. При недостижимом start и отсутствии valid target loop способен не завершиться. Функция использует постоянное64, не GetMaxClients.

Полный native-only predicate10076e40..10076e82 отвергает NULL entity, entity.player(+4)==0, WORD curstate.solid(+2ea)==0, pointer==свежий GetLocalPlayer(), и нулевой DWORD[10556cb0+20*entity.index]. Остальное → AL1. Это не health/deadflag/observer-team/LOS predicate; нет bounds check entity.index и serial validation. Верхние bits EAX не нормализованы, caller читает AL. Offset solid подтверждён x86 cl_entity/entity_state layout.

Полный native-only100a8f80..100a8fbf вызывает pfnGetPlayerInfo(index,10556cb0+20*index). Native loop обрабатывает **indices1..63**, а выбор цели допускает64. Он начинается с ESI=10556cca (record1+6), после каждого call увеличивает ESI на20 и сравнивает со105571b6 (record64+6), signed JL. Поэтому slot64 в этом refresh не обновляется. При byte[record+6]!=0 пишет текущий index в [[UI+13e0]+26850]. Нет предварительного обнуления всех records или NULL guards у UI/child. Имена остальных полей record и поведение API при отсутствующем игроке отдельно; slot64 не объявлен обязательно пустым либо всегда неправильным.

Если цикл завершился без predicate success, native заново читает global target, а не обязательно использует свой прежний0. При полученном target0 печатает `No observer targets.\n`, копирует S+f18/f1c/f20 в camera cache10559540/44/48 и S+f24/f28/f2c в1055954c/50/54. При target!=0 берёт render origin/angles b48..b5c последнего сохранённого entity pointer, без нового lookup/validity test. В штатном success это выбранный entity; вмешательство внешнего callback не устраняется дополнительной проверкой. Оба пути устанавливают1055b5d4=1. Cookie checks на обеих ветках возврата не означают rollback либо проверку camera state.

## 0x10077540 — Observer_SetModesAndCrosshair

Полный native thiscall(S,requestedMode,requestedInset), RET8. Provider C неполон: procedure_info покрывает только10077540..10077603 и100777b4..100777d5 (end exclusive), теряя среднюю часть. Пакет сохраняет полный native10077540..100777d5 и raw table100777d8 из шести DWORD. Индекс unsigned(mode−1), range<=5; targets: 1→10077603,2→10077612,3→10077621,4→1007766d,5→10077743,6→1007774f. Это реальный indirect JMP, не вызов неизвестной функции, как предлагает fallback C.

Mode−1 заменяется текущим global mode. Inset−1 заменяется CVTTSS2SI(spec_pip.value); затем **до проверки mode, равенства и IsSpectateOnly** пишет spec_pip.value=float32(int inset). Поэтому даже invalid mode, unchanged mode и обычный non-spectate клиент могут изменить inset. Нет range clamp, engine Cvar_Set или сохранения cvar.string. Mode вне1..6 печатает `Invalid spectator mode.\n` и возвращается. Mode==current либо IsSpectateOnly()==0 возвращается после cvar write; server command для применения mode в этом теле отсутствует.

Только при другом допустимом mode и IsSpectateOnly!=0: если target0 и requestedMode!=3, пробует сохранённый S+1274 через GetEntityByIndex и10076e40. Успех копирует S+1274→target и S+1278→secondary; отказ вызывает FindNextTarget(S,0) и перечитывает target. Ненулевой существующий target не проверяется заново. Requested mode3 при target0 пропускает выбор, но продолжает переключение.

Case1 и2: записывают соответствующий global mode и идут прямо на сброс crosshair. Case3: mode=3; при target!=0 вызывает100b24a0(target,&105595d8,&10559540,&1055954c), затем при BYTE1018d27c==0 SetViewAngles(&1055954c), всегда1055b5d4=1. После этого общий тест вновь читает global mode. При target0 case3 сразу идёт на включение crosshair, без100b24a0/SetViewAngles/latch write. Case4: mode=4 и сразу включает crosshair.

Case5 и6: устанавливают mode5/6; копируют S+5c8→S+ef0, 8 bytes S+5bc..5c3→S+ef4..efb, S+5c4→S+efc. Назначение этих полей не выдумывается. Общий тест после cases3/5/6 повторно читает global mode:3 или4 → включение crosshair, остальные → сброс. В обычном пути без побочных записей callbacks это даёт crosshair для3/4 и отсутствие для1/2/5/6.

Включение: S+1254=24,+1258=48,+125c=0,+1260=24; pfnSetCrosshair[101b263c](sprite=S+1250, rect по значению из16 bytes,255,255,255). Сброс: тот же rect в объекте заполняется нулями; SetCrosshair(sprite0,rect0,0,0,0). Native стек передаёт32 bytes — sprite4+rect16+RGB12. Это не установка sprites texture или прямой Draw call.

После SetCrosshair форматирует `#Spec_Mode%d` с заново прочитанным global mode в128-byte stack buffer. Передаёт строку10091830; native-only wrapper вызывает100918b0(input,static10556448,1024), возвращает этот static buffer. Внутренние lookup/localization semantics100918b0 здесь не закрыты. Затем sprintf-wrapper1000c900 пишет `%c%s` с control-byte4 и returned string обратно в stack buffer; вычисляет strlen и вызывает100919d0(this=1018f19c,args(0,strlen+1,buffer)). Body100919d0 и предел результирующей строки остаются зависимостями; native sprintf здесь не получает размер128. Все эти эффекты выполняются лишь на ветви реального local mode switch, а не при unchanged/invalid/non-spectate возврате.

## 0x10077b40 — Observer_NextInsetMode

Полный thiscall(S,byte allowOff), возвращает EAX и снимает4 bytes. Вычисляет signed32 next=CVTTSS2SI(spec_pip.value)+1, затем сравнивает global mode с5 signed. Сам не меняет ни cvar, ни mode; применение результата делает caller.

При mode<5: если next>4, возвращает0 при allowOff!=0, иначе3; если next==1 возвращает3; иначе next без изменений. Обычный цикл с allowOff1:0→3→4→0, а с allowOff0:0→3→4→3. Значения1→2 и2→3 также допустимы. При mode>=5: next>2 →0 при allowOff!=0, иначе1; иначе next. Обычные циклы0→1→2→0 либо1→2→1. Сравнения не unsigned; отрицательные/нештатные cvar values не clamp-ятся, float конвертируется с truncation, integer INC имеет32-bit wrap. Нельзя заменять код на modulo с фиксированным положительным диапазоном.

# Что закрыто и что дальше

Связаны button mask → FindNextTarget / SetModes / NextInset, включая server/local развилку, target validity, refresh1..63 против поиска1..64, все шесть потерянных case blocks, crosshair и текстовый tail. Три новых C расширяют корпус; прежние5132 pending не объявляются разобранными за счёт добавления отсутствовавших файлов.

Открыты: server `follownext` receiver, producers/reset cached target1274/1278 и fallback vectorsf18/f24, producers map/cache fields5bc..5c8, полный camera helper100b24a0, text helpers100918b0/100919d0, UI child/info lifetime и engine behaviour, pending functions остального корпуса. Native-only support можно отдельно сохранить как C, но его отсутствие не скрывается. Полная original-game reconstruction/runtime parity ещё не достигнута.

Replay: `python analysis/client-observer-modes/capture.py`, затем `write_notes.py`, `verify.py`. Проверяются шесть REA records, исходные C, provider gap, bytes table, native branches/calls/API offsets и сохранность бинарника; игра не запускается.
