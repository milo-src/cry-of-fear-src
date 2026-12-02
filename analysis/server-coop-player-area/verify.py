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

primary='10028da0 10028e00 10028e20 10028e60 10028ec0 10028f60 10029060 10108730 10115f70 10111010 1010d460 10115480 1010a400'.split()
ends=[0x10028dfc,0x10028e12,0x10028e51,0x10028ebf,0x10028f5c,0x10029058,0x10029065,0x1010878c,0x10115f75,0x101110a2,0x1010d59f,0x1011565f,0x1010a461]
assert e['primary']==primary and len(e['source_c'])==20 and len(e['ranges'])==20 and not e['target_executed']
for a,end in zip(primary,ends):
 q=[q for q in e['ranges']if q['entry']=='0x'+a];assert len(q)==1
 assert (int(q[0]['start'],16),int(q[0]['end_exclusive'],16))==(int(a,16),end)
 c=(R/next(q['path']for q in e['source_c']if q['entry']=='0x'+a)).read_text(encoding='utf8')
 assert f'// range: 0x{a}-0x{end-1:x} inclusive'in c
factories=[(0x10028da0,0x188,0x101ac158,0x101f9788,0x1021cc70,'.?AVCCoFCoopAllPlayersButton@@'),(0x10108730,0x190,0x101e4fc0,0x10202508,0x1021fee8,'.?AVCTriggerPlayerCheckArea@@')]
for ix,(a,size,vp,col,ty,name)in enumerate(factories):
 assert struct.unpack('<I',raw(a+0x33,4))[0]==size and struct.unpack('<I',raw(a+0x4a,4))[0]==vp
 assert struct.unpack('<I',raw(vp-4,4))[0]==col and struct.unpack('<5I',raw(col,20))[3]==ty and string(ty+8)==name
 assert e['rtti'][ix]==dict(vptr=hex(vp),col=hex(col),type=hex(ty),name=name)
 at(a+0x30,'jne '+hex(a+0x59));at(a+0x54,'xor eax,eax');at(a+0x56,'mov DWORD PTR [eax+0x4],esi')
