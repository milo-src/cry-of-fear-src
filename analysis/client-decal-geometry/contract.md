# Client decal geometry and two-head teardown

PASS253. Static reverse of four complete original client.dll bodies; SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. REA/Ghidra12.1.4 C retained unchanged after newline normalization; native bytes govern ABI and comparison discrepancies. Addresses/offsets hex. Proposed semantic names are not recovered source symbols. No original DLL execution, resources or game implementation changes. Historical contracts remain pinned; this packet resolves parts of their explicit queues.

## 0x100587d0 — CustomDecal_DrawVisibleRecordClipped

Рисует одну запись custom decal, если surface отмечена текущим frame marker, повторно отсекая исходный полигон четырьмя плоскостями. Cdecl(record*), plain RET; EAX=1 после glEnd, EAX=0 при marker mismatch или final clip count0. Полное тело[100587d0,10058cb5),1253bytes. REA ошибочно объявляет void и теряет оба полезных return; они нужны счётчикам success в100586c0 из PASS252.

Record32bytes: +0 surface*, +4/+8/+c position float3, +10/+14/+18 normal float3, +1c descriptor*. Сначала сравнивает DWORD[surface+0] с global104cdd44. Marker mismatch возвращает0 до basis,descriptor,geometry,GL. Указатели record/surface не проверяются. Название marker как текущей видимости — вывод из сравнения и pipeline; producer/global lifetime отдельно, это не самостоятельная camera/frustum trace.

На проходящей ветке10058e40(normal XYZ BY VALUE,&basisB,&basisA),5DWORD/20bytes cdecl. Body basis здесь не разобран: нельзя объявлять его нормализованным, unit-length или равным particle100943d0. Descriptor +0=textureID,+4=signed W,+8=signed H; +cscale здесь не читается. Вычисляет position projections на basisA/B, с float32 rounding каждого MULSS/ADDSS. Полигон берёт из[surface+24]; signed count=[poly+8], XYZ изpoly+10 со stride1c(7floats), остальные атрибуты не копирует. Повторно читает count в copy loop и перед первым clip call. Не проходит linked polygons; использует только этот poly pointer.

Две local vec3 buffers по64 элемента: A=EBP−304,B=EBP−604,между ними300bytes. Число вершин НЕ ограничивается64; копирование и возможное увеличение результата clipping не защищены. Схема соответствует10057da0 selection из PASS248,но clip result там служит допуском,а здесь непосредственно рисуется.

Четыре этапа выполняются всегда после marker gate, даже если предыдущий вернул0: (A→B,normalA,point=P−W*A); (B→A,−A,P+W*A); (A→B,Bbasis,P−H*Bbasis); (B→A,−Bbasis,P+H*Bbasis). Каждый count EAX подаётся следующему. Plane points получает native known10094770(P,floatSignedDimension,basis,out); integer NEG выполняется ДО conversion signed32→float32, включая wrap INT_MIN. Negative plane normals умножаются на−1.0,а не меняются XOR-mask. Clipper ABI9DWORD/36bytes=(in,count,normalXYZ byvalue,pointXYZ byvalue,out); caller ADD ESP24h после каждого.

Если последний count==0,return0 и нет texture/GL. Любой ненулевой count проходит; для искусственного negative count будут bind,glBegin/glEnd без vertex loop иreturn1. На нормальных bounded входах реальный clipper возвращает неотрицательное число. Порядок: known texture-binding helper10060e10(GL_TEXTURE0_ARB=84c0,descriptor.textureID); glBegin(GL_POLYGON=9); для каждой вершины glMultiTexCoord2fARB(84c0,u,v),glVertex3fv(&vertex); glEnd;EAX1. GL dispatch cells101be648/101be770/101be74c/101be6a0 доказаны pinned native/optional maps. GL functions имеют stdcall cleanup; texture helper cdecl. Не заменять на GL_TRIANGLE_FAN или TexCoord2f без texture unit.

