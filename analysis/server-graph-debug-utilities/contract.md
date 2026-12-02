# Graph diagnostics and entity geometry utilities

Статический разбор оригинального hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Шесть новых карточек сохранённых C, но **пять логических процедур**: 1011934f — native continuation 10119330, ошибочно выделенный провайдером в отдельный файл. 11 C и 11 ASM включают support и ограниченный caller window; выполнение игры не проводилось. Исходные C и прежние контракты не переписаны.

Связи: impulse199 → graph100cf190 → particle wrapper10119620 и TE_SHOWLINE. CTestHull::ShowBadNode100cef90 также использует10119620. Общие helpers10119330/10119420/10119480 расположены рядом с MakeVectors, но их назначение установлено по инструкциям и API, не по соседству. Native ENTVARS descriptors закрепляют origin8, velocity20, angles50, absminc4, absmaxd0, flags1a8. Имена endpos80/startpos8c/impacttime98/starttime9c соответствуют сохранённому 32-битному SDK layout; отдельных descriptors этих четырёх полей в просмотренной ENTVARS102 нет. Смещения/адреса ниже hexadecimal, обычные физические величины/количества decimal.

## 0x100cf190 — Graph_ShowOutgoingConnections_ParticlesAndLines

Thiscall graph(int nodeIndex), RET4. При готовом graph и неотрицательном индексе запрашивает частицы в позиции узла и посылает отдельное TE_SHOWLINE для каждого исходящего link. Это диагностический вывод, не построение или изменение графа.

Порядок guards: graph+0 и +4 должны быть ненулевыми, иначе AlertMessage(2,"Graph not ready!\n") и return. Затем signed nodeIndex<0 печатает "Can't show connections for node %d\n" с severity2 и return. **Верхнего сравнения с nodeCount нет**. Readiness не подтверждает валидность любого индекса, buffer pointers или индексов links.

Node pointer=graph.nodes+c + wrap32(index*58h). Вызывает10119620(node.position, pointer10222f34, uint255, uint20). Direction передаётся по адресу mutable storage, не создаётся локальный zero vector. Этот адрес не имеет file-backed bytes в PE; состояние живого процесса не захватывалось. Затем signed node.outgoingCount+20<=0 печатает "**No Connections!\n" и **перечитывает count после AlertMessage**. Поэтому при внешнем изменении count выполнение может продолжиться; без него отрицательное/нулевое число даёт только particle request и предупреждение.

Для каждого ordinal i берёт destination=links[(nodes[index].firstLink24+i)].destination4: stride links18h, nodes58h. Source id самого link и flags/hull/cost не проверяются. Destination xyz копируются в local12 bytes **до MessageBegin**. Отправка: MessageBegin(0,23,NULL,NULL), WriteByte(102=TE_SHOWLINE), затем шесть WriteCoord: source.x,source.y,source.z+8.0, savedDest.x,savedDest.y,savedDest.z+8.0, MessageEnd. Тип23 — временные эффекты; destination0 соответствует MSG_BROADCAST. Не добавляются sprite/width/color/lifetime или entity index. Формат TE_SHOWLINE закреплён const.h; сервер не вычисляет частицы вдоль линии, фактическое рисование принадлежит клиенту.

Source node base из graph+c перечитывается перед каждой его координатой; destination уже сохранён на стеке. Loop-bound читает +20 через первоначальный node pointer EDI после MessageEnd. Pointer lifetime и согласованность graph после engine callbacks локально не проверяются. Нет ограничения числа посылаемых сообщений, проверки индекса назначения или result от сетевых callbacks.

Caller impulse199:100dc5fd..100dc63e делает nearest lookup, печатает результат, выполняет второй lookup и передаёт второй результат этому helper. Полученный -1 обрабатывается локальным отрицательным guard. Вызов из диагностической команды не доказывает доступность команды всем игрокам; upstream gates описаны отдельно. ShowConnections не пишет graph buffers и не назначает Think.

## 0x10119620 — UTIL_ParticleEffect_UnsignedCountsToFloat

Cdecl(const Vector* origin,const Vector* direction,uint32 color,uint32 count), plain RET. Передаёт оба pointers без копии в engine ParticleEffect, преобразуя **unsigned32** color/count в float. Это не signed int clamp и не запись сетевого сообщения данным телом.

Сначала преобразуется count, затем color. Native MOVD/CVTDQ2PD интерпретирует DWORD как signed32; SHR31 выбирает double correction из101e5a60:0.0 либо101e5a68:4294967296.0. ADDSD исправляет знак, CVTPD2PS округляет к float, затем slot42/10222ff0 вызывается с(origin,direction,colorFloat,countFloat). Пример при обычном round-to-nearest: bitpattern ffffffff становится4294967296.0f, **не -1.0f**. Значения выше точности float округляются; режим MXCSR наследуется, saturation/проверки диапазоновcolor0..255 нет.

