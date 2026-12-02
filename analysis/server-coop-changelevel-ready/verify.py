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

primary='101081f0 1010bb40 10110c40 10115e70'.split()
ends=[0x1010824c,0x1010bc39,0x10110cea,0x10115e75]
assert e['primary']==primary and len(e['source_c'])==13 and len(e['ranges'])==13 and not e['target_executed']
for a,end in zip(primary,ends):
 q=[q for q in e['ranges']if q['entry']=='0x'+a];assert len(q)==1
 assert (int(q[0]['start'],16),int(q[0]['end_exclusive'],16))==(int(a,16),end)
 c=(R/next(q['path']for q in e['source_c']if q['entry']=='0x'+a)).read_text(encoding='utf8')
 assert f'// range: 0x{a}-0x{end-1:x} inclusive'in c
a=raw(0x101081f0,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0x180 and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101e4c20
assert struct.unpack('<I',raw(0x101e4c1c,4))[0]==0x102023f4
assert struct.unpack('<5I',raw(0x102023f4,20))[3]==0x1021fe80 and string(0x1021fe88)=='.?AVCTriggerCoopChangelevel@@'
assert e['rtti']==[dict(vptr='0x101e4c20',col='0x102023f4',type='0x1021fe80',name='.?AVCTriggerCoopChangelevel@@')]
slots={4:0x10017110,8:0x1000e1f0,0x2c:0x10110c40,0x30:0x1000df90,0x34:0x10102480,0x38:0x10102b20,0x3c:0x10102890,0x40:0x1010e940,0xbc:0x1000dad0,0xd0:0x1000db80,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x1000e2e0}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101e4c20+off,4))[0]==dst
points="""101081fe|call DWORD PTR ds:0x10222f9c
10108208|lea esi,[eax+0x80]
10108211|mov ecx,DWORD PTR [esi+0x20c]
1010821b|mov eax,DWORD PTR [ecx+0x7c]
10108220|jne 0x10108249
10108222|push 0x180
10108228|call DWORD PTR ds:0x10223044
10108238|mov DWORD PTR [eax],0x101e4c20
1010823e|mov DWORD PTR [eax+0x4],esi
10108244|xor eax,eax
10108246|mov DWORD PTR [eax+0x4],esi
1010bb54|mov ebx,ecx
1010bb56|xorps xmm0,xmm0
1010bb5b|push 0x8
1010bb60|movups XMMWORD PTR [ebp-0x84],xmm0
1010bb67|movups XMMWORD PTR [ebp-0x74],xmm0
1010bb6b|lea eax,[ecx+0xe8]
1010bb72|lea eax,[ecx+0xdc]
1010bb79|lea eax,[ebp-0x84]
1010bb7f|push 0x20
1010bb82|movups XMMWORD PTR [ebp-0x64],xmm0
1010bb86|movups XMMWORD PTR [ebp-0x54],xmm0
1010bb8a|movups XMMWORD PTR [ebp-0x44],xmm0
1010bb8e|movups XMMWORD PTR [ebp-0x34],xmm0
1010bb92|movups XMMWORD PTR [ebp-0x24],xmm0
1010bb96|movups XMMWORD PTR [ebp-0x14],xmm0
1010bb9f|add esp,0x14
1010bba4|mov DWORD PTR [ebp-0x88],esi
1010bbaf|xor edi,edi
1010bbb1|mov DWORD PTR [ebp-0x8c],eax
1010bbb9|je 0x1010bbe6
1010bbc3|jle 0x1010bbe6
1010bbc5|mov eax,DWORD PTR [ebp+esi*4-0x84]
1010bbce|je 0x1010bbdd
1010bbd0|push eax
1010bbd1|mov ecx,ebx
1010bbda|je 0x1010bbdd
1010bbdc|inc edi
1010bbde|cmp esi,DWORD PTR [ebp-0x88]
1010bbe4|jl 0x1010bbc5
1010bbe6|mov eax,DWORD PTR [ebx+0x4]
1010bbe9|cmp edi,DWORD PTR [ebp-0x8c]
1010bbef|jl 0x1010bc06
1010bbf1|cmp DWORD PTR [eax+0x248],0x1
1010bbf8|je 0x1010bc19
1010bbfa|mov DWORD PTR [eax+0x248],0x1
1010bc06|cmp DWORD PTR [eax+0x248],0x0
1010bc0d|je 0x1010bc19
1010bc0f|mov DWORD PTR [eax+0x248],0x0
1010bc1c|mov ecx,ebx
1010bc1e|mov DWORD PTR [esp],0x0
1010bc25|call DWORD PTR [eax+0x8]
1010bc38|ret
10110c46|movss xmm0,DWORD PTR [edx+0x50]
10110c4b|ucomiss xmm0,DWORD PTR ds:0x10222f34
10110c53|test ah,0x44
10110c56|jp 0x10110c7c
10110c58|movss xmm0,DWORD PTR [edx+0x54]
10110c5d|ucomiss xmm0,DWORD PTR ds:0x10222f38
10110c65|test ah,0x44
10110c68|jp 0x10110c7c
10110c6a|movss xmm0,DWORD PTR [edx+0x58]
10110c6f|ucomiss xmm0,DWORD PTR ds:0x10222f3c
10110c77|test ah,0x44
10110c7a|jnp 0x10110c88
10110c7c|push edx
10110c82|mov edx,DWORD PTR [esi+0x4]
10110c88|mov DWORD PTR [edx+0x10c],0x1
10110c95|mov DWORD PTR [eax+0x108],0x0
10110ca7|mov ecx,DWORD PTR [edx+0xb8]
10110cad|add ecx,DWORD PTR [eax+0x98]
10110cb4|push DWORD PTR [edx+0x20c]
10110cba|call DWORD PTR ds:0x10222f50
10110cc2|add esp,0x4
10110cc5|mov ecx,esi
10110cc7|mov DWORD PTR [esi+0x78],0x1010bb40
10110cce|mov DWORD PTR [esp],0x3dcccccd
10110cd5|call DWORD PTR [eax+0x8]
10110cd8|mov eax,DWORD PTR [esi+0x4]
10110cdb|add eax,0x8
10110cde|push eax
10110cdf|push esi
10110ce9|ret
1000e1f5|movss xmm0,DWORD PTR [ebp+0x8]
1000e1fa|push 0x0
1000e1fd|movss DWORD PTR [esp],xmm0
1000e202|call DWORD PTR [eax+0x4]
1000e206|ret 0x4
1000e2a0|mov eax,DWORD PTR [ecx+0x78]
1000e2a5|je 0x1000e2a9
1000e2a7|jmp eax
1001711b|cmp DWORD PTR [esi+0x14],0x0
10017121|cmp DWORD PTR [esi+0x1c],0x0
1001712a|test BYTE PTR [eax+0x1a8],0x20
10017133|cmp DWORD PTR [eax+0x108],0x7
1001714c|addss xmm0,xmm1
10017150|movss DWORD PTR [eax+0x104],xmm0
10017163|movss DWORD PTR [esi+0x58],xmm0
10017168|movss DWORD PTR [esi+0x5c],xmm0
10017192|movss DWORD PTR [esi+0x58],xmm0
1001719c|push DWORD PTR [ebp+0xc]
1001719f|push esi
1010a414|jl 0x1010a45c
1010a42a|call DWORD PTR [eax+0xbc]
1010a432|je 0x1010a44c
1010a43a|movss xmm0,DWORD PTR [eax+0x264]
1010a442|ucomiss xmm0,xmm1
1010a449|jp 0x1010a44c
1010a44b|inc ebx
101183e0|test DWORD PTR [eax+0xd8],edx
10118434|mov edi,DWORD PTR [ebp+0x8]
10118437|mov DWORD PTR [edi+ecx*4],edx
1011843b|cmp ecx,DWORD PTR [ebp+0xc]
1011843e|jge 0x10118458
10017d94|comiss xmm0,DWORD PTR [ecx+0xd0]
10017d9b|ja 0x10017dfb
10017df2|mov eax,0x1
10017df8|ret 0x4
10119feb|call DWORD PTR [eax+0xd0]
1011a017|call DWORD PTR ds:0x10222fb8"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x1010bb9a:0x10118390,0x1010bbaa:0x1010a400,0x1010bbd3:0x10017d80,0x1010bc30:0x1013dbb3,0x10110c7d:0x10102b80,0x10110ce0:0x10119fe0}
for a,d in calls.items():rel(a,d)
rel(0x10115e70,0x101081f0,0xe9)
rel(0x10017197,0x10018090);rel(0x100171a0,0x100c4880)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x10115e70;branches+=1
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10222fb8:'pfnSetOrigin'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
for n,v in [('SOLID_TRIGGER',1),('MOVETYPE_NONE',0)]:assert re.search(r'#define\s+'+n+r'\s+'+str(v)+r'\b',header)
assert re.search(r'#define\s+FL_CLIENT\s+\(1<<3\)',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'trigger_coop_changelevel':(775,0x10115e70),'?InsideThink@CTriggerCoopChangelevel@@QAEXXZ':(152,0x1010bb40)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
# Independently parse entire entity lumps with a token scanner, no capture imports.
expected=[('c_cof_bridge.bsp',230,173,174,203,'multitrain','multi_manager'),('c_cof_cabin.bsp',410,334,335,354,'triggern_on','cof_triggeron'),('c_cof_gasstation.bsp',361,282,281,284,'multiend','multi_manager')]
assert len(e['map_bindings'])==len(expected)
for doc,want in zip(e['map_bindings'],expected):
 path=Path(doc['binary_path']);blob=path.read_bytes();assert path.name==want[0] and hashlib.sha256(blob).hexdigest()==doc['file_sha256']
 version=struct.unpack_from('<I',blob)[0];off,n=struct.unpack_from('<ii',blob,4);assert version==doc['bsp_version']==30
 assert (off,n)==(doc['entity_lump_offset'],doc['entity_lump_size']);lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256']
 text=lump.rstrip(b'\0').decode('cp1251');tokens=list(re.finditer(r'"[^"\r\n]*"|[{}]',text));pos=0
 for tok in tokens:assert not text[pos:tok.start()].strip();pos=tok.end()
 assert not text[pos:].strip();entries=[];i=0
 while i<len(tokens):
  first=tokens[i];assert first[0]=='{';i+=1;pairs=[]
  while tokens[i][0]!='}':
   k,v=tokens[i][0],tokens[i+1][0];assert k.startswith('"') and v.startswith('"');pairs.append([k[1:-1],v[1:-1]]);i+=2
  last=tokens[i];i+=1;entries.append(dict(index=len(entries),lump_offset=first.start(),text=text[first.start():last.end()],pairs=pairs))
 assert len(entries)==doc['entity_count']==want[1]
 producer,reader,receiver=(entries[i]for i in want[2:5]);assert doc['reader']==reader and doc['readiness_matches']==[producer] and doc['button_target_matches']==[receiver]
 assert dict(producer['pairs'])['classname']=='trigger_coop_changelevel' and dict(reader['pairs'])['classname']=='func_coopallplayersbutton'
 assert dict(producer['pairs'])['targetname']==dict(reader['pairs'])['message']=='coopchangelevel'
 assert dict(reader['pairs'])['target']==dict(receiver['pairs'])['targetname']==want[5] and dict(receiver['pairs'])['classname']==want[6]
 for name in ['coopchangelevel',want[5]]:assert sum(dict(x['pairs']).get('targetname')==name for x in entries)==1
 assert len([x for x in entries if dict(x['pairs']).get('classname')=='func_coopallplayersbutton'])==1
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==4 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS coop-ready:4 complete new C,13 source C/13 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,6 direct calls,1 tail,13 virtual slots,4 API slots,2 exports,3 BSP bindings; static only')
