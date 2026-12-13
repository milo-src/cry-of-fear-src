"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10107e30': [[269516336, 269516428]], '10107f50': [[269516624, 269516716]], '1010cb40': [[269536064, 269536180]], '1010eaa0': [[269544096, 269544127]], '1010eac0': [[269544128, 269544283]], '1010eb60': [[269544288, 269544326]], '10110ae0': [[269552352, 269552412]], '10110b70': [[269552496, 269552501]], '10112800': [[269559808, 269559971]], '101130e0': [[269562080, 269562113]], '10113b40': [[269564736, 269564744]], '10113b50': [[269564752, 269564760]], '10115d90': [[269573520, 269573525]], '10115e00': [[269573632, 269573637]]}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==14 and len(e['ranges'])==14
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
 assert request['queries']==[dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a))for a in PRIMARY]
 records=read(d/'evidence.json')['records'];assert len(records)==14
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
  if a in ['10110b70','10115d90','10115e00']:assert info['classification']['thunk'] and info['classification']['thunk_target']=={'10110b70':'0x1010ba80','10115d90':'0x10107e30','10115e00':'0x10107f50'}[a]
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
 specs=[('CTargetCDAudio',0x101e1c8c,0x10201858,0x1021fa48,0x1020186c,0x1020187c,3,0x101a249c,0x11c,{0x2c:0x10110ae0,0x34:0x1010cb40,0xe0:0x10112800,0xe8:0x10113b40}),('CTriggerCDAudio',0x101e1b24,0x102017fc,0x1021fa28,0x10201810,0x10201820,6,0x101e1640,0x120,{0x2c:0x10110b70,0xe4:0x101130e0,0xe8:0x10113b50})]
 for i,(name,vt,col,td,chd,bca,count,parent,size,slots)in enumerate(specs):
  assert u32(vt-4)==col
  if td is None:td=u32(col+12);chd=u32(col+16);bca=u32(chd+12)
  assert struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert struct.unpack('<4I',raw(chd,16))==(0,0,count,bca)
  literal=('.?AV'+name+'@@').encode()+b'\0';assert raw(td+8,len(literal))==literal
  bases=['CTargetCDAudio','CPointEntity','CBaseEntity']if i==0 else['CTriggerCDAudio','CBaseTrigger','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity']
  assert [q['name']for q in e['rtti_bases'][i]['bases']]==['.?AV'+n+'@@'for n in bases]
  assert {off:u32(vt+off)for off in range(0,size,4)if u32(vt+off)!=u32(parent+off)}==slots
 assert e['save_tables']==[]
 for q in e['native_descriptors']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['address'],16),16));assert (ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
 assert [(q['name'],q['offset'])for q in e['native_descriptors']]==[('health','0x164'),('scale','0x148'),('solid','0x10c'),('movetype','0x108'),('m_pfnTouch','0x7c')]
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 assert len(e['exports'])==2 and [x['ordinal']for x in e['exports']]==[755,765]
 for ex,(name,target)in zip(e['exports'],[('target_cdaudio',0x10115d90),('trigger_cdaudio',0x10115e00)]):
  assert ex['name']==name and ex['target']==hex(target)
  ni=ex['name_index'];ordidx=struct.unpack('<H',raw(base+ed[10]+2*ni,2))[0];assert ordidx==ex['ordinal_index'] and ed[5]+ordidx==ex['ordinal']
  nm=base+u32(base+ed[9]+4*ni);assert raw(nm,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordidx)==target
 literals={0x101c19b0:b'radius\0',0x101e1c44:b'TriggerCDAudio - Track %d out of range\n\0',0x101e1c6c:b'cd pause\n\0',0x101e1c78:b'cd play %3d\n\0'}
 for a,t in literals.items():assert raw(a,len(t))==t
 points={
  0x1010eaa6:'cvttss2si eax,DWORD PTR [eax+0x164]',0x1010eaaf:'call 0x1010eac0',0x1010eab5:'call 0x10119900',0x1010eaba:'add esp,0x8',
  0x1010eb66:'cvttss2si eax,DWORD PTR [eax+0x164]',0x1010eb6f:'call 0x1010eac0',0x1010eb75:'mov DWORD PTR [esi+0x7c],0x0',0x1010eb7c:'call 0x10119900',0x1010eb81:'add esp,0x8',
  0x1010cb47:'mov edx,0x101c19b0',0x1010cb7e:'call 0x1016f5ec',0x1010cb83:'mov eax,DWORD PTR [edi+0x4]',0x1010cb89:'fstp DWORD PTR [ebp+0x8]',0x1010cb91:'movss DWORD PTR [eax+0x148],xmm0',0x1010cb9a:'mov DWORD PTR [esi+0xc],0x1',0x1010cba9:'call 0x1000dba0',
  0x10110ae3:'mov DWORD PTR [eax+0x10c],0x0',0x10110af0:'mov DWORD PTR [eax+0x108],0x0',0x10110b0c:'jbe 0x10110b1b',0x10110b11:'mov DWORD PTR [esp],0x3f800000',0x10110b18:'call DWORD PTR [eax+0x8]',0x10110b70:'jmp 0x1010ba80',
  0x1011280e:'call DWORD PTR ds:0x10223068',0x1011281b:'je 0x1011289c',0x10112822:'mov DWORD PTR [esp],0x3f000000',0x10112829:'call DWORD PTR [edx+0x8]',0x1011282c:'mov esi,DWORD PTR [edi+0x4]',0x10112890:'comiss xmm0,xmm1',0x10112893:'jb 0x1011289c',0x10112897:'call 0x1010eaa0',
  0x101130eb:'call DWORD PTR [eax+0xd0]',0x101130f1:'test eax,eax',0x101130f7:'call 0x1010eb60',0x101130fe:'ret 0x4',0x10113b40:'call 0x1010eaa0',0x10113b45:'ret 0x10',0x10113b50:'call 0x1010eb60',0x10113b55:'ret 0x10',
  0x1010ead3:'call DWORD PTR ds:0x10223068',0x1010eae0:'je 0x1010eb4c',0x1010eae5:'lea ecx,[eax+0x1]',0x1010eae8:'cmp ecx,0x1f',0x1010eaeb:'ja 0x1010eb3c',0x1010eaed:'cmp eax,0xffffffff',0x1010eaf8:'call DWORD PTR ds:0x10222fec',0x1010eb1a:'call 0x1001f160',0x1010eb24:'call DWORD PTR ds:0x10222fec',0x1010eb3c:'push 0x101e1c44',0x1010eb41:'push 0x1',0x1010eb43:'call DWORD PTR ds:0x1022303c'
 }
 for a,t in points.items():assert ins[a]==t,(hex(a),ins[a],t)
 assert all(ins[a].startswith(('push','call'))for a in [0x1010eb3c,0x1010eb41,0x1010eb43]) # no integer vararg pushed for diagnostic %d
 fixtures={}
 for name in ['helpers','control','dispatch']:
  result=subprocess.run([sys.executable,'-X','utf8',str(P/f'fixtures_{name}.py')],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr);fixtures[name]=json.loads(result.stdout);assert fixtures[name]['result']=='PASS'
 assert fixtures['helpers']['cases']==108 and fixtures['helpers']['steps']==1242 and fixtures['helpers']['covered_instructions']==23
 assert fixtures['control']['cases']==323 and fixtures['control']['steps']==9765
 assert fixtures['dispatch']['cases']==134 and fixtures['dispatch']['steps']==3970
 result=subprocess.run([sys.executable,'-X','utf8',str(P/'verify_bridge.py')],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr);bridge=json.loads(result.stdout);assert bridge['result']=='PASS'
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==14
 return dict(result='PASS',target_executed=False,primary_bodies=14,existing_source_c=14,new_c=0,primary_ranges=14,primary_bytes=811,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=14,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),native_subset_fixtures=fixtures,engine_bounded_bridge=bridge,limits='14 full static bodies; instruction fixtures use explicit external mocks. No original DLL execution or reconstructed game equivalence.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