UV: u=0.5*((dot(A,V)−dot(A,P))/float(W)+1); v=0.5*((dot(B,V)−dot(B,P))/float(H)+1). Position dot вычисляет (x*A.x+y*A.y)+z*A.z; vertex dot (y*A.y+x*A.x)+z*A.z,с отдельным rounding32 на каждом шаге. No clamp,zero-size guard,scale multiplier,bias or world→model transform. При W/H0 division может дать inf/NaN под masked SSE,но реальные geometry outcomes зависят clipper/basis. Тело не включает blending/depth setup или restore: это driver100586c0;texture helper already ASM-reviewed вclient-queue,не новая неизвестная функция.

## 0x100579c0 — DecalPolygon_ClipSingleOutsideRun

Отсекает полигон по положительной стороне плоскости с особым обходом одного внешнего участка; cdecl9DWORD, EAX=число выходных вершин, plainRET. Полное тело[100579c0,10057cb9),761bytes. REA void и потерянный tail counter нельзя использовать как исходный ABI. Аргументы in*,signed count,normalXYZ BY VALUE,anchorXYZ BY VALUE,out*; caller cleanup36bytes.

При count<=0 возвращает0,не разыменовывая input/output. Иначе считает distances d=((y−anchor.y)*ny+(x−anchor.x)*nx)+(z−anchor.z)*nz с scalar SSE float32 stages. Scratch64float EBP−104..EBP−8; cap64 НЕ проверяется,65-я запись попадёт в cookieEBP−4. Выбирает ПОСЛЕДНИЙ индекс с ordered d>0 через COMISS/CMOVA. Никакого epsilon/normalization. Нет положительного pivot→return0 безoutputwrites: полностью coplanar polygon тоже отбрасывается.

Копирует pivot и последующие cyclic строго положительные вершины до pivot либо первого nonpositive/unordered. All-positive выход начинается последней входной вершиной. На первой строго отрицательной вершине добавляет пересечение предыдущего ребра через10058d20; на0 или NaN копирует вершину rawXYZ. Затем пропускает один подряд идущий строго отрицательный участок. Если первая после него вершина строго положительная,а предыдущая строго отрицательная,добавляет второе intersection. После этого ВСЕ оставшиеся вершины доpivot копирует без проверки distance. Это не универсальный Sutherland–Hodgman с обработкой всех выходов/входов.

Например distances[+,-,0,-,+] приводят к pivot4,copy4,copy0,intersection0→1,copy2,copy3; второй отрицательный участок остаётся. [+,-] даёт три вершины:positive и два геометрически совпадающих intersections (результаты float32 двух направлений могут различаться); duplicate suppression нет. [+,+,+] даёт2,0,1. Tail-copy nativeINCEDI10057c68 участвует в EAXcount,хотя декомпилятор его удалил. Обе helper returns игнорируются,но helper доказанно пишет три компонента на обеих normal-return ветках.

При masked invalid COMISS NaN не проходит strictpositive/strictnegative,останавливает оба scan и может копироваться как boundary. REA float comparisons местами не сохраняют unordered behavior. Это НЕ обещание поведения при unmasked exceptions,FTZ/DAZ или повреждённом stack. Inputs/outputs не имеют NULL/capacity checks; результат может потребовать n+1 vertices даже для valid convex polygon. In-place input==output небезопасен: distances уже сохранены,но координаты читаются после cyclic output writes и могут быть overwritten. Caller двумя64buffers не добавляет отдельной защиты от роста.

## 0x10069eb0 — RendererOwners_DestroyTwoGlobalHeads

Освобождает две nonnull global heads через разные thiscall helpers и общий release wrapper; cdecl(void),plainRET,значимый return не установлен. Полное тело[10069eb0,10069eeb),59bytes. Это первый callee1005fec0 из PASS252; роли двух owners и внутренние destructors ещё не установлены.

