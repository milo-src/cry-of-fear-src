# PASS293 B — CStranger event, death, Think and TakeDamage

Original-only static reconstruction contract. No original DLL execution or game/source implementation. Four complete canonical C bodies and full original native ranges were read independently; neighboring Spitter/Slowerstuck contracts served only as comparison guides. Their behavior was not assumed. Native control flow and ABI override provider void declarations and terminal-call wording.

## Evidence and scope

Original: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Shared native VM is immutable, SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`; this packet subclasses it and embeds its own call/oracle adapter, without importing prior mutable author packets.

| Entry | End exclusive | Bytes | Instructions | ABI |
|---|---|---:|---:|---|
| 10076060 | 100760c9 | 105 | 30 | thiscall(event*), RET4 or tail JMP |
| 10076140 | 100762a2 | 354 | 97 | thiscall(attacker*,policy), RET8 |
| 100762b0 | 10076310 | 96 | 29 | thiscall(), tail JMP |
| 100764f0 | 100766db | 491 | 118 | thiscall(inflictor*,attacker*,float,bits), RET16 |
| Total | Four saved C bodies | 1046 | 274 | |

`native.json` retains complete original range bytes/source hashes/instructions. `b_support_capture.py` reads PE sections and emits raw constants, strings, short helpers and seven CStranger vtable slot pins. Its fixed prior-review file contains15 dependency REVIEW blocks copied from the pre-PASS293 snapshot (4438 entries), not from a mutable live catalogue. All15 source dependencies and five VM/SDK files have SHA256 pins. `c_support.json` supplies independently owned RTTI/class/inherited field identity; no additional C review credit is claimed for dependencies.

M=this, V=pev, G=*10223188, S=G.stringbase98. Offsets below are hexadecimal. Relevant actual vptr101bac60:64→764f0,6c→76140,11c→76060,134→762b0; inheritedbc→10013550,238→10014050,144→100876d0. Numeric fields remain numeric when there is no proven name/consumer.

## 10076060 — CStranger_HandleAnimEvent_RenderOrRemove

Обрабатывает события видимости и удаления; остальные передаёт базовому обработчику.

Thiscall(event*), RET4; полное тело 105 байт / 30 инструкций. Читает DWORD event+0 один раз. Точные ID5/6/7 выделяются вычитаниями 5,1,1; сравнивается полный DWORD, не младший байт. Event/options NULL не проверяются. EBP сохраняется; объявление void в C не доказывает отдельный статус возврата.

ID5: свежий pev=[this+4], DWORD pev+14c=5; затем повторно читает pev и пишет DWORD +150=0. ID6: аналогично +14c=0 и +150=437f0000 (float32 255). Это rendermode/renderamt по ENTVARS/SDK. Не меняет solid, takedamage, health, flags, model, Think или материал. Нет callbacks между двумя записями; повторные загрузки не являются обещанием потокобезопасности.

ID7 передаёт this одним stack DWORD в cdecl10119900, после вызова очищает4 байта и RET4. По прежнему контракту это UTIL_Remove с boss-bar cleanup, FL_KILLME и очисткой targetname; физическое освобождение оставлено движку. После callback this/pev больше не разыменовываются.

Другие ID: исходный event pointer остаётся в caller slot, ECX=this; POP EBP и native tail JMP100bf310, а не CALL с дополнительным возвратом. Callee получает исходный return address и снимает event через RET4. Никакого собственного звука/атаки/default error не добавляется: они принадлежат базовому обработчику. Fixture проверяет ветви и настоящий tail ABI, unknown/high-bit ID и callback удаления; базовый обработчик/удаление остаются mocks.

## 10076140 — CStranger_Killed_StopVoiceAndDeathState

Однократно начисляет kill credit, останавливает голос и переводит монстра в состояние смерти.

Thiscall(attacker entvars*, gibPolicy DWORD), RET8; 354 байта / 97 инструкций. Первым проверяет BYTE M2ec &80h (m_afMemory). Повторный вход вызывает только1008ac70 с текущим policy. Native helper точно XOR EAX,EAX; RET4, поэтому повторная ветка возвращается, даже при attacker=NULL. Не переносить стандартную Half-Life ShouldGib политику: пять инструкций gib-пути недостижимы при закреплённом helper;10087940 сам является RET no-op.

При первом входе attacker+20c читается без attacker NULL guard. Нулевой edict разрешается engine PEntityOfEntOffset(0); нулевой fallback или edict.private7c пропускает credit. Ненулевой private вызывает virtual+d0; весь EAX!=0 разрешает счётчик. Свежий M200 &04000000h выбирает killer+670, иначе+674; INC DWORD переполняется modulo32. Затем свежие pev.classname и G.stringbase98 складываются ADD32 и передаются вместе с killer в thiscall100befc0, RET8. Первый аргумент этого существующего reward-helper фактически не читается; его полный survival/drop эффект остаётся отдельной зависимостью.

Далее M2ec |=80h и cdecl100fc9f0(edict,1,"stranger/st_voiceloop.wav",0.0,0.0,20h,100), caller cleanup28. Это запрос остановки конкретного канального звука (SND_STOP20h), не воспроизведение common/null.wav. Затем свежий pev; M180 |=100h (conditions), M228=8 (ideal state). Owner берётся из pev+19c; при NULL тот же engine fallback(0), затем проверяется private. Owner.virtual54 получает свежий this.pev, RET4. Owner notification и attacker credit имеют независимые resolution chains.

После owner callback свежий caller gibPolicy передаётся1008ac70. Закреплённый false не вызывает baseKilled или gib action. Свежий pev.flags low BYTE &20h: M7c=0 (Touch callback) перед virtual144 BecomeDead; после callback pev загружается снова. Затем только ordered health < -99 обнуляется; equality -99, NaN и +Inf не меняются, -Inf обнуляется. M228 снова=8. Реальный inherited144→100876d0 может менять health/max_health/movetype до этого clamp. Нет явной записи deadflag в данном теле; no rollback/lifetime guarantee и нет определённого EAX status.

Fixture покрывает первое/повторное убийство, full-EAX player gate, оба fallback/privateNULL пути, modulo counters, свежие classname/pev/globals/policy, owner и BecomeDead mutations, health/NaN/Inf и stop-sound tuple. ShouldGib применяется по точным байтам без искусственного true; пять зависимых инструкций остаются static-only. Внешние reward/engine/owner/death callbacks не исполняются транзитивно.

## 100762b0 — CStranger_Think_SetEnemyPlayerByte1f04ThenBase

Условно выставляет byte1f04 у разрешённого противника и tail-передаёт кадр базовому Think.

Thiscall(), native tail JMP100c0430; 96 байт / 29 инструкций. Сохраняет ESI/EDI, this удерживается EDI. Первый10017780(&M184 m_hEnemy) даёт bool валидного edict/serial; ноль сразу ведёт к inherited Think. Этот bool сам по себе не доказывает наличие private object.

При valid: первый100177a0(&M184) возвращает private; результат без NULL guard разыменовывается для vptr и virtual+d0 IsPlayer. Полный EAX==0 завершает собственную часть. При ненуле второй, независимый100177a0(&M184) разрешает handle заново; его private.pev читается без NULL guard. Это не cached первый private: callback между ними может сменить handle/object; локальной повторной проверки IsPlayer для второго результата нет.

Второй pev передаётся одним DWORD в cdecl100125e0, caller cleanup4. По прежнему native контракту helper возвращает существующий private или пытается выделить CBasePlayer281ch; это не RTTI cast и не доказательство типобезопасности произвольного объекта. Полученный EAX здесь отдельно проверяется на NULL; ненулевой объект имеет BYTE+1f04, который меняется с0 на1 только при исходном нуле. Любое ненулевое значение, включая2/ff, сохраняется. Назначение поля, consumers и gameplay-эффект не установлены; не называть его damage/fear/flashlight flag по соседству.

На всех обычных путях ECX восстанавливается this, EDI/ESI снимаются и1007630b делает JMP100c0430 на исходном return stack. Это tail transfer, не CALL как в Spitter Think. Базовый кадр выполняется и после установки байта; его изменения не откатываются. Здесь нет проверки здоровья/дальности/видимости, таймера, собственного scheduling или общего null/lifetime guard. Fixture проверяет две разные resolutions, full-EAX IsPlayer gate, fresh second pev, NULL factory result, все BYTE состояния и последующий base callback; наследуемый Think остаётся mock.

## 100764f0 — CStranger_TakeDamage_ExactBulletImpulseScaleAndBase

Для точного damage bits2 добавляет импульс и снижает damage до0.3 перед базовым обработчиком.

Thiscall(inflictor entvars*, attacker entvars*, damage float32, bits DWORD), RET10h; 491 байт / 118 инструкций. EBP/ESI сохраняются, ESP выравнивается16 и восстанавливается через EBP. Только DWORD bits==2 активирует собственный импульс и scale; bits3/6/80000002h не проходят, это equality, не mask. Inflictor на этой ветке разыменовывается без NULL guard. Возвращается полный EAX базового1008bc50, хотя canonical C объявляет void.

Снимок текущего pev.origin минус center inflictor = f32(f32(absmax+absmin)*0.5) по каждой оси. Квадраты/сумма f32 в порядке y²+x², затем z²; расширение суммы в double, SQRTSD и сужение длины в f32. Ordered zero length выбирает(0,0,1); ненулевая или unordered NaN идёт через reciprocal1/length и MULSS. Редкая CALL1016be90 ветка требует отрицательной squared-sum и недостижима при обычном masked FP; NaN её не выбирает. Нет epsilon/finite guard или запрета отрицательного damage.

Вычисленная direction сохраняется на стеке до thiscall10087da0(this, текущий pre-call damage), RET4/ST0. Возвращённая force сужается FSTP в f32. После Force свежий this.pev и текущая velocity читаются заново, затем f32(direction*force+velocity) пишется по+20/+24/+28 (XY через MOVQ). Параметр damage перечитывается из caller[ebp+10] ПОСЛЕ Force; double0.3 (101a1378) умножается после расширения, затем CVTPD2PS. Это не multiplication rounded-float0.3. Force callback может изменить входной damage до scale, хотя сам Force получил прежний аргумент.

После ветки (или без неё) float32 damage сохраняется как raw DWORD в local[esp+8] ДО virtualbc IsAlive. Только full EAX!=0 и свежий BYTE M1fc==0 вызывают свежий virtual238 Pain. Закреплённые собственные slots: bc inherited10013550 (deadflag!=2),238 inherited10014050 no-op. Затем caller bits, attacker, inflictor перечитываются после callbacks; damage берётся из сохранённого local и уже не меняется от caller-slot mutation при Alive/Pain. Таким образом dead/alive gate ограничивает только Pain, а Force/scale/baseDamage не пропускаются из-за смерти. Прямой1008bc50 получает четыре аргумента и снимает16 байт; локального HP subtraction или своего hitgroup handling нет.

Fixture проверяет exact bits, damage/force sign и NaN/Inf, zero/nonzero center direction, float32 order и double0.3, full-EAX/BYTE gates, Force fresh pev и pre/post damage, сохранение damage через последующие callbacks и fresh remaining arguments. Искусственные virtual callback mutations проверяют локальный ABI/reload contract; они не являются утверждением, что concrete inherited no-op Pain их производит. Engine/Force/baseDamage mocks не доказывают runtime parity; CRT negative-sqrt остаётся static-only.

## Fixture coverage and limitations

The four complete original ranges are independently remapped from the PE and freshly decoded by objdump before execution in the bounded interpreter. Instructions and contiguous bytes must match `native.json`, and every canonical C range/hash must agree. Raw/dependency pins are checked. Neither the DLL nor an engine/game process is loaded.

The fixture's tail-transfer adapter verifies the restored original stack and preserved registers before applying only the external callee ABI. It does not invent an extra CALL/return frame. All ordinary exits verify original return sentinel, arguments/canary, nonvolatile preservation and balanced x87 results; callbacks clobber volatile registers/XMM to test local reloads and spills. Engine/removal/credit/owner/death, Force, handles, GetClassPtr and inherited handlers remain explicit named mocks. Actual inherited Pain is no-op; mutation probes are counterfactual ABI boundary tests, not asserted concrete runtime behavior.

Current exact replay: **1304 cases, 57429 decoded steps, 268 / 274 instructions**. Event12, Killed819, Think50, TakeDamage423 cases. Static-only exclusions are exactly:

- 1007615f,10076161,10076166,10076167,10076168: gib path blocked by the exact original constant-false ShouldGib bytes. No fabricated true return is used to inflate coverage.
- 100765ac: CRT negative-sqrt fallback after squared float sum; ordinary masked FP yields nonnegative or unordered, not a negative ordered input. NaN paths and zero-length fallback are covered separately.

All replay programs write JSON only to stdout and consult the packet's frozen prior snapshots. Results are bounded instruction/oracle evidence, not exhaustive state/path equivalence, arbitrary invalid lifetime/pointer safety, original-source recovery, real audio/save/network behavior or runtime gameplay parity. The player BYTE1f04 consumer/name remains unresolved; no new speculative mechanic is claimed. No game resources, original binary, historical packets or central catalogue are changed by this author packet.

Final author verification: independent original-PE pins/slots and fixed REVIEW snapshots agree. Exact stdout capture and fixture JSON replays passed with an outer 35-path SHA256/size/mtime snapshot unchanged, including the original DLL, shared VM, four canonical C bodies, dependencies and all seven author artifacts.
