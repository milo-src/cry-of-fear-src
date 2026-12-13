# PASS281 — independent peer review group C

Итог: после исправления автором имени engine API **остаточных фактических расхождений не найдено**. Проверка только статическая; исходный DLL не исполнялся, авторские файлы не менялись.

Полностью прочитаны canonical C и все оригинальные инструкции1007b040..1007b0c1 (129байт/31инструкция) и1007b110..1007b5e4 (1236/329). Независимый PE mapper сверил SHA исходного hl.dll, 1365 байт обоих диапазонов, native/source SHA и весь поток со свежим bounded objdump. Сверены10 raw pins,18 dependency file hashes и360 exact instruction points.

Независимо обнаружена пара native pointers1007b040/1007b110 в101bbd14. При slot1a4/1a8 базаvtable101bbb70, precedingCOL101fc120→type descriptor1021dba8 со строкой `.?AVCSyringe@@`. Это подтверждает действительную привязку класса, не только названия inferred из строк. Вторая функция соответствует1a8, не1ac.

Проверены future-onlyJA gates и проход unordered/equality; target clear после early gates; primary animation→fresh owner named→scheduler→Think store→fresh time. В secondary start/end посчитаны до двух MakeVectors, TraceLine5cdecl args+staged предыдущие2 очищаются28bytes. TempTrace.pHit лишь разрешает взять ORIGINAL TraceLine pHit, и выбор не подменён candidate или temp private. Loop bound fresh signed maxClients, nonzero private заменяет selected, NULL сохраняет прежний. Fraction test допускает всё кроме ordered exact1 для fallback resolution; NaN не превращён в miss автоматически.

Sphere fallback начинается только после первого IsPlayer==0. После неуспеха/пропуска sphere есть второй свежий virtual IsPlayer. Direct player с conversionNULL/alivefalse/health>=100 либоNaN тихо выходит; он не запускает miss/sphere повторно. Directsuccess ownerlock→animation; spheresuccess animation→ownerlock, безtargetlock. Проверены duration1.5 vsbits400a3d71, attack+8 float32 и idle+double2.8, cachedtarget против freshpev и callback-before-Think write. Native тела не дают нового полного разбора Inject/BladeRetract, HP/revival parity или runtime геометрии, и текст этого не заявляет.

Root нашёл ошибку в прежней редакции: cell1022305c называлась PEntityOfEntIndex. Автор исправил оба MD места и fixture notes на **PEntityOfEntOffset(0)** и закрепил GiveFnptrsToDll100b4aa0/base10222f48, engine slot69/off114. Index действительно slot72/off120→10223068. Финальная редакция исправлена, native/fixtures не затрагивались.

Fixture source полностью прочитан; повторный запуск PASS **528 случаев /63086 шагов /360из360 инструкций**. Oracle отдельно проверяет значение selected, geometry snapshots, miss versus quietexit и обе success очередности, а не только отсутствие ошибки. NativeRET очищает returnDWORD и проверяет restoredcallee-saved/ESP/caller canary. Моки явно обозначены, ограничения changingmaxclients/sphere/reentry/FP и отсутствие runtimeequivalence описаны. Полное instruction coverage не названо исчерпывающим покрытием inputpaths. Проверки внешних callback semantics ограничены mock ABI; фактическое выполнение engine/Inject/BladeRetract отсутствует.

## Проверенные финальные файлы

- `p281_c.md`: `5800f96c5e183814d84a103065850dcb267867ab82463ed1003988587e10cdd7`
- `p281_c.json`: `fae8fec319d4e2ba5fd2d7f4b3626b0cf61973a0f406bf20ecb4e644c4b6e937`
- `p281_c_capture.py`: `25c77af0ce0152c0cb9ca438dcaca20cdc8dcf2de260bc0b3bf9886d4e33a598`
- `p281_c_fixtures.py`: `f68b52291cba8f48db033c82a810bb4988bc51950e189e8d47a89027490e8b2c`
- `p281_c_fixtures.md`: `256419bbe80059dd0f7f1c933b3b97b0cafaaf1e31f102627028c287f7713aea`
