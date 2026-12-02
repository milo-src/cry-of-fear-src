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

primary='100900a0 10096030 1009d250 100a4b60 100aa4d0'.split()
ends=[0x100900fc,0x1009616f,0x1009d297,0x100a4c13,0x100aa4d5]
assert e['primary']==primary and len(e['source_c'])==13 and len(e['ranges'])==13 and not e['target_executed']
for a,end in zip(primary,ends):
 q=[q for q in e['ranges']if q['entry']=='0x'+a];assert len(q)==1
 assert (int(q[0]['start'],16),int(q[0]['end_exclusive'],16))==(int(a,16),end)
 c=(R/next(q['path']for q in e['source_c']if q['entry']=='0x'+a)).read_text(encoding='utf8')
 assert f'// range: 0x{a}-0x{end-1:x} inclusive'in c
a=raw(0x100900a0,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0xec and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101ca6c0
assert struct.unpack('<I',raw(0x101ca6bc,4))[0]==0x101fedec
assert struct.unpack('<5I',raw(0x101fedec,20))[3]==0x1021ebc8 and string(0x1021ebd0)=='.?AVCCoFPlayerCheck@@'
assert e['rtti']==[dict(vptr='0x101ca6c0',col='0x101fedec',type='0x1021ebc8',name='.?AVCCoFPlayerCheck@@')]
slots={0x2c:0x1009d250,0x30:0x1000df90,0x34:0x10096030,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x100a4b60}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101ca6c0+off,4))[0]==dst
points="""10096038|mov edx,0x101ca7dc
10096040|mov ebx,DWORD PTR [esi+0x4]
10096047|cmp cl,BYTE PTR [edx]
10096052|cmp cl,BYTE PTR [edx+0x1]
10096061|xor eax,eax
10096065|sbb eax,eax
10096067|or eax,0x1
1009606c|jne 0x1009608e
1009606e|push DWORD PTR [esi+0x8]
10096071|call DWORD PTR ds:0x10223054
1009607a|mov DWORD PTR [edi+0xdc],eax
10096080|mov DWORD PTR [esi+0xc],0x1
1009608b|ret 0x4
1009608e|mov ecx,0x101ca7ec
10096097|cmp dl,BYTE PTR [ecx]
100960a2|cmp dl,BYTE PTR [ecx+0x1]
100960bc|jne 0x100960de
100960be|push DWORD PTR [esi+0x8]
100960c1|call DWORD PTR ds:0x10223054
100960ca|mov DWORD PTR [edi+0xe0],eax
100960d0|mov DWORD PTR [esi+0xc],0x1
100960db|ret 0x4
100960de|mov ecx,0x101ca7fc
100960e7|cmp dl,BYTE PTR [ecx]
100960f2|cmp dl,BYTE PTR [ecx+0x1]
1009610c|jne 0x1009612e
1009610e|push DWORD PTR [esi+0x8]
10096111|call DWORD PTR ds:0x10223054
1009611a|mov DWORD PTR [edi+0xe4],eax
10096120|mov DWORD PTR [esi+0xc],0x1
1009612b|ret 0x4
1009612e|push 0x101ca80c
10096133|push ebx
1009613c|test eax,eax
1009613e|je 0x10096160
10096140|push DWORD PTR [esi+0x8]
10096143|call DWORD PTR ds:0x10223054
1009614c|mov DWORD PTR [edi+0xe8],eax
10096152|mov DWORD PTR [esi+0xc],0x1
1009615d|ret 0x4
10096160|push esi
10096161|mov ecx,edi
1009616c|ret 0x4
1009d253|mov eax,DWORD PTR [esi+0x4]
1009d256|add eax,0x8
1009d259|push eax
1009d25a|push esi
1009d266|mov DWORD PTR [eax+0x10c],0x0
1009d273|mov DWORD PTR [eax+0x118],0x80
1009d27d|mov ecx,DWORD PTR [esi+0x4]
1009d280|movq xmm0,QWORD PTR ds:0x10222f34
1009d289|movq QWORD PTR [ecx+0x74],xmm0
1009d28e|mov eax,ds:0x10222f3c
1009d293|mov DWORD PTR [ecx+0x7c],eax
100a4b67|test BYTE PTR [eax+0x1a4],0x1
100a4b6e|je 0x100a4b77
100a4b7c|push 0x101a2130
100a4b81|push 0x0
100a4b83|mov edi,eax
100a4b8f|je 0x100a4c0e
100a4b91|dec edi
100a4b92|cmp edi,0x3
100a4b95|ja 0x100a4c0e
100a4b97|jmp DWORD PTR [edi*4+0x100a4c14]
100a4b9e|mov ecx,DWORD PTR [esi+0xdc]
100a4ba6|mov ecx,DWORD PTR [esi+0xe0]
100a4bae|cmp DWORD PTR [esi+0xdc],0x0
100a4bb5|je 0x100a4c0e
100a4bb8|mov DWORD PTR [esp],0x0
100a4bbf|push 0x3
100a4bc1|push eax
100a4bc2|push eax
100a4bce|add eax,DWORD PTR [esi+0xe4]
100a4bd4|push eax
100a4bdf|ret 0x10
100a4be2|mov ecx,DWORD PTR [esi+0xe8]
100a4be8|test ecx,ecx
100a4bea|je 0x100a4c0e
100a4bed|mov DWORD PTR [esp],0x0
100a4bf4|push 0x3
100a4bf6|push eax
100a4bf7|push eax
100a4bfd|mov eax,DWORD PTR [eax+0x98]
100a4c03|add eax,ecx
100a4c05|push eax
100a4c10|ret 0x10
1000abd2|sete al
1000abe0|sete al
1000dc95|mov DWORD PTR [edi+0xc],0x0
1010a42a|call DWORD PTR [eax+0xbc]
1010a449|jp 0x1010a44c
1010a499|movss xmm0,DWORD PTR [eax+0x264]
1010a4a8|jp 0x1010a4ab
1010a4b8|jle 0x1010a486
10118466|push 0x101a72fc
10119feb|call DWORD PTR [eax+0xd0]
1011a017|call DWORD PTR ds:0x10222fb8"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x10096134:0x1000aba0,0x10096163:0x1000dba0,0x1009d25b:0x10119fe0,0x100a4b70:0x1010a400,0x100a4b77:0x1010a470,0x100a4b85:0x10118460,0x100a4bd5:0x10101ff0,0x100a4c06:0x10101ff0}
for a,d in calls.items():rel(a,d)
rel(0x100aa4d0,0x100900a0,0xe9)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x100aa4d0;branches+=1
targets=(0x100a4b9e,0x100a4ba6,0x100a4bae,0x100a4be2)
assert struct.unpack('<4I',raw(0x100a4c14,16))==targets
assert e['jump_tables']==[dict(address='0x100a4c14',targets=[hex(x)for x in targets])]
lits={0x101ca7dc:'player1trigger',0x101ca7ec:'player2trigger',0x101ca7fc:'player3trigger',0x101ca80c:'player4trigger',0x101a2130:'player'}
assert {int(q['address'],16):q['value']for q in e['literals']}==lits
for a,t in lits.items():assert string(a)==t
assert string(0x101a72fc)=='classname'
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223054:'pfnAllocString',0x10222fb8:'pfnSetOrigin'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
assert re.search(r'#define\s+SOLID_NOT\s+0\b',header)
assert re.search(r'#define\s+EF_NODRAW\s+128\b',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'cof_playercheck':(484,0x100aa4d0)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==5 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS coop-count:5 complete new C,13 source C/13 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,8 direct calls,1 tail,9 virtual slots,4 API slots,4 switch targets,5 literals,1 export; static only')
