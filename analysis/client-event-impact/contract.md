# Client impacts: фиксация временной модели, частота трассеров и выбор decal

PASS245. Три полных тела original client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360: REA/Ghidra12.1.4, normalized C, native ASM и portable Evidence. Дополнительно ограниченный producer range связывает callback с TEMPENTITY. DLL не исполнялась. Hex — адреса/offsets; обычные числа — decimal. SDK применяется для названий полей/API; фактическое поведение проверено по native, включая расхождение порядка IDIV и increment с псевдокодом.

## 0x1004e3d0 — TempEntity_RestoreSavedImpactPose

Callback TEMPENTITY восстанавливает entity.origin из entity.baseline.vuser1, entity.angles из baseline.vuser2. Полное тело [1004e3d0,1004e410),64 bytes. Cdecl: читает только первый stack argument ent; callback signature из r_efx.h также допускает frametime,currenttime, но они в native не читаются. Plain RET, EAX incidental bits последней Z-компоненты, не осмысленный результат.

SDK32 TEMPENTITY.entity имеет offset44; cl_entity.baseline8,baseline.vuser1=124,vuser2=130,entity.origin=b48,angles=b54. Поэтому native source170/174/178→destb8c/b90/b94 и source17c/180/184→destb98/b9c/ba0. Копирует 24 байта, без float arithmetic/нормализации/clamp: MOVQ pairs и DWORD tail сохраняют bit patterns, включая NaN. Других stores и calls нет; flags/die/velocity/parent/hitSound не меняются, NULL не проверяется.

Producer range100506de..10050780: pEfxAPI+c0 R_TempModel возвращает pointer; NULL пропускает настройку. Для non-NULL OR flags80000 (FTENT_CLIENTCUSTOM), записываются сохранённые векторы170..184 и callback+28=1004e3d0. SDK ev_hldm.cpp называет аналог EV_BoltCallback и объясняет визуально застрявший болт. Это подтверждает назначение фиксации позы, но не полный разбор weapon producer. Callback не является gravity/collision интегратором гильзы и не ищет обновлённую позу движущейся поверхности: он повторяет сохранённые значения. Порядок вызова engine update относительно этого callback и lifetime остаются отдельными.

## 0x1004e410 — Event_CheckTracerFrequencyAndOffset

Проверяет частоту трассеров, увеличивает переданный счётчик и при выбранном выстреле вызывает1004dfe0 R_TracerEffect. Cdecl(idx,src*,end*,forward*,right*,bulletType,int frequency,int* count), plain RET/full EAX0 либо1. Тело [1004e410,1004e52d),285 bytes. BulletType stack+1c не читается: в этом helper нет разных алгоритмов по типам пуль.

До проверки frequency вычисляет player=(signed idx>=1 && signed idx<=GetMaxClients()). При idx<1 не вызывает GetMaxClients; при положительном вызывает даже для frequency0. Это только диапазон, не lookup живой entity. Сохранённый idx в ESI позволяет переиспользовать старший byte stack argument для local bool; это не запись в состояние caller вне его argument slot.

Frequency0: возвращает0, count pointer и src/end/forward/right contents не разыменовывает, счётчик не меняет. Иначе читает signed old=*count, выполняет CDQ/IDIV frequency, затем LEA old+1/store DWORD*count. Только ПОСЛЕ деления увеличивается счётчик. При remainder!=0 return0 без tracer. При old=INT_MIN,frequency=−1 IDIV вызывает #DE до increment; guard отсутствует. Негативная frequency допускается, signed remainder имеет знак dividend. При old=INT_MAX increment аппаратно wrap вINT_MIN. Ghidra переставляет increment перед выражением `%`; для exception/order fidelity это неверно. Нельзя переносить этот порядок из C буквально или использовать Python `%` как signed remainder.

При remainder0 строит local vec3. Nonplayer: копирует src.x/y/z. Player: x=((right.x+right.x)+(src.x+0.0))+(forward.x*16); y аналогично; z=((right.z+right.z)+(src.z−4))+(forward.z*16). Каждое ADDSS/MULSS/SUBSS отдельно, с native operand order; удвоение right выполнено сложением с собой. Нулевые сложения X/Y присутствуют. End pointer передаётся без копии/изменения. Forward/right не нормализуются, нет trace/наведения/random или viewheight callback.

Вызывает1004dfe0(&localSrc,end). Callback return игнорируется. После обычного возврата результат=(frequency!=1). Поэтому frequency1 создаёт tracer при каждом вызове, всегда увеличивает count, но возвращает0; result0 не означает отсутствие эффекта. Для прочих ненулевых frequency result1 только в сработавшем modulo случае. У SDK комментарий связывает этот флаг с разрешением decals, однако точный consumer CoF bullet loop1004e5f0 здесь ещё не разобран, не выдаётся за доказанный контракт всех callers. API wrapper разобран в [event-view](../client-event-view/contract.md); его внутренний renderer остаётся engine scope.

## 0x1004e530 — Event_SelectDamageDecalName

Выбирает имя decal по physent.classnumber и rendermode, форматирует его в общий buffer101ba510 и возвращает этот pointer. Cdecl(physent_t*), plain RET. Полное тело [1004e530,1004e5a8),120 bytes. SDK32 classnumber+8c и rendermode+68 независимо подтверждены layout; это не чтение cl_entity/state.

При classnumber==1 первая ветвь имеет приоритет над rendermode: pfnRandomLong[101b2718](0,2), EAX+=1, formatter1000c900(buffer,"{break%i",value). При classnumber!=1 и rendermode!=0 (включая отрицательный) formatter(buffer,"{bproof1") без random call. Иначе RandomLong(0,4)+1 и "{shot%i". При обычном API диапазоне это break1..3 или shot1..5. Проверки/ограничения returned random нет, INC32 wrapping сохраняется; engine endpoint/PRNG policy отдельно.

Форматтер — уже разобранный varargs sprintf-like wrapper в [profont dependencies](../client-profont-dependencies/contract.md) и [ripple lifecycle](../client-ripple-lifecycle/contract.md). В native даже bproof ветвь вызывает formatter, не strcpy из SDK. Длины буфера этот caller не передаёт; локальный размер32 в SDK не доказывает allocation bound оригинального binary global. Возвращаемый buffer общий, следующий вызов перезаписывает результат; нет allocation/ownership transfer/thread-safety гарантии. Все обычные ветви возвращают один101ba510 независимо от formatter return. Функция не рисует decal и не оценивает trace hit/texture/material; это следующий consumer1004e890/1004e5b0.

# Очередь и воспроизведение

Связаны CheckTracer→R_TracerEffect и TEMPENTITY.callback→фиксированная поза. В следующем разборе нужны full bullet loop1004e5f0,impact dispatch1004e5b0,decal rendering1004e890,полный producer100505xx и engine temp-model update/gravity/collision/sound. Точное имя/границы producer нужно установить отдельно. Остальные server pending и camera lifetime очереди сохраняются. Новые3 C увеличивают сохранённый корпус; прежние4959 pending не уменьшаются.

Replay: python analysis/client-event-impact/capture.py, write_notes.py, verify.py. Проверяются SHA/PE mapping, точные native body ranges и REA C, SDK32 TEMPENTITY/entity/physent offsets, API slots, branches/calls, symbolic SSE tracer expressions и raw pose copies, signed-IDIV boundary/counter fixtures и выбор decal. Проверки статические, не runtime equivalence игры; engine callbacks/CRT formatter не исполняются.
