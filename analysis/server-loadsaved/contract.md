# CRevertSaved / player_loadsaved and broadcast helpers — pass95

Original server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static saved REA/Ghidra C plus full native ranges for 11 primary and 11 support entries. No execution, binary mutation or runtime-equivalence claim. All addresses below belong to that binary; offsets are hexadecimal. `capture.py` retains raw bytes, native RTTI, descriptors and PE exports; `verify.py` independently maps PE bytes and checks critical branches. Semantic review is by the author, not a second analyst.

The class identity is established by RTTI at vtable101dc168: CRevertSaved → CPointEntity → CBaseEntity, base displacement0. Slots +4/+8 bind the scheduler, +2c the inherited non-solid Spawn, +34 KeyValue, +38 Save, +3c Restore and +e8 Use. Native descriptor10218e18 contains two FLOAT fields (type0, count1, flags0): m_messageTime at+dc and m_loadTime at+e0. They are relative parameters, not FIELD_TIME absolute timestamps. BASE independently serializes m_pfnThink at+78 as type11. ENTVARS stores renderamt/rendercolor/message and the reused dmg_take/dmg_save fields. Names LoadThink and MessageThink are PE export evidence; other semantic names are proposed.

Flow: Use broadcasts a fade, schedules MessageThink after m_messageTime, then MessageThink broadcasts HUD text and either schedules LoadThink for the positive difference m_loadTime−m_messageTime or tail-jumps to it immediately. Only LoadThink checks deathmatch before queuing `reload\n`. Engine scheduling, command execution and actual save-file selection remain separate. This does not establish exact wall-clock timing or that reload succeeds. CStripWeapons is a different pending class; its nearby Save/Restore/factory entries are not counted here.

## 0x100da140 — GetClassPtr_CRevertSaved_e4

Создаёт либо возвращает private object CRevertSaved для переданного entvars; native cdecl(entvars*) возвращает object pointer в EAX, plain RET. Ghidra void и iRam00000004 скрывают нормальный return и аварийные ветки.

При NULL entvars вызывается engine slot21 CreateEntity; ненулевой edict преобразуется в entvars по+80. Затем из entvars+20c берётся edict. Если edict ненулевой и private+7c уже существует, возвращается существующий pointer без записи vtable, проверки динамического типа или изменения entvars.

Иначе PvAllocEntPrivateData slot63 получает (edict,0xe4). При успехе записываются только vtable101dc168 и object+4=entvars; прочие поля и нулевые значения не инициализируются этим телом. При отказе CreateEntity после NULL-входа далее разыменовывается NULL entvars; отказ private allocation приводит к MOV [EAX+4],ESI при EAX=0. Это реальные незащищённые пути оригинала, а не нормальный return NULL. Если сам edict NULL при ненулевом entvars, allocator получает NULL; его поведение не определено локальным helper.

## 0x100e5310 — CRevertSaved_KeyValue

Разбирает четыре case-sensitive ключа: duration, holdtime, messagetime, loadtime. ECX=this, stack argument — KeyValueData*, RET4; key pointer расположен в K+4, value в K+8, handled DWORD в K+c.

duration записывает float32 в pev.dmg_take+1dc; holdtime — в pev.dmg_save+1e0; messagetime — this.m_messageTime+dc; loadtime — this.m_loadTime+e0. Первые три сравнения встроены побайтно до NUL; loadtime использует boolean StringEqualsBytes1000aba0, ненулевой результат означает равенство. Это не inverse strcmp и не case-insensitive parsing.

Все четыре значения проходят1016f5ec(value), затем x87 ST0 округляется FSTP до float32; duration/holdtime дополнительно копируются MOVSS через stack temporary. Ранее закреплённый wrapper передаёт value и NULL locale дальше1016da44. Локально нет clamp, проверки конечности, ошибки разбора или запрета отрицательных задержек. На распознанном ключе handled=1 даже без отдельного подтверждения корректности числа. Детальный CRT parser остаётся внешней границей. Неизвестный ключ передаётся CBaseEntity_KeyValueExtensions1000dba0; собственного handled store на этой ветке нет. NULL key/value guard отсутствует.

## 0x100e6af0 — CRevertSaved_LoadThink

Публичный экспорт LoadThink, ordinal169: ставит серверную команду `reload\n` в очередь только при ordered equality gpGlobals.deathmatch+14 с float0. Ненулевое значение или unordered сравнение пропускает команду; +0 и −0 проходят. ECX/this в теле не читается, plain RET.