Читает104e1148 вESI;nonzero→ECX=ESI,call10069290(),затем100b42a4(savedHead,28h). Только ПОСЛЕ обоих вызовов читает104e114c;nonzero→ECX=ESI,call100692b0(),затем100b42a4(savedHead,2Ch). Pointer для release сохраняется вESI черезdestructor,а второйglobal намеренно перечитывается после первого освобождения. Поэтому возможные side effectscallees нельзя заменить заранее снятым snapshot двухheads.

Сам wrapper globals не обнуляет,не делает GL deletion и не сбрасывает счётчики; это не доказывает отсутствия таких side effects внутри callees. Размеры28h/2Ch передаются как второй DWORD,но known100b42a4 wrapper игнорирует size и передаётpointer дальшеallocatorrelease; нельзя утверждать,что освобождается только40/44bytes. Повторный вызов при неизменных staleheads снова передастихdestructors; idempotence не установлена. Нельзя называть эти списки decaltexture cache без нового ownership evidence. Следующие10069290/100692b0 иwriters104e1148/104e114c вочереди.

## 0x10058d20 — DecalEdge_IntersectPlaneOrZero

Вычисляет пересечение линии через A,B с плоскостью(normal,anchor),или записывает нулевой вектор при нулевом знаменателе. Cdecl5pointers(A,B,normal,anchor,out),plainRET; native возвращаетout вEAX через обе normal-return ветки,callerclipper игнорирует его. Полное тело[10058d20,10058df4),212bytes; knownVectorMA10094770 переиспользован как73bytes support,не пересчитан новойфункцией.

Delta=B−A сохраняется в local vec3. Denom=(delta.x*nx+delta.y*ny)+delta.z*nz,NUM=((anchor.y−A.y)*ny+(anchor.x−A.x)*nx)+(anchor.z−A.z)*nz,все этапыscalarfloat32. Если ordered denom==±0,пишет rawDWORD0 во все3outкомпонента. Иначе t=NUM/denom,call10094770(A,t,&delta,out),который пишетA+t*delta отдельнымиMULSS/ADDSS. No epsilon,normalization или clamp t∈[0,1]; это пересечение бесконечнойлинии,а попаданиеотрезка гарантируетсятолькоcallerпредусловиями.

UCOMISS/LAHF/TEST AH44/JNP отделяет orderedzero отunordered; приmaskedFP NaNdenom проходитdivision иpropagation,а неzerofallback. Знаменательможетстать0послеfloat32rounding; математическаяnonparallel линияэтомунепротиворечит. Дляобычныхfiniteparallel/coplanar inputs выбираетzeroout,неAилиB. Передпервойзаписьюout уже прочитанывсеnormal/anchor/B иdelta; knownVectorMA читаетA покомпонентно,поэтому exactout==A допустимдляэтоговыражения,но arbitraryoverlappingbuffers отдельноне гарантируются. FPexceptionpolicy иruntime inputs остаютсяза рамкамиstaticfixtures.

# Queue and verification boundary

Next:10058e40 decal basis (notparticlebasis),10069290/100692b0 owner destructors andheadwriters,104cdd44 frame-marker producer andouter lifecycle. Texture-binding10060e10 already has ASM contract inclient-queue; do not recount as untouched. Previous world/particle/server queues remain. No whole-renderer or original-source reconstruction completion claim.

Replay:capture.py,write_notes.py,verify.py. Independent PE/raw-byte checks,REA provider boundaries/normalizedC,all directtransfers,GLdispatch/enums,scalarinstruction subset fixtures. Original DLL neverexecuted;GL/unknownbasis/destructors/allocator calls explicitlymocked. Nested clipper/intersection/knownVectorMA use actualcaptured instructions in boundedfixtures. Floatingpointfixtures model round-to-nearest binary32 andmasked exceptions,not hardwareMXCSR fidelity. Secondanalyst independentlyreviewedclipper/teardown and implementedindependentgeometryfixtures;primarydraw authorreviewed. See verify output for currentcase/stepcounts; no visual verification claimed.
