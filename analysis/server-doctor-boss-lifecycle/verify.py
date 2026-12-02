from pathlib import Path
import hashlib,json,re,struct
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def module(doc,digest):
 b=Path(doc['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==doc['sha256']==digest
 nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in doc.get('source_c',[])+doc.get('sources',[])+doc.get('support_documents',[]):assert sha(R/q['path'])==q['sha256'],q['path']
 ins={};rows=0
 for q in doc['ranges']:
  p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
  assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
  for line in p.read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    a=int(m[1],16);bs=bytes.fromhex(m[2]);assert a==pos and raw(a,len(bs))==bs;pos+=len(bs);rows+=1
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==hi
 for q in doc['raw']:
  bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs
 return raw,ins,rows

raw,ins,rows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert e['primary']=='1002c9b0 1002ca10 1002ca20 1002d7f0 1002e850 1002e930 1002e940 1002ea90 1002ec50 1002ed40 1002ed60 1002edc0 1002edd0 1002ede0 1002edf0 1002ee70 1002f010'.split()
assert len(e['source_c'])==len(e['ranges'])==17 and e['target_executed'] is False
# Decode EAT independently of the capture's export list.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];a=0x10000000+nr;name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name in [b'doctor_helper',b'cof_doctorshoot']:
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+fr),ordinal=ob+oi))
assert found==e['exports']==[dict(name='cof_doctorshoot',entry='0x1002f010',ordinal=435),dict(name='doctor_helper',entry='0x1002ed40',ordinal=526)]
for v,col,td,name in [(0x101acc64,0x101f9930,0x1021cd00,'CDoctorBoss'),(0x101ad144,0x101f998c,0x1021cd1c,'CDoctorHelper'),(0x101ad38c,0x101f99e8,0x1021cd38,'CDoctorBossShoot')]:
 assert struct.unpack('<I',raw(v-4,4))[0]==col
 assert struct.unpack('<5I',raw(col,20))[:4]==(0,0,0,td)
 label=('.?AV'+name+'@@\0').encode();assert raw(td+8,len(label))==label
slots={0x101acc64:{0x2c:0x1002e940,0x30:0x1002e7a0,0x38:0x100c1ec0,0x3c:0x100c19a0,0x40:0x1000df20,0x50:0x1002ca10,0x60:0x1008c4d0,0x64:0x1002eb40,0x6c:0x1002d770,0x118:0x1002e850,0x13c:0x100c0200,0x1c0:0x1002e930},0x101ad144:{0x2c:0x1002ea90,0x30:0x1000df90,0x38:0x100c1ec0,0x3c:0x100c19a0,0x40:0x1000df20,0x50:0x1002ca20,0x60:0x1008c4d0,0x64:0x1002ec50,0x6c:0x1002d7f0,0x13c:0x100c0200,0x1c0:0x10014b30},0x101ad38c:{0x2c:0x1002edf0,0x30:0x1002ede0,0x38:0x10102ac0,0x3c:0x10102850,0x40:0x1002edd0,0x50:0x1002edc0,0x60:0x1002ee70,0x64:0x100172b0}}
for v,ss in slots.items():
 for off,d in ss.items():assert struct.unpack('<I',raw(v+off,4))[0]==d