Native UCOMISS/LAHF/TEST AH,44/JP различает ordered equal и unordered; literal101a1370 содержит ноль. Вызов идёт через pfnServerCommand slot39, а не pfnServerExecute. Здесь нет немедленного чтения save-файла, проверки наличия сохранения, удаления сущности, очистки m_pfnThink или повторного назначения nextthink. Предшествующие fade и HUD text не защищены этим deathmatch gate. Floating-point exceptions зависят от окружения процесса; тестов выполнения здесь нет.

## 0x100e8ca0 — CRevertSaved_MessageThink

Публичный экспорт MessageThink, ordinal197: сначала посылает сообщение pev.message всем подходящим клиентам через1011a1d0, затем выбирает отложенный либо немедленный LoadThink. ECX=this, plain RET.

Message ID из pev+1d8 складывается с текущим pStringBase+98; нулевой ID не подавляет вызов и разрешается в base pointer. Только после завершения рассылки заново читаются m_loadTime и m_messageTime. SUBSS вычисляет float32 difference. COMISS difference,0 / JBE ведёт к прямому tail-JMP LoadThink для difference<=0; unordered также идёт туда при маскированных FP exceptions. Положительное difference передаётся virtual+8, после возврата this+78 получает100e6af0.

Порядок scheduler-before-callback-store сохранён. При прямом tail-JMP прежний m_pfnThink не заменяется и не очищается этой веткой. Не добавлены cancellation, finite checks, повторная рассылка или remove. Если m_loadTime меньше m_messageTime, загрузка всё равно начнётся только после входа в MessageThink; она не происходит раньше сообщения. Реальная задержка включает расписание движка и выполнение callback; m_loadTime не является гарантией точного времени от активации.

## 0x100f17e0 — CRevertSaved_Restore

Восстанавливает CRevertSaved после inherited CBaseEntity Restore: ECX=this, stack reader*, RET4, полный результат в EAX. Ghidra void теряет возвращаемый статус.

Сначала10017f30(this,reader). При нуле немедленный return с EAX=0; свои два поля не читаются. При ненуле10117010(reader,"CRevertSaved",this,10218e18,2), затем возвращается его полный EAX без bool normalization. Таблица содержит FLOAT m_messageTime+dc и m_loadTime+e0; собственные поля не являются absolute TIME и не получают здесь ручного landmark/time adjustment. Другие поля восстанавливает inherited слой, включая ENTVARS и BASE callback. После собственного reader нет дополнительного scheduling, reload, fade, сброса таймеров или обработки ошибок.

## 0x100f1990 — CRevertSaved_Save

Записывает CRevertSaved после inherited CBaseEntity Save: ECX=this, stack writer*, RET4, полный результат EAX. При нуле10018000 немедленно возвращает0, не записывая derived section.

При успехе section name="CRevertSaved", object=this, table10218e18,count2. Дополнительная label для1011adc0 берётся из pev.targetname+1d0, если string ID ненулевой; иначе из pev.classname+0. Выбранный ID складывается с pStringBase+98. Пустое содержимое при ненулевом targetname ID не вызывает fallback, NULL resulting string guard отсутствует. Writer получает пять stack arguments (label,section,object,table,count) и this=writer; оба пути возвращают его EAX без изменения. Сами задержки не сбрасываются до или после записи. Отрицательные и иные float значения локально не фильтруются; детали сериализатора отдельно.

## 0x100f8ec0 — CRevertSaved_Use

Virtual+e8 класса CRevertSaved запускает fade для всех подходящих клиентов и планирует сообщение. ECX=this, RET10 hex: четыре stack arguments activator/caller/use-type/value не читаются. Поэтому локально нет фильтра USE_ON/OFF/TOGGLE, выбора только activator или защиты от повторной активации.

Вызывает10119c50(&pev.rendercolor+154,pev.dmg_take+1dc,pev.dmg_save+1e0,CVTTSS2SI(pev.renderamt+150),1). Flag1 соответствует FFADE_OUT в закреплённом shake.h. Альфа округляется к нулю инструкцией CVTTSS2SI, затем общий builder использует её младший byte; локального saturation0..255 нет. RGB и duration/hold обрабатываются общим builder, не отдельным эффектом загрузки.

