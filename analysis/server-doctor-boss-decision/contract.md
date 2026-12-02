# CDoctorBoss: activity, выбор действий и допуск урона

Четыре полных native входа оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [Предыдущий пакет](../server-doctor-boss-support/contract.md) установил factory/export/RTTI/vtable, pain и box classifier. Здесь закрыты строковое отображение, переключение activity с таймером, DecideWhatToDo и TakeDamage. DLL не запускалась, игровые исходники/ресурсы не менялись. Полная Think1002d800, Spawn, сериализация и writer допуска урона остаются открытыми.

B=this, V=[B+4], G=[10223188]. Смещения/адреса hex; значения состояний, activity IDs, индексы и секунды десятичные. Поля: B370=номер выбранного укрытия; B378=deadline длительности animation; B37c=следующее решение; B384=reload/busy flag по caller-контексту; B388=дополнительный deadline; B3a0=состояние решения; B3a4=флаг реакции на предыдущий урон; global10222e14=общий счётчик выбора ожидания. Это описательные роли, не восстановленные имена C++ полей.

## 0x1002cf50 — DoctorBoss_ActivityFromExactName

Отображает 23 точных имени в фиксированные activity IDs; неизвестное имя возвращает0. Модель и объект при отображении не читаются.

Один char* на стеке, RET4; incoming ECX игнорируется и перезаписывается. Это ABI с callee cleanup, хотя callers загружают ECX=B; не нужно придумывать зависимость результата от this. Первые22 сравнения — одинаковые native двухбайтовые циклы strcmp, последняя строка nothing имеет отдельный эквивалентный loop. Сравнение побайтовое, регистр значим, без trim/locale/substring/alias. NULL/unterminated вход не проверяется; SBB/OR преобразует несовпадение в ненулевое значение. EAX результата определён целиком. Граница строки учитывается перед следующим byte read.

| Имя | Activity ID | Индекс в оригинальном doctor_boss.mdl |
|---|---:|---:|
| box1hide | 2 | 1 |
| box1getup | 6 | 2 |
| box1shoot | 7 | 3 |
| box1getback | 8 | 4 |
| box1runtobox2 | 9 | 5 |
| box2hide | 10 | 6 |
| box2getup | 11 | 7 |
| box2shoot | 12 | 8 |
| box2getback | 13 | 9 |
| box2runtobox1 | 14 | 10 |
| box2runtobox3 | 17 | 11 |
| box3hide | 18 | 12 |
| box3getup | 19 | 13 |
| box3shoot | 20 | 14 |
| box3getback | 21 | 15 |
| box3runtobox2 | 22 | 16 |
| box3runtobox4 | 23 | 17 |
| box4hide | 24 | 18 |
| box4getup | 25 | 19 |
| box4shoot | 26 | 20 |
| box4getback | 27 | 21 |
| box4runtobox3 | 32 | 22 |
| nothing | 33 | 23 |

Raw sequence descriptors всех26 записей оригинальной IDSTv10 модели закреплены в evidence.json (SHA256 6c973d98a8213a9e9816c3332311dedf76555f46030284babe3b167ef4f05002). Каждое из23 имён существует с таким же activity и weight1. Дополнительные idle/kill/dykam1 имеют activity0/weight0 и не входят в mapper. Индексы и activity НЕ взаимозаменяемы; например box1getup→activity6, sequence2. Наличие этих записей не доказывает runtime selection на пользовательской модели.

## 0x1002e8c0 — DoctorBoss_ChangeNamedActivityAndDeadline

Сбрасывает состояние маршрута, назначает activity по имени и вычисляет B378 из длительности sequence, найденной отдельно по тому же имени.

Thiscall(B,name), RET4. Строгий порядок: B.virtual16c() → ClearRoute100c1a70(B) → snapshot vptr →1002cf50(name)→saved-vptr.virtual1b0(activity). Concrete table101acc64 связывает16c с100155d0 (ideal activity черезvirtual168),1b0 с100c1f50 (SetActivity). Первый callback не является физической остановкой velocity; ClearRoute тоже не гарантирует остановки. Новый vptr берётся после ClearRoute, до mapper. Результаты callback и mapper не проверяются; unknown name activity0 всё равно передаётся SetActivity.

Далее LookupSequence1000e9b0(B,name)→seq, PUSH seq, PUSH свежий V.edict→GetModelPtr[10223070]. Callback принимает только edict: ADD ESP4 оставляет seq на стеке. Затем PUSH model→cdecl1000f390(model,seq), ADD ESP8; ST0 duration плюс свежий G.time через FADD и FSTP float в B378. Ghidra показывает у duration один параметр, но второй сохранён на стеке. Это не duration(activity) и не duration текущей pev.sequence: SetActivity и LookupSequence — отдельные запросы.

Shared duration=(float)(float(numframes-1)/fps) при frames>1, иначе0; затем x87 сложение с now и float-store. Игнорирует pev.framerate. Для стандартной модели getup/getback у box1/3 имеют16frames@30fps→0.5с, остальные box-анимации31frames@30fps→1с, nothing2frames@30fps→float(1/30). Mapper match не гарантирует LookupSequence match: первый exact, второй comparator помечен __stricmp. LookupSequence=-1 здесь не отсекается; shared duration проверяет лишь верхнюю границу индекса, поэтому negative может читать до sequence table. Подробные inherited контракты: server-monster-state, server-animation-state, server-studio-events.

## 0x1002ca30 — CDoctorBoss_DecideWhatToDo