assert len(e['field_descriptors'])==15
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {(f['name'],f['offset'])for f in e['field_descriptors']} >= {('spawnflags','0x1a4'),('owner','0x19c'),('teleport_time','0x1b8'),('m_pMoveWith','0x14')}
rel(0x1002ed40,0x1002c9b0,0xe9);rel(0x1002f010,0x1002ed60,0xe9)
# The two factories are identical apart from allocation size and concrete vptr.
for start,size,v in [(0x1002c9b0,0x368,0x101ad144),(0x1002ed60,0xec,0x101ad38c)]:
 for off,t in {0xe:'call DWORD PTR ds:0x10222f9c',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x32:'push '+hex(size),0x38:'call DWORD PTR ds:0x10223044',0x48:'mov DWORD PTR [eax],'+hex(v),0x4e:'mov DWORD PTR [eax+0x4],esi',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(start+off,t)
 assert raw(start,0x5c)==raw(0x1002c9b0,0x5c)[:0x33]+struct.pack('<I',size)+raw(0x1002c9b0,0x5c)[0x37:0x4a]+struct.pack('<I',v)+raw(0x1002c9b0,0x5c)[0x4e:]
assert raw(0x1002ca10,6)==bytes.fromhex('b804000000c3')
for a in [0x1002ca20,0x1002edc0]:assert raw(a,3)==bytes.fromhex('33c0c3')
assert raw(0x1002d7f0,3)==bytes.fromhex('c20800')
anchors={
0x1002e853:'cmp DWORD PTR [esi+0x368],0x0',0x1002e85a:'mov DWORD PTR [esi+0x370],0x2',0x1002e86b:'mov DWORD PTR [esi+0x380],eax',0x1002e871:'jne 0x1002e8ad',0x1002e88d:'call DWORD PTR [edx+0xd0]',0x1002e8a4:'je 0x1002e8ac',0x1002e8a6:'mov DWORD PTR [esi+0x368],eax',0x1002e8b1:'mov DWORD PTR [eax+0x1a4],0x80',0x1002e8bb:'ret 0x4',
0x1002e930:'mov eax,DWORD PTR [ecx+0x4]',0x1002e933:'mov DWORD PTR [eax+0xb0],0x0',0x1002e93d:'ret',
0x1002e949:'mov eax,DWORD PTR [esi]',0x1002e94b:'mov BYTE PTR [esi+0x3a4],0x0',0x1002e952:'call DWORD PTR [eax+0x30]',0x1002e960:'je 0x1002e972',0x1002e972:'push 0x101ad054',0x1002e97d:'call DWORD PTR ds:0x10222f50',0x1002e9c6:'mov DWORD PTR [eax+0x10c],0x0',0x1002e9d3:'mov DWORD PTR [eax+0x108],0x4',0x1002e9e0:'mov DWORD PTR [esi+0x31c],0xffffffff',0x1002e9ea:'movss xmm0,DWORD PTR ds:0x102267d0',0x1002e9f2:'movss DWORD PTR [eax+0x164],xmm0',0x1002e9fa:'cmp DWORD PTR [esi+0x368],0x0',0x1002ea01:'mov DWORD PTR [esi+0x208],0x3f000000',0x1002ea0b:'mov DWORD PTR [esi+0x224],0x0',0x1002ea15:'mov DWORD PTR [esi+0x370],0x2',0x1002ea26:'mov DWORD PTR [esi+0x380],eax',0x1002ea2c:'jne 0x1002ea68',0x1002ea48:'call DWORD PTR [edx+0xd0]',0x1002ea61:'mov DWORD PTR [esi+0x368],eax',0x1002ea6d:'mov DWORD PTR [eax+0x1a4],0x80',0x1002ea79:'call DWORD PTR [eax+0x13c]',
0x1002ea99:'push 0x101ad054',0x1002eaa7:'call DWORD PTR ds:0x10222f50',0x1002eaea:'add esp,0x14',0x1002eaef:'mov DWORD PTR [eax+0x10c],0x3',0x1002eafc:'mov DWORD PTR [eax+0x108],0x4',0x1002eb09:'mov DWORD PTR [esi+0x31c],0xf7',0x1002eb13:'mov DWORD PTR [esi+0x224],0x0',0x1002eb1d:'movss xmm0,DWORD PTR ds:0x102267d0',0x1002eb25:'movss DWORD PTR [eax+0x164],xmm0',0x1002eb2f:'call DWORD PTR [eax+0x13c]',
0x1002ec5a:'mov esi,DWORD PTR [eax+0x19c]',0x1002ec62:'je 0x1002ed1c',0x1002ec68:'mov esi,DWORD PTR [esi+0x7c]',0x1002ec6d:'je 0x1002ed1c',0x1002ec73:'cmp DWORD PTR [esi+0x3a0],0x1',0x1002ec7a:'jne 0x1002ece2',0x1002ec86:'ja 0x1002ece2',0x1002ec88:'jmp DWORD PTR [eax*4+0x1002ed24]',0x1002eca9:'mov ecx,esi',0x1002ecb3:'mov DWORD PTR [esi+0x3a0],0x0',0x1002ecbd:'mov DWORD PTR [esp+0x4],0x40200000',0x1002ecc5:'mov DWORD PTR [esp],0x3f800000',0x1002eccc:'call DWORD PTR ds:0x102230b4',0x1002ecda:'fadd DWORD PTR [eax]',0x1002ecdc:'fstp DWORD PTR [esi+0x37c]',0x1002ecf0:'mov ecx,edi',0x1002ecf5:'mov BYTE PTR [esi+0x3a4],0x1',0x1002ed04:'mov ecx,DWORD PTR [edi+0x4]',0x1002ed07:'mov edx,DWORD PTR [esi+0x4]',0x1002ed0c:'mov ecx,DWORD PTR [ecx+0x164]',0x1002ed12:'mov DWORD PTR [edx+0x164],ecx',0x1002ed19:'ret 0x10',0x1002ed1d:'xor eax,eax',
0x1002edd0:'mov ecx,DWORD PTR [ecx+0x14]',0x1002edd5:'je 0x1002eddc',0x1002edd9:'call DWORD PTR [eax+0x40]',0x1002eddc:'xor eax,eax',0x1002edde:'ret',0x1002ede0:'push 0x101aa5b4',0x1002edea:'pop ecx',0x1002edeb:'ret',
0x1002edf5:'call DWORD PTR [eax+0x30]',0x1002edfb:'mov DWORD PTR [eax+0x170],0x3f800000',0x1002ee08:'mov DWORD PTR [eax+0x10c],0x4',0x1002ee15:'mov DWORD PTR [eax+0x108],0x7',0x1002ee22:'mov DWORD PTR [eax+0x118],0x80',0x1002ee36:'mov DWORD PTR [ecx+0x1b8],eax',0x1002ee44:'mov ecx,DWORD PTR [edx+0xb8]',0x1002ee4a:'add ecx,DWORD PTR [eax+0x98]',0x1002ee57:'call DWORD PTR ds:0x10222f50',
0x1002ee7b:'movss xmm0,DWORD PTR [eax+0x1b8]',0x1002ee88:'comiss xmm0,DWORD PTR [eax]',0x1002ee8b:'ja 0x1002efef',0x1002eea6:'mov ebx,DWORD PTR [ebp+0x8]',0x1002eeab:'mov edx,0x101a21f8',0x1002eeb6:'add ecx,DWORD PTR [ebx]',0x1002eeb8:'mov al,BYTE PTR [ecx]',0x1002eeba:'cmp al,BYTE PTR [edx]',0x1002eec5:'cmp al,BYTE PTR [edx+0x1]',0x1002eedf:'je 0x1002efef',0x1002eee7:'je 0x1002efef',0x1002eefc:'je 0x1002efef',0x1002ef05:'mov ecx,DWORD PTR [ecx+0x248]',0x1002ef0f:'ja 0x1002efef',0x1002ef15:'jmp DWORD PTR [ecx*4+0x1002eff8]',0x1002ef7a:'jne 0x1002efef',0x1002ef81:'push DWORD PTR [ebp+0x20]',0x1002ef85:'movss xmm0,DWORD PTR [eax]',0x1002ef89:'mov ecx,esi',0x1002ef8e:'addss xmm0,DWORD PTR ds:0x101a1390',0x1002ef96:'movss DWORD PTR [eax+0x1b8],xmm0',0x1002efa1:'movss xmm0,DWORD PTR [ebp+0xc]',0x1002efa6:'movss DWORD PTR [esp],xmm0',0x1002efab:'push ebx',0x1002efac:'mov DWORD PTR [eax+0x24c],0x1',0x1002efb8:'push ebx',0x1002efb9:'call DWORD PTR [eax+0x64]',0x1002efbc:'mov edx,DWORD PTR [esi+0x4]',0x1002efc4:'mov eax,DWORD PTR [edx+0x20]',0x1002efc9:'mov eax,DWORD PTR [edx+0x24]',0x1002efcf:'mov eax,DWORD PTR [edx+0x28]',0x1002efd2:'push 0x32',0x1002efd7:'lea eax,[ebp+0x10]',0x1002efda:'push 0xf7',0x1002efe0:'mov eax,DWORD PTR [ebp+0x1c]',0x1002efe3:'add eax,0x14',0x1002efec:'add esp,0x1c',0x1002eff3:'ret 0x1c'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1002e87b,0x10118460),(0x1002e89a,0x100125e0),(0x1002e9bb,0x1011a030),(0x1002ea36,0x10118460),(0x1002ea55,0x100125e0),(0x1002eae2,0x1011a030),(0x1002ecab,0x1002e8c0),(0x1002ecff,0x1008bc50),(0x1002ede5,0x10116a30),(0x1002ee98,0x10118460),(0x1002eef0,0x1002c950),(0x1002efe7,0x10117770)]:rel(a,d)
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.0
labels={q['value']:int(q['address'],16)for q in e['literals']}
assert labels['doc_ai/bar_ricochet.wav']==0x101aa5b4 and labels['models/doctor_boss.mdl']==0x101ad054 and labels['monster_doctorboss']==0x101a21f8
jt=struct.unpack('<4I',raw(0x1002ed24,16));assert jt==(0x1002ec8f,0x1002ec96,0x1002ec9d,0x1002eca4)
for n,a in enumerate(jt,1):at(a,'push '+hex(labels[f'box{n}getback']))
jt=struct.unpack('<4I',raw(0x1002eff8,16));assert jt==(0x1002ef1c,0x1002ef34,0x1002ef4c,0x1002ef64)
for n,a in enumerate(jt,1):
 at(a,'mov ecx,esi');rel(a+2,0x1002d690);at(a+7,'cmp eax,'+hex(n));at(a+10,'je 0x1002ef7c');rel(a+14,0x1002d690);at(a+19,'cmp eax,'+hex(n+4))
# Exact min/max stack stores for both Spawn methods.
for a,slot,v in [(0x1002e986,'-0xc',0x41800000),(0x1002e990,'-0x8',0x41800000),(0x1002e997,'-0x4',0x42100000),(0x1002e99e,'-0x18',0xc1800000),(0x1002e9a9,'-0x14',0xc1800000),(0x1002e9b4,'-0x10',0xc2100000),(0x1002eab0,'-0xc',0x41800000),(0x1002eabb,'-0x8',0x41800000),(0x1002eac6,'-0x4',0x42100000),(0x1002eacd,'-0x18',0xc1800000),(0x1002ead4,'-0x14',0xc1800000),(0x1002eadb,'-0x10',0xc2100000)]:at(a,'mov DWORD PTR [ebp'+slot+'],'+hex(v))
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==17 and {q['address'][2:]for q in cards}==set(e['primary'])
assert all(q['subsystem']=='monsters'for q in cards)
print(f'PASS Doctor lifecycle: 17 C / 17 ASM / {rows} byte rows; 3 RTTI/vtable bindings, EAT/factories, 15 native descriptors, Spawn/player-init, helper owner-health mirror, no-op death, TraceAttack ABI/cooldown/activity/permit/blood ordering; runtime and remaining producers open')
