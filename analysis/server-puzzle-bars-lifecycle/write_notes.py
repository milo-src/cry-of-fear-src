from pathlib import Path
import json
O=Path(__file__).resolve().parent;R=O.parents[1];e=json.loads((O/'evidence.json').read_text(encoding='utf8'));cards=[]
groups=[('CPuzzleBar2','cof_puzzlebar2','101b6438','10061c00','10062ba0','10062bf0','100632e0','100630a0'),('CPuzzleBar3','cof_puzzlebar3','101b6680','10061c60','10062bb0','10062ce0','100632f0','10063110'),('CPuzzleBar4','cof_puzzlebar4','101b68c8','10061cc0','10062bc0','10062dd0','10063300','10063180'),('CPuzzleBar5','cof_puzzlebar5','101b6b10','10061d20','10062bd0','10062ec0','10063310','100631f0'),('CPuzzleBar','cof_puzzlebar','101b6184','10061d80','10062be0','10062fb0','100632d0','10063260')]
def add(a,n,s,*p):
 cards.append(dict(module='server',address='0x'+a,proposed_name=n,subsystem='puzzles',summary_ru=s,confidence='high',details_ru=[s,*p],evidence_paths=list(dict.fromkeys([r['path']for r in e['source_c']+e['ranges']+e['support_documents']]+['analysis/server-puzzle-bars-lifecycle/contract.md','analysis/server-puzzle-bars-lifecycle/evidence.json',e['api_binding']['header']['path']]))))
