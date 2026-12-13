# CTriggerRelay: создание, настройки, активация и persistence

PASS263. Восемь существующих C-файлов оригинального server DLL, все восемь полных машинных тел прочитаны: 1535 байт. Экспорт trigger_relay связывается с factory101087f0, vptr101e04d4, RTTI CTriggerRelay и базовыми классами CBaseDelay/CBaseEntity. Это статический анализ оригинала; игра, ресурсы и DLL не изменялись и не исполнялись. Предложенные имена служат навигации и не являются найденными исходными C++ объявлениями.

M=this, V=DWORD[M+4], G=DWORD[10223188], S=DWORD[G+98]. Адреса и смещения hex. Основные поля: M+dc inherited delay; M+e0 inherited killtarget; M+e4 inherited activator handle; M+ec m_triggerType; M+f0 m_sMaster; M+f4 alternate target. V+1a4 spawnflags, +1cc target, +1d0 targetname, +1d8 message/expression. Последнее имя определяется потреблением в данном классе, а не изменением общей структуры entvars.

В таблице relay: +2c Spawn10111130, +34 KeyValue1010d660, +38 Save10110150, +3c Restore1010f8b0, +40 ObjectCaps1010ea60, +e8 Use10115680. Save и Restore устанавливаются по направлениям сериализаторов и native слотам, не по похожим Ghidra-прототипам. Таблица ограничена11ch байтами; соседний текст не считается указателями методов.

## 0x101087f0 — CTriggerRelay_GetOrCreatePrivateData

Возвращает существующий private object сущности либо выделяет объект CTriggerRelay размером F8h байт и привязывает его к entvars. Не вызывает Spawn и не инициализирует настройки relay.

cdecl(entvars*), обычный RET, EAX=object. Нулевой вход вызывает engine CreateEntity slot21; при ненулевом edict V=edict+80h. Затем читается V+20c; ненулевой edict с ненулевым privateData+7c возвращается без проверки класса, vtable или перепривязки. Иначе PvAllocEntPrivateData(edict,F8h), успешный результат получает только vptr101e04d4 и object+4=V. Участок92 байта101087f0..1010884c exclusive. Аргумент стека перезаписывается промежуточными V/результатом allocation; нельзя выводить из этого дополнительный аргумент или глобальную запись iRam00000004 из ошибочного C.

Отказ CreateEntity не обрабатывается безопасно: следующий доступ идёт по NULL+20c. Отказ allocation ведёт к записи V в [NULL+4], а не к нормальному return0. Private fields ec/f0/f4, delay, solid, classname и Use callback здесь не записываются; zero-fill и настройки создаваемой entity принадлежат внешнему engine lifecycle. Не приписывать фабрике defaults исходя из ожидаемого allocator.

## 0x1010d660 — CTriggerRelay_KeyValue

Разбирает master, m_iszAltTarget и triggerstate; неизвестные ключи передаёт CBaseDelay. Настройка triggerstate переводится в другой числовой код Use, поэтому прямое присваивание значения из карты изменило бы поведение оригинала.

thiscall(M,KeyValueData*), RET4, 406 байт1010d660..1010d7f6 exclusive. Три точных case-sensitive сравнения с NUL, без нормализации регистра. K+4=ключ, K+8=значение, K+c=fHandled. master→AllocString10223054(value)→M+f0; m_iszAltTarget→тот же allocator→M+f4. Полный EAX allocator сохраняется, в том числе0; затем исходный K+c=1. Нет проверки NULL K/key/value или ошибки allocation. Сохранённые M/K используются после callback.

triggerstate вызывает cdecl atoi1016b55e(value). Далее unsigned CMP EAX,7 / JA default и таблица восьми DWORD1010d7f8..1010d818 exclusive, вне тела функции. Перевод результата atoi: 0→0 OFF; 2→3 TOGGLE; 4→4 KILL; 5→5 SAME; 7→2 SET/ratio; 1,3,6 и все остальные DWORD→1 ON. Отрицательные int32 попадают в default. Каждая ветвь пишет M+ec и K+c=1. Никаких clamp к диапазону enum, специального выбора NOT=6 или собственной проверки синтаксиса числа. Поведение atoi на переполнении/локали — внешний CRT contract, не доказано этим switch.

Если все ключи не совпали, this=M, один K передаётся101023c0 CBaseDelay_KeyValue; собственные поля relay/fHandled не меняются до него. Унаследованный parser обрабатывает delay→M+dc и killtarget→M+e0, затем делегирует дальше. EAX у KeyValue зависит от ветви и helper и не является устойчивым boolean статуса; fHandled является наблюдаемой записью признанных ключей.

## 0x1010ea60 — CTriggerRelay_ObjectCaps

Возвращает нулевую маску возможностей, предварительно вызывая ObjectCaps связанного объекта M+14, если тот существует. Результат связанного объекта отбрасывается, но его побочные эффекты сохраняются.

