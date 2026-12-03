# Decal geometry pools, pending replay and draw driver — PASS252

Static reverse of pinned original client.dll. Five newly captured full native/REA bodies, plus two already-reviewed release bodies reused as support. No game execution, builds, implementation, resource changes or runtime equivalence claim. Current packet resolves the geometry allocator/replay/driver dependencies left in PASS248/251; per-record draw and first teardown callee remain open.

## 0x10057950 — DecalDynamicPool_ReturnNextSlotAndAdvanceRing

Возвращает очередную запись кольцевого пула из1024слотов, увеличивая количество действующих записей до предела и продвигая cursor. Саму запись функция не очищает и не заполняет.

ABI cdecl без аргументов, EAX=101c1368+(oldCursor<<5), plain RET. Record stride0x20=32байта (не20decimal). Count101bf348 увеличивается только если signed count<0x400. Cursor101bf350 увеличивается и заменяется0 только если incrementedCursor==0x400. Это не modulo и не clamp: уже повреждённые cursor>1023/negative и count>1024 автоматически не исправляются. Сдвиг/сложение адреса имеют32bit wrap. Нет heap allocation, очистки памяти слота или NULL failure path для нормального диапазона.

Нормальные последовательные вызовы используют physical slots0..1023, затем повторяют их; count остаётся1024. Данные прежней записи сохраняются до заполнения caller10057da0. При draw traversal100586c0 записи проходятphysical index0..count-1, а не с текущего ringcursor; хронологическая сортировка по возрасту здесь отсутствует.

36 native-model scenarios:35 комбинаций signed count/cursor boundaries и отдельная последовательность2051выдачи слота с проверкой обеих обёрток кольца. Проверяется сохранность sentinel в returned slot и отсутствие вызовов. Это поведение сохранённых инструкций, не тест игры.

## 0x10057990 — DecalStaticPool_ReturnNextSlotOrNull

Выдаёт следующую запись линейного пула до256декалей; при исчерпании возвращаетNULL без изменения count. В отличие от dynamic pool, старые записи не переиспользуются по кольцу.

ABI cdecl без аргументов, EAX=101bf368+(oldCount<<5) при signed count101bf34c<0x100, затем count++; иначеEAX0. Record stride0x20=32байта, plain RET. Нет очистки returned slot, heap allocation, wrap или проверки отрицательного count. Повреждённый negativecount проходит signedgate и вычисляет адрес до/вне ожидаемого пула. PASS248caller10057da0 проверяетNULL и прекращает создание с предупреждением о слишком большом количестве static decals.

Восемь native-model cases покрывают0/1/255/256/257 и signed границы. Совместно с PASS251 reset100586a0 теперь подтверждены значения трёх globals: dynamicCount101bf348,ringCursor101bf350,staticCount101bf34c. Reset обнуляет эти счётчики, но не память массивов и не pending queue101bf354.

## 0x10057cc0 — DecalPending_ReplayWhenWorldModelExists

Если модель world entity уже доступна, функция передаёт накопленные попадания в10057da0 и обнуляет счётчик очереди. Если модели ещё нет, записи остаются ждать следующего прохода.

ABI cdecl без аргументов, plain RET. Engine slot101b26dc=GetEntityByIndex(0), затем проверяется pointer entity+B94. СамEAXentity не имеетNULLguard. PendingCount101bf354 читается signed; при positivecount цикл начинает сrecordbase101c9368, stride0x2c=44байта. Layout: position vec3+0,normal vec3+C,name bytes+18,staticFlag+28. Это та же очередь, которую пополняет разобранный PASS24810057da0 при отсутствующей worldmodel.

Вызов10057da0 получает восемьDWORD/32байта: position.x/y/z,normal.x/y/z ПО ЗНАЧЕНИЮ, затем pointer на name внутри record иflags. Native использует два отдельных блока по12байт на стеке; ADD ESP,0x20 послеCALL. Это не два vec3-pointer. EDI index++,ESI+=44; loopbound101bf354 перечитывается ПОСЛЕ каждого callback, поэтому изменениеcount влияет на текущий обход. Upperbound256в этом replaybody не проверяется; нормальный writer имеет отдельную границу.

При наличии модели в конце count безусловно становится0, даже если исходный signedcount<=0 или consumer10057da0 не создал ни одного decal. Возвращаемый результат consumer игнорируется. Массив записей не очищается. Modelmissing не сбрасываетcount. При исключении/невернувшемся consumer завершение и сброс не доказаны.

12 native-model cases покрывают available/missing model иcounts0/1/3/256/-1, plus уменьшение/увеличениеcount callback. Проверены каждый из8DWORD аргументов, pointer смещения, порядокrecord indices и баланс стека. Consumer — explicit mock; full projection/clipping geometry не воспроизводится в этой проверке.

## 0x100586c0 — DecalDraw_ReplayThenTraverseDynamicAndStaticPools

Драйвер обрабатывает pending queue, настраивает OpenGL и последовательно передаёт записи обоих пулов в100587d0. Отдельно считает ненулевые результаты рисования dynamic/static записей. Само содержимое100587d0 остаётся следующей зависимостью.