Нет guards NULL, normalization direction, allocation или ownership transfer. Переданный pointer может указывать в локальный stack caller; функция не сохраняет его сама, но lifetime внутри engine здесь не доказывается. EAX после void engine callback не является установленным смысловым результатом.

Подтверждённые callers: graph100cf190 передаёт255/20; ранее описанный CTestHull::ShowBadNode100cef90 пять раз передаёт255/25 для центра и четырёх смещённых позиций. В обоих случаях direction pointer10222f34. Пакет сохраняет полное native тело ShowBadNode как support, не считает его новым разбором. Сам helper не задаёт частоту/длительность эффекта и не гарантирует доставку клиенту.

## 0x10119330 — UTIL_CollectClientsAndMonstersInSphere_Entry

Cdecl(entity** out,int capacity,const Vector* center,float radius), plain RET, EAX=число записанных private pointers. Обходит engine edict slots1..maxEntities-1 и отбирает занятые сущности с flags&(FL_CLIENT|FL_MONSTER), находящиеся внутри радиуса по смешанному центру: origin.x/y и середина absmin.z/absmax.z.

**Разрыв метаданных:** C этого адреса содержит весь алгоритм, но объявленный range заканчивается1011934e. Реальный JNE1011934b→1011934f продолжает то же тело; отдельный сохранённый1011934f.c не является второй вызываемой процедурой. Совместные ASM ranges10119330..1011941f покрывают всё без промежутка. Карточка continuation ниже фиксирует inherited state; восстановление должно объединить их в одну функцию, а не создавать вызов с нулём аргументов.

Вначале PEntityOfEntIndex(1) через slot72/10223068. Radius возводится в квадрат **float MULSS** даже при результатеNULL. ECX=0; приNULL возвратEAX0. Иначе continuation получает EAX=edict1, ECX=count0, XMM3=radiusSquared, EBP frame с четырьмя args. maxEntities читается по globalvars+94 (не maxClients+90). Если signed maxEntities<=1, возврат0. Далее native вручную прибавляет edict stride32ch; engine lookup больше не вызывается.

Фильтр каждого edict: DWORD free+0==0; BYTE flags[edict+228]&28h!=0 (pev+1a8); затем geometry; затем private DWORD[edict+7c]!=0. Integer free и pointer ошибочно показаны float-условиями в Ghidra C — инструкции CMP/TEST опровергают такую типизацию. Ни health/alive, ни class, model, visibility, line-of-sight, PVS, solid или serial не проверяются.

Geometry в native порядке: dx=float(center.x-origin.x), sx=float(dx*dx); если ordered sx>radiusSquared — skip. dy аналогично, sxy=float(dy*dy+sx); ordered sxy>radiusSquared — skip. zSum=float(absmax.z+absmin.z); dz=float(double(center.z)-double(zSum)*double0.5); total=float(dz*dz+sxy). Только ordered total>radiusSquared отвергает. Равная граница включается. **Все три COMISS/JA допускают unordered** при masked FP exceptions; C-выражение `distance<=radiusSquared` неэквивалентно наNaN. Отрицательный конечный radius имеет тот же квадрат; overflow/NaN/Inf не фильтруются.

Ненулевой private pointer записывается out[count], затем count увеличивается и signed count>=capacity останавливает обход. **Нет предварительного capacity>0:** приcapacity0 или отрицательном первый подходящий объект всё равно записывается; если подходящих нет, возвращается0 без записи. OutputNULL не проверяется. Порядок результата соответствует возрастанию edict slots, сортировки по расстоянию/ближайшего приоритета нет. Хвост out не обнуляется, allocation/lifetime владение не меняется.

Поиск буквальных `FUN_10119330(` в каталоге8000 partial-pass C, исключая собственный файл, не нашёл callers; это ограничение сохранённого корпуса, а не доказательство недостижимости в бинарнике. Полная binary xref/export/indirect-call проверка остаётся отдельной задачей. Engine contiguous-edict layout принимается кодом; адаптация к другой версии engine без проверки stride изменила бы смысл.

## 0x1011934f — UTIL_CollectClientsAndMonstersInSphere_Continuation

Внутренний блок10119330, ошибочно выделенный Ghidra в самостоятельный C. Не имеет независимого cdecl/thiscall ABI: требует EBP уже установленного frame, EAX=engine edict1, ECX=count0 и XMM3=radiusSquared. Не реализовывать как отдельную функцию `int(void)`.

Вход подтверждён условным JNE1011934b после единственного engine lookup. Continuation сохраняет EBX/ESI/EDI, использует [EBP+8/+c/+10] как out/capacity/center, перебирает slots с stride32c. Все фильтры, mixed z-center, unordered admission и post-write capacity из предыдущей карточки принадлежат именно этому native диапазону. Нет повторного возведенияradius в квадрат или повторного полученияentity1.

