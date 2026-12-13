"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10108070':0x101080cc,'101080d0':0x1010812c,'1010ce90':0x1010cef8,'1010cf00':0x1010cf68,'1010ea00':0x1010ea0f,'1010ea10':0x1010ea1f,'1010f770':0x1010f7a1,'1010f7b0':0x1010f7e1,'1010ff70':0x1010ffcf,'1010ffd0':0x1011002f,'10110c20':0x10110c23,'10114680':0x1011475a,'10114760':0x101147d3,'10115e30':0x10115e35,'10115e40':0x10115e45}
SUPPORT={}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==15 and len(e['ranges'])==15
 ins={};rows=0
 for q,(a,end) in zip(e['ranges'],{**PRIMARY,**SUPPORT}.items()):
  lo=int(a,16);assert(q['entry'],q['start'],q['end_exclusive'])==('0x'+a,'0x'+a,hex(end))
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
 records=read(d/'evidence.json')['records'];assert len(records)==15
 for i,(a,end) in enumerate(PRIMARY.items()):
  q=read(d/f'{i:03d}-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info'
  assert q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==digest
  assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
  info=q['normalized_result'];body=info['body'];assert info['entrypoint']=='0x'+a
  assert body['ranges']==[dict(start='0x'+a,end=hex(end-1))]
  assert body['available'] and body['contains_entry'] and not body['non_contiguous']
  assert body['total_bytes']==body['span_bytes']==end-int(a,16)
  old=next(x for x in index['functions']if x['address']=='0x'+a);c=e['source_c'][i]
  assert c['entry']==old['address'] and c['sha256']==old['sha256'] and old['body']['ranges']==body['ranges']
  if a in ['10115e30','10115e40']:assert info['classification']['thunk'] and info['classification']['thunk_target']=={'10115e30':'0x10108070','10115e40':'0x101080d0'}[a]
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
   for a,end in PRIMARY.items():
    if int(a,16)<=target<end:assert target in ins
 # Class identity, every inherited slot, and original save descriptors.
 u32=lambda a:struct.unpack('<I',raw(a,4))[0]
 specs=[('CTriggerChangeTarget',0x101e3c68,0x10202038,0x1021fd04,0x1020204c,0x1020205c,0x1021a3a0,0x101dfea4,'m_iszNewTarget',{0x2c:0x10110c20,0x34:0x1010ce90,0x38:0x1010ff70,0x3c:0x1010f770,0x40:0x1010ea00,0xe8:0x10114680}),('CTriggerChangeValue',0x101e3dd0,0x10202088,0x1021fd28,0x1020209c,0x102020ac,0x1021a3b0,0x101dfeb4,'m_iszNewValue',{0x34:0x1010cf00,0x38:0x1010ffd0,0x3c:0x1010f7b0,0x40:0x1010ea10,0xe8:0x10114760})]
 assert len(e['save_tables'])==len(e['vtables'])==len(e['rtti_bases'])==2
 for i,(name,vt,col,td,chd,bca,table,nm,field,overrides)in enumerate(specs):
  assert u32(vt-4)==col
  assert struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert struct.unpack('<4I',raw(chd,16))==(0,0,3,bca)
  assert raw(td+8,len(name)+7)==('.?AV'+name+'@@').encode()+b'\0'
  assert [x['name']for x in e['rtti_bases'][i]['bases']]==['.?AV'+name+'@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
  assert {off:u32(vt+off)for off in range(0,0x11c,4)if u32(vt+off)!=u32(0x101a3478+off)}==overrides
  assert raw(vt+0x11c,len(name)+1)==name.encode()+b'\0'
  for slot in e['vtables'][i]['slots']:assert u32(vt+int(slot['offset'],16))==int(slot['target'],16)
  assert struct.unpack('<IIIhH',raw(table,16))==(1,nm,0xec,1,0)
  assert raw(nm,len(field)+1)==field.encode()+b'\0'
  f=e['save_tables'][i]['fields'];assert len(f)==1 and(f[0]['type_id'],f[0]['name'],int(f[0]['offset'],16),f[0]['count'],f[0]['flags'])==(1,field,0xec,1,0)
 assert struct.unpack('<IIIhH',raw(0x10211760,16))==(3,0x101a5e24,0xc,1,0)
 assert raw(0x101a5e24,11)==b'm_pGoalEnt\0'
 assert u32(0x101e3dd0+0x2c)==0x1000e220 and raw(0x1000e220,3)==raw(0x10110c20,3)==bytes.fromhex('c20000')
 # Rewalk exports independently.
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 assert len(e['exports'])==2
 for ex,(name,target,ordinal)in zip(e['exports'],[('trigger_changetarget',0x10115e30,769),('trigger_changevalue',0x10115e40,770)]):
  i=ex['name_index'];ordindex=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0];nameva=base+u32(base+ed[9]+4*i)
  assert raw(nameva,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordindex)==target
  assert ex['name']==name and ex['ordinal_index']==ordindex and ex['ordinal']==ed[5]+ordindex==ordinal
 assert raw(0x10115e30,5)==bytes.fromhex('e93b22ffff') and raw(0x10115e40,5)==bytes.fromhex('e98b22ffff')
 assert e['literals']['0x101a2d8c']=='*locus'
 assert e['literals']['0x101e3d9c']=='trigger_changetarget "%s" requires a locus!\n'
 # Fixed checkpoints selected after full original instruction review, not autogenerated expectations.
 points="""
10108091 mov ecx,DWORD PTR [esi+0x20c]
101080a0 jne 0x101080c9
101080a2 push 0xf0
101080a8 call DWORD PTR ds:0x10223044
101080b8 mov DWORD PTR [eax],0x101e3c68
101080be mov DWORD PTR [eax+0x4],esi
101080c4 xor eax,eax
101080c6 mov DWORD PTR [eax+0x4],esi
101080f1 mov ecx,DWORD PTR [esi+0x20c]
10108100 jne 0x10108129
10108102 push 0xf0
10108118 mov DWORD PTR [eax],0x101e3dd0
10108126 mov DWORD PTR [eax+0x4],esi
1010ce97 mov edx,0x101dfea4
1010cece call DWORD PTR ds:0x10223054
1010ced7 mov DWORD PTR [edi+0xec],eax
1010cedd mov DWORD PTR [esi+0xc],0x1
1010ceed call 0x101023c0
1010cf07 mov edx,0x101dfeb4
1010cf3e call DWORD PTR ds:0x10223054
1010cf47 mov DWORD PTR [edi+0xec],eax
1010cf4d mov DWORD PTR [esi+0xc],0x1
1010cf5d call 0x101023c0
1010ea00 mov ecx,DWORD PTR [ecx+0x14]
1010ea09 call DWORD PTR [eax+0x40]
1010ea0c xor eax,eax
1010ea10 mov ecx,DWORD PTR [ecx+0x14]
1010ea19 call DWORD PTR [eax+0x40]
1010ea1c xor eax,eax
1010f779 call 0x10102850
1010f787 mov ecx,DWORD PTR [ebp+0x8]
1010f78a push 0x1
1010f78c push 0x1021a3a0
1010f792 push 0x101e3d84
1010f797 call 0x10117010
1010f7b9 call 0x10102850
1010f7c7 mov ecx,DWORD PTR [ebp+0x8]
1010f7ca push 0x1
1010f7cc push 0x1021a3b0
1010f7d2 push 0x101e3eec
1010f7d7 call 0x10117010
1010ff75 mov edi,DWORD PTR [ebp+0x8]
1010ff7b call 0x10102ac0
1010ff8a mov ecx,DWORD PTR [esi+0x4]
1010ff99 mov edx,DWORD PTR [ecx+0x1d0]
1010ffb1 mov ecx,edi
1010ffb4 call 0x1011adc0
1010ffbf add eax,DWORD PTR [ecx]
1010ffc4 call 0x1011adc0
1010ffd5 mov edi,DWORD PTR [ebp+0x8]
1010ffdb call 0x10102ac0
1010ffea mov ecx,DWORD PTR [esi+0x4]
1010fff9 mov edx,DWORD PTR [ecx+0x1d0]
10110014 call 0x1011adc0
1011001f add eax,DWORD PTR [ecx]
10110024 call 0x1011adc0
10110c20 ret 0x0
10114697 mov edi,DWORD PTR [ebp+0x8]
101146a4 call 0x10118500
101146b0 je 0x10114751
101146b6 mov ecx,DWORD PTR ds:0x10223188
101146bc mov edx,0x101a2d8c
101146c7 mov DWORD PTR [ebp+0x8],ecx
101146ca add ecx,DWORD PTR [ebx+0xec]
101146f7 jne 0x10114730
101146fb je 0x10114711
10114703 mov eax,DWORD PTR [eax+0x1d0]
10114709 mov DWORD PTR [ecx+0x1cc],eax
1011471a add eax,DWORD PTR [ebp+0x8]
10114723 push 0x4
10114725 call DWORD PTR ds:0x1022303c
1011472e jmp 0x1011473f
10114733 mov ecx,DWORD PTR [ebx+0xec]
10114739 mov DWORD PTR [eax+0x1cc],ecx
1011473f mov eax,DWORD PTR [esi]
10114743 call DWORD PTR [eax+0x78]
1011474a mov DWORD PTR [eax+0xc],0x0
10114757 ret 0x10
10114768 sub esp,0x10
10114775 push DWORD PTR [ebp+0x8]
10114784 call 0x10118500
10114790 je 0x101147cb
10114792 mov ecx,DWORD PTR [esi+0x4]
1011479b mov eax,DWORD PTR [esi+0xec]
101147a1 mov ecx,DWORD PTR [ecx+0x1d4]
101147ad mov DWORD PTR [ebp-0xc],ecx
101147b0 lea ecx,[ebp-0x10]
101147b9 mov DWORD PTR [ebp-0x8],eax
101147c1 mov DWORD PTR [ebp-0x4],0x0
101147c8 call DWORD PTR [eax+0x34]
101147d0 ret 0x10
10115e30 jmp 0x10108070
10115e40 jmp 0x101080d0
"""
 checkpoints=0
 for line in points.strip().splitlines():
  a,text=line.split(' ',1);assert ins[int(a,16)]==text,(a,ins.get(int(a,16)),text);checkpoints+=1
 # There is no initialization of the first KeyValueData DWORD in the complete Value body.
 value_ins=[text for at,text in ins.items()if 0x10114760<=at<0x101147d3]
 assert [text for text in value_ins if 'DWORD PTR [ebp-'in text]==['mov DWORD PTR [ebp-0xc],ecx','mov DWORD PTR [ebp-0x8],eax','mov DWORD PTR [ebp-0x4],0x0']
 h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
 api=re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
 for a,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223054:'pfnAllocString',0x1022303c:'pfnAlertMessage'}.items():assert api[(a-0x10222f48)//4]==name
 fixtures={}
 for name in ['use','save']:
  q=subprocess.run([sys.executable,'-X','utf8',str(P/f'fixtures_{name}.py')],capture_output=True,text=True,encoding='utf8');assert q.returncode==0,(q.stdout,q.stderr)
  fixtures[name]=json.loads(q.stdout);assert fixtures[name]['result']=='PASS'
 assert fixtures['save']['cases']==512 and fixtures['save']['native_subset_steps']==10240
 assert fixtures['use']['cases']==113 and fixtures['use']['steps']==4407 and fixtures['use']['covered_instructions']==111
 notes=read(P/'notes.json')['functions'];assert len(notes)==15 and [q['address']for q in notes]==['0x'+a for a in PRIMARY]
 return dict(result='PASS',target_executed=False,primary_bodies=15,existing_source_c=15,new_c=0,primary_bytes=1056,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=15,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=checkpoints,save_fields=2,native_subset_fixtures=fixtures,limits='15 bodies fully statically audited. Instruction fixtures cover Use and four persistence wrappers with explicit external mocks; lifecycle wrappers have native byte/control-flow audits. No DLL execution or reconstructed game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