intro='''# CPuzzleBar1..5: factory, precache, Spawn и export

Pass39: ровно20 новых primary, baseline2261 REVIEW /6394 pending. Двадцать полных saved C и native тел прочитаны по отдельности, хотя families похожи. Они были support в pass37; это первый primary REVIEW этих конкретных адресов. Оригинальная hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Только статические контракты поведения; не оригинальные исходники и не runtime/visual verification.

[Use и BarCheck пяти планок](../server-puzzle-bars/contract.md) → [кнопка, boilercheck и UI](../server-puzzle-bar-button/contract.md). Этот пакет дополняет их созданием и начальным состоянием. [CBaseMonster persistence](../server-monster-state/contract.md), [serializer](../server-serializer/contract.md), [animation state](../server-animation-state/contract.md) — закреплённые supporting границы. Старые contract/notes не изменены.

M=this, V=*(M+4), G=*(10223188). Все offsets и адреса hex; размеры bytes явно указаны decimal. Типы V подтверждены ENTVARS descriptors: solid10c, movetype108, iuser1=248, iuser2=24c, iuser3=250. MONSTER descriptors: m_bloodColor31c, m_MonsterState224. Имена closed/spark latch — смысл из Use/BarCheck, не дополнительные исходные имена полей. iuser3 — начальное ненулевое/нулевое состояние, не битовая маска в данных Spawn.

| Класс | Factory | Vtable | Precache+30 | Spawn+2c | Export entry | Use+e8 |
|---|---|---|---|---|---|---|
'''
intro+='\n'.join('|'+owner+'|'+fac+'|'+vt+'|'+pre+'|'+spawn+'|'+exp+' ('+entry+')|'+use+'|'for owner,exp,vt,fac,pre,spawn,entry,use in groups)+'\n'
intro+='''
RTTI каждого vptr подтверждает отдельный CPuzzleBar класс и цепь CBaseMonster/CBaseToggle/CBaseAnimating/CBaseDelay/CBaseEntity. Все пять +38→100c1ec0 CBaseMonster_Save, +3c→100c19a0 CBaseMonster_Restore, +1c0→10014b30 (RET0/no-op). Собственных Save/Restore у этих concrete vtables нет: они не создаются искусственно ради дополнительных карточек. Native exports расположены base,2,3,4,5, а factories/Spawn —2,3,4,5,base; таблица выше не предполагает одинаковый индексный порядок.

## Общие support paths

Precache helper10116990(name) не безусловный enginePrecacheModel: NULL/empty→AlertMessage(type1,"Warning: modelname not specified\\n"),return0; leading'*'→return0 без LoadFile; иначе engineLoadFileForMe(name,NULL)102230c4, приNULLreturn0; приnonNULL engineFreeFile102230c8, затем enginePrecacheModel10222f48, вернутьEAX. В пяти callers передаётся существующий nonempty literal обычного пути, но наличие самого model file этим анализом не подтверждено. Caller игнорирует результат; Spawn всё равно продолжает SetModel независимо от успеха Precache. Нет исправленного fallback model.

1011a030(V,mins,maxs) получает V.edict20c и вызывает engineSetSize10222f5c; математических изменений bounds внутри wrapper нет. Engine callbacks могут менять объект, а callers многократно перечитывают M.pev. Engine relink/model-cache behavior остаётся внешним.

100c20c0(M,name)→1000e9b0→GetModelPtr→1000f530 sequence lookup. При signed result>=0 сбрасывает V.frame134=0, если V.sequence12c!=result ИЛИ M.m_fSequenceLoopsfc==0, затем V.sequence=result, ResetSequenceInfo1000e9e0,virtual+1c0. Во всех пяти vtables последняя функция10014b30 — ровно RET0: она не меняет bounds. Sequence helper сохраняет frame при том же looping sequence. ResetSequenceInfo через1000f290/1000e8b0 обновляет Mec/Mf0 и flags; Mfc=flags&1,V.animtime138=G.time,V.framerate13c=1,Mf8=0,Mf4=freshG.time. Полные внутренние lookup/info algorithms закреплены в animation contract, не новые primary здесь.

Если sequence lookup отрицательный,100c20c0 отправляет AlertMessage(type2,"%s has no sequence named:%f\\n",classnamePtr,namePtr) и затем freshV.sequence=0 без reset frame/info. Native передаёт namePtr одним DWORD к %f; ошибку формата не исправляем. Spawn не откатывает latch при lookup failure. Helper100c20c0 отдельно исследуется как primary в соседнем пакете прохода39; здесь он только support, двойного подсчёта нет.

Inherited Save100c1ec0(M,W):10102b20,при0return0; затем writer1011adc0(label,"CBaseMonster",M,10216e08,49), label=freshG.stringBase+(freshV.targetname1d0!=0?targetname:classname0). Возвращает полныйEAX. Inherited Restore100c19a0(M,R):10102890,при0return0; ReadFields10117010("CBaseMonster",M,10216e08,49), сохранитьstatus;100c1a70 route cleanup, M230/M22c/M214=0; invalid enemy EHANDLE184→M180=0; вернуть сохранённыйstatus. Post-cleanup выполняется и принулевом результате собственного ReadFields. Дальнейшие serializer/route/handle helpers остаются pinned boundaries. Здесь нет отдельного CPuzzleBar save block; не объявляется полная runtime save/load parity.
'''
for owner,exp,vt,fac,pre,spawn,entry,use in groups:
 add(fac,owner+'_Factory','Создаёт bare '+owner+' или возвращает существующий edict.private без проверки типа.',
 f'Полное native тело{fac}..{int(fac,16)+91:08x},92 bytes,cdecl(entvars*),EAX object. Factory принадлежит{owner}: vptr{vt} устанавливается непосредственно в allocation branch, RTTI и export{exp}→{entry} закреплены независимо.',
 'Если V==NULL:CreateEntity10222f9c; приуспехе V=edict+80. Затем V20c→edict; nonNULL edict и nonNULL edict.private7c→немедленно вернутьprivate. Нет RTTI check, сброса существующего объекта либо повторного constructor.',
 f'Иначе PvAllocEntPrivateData(edict,0x368 bytes =872 decimal) через10223044. ПриnonNULL пишет [object]={vt},[object+4]=V иreturn. AllocationNULL выбирает XOR EAX,EAX затем запись[EAX+4]=V; failedCreateEntity также не даёт безопасногоreturn и приводит кNULL V dereference. Native failure paths оставлены какесть.',
 'Тело не вызывает Spawn, base constructor, MonsterInit, Precache или zeroing state. Предположения о нулевой памяти от engine allocator не заменяют отсутствующие локальные stores. Выделение0x368 не доказывает, что все байты объекта имеют собственные CPuzzleBar fields.')
for owner,exp,vt,fac,pre,spawn,entry,use in groups:
 add(pre,owner+'_Precache','Запрашивает precache единственной модели puzzle_bar.mdl для '+owner+'.',
 f'Native{pre}..{int(pre,16)+11:08x},12 bytes,RET,ECX не читается. Slot+30 таблицы{vt} указывает именно сюда. Push literal101b63c8 "models/props/inomhusd/puzzle_bar.mdl"; CALL10116990; POP ECX;RET. HelperEAX остаётся в регистре, но virtual caller Spawn его не проверяет.',
 'Нет звуков/keypad precache, MonsterInit, собственного fallback или изменения M/V. Проверка existence→free→enginePrecacheModel происходит внутри support10116990, поэтому не следует подменять этот вызов безусловным engine request. Все пять конкретных тел прочитаны отдельно; совпадение semantics не означает одну общую функцию.')
