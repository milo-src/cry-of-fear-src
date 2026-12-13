"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'100393e0': [[268669920, 268670012]], '10039440': [[268670016, 268670098]], '100394a0': [[268670112, 268670194]], '10039500': [[268670208, 268670213]], '10039510': [[268670224, 268670229]], '10039520': [[268670240, 268670257]], '10039540': [[268670272, 268670871]], '100397a0': [[268670880, 268670978]], '10039810': [[268670992, 268671346]], '10039980': [[268671360, 268671459]], '100399f0': [[268671472, 268671672]], '10039ac0': [[268671680, 268671732]], '10039b00': [[268671744, 268672075]], '10039c50': [[268672080, 268672571]], '10039e40': [[268672576, 268672581]], '10039e50': [[268672592, 268672684]], '10039eb0': [[268672688, 268672770]], '10039f10': [[268672784, 268672866]], '10039f70': [[268672880, 268672885]], '10039f80': [[268672896, 268672901]], '10039f90': [[268672912, 268672929]], '10039fb0': [[268672944, 268673543]], '1003a210': [[268673552, 268673782]], '1003a310': [[268673808, 268673906]], '1003a380': [[268673920, 268674584]], '1003a620': [[268674592, 268674691]], '1003a690': [[268674704, 268674947]], '1003a790': [[268674960, 268675012]], '1003a7d0': [[268675024, 268675355]], '1003a920': [[268675360, 268675851]], '1003ab10': [[268675856, 268675978]], '1003ab90': [[268675984, 268675989]], '1003ca00': [[268683776, 268683868]], '1003ca60': [[268683872, 268683954]], '1003cac0': [[268683968, 268684050]], '1003cb20': [[268684064, 268684069]], '1003cb30': [[268684080, 268684085]], '1003cb40': [[268684096, 268684113]], '1003cb60': [[268684128, 268684210]], '1003cbc0': [[268684224, 268684885]], '1003ce60': [[268684896, 268685126]], '1003cf60': [[268685152, 268685163]], '1003cf90': [[268685200, 268685554]], '1003d100': [[268685568, 268685667]], '1003d170': [[268685680, 268685948]], '1003d280': [[268685952, 268686004]], '1003d2c0': [[268686016, 268686347]], '1003d410': [[268686352, 268686843]], '1003d600': [[268686848, 268686984]], '1003d690': [[268686992, 268686997]]}
THUNKS={'10039e40':0x100393e0,'1003ab90':0x10039e50,'1003d690':0x1003ca00}

