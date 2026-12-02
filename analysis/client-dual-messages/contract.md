# Клиент двойного оружия: DualWield, DualAnim, DualFlash

Pass235. Три новых REA/Ghidra12.1.4 C тела original client.dll SHA-256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Только статический анализ, без запуска игры и изменений ресурсов. Предыдущий client-scene-messages установил регистрацию1008bc10 и общие поля HeadShield; здесь закрыты payload/ветви трёх оставшихся callbacks. Новые C расширяют выгрузку, не уменьшая прежний server pending. Анализ не означает готовые собираемые исходники.

## 0x10090780 — MsgFunc_DualWield_CopyModelDecodeHandIdsAndLookupEntity

Получает путь второй модели, три байта состояния и signed SHORT индекса сущности; сохраняет globals, обновляет cached entity только при ненулевом lookup и загружает модель. Полное cdecl(name,size,buffer) тело10090780..10090852, 210 байт, plain RET/EAX1.

InitReader10080850(buffer,size); ReadString10080a60→scratch105440c8. Native byte loop100907a0..100907ab копирует строку включая NUL в10545870. Это собственная копия, в отличие от заимствованного pointer HeadShield1018a3f0. Локальной проверки ёмкости destination нет. Reader ограничивает входную строку2047 символами, но это не доказывает достаточный размер назначения: уже по адресу105458b0 (через64 байта) находится другое состояние, используемое этим же кодом. Размер исходного C массива не восстановлен; нельзя объявить его безопасным буфером2048 или изобрести исходное объявление char[64]. Длинные строки и crash не исполнялись.

Далее ReadByte→DWORD105458b4; ReadByte→DWORD10545864; ReadByte→DWORD10545868; ReadShort10080a10→DWORD105457a8. Byte unsigned0..255; ошибочное чтение даёт-1. SHORT LE знаково расширяется: wireffff→-1, не65535. Short-reader при недостатке двух байтов ставит bad=1, возвращает-1 без продвижения cursor. Handler не проверяет bad, размер payload или диапазоны IDs. ReadString прекращается также на signed byteff; при truncation остаток не пропускает, поэтому следующие поля могут читаться из хвоста строки.

100ae780 — полный native support16 bytes: PUSH[105457a8], CALL engine GetEntityByIndex101b26dc, ADD ESP4, RET. Handler загружает прежний10559518, CMOVNE при ненулевом EAX выбирает новый pointer, затем безусловно пишет10559518. Поэтому NULL lookup сохраняет прежний cached pointer; успешный reset/сброс lifetime из этого не следует. Ни guard отрицательного индекса, ни освобождение прежнего объекта здесь не реализованы. Итог engine lookup(-1) без runtime не предполагается автоматически NULL.

Затем точное, регистрозависимое сравнение сохранённой строки с literal101495c0="models/null.mdl". Равенство→DWORD105458b0=0 и1054586c=1; любое неравенство→3 и0 соответственно. Это не сравнение с пустой строкой и не нормализация пути/регистра. Mod_ForName(path,1) через105457bc и Mod_Extradata через105457c0 выполняются всегда, включая null.mdl. Результат Extradata отбрасывается, собственный model/header pointer в конце не сохраняется. Нет проверки NULL/существования модели, late-init API, успеха загрузки или rollback уже изменённых полей.

Первые три wire byte сопоставлены с server100f2e10: mutable global102119a0→105458b4; player P1e70→10545864; P1e74→10545868. Последние два server descriptors названы left/right weapon IDs; это не clip counts. Физическое расположение рук не выводится из этих названий. В обычной nonzero-model ветви server100f2e10 посылает только STRING+BYTE+BYTE+BYTE, без SHORT. Клиент неизбежно получает-1/bad при чтении отсутствующего индекса. В reset ветви server посылает models/null.mdl,0,255,255,SHORT-1, поэтому индекс также-1, но parser без этой ошибки. Старый server контракт подтверждён native; формат не выровнен и не исправлен.

В этом body нет записи start10550654, sequence10550624, deadline105458b8, latch105458c0 или flash-code105458c4. Поэтому получение модели само по себе не сбрасывает старую анимацию/вспышку. Следующий DualAnim отдельно запускает sequence. Shared HeadShield type/state здесь перезаписываются, так что порядок сообщений существенен. Полный renderer/lifetime/сброс на смене карты остаётся открытым.

## 0x10090670 — MsgFunc_DualAnim_SelectSequenceAndSetModelDuration

Читает один unsigned BYTE sequence, выбирает type/state по текущей строке второй модели и назначает время начала/окончания анимации по MDL descriptor. Полное cdecl тело10090670..10090739, 201 байт, plain RET/EAX1.

