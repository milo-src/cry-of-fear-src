# PASS256 — texture probe/cache and existing material-chain reconciliation

Original client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Static analysis only, no DLL execution, game/resource changes or implementation. Three newly captured complete bodies; previously reviewed parser1006a420 and material attachment10069410 are supporting evidence, NOT new REVIEW or new C files. Full unchanged Ghidra C and raw PE-checked assembly are retained.

## 0x100692d0 — Texture_ProbeRgbTgaHeaderAndLimits

Проверяет доступность GL и часть TGA header, возвращая EAX1 при type2/depth24 и допустимых размерах; на отказе возвращает0. Cdecl(pathPointer),plain RET, полный диапазон[100692d0,100693ce),254bytes. Это проверка header, не загрузка пикселей/GL-текстуры. Прямой caller в сохранённой .text выборке не найден; фактическая достижимость и indirect callers не установлены.

Сначала10053c70 с ECX101be5f8 (из прежнего контракта GLManager ready iff status+214==2). При0 не читает path и не загружает файл. Иначе COM_LoadFile101b2744(path,5,&localLength), localLength предварительно0. NULL→0. Ненулевойbuffer: проверяет byte+2==2,byte+10h==24; затем glGetIntegerv101be6b8(GL_MAX_TEXTURE_SIZE=0D33h,&localMax). Width unsigned16+0Ch иheight unsigned16+0Eh должны каждый быть<=signedGLmax и принадлежать множеству16,32,64,128,256,512,1024. Rectangular размеры разрешены, общей проверки количества пикселей нет: например1024×1024 проходит приGLmax1024. Это отличается от полной загрузки10069630 с её пределом262144пикселей.

При любой проверочной ошибке после получения buffer вызывает COM_FreeFile101b274c(buffer) и возвращает0. На успешной ветви100693a8..100693b3 COM_FreeFile НЕ вызывается: возвращает1, исходный pointer не сохраняется вне localESI. Следовательно, локально видна асимметрия освобождения; реальная утечка/время жизни engine allocation и достижимость вызова не проверялись. Размер файла localLength нигде не сравнивается, pixel payload/IDLength/descriptor/palette не читаются. Нельзя использовать функцию как полную валидацию TGA. Внешние engine callbacks cdecl; glGetIntegerv stdcall с callee cleanup8, что подтверждается native stack balance.

## 0x1006a1f0 — Texture_LoadExactPathCache256

Ищет текстуру по точному пути либо загружает её через10069630 и сохраняет в cache из256записей. Cdecl(pathPointer,loaderMode,clamp), EAX=storedID либо0,plainRET. Полное тело[1006a1f0,1006a30c),284bytes. Это отдельный cache104e8158/count104e8154, не detail linked list104e1148 и не decal128cache10058fc0.

Если signedcount>0, перебирает записи stride44h(68): name+0,ID+40h. Raw NUL сравнение case-sensitive, первое полное совпадение. Count перечитывается после каждого несовпадения. Hit возвращаетID без проверки на0; mode иclamp не входят вkey, loader/GL параметры повторно не вызываются. Поэтому одинаковыйpath с другимmode/clamp использует первый успешный результат. Нет отдельной привязки textureID при hit в этом теле.

После полного поиска отказ поcapacity происходит ТОЛЬКО если searchIndex==256. Припервом отказе1007d400("Error: LoadCacheTexture failed: MAX_CACHED_TEXTURES exceeded!\n"), затем104ec558=1; последующие отказы молчат. Hit приполномcache по-прежнему разрешён. Проверки>=256 нет; повреждённыйcount>256 может привести к обходу/записи за номинальным массивом. Count<=0 пропускаетпоиск, slotIndex остаётся0; increment приуспехе изменяет текущийglobalcount, не устанавливаетindex+1. Это описание native прианомальномstate, не утверждение игровойдостижимости.

Miss:10069630(path,loaderMode,existingID0). Его EAX записывается в slot.ID ДО тестауспеха. ID0→return0, name не копируется,count не увеличивается, следующаяпопытка снова вызываетloader. НенулевойID→неограниченный NUL-copy path вslot.name, затем++count. В64-byte поле имя длиной64 перезаписываетNUL младшийбайт ранее сохранённогоID; более длинныеимена также портятID/соседнююпамять. Нет strlen/cap guard. Возвратчитает ID изслота ПОСЛЕкопирования и последующихGLcallback, поэтому это можетбыть не исходныйloader EAX.

Только для новойуспешнойзаписи иclamp!=0 вызывает glTexParameteri101be738(TEXTURE_2D=0DE1h,WRAP_S=2802h,CLAMP=2900h),затем WRAP_T=2803h. Обаstdcall,callee cleanup12. Это старыйGL_CLAMP, неCLAMP_TO_EDGE; здесьнетglBindTexture иэто действует на текущуюbinding, оставленнуюloader. Count опубликован ДО этихвызовов. ID повторночитаетсяпослеобоих. НетlocalGLerrorcheck,delete,reset илиrollback. Одинobserved прямойcallsite1005ce6d установлен lookup в .text; полныйcaller/lifetime не добавлен этой карточкой.

## 0x100630e0 — TextureMatrix_SetIntegerDetailScale

Устанавливает матрицу текстурных координат выбранного texture unit из двух signed int масштабов. Cdecl(unitIndex,scaleU,scaleV), plain RET; meaningful integer return не установлен. Полное тело [100630e0,10063148),104 bytes. Этот недостающий consumer подтверждает семантику metadata, проходящих из detail table через1006a030 в material+20h/+24h.

