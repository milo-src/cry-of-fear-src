# Статуи: выбор последовательности анимации

Pass 44: четыре concrete функции после 2400 REVIEW / 6255 pending. Каждый primary прочитан полностью в saved C и native; все четыре тела отдельные, по 121 bytes. Также полностью прочитаны шесть animation helpers, API initializer и 20 caller bodies. Новые REVIEW относятся только к четырём адресам ниже. Оригинальный server hl.dll: SHA-256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Игра и DLL не запускались, runtime parity не заявлена.

Навигация: [направления и комбинация](../server-statue-directions/contract.md), [Spawn и persistence](../server-statue-lifecycle/contract.md), [factory и concrete class bindings](../server-statue-foundation/contract.md), [общая анимация](../server-animation-state/contract.md). Старые contracts и notes сохранены побайтно; этот пакет уточняет только четыре ранее supporting адреса, не объявляет все модели, карту или puzzle восстановленными.

Адреса и offsets указаны в hex, прочие числа — decimal. M — объект, V=[M+0x4] — entvars; G=[10223188] — globalvars. Native descriptors подтверждают V.sequence+0x12c, frame+0x134, animtime+0x138, framerate+0x13c; M.m_flFrameRate+0xec, m_flGroundSpeed+0xf0, m_flLastEventCheck+0xf4, m_fSequenceFinished+0xf8, m_fSequenceLoops+0xfc. Собственное m_iPosition животных — M+0x100. Это различные поля: выбор sequence сам по себе не изменяет puzzle position.

## Общие helpers и callback boundaries

LookupSequence 1000e9b0 — thiscall с одним name pointer, RET 4. Сначала engine GetModelPtr([V+0x20c]) через [10223070], затем cdecl 1000f530(model,name), возврат полного EAX без изменения. GiveFnptrsToDll 100b4aa0 копирует 144 DWORD в 10222f48 и сохраняет G pointer; привязка header даёт GetModelPtr slot 74 и AlertMessage slot 61 / 1022303c. Реализация engine callbacks здесь не восстановлена.

Lookup 1000f530: при model==NULL немедленно возвращает 0, а не -1. Иначе получает sequence table через model+0xa8, signed count через +0xa4, начинает с index 0 и шага 0xb0 bytes. Сравнение label выполняется через Ghidra-identified 1017bcbb __stricmp; точная CRT locale/casefolding implementation независимо не проверялась. Первый нулевой результат сравнения возвращает index; nonpositive count либо отсутствие совпадений возвращают -1. Отдельной проверки name pointer на NULL, пустоту или доступность нет. Count перечитывается после каждого неуспешного сравнения; нельзя подменять код заранее скопированным массивом имён при моделировании side effects.

ResetSequenceInfo 1000e9e0 снова вызывает GetModelPtr, затем 1000f290 с полученным model и свежим [M+4], адресами M+0xec и M+0xf0. После этого 1000e8b0 ещё раз вызывает GetModelPtr и передаёт свежий V в flags helper 1000f250. Flags & 1 записывается в M+0xfc, свежий G.time — в V.animtime, свежий V.framerate получает float 1.0, M+0xf8 получает 0, затем ещё одно чтение G.time записывается в M+0xf4. Нельзя считать два GetModelPtr результатом одного cache lookup либо два чтения G.time одним snapshot. Сам ResetSequenceInfo не обнуляет frame.

Metadata helper 1000f290 при NULL model оставляет оба output поля без записи. При signed sequence >= count пишет rate=0 и groundSpeed=0; отрицательной нижней границы не проверяет. Descriptor адрес: model + tableOffset + sequence*0xb0, original 32-bit arithmetic. При signed numframes <= 1 пишет rate=256.0 и groundSpeed=0. Иначе rate = f32(f32(fps*256.0)/f32(numframes-1)). Для linear movement X/Y/Z из descriptor+0x4c/+0x50/+0x54 вычисляет f32(f32(f32(X*X)+f32(Y*Y))+f32(Z*Z)), расширяет в double, SQRTSD и сужает в float. Ordered отрицательный double вызывает 1016be90, Ghidra-identified __libm_sse2_sqrt_precise; внутренний CRT fallback здесь не восстановлен. Unordered сравнение не выбирает fallback. Сначала суженный length записывается в groundSpeed, затем numframes перечитывается, length умножается на свежий fps, делится на f32(numframes-1) и снова записывается в groundSpeed. Формулы не заменяются математически эквивалентным double-only выражением; никаких clamp/epsilon нет.