Выбирает ожидание, вставание или переход между четырьмя укрытиями с таймерами, дополнительной реакцией на урон и общим счётчиком ожидания.

PE export ?DecideWhatToDo@CDoctorBoss@@QAEXXZ, ECX=B, plain RET, результат не нормализован. Сначала snapshot now; return если ordered B388>now, BYTE B384!=0 или ordered B37c>now. COMISS/JA пропускает равенство и NaN в дальнейшую логику. Затем ВСЕГДА RandomLong(0,2)→action и RandomLong(1,3); второй результат1 заменяет action на1. Если B3a4!=0 и action==1, ещё RandomLong(0,1); ненулевой результат очищает B3a4 и делает action2, нулевой оставляет flag. Эти RNG потребляются и перед обработкой уже текущего состояния2.

Состояние B3a0==2 обслуживается первым. Если ordered B378>fresh_now, записывает B37c=float(double(now)+0.1) и выходит. Иначе (включая equality/NaN) по B370=1..4 вызывает ChangeNamedActivity(boxNhide), затем B3a0=0 и B37c=RandomFloat(1,2.5)+fresh_now. Invalid box пропускает animation, но всё равно state0 и random delay. RandomFloat возвращает ST0; FADD time и FSTP single, без промежуточного округления суммы в SSE.

Если состояние не2: при action0 и state0 global10222e14 увеличивается на1 (DWORD wrap); затем signed global>=3 принудительно выбирает action2, заранее ставит B37c=now+double0.1 и сбрасывает global0. Это общий global, не поле данного босса; другие actions не сбрасывают счётчик. Полный writer/lifetime/global save audit здесь не заявлен. При global<3 действует следующая таблица:

| action | state | Действие |
|---|---|---|
| 0 | 0 | RandomFloat(1,2.5)+now в B37c; B3a0=0; return |
| 0 | 1 и box1..4 | boxNgetback; B3a0=0; random delay; return |
| 1 | 0 и box1..4 | boxNgetup; B3a0=action; random delay; return |
| 1 | 1 | Только random delay; return |
| 2 | любое не2 | Переход к соседнему укрытию |
| вне0..2 | любое | return без нового действия |

Таблица не скрывает native fallthrough: action0/state1 с invalid box проваливается в общий state1 random delay; action0 с другим некорректным state и action1 с state вне0/1 переходят к movement, сохраняя исходный action0/1. action1/state0 с invalid box тоже приходит к movement, где invalid box завершает вызов. Перед movement ещё раз проверяется state==2 и пропускается смена. Guards/reads после callbacks остаются по native порядку, state не считается неизменным автоматически.

Переходы: box1→box2; box2 RandomLong(0,1)==1→box1, иначеbox3; box3 RNG==1→box2, иначеbox4; box4→box3. Названия boxNruntoboxM. Сначала ChangeNamedActivity (выставляет animation deadline B378), затем поля box/state и B37c=double(now)+0.1→float. Для исходного box3 сначала B3a0=action, потом B370=destination; в остальных ветках сначала destination, потом state. Даже если SetActivity не найдёт sequence, эти записи не откатываются. Invalid box не вызывает переход и не меняет поля здесь; при принудительном action2 более ранние global reset/deadline уже остаются.

Установленный action2 означает переход только для обычных states: из-за fallthrough нельзя упрощать все вызовы движения до безусловной записи state2. Random delay для action0/state0 вызывается до записи state0; в retreat/завершении перехода state0 пишется до RandomFloat. Не подменять эти ветки одной иной последовательностью callback/write. Пять switch tables (включая damage) проверены по raw DWORD targets, main Think/стрельба остаются отдельным исследованием.

## 0x1002eb40 — DoctorBoss_TakeDamage_GatedByBoxActivity

Разрешает общий урон без специального допуска при boxNgetup; в остальных activity требует V.iuser2==1 и потребляет этот допуск до делегирования.

Concrete virtual64, thiscall(B,inflictor,attacker,float damage,bits), RET10h. ClassifyBoxActivity1002d690(B)>4 (signed comparison; реальные результаты5..8) →Pain1002d530→CBaseMonster_TakeDamage1008bc50 с исходными четырьмя arguments, возвращая EAX без изменения. На этом пути нет own-write V24c/B3a4/state/deadline. Значит getup принимает попытку урона даже без iuser2, но inherited guards всё ещё могут отказать.

Для classifier0..4: если DWORD V24c!=1, EAX0 без Pain/общего damage. Ровно1 сначала меняется на0. Если B3a0==1 и box1..4: ChangeNamedActivity(boxNgetback), B3a0=0, B37c=RandomFloat(1,2.5)+fresh_now (x87). Если box invalid, state/deadline не меняются, но допуск уже израсходован. Затем Pain, BYTE B3a4=1 и общий TakeDamage с неизменёнными аргументами; результат EAX сохраняется. Failure/zero damage/death в inherited core не откатывают ранее выполненные writes и анимацию.

Флаг допуска V.iuser2(+24c) здесь только читается/очищается; его producer ещё нужно связать с hit geometry в Think/других handlers. B3a4 потребляется DecideWhatToDo лишь при выбранном action1 и ненулевом дополнительном RNG. Нельзя заменить данный механизм общим cooldown урона или считать любой shoot/getback неуязвимым без проверки V24c. Базовые правила HP/смерти описаны в server-monster-damage, этот override не пересчитывает damage и не вводит собственный clamp.
