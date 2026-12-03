# Decal basis, registration and renderer owner chains

PASS254. Six complete original client.dll bodies, SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. REA/Ghidra12.1.4 and original native bytes retained. Static analysis only: the DLL was not executed, game code/resources were not changed. Addresses and offsets are hexadecimal. Semantic names are proposals; known normalizer and outer teardown are support, not new functions. Historical packets are preserved.

## 0x10058e40 — DecalBasis_BuildTwoNormalizedCrossProducts

Строит два касательных вектора декали из normal N, нормализуя оба результата отдельно. Cdecl(N.x,N.y,N.z,V*,U*), пять DWORD, plain RET; meaningful integer return не установлен. Полное тело [10058e40,10058f46), 262 bytes. U — второй output pointer (basisA в PASS253), V — первый (basisB). Порядок и знаки не совпадают с произвольно выбранным tangent basis.

Сначала записывает три +0 в V. Если N.x и N.y одновременно ordered ±0, выбирает seed=(1,0,0) и пишет V.x=1; иначе seed=(0,0,1), V.z=1. При masked invalid NaN x или y ведёт во вторую ветку через UCOMISS/LAHF/TEST44/JP. Проверяется точный zero, без epsilon или сравнения величин компонентов; вход N.z не влияет на выбор seed.

Вычисляет U=N×seed тремя scalar MULSS/SUBSS, включая умножения на0; затем known100947c0(U). По нормализованному U вычисляет V=N×U и снова100947c0(V). Оба x87 return lengths явно снимаются FSTP ST(0); stack аргументы двух вызовов очищаются одним ADD ESP8. Не объявлять V=U×N: знак будет обратным. Для N=(0,0,1): U=(0,1,0),V=(-1,0,0); для N=(1,0,0): U=(0,-1,0),V=(0,0,-1). Для конечного ненулевого N без overflow/underflow получаются единичные перпендикулярные U/V и U×V в направлении N.

Входная N не нормализуется и не изменяется при обычных раздельных output buffers. Known normalizer сначала считает x²+y²+z² с округлением float32, расширяет сумму до double, делает SQRTSD и сужает длину доfloat32. При ordered length0 оставляет вектор как есть; иначе умножает сохранённые компоненты на float32(1/length). Поэтому большие/малые N не гарантируют единичный результат: в fixtures N порядка1e30 даёт zero basis из-за overflow length, порядка1e-30 — tiny U и zero V из-за underflow. N=0 даёт нулевые векторы. NaN/Inf распространяются через фактические умножения, в том числе0×Inf, а не упрощённые алгебраические формулы.

Pointer/capacity/finite/alias checks отсутствуют. При V==U второй расчёт перезаписывает первый output; все три U компонента загружены перед записью V, поэтому для точного совпадения указателей итог соответствует V, отдельный U теряется. Произвольное перекрытие output с normal stack arguments не обещается безопасным. Exception policy, FTZ/DAZ и точность аппаратного SQRTSD вне static fixtures. Known normalize имеет fallback100f84f0 для ordered negative sum; нормальная сумма квадратов туда не попадает, этот callee не пересчитан и не объявлен разобранным.

## 0x10058f50 — Decal_RegisterCommandsCvarsAndMessage

Регистрирует две команды, две cvar и один user message handler. Cdecl(void), plain RET; полное тело [10058f50,10058fb2),98 bytes. EAX после возврата сохраняет результат последнего pfnHookUserMsg, без локальной нормализации; REA объявляет void. Entry points обработчиков передаются engine, а не вызываются здесь.

Точный порядок: pfnAddCommand("pastedecal",10059500); pfnAddCommand("decalsclear",100586a0); pfnRegisterVariable("gl_customdecals","1",0)→global101bf360; pfnRegisterVariable("gl_decalstatus","0",0)→global101bf364; pfnHookUserMsg("customdecal",10059450). API cells101b264c/101b2640/101b2650 сверены с cl_enginefunc_t. Все callbacks здесь cdecl, аргументы пяти calls остаются на stack до единственного ADD ESP30h (48 bytes).

101bf360 записывается после возврата первого RegisterVariable и до вызова второго; 101bf364 — после второго и до HookUserMsg. Поэтому второй callback видит новый customdecals pointer и прежний decalstatus, последний — оба новых. Возвращённый NULL также записывается, проверок успеха нет. Default значения именно строки1/0; flags0, без local archive flag или сохранения пользовательского значения. Дубликаты регистрации и конкретная политика engine остаются на стороне engine.

Нет local one-shot latch, очистки geometry/cache/owners или непосредственной обработки network message. Повторный вызов снова делает все пять registrations. Команда decalsclear привязана к уже разобранному100586a0: он обнуляет только три счётчика geometry, не освобождает эти два owner lists. Bodies10059500(pastedecal) и10059450(customdecal message), а также caller/startup lifetime остаются в очереди.

## 0x10069210 — RendererNamedPayload_PrependOwner

Инициализирует переданное storage именем и opaque DWORD payload, добавляет node в head104e1148. Thiscall ECX=this, stack(name*,payload), RET8, EAX=this; полное тело [10069210,10069245),53 bytes. Allocation, vtable setup и проверок storage здесь нет. Роль payload как GL texture ID или другого ресурса этим телом не доказывается.

