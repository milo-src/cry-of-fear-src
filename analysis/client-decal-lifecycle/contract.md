# Decal groups, ownership and texture cache — PASS251

Static reverse of original client.dll SHA e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Five newly captured full native/REA bodies, not reconstructed compiling implementations. Already-reviewed texture-loader/formatter/lookup contracts are reused. The two short allocation/release forwarding ranges are support only and do not add REVIEW records.

## 0x10057890 — DecalGroup_ConstructCopyVariantsAndPrepend

Конструктор создаёт собственную копию массива вариантов декалей и добавляет группу в голову списка101be940. Теперь установлено владение workingArray из PASS250: каждая группа alias получает отдельный массив, а не указатель на временный стек загрузчика.

ABI thiscall ECX=this, args(name,count,variantArray), EAX=this, RET0xc. Node layout28bytes: name+0 (16байт до следующего поля), next+10, array+14, count+18. Сначала копируется имя вместе с NUL, без ограничения длины. count умножается unsigned MUL на16; если overflow, запрашиваемый размер становится0xffffffff через SETO/NEG/OR.100b42b2 — bounded native forwarder JMP100b44cb: точная retry/exception политика allocator не аттестуется этим пакетом. Это не обещание, что allocation failure вернётNULL.

После allocation записываются count+18 и pointer+14;100d31f0(dest,source,count<<4) копирует wrapped32bit размер. Таким образом saturated allocation size и wrapped copy size при переполнении различаются. NULLguard перед copy отсутствует. Только после copy читается актуальный globalhead, записывается next, затем публикуется globalhead=this. Если allocator/copy не вернулись нормально, завершение и публикация объекта этим normal path не доказаны. Не следует моделировать этот метод как проверенный безопасный vector/container.

Name не имеет отдельного места под NUL при длине ровно16: NUL записывается в low byte next, после чего next перезаписывается целиком. В результате native FindFirstExactByteName10058cc0 может не найти16-символьный alias при next.lowbyte!=0. При next.lowbyte0 поиск способен завершиться на этом байте. Alias length в PASS250 не проверяется; более длинные имена могут затрагивать соседние поля/память. Эти особенности подтверждены моделью реальных инструкций, не исправлены.

25 constructor scenarios:0/1/2/64records, имена0/6/15/16, overflow argument observations, остановка перед copy(NULL,...), чтение головы после copy callback и поиск16-byte имени через ранее разобранный native10058cc0. Memcpy/allocator представлены явными mocks; большие overflow copies не выполняются, дляNULL case модель останавливается ДО copy. Проверяется caller contract, не успешность патологического allocation.

## 0x10057920 — DecalGroup_DestroyVariantArraysAndSuccessors

Метод освобождает массив текущего узла, рекурсивно уничтожает последующие узлы и освобождает их объекты. Собственный объект метод не освобождает; это обязанность вызывающей стороны.

ABI thiscall ECX=this, plain RET.100b42bb(this.array+14) является bounded native tail transfer к100b5745. После возврата release читается this.next+10 — не до него. Если next!=NULL: ECX=next;recursive10057920();100b42a4(next,0x1c). Known100b42a4 игнорирует size аргумент и передаётpointer release helper. Поля узла не обнуляются. Нет виртуального вызова, проверкиNULLthis, защиты от циклов или ограничителя глубины recursion.

Для A→B→C порядок: release(arrayA),release(arrayB),release(arrayC),release(C),release(B); A остаётся для caller. Native nested-call model проверяет1..6узлов и изменение next при release callback, доказывающее чтение next ПОСЛЕ освобождения массива. Реальные allocator hooks/exception effects отдельно не воспроизводятся.

## 0x10058680 — DecalGroups_ReleaseCurrentHeadWithoutReset

Обёртка читает globalhead101be940, при ненулевой голове вызывает recursive cleanup10057920 и затем освобождает саму голову. Глобальный указатель после освобождения НЕ обнуляется.

ABI cdecl без аргументов, plain RET. Head сохраняется вESI до callback; после уничтожения цепочки100b42a4(savedHead,0x1c). Для A→B→C итоговый порядок arraysA/B/C,objectsC/B/A. При пустом списке вызовов нет. Ни loaded flag101cbf68, ни texture count101be944, ни GL texture IDs функция не освобождает/не сбрасывает. Повторный cleanup без внешнего сброса использует оставшийся указатель; внешняя дисциплина вызовов и завершение DLL остаются очередью исследования.

14 cleanup scenarios суммарно покрывают прямой destructor и эту outer wrapper, пустую голову,1..6узлов и mutation-next callback. Наблюдается точный порядок calls с вложенным исполнением native10057920; mocks не освобождают реальную память и не доказывают безопасность повторного teardown.

## 0x100586a0 — DecalGeometry_ResetThreePoolCounters

Функция выполняет ровно три записи DWORD0 в101bf348,101bf350,101bf34c, именно в таком порядке. Она не очищает описания групп или текстуры декалей.

