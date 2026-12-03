# Client particle submission and decal-description bootstrap — PASS250

Static reverse of the pinned original client.dll. Five newly captured bodies, not reconstructed compiling source. Full primary native ranges and normalized REA C are retained; every byte, direct branch/call, body boundary and SDK API slot is checked. Five new REVIEW entries only. Previously reviewed VectorTransform and release wrapper are reused without recounting. The three-byte identity at10093fe0 and constructor RET0xc are bounded support, not completed functions.

## 0x100944a0 — ParticleCorner_TransformAndSubmitVertex3f

Угол частицы преобразуется известным VectorTransform10091790 и отправляется в engine TriangleAPI.Vertex3f. Это закрывает связь между пятью четырёхугольниками CSmokePuff из PASS249 и передачей мировых координат вершины; работа GPU здесь не восстанавливается.

ABI: cdecl(float x,float y,float z,float *matrix3x4), plain RET. Входные три float копируются в [ebp-c..-4], выход — [ebp-18..-10]. Вызов10091790(&input,matrix,&output); затем pTriAPI по global101b2750, slot+20 Vertex3f(out.x,out.y,out.z). Три DWORD аргументов трансформации не сразу снимаются со стека: они перезаписываются float-результатами, затем после Vertex3f ADD ESP,0xc. Это три скаляра, не Vertex3fv и не указатель.

Known transform10091790 уже разобран в client-studio-player. Нативный SSE выполняет умножения и сложения float32 с последовательной записью строк; первый dot складывает k1+k0, затем k2, затем translation. Подмена широким double/FMA или допущение безопасного in-place alias исходного вектора не доказаны. Caller использует отдельные input/output locals. Здесь нет установки текстуры, framebuffer, normal, blend или view matrix: они принадлежат внешнему draw path.

Проверено шесть сочетаний вершины и матрицы исполнителем сохранённых инструкций с вложенным native10091790; Vertex3f — явный наблюдающий mock. Проверяются итоговые float-биты, порядок двух вызовов, стек и восстановление EBP. Исходная DLL не выполнялась.

## 0x10094470 — ParticleManager_ClearNodesAndResetTimestamp

Очистка связного списка частиц сохраняет next до освобождения каждого узла и только затем меняет head менеджера. В конце manager+4 обнуляется даже для пустого списка. Это отдельный путь от update PASS249, где next читается после виртуального callback.

ABI thiscall, ECX=manager, plain RET. Head находится в manager+0, next — node+8. На каждой итерации current=head; savedNext=current.next;100b42a4(current,0xc);head=savedNext. Known release wrapper игнорирует второй size аргумент: нельзя трактовать это как очистку только12байт или полноценный destructor. Виртуальный destructor не вызывается. После цикла timestamp manager+4 записывается DWORD0 (float +0); view-cache flag10556b98 не сбрасывается.

Шесть длин списка проверены непосредственно и через thunk10093ff0. Mock освобождения намеренно портит node.next и требует, чтобы current оставался head во время вызова; это подтверждает сохранение next до free и публикацию нового head после free. Настоящий allocator, циклы/повреждённые ссылки и внешнее время вызова очистки остаются вне этого пакета.

## 0x10093ff0 — ParticleManager_ClearTailThunk

Пятибайтный tail JMP передаёт управление10094470 без дополнительного CALL frame. ECX и аргументы сохраняются; очистка заканчивается RET целевого метода.

Нормализованный декомпил объявляет thunk_FUN_10094470 и изображает call/return, но реальная точка входа10093ff0 подтверждена отдельным procedure_info. capture.json с actual_entry/body/evidence_id и полными portable tool envelopes не даёт каталогу ошибочно объединить thunk с10094470. Полный native range [10093ff0,10093ff5), opcodeE9 и относительный target независимо проверяются; это единственный разрешённый внешний branch в проверке primary bodies.

Соседний10093fe0 имеет MOV EAX,ECX;RET на трёх сохранённых байтах. Два REA запроса вернули nonretryable invalid_request — procedure отсутствует в текущей Ghidra inventory. Ошибки и queries_succeeded:false сохранены без исправления; роль конструктора не доказана, C/REVIEW ему не добавлены. Это локальная граница provider, не отсутствие машинного кода и не остановка всего реверса.

## 0x10059110 — DecalInfo_LoadDescriptionsAndCreateAliasGroupsOnce

Загрузчик gfx/decals/decalinfo.txt строит группы вариантов декалей с несколькими именами. Это загрузка описаний, а не воспроизведение кэша геометрии попаданий из PASS248. Логика normal path разобрана целиком; engine tokenizer, texture loader, CRT number parser, constructor ownership и SEH unwinding остаются отдельными зависимостями.

ABI cdecl без аргументов, plain RET. Gate: cvar-pointer101bf360, value+C не ordered0; GLManager_IsReady10053c70 с ECX101be5f8; loaded101cbf68==0. NaN проходит сравнение при маскированных FP exceptions. У GLManager нет аргумента cookie на стеке: это артефакт REA C. Loaded=1 устанавливается ДО COM_LoadFile, поэтому open/parse error не вызывает повторную попытку до внешнего сброса flag. Начальный log1007d4d0: "\n>> Loading decals\n". COM_LoadFile101b2744(path,5,NULL), исходный buffer сохраняется отдельно в [ebp-5e8]. NULL даёт error log1007d400 и возврат без FreeFile.