def verify():
 e=read(P/'evidence.json');b=Path(e['binary']).read_bytes()
 digest='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 assert e['sha256']==sha(b)==digest and e['target_executed'] is False
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 machine,count=struct.unpack_from('<HH',b,nt+4);assert machine==0x14c
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(count)]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in e['source_c']+e['support_documents']+e['ranges']:
  assert sha((R/q['path']).read_bytes())==q['sha256'],q['path']
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==50 and len(e['ranges'])==50
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==8732
 required_support={'analysis/full-reverse-pass275-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','external/hlsdk-portable/engine/studio.h','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md'}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['audit-identity.md','audit-identity.json','audit-faceless.md','audit-faceless.json','audit-variant.md','audit-variant.json','audit-faster.md','audit-faster.json']}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['fixtures_faceless.py','fixtures_faceless.md','fixtures_variant.py','fixtures_variant.md','fixtures_faster.py','fixtures_faster.md','review-identity.md','review-faceless.md','review-variant.md','review-faster.md']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(50)]}
 assert required_support <= {q['path']for q in e['support_documents']}
 ins={};rows=0
 expected=[(a,lo,hi)for a,rs in PRIMARY.items()for lo,hi in rs]
 for q,(a,lo,end) in zip(e['ranges'],expected):
  assert(q['entry'],q['start'],q['end_exclusive'])==('0x'+a,hex(lo),hex(end))
  assert q['binary_range_sha256']==sha(raw(lo,end-lo));pos=lo
  for line in (R/q['path']).read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code);rows+=1
   fields=line.split('\t')
   if len(fields)>=3 and re.fullmatch('[0-9a-f]{8}:',fields[0]):ins[int(fields[0][:-1],16)]=' '.join(fields[2].split())
  assert pos==end
 for q in e['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 index=read(R/'decompiled/server/partial-pass/index.json');assert index['target_sha256']==digest
 for folder,addresses in [('rea',list(PRIMARY))]:
  d=P/folder;assert read(d/'verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
  request=read(d/'request.json');assert request['sha256']==digest and request['target_executed'] is False
  assert request['queries']==[dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a))for a in addresses]
  records=read(d/'evidence.json')['records'];assert len(records)==len(addresses)
  for i,(a,rs) in enumerate((a,PRIMARY[a])for a in addresses):
   q=read(d/f'{i:03d}-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info'
   assert q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==digest
   assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
   info=q['normalized_result'];body=info['body'];assert info['entrypoint']=='0x'+a
   assert body['ranges']==[dict(start=hex(lo),end=hex(hi-1))for lo,hi in rs]
   assert body['available'] and body['contains_entry'] and body['non_contiguous']==(len(rs)>1)
   assert body['total_bytes']==sum(hi-lo for lo,hi in rs) and body['span_bytes']==rs[-1][1]-rs[0][0]
   prev=next(x for x in index['functions']if x['address']=='0x'+a);c=next(c for c in e['source_c']if c['entry']=='0x'+a)
   assert c['entry']==prev['address'] and c['sha256']==prev['sha256'] and prev['body']['ranges']==body['ranges']
   assert c['path']==f'decompiled/server/partial-pass/functions/0x{a}.c' and c['primary'] is True
   if a in THUNKS:assert info['classification']['thunk'] and info['classification']['thunk_target']==hex(THUNKS[a])
 # Independently decode all direct transfers and ensure internal destinations are instruction starts.
 calls=[];branches=[]
 for at,text in ins.items():
  op=raw(at,1)[0];target=None
  if op in [0xe8,0xe9]:target=at+5+struct.unpack('<i',raw(at+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:target=at+2+struct.unpack('<b',raw(at+1,1))[0]
  elif op==0x0f and 0x80<=raw(at+1,1)[0]<=0x8f:target=at+6+struct.unpack('<i',raw(at+2,4))[0]
  if target is not None:
   assert text.endswith(hex(target)),(hex(at),text,hex(target))
   (calls if op==0xe8 else branches).append((at,target))
   for a,lo,end in expected:
    if lo<=target<end:assert target in ins

 u32=lambda a:struct.unpack('<I',raw(a,4))[0]
 identity=read(P/'audit-identity.json');assert identity['sha256']==digest and identity['target_executed'] is False
 assert identity['primary_count']==6 and identity['primary_bytes']==291
 audited=set()
 def native_audit(q,a,end,code,asm):
  assert raw(a,end-a)==code and sha(code)==q['native_sha256']
  pos=a;decoded={}
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);bc=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bc))==bc;pos+=len(bc)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):decoded[int(fs[0][:-1],16)]=' '.join(fs[2].split())
  assert pos==end
  for at,t in decoded.items():
   if at in ins:assert ins[at]==t
  return decoded
 for q in identity['primary']:
  a=int(q['address'],16);assert len(q['ranges'])==1;end=int(q['ranges'][0]['end_exclusive'],16)
  assert PRIMARY[q['address'][2:]]==[[a,end]] and len(bytes.fromhex(q['native_hex']))==q['byte_count']
  dec=native_audit(q,a,end,bytes.fromhex(q['native_hex']),q['assembly']);assert len(dec)==q['instruction_count']
  assert sha((R/q['source']).read_bytes())==q['source_sha256'];audited.add(q['address'][2:])
 # RTTI, every slot and every delta against the actual parent, rather than a guessed base.
 assert len(identity['classes'])==3 and sum(len(t['slots'])for t in identity['classes'])==435
 assert [t['name']for t in identity['classes']]==['CFaceless','CFacelessV','CFaster']
 for t in identity['vtables']:
  vt=int(t['vptr'],16);col=int(t['col'],16);td=int(t['type_descriptor'],16);chd=int(t['chd'],16);bca=int(t['base_array'],16)
  assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert raw(td+8,len(t['name'])+7)==('.?AV'+t['name']+'@@\0').encode()
  assert u32(chd+8)==len(t['bases']) and u32(chd+12)==bca
  for i,q in enumerate(t['bases']):
   bd=int(q['descriptor'],16);bt=int(q['type'],16);assert u32(bca+4*i)==bd and u32(bd)==bt
   assert raw(bd,24)==bytes.fromhex(q['raw']) and raw(bt+8,len(q['name'])+1)==q['name'].encode()+b'\0'
  for i,q in enumerate(t['slots']):assert int(q['offset'],16)==4*i and u32(vt+4*i)==int(q['target'],16)
  if 'comparison_vptr'in t:
   par=int(t['comparison_vptr'],16);delta=[(4*i,u32(vt+4*i),u32(par+4*i))for i in range(len(t['slots']))if u32(vt+4*i)!=u32(par+4*i)]
   assert delta==[(int(q['offset'],16),int(q['target'],16),int(q['parent'],16))for q in t['overrides']]
 for q in identity['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code and sha(code)==q['sha256']
 assert identity['save_tables']==[]
 # PE export-directory lookup independently proves each classname, ordinal and thunk address.
 ex=base+struct.unpack_from('<I',b,opt+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(ex,40))
 for q in identity['exports']:
  found=[]
  for i in range(ed[7]):
   nm=base+u32(base+ed[9]+4*i)
   if raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0':
    ordinal=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0];found.append((ed[5]+ordinal,base+u32(base+ed[8]+4*ordinal)))
  assert found==[(q['ordinal'],int(q['address'],16))]
 for t in identity['classes']:
  assert t['size']=='0x36c' and t['comparison_vptr']=='0x101a4a3c' and len(t['slots'])==145
  assert [q['name']for q in t['bases']][1:]==['.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
  vt=int(t['vptr'],16);assert u32(vt+0x38)==0x100c1ec0 and u32(vt+0x3c)==0x100c19a0
 assert [len(t['overrides'])for t in identity['classes']]==[12,13,14]
 audits=[identity]
 for name,count,size in [('faceless',13,2415),('variant',15,3120),('faster',16,2906)]:
  d=read(P/f'audit-{name}.json');audits.append(d)
  assert d['binary_sha256']==digest and d['target_executed'] is False
  count_actual=0;bytes_actual=0
  for q in d['ranges']:
   a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q.get('native_hex',q.get('raw_hex')))
   assert len(code)==q.get('bytes',q.get('size'))
   dec=native_audit(q,a,end,code,q['assembly']);assert len(dec)==len(q['instructions'])
   source=q.get('source',q.get('canonical_C'));assert sha((R/source).read_bytes())==q.get('source_sha256',q.get('C_sha256'))
   if q.get('primary',True):
    assert PRIMARY[q['entry'][2:]]==[[a,end]] and q['entry'][2:]not in audited
    audited.add(q['entry'][2:]);count_actual+=1;bytes_actual+=len(code)
  assert (count_actual,bytes_actual)==(count,size)
 for d in audits:
  for q in d.get('support_sources',[])+d.get('dependencies',[]):
   path=q.get('path',q.get('source'))
   if path:assert sha((R/path).read_bytes())==q.get('sha256',q.get('source_sha256'))
  for q in d.get('raw',[])+d.get('raw_pins',[])+d.get('constants',[])+d.get('literals',[]):
   code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));assert raw(int(q['address'],16),len(code))==code
 assert audited==set(PRIMARY) and len(ins)==2391
 points=[]
 for d in audits:
  for q in d.get('semantic_points',[])+d.get('points',[]):
   a=int(q['address'],16);expected=q.get('exact_instruction',q.get('instruction'));assert ins[a]==expected,(q,ins.get(a));points.append(q)
 # Both head-impact methods dispatch through four-entry jump tables outside captured bodies.
 for addr,branch in [(0x1003a2f8,0x1003a210),(0x1003cf48,0x1003ce60)]:
  targets=struct.unpack('<4I',raw(addr,16));assert all(t in ins for t in targets)
  assert any(t==f'jmp DWORD PTR [eax*4+{hex(addr)}]' for at,t in ins.items()if branch<=at<branch+230)
 # All native floating constants used in shared normalization/damage sequence remain raw pinned.
 assert struct.unpack('<d',raw(0x101a1378,8))==(0.3,)
 assert struct.unpack('<f',raw(0x101a1dd8,4))==(0.5,)
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr)
  fixture=json.loads(result.stdout);assert fixture['result']=='PASS';fixtures[path.name]=fixture
 assert set(fixtures)=={'fixtures_faceless.py','fixtures_variant.py','fixtures_faster.py'}
 for name,expected in [('fixtures_faceless.py',(867,14892,192,192)),('fixtures_variant.py',(2647,42352,264,264)),('fixtures_faster.py',(134,3734,313,313))]:
  assert tuple(fixtures[name][k]for k in ['cases','steps','covered_instructions','total_instructions'])==expected
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==50
 return dict(result='PASS',target_executed=False,primary_bodies=50,existing_source_c=50,new_reviewed=50,refined_existing=0,new_c=0,primary_ranges=50,primary_bytes=8732,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=50,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),derived_vtable_slots=435,distinct_parent_vtable_slots=145,all_compared_vtable_slots=870,class_local_save_fields=0,native_subset_fixtures=fixtures,limits='Fifty full static original bodies newly REVIEW. Fixtures interpret31method bodies2622bytes with explicit external mocks;13large behavior bodies5819bytes and6factories/exports291bytes static-only. Support is not additional review credit. No DLL/game execution, reconstructed source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
