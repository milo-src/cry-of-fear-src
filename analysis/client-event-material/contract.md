# Client material impact и custom shot trace gate

PASS247: два полных тела original client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360, REA/Ghidra12.1.4 C и native ASM. Дополнительно сохранён allocator wrapper и bounded RET40 будущего particle constructor; они не считаются новыми REVIEW. Jump tables сохранены как данные. Addresses/offsets hex, значения decimal. DLL не выполнялась. Прежнее ориентировочное имя TextureSound уточняется: локальное тело1004ea60 не вызывает EV_PlaySound, а выбирает material response и particle/streak calls; поведение ещё не разобранных callees этим не исключается.

## 0x1004ea60 — Event_ClassifyMaterialAndSpawnImpact

Классифицирует попадание по player/world texture, выбирает float response и при определённых материалах создаёт impact object/streak. Cdecl(idx,pmtrace_t* trace,src*,end*,int bulletType), plain RET; возвращает значение в x87 ST0 (Ghidra ошибочно void). Первый idx не читается. Полное normal-flow тело [1004ea60,1004f008),1448 bytes. Caller1004e5f0 явно удаляет ST0 через FSTP; тело содержит FLD response либо FLDZ. Конкретный игровой смысл response не назначается по аналогии с SDK.

Сначала параметры A/B/C=(20,50,10); bulletType13→(35,65,7),14→(30,60,15),остальные сохраняют default. Эти float32 значения позже передаются constructor, не считаются доказанными единицами скорости/размера без разбора callee. Src/end pointers сохраняет до классификации. EV_IndexFromTrace(trace)[event+20] получает один argument, не security cookie из Ghidra.

Материал BL первоначально0. Если полученный signed entity index>=1, вызывает GetMaxClients: index<=max→ASCII F; иначе остаётся0. Положительные неплеерные entity не проверяются через texture. Если index<1 и равен0, вызывает EV_TraceTexture(trace.ent,src,end)[event+4c]. Отрицательный index сразу сохраняет material0 без texture/maxclients. NULL texture также0. Далее всегда EV_GetPhysent(trace.ent)[event+24], даже для material F/0 и даже если потом effects не нужны.

Для non-NULL texture сначала копирует всю NUL-terminated строку в local64 `[ebp−50..−11]` без bound. Если первый byte '+' или '−', выбирает pointer+2; native НЕ переписывает первый byte строкового буфера, несмотря на декомпиляцию. Затем пропускает ровно один leading byte из '{','!','~',' ' по новому pointer. Нет цикла пропуска всех prefix characters. Копирует остаток во второй local64 `[ebp−90..−51]` тоже без bound; ПОСЛЕ копирования пишет NUL по +12 (`ebp−84`). Передаёт второй buffer в10012340,результат AL становится material. Поэтому truncate12 не делает предшествующую копию bounded. Малые/повреждённые texture names с '+'/'−' без второго byte могут читать остатки local memory; guards длины нет. Нормализация регистра/поиск material table относятся к10012340 и здесь не заявляются восстановленными.

Material dispatch: MOVSX BL→ECX,−'D',unsigned range<=19,20-byte map1004f030 и10 DWORD targets1004f008. Отдельно проверены все256 byte values; неизвестные/lowercase/high-bit chars идут в default, сами не конвертируются в uppercase. Response записывается до physent guards; отсутствие объекта не меняет выбранную величину.

| Material byte | Float response | Local effects, только physent!=NULL и solid+60==4 |
| --- | --- | --- |
| D,U | 0.1 | нет |
| F | 0 при bulletType5, иначе0.2 | нет |
| G | 0.5 | нет |
| J,K | 0.2 | нет |
| M,V | 0.3 | white impact object |
| S | 0 | нет |
| T | 0.2 | streak + white impact object |
| W | 0.2 | brown impact object |
| остальные, включая0 | 0.6 | streak + white impact object |

Таблица описывает реальные byte cases, не заменяет ещё не разобранную карту texture→material. Значения0.1/0.2/0.3/0.6 округлены до соответствующих float32 immediate; это не x87 double constants. В F/type5 ранний FLDZ идёт к общей epilogue без particle branch. Для прочих cases итоговый FLD берёт response из `[ebp−98]`.

Streak (T/default brush): кеширует pEfxAPI; вызывает RandomLong(1,2), затем кешированный pEfxAPI+a8 R_StreakSplash(&trace.endpos,&trace.plane.normal,5,randomResult,200.0f,−50,50). В RandomLong передаются только1,2: дополнительные значения из Ghidra лежат на stack для позднего R_StreakSplash. Random не clamp; count целиком передаётся engine. Streak выполняется ДО object allocation и не отменяется при allocation failure.