Flags helper 1000f250 возвращает 0 при NULL model либо signed sequence >= count, иначе DWORD descriptor+0x24; отрицательной нижней границы также нет. Локальный primary не допускает отрицательный lookup result к ResetSequenceInfo, однако callback mutations и другие callers не дают глобальной гарантии валидности model/sequence. Null model в первом lookup является success index 0 и всё равно запускает ResetSequenceInfo с повторными engine callbacks. Поведение отсутствующих или повреждённых model resources и форматирование неправильного varargs сообщения не подтверждены runtime тестом.

## Caller связи

Полный aligned .text scan нашёл 36 direct CALL инструкций в 20 caller bodies: девять на каждый primary, восемь внутри четырёх direction handlers и одну в Spawn. Это не 36 отдельных caller функций. В file-backed .rdata/.data нет точного LE32 указателя на primary; PE exports на эти адреса не найдены. RTTI четырёх животных и их vtables подтверждают классы через ранее разобранные Spawn, а не придуманное virtual slot для sequence helper. Отсутствие найденного указателя не доказывает отсутствие произвольных runtime вызовов.

Пары имён direction handlers: down — centre_to_back / up_to_centre; left — centre_to_left / right_to_centre; right — centre_to_right / left_to_centre; up — centre_to_up / back_to_centre. В каждом handler две mutually exclusive callsites, после нормального возврата helper следует sound call и запись нового M+0x100 без проверки успеха выбора sequence; это сохраняется даже после failed lookup. Проверка комбинации относится к caller. Spawn при unsigned position 0..4 выбирает centre, centre_to_left, centre_to_up, centre_to_right, centre_to_back соответственно; после helper вызывает sound. Иные значения пропускают выбор и sound. Jump tables Spawn закреплены raw отдельно. Завершение анимации, её длительность и фактический вид зависят от моделей и движка.

## 0x10075330 — CStatueEagle_SelectNamedSequence

Выбирает именованную sequence для CStatueEagle, условно обнуляет frame и обновляет animation metadata.

Полное отдельное native тело 10075330..100753a8, 121 bytes. ECX=M; один DWORD stack argument name pointer, EBP/ESI сохраняются; обе ветки заканчиваются RET 4. Функция не возвращает нормализованный boolean success: success оставляет EAX после ResetSequenceInfo, failure — свежий V после Alert. Callers не проверяют EAX. Совпадение структуры четырёх тел не использовано вместо чтения каждого адреса.

Первым вызывается 1000e9b0(name) с исходным ECX. После его engine callback ECX перечитывается из [M+4]. CMP EAX,-1 / JLE выбирает failure для всех signed отрицательных результатов. Любой signed index >= 0 выбирает success, в том числе 0 при NULL model; отдельной проверки model, count или завершения предыдущей анимации здесь нет.

Success сравнивает свежий V.sequence с index. Если они различны либо DWORD M+0xfc равен 0, записывает raw +0 в V.frame и снова перечитывает [M+4]. Если sequence совпадает и M+0xfc ненулевой, запись frame пропускается. Затем в любом success случае записывает index в текущий V.sequence и вызывает ResetSequenceInfo 1000e9e0 с ECX=M. Повторный выбор той же looping sequence сохраняет frame, но сбрасывает finished и обновляет rates, flags и времена через helper; это не полный no-op и не безусловный restart.

Failure берёт classname string offset из V+0 и прибавляет свежий G.pStringBase по G+0x98. Затем AlertMessage(2, format, classname, namePointer) через [1022303c]. Литерал 101a988c точно "%s has no sequence named:%f\n". Native передаёт для последнего аргумента только один DWORD name pointer, хотя %f в обычном printf varargs ожидает double. Это исходное несоответствие формата и ABI, а не корректная передача float и не опечатка документации. Точный текст/эффекты engine formatter не доказаны; не исправлять литерал на %s при воспроизведении оригинальных bytes.

После нормального возврата Alert перечитывает V=[M+4], снимает 16 bytes аргументов Alert и записывает V.sequence=0. На этой ветке нет reset frame, ResetSequenceInfo, восстановления предыдущей sequence или раннего возврата до callback. Поэтому прежние frame/rates/flags могут остаться при новом sequence 0; если callback меняет V, store направлен в свежий V. При исключении/crash callback дальнейший store не гарантирован.

Конкретные caller bodies для CStatueEagle: down 100742f0, left 10074630, right 10074970, up 10074cb0, Spawn 10075530. Native direct targets проверены по rel32 отдельно: по две callsites в каждом direction handler и одна в Spawn. Полные тела callers сохранены как support only; их прежние REVIEW и contracts не переписаны. Нет первичного sound, SetModel, puzzle state store, Think scheduling, frame advance, cooldown или комбинационной проверки внутри 10075330.


## 0x100753b0 — CStatueHorse_SelectNamedSequence

Выбирает именованную sequence для CStatueHorse, условно обнуляет frame и обновляет animation metadata.