После рассылки заново читает this.m_messageTime+dc и вызывает virtual+8(delay), затем записывает this.m_pfnThink+78=100e8ca0. Concrete slot+8 ведёт1000e1f0, передающий virtual+4(delay,0), slot+4=10017110: используется общий entity scheduler с его parent/movement ветками, а не произвольный sleep. Не добавлено ограничение задержки или ранний LoadThink при loadtime<=0. Повторный Use снова отправляет fade и переписывает планируемый callback; отдельной очереди активаций здесь нет. Deathmatch проверяется позднее только в LoadThink.

## 0x100fa180 — player_loadsaved_export_thunk

PE export player_loadsaved, ordinal731, состоит ровно из пяти байтов E9: tail-JMP100da140. Сохраняет cdecl entvars argument, исходный return address и EAX результата factory.

Ghidra разворачивает factory в псевдокод экспортного wrapper; это не второе независимое тело создания сущности. Конкретный native диапазон100fa180..100fa184 проверен целиком. RTTI factory связывает имя map entity с CRevertSaved. Экспорт сам не вызывает Spawn, Use, fade, save loading или конструктор дополнительных полей; последующая engine dispatch последовательность отдельно.

## 0x10119c50 — UTIL_ScreenFadeAll

Общий cdecl helper(color*,duration,hold,alpha,flags) строит одну 16-byte fade structure на своём стеке и последовательно передаёт её клиентам с индексами1..gpGlobals.maxClients. Plain RET, stack arguments чистит caller; heap allocation отсутствует.

Build10119cc0 вызывается один раз до проверки maxClients, поэтому даже при maxClients<=0 builder читает переданные параметры. Затем каждый индекс разрешается10119680; результат, включая NULL, передаётся10119d40. Getter проверяет signed bounds, edict existence/free и возвращает private object. Writer сам пропускает NULL и virtual+d4==0. Нет локального фильтра distance, alive, team или activator. maxClients заново читается после каждого writer, а не фиксируется как snapshot.

Семантика builder/writer закреплена предыдущим server-client-effects: длительности масштабируются4096 и преобразуются через U16 helper; RGB и alpha становятся bytes, flags сохраняется DWORD в структуре. Writer отправляет ScreenFade через отдельные MSG_ONE сообщения: три SHORT и четыре BYTE, всего10 payload bytes. Этот helper не заменяет их одним MSG_ALL и не занимается client rendering, fade blending или подтверждением доставки. Ограничения числовой конверсии остаются как в исходных helper, не новая нормализация.

## 0x1011a180 — UTIL_HudTextOne

Отправляет исходную строку одному подходящему recipient: cdecl(text*,entity*), plain RET либо tail-JMP MessageEnd. NULL recipient или нулевой полный EAX от virtual+d4 прекращает обработку без сообщения.

При успехе MessageBegin(1,globalID1022648c,NULL,recipient.pev.edict+20c), WriteString(text), затем восстановление stack frame и JMP [10223004] в pfnMessageEnd. Ghidra warning о jumptable здесь относится к indirect tail-call конкретного engine slot47, а не к switch. Регистрация100e5fc0 связывает ID с "HudText", размер−1; literal101dab1c, call100e6079, store100e6086. Text передаётся без локального форматирования, локализации, добавления префикса, ограничения длины или проверки NULL. Это не TextMsg и не SayText.

Проверка +d4 является predicate текущего получателя; отсутствие проверки IsAlive или edict.free в этом entry не исправляется выдуманным gate. Broadcast caller использует отдельный проверенный getter, но прямые callers могут передать иной объект. No runtime delivery/client-layout claim.

## 0x1011a1d0 — UTIL_HudTextAll

Общий cdecl(text*) последовательно рассылает одну и ту же borrowed string всем подходящим клиентам. Цикл signed index1..gpGlobals.maxClients, plain RET; при maxClients<1 нет вызовов getter или writer.

Для каждого индекса вызывает10119680. NULL пропускается сразу, иначе1011a180(text,object) выполняет дополнительный virtual+d4 gate и отдельный MSG_ONE HudText. После каждой итерации заново читается maxClients. Текст не копируется, не форматируется и не выбирается по команде/расстоянию/активатору. Изменения состояния через engine callbacks не скрываются предположением неизменного roster; iteration просто следует текущей верхней границе. Разрешение string_t в pointer выполняет MessageThink до этого helper, сам он работает с pointer.