После Init/ReadByte сохраняет sequence вESI. Сравнение10545870 с models/null.mdl такое же точное, как в DualWield: равенство задаёт105458b0=0,1054586c=1; неравенство3,0. Затем GetClientTime101b26e0→float10550654, полный signed результат ReadByte→DWORD10550624. При пустом payload sequence=-1 и bad=1, однако исполнение продолжается; не преобразовывать его в255.

Всегда Mod_ForName(10545870,1), Mod_Extradata; descriptor = header + DWORD[header+a8] + sequence*b0. Native IMUL32 и ADD32, без signed/unsigned range guard, numseq check, NULL guard или проверки fps. Читает signed numframes[descriptor+38], float fps[descriptor+20]. Deadline105458b8 = float(secondGetClientTime() + float32(float32(numframes)/fps)). CVTDQ2PS/DIVSS single; затем FADD с x87 временем и финальный float32 store. Используются frames, не frames-1; два GetClientTime могут вернуть разные значения. Нет здесь выбора случайной анимации, интерполяции, clamp duration или замены нулевого fps. Ошибочные размеры/индексы не запускались.

Server10038f10 пишет full sequence вP418 и вызывает100deec0 с DualAnim byte. Поэтому серверное поле может сохранить32 bits, wire оставить low8, а клиент принять0..255. Native выбранного server pistol shot отправляет sequence2/3 (Glock/P345) либо3 (revolver), затем DualFlash0. Конкретный допустимый sequence count зависит от выбранного MDL; этот packet не объявляет все weapon assets/анимации проверенными.

Не пишет entity pointer10559518, hand IDs10545864/68 или flash latch. Model string уже должна прийти и сохраняться; при models/null.mdl загрузка и чтение descriptor всё равно происходят. Поскольку type/state/deadline общие с HeadShield, новый DualAnim способен заменить его состояние; это доказано адресами stores, но не является наблюдением визуального результата.

## 0x10090740 — MsgFunc_DualFlash_QueueEffectOnlyForDualModelType

Читает один unsigned BYTE параметра и только при текущем105458b0==3 ставит105458c0=1,105458c4=прочитанное значение. Полное cdecl тело10090740..10090775, 53 байта, plain RET/EAX1.

Init/ReadByte выполняются даже при неподходящем type. Gate проверяет exact3, не ненулевое значение. При любом другом type ни105458c0, ни105458c4 не меняются: прежний pending effect не сбрасывается. При type3 значение0 тоже ставит latch1; этот BYTE не является флагом включения/выключения. Server pistol sends DualFlash0, и это совместимо с постановкой эффекта, а не с его отключением.

Нет bad-read guard: пустой payload при type3 даёт code=-1 и latch1. Handler не вызывает engine dynamic light/particle/sound, не назначает TTL/attachment, не создаёт sprite и не очищает запрос после потребления. Значение code здесь сохраняется raw32 от reader; его downstream смысл, выбор flash attachment и точный renderer path ещё не разобраны. После HeadShield или null-model state type уже не3, поэтому новое DualFlash может быть проигнорировано; это статическая зависимость от порядка сообщений, не обещание конкретной картинки.

# Связи, проверка и остаток

Hook1008bc10 подтверждает names/callbacks. Engine Initialize1001d5a0 копирует cl_enginefuncs по адресу101b2608: slot18 HookUserMsg, slot53 GetEntityByIndex, slot54 GetClientTime. Studio HUD_GetStudioModelInterface10053820 version1 копирует43 DWORD в105457b0: slot3 Mod_ForName, slot4 Mod_Extradata. Значения API проверяются по native copy/call sites и закреплённым SDK headers.

Проверка связывает новые C с исходными REA Evidence, full native bytes, все primary branch/call targets, explicit checkpoints, literal null.mdl, signed SHORT parser и native lookup helper. Исходные C и native sender blocks проверяются повторно, два пакета server-dual-frame/server-dual-pistol-shots проходят standalone replay. У server-player-death-entry выявлен устаревший hash вспомогательного server-glock-suicide-taclight/contract.md: ожидаемый927b0a1d… отличается от текущего468d6011…. Оба полных SHA записаны в evidence.json; этот старый пакет не объявляется полностью replayed. Его исходные C/ASM/raw bytes отправителей проверены независимо; исключение относится только к документу, байтовых исключений нет. Исторические пакеты не переписаны. Вся проверка статическая; RET1 не считается подтверждением корректного payload или визуального результата.

Далее: consumers105458c0/105458c4 (создание и очистка вспышки),105458b4 (body/skin role не присвоена без consumer),10545864/68 hand IDs,10559518 lifetime и альтернативные отправители SHORT. Полный update/render path общих HeadShield/Dual globals и MDL sequences двойного оружия ещё нужны. Native-only support100ae780/ReadShort здесь не увеличивают C-счётчик; прежние REVIEW не переписаны.