for owner,exp,vt,fac,pre,spawn,entry,use in groups:
 add(spawn,owner+'_Spawn','Задаёт модель, bounds и начальные open/closed latches для '+owner+'.',
 f'Native{spawn}..{int(spawn,16)+233:08x},234 bytes,__thiscall ECX=M,noargs RET. Owner подтверждён vtable{vt}+2c; first virtual+30 в конкретном классе→{pre}. Порядок: Precache; engineSetModel(V.edict,"models/props/inomhusd/puzzle_bar.mdl");1011a030(freshV,mins,maxs), где mins=(-4,-4,+0),maxs=(4,4,32), всеfloat32. Вектора локальные наstack, не shared BSS.',
 'Затем freshV.solid10c=0; freshV.movetype108=8; M.m_bloodColor31c=-1; M.m_MonsterState224=0; V.iuser1=0; freshV.iuser2=0; freshV.iuser3 проверяется наDWORD!=0. Между bloodColor/state и iuser1 используется уже захваченный V; между последующими entvars stores M.pev перечитывается. Native не присваивает health/deadflag, angles, gravity, velocity, target или parent.',
 'Если iuser3!=0: в том же V сначала iuser1=1, затем100c20c0(M,"closed") @101b63f0 иreturn. После helper iuser1 не восстанавливается: reentrant mutation не отменяется. Если iuser3==0:100c20c0(M,"opened") @101b63f8, затем freshV.iuser1=0 иreturn. Именно closed/opened начальные sequence names, а не close/open переходы из Use. Любое ненулевое iuser3, включаяотрицательное, выбираетclosed.',
 'Обе ветки начинают с iuser2=0 и не выставляют spark latch1. Начальная закрытая планка сама не запускает BarCheck, sparks, звуки, targets либо UI. Нет вызова MonsterInit, назначения ThinkM78/UseM80 или scheduling. Concrete Use остаётся вslot+e8='+use+'; последующий Use назначает общий BarCheck как Think M78 по предыдущему пакету.',
 'Sequence failure не откатывает уже выставленные latches; opened-ветка всё равно делает финальныйfresh store0. Ни длительность модели, ни frame stepping/render, ни привязка всех планок к конкретной карте здесь не восстанавливаются. SetModel перед SetSize; последующий sequence virtual+1c0 — no-op у этого concrete класса, bounds не пересчитывает.')
for owner,exp,vt,fac,pre,spawn,entry,use in sorted(groups,key=lambda g:int(g[6],16)):
 add(entry,exp+'_Export','Экспорт '+exp+' передаёт управление factory '+owner+'.',
 f'Native{entry}..{int(entry,16)+4:08x},ровно5 bytes E9→{fac}. PE export name/ordinal/RVA и signedrel32 destination проверены raw. Это cdecl(entvars*) tail thunk: stackargument и EAX result наследуются factory; отдельного this argument или очисткиstack нет.',
 f'Ghidra разворачивает factory-like псевдокод в exported C, но исполняемое тело содержит толькоjump. Не дублирует allocation, не вызываетSpawn{spawn} автоматически и не гарантирует object validation. Связь сclassname{exp} выводится из export symbol, не из чтения конкретнойкарты.')
tail='''
## Проверки и незакрытые границы

capture.py сохраняет все двадцать native ranges и full saved C, девять критических supports, пять RTTI/vtables, descriptors, literals/API, PE exports, full-text aligned E8/E9 scan и ограниченные exact LE32/lexical references. Эти scans не дают полного runtime call graph. verify.py независимо сопоставляет bytes с PE через struct, проверяет каждыйfactory/vptr/thunk/Precache/Spawn по отдельности, порядокопераций и таблицы. Initial pending evidence сохраняется для replay после центральнойинтеграции.

Закрыты только20 локальных lifecycle entrypoints. Use/BarCheck и кнопка уже описаны отдельнымипакетами; maps/client UI/model availability/physics/frame progression остаются внешними. Ни одинsupport не добавляетсявREVIEW. Старые hash-pinned contract/notes сохранены байт-в-байт; новыйпакет является продолжениемнавигации. Игровыеисходники иoriginalresources не изменялись, игране запускалась.
'''
assert [c['address'][2:]for c in cards]==e['primary']
(O/'contract.md').write_text(intro+'\n'.join('\n## '+c['address']+' '+c['proposed_name']+'\n\n'+'\n\n'.join(c['details_ru'])+'\n'for c in cards)+tail,encoding='utf8',newline='\n')
(O/'notes.json').write_text(json.dumps(dict(functions=cards,subsystems=[]),ensure_ascii=False,indent=2)+'\n',encoding='utf8',newline='\n');print('PASS',len(cards),'full cards')