ABI cdecl без аргументов, plain RET, вызовов нет.101bf348 уже связан в PASS248 с количеством dynamic decal records; полные роли остальных двух счётчиков уточняются по allocators10057950/10057990 и draw traversal. Не надо выдавать это за memset всех массивов или полное освобождение ресурсов.

Known renderer reset10060b10 вызывает100586a0, затем10059110,1005c3d0,100640a0. В сочетании с PASS250 это означает: сброс данных геометрии не снимает latch101cbf68, поэтому описания не обязательно загружаются заново. Доказаны прямые записи и сохранение grouphead101be940/cachecount101be944/latch; другие косвенные эффекты всей renderer reset sequence требуют отдельных callee contracts. Три native model cases проверяют0/1/0xffffffff initial values и отсутствие посторонних записей.

## 0x10058fc0 — DecalTexture_FindOrLoadRgbTgaIntoNameCache

Функция возвращает существующий textureID из кэша имён либо загружает gfx/decals/<name>.tga и добавляет результат. Capacity128 проверяется только после полного cache miss; неудачная загрузка не кэшируется и может быть повторена.

ABI cdecl(const byte *name), EAX=textureID или0, plain RET. REA ошибочно объявляетvoid из-за terminal cookie-check modeling; native сохраняет нужныйEAX на всех четырёх return paths. Count101be944, records101be948, stride20: name bytes+0, textureID+16. Lookup — точное case-sensitive NUL byte compare, развёрнутое по2bytes, аналогично10058cc0, первый совпавший record. Поиск идёт до проверкиcapacity, поэтому hit при128 возвращается. При miss signed count>=128 печатает Too many entries in decal info file (%d max),возвращает0.

При свободном месте sprintf-like1000c900(stack256,"gfx/decals/%s.tga",name) без ограничения размера; wrapper уже разобран в client-profont-dependencies. Затем10069630(path,1,0): known Texture_LoadRgbTgaWithMipMode, mip mode1 и новыйID, неalpha flag. По существующему контракту это RGB24 type2TGA, с mip chain; fullfilelength/rectangular tail/GL errors имеют отдельные ограничения в studio-texture-loader-contract.md. Здесь не добавляется поддержкаRGBA/RLE.

При EAX0: лог Missing decal texture %s!,возврат0; count/slots не записываются. На успехе count заново читается ПОСЛЕ external loader, вычисляется20*count, имя копируется вместе сNUL без bound, записываетсяID, затем count+1. Повторной capacity check после loader нет. Callback reentrancy/mutation может изменить index; модель наблюдает такой вариант как caller behavior, не заявляет наличие подобного callback в игре.

PASS250 разрешает texture name length<=16, но slot не содержит17го namebyte. Для имени ровно16 NUL попадает вIDlowbyte и затем уничтожается записьюID. Повторный exact lookup зависит отIDlowbyte: напримерID77 приводит к повторной загрузке,ID256 допускает hit. Короткие имена сохраняют NUL. Это также объясняет, почему нельзя механически переписать original cache как std::map<string,ID>, заявив полное совпадение поведения.

Signed gates не отвергают отрицательный повреждённый count. В memory-model примере count=-1 новая name-copy идёт до массива, а IDfield индекса-1 совпадает с самим globalcount: последующая count-store0 перезаписываетID. Это не допустимое состояние данных и не обещание safe behavior; наблюдается отсутствие защитного clamp. При обычном count0..127 cachewriter ограничен128слотами только при отсутствии внешней mutation.

27 cache scenarios:0/1/3/127/128initial entries,case/miss/duplicate-first,full-cache hit и rejection,failed-load retry,имена0/1/15/16 приID77/256,изменениеcount загрузчиком и выбранный corruptnegativecount case. Cookie,formatter,GL loader — explicit mocks; функция исполняется по сохранённым nativeinstructions, но исходнаяDLL/GPU не запускается. Runtime context-loss,GLID lifecycle и exception compatibility не аттестованы.

# Verification and remaining work

verify.py checks all5 REA bodies and independent PE mapping:536primary bytes/197primary objdump rows;8ranges/243rows with support,14branches,15directcalls,26semantic checkpoints,3literal strings.69 native-subset cases and12960steps; original target_executed=false. Independent analyst read all5 native bodies and confirmed original bytes/literals and the16-byte issue.

Initial5 procedure_info queries incorrectly included unsupported detail argument. Full failed tool envelopes/request/queries_succeeded:false are preserved. A separate corrected info-only batch succeeded with5queries; no C query was repeated and failures were not rewritten as success. Native primary boundary checks use successful corrected info evidence.

Remaining: dynamic/static allocators10057950/10057990;decal draw traversal100586c0 and custom clipper/pools fromPASS248;outer cleanup caller/safe lifecycle;actual allocation/free/memcpy/CRT exception boundaries where necessary.10069630 texture-loader,1000c900 formatting wrapper,10060b10 outer renderer reset and10058cc0 lookup are already reviewed and must not be recounted. Full reconstruction/runtime equivalence remains a later stage; do not deploy this analysis packet into the game.
