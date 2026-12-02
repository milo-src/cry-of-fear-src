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

primary='10025240 100252a0 100252c0 100252e0 10025310 100253e0'.split()
assert e['primary']==primary and len(e['source_c'])==11 and len(e['ranges'])==11 and not e['target_executed']
ends=[0x1002529c,0x100252b9,0x100252dc,0x1002530f,0x100253d9,0x100253e5]
for a,end in zip(primary,ends):
 q=[q for q in e['ranges']if q['entry']=='0x'+a];assert len(q)==1
 assert (int(q[0]['start'],16),int(q[0]['end_exclusive'],16))==(int(a,16),end)
 c=(R/next(q['path']for q in e['source_c']if q['entry']=='0x'+a)).read_text(encoding='utf8')
 assert f'// range: 0x{a}-0x{end-1:x} inclusive'in c
# Native factory template proves the helper can allocate rather than merely cast.
a=raw(0x10025240,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0x100 and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101ab028
assert struct.unpack('<I',b[0x33:0x37])[0]==0x281c and struct.unpack('<I',b[0x4a:0x4e])[0]==0x101a4da8
assert struct.unpack('<I',raw(0x101ab024,4))[0]==0x101f956c
assert struct.unpack('<5I',raw(0x101f956c,20))[3]==0x1021cbc4 and string(0x1021cbcc)=='.?AVCBowlingBall@@'
assert e['rtti']==[dict(vptr='0x101ab028',col='0x101f956c',type='0x1021cbc4',name='.?AVCBowlingBall@@')]
slots={0x2c:0x10025310,0x30:0x100252e0,0x34:0x101023c0,0x38:0x1000eaa0,0x3c:0x1000ea60,0x40:0x100252c0,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x1000e2e0}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101ab028+off,4))[0]==dst
points="""1002524e|call DWORD PTR ds:0x10222f9c
10025258|lea esi,[eax+0x80]
10025261|mov ecx,DWORD PTR [esi+0x20c]
1002526b|mov eax,DWORD PTR [ecx+0x7c]
10025270|jne 0x10025299
10025278|call DWORD PTR ds:0x10223044
10025288|mov DWORD PTR [eax],0x101ab028
1002528e|mov DWORD PTR [eax+0x4],esi
10025294|xor eax,eax
10025296|mov DWORD PTR [eax+0x4],esi
100252a3|mov eax,DWORD PTR [ebp+0x8]
100252a6|test eax,eax
100252a8|je 0x100252b5
100252aa|push DWORD PTR [eax+0x4]
100252b6|ret 0x10
100252c0|mov ecx,DWORD PTR [ecx+0x14]
100252c5|je 0x100252d3
100252c9|call DWORD PTR [eax+0x40]
100252cc|and eax,0x2
100252cf|or eax,0x8
100252d3|mov eax,0x2
100252d8|or eax,0x8
100252e0|mov eax,DWORD PTR [ecx+0x4]
100252e3|mov ecx,DWORD PTR [eax+0xb8]
100252eb|je 0x10025302
100252f2|mov eax,DWORD PTR [eax+0x98]
100252f8|add eax,ecx
10025302|mov eax,0x101ab148
1002531b|call DWORD PTR [eax+0x30]
1002531e|mov ecx,DWORD PTR [esi+0x4]
10025321|mov edx,DWORD PTR [ecx+0xb8]
10025329|je 0x1002533b
10025336|add eax,edx
1002533b|push 0x101ab148
10025340|push DWORD PTR [ecx+0x20c]
10025346|call DWORD PTR ds:0x10222f50
1002534c|mov eax,DWORD PTR [esi+0x4]
10025352|add eax,0x8
10025355|push eax
10025356|push esi
1002535f|mov DWORD PTR [ebp-0xc],0x40000000
10025366|mov DWORD PTR [ebp-0x8],0x40000000
1002536d|mov DWORD PTR [ebp-0x4],0x40800000
10025374|mov DWORD PTR [eax+0x10c],0x2
1002537e|lea eax,[ebp-0xc]
10025381|push eax
10025382|lea eax,[ebp-0x18]
10025385|mov DWORD PTR [ebp-0x18],0xc0000000
1002538c|push eax
1002538d|push DWORD PTR [esi+0x4]
10025390|mov DWORD PTR [ebp-0x14],0xc0000000
10025397|mov DWORD PTR [ebp-0x10],0x0
100253a3|mov eax,DWORD PTR [esi+0x4]
100253a6|movss xmm0,DWORD PTR [eax+0x10]
100253ab|addss xmm0,DWORD PTR ds:0x101a1390
100253b3|movss DWORD PTR [eax+0x10],xmm0
100253b8|mov eax,DWORD PTR [esi+0x4]
100253bb|push DWORD PTR [eax+0x20c]
100253c1|call DWORD PTR ds:0x10222fb0
100253ca|mov DWORD PTR [esi+0x80],0x100252a0
1000e2e3|mov eax,DWORD PTR [ecx+0x80]
1000e2eb|je 0x1000e303
1000e2ed|movss xmm0,DWORD PTR [ebp+0x14]
1000e2f3|movss DWORD PTR [esp],xmm0
1000e2f8|push DWORD PTR [ebp+0x10]
1000e2fb|push DWORD PTR [ebp+0xc]
1000e2fe|push DWORD PTR [ebp+0x8]
1000e301|call eax
1000e304|ret 0x10
10119feb|call DWORD PTR [eax+0xd0]
10119ff6|je 0x1011a00d
10119ff8|movq xmm0,QWORD PTR [ecx]
10119ffc|movq QWORD PTR [esi+0x618],xmm0
1011a017|call DWORD PTR ds:0x10222fb8
1011a033|push DWORD PTR [ebp+0x10]
1011a039|push DWORD PTR [ebp+0xc]
1011a03c|push DWORD PTR [eax+0x20c]
1011a042|call DWORD PTR ds:0x10222f5c"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x100252ad:0x100125e0,0x100252fb:0x10116990,0x10025308:0x10116990,0x10025357:0x10119fe0,0x1002539e:0x1011a030}
for a,d in calls.items():rel(a,d)
rel(0x100253e0,0x10025240,0xe9)
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x100253e0;branches+=1
# Complete short callback: no unexamined tail or hidden effects besides its one helper.
assert [t for a,t in sorted(ins.items())if 0x100252a0<=a<0x100252b9]==[
 'push ebp','mov ebp,esp','mov eax,DWORD PTR [ebp+0x8]','test eax,eax','je 0x100252b5','push DWORD PTR [eax+0x4]','call 0x100125e0','add esp,0x4','pop ebp','ret 0x10']
assert string(0x101ab148)=='models/props/blandat/bowling_ball.mdl'
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.0
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10222fb8:'pfnSetOrigin',0x10222f5c:'pfnSetSize',0x10222fb0:'pfnDropToFloor'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/dlls/cbase.h').read_text()
for name,value in [('FCAP_ACROSS_TRANSITION',2),('FCAP_IMPULSE_USE',8)]:assert int(re.search(r'#define\s+'+name+r'\s+(0x[0-9a-fA-F]+)',header)[1],16)==value
assert re.search(r'#define\s+SOLID_BBOX\s+2\b',(R/'external/hlsdk-portable/common/const.h').read_text())
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'bowling_ball':(396,0x100253e0),'?BowlingUse@CBowlingBall@@AAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(28,0x100252a0)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==6 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS bowling-ball:6 complete new C,11 source C/11 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,5 direct calls,1 tail,9 virtual slots,6 API slots,2 exports; static only')