thiscall без stack arguments, обычный RET; 15 байт1010ea60..1010ea6f exclusive. ECX=DWORD[M+14], TEST; ненулевой→CALL DWORD[[ECX]+40h]. Затем XOR EAX,EAX и RET в обеих ветвях. Нет OR/AND с базовой маской, кэширования или чтения M после callback. Нельзя заменить тело простым return0, если требуется сохранить вызов связанного объекта. Это также не DONT_SAVE=80000000h: relay не исключается из save этим собственным возвратом.

## 0x1010f8b0 — CTriggerRelay_Restore

Восстанавливает собственный блок из двух полей после CBaseDelay и возвращает полный результат reader. Не восстанавливает альтернативную цель отдельным собственным descriptor и не запускает relay после чтения.

thiscall(M,reader*), RET4, 49 байт1010f8b0..1010f8e1 exclusive. Сначала прямой10102850 с тем же M и reader. Полный EAX==0→немедленный return0 без своего блока. При любом ненулевом EAX заново читается исходный stack argument reader; ECX=reader, четыре DWORD ("CTriggerRelay",M,1021a5a0,2) передаются ReadFields10117010. Его полный EAX возвращается без boolean-нормализации. Нет собственного Spawn/Use, нормализации m_triggerType, rollback уже восстановленной базы или rebinding.

Native descriptors1021a5a0: m_triggerType offsetec FIELD_INTEGER=10 count1 flags0; m_sMaster offsetf0 FIELD_STRING=1 count1 flags0. String field подчиняется сериализатору строковых ID, не сохраняется как бессрочно действующий raw pointer. M+f4 m_iszAltTarget отсутствует в этих двух полях. И унаследованная таблица CBaseDelay содержит только delay+dc, killtarget+e0, activator+e4. Это отсутствие в разобранных таблицах, не доказательство конкретного значения alternate target после полного load: создание entity, map keyvalues и другие внешние механизмы нужно учитывать отдельно.

## 0x10110150 — CTriggerRelay_Save

Записывает собственные m_triggerType и m_sMaster после базовых данных, используя имя entity только как диагностическую метку владельца. Возвращаемый результат сохраняет ABI writer и не доказывает полную сохранность файла.

thiscall(M,writer*), RET4, 95 байт10110150..101101af exclusive. M сохраняется в ESI, исходный writer в EDI; прямой CBaseDelay_Save10102ac0(M,writer). EAX==0→return0 без собственного блока; любой ненулевой→продолжить. После base заново читаются M.pev и текущий S. Если свежий V.targetname offset!=0, ownerLabel=S+offset, иначе S+V.classname. Проверяется offset, не пустота строки; нет NULL guards.

ECX=сохранённый исходный writer, пять DWORD (ownerLabel,"CTriggerRelay",M,1021a5a0,2) передаются WriteFields1011adc0, полный EAX возвращается. В отличие от Restore, context здесь берётся из EDI, а не перечитывается из исходного stack slot после base. Таблица совпадает с Restore и содержит ровно два поля; ownerLabel не третье сохраняемое поле. Отсутствует rollback уже записанной базы. Ограничения WriteFields/ReadFields, string relocation, глобального overlay и частичного payload описаны в существующем serializer contract.

## 0x10111130 — CTriggerRelay_Spawn_NoOp

Пустой Spawn, привязанный к слоту +2c CTriggerRelay. Сам не устанавливает тип команды, master, alternate target, задержку или флаги entity.

Единственная инструкция C2 00 00, RET0; 3 байта10111130..10111133 exclusive. ECX и память не читаются, вызовов/записей нет, EAX не определяется этим методом. Нельзя выводить default triggerstate=ON из Spawn: преобразование незнакомого значения в1 относится только к разобранному KeyValue, если ключ действительно был передан.

## 0x10115680 — CTriggerRelay_Use

Проверяет master, выбирает обычную либо альтернативную цель, преобразует тип и числовое значение активации, затем при нужном флаге запрашивает удаление relay. Ветви SAME, ratio и закрытого master имеют разные правила; диагностические callbacks могут менять данные между чтениями.

thiscall(M,activator,caller,useType,floatValue), четыре DWORD, RET10h на всех выходах; 870 байт10115680..101159e6 exclusive. Activator сохраняется в EBX, исходный caller не используется. Master10119060(M+f0,activator) вызывается первым. Его ненулевой результат разрешает обычную ветвь; семантика самого master, включая отсутствующую цель/инверсию/context, остаётся в существующем server-targets contract.