ABI cdecl без аргументов, plain RET. Сначала сбрасывает success counters101bf358/101bf35c, затем ВСЕГДА вызывает10057cc0. Лишь после replay проверяет, что хотя бы один poolcount!=0, и cvar101bf360.value+C не ordered0. Отрицательные иNaN значения cvar проходят при masked FP policy. При обоихcount0 возвращается до разыменованияcvar. Начальный gatecount — nonzero, а loopgate — signedpositive; corruptednegative count может включить GL setup без обхода записей.

Это уточняет отключение декалей: replay стоит ДО cvar gate. При доступной worldmodel queuedrecords проходят consumer10057da0, который сам при cvar0 делаетnoop; затем replayобнуляетpendingcount. Таким образом отключённый draw не гарантирует сохранения очереди. При modelmissing очередь остаётся даже при cvar0. Это исходный порядок, не предлагаемый redesign.

Имена GL cells подтверждены ранее сохранёнными named GetProcAddress assignments вnative-gl-dispatch-map.json, enumvalues — localgl_export.h. Последовательность: glEnable(GL_BLEND=0xbe2);glBlendFunc(GL_DST_COLOR=0x306,GL_SRC_COLOR=0x300);glDepthMask(false);glPolygonOffset(-1.0f,-1.0f);glEnable(GL_POLYGON_OFFSET_FILL=0x8037);10062f10(1,0,0,0). GLdispatch Windows callee-cleanup, native10062f10 caller-cleanup16bytes.10062f10 уже разобран как supporting texture-stage-cache helper вclient-queue, отдельной C-карточки ему не добавляем и не выдаём за новую функцию.

Первый цикл передаёт100587d0(pointer) последовательноdynamicbase101c1368+32*i, второй — staticbase101bf368+32*i. По каждому ненулевомуEAX увеличивается соответствующийsuccesscounter. Counts перечитываются после каждой записи; drawcallback mutation может сократить/продлить проход. Порядокphysical ringindices не зависит отcursor101bf350. Native100587d0 caller-cleanup4bytes; его ненулевой результат здесь означает только условие счётчика, не доказанное число pixels/triangles.

В конце выключается толькоGL_POLYGON_OFFSET_FILL. В этом теле НЕТ восстановленияGL_BLEND,DepthMask,blend factors,PolygonOffset parameters или texture-stage modes. Это локальный контракт тела, не утверждение, что весь renderer навсегда оставляет неправильное состояние: внешний caller может восстанавливать его отдельно. Runtime state и driver support здесь не наблюдались.

55 native-model scenarios: комбинации0..3dynamic/0..2staticcounts сcvar0/1/-1/NaN,empty-pools безcvar dereference,pending replay при разныхgate/model условиях,physical-index иcount mutation,negative pool case. Настоящее10057cc0 выполняется вложенно; engine entity,consumer10057da0,per-record100587d0,GLиstagehelper — явные mocks. Проверяются GLargumentbits/order/stdcall stack cleanup,successcounts и отсутствие выдуманного state restore.

## 0x1005fec0 — Renderer_ReleaseAuxiliaryThenDecalGroupsAndTailGeometry

Последовательно вызывает10069eb0 и10058680, затем передаёт управление известному10061e10 tail JMP. Это связь teardown цепочки; полное назначение первогоcallee10069eb0 пока не разобрано.

Native range15bytes: CALL10069eb0,CALL10058680,JMP10061e10. REA C изображает последний вызов как обычныйCALL/return, но реальный tailtransfer не создаёт дополнительного returnframe.10058680 изPASS251 освобождает массивы/узлы групп и оставляетglobalhead без обнуления. Уже разобранный10061e10 удаляетVBO и освобождаетvertexarray/faceextras,обнуляяихowners; нельзя распространить это обнуление наdecalhead.

Четыре native-model cases с0..3group nodes используют actual10058680/10057920 вложенно, наблюдая array-first/object-reverse порядок. После последнегоJMP исполнение останавливается на10061e10 с исходным returnaddress иESP; originalgeometrycallee не исполняется повторно.10069eb0 — explicit mock неизвестной зависимости. Повторный teardown или context lifecycle не признаются безопасными без анализа внешних вызовов/первогоcallee.

# Verification and remaining work

Five primary bodies:495bytes/141objdump rows verified independently against original PE and cross-checked by second analyst. With two known cleanup support ranges:7ASM/169rows,15directbranches (one permitted external tail transfer),7directCALLs,23semantic checkpoints,one constant. All10REAqueries succeeded.115native-subset scenarios/37584steps include2051sequential ring allocations; no original target execution.

Next100587d0 per-record visibility/projected geometry/GL emission,related clipping helper candidateentry100579c0 (native prologue; confirm procedure_info before newcapture;100579e0 is inside this observed body),10069eb0 first teardown callee and outer call lifecycle. Preserve already-reviewed10057da0/10058680/10057920/10061e10 and known supporting10062f10 without recounting. Scope remains static analysis and navigation; no changes to game implementation/resources.
