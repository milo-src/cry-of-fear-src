"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'1002b730': [[268613424, 268613516]], '1002b790': [[268613520, 268613523]], '1002b7a0': [[268613536, 268615334]], '1002beb0': [[268615344, 268615381]], '1002bee0': [[268615392, 268615439]], '1002bf10': [[268615440, 268615489]], '1002bf50': [[268615504, 268615599]], '1002bfb0': [[268615600, 268615721]], '1002c030': [[268615728, 268615931]], '1002c100': [[268615936, 268616237]], '1002c230': [[268616240, 268616245]]}
THUNKS={'1002c230':0x1002b730}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==11 and len(e['ranges'])==11
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==2751
 required_support={'analysis/full-reverse-pass273-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','external/hlsdk-portable/engine/studio.h','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md'}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['audit-root.md','audit-root.json','audit-identity.md','audit-identity.json','audit-keys.md','audit-keys.json','audit-behavior.md','audit-behavior.json']}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['fixtures_keys.py','fixtures_keys.md','fixtures_behavior.py','fixtures_behavior.md']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(11)]}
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
 d=P/'rea';assert read(d/'verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=read(d/'request.json');assert request['sha256']==digest and request['target_executed'] is False
 assert request['queries']==[dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a))for a in list(PRIMARY)]
 records=read(d/'evidence.json')['records'];assert len(records)==11
 for i,(a,rs) in enumerate(PRIMARY.items()):
  q=read(d/f'{i:03d}-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info'
  assert q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==digest
  assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
  info=q['normalized_result'];body=info['body'];assert info['entrypoint']=='0x'+a
  assert body['ranges']==[dict(start=hex(lo),end=hex(hi-1))for lo,hi in rs]
  assert body['available'] and body['contains_entry'] and body['non_contiguous']==(len(rs)>1)
  assert body['total_bytes']==sum(hi-lo for lo,hi in rs) and body['span_bytes']==rs[-1][1]-rs[0][0]
  prev=next(x for x in index['functions']if x['address']=='0x'+a);c=e['source_c'][i]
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
 assert identity['primary_count']==3 and identity['primary_bytes']==100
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
 assert len(identity['classes'])==1 and sum(len(t['slots'])for t in identity['classes'])==72
 assert [t['name']for t in identity['classes']]==['CCutsceneModel']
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
 assert len(identity['save_tables'])==1
 table=identity['save_tables'][0];assert table['address']=='0x102120d8' and table['count']==4
 for i,f in enumerate(table['descriptors']):
  a=0x102120d8+16*i;assert int(f['address'],16)==a
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16));assert (ty,off,n,flags)==(f['type'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
 assert [(f['type'],int(f['offset'],16))for f in table['descriptors']]==[(10,0x188),(1,0x104),(10,0x18c),(10,0x100)]
 # PE export-directory lookup independently proves each classname, ordinal and thunk address.
 ex=base+struct.unpack_from('<I',b,opt+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(ex,40))
 for q in identity['exports']:
  found=[]
  for i in range(ed[7]):
   nm=base+u32(base+ed[9]+4*i)
   if raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0':
    ordinal=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0];found.append((ed[5]+ordinal,base+u32(base+ed[8]+4*ordinal)))
  assert found==[(q['ordinal'],int(q['address'],16))]
 assert [f['count']for f in table['descriptors']]==[1,33,1,1]
 keys=read(P/'audit-keys.json');assert keys['binary_sha256']==digest and keys['target_executed'] is False
 assert keys['primary_bodies']==1 and keys['primary_bytes']==1798
 for q in keys['ranges']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['native_hex']);assert len(code)==q['bytes']
  dec=native_audit(q,a,end,code,q['assembly']);assert len(dec)==len(q['instructions'])
  assert PRIMARY[q['entry'][2:]]==[[a,end]]
  assert sha((R/q['source']).read_bytes())==q['source_sha256'];audited.add(q['entry'][2:])
 behavior=read(P/'audit-behavior.json');assert behavior['binary_sha256']==digest and behavior['target_executed'] is False
 assert len(behavior['primary'])==3
 for q in behavior['bodies']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['raw_hex']);assert len(code)==q['size']
  dec=native_audit(q,a,end,code,q['assembly']);assert len(dec)==len(q['instructions'])
  if q.get('canonical_C') is not None:assert sha((R/q['canonical_C']).read_bytes())==q['C_sha256']
  if q['primary']:assert PRIMARY[q['entry'][2:]]==[[a,end]];audited.add(q['entry'][2:])
 for d in [keys,behavior]:
  for q in d.get('support_sources',[])+d.get('dependencies',[]):assert sha((R/q['path']).read_bytes())==q['sha256']
  for q in d.get('raw',[])+d.get('constants',[])+d.get('literals',[]):
   code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));assert raw(int(q['address'],16),len(code))==code
 root=read(P/'audit-root.json');assert root['target_executed'] is False and len(root['functions'])==4
 for q in root['functions']:
  a=q['address'][2:];assert a not in audited;audited.add(a);assert sum(lo<=at<hi for lo,hi in PRIMARY[a]for at in ins)==q['instructions']
 assert audited==set(PRIMARY) and len(ins)==870
 points=[]
 for d in [root,identity,dict(semantic_points=keys['points']),behavior]:
  for q in d['semantic_points']:
   a=int(q['address'],16);expected=q.get('exact_instruction',q.get('instruction'));assert ins[a]==expected,(q,ins.get(a));points.append(q)
 assert len(keys['keys'])==30
 for i,q in enumerate(keys['keys'],1):
  assert q['key']==f'animation{i}' and int(q['offset'],16)==0x104+4*i
  assert ins[int(q['store'],16)]==f'mov DWORD PTR [esi+{q["offset"]}],eax'
  assert ins[int(q['handled'],16)]=='mov DWORD PTR [edi+0xc],0x1'
  if i==13:assert q['increment'] is None
  else:assert ins[int(q['increment'],16)]=='inc DWORD PTR [esi+0x188]'
 assert sum(t=='inc DWORD PTR [esi+0x188]' for t in ins.values())==29
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr)
  fixture=json.loads(result.stdout);assert fixture['result']=='PASS';fixtures[path.name]=fixture
 assert set(fixtures)=={'fixtures_keys.py','fixtures_behavior.py'}
 assert tuple(fixtures['fixtures_keys.py'][k]for k in ['cases','steps','covered_instructions','total_instructions'])==(802,226784,568,568)
 assert tuple(fixtures['fixtures_behavior.py'][k]for k in ['cases','steps','covered_instructions','total_instructions'])==(609,52941,139,139)
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==11
 return dict(result='PASS',target_executed=False,primary_bodies=11,existing_source_c=11,new_c=0,primary_ranges=11,primary_bytes=2751,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=11,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),derived_vtable_slots=72,all_compared_vtable_slots=144,save_fields=4,native_subset_fixtures=fixtures,limits='Eleven full static original bodies. Fixtures interpret a bounded instruction subset with explicit external mocks; support is not additional review credit. No DLL/game execution, reconstructed source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