**Master закрыт.** M+f4==0→только возможная диагностика при spawnflags&2 и выход; удаление по bit1 тоже не выполняется. При ненулевой alternate target проверяется signed DWORD V.spawnflags: если он <0, берётся входной useType; иначе M+ec без специальной обработки SAME=5. Прямой FireTargets10101ff0(S+alternate,activator,M,chosenType,+0.0f). Входной float, delay и killtarget в этой ветви не передаются. После callback свежие V и flags; при debug заново читаются master/alternate/targetname для сообщения, после него V/flags читаются снова. Далее общий remove-once tail.

**Master разрешён.** Входной useType сохраняется в EDI. При debug печатаются имя команды через decoder101168b0 и label activator: targetname, иначе classname, либо no-locus для NULL activator. После diagnostics заново читаются V.target и M.killtarget. Оба0→возможный перевод строки и ранний выход, без expression и удаления даже при bit1. Иначе ненулевой V.message запускает CalcRatio100b81e0(activator,S+message); его ST0 сужается до float32 в исходном stack slot floatValue. V перечитывается после evaluator; значение вычисляется даже если следующая ветвь его отбросит.

Свежий M+ec выбирает правила: 5 SAME→исходный входной useType из EDI и входной/вычисленный float; 2 SET/ratio→M+ec и тот же float; другие DWORD→M+ec и положительный float0. На non-SAME путях фактический M+ec перечитывается после optional diagnostic callback в101159a0, поэтому лог и отправленная команда могут расходиться при мутации. SAME сохраняет ранее выбранный входной тип даже если callback изменил M+ec. Float для SAME/ratio также перечитывается из stack slot после диагностики; generic path после неё заново обнуляет XMM0.

Обычная доставка: thiscall CBaseDelay_UseTargets10102930(M,activator,chosenType,value), три DWORD/RET12. Уже разобранная база при delay создаёт временный DelayedUse, где исходный float не сохраняется и позже отправляется0, а caller становится временной entity. Поэтому сохранение value в relay не означает сохранение value через отложенную цепь. При delay0 база сначала обрабатывает killtarget, затем обычные targets. Полное обходное поведение FireTargets, удаление получателей и переопределение команды префиксом имени — существующие отдельные contracts, не переписаны здесь.

**Диагностика.** Debug flag=bit2h; delay для текста сравнивается SSE с0: только ordered ±0 даёт now, nonzero/negative/Inf/masked NaN дают in-seconds. Это выбор строки сообщения, не отдельное назначение nextthink. Float delay/value повышаются до double для varargs; заранее положенный double не является вторым параметром decoder. Имена USE_TYPE2/5 остаются UNKNOWN в decoder, хотя обе команды имеют поведение в relay. Unmasked FP exceptions и все возможные режимы округления за рамками fixtures.

**Удаление.** После фактического normal/alternate dispatch читаются свежие flags. Bit1→UTIL_RemoveWithBossBarCleanup10119900(M). Если дополнительно bit2, перед ним AlertMessage получает лишь (1,"trigger_relay \"%s\" removes itself.\n"), без аргумента для %s: это native varargs defect. Нельзя описывать его как корректный вывод targetname или молча добавлять отсутствующий аргумент в точную модель оригинала. Тесты фиксируют стек вызова, не пытаются форматировать неопределённый vararg. После этого diagnostic callback решение об удалении не проверяется повторно. Непосредственного free в Use нет. Возвращаемый EAX incidental, не boolean успеха.

## 0x10115f90 — trigger_relay_ExportFactoryThunk

Экспорт trigger_relay передаёт управление фабрике CTriggerRelay. Это вход создания entity, а не непосредственный обработчик активации.

Полное тело5 байт E9 5B 28 FF FF: tail JMP101087f0, диапазон10115f90..10115f95 exclusive. Стек/аргумент/результат наследуются от factory; отдельного RET/Spawn/Use здесь нет. Ghidra разворачивает factory в псевдокод экспортного thunk, поэтому два сохранённых C-файла не означают две независимые реализации выделения памяти.

# Проверки и оставшиеся границы

capture.py закрепляет SHA оригинального DLL, C/index, восемь ASM, RTTI/export/vtable, таблицу triggerstate и две persistence-записи. Восемь свежих REA procedure_info подтверждают точные тела, включая настоящий 5-byte thunk. audit-lifecycle.md/audit-save.md и прежний audit-use-type.md содержат независимые разборы; fixtures_use.py/fixtures_save.py интерпретируют оригинальные инструкции с явными внешними callbacks. Полный native текст проверен независимо от fixtures.

Factory allocation/zero-fill, actual engine entity lifetime, resource/map contents, внешние serializer/base implementation paths и runtime fidelity всей игры этими проверками не подтверждаются. Отсутствие alternate target в собственном save-блоке сохраняется как наблюдение, не исправление. Старые REVIEW и contracts не заменяются; уже разобранные shared helpers повторно не засчитываются. Процент REVIEW — охват сохранённого декомпилята, не доля готовых собираемых исходников.
