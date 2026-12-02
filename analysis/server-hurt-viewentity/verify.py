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
  assert '.byte' not in p.read_text() and '(bad)' not in p.read_text(),p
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
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode('cp1251')

assert e['primary']=='10108430 10115ee0 10110de0 10112f60 1010b700 1010f100'.split()
assert not e['target_executed'] and len(e['source_c'])==13 and len(e['ranges'])==14
expected_ranges={'10108430':(0x10108430,0x1010848c),'10115ee0':(0x10115ee0,0x10115ee5),'10110de0':(0x10110de0,0x10110e66),'10112f60':(0x10112f60,0x10112fbd),'1010b700':(0x1010b700,0x1010b9b1),'1010f100':(0x1010f100,0x1010f32f)}
assert {f['entry'][2:]:(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']}==expected_ranges
# Hand-audited semantic checkpoints, independently decoded from the original PE.
points={
0x1010843c:'jne 0x10108451',0x1010843e:'call DWORD PTR ds:0x10222f9c',0x10108446:'je 0x1010844e',0x10108448:'lea esi,[eax+0x80]',0x10108451:'mov ecx,DWORD PTR [esi+0x20c]',0x10108459:'je 0x10108462',0x1010845b:'mov eax,DWORD PTR [ecx+0x7c]',0x10108460:'jne 0x10108489',0x10108462:'push 0x180',0x10108467:'push ecx',0x10108468:'call DWORD PTR ds:0x10223044',0x10108476:'je 0x10108484',0x10108478:'mov DWORD PTR [eax],0x101e1774',0x1010847e:'mov DWORD PTR [eax+0x4],esi',0x10108483:'ret',0x10108484:'xor eax,eax',0x10108486:'mov DWORD PTR [eax+0x4],esi',0x1010848b:'ret',
0x10110de3:'call 0x1010ba80',0x10110ded:'mov DWORD PTR [edi+0x7c],0x1010b700',0x10110df4:'mov eax,0x10112f60',0x10110df9:'cmp DWORD PTR [ecx+0x1d0],edx',0x10110dff:'cmove eax,edx',0x10110e02:'mov DWORD PTR [edi+0x80],eax',0x10110e08:'test DWORD PTR [edi+0x178],0x40000',0x10110e12:'je 0x10110e41',0x10110e1a:'mov DWORD PTR [edi+0x78],0x1010f100',0x10110e21:'mov DWORD PTR [esp+0x4],0x3f000000',0x10110e29:'mov DWORD PTR [esp],edx',0x10110e2c:'call DWORD PTR ds:0x102230b4',0x10110e37:'fstp DWORD PTR [esp]',0x10110e3a:'call DWORD PTR [esi+0x8]',0x10110e41:'test BYTE PTR [ecx+0x1a4],0x2',0x10110e48:'je 0x10110e57',0x10110e4a:'mov DWORD PTR [ecx+0x10c],0x0',0x10110e57:'lea eax,[ecx+0x8]',0x10110e5a:'push eax',0x10110e5b:'push edi',0x10110e5c:'call 0x10119fe0',0x10110e65:'ret',
0x10112f63:'cmp DWORD PTR [eax+0x10c],0x0',0x10112f6a:'jne 0x10112fa0',0x10112f6c:'mov DWORD PTR [eax+0x10c],0x1',0x10112f7b:'movss xmm0,DWORD PTR [eax+0x8]',0x10112f80:'addss xmm0,DWORD PTR ds:0x101a1390',0x10112f88:'movss DWORD PTR [eax+0x8],xmm0',0x10112f95:'call 0x10119fe0',0x10112f9d:'ret 0x10',0x10112fa0:'mov DWORD PTR [eax+0x10c],0x0',0x10112fb2:'call 0x10119fe0',0x10112fba:'ret 0x10',
0x1010b708:'mov edi,ecx',0x1010b70d:'movss xmm0,DWORD PTR [eax+0x170]',0x1010b715:'ucomiss xmm0,DWORD PTR ds:0x101a1370',0x1010b720:'jnp 0x1010b9ab',0x1010b729:'test BYTE PTR [eax+0x1a4],0x20',0x1010b740:'je 0x1010b9ab',0x1010b749:'test BYTE PTR [eax+0x1a4],0x8',0x1010b760:'jne 0x1010b9ab',0x1010b76a:'mov eax,DWORD PTR [eax+0xd0]',0x1010b774:'je 0x1010b7e5',0x1010b779:'call 0x100125e0',0x1010b785:'je 0x1010b7e5',0x1010b78c:'cmp DWORD PTR [eax+0x248],0x0',0x1010b79a:'movss xmm0,DWORD PTR [esi+0x1e4]',0x1010b7a2:'comiss xmm0,DWORD PTR [eax+0x164]',0x1010b7ac:'jb 0x1010b7b8',0x1010b7ae:'mov BYTE PTR [edx+0x1f2a],0x1',0x1010b7b8:'cmp DWORD PTR [ecx+0x24c],0x0',0x1010b7cc:'comiss xmm0,DWORD PTR [eax+0x164]',0x1010b7d3:'jb 0x1010b7e5',0x1010b7d5:'mov eax,DWORD PTR [eax+0x20c]',0x1010b7db:'push eax',0x1010b7dc:'push eax',0x1010b7dd:'call 0x10117180',0x1010b7e5:'mov ecx,DWORD PTR ds:0x10222ee4',0x1010b7ed:'je 0x1010b8b8',0x1010b7f5:'mov eax,DWORD PTR [eax+0x20]',0x1010b7fc:'je 0x1010b8b8',
0x1010b80a:'movss xmm0,DWORD PTR [ecx+0x1e8]',0x1010b816:'comiss xmm0,xmm1',0x1010b819:'jbe 0x1010b877',0x1010b81b:'ucomiss xmm1,DWORD PTR [ecx+0x204]',0x1010b826:'jnp 0x1010b8e2',0x1010b83a:'je 0x1010b9ab',0x1010b849:'call DWORD PTR ds:0x10223064',0x1010b857:'lea ecx,[eax-0x1]',0x1010b85a:'shl edx,cl',0x1010b85f:'mov eax,DWORD PTR [ecx+0x188]',0x1010b867:'jne 0x1010b9ab',0x1010b86f:'mov DWORD PTR [ecx+0x188],eax',0x1010b877:'mov DWORD PTR [ecx+0x188],0x0',0x1010b88f:'je 0x1010b8e2',0x1010b89a:'call DWORD PTR ds:0x10223064',0x1010b8ae:'shl edx,cl',0x1010b8b0:'or DWORD PTR [eax+0x188],edx',0x1010b8cc:'comiss xmm0,xmm1',0x1010b8cf:'jbe 0x1010b8e2',0x1010b8d1:'ucomiss xmm1,DWORD PTR [ecx+0x204]',0x1010b8dc:'jp 0x1010b9ab',
0x1010b8e8:'mov ecx,DWORD PTR [edi+0x178]',0x1010b8f0:'push ecx',0x1010b8f1:'movss xmm0,DWORD PTR [eax+0x1e4]',0x1010b8f9:'cvtps2pd xmm0,xmm0',0x1010b8fc:'push ecx',0x1010b8fd:'mov ecx,esi',0x1010b8ff:'mulsd xmm0,QWORD PTR ds:0x101a1e48',0x1010b907:'cvtpd2ps xmm0,xmm0',0x1010b90b:'comiss xmm1,xmm0',0x1010b90e:'jbe 0x1010b921',0x1010b910:'xorps xmm0,XMMWORD PTR ds:0x101a13e0',0x1010b91c:'call DWORD PTR [edx+0x68]',0x1010b926:'push eax',0x1010b927:'push eax',0x1010b928:'call DWORD PTR [edx+0x64]',0x1010b935:'mov DWORD PTR [ecx+0x204],eax',0x1010b94a:'addsd xmm0,QWORD PTR ds:0x101a1e48',0x1010b956:'movss DWORD PTR [eax+0x1e8],xmm0',0x1010b961:'cmp DWORD PTR [eax+0x1cc],0x0',0x1010b96a:'test BYTE PTR [eax+0x1a4],0x10',0x1010b981:'je 0x1010b9ab',0x1010b984:'mov DWORD PTR [esp],0x0',0x1010b98b:'mov ecx,edi',0x1010b98d:'push 0x3',0x1010b98f:'push esi',0x1010b990:'call 0x10102930',0x1010b998:'test BYTE PTR [eax+0x1a4],0x1',0x1010b9a1:'mov DWORD PTR [eax+0x1cc],0x0',0x1010b9ae:'ret 0x4',
0x1010f109:'movss xmm3,DWORD PTR ds:0x101a1dd8',0x1010f11d:'movq xmm0,QWORD PTR [edx+0x8]',0x1010f122:'movss xmm2,DWORD PTR [edx+0xd0]',0x1010f12a:'addss xmm2,DWORD PTR [edx+0xc4]',0x1010f142:'mov esi,DWORD PTR [edx+0x10]',0x1010f145:'mov edi,DWORD PTR [edx+0x180]',0x1010f151:'movq xmm0,QWORD PTR [edx+0x178]',0x1010f16f:'mulss xmm2,xmm3',0x1010f173:'mulss xmm1,xmm3',0x1010f177:'mulss xmm0,xmm3',0x1010f17e:'xorps xmm1,xmm1',0x1010f181:'movq QWORD PTR [edx+0x8],xmm2',0x1010f190:'mov DWORD PTR [edx+0x10],eax',0x1010f1ae:'mulss xmm3,xmm1',0x1010f1b2:'mulss xmm2,xmm1',0x1010f1b6:'mulss xmm0,xmm1',0x1010f1bd:'movq QWORD PTR [ecx+0x178],xmm3',0x1010f1cf:'mov DWORD PTR [ecx+0x180],eax',0x1010f1de:'call DWORD PTR ds:0x10222f8c',0x1010f1f6:'movq QWORD PTR [ecx+0x8],xmm0',0x1010f201:'mov DWORD PTR [ecx+0x10],esi',0x1010f211:'movq QWORD PTR [ecx],xmm0',0x1010f215:'mov DWORD PTR [ecx+0x8],edi',0x1010f21a:'je 0x1010f319',0x1010f221:'call DWORD PTR ds:0x10223060',0x1010f22c:'je 0x1010f319',0x1010f232:'lea eax,[ebx+0x80]',0x1010f239:'call 0x100125e0',0x1010f244:'movss xmm0,DWORD PTR [ebx+0x144]',0x1010f24e:'addss xmm0,DWORD PTR [ebx+0x150]',0x1010f24c:'mov edi,eax',0x1010f2d6:'addss xmm2,xmm3',0x1010f2e2:'addss xmm2,xmm1',0x1010f2e9:'cvtps2pd xmm0,xmm2',0x1010f2f0:'ja 0x1010f2f8',0x1010f2f2:'sqrtsd xmm0,xmm0',0x1010f2f8:'call 0x1016be90',0x1010f300:'cvtsd2ss xmm1,xmm0',0x1010f304:'movss xmm0,DWORD PTR [edi+0x24a0]',0x1010f30c:'comiss xmm0,xmm1',0x1010f30f:'jb 0x1010f319',0x1010f311:'movss DWORD PTR [edi+0x24a0],xmm1',0x1010f31e:'mov DWORD PTR [esp],0x3e800000',0x1010f325:'call DWORD PTR [eax+0x8]',0x1010f32e:'ret',
0x100e64de:'push 0xffffffff',0x100e64e0:'push 0x101dadb0',0x100e64ea:'call DWORD PTR ds:0x10223074',0x100e64f3:'mov ds:0x102265a8,eax',0x101171fd:'mov DWORD PTR [esi+0x2038],eax',0x10117208:'call DWORD PTR ds:0x102230b8',0x1000e1fa:'push 0x0',0x1000e202:'call DWORD PTR [eax+0x4]',0x1000e206:'ret 0x4',
}
for a,t in points.items():at(a,t)
rel(0x10115ee0,0x10108430,0xe9)
send={0:'mov eax,DWORD PTR [edi+0x203c]',6:'cmp eax,DWORD PTR [edi+0x2038]',12:None,14:'mov eax,DWORD PTR [edi+0x4]',17:'push DWORD PTR [eax+0x20c]',23:'push 0x0',25:'push DWORD PTR ds:0x102265a8',31:'push 0x1',33:'call DWORD PTR ds:0x10223000',39:'push DWORD PTR [edi+0x2038]',45:'call DWORD PTR ds:0x10223010',51:'add esp,0x14',54:'call DWORD PTR ds:0x10223004',60:'mov eax,DWORD PTR [edi+0x2038]',66:'mov DWORD PTR [edi+0x203c],eax'}
for base in [0x100ee6fe,0x100ef068]:
 for off,t in send.items():at(base+off,t or 'je '+hex(base+72))
assert raw(0x100ee6fe,72)==raw(0x100ef068,72)
direct={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in expected_ranges.values())}
assert direct=={0x10110de3:0x1010ba80,0x10110e5c:0x10119fe0,0x10112f95:0x10119fe0,0x10112fb2:0x10119fe0,0x1010b779:0x100125e0,0x1010b7dd:0x10117180,0x1010b990:0x10102930,0x1010f239:0x100125e0,0x1010f2f8:0x1016be90}
for a,d in direct.items():rel(a,d)
# Native vtable / RTTI, field descriptors, API binding, export names.
assert struct.unpack('<I',raw(0x101e1770,4))[0]==0x102016e8
assert struct.unpack('<5I',raw(0x102016e8,20))[3]==0x1021f9c8 and string(0x1021f9d0)=='.?AVCTriggerHurt@@'
slots={4:0x10017110,8:0x1000e1f0,0x24:0x1000dac0,0x2c:0x10110de0,0x30:0x1000df90,0x38:0x10102b20,0x3c:0x10102890,0xd0:0x1000db80}
assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}==slots
for off,d in slots.items():assert struct.unpack('<I',raw(0x101e1774+off,4))[0]==d
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(t['name'],f['name'])]=off
for name,off in {'origin':8,'absmin':0xc4,'absmax':0xd0,'view_ofs':0x178,'health':0x164,'takedamage':0x170,'impulse':0x188,'spawnflags':0x1a4,'solid':0x10c,'target':0x1cc,'targetname':0x1d0,'dmg':0x1e4,'dmgtime':0x1e8,'pain_finished':0x204,'iuser1':0x248,'iuser2':0x24c}.items():assert fields['ENTVARS',name]==off
assert fields['PLAYER','m_iViewEntIndex']==0x2038 and fields['PLAYER','m_bNoDeadFade']==0x1f2a
assert struct.unpack('<f',raw(0x101a1370,4))[0]==0 and struct.unpack('<f',raw(0x101a1390,4))[0]==1 and struct.unpack('<f',raw(0x101a1dd8,4))[0]==.5 and struct.unpack('<d',raw(0x101a1e48,8))[0]==.5 and struct.unpack('<I',raw(0x101a13e0,4))[0]==0x80000000
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f8c:'pfnFindClientInPVS',0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223060:'pfnEntOffsetOfPEntity',0x10223064:'pfnIndexOfEdict',0x10223074:'pfnRegUserMsg',0x102230b4:'pfnRandomFloat',0x102230b8:'pfnSetView',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223010:'pfnWriteShort'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000') and raw(0x100b4ab0,7)==bytes.fromhex('bf482f2210f3a5')
assert string(0x101dadb0)=='ViewEntity'
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in e['primary']]:found[nm]=(ob+oi,target)
assert found=={'trigger_hurt':(783,0x10115ee0),'?HurtTouch@CTriggerHurt@@QAEXPAVCBaseEntity@@@Z':(144,0x1010b700),'?RadiationThink@CTriggerHurt@@QAEXXZ':(233,0x1010f100),'?ToggleUse@CBaseTrigger@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(332,0x10112f60)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
for row in e['literal_search']:assert row['ascii_occurrences']==b.count(row['token'].encode())==0 and row['utf16le_occurrences']==b.count(row['token'].encode('utf-16le'))==0
# Byte-reference observation only; not a claim of exhaustive alias/call-graph coverage.
needle=struct.pack('<I',0x102265a8);hits=[];pos=0
sh=nt+24+struct.unpack_from('<H',b,nt+20)[0];sec=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
while(pos:=b.find(needle,pos))>=0:
 for q in sec:
  if q[4]<=pos<q[4]+q[3]:hits.append(hex(ib+q[2]+pos-q[4]))
 pos+=1
assert hits==e['viewentity_id_absolute_byte_candidates']==['0x100e64f4','0x100ee719','0x100ef083']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==6 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS hurt-viewentity:6 complete saved C,13 C/14 ASM/{rows} byte rows,{len(points)+2*len(send)} checkpoints,9 direct calls,11 API slots,18 native fields,4 exports; bounded ViewEntity bridge; static only')