Полное отдельное native тело 100753b0..10075428, 121 bytes. ECX=M; один DWORD stack argument name pointer, EBP/ESI сохраняются; обе ветки заканчиваются RET 4. Функция не возвращает нормализованный boolean success: success оставляет EAX после ResetSequenceInfo, failure — свежий V после Alert. Callers не проверяют EAX. Совпадение структуры четырёх тел не использовано вместо чтения каждого адреса.

Первым вызывается 1000e9b0(name) с исходным ECX. После его engine callback ECX перечитывается из [M+4]. CMP EAX,-1 / JLE выбирает failure для всех signed отрицательных результатов. Любой signed index >= 0 выбирает success, в том числе 0 при NULL model; отдельной проверки model, count или завершения предыдущей анимации здесь нет.

Success сравнивает свежий V.sequence с index. Если они различны либо DWORD M+0xfc равен 0, записывает raw +0 в V.frame и снова перечитывает [M+4]. Если sequence совпадает и M+0xfc ненулевой, запись frame пропускается. Затем в любом success случае записывает index в текущий V.sequence и вызывает ResetSequenceInfo 1000e9e0 с ECX=M. Повторный выбор той же looping sequence сохраняет frame, но сбрасывает finished и обновляет rates, flags и времена через helper; это не полный no-op и не безусловный restart.

Failure берёт classname string offset из V+0 и прибавляет свежий G.pStringBase по G+0x98. Затем AlertMessage(2, format, classname, namePointer) через [1022303c]. Литерал 101a988c точно "%s has no sequence named:%f\n". Native передаёт для последнего аргумента только один DWORD name pointer, хотя %f в обычном printf varargs ожидает double. Это исходное несоответствие формата и ABI, а не корректная передача float и не опечатка документации. Точный текст/эффекты engine formatter не доказаны; не исправлять литерал на %s при воспроизведении оригинальных bytes.

После нормального возврата Alert перечитывает V=[M+4], снимает 16 bytes аргументов Alert и записывает V.sequence=0. На этой ветке нет reset frame, ResetSequenceInfo, восстановления предыдущей sequence или раннего возврата до callback. Поэтому прежние frame/rates/flags могут остаться при новом sequence 0; если callback меняет V, store направлен в свежий V. При исключении/crash callback дальнейший store не гарантирован.

Конкретные caller bodies для CStatueHorse: down 100743c0, left 10074700, right 10074a40, up 10074d80, Spawn 10075660. Native direct targets проверены по rel32 отдельно: по две callsites в каждом direction handler и одна в Spawn. Полные тела callers сохранены как support only; их прежние REVIEW и contracts не переписаны. Нет первичного sound, SetModel, puzzle state store, Think scheduling, frame advance, cooldown или комбинационной проверки внутри 100753b0.


## 0x10075430 — CStatueLion_SelectNamedSequence

Выбирает именованную sequence для CStatueLion, условно обнуляет frame и обновляет animation metadata.

Полное отдельное native тело 10075430..100754a8, 121 bytes. ECX=M; один DWORD stack argument name pointer, EBP/ESI сохраняются; обе ветки заканчиваются RET 4. Функция не возвращает нормализованный boolean success: success оставляет EAX после ResetSequenceInfo, failure — свежий V после Alert. Callers не проверяют EAX. Совпадение структуры четырёх тел не использовано вместо чтения каждого адреса.

Первым вызывается 1000e9b0(name) с исходным ECX. После его engine callback ECX перечитывается из [M+4]. CMP EAX,-1 / JLE выбирает failure для всех signed отрицательных результатов. Любой signed index >= 0 выбирает success, в том числе 0 при NULL model; отдельной проверки model, count или завершения предыдущей анимации здесь нет.

Success сравнивает свежий V.sequence с index. Если они различны либо DWORD M+0xfc равен 0, записывает raw +0 в V.frame и снова перечитывает [M+4]. Если sequence совпадает и M+0xfc ненулевой, запись frame пропускается. Затем в любом success случае записывает index в текущий V.sequence и вызывает ResetSequenceInfo 1000e9e0 с ECX=M. Повторный выбор той же looping sequence сохраняет frame, но сбрасывает finished и обновляет rates, flags и времена через helper; это не полный no-op и не безусловный restart.

Failure берёт classname string offset из V+0 и прибавляет свежий G.pStringBase по G+0x98. Затем AlertMessage(2, format, classname, namePointer) через [1022303c]. Литерал 101a988c точно "%s has no sequence named:%f\n". Native передаёт для последнего аргумента только один DWORD name pointer, хотя %f в обычном printf varargs ожидает double. Это исходное несоответствие формата и ABI, а не корректная передача float и не опечатка документации. Точный текст/эффекты engine formatter не доказаны; не исправлять литерал на %s при воспроизведении оригинальных bytes.

