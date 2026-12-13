"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10108010': [[269516816, 269516908]], '1010e9f0': [[269543920, 269543935]], '1010ea40': [[269544000, 269544015]], '1010f730': [[269547312, 269547361]], '1010ff10': [[269549328, 269549423]], '101128b0': [[269559984, 269560107]], '10114550': [[269567312, 269567608]], '10115c80': [[269573248, 269573253]], '10115e10': [[269573648, 269573653]], '10115f20': [[269573920, 269573925]], '10115f30': [[269573936, 269573941]]}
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
  if a in ['10115c80','10115e10','10115f20','10115f30']:assert info['classification']['thunk'] and info['classification']['thunk_target']==('0x10108010'if a=='10115e10'else'0x101084f0')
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
 specs=[('CTriggerChangeCVar',0x101e4028,0x10202124,0x1021fd6c,0x10202138,0x10202148,0x1dc,{0x38:0x1010ff10,0x3c:0x1010f730,0x40:0x1010e9f0,0xe0:0x101128b0,0xe8:0x10114550}),('CTriggerMP3',0x101e4438,0x1020220c,0x1021fdd4,0x10202220,0x10202230,0xdc,{0x40:0x1010ea40,0xe8:0x101148b0})]
 for i,(name,vt,col,td,chd,bca,size,slots)in enumerate(specs):
  assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert struct.unpack('<4I',raw(chd,16))==(0,0,2,bca)
  literal=('.?AV'+name+'@@').encode()+b'\0';assert raw(td+8,len(literal))==literal
  assert [q['name']for q in e['rtti_bases'][i]['bases']]==['.?AV'+name+'@@','.?AVCBaseEntity@@']
  assert {off:u32(vt+off)for off in range(0,0x11c,4)if u32(vt+off)!=u32(0x101a2360+off)}==slots
 assert raw(0x10108042,5)==bytes.fromhex('68dc010000') and raw(0x10108058,6)==bytes.fromhex('c70028401e10')
 assert len(e['save_tables'])==1
 f=e['save_tables'][0]['fields'][0];ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(0x1021a3c0,16));assert (ty,off,n,flags)==(14,0xdc,256,0)
 assert u32(0x1021b178)==1
 assert f==dict(record_va='0x1021a3c0',type_id=14,name='m_szStoredString',offset='0xdc',count=256,flags=0)
 assert raw(nm,17)==b'm_szStoredString\0'
 for q in e['native_descriptors']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['address'],16),16));assert (ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
 assert [(q['name'],q['offset'])for q in e['native_descriptors']]==[('armorvalue','0x1c0'),('spawnflags','0x1a4'),('targetname','0x1d0'),('netname','0x1d4'),('message','0x1d8')]
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 expectedexports=[('trigger_changecvar',0x10115e10,767),('?Think@CTriggerChangeCVar@@UAEXXZ',0x101128b0,324),('ambient_fmodstream',0x10115c80,377),('trigger_mp3',0x10115f20,788),('trigger_mp3audio',0x10115f30,789)]
 assert len(e['exports'])==5
 for ex,(name,target,ordinal)in zip(e['exports'],expectedexports):
  assert ex['name']==name and ex['target']==hex(target) and ex['ordinal']==ordinal
  ni=ex['name_index'];ordidx=struct.unpack('<H',raw(base+ed[10]+2*ni,2))[0];assert ordidx==ex['ordinal_index'] and ed[5]+ordidx==ordinal
  nm=base+u32(base+ed[9]+4*ni);assert raw(nm,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordidx)==target
 for a,t in {0x101e4144:b'CTriggerChangeCVar\0',0x101e4158:b'%s "%s"\n\0',0x101e4164:b'%s %s\n\0'}.items():assert raw(a,len(t))==t
 points={
  0x10108031:'mov ecx,DWORD PTR [esi+0x20c]',0x10108040:'jne 0x10108069',0x10108066:'mov DWORD PTR [eax+0x4],esi',
  0x1010e9f0:'mov ecx,DWORD PTR [ecx+0x14]',0x1010e9f9:'call DWORD PTR [eax+0x40]',0x1010e9fc:'xor eax,eax',
  0x1010ea40:'mov ecx,DWORD PTR [ecx+0x14]',0x1010ea49:'call DWORD PTR [eax+0x40]',0x1010ea4c:'xor eax,eax',
  0x1010f739:'call 0x10017f30',0x1010f740:'jne 0x1010f747',0x1010f747:'mov ecx,DWORD PTR [ebp+0x8]',0x1010f74c:'push 0x1021a3c0',0x1010f757:'call 0x10117010',0x1010f75e:'ret 0x4',
  0x1010ff1b:'call 0x10018000',0x1010ff2a:'mov ecx,DWORD PTR [esi+0x4]',0x1010ff39:'mov edx,DWORD PTR [ecx+0x1d0]',0x1010ff4d:'je 0x1010ff5f',0x1010ff54:'call 0x1011adc0',0x1010ff5f:'add eax,DWORD PTR [ecx]',0x1010ff64:'call 0x1011adc0',
  0x101128c9:'test DWORD PTR [ecx+0x1a4],0x80000',0x101128f4:'push 0x101e4164',0x101128fa:'call 0x1001f160',0x10112906:'call DWORD PTR ds:0x10222fe4',0x1011290c:'mov eax,DWORD PTR [esi+0x4]',0x10112912:'and DWORD PTR [eax+0x1a4],0xfff7ffff',0x10112922:'call 0x1013dbb3',
  0x10114569:'cmp DWORD PTR [eax+0x1d4],0x0',0x10114582:'push DWORD PTR [ebp+0x10]',0x10114585:'call 0x100183a0',0x101145ad:'test DWORD PTR [ecx+0x1a4],0x80000',0x101145c1:'push 0x101e4158',0x101145d2:'and DWORD PTR [eax+0x1a4],0xfff7ffff',
  0x101145de:'push 0x100',0x101145e4:'call DWORD PTR ds:0x10223030',0x101145ef:'call 0x1016f700',0x1011461a:'push 0x101e4158',0x10114620:'call 0x1001f160',0x10114628:'add esp,0x1c',0x1011462b:'or DWORD PTR [eax+0x1a4],0x80000',0x10114638:'movss xmm0,DWORD PTR [eax+0x1c0]',0x10114647:'jb 0x10114656',0x10114653:'call DWORD PTR [eax+0x8]',0x1011465d:'call DWORD PTR ds:0x10222fe4',0x10114675:'ret 0x10'
 }
 for a,t in points.items():assert ins[a]==t,(hex(a),ins[a],t)
 result=subprocess.run([sys.executable,'-X','utf8',str(P/'fixtures_control.py')],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr);fixture=json.loads(result.stdout);assert fixture['result']=='PASS' and fixture['cases']==157 and fixture['steps']==5902 and fixture['covered_instructions']==114
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==11
 return dict(result='PASS',target_executed=False,primary_bodies=11,existing_source_c=11,new_c=0,primary_ranges=11,primary_bytes=705,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=11,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),native_subset_fixture=fixture,limits='11 full static bodies; control instruction fixtures use external mocks. No DLL execution, actual cvar changes or reconstructed game equivalence.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