a=raw(0x10028da0,92);b=raw(0x10108730,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
slot_offsets=[0x2c,0x30,0x34,0x38,0x3c,0x40,0x58,0xd0,0xe0,0xe4,0xe8]
targets=[[0x10028ec0,0x1000df90,0x10102480,0x10028e60,0x10028e20,0x10028e00,0x1000d9d0,0x1000db80,0x1000e2a0,0x1000e2b0,0x10028f60],[0x10111010,0x1000df90,0x1010d460,0x10102b20,0x10102890,0x1010e940,0x1000d9d0,0x1000db80,0x1000e2a0,0x1000e2b0,0x10115480]]
for t,want in zip(e['vtables'],targets):
 assert [int(x['offset'],16)for x in t['slots']]==slot_offsets
 assert [int(x['target'],16)for x in t['slots']]==want
 for off,dst in zip(slot_offsets,want):assert struct.unpack('<I',raw(int(t['address'],16)+off,4))[0]==dst
fields=[('m_flNextUse',15,0x180),('m_flNextCheck',15,0x184),('m_sMaster',1,0x17c)]
assert len(e['save_tables'])==1 and len(e['save_tables'][0]['fields'])==3
for i,(name,ty,off)in enumerate(fields):
 a=0x1021206c+16*i;nt,nm,no,n,flags=struct.unpack('<IIIhH',raw(a,16));assert (nt,no,n,flags)==(ty,off,1,0)and string(nm)==name
 q=e['save_tables'][0]['fields'][i];assert (q['name'],q['type_id'],int(q['offset'],16),q['count'],q['flags'])==(name,ty,off,1,0)
points="""10028e00|mov ecx,DWORD PTR [ecx+0x14]
10028e09|call DWORD PTR [eax+0x40]
10028e0c|mov eax,0x8
10028e30|jne 0x10028e37
10028e37|mov ecx,DWORD PTR [ebp+0x8]
10028e3a|push 0x3
10028e3c|push 0x1021206c
10028e41|push esi
10028e42|push 0x101ac278
10028e4e|ret 0x4
10028e72|jne 0x10028e7a
10028e82|push 0x3
10028e84|push 0x1021206c
10028e89|mov edx,DWORD PTR [ecx+0x1d0]
10028e96|push 0x101ac278
10028e9d|je 0x10028eaf
10028e9f|add eax,edx
10028eaf|add eax,DWORD PTR [ecx]
10028ec6|mov DWORD PTR [eax+0x10c],0x4
10028ed3|mov DWORD PTR [eax+0x108],0x7
10028ee0|add eax,0x8
10028ee3|push eax
10028ee4|push esi
10028eed|lea eax,[ecx+0xe8]
10028ef3|push eax
10028ef4|lea eax,[ecx+0xdc]
10028efa|push eax
10028efb|push ecx
10028f1c|call DWORD PTR ds:0x10222f50
10028f30|mov DWORD PTR [esi+0x180],0x0
10028f3a|ucomiss xmm0,xmm1
10028f3e|test ah,0x44
10028f41|jp 0x10028f4d
10028f43|mov DWORD PTR [esi+0x184],0x40000000
10028f51|mov DWORD PTR [eax+0x134],0x0
10028f65|mov edi,DWORD PTR [ebp+0x8]
10028f76|call DWORD PTR [eax+0xd0]
10028f85|push DWORD PTR [esi+0x17c]
10028fa8|comiss xmm0,DWORD PTR [eax]
10028fab|ja 0x10029052
10028fb1|push DWORD PTR [edi+0x4]
10028fc9|mov edx,DWORD PTR [ecx+0x1d8]
10028fdc|push 0x0
10028fe8|je 0x10029039
10028fed|cmp DWORD PTR [eax+0x248],0x1
10028ff4|jne 0x10029027
10028ff9|mov ecx,DWORD PTR [eax+0x1cc]
10029001|je 0x10029039
10029009|mov DWORD PTR [esp],0x0
10029010|push 0x3
10029018|push esi
1002901b|push esi
1002901c|push eax
10029027|push 0x0
10029029|push 0x2
1002902b|push 0x101ac294
10029030|push edi
1002903e|movss xmm0,DWORD PTR [esi+0x184]
10029046|addss xmm0,DWORD PTR [eax]
1002904a|movss DWORD PTR [esi+0x180],xmm0
10029055|ret 0x10
1011101b|ucomiss xmm0,DWORD PTR ds:0x10222f34
10111026|jp 0x1011104c
1011102d|ucomiss xmm0,DWORD PTR ds:0x10222f38
10111038|jp 0x1011104c
1011103f|ucomiss xmm0,DWORD PTR ds:0x10222f3c
1011104a|jnp 0x10111058
10111058|mov DWORD PTR [edx+0x10c],0x1
10111065|mov DWORD PTR [eax+0x108],0x0
1011108a|call DWORD PTR ds:0x10222f50
10111093|add eax,0x8
10111096|push eax
10111097|push esi
1010d468|mov edx,0x101e50e0
1010d4be|mov ecx,0x101e50ec
1010d50e|mov ecx,0x101e50f8
1010d55e|push 0x101e5108
1010d4aa|mov DWORD PTR [edi+0x180],eax
1010d4fa|mov DWORD PTR [edi+0x184],eax
1010d54a|mov DWORD PTR [edi+0x188],eax
1010d57c|mov DWORD PTR [edi+0x18c],eax
1010d4b0|mov DWORD PTR [esi+0xc],0x1
1010d500|mov DWORD PTR [esi+0xc],0x1
1010d550|mov DWORD PTR [esi+0xc],0x1
1010d582|mov DWORD PTR [esi+0xc],0x1
1011549b|push 0x8
101154af|lea eax,[ecx+0xe8]
101154b6|lea eax,[ecx+0xdc]
101154bd|lea eax,[ebp-0x84]
101154c3|push 0x20
101154ea|mov DWORD PTR [ebp-0x88],0x0
1011550c|mov ecx,edi
10115519|jne 0x10115542
10115524|call DWORD PTR [eax+0xbc]
10115540|mov ebx,eax
10115545|cmp DWORD PTR [ecx+0x248],0x0
1011554c|je 0x10115561
10115557|call DWORD PTR [edx+0xbc]
10115561|inc DWORD PTR [ebp-0x88]
1011556e|jl 0x10115500
10115574|push 0x101a2130
10115585|je 0x10115594
10115597|cmp DWORD PTR [eax+0x1cc],0x0
1011559e|je 0x101155a7
101155b0|je 0x10115630
101155bb|mov esi,DWORD PTR [edx+0x1cc]
101155c5|cmp ecx,eax
101155c7|jne 0x101155d8
101155d8|cmp eax,0x4
101155db|ja 0x10115630
101155dd|jmp DWORD PTR [eax*4+0x10115660]
101155e4|mov ecx,DWORD PTR [edx+0x1d8]
101155ec|mov ecx,DWORD PTR [edi+0x180]
101155f4|mov ecx,DWORD PTR [edi+0x184]
101155fc|mov ecx,DWORD PTR [edi+0x188]
10115604|mov ecx,DWORD PTR [edi+0x18c]
1011560c|je 0x10115630
1011561c|mov DWORD PTR [esp],0x0
10115623|push 0x3
10115625|push ebx
10115626|push ebx
10115627|push eax
10115633|cmp DWORD PTR [eax+0x250],0x0
1011563a|jne 0x1011564c
1011563c|push edi
1011563d|mov DWORD PTR [edi+0x7c],0x0
1011565c|ret 0x10
1010a40e|cmp DWORD PTR [eax+0x90],esi
1010a414|jl 0x1010a45c
1010a42a|call DWORD PTR [eax+0xbc]
1010a432|je 0x1010a44c
1010a43a|movss xmm0,DWORD PTR [eax+0x264]
1010a442|ucomiss xmm0,xmm1
1010a449|jp 0x1010a44c
1010a44b|inc ebx
1010a44c|mov ecx,DWORD PTR ds:0x10223188
1010a459|jle 0x1010a417
1010a45d|mov eax,ebx"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
expected_calls={'10028e20':[0x10017f30,0x10117010],'10028e60':[0x10018000,0x1011adc0,0x1011adc0],'10028ec0':[0x10119fe0,0x1011a030],'10028f60':[0x10119060,0x100125e0,0x10118590,0x10101ff0,0x10119810],'10111010':[0x10102b80,0x10119fe0],'1010d460':[0x1000aba0,0x101023c0],'10115480':[0x10118390,0x10017d80,0x100125e0,0x10118460,0x100125e0,0x1010a400,0x1010a470,0x10101ff0,0x10119900,0x1013dbb3],'1010a400':[0x10119680]}
branches=calls=0
for entry,end in zip(primary,ends):
 start=int(entry,16);part={a:t for a,t in sorted(ins.items())if start<=a<end}
 actual=[(a,int(t[7:],16))for a,t in part.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)]
 assert [d for a,d in actual]==expected_calls.get(entry,[]),(entry,actual)
 for a,d in actual:rel(a,d);calls+=1
 for a,t in part.items():
  if re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a in [0x10029060,0x10115f70];branches+=1
rel(0x10029060,0x10028da0,0xe9);rel(0x10115f70,0x10108730,0xe9)
jt=[0x101155e4,0x101155ec,0x101155f4,0x101155fc,0x10115604]
assert list(struct.unpack('<5I',raw(0x10115660,20)))==jt
assert e['jump_tables']==[dict(address='0x10115660',targets=list(map(hex,jt)))]
assert [t for a,t in ins.items()if 0x10115480<=a<0x1011565f and t.startswith('movups ')]==['movups XMMWORD PTR [ebp-0x84],xmm0']+['movups XMMWORD PTR [ebp-0x'+format(x,'x')+'],xmm0'for x in [0x74,0x64,0x54,0x44,0x34,0x24,0x14]]
for lo,hi in [(0x10028f60,0x10029058),(0x10115480,0x1011565f)]:
 assert not any(re.search(r'\[ebp\+0x(?:c|10|14)\]',t)for a,t in ins.items()if lo<=a<hi)
# Neither body writes the external readiness flag merely because its name mentions players.
assert not any(re.search(r'^(?:mov|inc|dec|and|or) (?:BYTE|DWORD) PTR \[[^]]+0x248\]',t)for a,t in ins.items()if 0x10115480<=a<0x1011565f)
lits={0x101e50e0:'trigger_one',0x101e50ec:'trigger_two',0x101e50f8:'trigger_three',0x101e5108:'trigger_four',0x101a2130:'player',0x101ac278:'CCoFCoopAllPlayersButton',0x101ac294:'Подождите, пока все будут готовы!'}
assert {int(q['address'],16):q['value']for q in e['literals']}==lits
for a,t in lits.items():assert string(a)==t
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10223054:'pfnAllocString'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
for name,value in [('SOLID_BSP',4),('SOLID_TRIGGER',1),('MOVETYPE_PUSH',7),('MOVETYPE_NONE',0)]:assert int(re.search(r'#define\s+'+name+r'\s+(\d+)',header)[1])==value
assert re.search(r'#define\s+FL_CLIENT\s+\(1<<3\)',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'func_coopallplayersbutton':(575,0x10029060),'trigger_playercheckarea':(793,0x10115f70)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==13 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS coop-player-area:13 complete new C,20 source C/20 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,{calls} direct calls,2 tails,22 virtual slots,4 API slots,3 save fields,5 switch targets,2 exports; static only')