При выходе POP EDI;POP ESI;MOV EAX,ECX;POP EBX;**POP EBP;RET** закрывает prologue10119330. Собственного PUSH EBP/MOV EBP,ESP здесь нет. Source C использует in_EAX/in_ECX/unaff_EBP/in_XMM3, что соответствует inherited registers, а не отсутствующим аргументам. Отдельная карточка нужна только для очистки очереди сохранённых файлов и перехода к родительскому описанию; число логических функций не увеличивает.

## 0x10119420 — UTIL_MoveToOrigin_CopyGoalBeforeEngineCall

Cdecl(edict* entity,const Vector* goal,float distance,int moveType), plain RET. Копирует три float goal в локальные12 bytes и вызывает engine MoveToOrigin(entity,&localGoal,distance,moveType), slot11/10222f74. Смысл движения и коллизий определяется engine, не этим wrapper.

Native MOVSS копирует xyz без арифметики/нормализации. Engine получает адрес stack snapshot, а не исходныйgoal pointer. Остальные аргументы передаются без clamp, entity/goal NULL checks или фильтра moveType; отрицательная distance и любые float bits доходят доengine. Нет обратного копирования localGoal в исходный vector. Это не SetOrigin/teleport, не TraceLine и не локальное изменение pev.velocity.

Stack cookie вызывается после engine; EAX не объявляется успехом. Wrapper не сохраняет pointers между вызовами и не выделяет память. Требование lifetime engine callback нельзя подменять обещанием asynchronous use; собственное тело ограничено одним синхронным вызовом.

В caller10041710 Ghidra потерял четвёртый argument: native10041796 PUSH1 остаётся на stack через вычисления до10041875 CALL10119420, затем caller очищает16bytes. Переданы edict изpev+20c, локальныйgoal, вычисленнаяdistance и **moveType1**, несмотря трёхаргументную C-строку. Это уточнение call ABI, не новый REVIEW всего10041710. Остальные найденные C callers10068cd0/100ab8b0/100c0e70 перечислены evidence; полные derived movement contracts здесь не закрываются.

## 0x10119480 — UTIL_SetParametricTraceEndpointsAndTimes

Cdecl(entvars* pev,Vector start BY VALUE,Vector angles BY VALUE,edict* skip), plain RET;32bytes stack args. Записывает startpos, трассирует8192 вперёд по переданнымangles, сохраняет trace.endpos и задаёт starttime/impacttime по расстоянию и **имеющейся** скоростиpev.velocity. Не симулирует полёт и не изменяет velocity/origin самостоятельно.

ABI по frame: pev[EBP+8]; start xyz+0c/+10/+14; angles xyz+18/+1c/+20; skippedict+24. Ghidra объявляет лишь первые части и скрываетangles/skip как stack variables. Raw12byte start копируется вpev+8c. Затем MakeVectors(&stackAngles) меняетglobal basis; endpoint=float(startpos+global.forward*8192) по каждой оси. TraceLine(&pev.startpos,&endpoint,1,skip,&trace); wrapper1011a800 сводит третийarg кignoreMonsters1 и tail dispatch engine. Значение skip передано непосредственно, не извлечено изpev.owner илиpev.pContainingEntity.

Независимо от fraction/startsolid/allsolid/hit, trace.endpos12bytes пишутся вpev+80. Не ищет дальность по hull, не ограничивает полученную точку и не проверяет trace success. Затем delta=endpos-startpos читается заново после external callbacks; startpos pointer переданengine, поэтому неизменность всегоpev не доказывается.

Speed=float(sqrt(double(float(float(vx²+vy²)+vz²)))); все умножения и суммы сначала single, sqrt double, затем single. Начальнаяduration=+0.0. COMISS speed,0/JBE оставляет0 при speed<=0 **или unordered** (masked exceptions). Только ordered speed>0 вычисляет distance поsingle сумме `dy²+dx²+dz²`, double sqrt→float, затем DIVSS distance/speed. Отрицательный double radicand для каждой sqrt вызывает1016be90, остальные включаяNaN идут SQRTSD; полный CRT error policy здесь не разобран. Infinity и overflow не clamp-нуты; при speedNaN duration0, при distance/speed inf/inf возможенNaN.

В конце читает globaltime rawDWORD и пишетpev.starttime+9c; **отдельно перечитывает global pointer/time** и ADDSS duration+time пишетpev.impacttime+98. Нельзя описывать это как единственный сохранённыйtime, хотя без concurrent/external mutation значения обычно одинаковы. Не устанавливаются nextthink, movetype, solid, gravity, angles или callbacks. Реальные engine consumers этих параметрических полей и callers требуют отдельного анализа; поиск literal call среди8000 partial-pass C пуст, что не доказывает отсутствие вызовов в полном бинарнике.
