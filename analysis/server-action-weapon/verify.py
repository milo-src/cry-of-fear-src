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


assert e['primary']=='10020010 10020070 10020180 100201f0 10020200 10020240 10020270 10020280 100202e0 100205e0 100205f0'.split()
assert not e['target_executed'] and len(e['ranges'])==13 and len(e['source_c'])==12
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1002001c jne 0x10020031
1002001e call DWORD PTR ds:0x10222f9c
10020026 je 0x1002002e
10020028 lea esi,[eax+0x80]
10020031 mov ecx,DWORD PTR [esi+0x20c]
1002003b mov eax,DWORD PTR [ecx+0x7c]
10020040 jne 0x10020069
10020042 push 0x1f8
10020047 push ecx
10020048 call DWORD PTR ds:0x10223044
10020054 test eax,eax
10020056 je 0x10020064
10020058 mov DWORD PTR [eax],0x101a990c
1002005e mov DWORD PTR [eax+0x4],esi
10020064 xor eax,eax
10020066 mov DWORD PTR [eax+0x4],esi
10020076 movss xmm0,DWORD PTR [eax+0x168]
1002007e ucomiss xmm0,DWORD PTR ds:0x101a1ea0
10020085 lahf
10020086 test ah,0x44
10020089 jp 0x100200bc
1002008b cmp DWORD PTR ds:0x10222f10,0x0
10020092 push 0x0
10020094 push 0x0
10020096 push 0x101a9b48
1002009b push 0x3
1002009d push 0x101a9af4
100200a2 je 0x100200b0
100200a4 push 0x101a9b04
100200b0 push 0x101a9b28
100200bc cmp DWORD PTR ds:0x10222f10,0x0
100200c3 mov ecx,0x101a9b04
100200cf mov ecx,0x101a9b28
100200d4 sub ecx,DWORD PTR [eax+0x98]
100200e3 mov DWORD PTR [eax+0xbc],ecx
100200e9 mov ecx,0x101a9af4
100200f3 sub ecx,DWORD PTR [eax+0x98]
10020102 mov DWORD PTR [eax+0xc0],ecx
10020108 cmp DWORD PTR ds:0x10222f10,0x0
10020114 push 0x101a9b04
1002011b push 0x101a9b28
10020120 push DWORD PTR [eax+0x20c]
10020126 call DWORD PTR ds:0x10222f50
10020138 push DWORD PTR [eax+0x20c]
1002013e push 0x0
10020140 push DWORD PTR ds:0x10226664
10020146 push 0x8
10020148 call DWORD PTR ds:0x10223000
10020151 call DWORD PTR ds:0x10223004
1002015e push DWORD PTR [eax+0x114]
10020164 push 0x0
10020166 push 0x0
10020168 call DWORD PTR [edx+0x198]
1002016e mov eax,0x1
10020196 mov DWORD PTR [eax+0x18],ecx
10020199 mov DWORD PTR [eax+0x8],0x0
100201a0 mov DWORD PTR [eax+0xc],0xffffffff
100201a7 mov DWORD PTR [eax+0x10],0x0
100201ae mov DWORD PTR [eax+0x14],0xffffffff
100201b5 mov DWORD PTR [eax+0x1c],0xffffffff
100201bc mov DWORD PTR [eax],0x0
100201c2 mov DWORD PTR [eax+0x4],0x0
100201c9 mov DWORD PTR [eax+0x20],0x11
100201d0 mov DWORD PTR [eax+0x28],0x1
100201d7 mov DWORD PTR [eax+0x24],0x40
100201de mov eax,0x1
100201e4 ret 0x4
100201f0 ret 0x0
10020209 comiss xmm0,DWORD PTR [ecx+0x1cc]
10020210 jbe 0x10020234
10020215 movss xmm0,DWORD PTR [edx+0x168]
1002021d ucomiss xmm0,DWORD PTR ds:0x101a1eec
10020224 lahf
10020225 test ah,0x44
10020228 jp 0x10020234
1002022a mov DWORD PTR [edx+0x168],0x0
10020240 cmp DWORD PTR ds:0x10222f10,0x0
10020247 mov ecx,0x101a9b28
1002024c mov eax,0x101a9b04
10020251 cmove eax,ecx
10020254 push eax
1002025a push 0x101a9af4
10020264 add esp,0x8
10020270 mov eax,0x1
10020275 ret
10020285 mov edx,0x101a9ae4
1002028d sub edx,DWORD PTR [eax+0x98]
10020296 mov DWORD PTR [eax],edx
1002029a call DWORD PTR [eax+0x30]
100202a0 mov DWORD PTR [esi+0x168],0x11
100202aa push 0x101a9af4
100202af push DWORD PTR [eax+0x20c]
100202b5 call DWORD PTR ds:0x10222f50
100202be mov DWORD PTR [esi+0x1e4],0xffffffff
100202cf mov eax,DWORD PTR [esi+0x4]
100202d3 mov DWORD PTR [eax+0x1b4],0x3f800000
100202f1 movss xmm0,DWORD PTR [edi+0x1d8]
100202f9 fstp DWORD PTR [esp+0xc]
100202fd comiss xmm0,DWORD PTR [esp+0xc]
10020302 ja 0x1002059f
10020308 mov esi,DWORD PTR ds:0x10223188
1002030e movss xmm0,DWORD PTR [edi+0x1cc]
1002031a comiss xmm0,xmm1
1002031d ja 0x1002059f
10020323 movss xmm0,DWORD PTR [edi+0x1d0]
1002032b comiss xmm0,xmm1
1002032e ja 0x1002059f
1002033a mov ebx,DWORD PTR [eax+0x4]
1002033d movss xmm1,DWORD PTR [ebx+0x24]
10020342 movss xmm0,DWORD PTR [ebx+0x20]
10020347 mulss xmm0,xmm0
1002034b mulss xmm1,xmm1
1002034f addss xmm0,xmm1
10020356 cvtps2pd xmm0,xmm0
10020359 ucomisd xmm1,xmm0
1002035d ja 0x10020365
1002035f sqrtsd xmm0,xmm0
1002036d cvtsd2ss xmm0,xmm0
10020371 cvttss2si eax,DWORD PTR [eax+0x168]
10020379 dec eax
1002037a cmp eax,0xc
1002037d ja 0x1002059f
10020383 jmp DWORD PTR [eax*4+0x100205a8]
1002038a comiss xmm0,DWORD PTR ds:0x101a1ee0
10020391 jbe 0x10020406
10020393 test DWORD PTR [ebx+0x1a8],0x200
1002039d jne 0x10020406
100203a3 push 0x0
100203a5 push 0x1
100203a7 push 0x1
100203a9 call DWORD PTR [eax+0x198]
100203af mov eax,DWORD PTR [edi+0x160]
100203b5 mov eax,DWORD PTR [eax+0x4]
100203b8 test DWORD PTR [eax+0x1a8],0x40000
100203ce je 0x100203eb
100203d0 addsd xmm0,QWORD PTR ds:0x101a1e68
100203dc movss DWORD PTR [edi+0x1d8],xmm0
100203eb addsd xmm0,QWORD PTR ds:0x101a1e90
100203f7 movss DWORD PTR [edi+0x1d8],xmm0
10020406 movss xmm0,DWORD PTR [esi]
1002040d addsd xmm0,QWORD PTR ds:0x101a1df8
10020419 movss DWORD PTR [edi+0x1d8],xmm0
10020428 comiss xmm0,DWORD PTR ds:0x101a1ee0
1002042f jbe 0x10020406
10020431 test DWORD PTR [ebx+0x1a8],0x40000
1002043b je 0x10020406
10020441 push 0x0
10020443 push 0x1
10020445 push 0x2
10020447 call DWORD PTR [eax+0x198]
10020459 addsd xmm0,QWORD PTR ds:0x101a9b58
10020465 movss DWORD PTR [edi+0x1d8],xmm0
10020474 mov eax,DWORD PTR [edi+0x160]
1002047a cmp BYTE PTR [eax+0x50c],0x0
10020481 jne 0x100204ad
10020483 movss xmm0,DWORD PTR [ebx+0x164]
1002048b comiss xmm0,DWORD PTR ds:0x101a1370
10020492 jbe 0x10020406
10020498 movss xmm0,DWORD PTR [eax+0x22c4]
100204a0 comiss xmm0,DWORD PTR ds:0x101a1f34
100204a7 jb 0x10020406
100204ad test DWORD PTR [ebx+0x1a8],0x200
100204b7 jne 0x10020406
100204c1 push 0x0
100204c3 push 0x1
100204c5 push 0x4
100204c7 call DWORD PTR [eax+0x198]
100204d9 addsd xmm0,QWORD PTR ds:0x101a9b58
100204e5 movss DWORD PTR [edi+0x1d8],xmm0
100204f4 push 0x0
100204f6 push 0x1
100204f8 push 0x6
100204fa jmp 0x1002055b
10020500 push 0x0
10020502 push 0x1
10020504 push 0x8
10020506 call DWORD PTR [eax+0x198]
10020511 mov eax,DWORD PTR [eax]
10020513 mov DWORD PTR [edi+0x1d8],eax
10020522 mov eax,DWORD PTR [edi+0x4]
10020528 addsd xmm0,QWORD PTR ds:0x101a9b50
10020534 movss DWORD PTR [edi+0x1cc],xmm0
1002053c mov DWORD PTR [eax+0x168],0x41a00000
1002054d push 0x0
1002054f push 0x1
10020551 push 0x7
10020553 jmp 0x1002055b
10020555 push 0x0
10020557 push 0x1
10020559 push 0x9
1002055f call DWORD PTR [eax+0x198]
1002056a mov eax,DWORD PTR [eax]
1002056c mov DWORD PTR [edi+0x1d8],eax
10020575 mov DWORD PTR [eax+0x168],0x41a00000
1002058b addsd xmm0,QWORD PTR ds:0x101a9b50
10020597 movss DWORD PTR [edi+0x1cc],xmm0
100205e0 mov eax,0x1
100205e5 ret
1011ab25 fld DWORD PTR [eax]
1011da78 call DWORD PTR [eax+0x1cc]
1011da7e test eax,eax
1011da80 je 0x1011da95
1011da82 cmp DWORD PTR [edi+0x168],0x11
1011da89 jne 0x1011da95
1011da8f call DWORD PTR [eax+0x1c4]
''')
for a,t in expected.items():at(a,t)
calls={0x100200a9:0x1011c1a0,0x100200b5:0x1011c1a0,0x10020255:0x10116990,0x1002025f:0x10116990,0x100202ca:0x1011d150,0x100202ec:0x1011ab20,0x10020365:0x1016be90}
assert {a:int(t[5:],16)for a,t in ins.items()if t.startswith('call 0x')}==calls
for a,d in calls.items():rel(a,d)
rel(0x10020234,0x1011d560,0xe9);rel(0x100205f0,0x10020010,0xe9)
assert raw(0x100201f0,3)==b'\xc2\0\0'
assert raw(0x10020270,6)==raw(0x100205e0,6)==bytes.fromhex('b801000000c3')
assert [q['value']for q in e['constants']]==[3,20,10,0,350,.8,1.6,.1,.666,.66]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [q['value']for q in e['literals']]==['weapon_action','models/null.mdl','models/weapons/v_actions_doctor.mdl','models/weapons/v_actions.mdl','crowbar']
tab=[0x1002038a,0x10020428,0x10020474]+[0x1002059f]*6+[0x100204f4,0x100204fc,0x1002054d,0x10020555]
assert list(struct.unpack('<13I',raw(0x100205a8,52)))==tab==[int(x,16)for x in e['jump_table']['targets']]
slots={0x2c:0x10020280,0x30:0x10020240,0x13c:0x10020180,0x144:0x10020070,0x14c:0x100201f0,0x158:0x10020200,0x180:0x100205e0,0x198:0x1011f5d0,0x1c4:0x100202e0,0x1cc:0x10020270}
assert len(e['vtables'][0]['slots'])==118
for q in e['vtables'][0]['slots']:assert struct.unpack('<I',raw(0x101a990c+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,target in slots.items():assert struct.unpack('<I',raw(0x101a990c+off,4))[0]==target
assert [q['name']for q in e['rtti']]==['.?AVCAction@@']
q=e['rtti'][0];col=struct.unpack('<I',raw(0x101a9908,4))[0];tp=struct.unpack('<5I',raw(col,20))[3];assert string(tp+8)==q['name']
# The manual deployment emits only the empty message and does not call DefaultDeploy.
api=[int(t.split('ds:')[1],16)for a,t in sorted(ins.items())if 0x100200bc<=a<0x10020175 and t.startswith('call DWORD PTR ds:')]
assert api==[0x10222f50,0x10223000,0x10223004]
assert not any(t.startswith('call 0x')for a,t in ins.items()if 0x100200bc<=a<0x10020175)
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];erva=struct.unpack_from('<I',blob,nt+120)[0]
ob,nf,nn,ft,ntab,ot=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erva,40))[5:];exports={}
for i in range(nn):
 nm=string(0x10000000+struct.unpack('<I',raw(0x10000000+ntab+4*i,4))[0]);oi=struct.unpack('<H',raw(0x10000000+ot+2*i,2))[0];target=0x10000000+struct.unpack('<I',raw(0x10000000+ft+4*oi,4))[0];exports[nm]=(target,ob+oi)
assert exports['weapon_action']==(0x100205f0,809)
assert e['exports']==[dict(name='weapon_action',entry='0x100205f0',ordinal=809)]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==11 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS CAction:11 new primary+1 full support;12 C/13 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,118 vslots,13-way jump table,1 export,empty WpnDeploy,FP mode dispatch and timer ordering verified. Static only; no runtime parity claimed.')
