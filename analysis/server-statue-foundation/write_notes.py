from pathlib import Path
import json
O=Path(__file__).resolve().parent;e=json.loads((O/'evidence.json').read_text(encoding='utf8'));cards=[]
animals=[('Eagle','statue_eagle','10073e50','10075aa0','10075030','10074ff0','10075530','101ba3d8','101ba9c0','10212d90'),('Horse','statue_horse','10073eb0','10075ab0','10075050','10075000','10075660','101ba620','101baa1c','10212db0'),('Lion','statue_lion','10073f10','10075ac0','10075070','10075010','10075790','101ba4fc','101ba9ec','10212da0'),('Owl','statue_owl','10073f70','10075ad0','10075090','10075020','100758c0','101ba2b4','101ba8e8','10212d80')]
allclasses=animals+[('PuzzleComplete','statue_puzzle_complete','10073fd0','10075ae0',None,None,'100759f0','101ba744',None,None)]
paths=list(dict.fromkeys([x['path']for x in e['source_c']+e['ranges']+e['support_documents']]+['analysis/server-statue-foundation/contract.md','analysis/server-statue-foundation/evidence.json',e['api_binding']['header']['path'],e['baseline_report']['path']]))
def add(a,n,s,*p):cards.append(dict(module='server',address='0x'+a,proposed_name=n,subsystem='puzzles',summary_ru=s,confidence='high',details_ru=[s,*p],evidence_paths=paths))
intro='''# Статуи: фабрики, экспортные входы, Precache и ObjectCaps

Pass 43: 18 новых адресов после 2368 REVIEW / 6287 pending. Это пять фабрик, пять коротких экспортных переходов, четыре Precache и четыре ObjectCaps. Полные saved C и native прочитаны отдельно для каждого адреса. Оригинальный server hl.dll: SHA-256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Игра и DLL не запускались; runtime parity не заявлена.

Навигация: [Use и интерфейс](../server-statue-use/contract.md), [направления и комбинация](../server-statue-directions/contract.md), [Spawn, startpos, Save/Restore и completion Use](../server-statue-lifecycle/contract.md). Эти прежние документы сохранены побайтно. Текущий пакет закрывает перечисленные входы, а не все карты, модели или движок.

Адреса и смещения записаны в hex, прочие числа — decimal, если явно не указан префикс 0x. M — объект; V — entvars; E — edict. Native использует V+0x20c для E, E+0x7c для private data и E+0x80 для entvars. Это соответствует закреплённому 32-bit SDK layout, а не размеру host pointer на машине анализа.

| Класс | Factory | Export thunk | vptr | Precache | ObjectCaps |
|---|---|---|---|---|---|
'''
intro+='\n'.join(f'| CStatue{x[0]} | {x[2]} | {x[3]} | {x[7]} | {x[4] or "inherited 1000df90"} | {x[5] or "inherited 1000df20"} |'for x in allclasses)+'\n'
intro+='''
## Supporting границы

GiveFnptrsToDll 100b4aa0 копирует 144 DWORD в engine table 10222f48, затем сохраняет globalvars pointer в 10223188; RET 8. Сопоставление header и native подтверждает CreateEntity: slot 21 / 10222f9c; PvAllocEntPrivateData: slot 63 / 10223044; PrecacheModel: slot 0 / 10222f48; PrecacheSound: slot 1 / 10222f4c; LoadFileForMe: slot 95 / 102230c4; FreeFile: slot 96 / 102230c8; AlertMessage: slot 61 / 1022303c. Реализация engine callbacks здесь не восстановлена и не исполнялась.

Model helper 10116990 — cdecl с одним path pointer. NULL или пустая строка вызывает AlertMessage(1,"Warning: modelname not specified\\n") и возвращает 0. Начальный '*' также возвращает 0 без загрузки. Иначе LoadFileForMe(path,NULL); при NULL result возврат 0, при успехе FreeFile(buffer), затем PrecacheModel(path), полный EAX возвращается. Отсутствие модели не вызывает локального fatal/early return у вызывающего Precache. Sound helper 10116a30 восстанавливает свой EBP и делает JMP [10222f4c]; исходный stack argument сохраняется, полного дополнительного вызова/возврата здесь нет. Его Ghidra warning о jumptable не означает switch.

Четыре Spawn 10075530 / 10075660 / 10075790 / 100758c0 сохранены как full supports: первым вызовом dispatch через virtual +0x30 они достигают соответствующего Precache, затем продолжают SetModel и настройку entity без проверки EAX Precache. Полный Spawn/state/persistence контракт остаётся в lifecycle. Собственные save descriptors животных: FIELD_INTEGER (type 10), m_iPosition, M+0x100, count 1, flags 0, ширина 4 bytes. Factory не записывает это поле; нулевое initial storage нельзя доказать только локальным телом factory.

RTTI пяти concrete классов и все сохранённые vtable slots закреплены raw PE bytes. Четыре ObjectCaps входят в slot +0x40 животных, а Precache — в +0x30. У completion эти slots унаследованы: 1000df20 и 1000df90; дополнительных concrete тел не придумано. Старые contracts и текущий пакет не доказывают, что любой runtime linked pointer имеет ожидаемый тип или что engine allocator всегда возвращает нулевую память.
'''
for animal,cl,fac,ex,pre,caps,spawn,vt,model,table in allclasses:
 size='0x104 bytes (260 decimal)' if pre else '0xdc bytes (220 decimal)'
 add(fac,f'CStatue{animal}_Factory_GetOrCreatePrivateData',f'Возвращает существующий private object либо создаёт CStatue{animal} для entvars.',
 f'Полное native тело {fac}..{int(fac,16)+91:08x}, 92 bytes. Cdecl, один DWORD stack argument V, обычный RET, ESI/EBP сохраняются. ECX не является входным this. При V==NULL вызывается engine CreateEntity(); nonzero E преобразуется в V=E+0x80 и сохраняется в исходный argument slot. При NULL E V остаётся NULL, после чего выполняется чтение [V+0x20c]; безопасного early return нет.',
 'Далее E=[V+0x20c]. Если E ненулевой и [E+0x7c] ненулевой, этот private pointer остаётся в EAX и сразу возвращается. На этой ветке нет записи pev/vptr, проверки RTTI, вызова constructor, Spawn или очистки состояния. Ghidra iRam00000004 на объединённой ветке не означает настоящий глобальный объект по адресу 4; native existing-private ветка просто обходит все stores.',
 f'Если E==NULL или private pointer==NULL: PvAllocEntPrivateData(E,{size.split(" bytes")[0]}) с аргументами справа налево; вызывающий снимает 8 bytes. Размер именно {size}. E==NULL не отсекается. Результат EAX сохраняется в stack argument slot; при nonzero записывается [EAX]=vptr {vt}, затем [EAX+4]=V, и EAX возвращается как pointer. Других object field stores нет; constructor/base initialization и callback assignment не вызываются.',
 'При allocation result NULL native выполняет XOR EAX,EAX и MOV [EAX+4],ESI, то есть попытку записи по адресу 4. Это оригинальная ошибка/граница аварии, а не clean NULL return, fallback allocation или действительное глобальное состояние. Исключения памяти и поведение engine allocator не моделируются; документация не исправляет этот путь.',
 f'PE export {cl} по адресу {ex} — единственный 5-byte E9 переход к этой factory. Экспорт не содержит второй копии 92-byte body. Allocation success не означает завершённый Spawn, загруженную модель или проверенную puzzle комбинацию.'+(' Собственный m_iPosition по +0x100 здесь не инициализируется.' if table else ' У completion размер меньше животных; own position descriptor не добавляется.'))
