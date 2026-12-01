# CLocusAlias: активная цель, отложенная смена и сохранение

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь primary C/native body прочитаны полностью; десять support bodies сохранены и сверены с PE. Игра и исходники реализации не изменялись. Имена методов предложены для восстановления поведения, а не найдены в потерянных исходниках.

## Маршрут и данные

`locus_alias` 100ba010 → factory 100b7f90 → vtable 101d2c44. RTTI: CLocusAlias → CBaseAlias → CPointEntity → CBaseEntity. Таблица содержит 75 function pointers до +128 включительно; после неё в +12c начинается строка CLocusAlias, а не ещё один virtual method.

Обозначения: M — объект; V=*(M+4); G=*10223188; S=*(G+98); Hactive=M+e0 (`m_hValue`), Hpending=M+e8 (`m_hChangeTo`). Каждый EHANDLE — пара edict pointer и serial. M+dc — унаследованный `m_pNextAlias`, M+60 bit1000 — флаг очереди. Активный и отложенный handles подтверждены descriptor table 10216c18: два поля type4, count1, flags0. Base queue link подтверждён ранее разобранной CBaseAlias table 102110d8, type3 CLASSPTR.

Связи: slot48 инициализирует active из netname; slot e8 Use обновляет pending и ставит M в очередь; внешний FlushAliases вызывает slot128 для commit; resolver `*alias` вызывает slot11c для перечисления активной цели. Событие Use не означает немедленную смену результата Follow.

Основания: [evidence](evidence.json), [capture](capture.py), [PE verifier](verify.py). Зависимости: [targets/queue](../server-targets/contract.md), [alias state и save ABI](../server-alias-state/contract.md), [serializer](../server-serializer/contract.md). Engine EntOffsetOfPEntity — slot70/10223060, не IndexOfEdict. Внешний порядок engine dispatch и полная alias recursion policy не выводятся из одного класса.

## 0x100b7f90 — CLocusAlias_CreatePrivate

Фабрика CLocusAlias: cdecl(V), EAX=object, 92 native байта. Выделяет f0/240 байт private data, записывает vtable 101d2c44 и V в +4. Существующий private object возвращается без проверки класса, размера или повторной инициализации handle.

При NULL V вызывает engine CreateEntity slot21, при успехе V=edict+80. Далее использует V+20c→edict и edict+7c→private. При отсутствии private object вызывает PvAllocEntPrivateData slot63 с edict и f0. Записывает только vtable/V; здесь нет memset, обнуления handles/queue link или constructor chain. Failed CreateEntity оставляет чтение NULL+20c; failed allocation записывает V по NULL+4. Это native ветви, а не утверждение об их достижимости на штатной карте.

RTTI и 75 slots фиксируют: predicate24→1000dab0 (return1), Spawn2c→10102c40, KeyValue34→1000dba0, Save38→100b97d0, Restore3c→100b9710, Activate48→100b96c0, Usee8→100b9990, Follow11c→100b9200, Commit128→100b91e0. Унаследованные setter120→1000d530 и setter124→1000d500 не заменены: первый преобразует entity в targetname и вызывает второй, который диагностирует невозможность смены. Их нельзя считать синонимом локального Use со staging activator.

## 0x100ba010 — locus_alias_ExportThunk

PE export locus_alias, ordinal 662, представляет пятибайтовый JMP 100b7f90: e9 7b df ff ff. ABI и возвращаемый EAX принадлежат фабрике; отдельного создания объекта здесь нет.

Развёрнутый фабричный псевдокод Ghidra не заменяет native границу export. Имя, ordinal/address и instruction bytes сохранены раздельно. Ни export, ни фабрика не выполняют Activate или commit pending state.

## 0x100b96c0 — CLocusAlias_ActivateFromNetname

Activate slot48: thiscall M, обычный RET, native body 48 байт. Разрешает S+M.V.netname через 10118590(NULL,name), затем присваивает возвращённую сущность активному EHANDLE M+e0 через 10017740.

Используется resolver без дополнительного locus context, а не 10118500(NULL,name,activator). Он сначала пробует special-name 10118980, затем targetname fallback 10118480. Поэтому начальное имя может использовать ранее описанный alias/group синтаксис, но входного activator у данного метода нет. Нулевой результат прямо передаётся EHANDLE assign и очищает оба DWORD active. Ненулевой объект даёт edict из object.V+20c и serial из edict+4; если edict NULL, helper записывает NULL pointer, но не обновляет прежний serial. Valid всё равно считает такой handle недействительным.

Activate не изменяет pending, не ставит M в очередь и не вызывает FlushAliases. Он не переиспользует сохранённое pending значение. Полный lifecycle вызовов Activate после загрузки принадлежит engine и не доказывается этим локальным методом.

## 0x100b9990 — CLocusAlias_UseStageActivator

Use slot e8: thiscall M, четыре stack args (activator,caller,useType,value), RET 10h, 34 native байта. Читает только activator и присваивает его EHANDLE M+e8; затем вызывает cdecl QueueAlias101172e0(M).

Caller, useType и value игнорируются: нет toggle/ON/OFF gate, нет немедленного active assignment и нет FireTargets. NULL activator очищает pending, но не active; будущий commit очистит active. Повторный Use до commit перезаписывает pending последним activator, а queue helper не добавляет дубликат pointer identity.