После нормального возврата Alert перечитывает V=[M+4], снимает 16 bytes аргументов Alert и записывает V.sequence=0. На этой ветке нет reset frame, ResetSequenceInfo, восстановления предыдущей sequence или раннего возврата до callback. Поэтому прежние frame/rates/flags могут остаться при новом sequence 0; если callback меняет V, store направлен в свежий V. При исключении/crash callback дальнейший store не гарантирован.

Конкретные caller bodies для CStatueLion: down 10074490, left 100747d0, right 10074b10, up 10074e50, Spawn 10075790. Native direct targets проверены по rel32 отдельно: по две callsites в каждом direction handler и одна в Spawn. Полные тела callers сохранены как support only; их прежние REVIEW и contracts не переписаны. Нет первичного sound, SetModel, puzzle state store, Think scheduling, frame advance, cooldown или комбинационной проверки внутри 10075430.


## 0x100754b0 — CStatueOwl_SelectNamedSequence

Выбирает именованную sequence для CStatueOwl, условно обнуляет frame и обновляет animation metadata.

Полное отдельное native тело 100754b0..10075528, 121 bytes. ECX=M; один DWORD stack argument name pointer, EBP/ESI сохраняются; обе ветки заканчиваются RET 4. Функция не возвращает нормализованный boolean success: success оставляет EAX после ResetSequenceInfo, failure — свежий V после Alert. Callers не проверяют EAX. Совпадение структуры четырёх тел не использовано вместо чтения каждого адреса.

Первым вызывается 1000e9b0(name) с исходным ECX. После его engine callback ECX перечитывается из [M+4]. CMP EAX,-1 / JLE выбирает failure для всех signed отрицательных результатов. Любой signed index >= 0 выбирает success, в том числе 0 при NULL model; отдельной проверки model, count или завершения предыдущей анимации здесь нет.

Success сравнивает свежий V.sequence с index. Если они различны либо DWORD M+0xfc равен 0, записывает raw +0 в V.frame и снова перечитывает [M+4]. Если sequence совпадает и M+0xfc ненулевой, запись frame пропускается. Затем в любом success случае записывает index в текущий V.sequence и вызывает ResetSequenceInfo 1000e9e0 с ECX=M. Повторный выбор той же looping sequence сохраняет frame, но сбрасывает finished и обновляет rates, flags и времена через helper; это не полный no-op и не безусловный restart.

Failure берёт classname string offset из V+0 и прибавляет свежий G.pStringBase по G+0x98. Затем AlertMessage(2, format, classname, namePointer) через [1022303c]. Литерал 101a988c точно "%s has no sequence named:%f\n". Native передаёт для последнего аргумента только один DWORD name pointer, хотя %f в обычном printf varargs ожидает double. Это исходное несоответствие формата и ABI, а не корректная передача float и не опечатка документации. Точный текст/эффекты engine formatter не доказаны; не исправлять литерал на %s при воспроизведении оригинальных bytes.

После нормального возврата Alert перечитывает V=[M+4], снимает 16 bytes аргументов Alert и записывает V.sequence=0. На этой ветке нет reset frame, ResetSequenceInfo, восстановления предыдущей sequence или раннего возврата до callback. Поэтому прежние frame/rates/flags могут остаться при новом sequence 0; если callback меняет V, store направлен в свежий V. При исключении/crash callback дальнейший store не гарантирован.

Конкретные caller bodies для CStatueOwl: down 10074560, left 100748a0, right 10074be0, up 10074f20, Spawn 100758c0. Native direct targets проверены по rel32 отдельно: по две callsites в каждом direction handler и одна в Spawn. Полные тела callers сохранены как support only; их прежние REVIEW и contracts не переписаны. Нет первичного sound, SetModel, puzzle state store, Think scheduling, frame advance, cooldown или комбинационной проверки внутри 100754b0.

## Границы и воспроизводимость

capture.py повторно извлекает native ranges и raw PE evidence; verify.py независимо строит PE map, проверяет bytes всех 31 тел, API/RTTI/descriptors, branch/call anchors четырёх primary, точные strings, 36 incoming edges и четыре Spawn jump tables. notes.json дословно соответствует четырём primary секциям contract. Baseline закреплён tracked pass43 report; исходные pending blocks сохраняются при replay после интеграции.

Закрываются ровно четыре concrete адреса. Helpers и callers остаются support only в этом пакете; ресурсы, CRT и engine implementations не объявлены восстановленными. Canonical catalogue изменяет интегратор отдельно. Исторические документы, игра, ресурсы и исходные DLL не менялись.