Внешний цикл сохраняет cursor начала aliases и считает все токены до token[0]=='{'. Внутренний цикл читает имя варианта в256byte buffer [ebp-110]; token[0]=='}' закрывает группу. Проверяется только первый byte, не равенство всей строки скобке. Во всех forward parse возврат NULL проверяется раньше token contents и переводит на нормальное освобождение исходного файла. COM_ParseFile не получает capacity аргумент; caller не доказывает безопасность переполнений.

До64 успешных вариантов: после имени обязательно читаются ТРИ numeric tokens в byte buffers [ebp-150/-190/-1d0] по64байта, не wchar_t несмотря на Ghidra types. Скобка в numeric позиции не закрывает группу. Затем unbounded strlen имени; length<=16 разрешено, включая0/16, >16 log и skip после уже прочитанных чисел.10058fc0(name)==0 также пропускает вариант без увеличения count. После64 caller больше НЕ читает тройку чисел единым record: каждый следующий token отдельно log/skip до'}', поэтому одна лишняя запись с тремя числами даёт четыре предупреждения. Сравнение signed JL, нормальный count находится в0..64.

Рабочий массив начинается [ebp-5d0], шаг16: textureID+0; signed halfWidth+4; signed halfHeight+8; float scale+C.100f7b50 получает byte-string и возвращает число через x87 (полный CRT parser здесь не доказан). Первые два числа умножаются на double0.5@1013c700, сохраняются FSTP QWORD и конвертируются CVTTSD2SI с усечением к нулю; третье умножается на double2.0@1013eee0 и сохраняется FSTP DWORD float32, БЕЗ integer conversion, вопреки типизации REA C. Отсутствуют clamp/проверки диапазона; masked invalid CVTT даёт0x80000000. Полная x87 extended-precision/exception политика не проверялась. QWORD scratch [ebp-5e4] перекрывает savedforwardcursor [ebp-5e0]; очередной name parse заново записывает cursor, в том числе перед обработкой'}'. Это временное переиспользование, а не независимые постоянные locals.

На'}' aliases<=0 пропускает создание. Для каждого alias заново вызывается COM_ParseFile от сохранённого начала names, БЕЗ проверки NULL результата replay. Если variants==0: warning с alias, без allocation/count. Иначе100b44cb(0x1c), SEHstate0; при ненулевом allocation ECX=obj и10057890(alias,variantCount,&workingArray), callee RET0xc подтверждён bounded native epilogue. При NULL конструктор пропускается, но created-counter ВСЁ РАВНО увеличивается. SEHstate после alias=-1. Одинаковый временный массив передаётся каждому alias; копирование/владение/связывание внутри полного конструктора будет разобрано отдельно. После alias replay восстанавливается forwardcursor после'}'.

Normal EOF/parseNULL: COM_FreeFile101b274c(originalBuffer) ровно один раз;1007d400("%d decal groups created\n",counter). Counter означает попытки создания непустых alias groups, не доказанное число успешных allocations. Незаконченная текущая группа отбрасывается, ранее созданные группы не откатываются; loaded flag остаётся1. SEH handler10134867 и cookie100b42c0 сохраняются в full native range, но исключительный путь не моделируется.

35 normal-path сценариев используют actual native control flow и общую byte-addressed stack memory. Внешние COM/GL/texture/allocator/constructor/number functions заданы явными mocks; это не наблюдение работы настоящего движка. Проверяются gate/no-retry, aliases и общий array, empty/no-alias groups, длины0/16/17, missing texture, NULL allocation counter,64-limit с пословными skips, все точки EOF до завершения группы и сохранение предыдущей группы, braces в разных позициях, представление чисел и перекрытие stack scratch. Native engine tokenization, constructor exceptions и CRT parsing отдельно не аттестованы.

## 0x10058cc0 — DecalGroup_FindFirstExactByteName

Поиск возвращает первый узел с точно совпавшим именем из списка101be940 либо NULL. Сравнение учитывает регистр и unsigned bytes; это не ограниченное16байт сравнение, не поиск текстуры и не нормализация имени.

ABI cdecl(const char *query), plain RET, результат EAX. Name начинается в node+0, next находится node+10. Внутренний strcmp-подобный цикл развёрнут по двум байтам: compare/test каждого byte до NUL, при mismatch SBB EAX,EAX;OR1 даёт знак, но внешний код использует только равенство0. Пустой список возвращаетNULL без чтения query; NULLquery при непустом списке недопустим. Нет mutation, вызовов, защиты от циклов или malformed strings.

67 сценариев native instruction model покрывают пустой список и NULLquery только при пустом списке, odd/even NUL, case, prefix mismatch, bytes80/ff, имена16bytes и приоритет первого дубликата. Это проверка сохранённых инструкций, не исполняемый восстановленный engine code.

# Verification and remaining work

verify.py: independent PE section mapping, pinned inputs, all347 objdump byte rows,37 direct branches including one confirmed tail transfer,16 direct calls,21 semantic checkpoints,3 constants,7 literals,5 full REA procedures and exact2 retained provider failures.120 scenario cases (6 corner,12 clear,67 lookup,35 loader),14116 interpreted instruction steps; target_executed=false. Independent second analyst read both loader/lookup bodies and checked899rawbytes/259rows plus constants/strings against the binary; findings about braces and overlapping scratch are incorporated. No runtime or whole-game equivalence claimed.

Next: full10057890 group constructor,10058fc0 texture loader,group-list ownership/teardown and flag reset/callers; original CRT100f7b50 where numeric compatibility matters. Distinguish10059110 config parsing from custom decal cache replay. Particle manager initialization/outer caller and engine sprite/triangle rendering remain open. Previously reviewed math helpers are not requeued or recounted. Never deploy from this static packet.