Queue helper при ненулевом world=*10223190 устанавливает M+60 bit1000, использует world+fc как head и M+dc как next, добавляет новый узел в хвост и задаёт его next=0. Если M уже встречается в списке, link повторно не обнуляется. При NULL world helper только диагностирует ошибку и возвращает: pending уже обновлён, active остаётся прежним, успешное добавление не произошло. Эти effects не атомарны с EHANDLE assignment.

## 0x100b91e0 — CLocusAlias_CommitPending

Commit slot128: thiscall M, обычный RET, 29 native байт. Копирует DWORD pending edict M+e8 в active M+e0, затем DWORD pending serial M+ec в active M+e4. После этого вызывает 10017740(ECX=M+e8, NULL), очищая оба DWORD pending.

Это прямое копирование пары, без Resolve/Valid или проверки lifetime. Stale pending может стать stale active, а Follow позже отвергнет его по serial. Метод не очищает M+60 dirty bit, не меняет next/head и не освобождает entity; это работа внешнего FlushAliases10118700.

Подтверждённая queue связь: Flush проверяет head+60 bit1000 и вызывает head.virtual128; после callback перечитывает world/head, очищает dirty bit у текущей головы и продвигает head через next. Это не snapshot списка и не гарантированный «конец внешнего Use»: вложенный FireTargets/flush может сделать commit раньше завершения внешнего перечисления. Прямой вызов commit без pending скопирует нулевую пару, независимо от dirty state.

## 0x100b9200 — CLocusAlias_FollowAfterEntity

Follow slot11c: thiscall M, stack(startEntity), RET4, EAX=активная сущность или NULL, 98 native байт. Сначала Valid10017780(M+e0); при нуле возвращает 0. Для NULL start сразу возвращает Resolve10017790(active).

При ненулевом start отдельно вызывает Resolve100177a0(active), без проверки его результата читает activeEntity.V.edict и передаёт в engine EntOffsetOfPEntity slot70. Затем получает offset startEntity.V.edict. Сравнение signed CMP/JLE возвращает NULL, если active offset <= start offset; только строго больший offset допускает ещё один Resolve10017790(active), чей результат возвращается. Это фильтр единственной активной цели по edict offset, не сравнение private pointers и не поиск следующего объекта по targetname.

Valid проверяет лишь ненулевой edict и совпадение serial через 10017ba0; не гарантирует ненулевой private data edict+7c. Каждый Resolve снова проверяет handle и читает private data. Между первоначальным Valid, двумя engine callbacks и последним Resolve нет snapshot/lifetime lock. При start!=NULL исчезнувший private object может привести к NULL dereference; при последнем Resolve метод может вернуть другую текущую цель, если callback изменил active handle. Защитную проверку или кеширование нельзя приписывать оригиналу.

## 0x100b97d0 — CLocusAlias_Save

Save slot38: thiscall M, stack(saveContext), RET4, 95 native байт. Сначала CBaseAlias_Save1000e0c0(M,context); при EAX0 немедленно возвращает этот ноль. Иначе вызывает WriteFields1011adc0 для блока CLocusAlias и двух EHANDLE descriptors 10216c18.

Перед writer меняет ECX на saveContext, stack args: (ownerLabel,"CLocusAlias",M,table,2). OwnerLabel=S+targetname, если string_t V+1d0 ненулевой, иначе S+classname; это diagnostic label, не имя блока. Core EAX проходит без преобразования к RET4, хотя Ghidra показывает void. Raw строка блока находится 101d2d70 сразу за vtable.

Base chain сначала сохраняет CBaseEntity, затем CBaseAlias с m_pNextAlias type3. Собственный блок содержит m_hValue +e0 и m_hChangeTo +e8, type4/count1/flags0. Отложенное состояние не transient-only; сериализатор применяет свои правила EHANDLE remapping. Wrapper не делает commit, не очищает pending и не снимает dirty bit. Ненулевой return writer не доказывает транзакционную успешность всех нижележащих записей; это описано в serializer contract.

## 0x100b9710 — CLocusAlias_Restore

Restore slot3c: thiscall M, stack(restoreContext), RET4, 49 native байт. Вызывает CBaseAlias_Restore1000e000; при EAX0 завершает работу. Иначе передаёт ReadFields10117010 контекст в ECX и stack("CLocusAlias",M,10216c18,2), возвращая core EAX без изменения.

Восстанавливает оба handle через descriptor semantics; не вызывает Activate, Use, queue/flush или повторный поиск netname. Не валидирует собственным кодом, доступны ли целевые entities после чтения. Не откатывает уже восстановленный inherited state при отказе собственного блока. Согласованность world head, next links, dirty flags и handle remapping зависит от внешней последовательности restore, не от этих 49 байт.

## Границы и следующий маршрут

18 C/18 native ranges, native RTTI/75 slots, собственные два EHANDLE descriptors, четыре выбранных ENTVARS fields, три engine API bindings и export сверяются отдельно от авторского semantic review. Support captures не получают новые REVIEW. Второй аналитик и runtime-equivalence не заявлены.

Следующий класс CLocusBeam: factory 100b7ff0, export 100ba020, Spawn100b98f0, Precache100b96f0, KeyValue100b9270, Save100b9830, Restore100b9750, Use100b99c0. Его endpoints, beam flags и schedule требуют отдельного native разбора; текущий контракт их не закрывает.
