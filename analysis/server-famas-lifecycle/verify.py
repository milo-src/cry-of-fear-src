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

assert e['primary']=='1003aba0 1003bb40 1003c370 1003c460 1003c580 1003c700 1003c7f0 1003c880 1003c940 1003c9e0 1003c9f0'.split()
assert not e['target_executed'] and len(e['ranges'])==17 and len(e['source_c'])==16
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1003aba4 mov esi,DWORD PTR [ebp+0x8]
1003abaa test esi,esi
1003abae call DWORD PTR ds:0x10222f9c
1003abb6 je 0x1003abbe
1003abb8 lea esi,[eax+0x80]
1003abc1 mov ecx,DWORD PTR [esi+0x20c]
1003abc9 je 0x1003abd2
1003abcb mov eax,DWORD PTR [ecx+0x7c]
1003abd0 jne 0x1003abf9
1003abd2 push 0x1fc
1003abd8 call DWORD PTR ds:0x10223044
1003abe6 je 0x1003abf4
1003abe8 mov DWORD PTR [eax],0x101ae8dc
1003abee mov DWORD PTR [eax+0x4],esi
1003abf4 xor eax,eax
1003abf6 mov DWORD PTR [eax+0x4],esi
1003abfb ret
1003bb61 mov eax,DWORD PTR [esi+0x16c]
1003bb6c je 0x1003bb77
1003bb77 mov eax,DWORD PTR [esi+0x170]
1003bb7f je 0x1003bb8a
1003bbad mov DWORD PTR [esi+0x1f8],eax
1003c384 comiss xmm0,xmm1
1003c387 ja 0x1003c41e
1003c395 comiss xmm0,xmm1
1003c398 ja 0x1003c41e
1003c39e cmp DWORD PTR [esi+0x128],0x0
1003c3a7 cmp DWORD PTR [esi+0x140],0x0
1003c3b0 cmp BYTE PTR [esi+0x178],0x0
1003c3c2 comiss xmm0,DWORD PTR [ecx+0x21f0]
1003c3c9 jae 0x1003c41e
1003c3ce mov DWORD PTR [esp],0x3e6b851f
1003c3d5 call DWORD PTR [eax+0x8]
1003c3e4 push 0xb
1003c3e6 mov DWORD PTR [eax+0x78],0x100e8b40
1003c3ef call DWORD PTR [eax+0x198]
1003c3fe addss xmm0,DWORD PTR ds:0x101a1390
1003c406 movss DWORD PTR [esi+0x1d8],xmm0
1003c40e movss DWORD PTR [esi+0x1d0],xmm0
1003c416 movss DWORD PTR [esi+0x1cc],xmm0
1003c476 mov DWORD PTR [eax],edx
1003c47a call DWORD PTR [eax+0x30]
1003c47d mov ecx,DWORD PTR [esi+0x170]
1003c4a5 call DWORD PTR ds:0x10222f50
1003c4b1 mov DWORD PTR [esi+0x168],0x17
1003c4bb mov DWORD PTR [esi+0x158],0x9
1003c4c5 mov DWORD PTR [esi+0x15c],0x9
1003c4cf mov DWORD PTR [esi+0x198],0x3e19999a
1003c4d9 movss xmm0,DWORD PTR [edx+0x168]
1003c4e8 jbe 0x1003c4f0
1003c4ea cvttss2si eax,xmm0
1003c4f0 ucomiss xmm0,DWORD PTR ds:0x101a1f60
1003c4f8 test ah,0x44
1003c4fb jp 0x1003c507
1003c4fd mov DWORD PTR [esi+0x1e4],0xfffffd66
1003c507 mov eax,0x1e
1003c50c mov DWORD PTR [esi+0x1f4],eax
1003c530 mov DWORD PTR [esi+0x110],ecx
1003c536 je 0x1003c520
1003c542 mov DWORD PTR [esi+0x110],eax
1003c548 mov DWORD PTR [edx+0x160],0x63
1003c557 mov BYTE PTR [esi+0x13c],0x1
1003c569 mov DWORD PTR [esi+0x10c],ecx
1003c58a mov DWORD PTR [esp],0x40800000
1003c593 call DWORD PTR [eax+0x8]
1003c59e push 0x13
1003c5a0 mov DWORD PTR [esi+0x78],0x1003c7f0
1003c5a7 call DWORD PTR [eax+0x198]
1003c5ad push 0xf
1003c5af push 0xa
1003c5b1 mov DWORD PTR [esi+0x148],0x0
1003c5c1 mov DWORD PTR [esi+0x144],eax
1003c5cd mov DWORD PTR [esp+0x4],0x447a0000
1003c5d5 mov DWORD PTR [esp],0x40000000
1003c5e5 mov DWORD PTR [esp+0x4],0x42c80000
1003c5ed mov DWORD PTR [esp],0x41400000
1003c5fd mov DWORD PTR [ebp-0xc],0x437f0000
1003c617 push 0x7d
1003c61c mov DWORD PTR [esp+0x4],0x0
1003c624 mov DWORD PTR [esp],0x40000000
1003c64a mov DWORD PTR [eax+0x260],0x41200000
1003c66b push 0x2
1003c66d push 0x0
1003c685 jne 0x1003c6f4
1003c689 push eax
1003c68d mov DWORD PTR [esp+0x4],0x3f4ccccd
1003c695 mov DWORD PTR [esp],0x3f800000
1003c6e1 push 0x2
1003c6f1 add esp,0x1c
1003c709 push 0xff
1003c711 mov DWORD PTR [ebp-0xc],0x43000000
1003c71a mov DWORD PTR [ebp-0x8],0x43000000
1003c724 mov DWORD PTR [ebp-0x4],0x43000000
1003c733 mov DWORD PTR [esp],0x3f000000
1003c741 mov DWORD PTR [esi+0x78],0x0
1003c748 mov DWORD PTR [esi+0x148],0x0
1003c752 mov DWORD PTR [esi+0x140],0x0
1003c775 ucomiss xmm0,DWORD PTR ds:0x101a1ee0
1003c77d test ah,0x44
1003c780 jp 0x1003c78c
1003c782 mov DWORD PTR [ecx+0x260],0x0
1003c794 push 0x1
1003c7ad mov eax,DWORD PTR [esi+0x160]
1003c7b3 movss DWORD PTR [eax+0x308],xmm0
1003c7bb mov eax,ds:0x10223188
1003c7cc movss DWORD PTR [esi+0x1d8],xmm0
1003c7d4 movss DWORD PTR [esi+0x1d0],xmm0
1003c7dc movss DWORD PTR [esi+0x1cc],xmm0
1003c7f3 cmp DWORD PTR [esi+0x1e4],0x0
1003c7fa je 0x1003c847
1003c802 push 0x1
1003c807 mov DWORD PTR [eax+0x164],0x0
1003c819 push DWORD PTR [ecx+0x4]
1003c81c call DWORD PTR [eax+0x6c]
1003c825 push 0x1
1003c827 push ecx
1003c828 sub esp,0xc
1003c82d push esp
1003c82e call DWORD PTR [eax+0x104]
1003c834 push 0x1
1003c836 push 0x0
1003c838 push 0x101aeb34
1003c842 add esp,0x20
1003c849 call DWORD PTR [eax+0x190]
1003c85c cvtps2pd xmm0,xmm0
1003c85f addsd xmm0,QWORD PTR ds:0x101a1e18
1003c867 cvtpd2ps xmm0,xmm0
1003c86b movss DWORD PTR [esi+0x1b0],xmm0
1003c874 jmp DWORD PTR [eax+0x17c]
1003c89b ja 0x1003c936
1003c8ac ja 0x1003c936
1003c8bd ja 0x1003c936
1003c8bf cmp DWORD PTR [esi+0x128],0x0
1003c8c8 cmp DWORD PTR [esi+0x140],0x0
1003c8d7 test BYTE PTR [eax+0x22b0],0x40
1003c8e5 call DWORD PTR ds:0x1022302c
1003c8eb fstp DWORD PTR [ebp-0x4]
1003c8f6 ucomiss xmm0,DWORD PTR ds:0x101a1370
1003c901 jp 0x1003c90c
1003c903 cmp BYTE PTR [esi+0x178],0x0
1003c90a jne 0x1003c936
1003c914 sete al
1003c919 mov BYTE PTR [esi+0x178],al
1003c923 jne 0x1003c930
1003c925 call DWORD PTR [eax+0x12c]
1003c930 call DWORD PTR [eax+0x130]
1003c94d mov DWORD PTR [esp],0x3db27eb6
1003c970 ja 0x1003c9cf
1003c972 cmp DWORD PTR [esi+0x128],0x0
1003c97b cmp BYTE PTR [esi+0x178],0x0
1003c98c push 0x10
1003c990 push 0x0
1003c992 call DWORD PTR [eax+0x198]
1003c9a1 push DWORD PTR [eax+0x21c]
1003c9aa push DWORD PTR [eax+0x20c]
1003c9b0 call DWORD PTR ds:0x10223070
1003c9b6 add esp,0x4
1003c9b9 push eax
1003c9c4 add esp,0x8
1003c9c7 fadd DWORD PTR [eax]
1003c9c9 fstp DWORD PTR [esi+0x1d8]
1003c9e0 mov eax,0x1
1003c9e5 ret
100e241f call DWORD PTR [eax+0x180]
100e2425 mov esi,DWORD PTR [esi+eax*4+0x2514]
1000e1fa push 0x0
1000e202 call DWORD PTR [eax+0x4]
1000e206 ret 0x4
1001711b cmp DWORD PTR [esi+0x14],0x0
10017121 cmp DWORD PTR [esi+0x1c],0x0
1001712a test BYTE PTR [eax+0x1a8],0x20
10017133 cmp DWORD PTR [eax+0x108],0x7
1001714c addss xmm0,xmm1
10017150 movss DWORD PTR [eax+0x104],xmm0
10017163 movss DWORD PTR [esi+0x58],xmm0
10017168 movss DWORD PTR [esi+0x5c],xmm0
1001716f ret 0x8
10017192 movss DWORD PTR [esi+0x58],xmm0
1001719c push DWORD PTR [ebp+0xc]
100171aa ret 0x8
1011f68b fadd DWORD PTR [ebp+0x8]
1011f691 fstp DWORD PTR [ebp+0x8]
1011f699 movss DWORD PTR [esi+0x58],xmm0
1011f69e movss DWORD PTR [eax+0x104],xmm0
1011f6a8 ret 0x4
100dfeac mov ecx,DWORD PTR [edx+0x28]
100dfeb1 mov ecx,DWORD PTR [edx+0x2c]
100dfeb7 mov ecx,DWORD PTR [edx+0x30]
100dfebe ret 0x8
1000f396 test ecx,ecx
1000f39d cmp eax,DWORD PTR [ecx+0xa4]
1000f3a3 jge 0x1000f3d4
1000f3ab imul eax,eax,0xb0
1000f3b3 mov eax,DWORD PTR [edx+ecx*1+0x38]
1000f3ba jle 0x1000f3d4
1000f3bc dec eax
1000f3c1 cvtdq2ps xmm0,xmm0
1000f3c4 divss xmm0,DWORD PTR [edx+ecx*1+0x20]
1000f3cf fld DWORD PTR [ebp+0x8]
1000f3d4 fldz
''')
for a,t in expected.items():at(a,t)
calls={0x1003bb48:0x10116990,0x1003bb52:0x10116990,0x1003bb5c:0x10116990,0x1003bb6f:0x10116940,0x1003bb82:0x10116940,0x1003bb8f:0x10116a30,0x1003bb99:0x10116a30,0x1003bba3:0x10116990,0x1003bbb3:0x10116990,0x1003bbbd:0x10116a30,0x1003c5f5:0x10119de0,0x1003c632:0x10119c00,0x1003c666:0x100f3d90,0x1003c6ec:0x100fc9f0,0x1003c75c:0x10119c00,0x1003c83d:0x10116a40,0x1003c95b:0x100dfea0,0x1003c9ba:0x1000f390}
actual={a:int(t[5:],16) for a,t in ins.items() if t.startswith('call 0x') and any(int(q['start'],16)<=a<int(q['end_exclusive'],16) for q in e['ranges'] if q['entry'][2:] in e['primary'])}
assert actual==calls
for a,d in calls.items():rel(a,d)
rel(0x1003c572,0x1011d150,0xe9);rel(0x1003c9f0,0x1003aba0,0xe9)
want={0x101ae8dc:{8:0x1011f680,0x2c:0x1003c460,0x30:0x1003bb40,0x12c:0x1003b130,0x130:0x1003ae60,0x178:0x1003c580,0x17c:0x1003c700,0x180:0x1003c9e0,0x190:0x1011e4a0,0x198:0x1011f5d0,0x1a8:0x1003c370,0x1ac:0x1003c880,0x1c4:0x1003c940},0x101a4da8:{4:0x10017110,8:0x1000e1f0,0x6c:0x100e59f0,0x104:0x1000d5a0}}
for vp,slots in want.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
assert [x['name']for x in e['rtti']]==['.?AVCFAMAS@@','.?AVCBasePlayer@@']
for q in e['rtti']:
 col=struct.unpack('<I',raw(int(q['vptr'],16)-4,4))[0];ty=struct.unpack('<5I',raw(col,20))[3];assert string(ty+8)==q['name']
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['constants']]==[1.0,0.0,-2.0,10.0,0.25]
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert string(0x101aeb34)=='weapons_new/famas/famas_shoot.wav'
assert string(0x101aebd8)=='weapons/famas/famas_shoot.wav'
for q in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert (ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert string(nm)==q['name']
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];erva=struct.unpack_from('<I',blob,nt+120)[0]
ob,nf,nn,ft,ntab,ot=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erva,40))[5:];exports={}
for i in range(nn):
 nm=string(0x10000000+struct.unpack('<I',raw(0x10000000+ntab+4*i,4))[0]);oi=struct.unpack('<H',raw(0x10000000+ot+2*i,2))[0];target=0x10000000+struct.unpack('<I',raw(0x10000000+ft+4*oi,4))[0];exports[nm]=(target,ob+oi)
assert exports['weapon_famas']==(0x1003c9f0,817) and exports['?SuicideShot@CFAMAS@@QAEXXZ']==(0x1003c7f0,303)
assert len(e['exports'])==2
for q in e['exports']:assert exports[q['name']]==(int(q['entry'],16),q['ordinal'])
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert {q['address'][2:]for q in notes['functions']}==set(e['primary'])
assert all((R/f).is_file()for q in notes['functions']for f in q['evidence_paths'])
print(f'PASS FAMAS lifecycle:11 primary+5 full support;16 C/17 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,18 primary calls,2 tail jumps,2 exports,RTTI/vslots/native descriptors,FP/ABI and callback ordering verified. Static only; no runtime parity claimed.')