Object path вызывает100b44cb(0xac), storage pointer EDx; native wrapper100b44cb имеет allocation/retry/failure tails, полный CRT/throw behavior отдельно. Caller всё равно содержит NULL branch: если returned0,пропускает construction и передаёт0 в manager10094000; это не утверждение, что allocator реально возвращает0. Если non-NULL, ECX=storage и10093e20 получает64 bytes stack values: by-value position3,normal3,затем floats(0.8,secondary,A,B,10,20,C,R,G,B). Для M,V,T/default secondary0.1,RGB(1,1,1). Для W secondary0.2,RGB(0.4,0.27,0.14). Значения цветов приведены decimal с float32 rounding; callback field meanings/constructor lifetime остаются отдельным contract. Bounded native RET40 подтверждает callee cleanup64 bytes; нельзя подменять эти аргументы двумя vector pointers.

После construction либо NULL branch вызывает thiscall10094000 с ECX10556b90 и одним stack argument=result construction/0; перед вызовом local unwind state устанавливается−1. EAX результата manager игнорируется,возвращается выбранный float response. Ни один local branch не освобождает allocation на обычном пути. Native SEH handler101347fe,states0..4,security cookie10190600/100b42c0 сохранены в ASM; полный unwind cleanup,throw paths и ownership между10093e20/10094000 ещё не доказаны. Они не объявлены восстановленными по normal caller.

Нет прямого EV_PlaySound,выбора WAV или вызова10057d40 в этом теле. Сходство с SDK EV_HLDM_PlayTextureSound не позволяет перенести SDK audio branch. Текущее значение r_decals эта функция тоже не читает. Particle constructor/manager и engine effects остаются зависимостями.

## 0x10057d40 — CustomShot_TraceGateAndCopyPose

Фильтрует trace для custom surface helper и передаёт позицию/нормаль по значению в10057da0. Cdecl(pmtrace_t* trace,char*name,int flags), plain RET; meaningful return не задаёт. Полное тело [10057d40,10057d9f),95 bytes. Прямой caller1004e890 передаёт name="shot",flags0 даже при r_decals0; этот wrapper имеет собственные дополнительные ограничения.

Порядок gates: trace.ent+30 должен быть0; затем trace.allsolid+0 должен быть0; затем fraction+10 НЕ должна ordered-equal1. UCOMISS/LAHF/TEST44/JNP пропускает при1,но NaN не даёт equality (при masked FP policy) и проходит. Fraction<1 не требуется,поэтому значения>1 также проходят. Никакой проверки inwater/startsolid/physent,lookup entity или r_decals/name!=NULL здесь нет. Это ровно world-index gate; конкретную поверхность/состояние world model обрабатывает10057da0.

При разрешении копирует trace.endpos(+14/+18/+1c) и plane.normal(+20/+24/+28) на stack как два vec3 по значению, затем name и flags. Полный call frame10057da0:8 DWORD/32 bytes,порядок(pos.x,pos.y,pos.z,normal.x,normal.y,normal.z,name,flags). Копирование через integer MOV сохраняет float bit patterns без нормализации/арифметики. После call ADD ESP20. Args pointers trace иname не копируют строку; name pointer forwarded as-is. Обычная ветвь не пишет ни в trace,ни в глобальные buffers. Реальное построение геометрии,пул decals и cvar gate10057da0 требуют следующего полного разбора.

# Очередь после PASS247

Уточнены две связи PASS246:1004ea60 — material/particle response без прямого audio;10057d40 — world trace gate,за ним10057da0. Следующие bodies10012340 texture classification,10093e20 impact object constructor,10094000 manager acceptance,10057da0 custom decal creation. Также открыты allocator/exception internals и engine callbacks. Полный звук материалов/полная отрисовка shot не объявляются восстановленными. Предыдущие server/camera/temp-entity очереди сохраняются.

Replay: python analysis/client-event-material/capture.py,write_notes.py,verify.py. Static byte/REA/SHA validation,SDK layouts/API,compact material map,constructor/streak/custom-shot stack arguments,normal response cases,texture prefix/truncation model и world-trace gate. Bounds/exception/runtime guarantees шире доказанных native тел не заявляются.

Проверка PASS247: independent PE mapper сравнил451 строк машинных bytes,44 прямых branch и12 direct calls;REA подтвердил полные границы двух тел. Отдельный ограниченный interpreter следует native normal-flow инструкциям с явно подставленными external callbacks:6144 material/bullet/physent/allocation combinations,14 index/NULL-texture cases,11 корректных texture strings,72 world-trace gate cases;1 132 596 executed model steps. Проверены64-byte constructor arguments,7-argument streak call,32-byte custom-shot copy,stack balance и сохранение float bit patterns (включая NaN payload/−0). Это статическая модель выбранного instruction subset,не запуск DLL и не проверка runtime equivalence;SEH/CRT failure policy и тела mocked callees открыты.
