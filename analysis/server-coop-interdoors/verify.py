"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10049650': [[268736080, 268736172]], '100496b0': [[268736176, 268736268]], '10049710': [[268736272, 268736364]], '1004aca0': [[268741792, 268741825]], '1004acd0': [[268741840, 268741856]], '1004ace0': [[268741856, 268741899]], '1004ad10': [[268741904, 268742875]], '1004b0e0': [[268742880, 268742892]], '1004b0f0': [[268742896, 268743734]], '1004b440': [[268743744, 268744083]], '1004b5a0': [[268744096, 268744114]], '1004b5c0': [[268744128, 268744146]], '1004b5e0': [[268744160, 268744351]], '1004b6a0': [[268744352, 268744386]], '1004b6d0': [[268744400, 268744449]], '1004b710': [[268744464, 268744559]], '1004b770': [[268744560, 268744650]], '1004b7d0': [[268744656, 268744777]], '1004b850': [[268744784, 268745214]], '1004ba00': [[268745216, 268745423]], '1004bad0': [[268745424, 268745545]], '1004bb50': [[268745552, 268745601]], '1004bb90': [[268745616, 268746307]], '1004be50': [[268746320, 268746490]], '1004bf00': [[268746496, 268747002]], '1004c360': [[268747616, 268747852]], '1004db20': [[268753696, 268753701]], '1004db30': [[268753712, 268753717]], '1004db40': [[268753728, 268753733]], '1004db50': [[268753744, 268753749]]}
THUNKS={'1004db20':0x10049650,'1004db30':0x100496b0,'1004db40':0x10049710,'1004db50':0x10047fd0}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==30 and len(e['ranges'])==30
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==5574
 required_support={'analysis/full-reverse-pass272-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','external/hlsdk-portable/engine/studio.h','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md'}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['audit-root.md','audit-root.json','audit-identity.md','audit-identity.json','audit-callbacks.md','audit-callbacks.json','audit-endsequence.md','audit-endsequence.json']}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['fixtures_callbacks.py','fixtures_callbacks.md','fixtures_endsequence.py','fixtures_endsequence.md']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(30)]}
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
 records=read(d/'evidence.json')['records'];assert len(records)==30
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
 assert identity['primary_count']==10 and identity['primary_bytes']==568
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
 assert len(identity['classes'])==3 and sum(len(t['slots'])for t in identity['classes'])==215
 assert [t['name']for t in identity['classes']]==['CInterDoorCoop','CInterDoorCoopChangeLevel','CInterDoorDisableCoop']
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
 table=identity['save_tables'][0];assert table['address']=='0x10212540' and table['count']==13
 for i,f in enumerate(table['descriptors']):
  a=0x10212540+16*i;assert int(f['address'],16)==a
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16));assert (ty,off,n,flags)==(f['type'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
 assert [(f['type'],int(f['offset'],16))for f in table['descriptors']]==[(1,0x110),(1,0x114),(1,0x118),(1,0x11c),(1,0x120),(1,0x124),(15,0x128),(0,0x12c),(0,0x130),(12,0x108),(12,0x100),(1,0x104),(3,0x10c)]
 # PE export-directory lookup independently proves each classname, ordinal and thunk address.
 ex=base+struct.unpack_from('<I',b,opt+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(ex,40))
 for q in identity['exports']:
  found=[]
  for i in range(ed[7]):
   nm=base+u32(base+ed[9]+4*i)
   if raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0':
    ordinal=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0];found.append((ed[5]+ordinal,base+u32(base+ed[8]+4*ordinal)))
  assert found==[(q['ordinal'],int(q['address'],16))]
 callbacks=read(P/'audit-callbacks.json');assert callbacks['binary_sha256']==digest and callbacks['target_executed'] is False
 assert len(callbacks['primary'])==9
 for q in callbacks['bodies']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['raw_hex']);assert len(code)==q['size']
  native_audit(q,a,end,code,q['assembly'])
  if q.get('canonical_C') is not None:assert sha((R/q['canonical_C']).read_bytes())==q['C_sha256']
  if q['primary']:assert PRIMARY[q['entry'][2:]]==[[a,end]];audited.add(q['entry'][2:])
 for q in callbacks['support_sources']:assert sha((R/q['path']).read_bytes())==q['sha256']
 ending=read(P/'audit-endsequence.json');assert ending['binary_sha256']==digest and ending['target_executed'] is False
 for q in ending['ranges']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['native_hex']);assert len(code)==q['bytes']
  native_audit(q,a,end,code,q['assembly']);assert PRIMARY[q['entry'][2:]]==[[a,end]]
  assert sha((R/q['source']).read_bytes())==q['source_sha256'];audited.add(q['entry'][2:])
 for q in ending['dependencies']:assert sha((R/q['path']).read_bytes())==q['sha256']
 for d in [callbacks,ending]:
  for q in d.get('raw',[])+d.get('constants',[])+d.get('literals',[]):
   code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));assert raw(int(q['address'],16),len(code))==code
 root=read(P/'audit-root.json');assert root['target_executed'] is False and len(root['functions'])==10
 for q in root['functions']:
  a=q['address'][2:];assert a not in audited;audited.add(a);assert sum(lo<=at<hi for lo,hi in PRIMARY[a]for at in ins)==q['instructions']
 assert audited==set(PRIMARY)
 points=[]
 for d in [root,callbacks,dict(semantic_points=ending['points'])]:
  for q in d['semantic_points']:
   a=int(q['address'],16);expected=q.get('exact_instruction',q['instruction']);assert ins[a]==expected,(q,ins.get(a));points.append(q)
 # Exact factory and Use/ObjCaps return widths, plus original aliasing quirks.
 fixed={0x1004bf4f:'comiss xmm0,DWORD PTR [ecx]',0x1004bf52:'ja 0x1004c0e8',0x1004bf90:'call 0x10049650',0x1004bfaa:'mov ecx,ebx',0x1004bfac:'call 0x1004be50',0x1004c0f7:'ret 0x10',0x1004b97b:'mov ecx,DWORD PTR [ebp-0x4]',0x1004b980:'call DWORD PTR [eax+0x78]',0x1004adcb:'call DWORD PTR [eax+0x8]',0x1004add8:'mov DWORD PTR [edi+0x78],0x1004ace0',0x1004b06d:'test ah,0x44',0x1004b088:'test ah,0x44',0x1004b0ab:'mov DWORD PTR [eax+0x19c],0x0'}
 for a,t in fixed.items():assert ins[a]==t
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr)
  fixture=json.loads(result.stdout);assert fixture['result']=='PASS';fixtures[path.name]=fixture
 assert set(fixtures)=={'fixtures_callbacks.py','fixtures_endsequence.py'}
 for name,expected in [('fixtures_callbacks.py',(150,2712,66,66)),('fixtures_endsequence.py',(379,69005,279,279))]:
  assert tuple(fixtures[name][k]for k in ['cases','steps','covered_instructions','total_instructions'])==expected
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 for f in ending['native_field_metadata']:
  assert f in table['descriptors']
 # The shared vector lies in the PE virtual zero-fill tail, not disk-backed bytes.
 assert any(s[3]<=0x10222f34-base-s[2] and 0x10222f34-base-s[2]+12<=s[1] for s in sections)
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==30
 return dict(result='PASS',target_executed=False,primary_bodies=30,existing_source_c=30,new_c=0,primary_ranges=30,primary_bytes=5574,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=30,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points)+len(fixed),derived_vtable_slots=215,all_compared_vtable_slots=501,save_fields=13,native_subset_fixtures=fixtures,limits='Thirty full static original bodies. Fixtures interpret a bounded instruction subset with explicit external mocks; support is not additional review credit. No DLL/game execution, reconstructed source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
