"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'1002c240': [[268616256, 268616348]], '1002c2a0': [[268616352, 268616865]], '1002c4b0': [[268616880, 268617568]], '1002c780': [[268617600, 268617628]], '1002c7a0': [[268617632, 268617679]], '1002c850': [[268617808, 268618043]], '1002c940': [[268618048, 268618053]], '1002f020': [[268628000, 268628092]], '1002f080': [[268628096, 268628144]], '1002f0b0': [[268628144, 268628147]], '1002f0c0': [[268628160, 268628172]], '1002f0d0': [[268628176, 268628332]], '1002f170': [[268628336, 268628341]]}
THUNKS={'1002c940':0x1002c240,'1002f170':0x1002f020}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==13 and len(e['ranges'])==13
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==1924
 required_support={'analysis/full-reverse-pass274-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','external/hlsdk-portable/engine/studio.h','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md'}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['audit-callbacks.md','audit-callbacks.json','audit-identity.md','audit-identity.json','audit-commentary.md','audit-commentary.json','audit-doorview.md','audit-doorview.json','prior-reviews.json']}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['fixtures_commentary.py','fixtures_commentary.md','fixtures_doorview.py','fixtures_doorview.md']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(11)]}
 required_support|={(P/'rea-refinements'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json','000-procedure_info.json','001-procedure_info.json']}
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
 for folder,addresses in [('rea',['1002c240', '1002c780', '1002c7a0', '1002c850', '1002c940', '1002f020', '1002f080', '1002f0b0', '1002f0c0', '1002f0d0', '1002f170']),('rea-refinements',['1002c2a0', '1002c4b0'])]:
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
 assert identity['primary_count']==4 and identity['primary_bytes']==194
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
 assert len(identity['classes'])==2 and sum(len(t['slots'])for t in identity['classes'])==217
 assert [t['name']for t in identity['classes']]==['CCoFDevCommentary','CDoorPropView']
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
 # Independent author full bodies, then every shared dependency and raw pin.
 commentary=read(P/'audit-commentary.json');callbacks=read(P/'audit-callbacks.json');doorview=read(P/'audit-doorview.json')
 assert commentary['primary_bodies']==3 and commentary['primary_bytes']==310
 assert callbacks['primary_bodies']==2 and callbacks['primary_bytes']==1201 and callbacks['already_reviewed'] is True
 for d in [commentary,callbacks]:
  assert d['binary_sha256']==digest and d['target_executed'] is False
  for q in d['ranges']:
   a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['native_hex']);assert len(code)==q['bytes']
   dec=native_audit(q,a,end,code,q['assembly']);assert len(dec)==len(q['instructions'])
   assert PRIMARY[q['entry'][2:]]==[[a,end]] and q['entry'][2:]not in audited
   assert sha((R/q['source']).read_bytes())==q['source_sha256'];audited.add(q['entry'][2:])
 assert doorview['binary_sha256']==digest and doorview['target_executed'] is False and len(doorview['primary'])==4
 for q in doorview['bodies']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['raw_hex']);assert len(code)==q['size']
  dec=native_audit(q,a,end,code,q['assembly']);assert len(dec)==len(q['instructions'])
  if q.get('canonical_C') is not None:assert sha((R/q['canonical_C']).read_bytes())==q['C_sha256']
  if q['primary']:assert PRIMARY[q['entry'][2:]]==[[a,end]] and q['entry'][2:]not in audited;audited.add(q['entry'][2:])
 for d in [identity,commentary,callbacks,doorview]:
  for q in d.get('support_sources',[])+d.get('dependencies',[]):assert sha((R/q.get('path',q.get('source'))).read_bytes())==q.get('sha256',q.get('source_sha256'))
  for q in d.get('raw',[])+d.get('constants',[])+d.get('literals',[]):
   code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));assert raw(int(q['address'],16),len(code))==code
 assert audited==set(PRIMARY) and len(ins)==513
 points=[]
 for d in [identity,dict(semantic_points=commentary['points']),dict(semantic_points=callbacks['points']),doorview]:
  for q in d['semantic_points']:
   a=int(q['address'],16);expected=q.get('exact_instruction',q.get('instruction'));assert ins[a]==expected,(q,ins.get(a));points.append(q)
 # Decode original switch and its exact unsigned selector gate, without treating table bytes as code.
 jt=callbacks['jump_table'];assert jt['address']=='0x1002c760'
 targets=struct.unpack('<6I',raw(0x1002c760,24));assert targets==(0x1002c63f,0x1002c662,0x1002c685,0x1002c6a8,0x1002c6c8,0x1002c6e8)
 assert list(targets)==[int(a,16)for a in jt['targets']] and all(a in ins for a in targets)
 assert ins[0x1002c632]=='ja 0x1002c74d' and ins[0x1002c638]=='jmp DWORD PTR [eax*4+0x1002c760]'
 assert struct.unpack('<IIIhH',raw(0x1021b0c0,16))==(7,0x101e547c,0x268,1,0) and raw(0x101e547c,7)==b'vuser1\0'
 assert struct.unpack('<d',raw(0x101a1e48,8))==(0.5,) and struct.unpack('<d',raw(0x101a1e18,8))==(0.25,)
 # Confirm the Win32 import in the actual PE import descriptor/thunk graph, not by an IAT label guess.
 def cstring(a):
  n=0
  while raw(a+n,1)!=b'\0':n+=1;assert n<2048
  return raw(a,n).decode('ascii')
 imp=base+struct.unpack_from('<I',b,opt+104)[0];found=[]
 for ix in range(256):
  rec=struct.unpack('<5I',raw(imp+20*ix,20))
  if not any(rec):break
  oft,_,_,nm,ft=rec
  for j in range(4096):
   value=u32(base+(oft or ft)+4*j)
   if not value:break
   if base+ft+4*j==0x101a119c:
    assert value&0x80000000==0
    found.append((cstring(base+nm),cstring(base+value+2),hex(imp+20*ix),hex(base+oft+4*j),hex(base+value)))
 assert found==[('USER32.dll','GetAsyncKeyState','0x10210034','0x1021020c','0x10210276')]
 q=callbacks['imports'][0];assert len(callbacks['imports'])==1 and (q['dll'],q['name'],q['descriptor'],q['lookup'],q['hint_name'])==found[0] and q['iat']=='0x101a119c'
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr)
  fixture=json.loads(result.stdout);assert fixture['result']=='PASS';fixtures[path.name]=fixture
 assert set(fixtures)=={'fixtures_commentary.py','fixtures_doorview.py'}
 for name,expected in [('fixtures_commentary.py',(187,9803,87,87)),('fixtures_doorview.py',(81,1832,61,61))]:
  assert tuple(fixtures[name][k]for k in ['cases','steps','covered_instructions','total_instructions'])==expected
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==13
 prior=read(P/'prior-reviews.json');assert set(prior)=={'server:0x1002c2a0','server:0x1002c4b0'}
 for q in notes:
  key=q['module']+':'+q['address']
  if key in prior:assert set(re.findall(r'^  Основание: (.+)$',prior[key],re.M))<=set(q['evidence_paths'])
 return dict(result='PASS',target_executed=False,primary_bodies=13,existing_source_c=13,new_reviewed=11,refined_existing=2,new_c=0,primary_ranges=13,primary_bytes=1924,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=13,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),derived_vtable_slots=217,all_compared_vtable_slots=434,class_local_save_fields=0,native_subset_fixtures=fixtures,limits='Thirteen full static original bodies; eleven newly REVIEW, two older music-only reviews refined. Fixtures interpret seven small method bodies with explicit external mocks; two full commentary callbacks static-only. Support is not additional review credit. No DLL/game execution, reconstructed source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