for animal,cl,fac,ex,pre,caps,spawn,vt,model,table in allclasses:
 exp=next(x for x in e['exports']if x['entry']=='0x'+ex)
 add(ex,f'{cl}_ExportThunk',f'Экспортный вход {cl} передаёт управление factory CStatue{animal}.',
 f'PE name точно "{cl}", ordinal {exp["ordinal"]}, entry {ex}. Native диапазон {ex}..{int(ex,16)+4:08x}, ровно 5 bytes: E9 rel32 к {fac}. JMP не создаёт новый return address, не меняет stack arguments и не выполняет дополнительный prologue. Возврат идёт из factory непосредственно исходному caller с plain RET; caller по-прежнему отвечает за свой единственный DWORD argument.',
 f'Развёрнутый Ghidra C повторяет фабричную логику, включая allocation и vtable {vt}, но эта логика физически находится только в {fac}. В данном primary нет собственного CreateEntity/allocator call, object store, Spawn или Precache. Карточка описывает отдельный экспортный адрес и его ABI-переход; количество реальных factory bodies остаётся пять.',
 'EAX результата и все native failure boundaries полностью наследуются от target factory. Символ PE доказывает доступность именованного входа, но не конкретную последовательность engine entity loading, успешность создания карты или наличие runtime caller. Проверка не выполняла экспорт.')
