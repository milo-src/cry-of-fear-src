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

assert e['primary']=='10043390 100434d0 100435b0 100435c0 10043640 100445d0 10044e60 10044f40 10045090 10045220 10045320 100453b0 10045470 10045550 10045570'.split()
assert len(e['ranges'])==len(e['source_c'])==19 and e['target_executed'] is False
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1004339c jne 0x100433b1
1004339e call DWORD PTR ds:0x10222f9c
100433a6 je 0x100433ae
100433a8 lea esi,[eax+0x80]
100433b1 mov ecx,DWORD PTR [esi+0x20c]
100433b9 je 0x100433c2
100433bb mov eax,DWORD PTR [ecx+0x7c]
100433c0 jne 0x100433e9
100433c2 push 0x1fc
100433c8 call DWORD PTR ds:0x10223044
100433d6 je 0x100433e4
100433d8 mov DWORD PTR [eax],0x101b00e8
100433de mov DWORD PTR [eax+0x4],esi
100433e4 xor eax,eax
100433e6 mov DWORD PTR [eax+0x4],esi
100433eb ret
100434d5 cmp DWORD PTR [esi+0x140],0x29a
100434df mov DWORD PTR [esi+0x128],0x0
100434e9 sete al
100434ec mov DWORD PTR [esi+0x140],eax
100434f8 cmp eax,0xfffffd66
100434fd jne 0x1004353a
100434ff mov DWORD PTR [esi+0x1e4],0x0
10043511 je 0x1004358d
10043515 call DWORD PTR [eax+0x20]
1004351a je 0x1004358d
10043520 push 0x101ab5d8
10043525 push 0x1
10043527 push 0x101b0354
1004352c push 0x101b0334
1004353a test eax,eax
1004353c je 0x10043509
10043546 je 0x1004356f
1004354a call DWORD PTR [eax+0x20]
1004354f je 0x1004356f
1004355a push 0x0
1004355c push 0x101b0354
10043561 push 0x101b0334
10043578 push 0x0
1004357a push 0x101a9af4
1004357f push 0x101b0334
10043596 push 0x1
10043598 push 0x101a9af4
1004359d push 0x101b0334
100435b0 ret 0x0
100435d6 mov DWORD PTR [eax+0x18],edx
100435d9 mov DWORD PTR [eax+0x8],0x101b0394
100435e0 mov DWORD PTR [eax+0xc],0x28
100435e7 mov DWORD PTR [eax+0x10],0x0
100435ee mov DWORD PTR [eax+0x14],0xffffffff
100435f5 mov DWORD PTR [eax+0x1c],0xa
100435fc mov DWORD PTR [eax],0x4
10043602 mov DWORD PTR [eax+0x4],0x0
10043609 mov DWORD PTR [eax+0x24],0x0
10043610 mov DWORD PTR [ecx+0x168],0x1a
1004361a mov DWORD PTR [eax+0x20],0x1a
10043621 mov DWORD PTR [eax+0x28],0x5
10043628 mov eax,0x1
1004362e ret 0x4
10043649 cmp DWORD PTR [esi+0x140],0x0
10043650 je 0x100436d9
10043660 mov DWORD PTR [esi+0x78],0x0
1004366a mov DWORD PTR [esi+0x148],0x0
10043674 mov DWORD PTR [esi+0x140],0x0
1004367e mov DWORD PTR [ebp-0xc],0x43000000
1004368d mov DWORD PTR [esp],0x3f000000
100436c2 ucomiss xmm0,DWORD PTR ds:0x101a1ee0
100436ca test ah,0x44
100436cd jp 0x100436d9
100436cf mov DWORD PTR [ecx+0x260],0x0
100436d9 cmp BYTE PTR [esi+0x178],0x0
100436e0 je 0x100437a7
100436f7 push DWORD PTR ds:0x10226668
10043756 push DWORD PTR ds:0x102265cc
10043767 mov DWORD PTR [esp],0x43af0000
10043796 mov DWORD PTR [eax+0x274],0x42b40000
100437a0 mov BYTE PTR [esi+0x178],0x0
100437a7 cmp DWORD PTR [esi+0x1e4],0x0
100437b8 push 0x7
100437bc push 0x8
100437be call DWORD PTR [eax+0x198]
100437d3 cvtps2pd xmm0,xmm0
100437d7 addsd xmm0,QWORD PTR ds:0x101b0518
100437df cvtpd2ps xmm0,xmm0
100437e3 movss DWORD PTR [eax+0x308],xmm0
100445f1 mov eax,DWORD PTR [esi+0x16c]
100445fc je 0x10044607
10044607 mov eax,DWORD PTR [esi+0x170]
1004460f je 0x1004461a
10044629 mov DWORD PTR [esi+0x1f8],eax
1004464a je 0x10044662
1004464e call DWORD PTR [eax+0x20]
10044653 je 0x10044662
10044655 push 0x101b0354
10044662 push 0x101b0378
10044e74 comiss xmm0,xmm1
10044e77 ja 0x10044f39
10044e85 comiss xmm0,xmm1
10044e88 ja 0x10044f39
10044e8e cmp DWORD PTR [esi+0x128],0x0
10044e9b cmp DWORD PTR [esi+0x140],0x0
10044ea8 cmp BYTE PTR [esi+0x178],0x0
10044ebe comiss xmm0,DWORD PTR [ecx+0x21f0]
10044ec5 jae 0x10044f39
10044eca mov DWORD PTR [esp],0x3e6b851f
10044ed1 call DWORD PTR [eax+0x8]
10044ee0 mov DWORD PTR [eax+0x78],0x100e8b40
10044ee7 cmp DWORD PTR [esi+0x1e4],0x0
10044ef2 push 0x1a
10044ef6 push 0x1b
10044ef8 call DWORD PTR [eax+0x198]
10044f04 push 0x0
10044f06 push 0x101b0398
10044f19 addss xmm0,DWORD PTR ds:0x101a1390
10044f21 movss DWORD PTR [esi+0x1d8],xmm0
10044f29 movss DWORD PTR [esi+0x1d0],xmm0
10044f31 movss DWORD PTR [esi+0x1cc],xmm0
10044f45 mov edx,0x101b02e0
10044f4d sub edx,DWORD PTR [eax+0x98]
10044f56 mov DWORD PTR [eax],edx
10044f5a call DWORD PTR [eax+0x30]
10044f5d mov ecx,DWORD PTR [esi+0x170]
10044f65 je 0x10044f77
10044f77 push 0x101b02ec
10044f85 call DWORD PTR ds:0x10222f50
10044f91 mov DWORD PTR [esi+0x168],0x1a
10044f9b movss xmm0,DWORD PTR [edx+0x168]
10044fa3 comiss xmm0,DWORD PTR ds:0x101a1370
10044faa jbe 0x10044fb2
10044fac cvttss2si eax,xmm0
10044fb2 ucomiss xmm0,DWORD PTR ds:0x101a1f60
10044fbd jp 0x10044fc9
10044fbf mov DWORD PTR [esi+0x1e4],0xfffffd66
10044fc9 mov eax,0xa
10044fce mov DWORD PTR [esi+0x1f4],eax
10044fdb mov DWORD PTR [esi+0x198],0x4019999a
10044fe5 mov DWORD PTR [esi+0x158],0x1e
10044fef mov DWORD PTR [esi+0x15c],0x1f
10045005 mov ecx,0x101b030c
1004500a sub ecx,DWORD PTR [eax+0x98]
10045016 je 0x10045000
10045018 mov eax,DWORD PTR [esi+0x174]
10045022 mov DWORD PTR [esi+0x110],eax
10045028 mov DWORD PTR [edx+0x160],0x63
10045037 mov BYTE PTR [esi+0x13c],0x1
10045049 mov DWORD PTR [esi+0x10c],ecx
1004509a mov DWORD PTR [esp],0x40800000
100450a3 call DWORD PTR [eax+0x8]
100450a6 cmp DWORD PTR [esi+0x1e4],0x0
100450b3 mov DWORD PTR [esi+0x78],0x10045320
100450be push 0x24
100450c2 push 0x25
100450c4 call DWORD PTR [eax+0x198]
100450ca push 0xf
100450cc push 0xa
100450ce mov DWORD PTR [esi+0x148],0x0
100450d8 call DWORD PTR ds:0x102230b0
100450de mov DWORD PTR [esi+0x144],eax
100450ea mov DWORD PTR [esp+0x4],0x447a0000
100450f2 mov DWORD PTR [esp],0x40000000
10045102 mov DWORD PTR [esp+0x4],0x42c80000
1004510a mov DWORD PTR [esp],0x41400000
1004511a mov DWORD PTR [ebp-0xc],0x437f0000
10045134 push 0x7d
10045141 mov DWORD PTR [esp],0x40000000
1004515d mov ecx,0x101aeab4
10045167 mov DWORD PTR [eax+0x260],0x41200000
10045188 push 0x2
1004518a push 0x0
1004518c call DWORD PTR ds:0x102230b0
10045198 je 0x100451dd
1004519d je 0x100451c0
100451a2 jne 0x10045211
100451b9 push 0x101aeb0c
100451d6 push 0x101aeae4
100451f3 push 0x101aeabc
100451fe push 0x2
10045261 mov DWORD PTR [esi+0x78],0x0
10045268 mov DWORD PTR [esi+0x148],0x0
10045272 mov DWORD PTR [esi+0x140],0x0
10045295 ucomiss xmm0,DWORD PTR ds:0x101a1ee0
100452a0 jp 0x100452ac
100452a2 mov DWORD PTR [ecx+0x260],0x0
100452ac cmp DWORD PTR [esi+0x1e4],0x0
100452bd push 0x0
100452c1 push 0x1
100452c3 call DWORD PTR [eax+0x198]
100452d2 addss xmm0,DWORD PTR ds:0x101a1390
100452e0 movss DWORD PTR [eax+0x308],xmm0
100452f1 addss xmm0,DWORD PTR ds:0x101a1390
100452f9 movss DWORD PTR [esi+0x1d8],xmm0
10045301 movss DWORD PTR [esi+0x1d0],xmm0
10045309 movss DWORD PTR [esi+0x1cc],xmm0
10045323 cmp DWORD PTR [esi+0x1e4],0x0
1004532a je 0x10045377
10045332 push 0x1
10045337 mov DWORD PTR [eax+0x164],0x0
10045349 push DWORD PTR [ecx+0x4]
1004534c call DWORD PTR [eax+0x6c]
10045355 push 0x1
10045357 push ecx
10045358 sub esp,0xc
1004535d push esp
1004535e call DWORD PTR [eax+0x104]
10045364 push 0x1
10045366 push 0x0
10045368 push 0x101b02c0
10045372 add esp,0x20
10045379 call DWORD PTR [eax+0x190]
1004538f addsd xmm0,QWORD PTR ds:0x101a1e18
1004539b movss DWORD PTR [esi+0x1b0],xmm0
100453a4 jmp DWORD PTR [eax+0x17c]
100453cb ja 0x10045466
100453dc ja 0x10045466
100453ed ja 0x10045466
100453ef cmp DWORD PTR [esi+0x128],0x0
100453f8 cmp DWORD PTR [esi+0x140],0x0
10045407 test BYTE PTR [eax+0x22b0],0x40
10045410 push 0x101aec8c
10045415 call DWORD PTR ds:0x1022302c
1004541b fstp DWORD PTR [ebp-0x4]
10045426 ucomiss xmm0,DWORD PTR ds:0x101a1370
10045431 jp 0x1004543c
1004543a jne 0x10045466
10045444 sete al
10045449 mov BYTE PTR [esi+0x178],al
10045455 call DWORD PTR [eax+0x12c]
10045460 call DWORD PTR [eax+0x130]
1004547d mov DWORD PTR [esp],0x3db27eb6
100454a4 ja 0x10045546
100454b5 ja 0x10045546
100454c6 ja 0x10045546
100454c8 cmp DWORD PTR [esi+0x128],0x0
100454d1 cmp DWORD PTR [esi+0x140],0x0
100454da cmp BYTE PTR [esi+0x178],0x0
100454e1 mov ecx,DWORD PTR [esi+0x1e4]
100454f5 push 0x12
100454f9 push 0x13
10045503 push 0x9
10045507 push 0xa
10045509 call DWORD PTR [eax+0x198]
10045518 push DWORD PTR [eax+0x21c]
10045521 push DWORD PTR [eax+0x20c]
10045527 call DWORD PTR ds:0x10223070
1004552d add esp,0x4
10045530 push eax
1004553b add esp,0x8
1004553e fadd DWORD PTR [eax]
10045540 fstp DWORD PTR [esi+0x1d8]
10045550 mov eax,0x1
10045555 ret
1000f39d cmp eax,DWORD PTR [ecx+0xa4]
1000f3a3 jge 0x1000f3d4
1000f3b7 cmp eax,0x1
1000f3ba jle 0x1000f3d4
1000f3bd movd xmm0,eax
1000f3c1 cvtdq2ps xmm0,xmm0
1000f3c4 divss xmm0,DWORD PTR [edx+ecx*1+0x20]
1000f3cf fld DWORD PTR [ebp+0x8]
100dfeac mov ecx,DWORD PTR [edx+0x28]
100dfeb1 mov ecx,DWORD PTR [edx+0x2c]
100dfeb7 mov ecx,DWORD PTR [edx+0x30]
100dfebe ret 0x8
100ea251 cmp edi,0xffffffff
100ea254 je 0x100ea2fe
100ea25d cmp DWORD PTR [eax+0x12c],edi
100ea265 cmp DWORD PTR [esi+0xfc],0x0
100ea26e mov DWORD PTR [eax+0x134],0x0
100ea278 cmp BYTE PTR [ebp+0xc],0x0
100ea27c je 0x100ea2b0
100ea282 mov DWORD PTR [eax+0x130],edi
100ea291 call DWORD PTR ds:0x10223070
100ea297 add esp,0x4
100ea29a push eax
100ea2a8 fadd DWORD PTR [eax]
100ea2aa fstp DWORD PTR [esi+0x504]
100ea2ba call DWORD PTR ds:0x10223070
100ea2c0 add esp,0x4
100ea2c3 push eax
100ea2d1 fadd DWORD PTR [eax]
100ea2d6 fstp DWORD PTR [esi+0x4f4]
100ea2e4 mov DWORD PTR [eax+0x12c],edi
100ea2ef mov DWORD PTR [eax+0x134],0x0
100ea301 ret 0x8
1000d5b1 addss xmm0,DWORD PTR [ecx+0x8]
1000d5c2 addss xmm0,DWORD PTR [ecx+0xc]
1000d5d4 addss xmm0,DWORD PTR [ecx+0x10]
1000d5df ret 0x4
''')
for a,t in expected.items():at(a,t)
calls={0x100434d0:[0x1011c1a0]*4,0x10043640:[0x10119c00],0x100445d0:[0x10116990]*3+[0x10116940]*2+[0x10116990]*2+[0x10116a30,0x10116990,0x10116a30],0x10044e60:[0x100ea240],0x10045090:[0x10119de0,0x10119c00,0x100f3d90,0x100fc9f0],0x10045220:[0x10119c00],0x10045320:[0x10116a40],0x10045470:[0x100dfea0,0x1000f390],0x100ea240:[0x1000e9b0,0x1000f390,0x1000f390,0x1000e9e0]}
for q in e['ranges']:
 a=int(q['entry'],16);lst=[int(op.split()[1],16)for k,op in sorted(ins.items())if int(q['start'],16)<=k<int(q['end_exclusive'],16)and re.fullmatch(r'call 0x[0-9a-f]+',op)]
 assert lst==calls.get(a,[]),(hex(a),lst,calls.get(a,[]))
rel(0x10045052,0x1011d150,0xe9);rel(0x10045570,0x10043390,0xe9)
assert raw(0x100435b0,3)==b'\xc2\0\0'
# Verify order and count of every engine message operation in Holster.
api=[int(op.split('ds:')[1],16)for a,op in sorted(ins.items())if 0x10043640<=a<0x100437ef and op.startswith('call DWORD PTR ds:')]
assert api==[0x10223000]+[0x1022301c]*3+[0x10223008]*2+[0x10223004,0x10223000,0x1022301c,0x10223008,0x10223008,0x10223004]
for a in [0x10043708,0x10043715,0x10043722]:at(a,'mov DWORD PTR [esp],0x0')
for a,t in [(0x1004372f,'push 0x0'),(0x10043737,'push 0x1'),(0x10043774,'push 0x0'),(0x1004377c,'push 0x0')]:at(a,t)
assert [q['value']for q in e['constants']]==[0,1,-2,10,1.05,0.25]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert string(0x101b0398)=='m16_melee' and string(0x101b0394)=='g43'
assert string(0x101b02c0)=='weapons_new/g43/g43_fire.wav' and string(0x101b0378)=='weapons/g43/g43_fire.wav'
slots={0x8:0x1011f680,0x2c:0x10044f40,0x30:0x100445d0,0x12c:0x10043ad0,0x130:0x100437f0,0x13c:0x100435c0,0x144:0x100434d0,0x14c:0x10043640,0x158:0x10043dd0,0x178:0x10045090,0x17c:0x10045220,0x180:0x10045550,0x190:0x1011e4a0,0x198:0x1011f5d0,0x1a4:0x10044690,0x1a8:0x10044e60,0x1ac:0x100453b0,0x1c0:0x10044d60,0x1c4:0x10045470,0x1d4:0x100435b0}
assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}==slots
for tab in e['vtables']:
 for q in tab['slots']:assert struct.unpack('<I',raw(int(tab['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
assert [q['name']for q in e['rtti']]==['.?AVCG43@@','.?AVCBasePlayer@@']
for q in e['rtti']:
 col=struct.unpack('<I',raw(int(q['vptr'],16)-4,4))[0];tp=struct.unpack('<5I',raw(col,20))[3];assert string(tp+8)==q['name']
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];erva=struct.unpack_from('<I',blob,nt+120)[0]
ob,nf,nn,ft,ntab,ot=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erva,40))[5:];exports={}
for i in range(nn):
 nm=string(0x10000000+struct.unpack('<I',raw(0x10000000+ntab+4*i,4))[0]);oi=struct.unpack('<H',raw(0x10000000+ot+2*i,2))[0];target=0x10000000+struct.unpack('<I',raw(0x10000000+ft+4*oi,4))[0];exports[nm]=(target,ob+oi)
assert exports['?SuicideShot@CG43@@QAEXXZ']==(0x10045320,304) and exports['weapon_g43']==(0x10045570,820)
assert len(e['exports'])==2
for q in e['exports']:assert exports[q['name']]==(int(q['entry'],16),q['ordinal'])
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==15 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS G43 lifecycle:15 new primary+4 full support;19 C/19 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,22 vslots,2 exports,2 message sequences,exact calls,FP/ABI/clip and special-state transitions verified. Static only; no runtime parity claimed.')

