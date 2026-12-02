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

primary='1008fa40 10095490 1009cb90 100a38e0 100aa250'.split()
ends=[0x1008fa9c,0x10095665,0x1009cbd7,0x100a3acb,0x100aa255]
assert e['primary']==primary and len(e['source_c'])==10 and len(e['ranges'])==10 and not e['target_executed']
for a,end in zip(primary,ends):
 q=[q for q in e['ranges']if q['entry']=='0x'+a];assert len(q)==1
 assert (int(q[0]['start'],16),int(q[0]['end_exclusive'],16))==(int(a,16),end)
 c=(R/next(q['path']for q in e['source_c']if q['entry']=='0x'+a)).read_text(encoding='utf8')
 assert f'// range: 0x{a}-0x{end-1:x} inclusive'in c
a=raw(0x1008fa40,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0xf8 and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101ca568
assert struct.unpack('<I',raw(0x101ca564,4))[0]==0x101fed9c
assert struct.unpack('<5I',raw(0x101fed9c,20))[3]==0x1021eba0 and string(0x1021eba8)=='.?AVCCoFCustomisePlayerModels@@'
assert e['rtti']==[dict(vptr='0x101ca568',col='0x101fed9c',type='0x1021eba0',name='.?AVCCoFCustomisePlayerModels@@')]
slots={0x2c:0x1009cb90,0x30:0x1000df90,0x34:0x10095490,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x100a38e0}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101ca568+off,4))[0]==dst
points="""10095498|mov edx,0x101ca684
100954a7|cmp cl,BYTE PTR [edx]
100954b2|cmp cl,BYTE PTR [edx+0x1]
100954cc|jne 0x100954ee
100954ee|mov ecx,0x101ca68c
100954f7|cmp dl,BYTE PTR [ecx]
10095502|cmp dl,BYTE PTR [ecx+0x1]
1009551c|jne 0x1009553e
1009553e|mov ecx,0x101ca694
10095547|cmp dl,BYTE PTR [ecx]
10095552|cmp dl,BYTE PTR [ecx+0x1]
1009556c|jne 0x1009558e
1009558e|push 0x101ca69c
1009559e|je 0x100955c0
100955c0|push 0x101ca6a4
100955d0|je 0x100955f2
100955f2|push 0x101ca6ac
10095602|je 0x10095624
10095624|push 0x101ca6b4
10095634|je 0x10095656
10095656|push esi
10095657|mov ecx,edi
10095662|ret 0x4
1009cb96|add eax,0x8
1009cb99|push eax
1009cb9a|push esi
1009cba6|mov DWORD PTR [eax+0x10c],0x0
1009cbb3|mov DWORD PTR [eax+0x118],0x80
1009cbbd|mov ecx,DWORD PTR [esi+0x4]
1009cbc0|movq xmm0,QWORD PTR ds:0x10222f34
1009cbc9|movq QWORD PTR [ecx+0x74],xmm0
1009cbd3|mov DWORD PTR [ecx+0x7c],eax
100a38e0|mov eax,ds:0x10223190
100a38e8|test eax,eax
100a38ea|je 0x100a3ac7
100a3984|mov ebx,0x1
100a3989|cmp DWORD PTR [eax+0x90],ebx
100a398f|jl 0x100a3ac6
100a3996|push ebx
100a399c|mov edi,eax
100a39a3|je 0x100a3ab3
100a39b5|push DWORD PTR [ecx+0x20c]
100a39bb|push 0x0
100a39c3|push 0x1
100a39db|add ecx,DWORD PTR [eax+0x98]
100a39e8|add esp,0x14
100a39fd|push DWORD PTR [eax+0x20c]
100a3a03|push 0x0
100a3a0b|push 0x1
100a3a23|add ecx,DWORD PTR [eax+0x98]
100a3a45|push DWORD PTR [eax+0x20c]
100a3a4b|push 0x0
100a3a53|push 0x1
100a3a6b|add ecx,DWORD PTR [eax+0x98]
100a3a81|mov ecx,DWORD PTR ds:0x10222ee4
100a3a89|je 0x100a3ab3
100a3a8d|call DWORD PTR [eax+0x20]
100a3a92|je 0x100a3ab3
100a3a97|push DWORD PTR [eax+0x20c]
100a3a9d|call DWORD PTR ds:0x102230f0
100a3aa3|mov ecx,DWORD PTR ds:0x10222ee4
100a3aae|push eax
100a3aaf|push edi
100a3ab0|call DWORD PTR [edx+0x6c]
100a3ab3|mov eax,ds:0x10223188
100a3ab9|cmp ebx,DWORD PTR [eax+0x90]
100a3abf|jle 0x100a3996
100a3ac8|ret 0x10
10119695|jg 0x101196af
10119698|call DWORD PTR ds:0x10223068
101196a5|cmp DWORD PTR [eax],0x0
101196aa|mov eax,DWORD PTR [eax+0x7c]"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
# All seven matched-key allocator/store/handled/return paths.
for call,store,handled,ret,off in [(0x100954d1,0x100954da,0x100954e0,0x100954eb,0xdc),(0x10095521,0x1009552a,0x10095530,0x1009553b,0xe0),(0x10095571,0x1009557a,0x10095580,0x1009558b,0xe4),(0x100955a3,0x100955ac,0x100955b2,0x100955bd,0xe8),(0x100955d5,0x100955de,0x100955e4,0x100955ef,0xec),(0x10095607,0x10095610,0x10095616,0x10095621,0xf0),(0x10095639,0x10095642,0x10095648,0x10095653,0xf4)]:
 points[call-3]='push DWORD PTR [esi+0x8]';points[call]='call DWORD PTR ds:0x10223054';points[store]=f'mov DWORD PTR [edi+{off:#x}],eax';points[handled]='mov DWORD PTR [esi+0xc],0x1';points[ret]='ret 0x4'
for read,branch,write,src,dst,end in [(0x100a38f0,0x100a38f8,0x100a38fa,0xdc,0xe0,0x100a3905),(0x100a3905,0x100a390d,0x100a390f,0xe0,0xe4,0x100a391a),(0x100a391a,0x100a3922,0x100a3924,0xe4,0xe8,0x100a392f),(0x100a392f,0x100a3937,0x100a3939,0xe8,0xec,0x100a3944),(0x100a3944,0x100a394c,0x100a394e,0xec,0xf0,0x100a3959),(0x100a3959,0x100a3961,0x100a3963,0xf0,0xf4,0x100a396e),(0x100a396e,0x100a3976,0x100a3978,0xf4,0xf8,0x100a397e)]:
 points[read]=f'mov ecx,DWORD PTR [esi+{src:#x}]';points[branch]=f'je {end:#x}';points[write]=f'mov DWORD PTR [eax+{dst:#x}],ecx'
for check,msgglobal,begin,worldread,write,end,src,dst,globaladdr in [(0x100a39a9,0x100a39bd,0x100a39c5,0x100a39d0,0x100a39e2,0x100a39eb,0xec,0xf0,0x102266e8),(0x100a39f1,0x100a3a05,0x100a3a0d,0x100a3a18,0x100a3a2a,0x100a3a33,0xf0,0xf4,0x102266ec),(0x100a3a39,0x100a3a4d,0x100a3a55,0x100a3a60,0x100a3a72,0x100a3a7b,0xf4,0xf8,0x102266f0)]:
 points[check]=f'cmp DWORD PTR [esi+{src:#x}],0x0';points[msgglobal]=f'push DWORD PTR ds:{globaladdr:#x}';points[begin]='call DWORD PTR ds:0x10223000';points[worldread]=f'mov ecx,DWORD PTR [eax+{dst:#x}]';points[write]='call DWORD PTR ds:0x10223020';points[end]='call DWORD PTR ds:0x10223004'
for a,t in points.items():at(a,t)
calls={0x10095594:0x1000aba0,0x100955c6:0x1000aba0,0x100955f8:0x1000aba0,0x1009562a:0x1000aba0,0x10095659:0x1000dba0,0x1009cb9b:0x10119fe0,0x100a3997:0x10119680}
for a,d in calls.items():rel(a,d)
rel(0x100aa250,0x1008fa40,0xe9)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x100aa250;branches+=1
lits={0x101ca684:'player1',0x101ca68c:'player2',0x101ca694:'player3',0x101ca69c:'player4',0x101ca6a4:'sleeve',0x101ca6ac:'fingers',0x101ca6b4:'gloves'}
assert {int(q['address'],16):q['value']for q in e['literals']}==lits
for a,t in lits.items():assert string(a)==t
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223054:'pfnAllocString',0x10222fb8:'pfnSetOrigin',0x10223000:'pfnMessageBegin',0x10223020:'pfnWriteString',0x10223004:'pfnMessageEnd',0x102230f0:'pfnGetInfoKeyBuffer',0x10223068:'pfnPEntityOfEntIndex'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
assert re.search(r'#define\s+SOLID_NOT\s+0\b',header)
assert re.search(r'#define\s+EF_NODRAW\s+128\b',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'cof_customiseplayer':(431,0x100aa250)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==5 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
oldnotes=json.loads((R/'analysis/graphics/custom-texture-server-notes.json').read_text(encoding='utf8'))['functions']
for note in notes:
 for prior in oldnotes:
  if note['address']==prior['address']:assert set(prior['evidence_paths'])<=set(note['evidence_paths'])
print(f'PASS model-controller:3 new/2 refined complete C,10 source C/10 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,7 direct calls,1 tail,9 virtual slots,9 API slots,7 literals,1 export; static only')