for animal,cl,fac,ex,pre,caps,spawn,vt,model,table in animals:
 add(pre,f'CStatue{animal}_Precache',f'Запрашивает precache модели {cl} и общего звука движения статуи.',
 f'Полное native тело {pre}..{int(pre,16)+23:08x}, 24 bytes. Slot {vt}+0x30. Stack arguments отсутствуют, ECX не читается; ordinary RET. Сначала push pointer {model} на точную строку "models/props/utomhusd/{animal.lower()}.mdl", direct CALL 10116990. Затем, без TEST результата, push 101ba910 на "statue_puzzle/statue_move.wav", direct CALL 10116a30. ADD ESP,8 снимает оба оставленных DWORD arguments после второго вызова.',
 'Model helper EAX игнорируется: sound callback достигается также после normal zero return helper (в том числе missing file). При normal return самой функции EAX остаётся от sound callback, без собственной нормализации или гарантии boolean success; тип void у Ghidra не доказывает, что EAX очищен. Функция не пишет M/V, не проверяет наличие модели после загрузки и не устанавливает model index объекту.',
 f'Подтверждённый concrete caller — Spawn {spawn}: его первый virtual +0x30 при неизменном vptr ведёт сюда; затем Spawn продолжает собственную работу независимо от результата. Model wrapper, sound tail bridge и API table закреплены full C/native supports. Загружать/менять ресурсы при reverse не требовалось; фактическое наличие ресурса, cache state и engine errors остаются runtime boundary.')
for animal,cl,fac,ex,pre,caps,spawn,vt,model,table in animals:
 add(caps,f'CStatue{animal}_ObjectCaps',f'Вызывает ObjectCaps связанного объекта при наличии ссылки и возвращает нулевые caps для {cl}.',
 f'Полное native тело {caps}..{int(caps,16)+14:08x}, 15 bytes. Thiscall ECX=M, без stack arguments, plain RET. Slot {vt}+0x40. Первой инструкцией ECX=[M+0x14], затем TEST ECX; NULL linked pointer пропускает callback. При nonzero: EAX=[ECX], CALL [EAX+0x40] с ECX равным linked object. Это обычный indirect CALL, не tail JMP.',
 'После callback либо NULL ветки всегда XOR EAX,EAX и RET: полный 32-bit результат равен 0 при нормальном завершении. Возвращённые linked caps игнорируются, не OR/AND с собственными флагами. Callback может иметь side effects; убрать его только потому, что итог равен 0, было бы изменением оригинального поведения.',
 'M==NULL, повреждённый linked pointer и неверная linked vtable не защищены. Нет рекурсивного cycle guard: если runtime связь направлена на себя/цикл и targets dispatch сюда, callback может рекурсировать. Это условная граница, не утверждение о наличии такого цикла в карте. Локально не вызывается base ObjectCaps и не изменяются поля M; глубина и эффекты динамического linked target не восстановлены этим конкретным телом.')
assert [x['address'][2:]for x in cards]==e['primary']
tail='''
## Границы и воспроизводимость

capture.py сохраняет 18 primary, семь full supports, полные native byte ranges, PE exports, RTTI, descriptors, literals и API slots. verify.py независимо строит PE map, проверяет каждый конкретный адрес, реальный E9 target, native размеры и return/callback порядок, а также соответствие contract и notes. Pending baseline сохранён до интеграции; replay не зависит от того, стали ли эти карточки REVIEW позднее.

Закрываются только перечисленные 18 адресов. Пять экспортов являются thunks, а не пятью новыми фабричными алгоритмами. Механики Spawn/Save/Restore/directions уже описаны в связанных пакетах; ресурсы и движок не восстановлены этим пакетом. Старые документы не переписывались. Коммиты и игровые изменения не выполнялись.
'''
(O/'contract.md').write_text(intro+'\n'.join('\n## '+x['address']+' — '+x['proposed_name']+'\n\n'+'\n\n'.join(x['details_ru'])+'\n'for x in cards)+tail,encoding='utf8',newline='\n')
(O/'notes.json').write_text(json.dumps(dict(functions=cards,subsystems=[]),ensure_ascii=False,indent=2)+'\n',encoding='utf8',newline='\n');print('PASS',len(cards),'full cards')