Порядок: [this+20]=payload; копирование name с terminatingNUL в this+0; [this+24]=old global head; global104e1148=this. Copy не ограничен длиной и использует byte loop; ECX.CL служит временным байтом, поэтому this сохраняется вESI и именно он возвращается вEAX. Head публикуется только после завершения копирования и записи next.

Перед payload есть32bytes, safe name для сохранения payload — максимум31byte плюсNUL. При name длиной32 NUL обнуляет младший byte payload, поскольку payload записан ДОcopy. Более длинная строка может перезаписать весь payload и выйти за nominal node. Next+24 записывается послеcopy и может затереть NUL длинного имени; это не bounded strcpy. Нет dedup/name case conversion, очистки оставшихся байтов, проверки self-link/циклов или NULL. Повторное построение того же head может сделать next=this; recursive cleanup тогда не имеет защиты.

## 0x10069250 — RendererNamedOwner_PrependUninitializedPayload

Копирует имя в переданное storage и добавляет node в head104e114c. Thiscall ECX=this, stack(name*), RET4, EAX=this; полное тело [10069250,10069282),50 bytes. Отличается от10069210 offset next и отсутствием инициализации payload.

Byte copy включаяNUL начинается this+0 и не имеет bound. Затем [this+28]=old head104e114c; global104e114c=this. Поля между концом строки и next не очищаются; в частности DWORD+20/+24 для короткого имени остаются прежними. У этого конструктора нет аргументов с их значениями. Layout/назначение остальных полей требуют callers/consumers; размер строки нельзя объявлять40bytes допустимым API лишь по offset next.

Next записан послеcopy, поэтому name длиной40 теряет свой NUL в next field; более длинные имена могут выйти за node. При коротких именах сохраняются исходные хвостовые bytes storage. Duplicate names и self-link допускаются без проверки. Allocation, resource loading, ownership transfer opaque fields и destructor invocation отсутствуют.

## 0x10069290 — RendererNamedPayload_DestroySuccessors

Рекурсивно уничтожает и освобождает только последующие nodes первого списка, начиная с[this+24]. Thiscall ECX=this, stack arguments отсутствуют, plain RET; полное тело [10069290,100692ac),28 bytes. Значимый EAX return не установлен. Текущий this здесь не освобождается.

Next один раз читается вESI. ЕслиNULL — return. Иначе вызывает10069290(ECX=next), затем100b42a4(savedNext,28h). Поэтому освобождение идёт от хвоста к голове, после возврата recursive child. Сохранённый next не перечитывается из текущего объекта после release callback. Сам body не пишет next/head/payload, не вызывает GL DeleteTextures и не освобождает opaque payload отдельно.

Known outer10069eb0 из PASS253 вызывает этот destructor для head, затем release самого head с28h; его очередь теперь связана с настоящими constructor/recursive bodies. Known100b42a4 игнорирует второй size аргумент и передаётpointer allocator release. Потеря/владение отдельными ресурсами требует consumers, нельзя считать уничтожениеnode доказанной очисткой textureID. Циклы и очень длинные списки не защищены: один stack frame на node, без depth cap; globals/next после cleanup остаются stale при отсутствии внешних writes.

## 0x100692b0 — RendererNamedOwner_DestroySuccessors

Рекурсивно уничтожает и освобождает последующие nodes второго списка через next[this+28]. Thiscall ECX=this, plain RET; полное тело [100692b0,100692cc),28 bytes. Текущий this освобождает вызывающий код, а не этот body.

NonNULL next сохраняется вESI, передаётся рекурсивно100692b0 черезECX; после возврата вызывается100b42a4(savedNext,2Ch). Порядок tail-first, без очистки next/global104e114c, проверки cycles или явного освобождения полей+20/+24. Отличия от10069290 — next offset28 и передаваемый release size2C. Идентичность control flow не означает одинаковую семантику payload.

Known10069eb0 завершает освобождение второго head после этого destructor и читает global104e114c только после полного освобождения первого списка. Native-subset integration проверяет оба настоящих recursive bodies внутри настоящего outer wrapper; allocator release остаётся явным mock. Его искусственные изменения второго head показывают caller read order, а не заявляются поведением реального allocator.

# Queue and verification boundary

Next:10059500 pastedecal command,10059450 customdecal user message, consumers/callers10069ef0/1006a0f0 of named owner chains (confirm exact entries before capture), producer104cdd44 and outer startup/teardown lifetime. The previous basis/destructor/head-constructor queue is closed locally; names/payload resource roles are not guessed. Existing particle/server queues remain.

Replay:capture.py,write_notes.py,verify.py. Independent PE/raw-byte mapping, retained REA boundaries/C, all primary direct transfers, SDK API slots and literal strings. Actual basis and known normalizer instructions with bounded binary64 sqrt and x87-return model; actual constructor/recursive/outer-cleanup instructions with explicit engine/allocator mocks. No DLL execution, visual validation or recovered compiling-source completion claim. Independent analyst implemented basis/normalizer fixtures; author reviewed registration and owner chains. Exact fixture totals are emitted by verify.py.