Порядок вызовов: glActiveTextureARB101be764(GL_TEXTURE0=84C0h+unitIndex,32-bit wrap); glMatrixMode101be6d4(GL_TEXTURE=1702h); glLoadIdentity101be6cc(). Затем проверяет scaleU!=0 и scaleV!=0. Только если оба ненулевые, CVTDQ2PS преобразует signed int32 во float32 и glScalef101be700(float(scaleU),float(scaleV),1.0f). При одном нуле масштабирование целиком пропускается, оставляя identity, а не обнуляя одну ось. Отрицательные масштабы разрешены; clamp, abs, reciprocal и ограничение величины отсутствуют. Float rounding для больших int не сохраняет все биты исходного числа.

Всегда завершает glMatrixMode(GL_MODELVIEW=1700h). Старую matrix mode, прежнюю texture matrix и active unit не восстанавливает; unit validation, capability check, NULL-dispatch guard и GL error check отсутствуют. Все GL calls stdcall: callee cleanup4/4/0/12/4, если масштабирование выполняется. SDK/dispatch identities взяты из прежних bootstrap/capability контрактов и проверены в независимых fixtures. Это состояние OpenGL, не изменение геометрии, поверхностей или игровых ресурсов.

# Existing parser → detail resolver → material owner bridge

The saved catalog already contained1006a420,10069410,100693d0,1006a6f0 and the frame-marker/reset paths. The PASS255 residual queue was too broad: those whole functions are not unreviewed. This packet links their prior evidence to the newly resolved helpers without increasing their counts or changing hash-pinned historical notes. See material-bridge.md for the second analyst's complete attachment audit. The current WORKBOARD supersedes only the closed residual questions.

Known parser1006a420 reads four tokens: requestedName,detailResource,integerU,integerV. Calls100f9a9c (Ghidra _atoi) produce the two raw32-bit fields+30h/+34h. Their role as integer UV scales is confirmed by new100630e0 and existing renderer call sites; this packet confirms storage, forwarding and scale conversion, not every renderer use or complete CRT conversion. The full atoi implementation, overflow/locale behavior and engine tokenization remain outside this packet.

Native parser: resetscount first, obtainslevelname, unboundedcopies into256-byte local, logs, rejectsemptyname withEAX0. Then unsigned(length−4)>=256→rangefailure100b4bae; otherwise truncateslast4bytes and appendsliteral"_detail.txt" includingNUL. It does not check the removedextension actually equals.bsp. Bounds check occurs aftertheinitialcopy anddoesnotboundtheappendedsuffix. COM_LoadFile(path,5,NULL) failurelogs andreturns0. Onfileload itresetscount again andparsesfourtokens perrecord; anyNULLparserresult breaks tofree originalfile/return1, so a truncatedtail canretainearlierrecords andstillreport1. Ghidra VOID signature omitsreturnvalues. Full parsing/length fixture execution is not claimed here: complete native/C were read and byte-pinned, selected fields/calls checked.

Each parsedrecord runsbothatoi conversions beforecheckingnames. Names allowed length<=16 and<=32. AcceptedrequestedName isNUL-copiedfirst,resourceName next,thenintegerfields. Exactly16-byte requestedname hasterminator overwritten byresourceName'sfirstbyte; exactly32-byte resourceName hasterminator overwrittenbyfirstintegerlowbyte. Thus parser'slength checksdo notguaranteeNUL inside nominalnamefield. Noadditionallengthcheck inresolver1006a030 orowners. Rejectinglongnames logs anddoesnotincrementcount; loop continues. On512successfulrecords logs"Too many entries" eveniffileendedexactlythere, thenfrees/returns1. Capacity countsacceptedrecords, notalltokenrecords.

Nativeattachment10069410 callsparserfirst, thengetsent0/worldmodel anditeratesmodel textures. For each eligibletexture itzeroesdetailID/scales locals andcalls1006a030; ignoresEAX. Itthenlooks upsecondowner10069ef0. Normal/gloss/glosshi areloadedonlyonowner miss. Finalfieldwrites occurfornewandexistingowners: material+14h=detailID,material+20h=table+30h,material+24h=table+34h; then texture+2Ch=material,texture+24h=−666. This closesPASS255 rawmetadata/secondownerfield linkage. Itdoesnotproveallaliaswriters orGLresource lifetime. Fullnative audit andrestrictions areinmaterial-bridge.md.

# Verification and limits

verify.py pins completeREA C,binarydigest,exactbodyboundaries,allASMbytes,SDKandoriginalGLdispatchmapping,directbranches andsemanticcheckpoints. native_tests.py interprets the probe/cache bodies and checks713probe/43cache scenarios; scale_verify.py adds1159scale cases. Both use explicit GL/engine/known-loader mocks. This isboundedstaticinstruction verification,notDLLexecution orvisual/runtimeequivalence. Priorfunctions aresupportonly,notrecounted. Historicalcontracts/notes remainimmutable.

# Remaining queue

- Genericcache reset/invalidation/contextlifetime, indirectprobeusers, actualengine allocation semantics andallaliaswriters.
- Fullatoi internals/tokenizerlimits onlyasneededforfidelity; exactUVconsumer arithmetic separately ifnotalreadyincatalog.
- Customdecal serverwriter andviewglobalproducer; particle/server pendingbacklog.
- Marker104cdd44 reset/increment andHUD/frame pathsalreadyin graphics/surface-flag-producers.md and renderer-bootstrap-contract.md; do notleaveentireproducerfunction asunknown. Residualalias/lifetime questions remain separate.
