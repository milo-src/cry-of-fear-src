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



assert e['primary']==['100ead70'] and not e['target_executed']
assert len(e['source_c'])==7 and len(e['ranges'])==8
assert e['source_c'][0]['scope'].startswith('scoped refinement:')
assert e['bounded_primary']==['postthink-action-routing','postthink-this-binding']
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100ead8c mov edi,ecx
100ec74d mov eax,DWORD PTR [edi+0x4]
100ec750 cmp DWORD PTR [eax+0x1c4],0x2
100ec757 jle 0x100ec985
100ec75d push 0x101a9ae4
100ec769 test eax,eax
100ec76b jne 0x100ec77b
100ec76d push eax
100ec76e push eax
100ec76f push 0x101a9ae4
100ec77b mov esi,DWORD PTR [edi+0x252c]
100ec783 je 0x100ec7df
100ec7d7 je 0x100ec7df
100ec7d9 mov DWORD PTR [edi+0x253c],esi
100ec7ed je 0x100ec8f8
100ec847 je 0x100ec8f8
100ec84f lea ecx,[edi+0x2514]
100ec8ad je 0x100ec8de
100ec8af mov esi,DWORD PTR [esi+0x164]
100ec8d5 cmp edx,0x6
100ec8d8 jl 0x100ec860
100ec8e2 call DWORD PTR [eax+0x144]
100ec8ec call DWORD PTR [eax+0x150]
100ec8f2 mov DWORD PTR [edi+0x252c],esi
100ec8f8 mov eax,DWORD PTR [edi+0x252c]
100ec900 je 0x100ed61f
100ec957 jne 0x100ed61f
100ec965 ucomiss xmm0,DWORD PTR ds:0x101a1390
100ec970 jnp 0x100ed61f
100ec976 mov DWORD PTR [esi+0x168],0x3f800000
100ec980 jmp 0x100ed61f
100ec985 mov esi,DWORD PTR [edi+0x252c]
100ec98d je 0x100ec9f6
100ec9dd jne 0x100ece28
100ec9e9 comiss xmm0,DWORD PTR [eax+0x260]
100ec9f0 jb 0x100ece28
100ec9f6 test DWORD PTR [eax+0x184],0x800
100eca00 je 0x100ece28
100eca0f comiss xmm0,DWORD PTR [edi+0x4c4]
100eca16 jbe 0x100ece28
100eca3a mov esi,DWORD PTR [edi+0x252c]
100eca40 mov DWORD PTR [esp+0x8],esi
100eca46 mov eax,DWORD PTR [edi+0x252c]
100eca4c mov DWORD PTR [esp+0x8],eax
100ecaa7 jne 0x100ecaab
100ecaa9 xor esi,esi
100ecab2 mov DWORD PTR [edi+0x253c],esi
100ecabf je 0x100ecbc8
100ecb1b je 0x100ecbc8
100ecb23 lea ecx,[edi+0x2514]
100ecb7d je 0x100ecbae
100ecb7f mov esi,DWORD PTR [esi+0x164]
100ecba5 cmp edx,0x6
100ecba8 jl 0x100ecb33
100ecbb2 call DWORD PTR [eax+0x144]
100ecbbc call DWORD PTR [eax+0x150]
100ecbc2 mov DWORD PTR [edi+0x252c],esi
100ecbc8 mov eax,DWORD PTR [edi+0x252c]
100ecbd0 je 0x100ece28
100ecc27 jne 0x100ece28
100ecc32 mov DWORD PTR [esp],0x3e6e978d
100ecc39 call DWORD PTR [eax+0x8]
100ecc3c mov DWORD PTR [edi+0x78],0x100e7af0
100ecc4c addss xmm0,DWORD PTR ds:0x101a1390
100ecc57 add eax,0x74
100ecc5b movss DWORD PTR [edi+0x4c4],xmm0
100ecc74 call DWORD PTR [eax+0x228]
100ecc7f movss xmm3,DWORD PTR ds:0x101a9728
100ecc87 movss xmm1,DWORD PTR [eax+0x2c]
100ecc8c movss xmm2,DWORD PTR [eax+0x30]
100ecc91 movss xmm0,DWORD PTR [eax+0x28]
100ecc96 lea eax,[esp+0x38]
100ecc9e push eax
100ecca6 addss xmm0,DWORD PTR [esp+0x10]
100eccb0 addss xmm1,DWORD PTR [esp+0x14]
100eccb6 addss xmm2,DWORD PTR [esp+0x18]
100eccce push DWORD PTR [eax+0x20c]
100eccd4 lea eax,[esp+0x24]
100eccd8 push 0x0
100eccdb lea eax,[esp+0x1c]
100ecce5 add esp,0x8
100eccea mov DWORD PTR [esp+0x8],0x40400000
100eccf2 mov DWORD PTR [esp+0x4],0x3f800000
100eccfa mov DWORD PTR [esp],0x3f800000
100ecd09 push 0x64
100ecd0b push 0x0
100ecd10 mov DWORD PTR [esp+0x4],0x3f4ccccd
100ecd18 mov DWORD PTR [esp],0x3f800000
100ecd1f push 0x101a8b30
100ecd24 push 0x0
100ecd26 push DWORD PTR [eax+0x20c]
100ecd31 mov esi,DWORD PTR [edi+0x252c]
100ecd37 add esp,0x1c
100ecd3c je 0x100ece28
100ecd52 comiss xmm0,DWORD PTR [esp+0x48]
100ecd63 jbe 0x100ecdc6
100ecd9f jne 0x100ece28
100ecdad ucomiss xmm0,DWORD PTR ds:0x101a1eb8
100ecdb8 jnp 0x100ece28
100ecdba mov DWORD PTR [esi+0x168],0x41200000
100ecdc4 jmp 0x100ece28
100ece07 jne 0x100ece28
100ece11 ucomiss xmm0,DWORD PTR ds:0x101a9724
100ece1c jnp 0x100ece28
100ece1e mov DWORD PTR [esi+0x168],0x41300000
100ece31 jne 0x100ed0a5
100ece3a test DWORD PTR [eax+0x1a8],0x40000
100ece44 je 0x100ed0a5
100ece4a cmp BYTE PTR [edi+0x50c],0x0
100ece51 jne 0x100ed0a5
100ece57 movss xmm0,DWORD PTR ds:0x101a1f34
100ece5f comiss xmm0,DWORD PTR [edi+0x22c4]
100ece66 jbe 0x100ed0a5
100ece75 comiss xmm0,DWORD PTR [edi+0x308]
100ece7c jbe 0x100ed0a5
100ecef8 je 0x100ecf00
100ecefa mov DWORD PTR [edi+0x253c],esi
100ecf0e je 0x100ed018
100ecf67 je 0x100ed018
100ecf6f lea ecx,[edi+0x2514]
100ecfcd je 0x100ecffe
100ecfcf mov esi,DWORD PTR [esi+0x164]
100ecff5 cmp edx,0x6
100ecff8 jl 0x100ecf80
100ed002 call DWORD PTR [eax+0x144]
100ed00c call DWORD PTR [eax+0x150]
100ed012 mov DWORD PTR [edi+0x252c],esi
100ed018 mov eax,DWORD PTR [edi+0x252c]
100ed020 je 0x100ed61f
100ed077 jne 0x100ed61f
100ed085 ucomiss xmm0,DWORD PTR ds:0x101a1380
100ed090 jnp 0x100ed61f
100ed096 mov DWORD PTR [esi+0x168],0x40000000
100ed0a0 jmp 0x100ed61f
100ed0ae jne 0x100ed515
100ed0b4 cmp DWORD PTR [edi+0x253c],eax
100ed0ba jne 0x100ed515
100ed0c6 comiss xmm0,DWORD PTR [eax+0x260]
100ed0cd jb 0x100ed515
100ed0d3 test DWORD PTR [eax+0x184],0x800
100ed0dd je 0x100ed61f
100ed0ec comiss xmm0,DWORD PTR [edi+0x4c4]
100ed0f3 jbe 0x100ed61f
100ed171 mov DWORD PTR [edi+0x253c],esi
100ed185 je 0x100ed289
100ed1dd je 0x100ed289
100ed1e5 lea ecx,[edi+0x2514]
100ed23e je 0x100ed26f
100ed240 mov esi,DWORD PTR [esi+0x164]
100ed266 cmp edx,0x6
100ed269 jl 0x100ed1f5
100ed273 call DWORD PTR [eax+0x144]
100ed27d call DWORD PTR [eax+0x150]
100ed283 mov DWORD PTR [edi+0x252c],esi
100ed289 mov eax,DWORD PTR [edi+0x252c]
100ed291 je 0x100ed61f
100ed2e7 jne 0x100ed61f
100ed2f5 ucomiss xmm0,DWORD PTR ds:0x101a1380
100ed300 jnp 0x100ed61f
100ed30b mov DWORD PTR [esp],0x3e6e978d
100ed312 call DWORD PTR [eax+0x8]
100ed315 mov DWORD PTR [edi+0x78],0x100e7af0
100ed325 addss xmm0,DWORD PTR ds:0x101a1390
100ed330 add eax,0x74
100ed334 movss DWORD PTR [edi+0x4c4],xmm0
100ed34d call DWORD PTR [eax+0x228]
100ed358 movss xmm3,DWORD PTR ds:0x101a9728
100ed36f lea eax,[esp+0x38]
100ed377 push eax
100ed37f addss xmm0,DWORD PTR [esp+0x10]
100ed389 addss xmm1,DWORD PTR [esp+0x14]
100ed38f addss xmm2,DWORD PTR [esp+0x18]
100ed3a7 push DWORD PTR [eax+0x20c]
100ed3ad lea eax,[esp+0x24]
100ed3b1 push 0x0
100ed3b4 lea eax,[esp+0x1c]
100ed3c3 mov DWORD PTR [esp+0x8],0x40400000
100ed3cb mov DWORD PTR [esp+0x4],0x3f800000
100ed3d3 mov DWORD PTR [esp],0x3f800000
100ed3e2 push 0x64
100ed3e4 push 0x0
100ed3e9 mov DWORD PTR [esp+0x4],0x3f4ccccd
100ed3f1 mov DWORD PTR [esp],0x3f800000
100ed3f8 push 0x101a8b30
100ed3fd push 0x0
100ed3ff push DWORD PTR [eax+0x20c]
100ed40a mov esi,DWORD PTR [edi+0x252c]
100ed415 je 0x100ed61f
100ed42b comiss xmm0,DWORD PTR [esp+0x48]
100ed43c jbe 0x100ed4aa
100ed47c jne 0x100ed61f
100ed48a ucomiss xmm0,DWORD PTR ds:0x101a1eb8
100ed495 jnp 0x100ed61f
100ed49b mov DWORD PTR [esi+0x168],0x41200000
100ed4e7 jne 0x100ed61f
100ed4f5 ucomiss xmm0,DWORD PTR ds:0x101a9724
100ed500 jnp 0x100ed61f
100ed506 mov DWORD PTR [esi+0x168],0x41300000
100ed515 mov esi,DWORD PTR [edi+0x252c]
100ed51d je 0x100ed61f
100ed577 jne 0x100ed61f
100ed588 ucomiss xmm0,DWORD PTR ds:0x101a1eec
100ed593 jnp 0x100ed61f
100ed599 ucomiss xmm0,DWORD PTR ds:0x101a1ea0
100ed5a4 jnp 0x100ed5b7
100ed5a6 ucomiss xmm0,DWORD PTR ds:0x101a9724
100ed5b1 jnp 0x100ed61f
100ed5bb call DWORD PTR [eax+0x14c]
100ed5c1 mov esi,DWORD PTR [edi+0x253c]
100ed5c7 mov DWORD PTR [edi+0x252c],0x0
100ed5d3 je 0x100ed61f
100ed5da mov edx,DWORD PTR [eax]
100ed5e1 add edx,DWORD PTR [eax+0x98]
100ed5ef je 0x100ed61f
100ed5f5 call DWORD PTR [eax+0x144]
100ed5fb mov ecx,DWORD PTR [edi+0x253c]
100ed603 call DWORD PTR [eax+0x150]
100ed609 mov eax,DWORD PTR [edi+0x253c]
100ed60f mov DWORD PTR [edi+0x253c],0x0
100ed619 mov DWORD PTR [edi+0x252c],eax
100e2532 add ecx,0x2514
100e253e cmp DWORD PTR [edx+0x168],0x11
100e2545 jne 0x100e2553
100e2548 add ecx,0x4
100e254b cmp eax,0x6
100e254e jl 0x100e2538
100e2550 xor eax,eax
100e2553 mov eax,0x1
100e2386 lea eax,[ecx+0x2514]
100e23d7 je 0x100e23fd
100e23d9 mov esi,DWORD PTR [esi+0x164]
100e23ed cmp ebx,0x6
100e23f0 jl 0x100e2392
100e23fa ret 0x4
100e23ff mov eax,0x1
100e2408 ret 0x4
100e0201 addss xmm2,DWORD PTR [eax+0x8]
100e0206 addss xmm1,DWORD PTR [eax+0xc]
100e020b addss xmm0,DWORD PTR [eax+0x10]
100e0228 ret 0x4
1011a805 cmp DWORD PTR [ebp+0x10],0x1
1011a809 sete al
1011a80c mov DWORD PTR [ebp+0x10],eax
1011a810 jmp DWORD PTR ds:0x10222fc4
1000e1fa push 0x0
1000e1fd movss DWORD PTR [esp],xmm0
1000e202 call DWORD PTR [eax+0x4]
1000e206 ret 0x4
100f91c5 call DWORD PTR [eax+0x20]
100f9222 push 0x10
100f9231 ret 0xc
100f9251 subss xmm0,xmm1
100f9255 movss DWORD PTR [eax+0x280],xmm0
100f926e movss DWORD PTR [eax+0x284],xmm0
100f9287 movss DWORD PTR [eax+0x288],xmm0
100f9292 ret 0xc
''')
for a,t in expected.items():at(a,t)
calls={0x100ec764:0x100e2380,0x100ec776:0x100e0a80,0x100ec7e6:0x100e2380,0x100eca23:0x100e2380,0x100eca35:0x100e0a80,0x100ecab8:0x100e2380,0x100ecc63:0x10119320,0x100ecce0:0x1011a800,0x100ecd01:0x100f91b0,0x100ecd2c:0x100fc9f0,0x100ece2a:0x100e2530,0x100ece89:0x100e2380,0x100ece9b:0x100e0a80,0x100ecf07:0x100e2380,0x100ed0a7:0x100e2530,0x100ed100:0x100e2380,0x100ed112:0x100e0a80,0x100ed17e:0x100e2380,0x100ed33c:0x10119320,0x100ed3b9:0x1011a800,0x100ed3da:0x100f91b0,0x100ed405:0x100fc9f0,0x100ed5e8:0x100e2380}
body={a:t for a,t in ins.items()if 0x100ec74d<=a<0x100ed61f}
assert {a:int(t[5:],16)for a,t in body.items()if t.startswith('call 0x')}==calls
for a,d in calls.items():rel(a,d)
# All direct CFG targets within scoped primary or its one continuation.
for a,t in body.items():
 if re.match(r'j\w+ 0x',t):assert int(t.split()[1],16)in body or t.split()[1]=='0x100ed61f',(hex(a),t)
modewrites={0x100ec976:0x3f800000,0x100ecdba:0x41200000,0x100ece1e:0x41300000,0x100ed096:0x40000000,0x100ed49b:0x41200000,0x100ed506:0x41300000}
assert {a:int(t.split(',')[1],16)for a,t in body.items()if t.startswith('mov DWORD PTR [esi+0x168],')}==modewrites
# All four selectors deploy before UpdateItemInfo and active assignment, no hidden old Holster.
assert [a for a,t in body.items()if t=='call DWORD PTR [eax+0x14c]']==[0x100ed5bb]
assert [a for a,t in body.items()if t=='call DWORD PTR [eax+0x144]']==[0x100ec8e2,0x100ecbb2,0x100ed002,0x100ed273,0x100ed5f5]
# Both preview traces are ordinary line traces; no direct damage call in this range.
assert len(calls)==23
want={0x101a4da8:{4:0x10017110,8:0x1000e1f0,0x228:0x100e01e0},0x101a990c:{0x144:0x10020070,0x14c:0x100201f0,0x150:0x1001f040,0x158:0x10020200,0x1c4:0x100202e0}}
for vp,slots in want.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
for q in e['rtti']:
 col=struct.unpack('<I',raw(int(q['vptr'],16)-4,4))[0];ty=struct.unpack('<5I',raw(col,20))[3];assert string(ty+8)==q['name']
assert [q['name']for q in e['rtti']]==['.?AVCBasePlayer@@','.?AVCAction@@']
assert [q['value']for q in e['constants']]==[1,2,3,4,5,20,350,32]
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert [q['value']for q in e['literals']]==['weapon_action','weapons/mobile/punch_swing.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x100ead70'
prior=(P/'prior-reviews.txt').read_text(encoding='utf8')
assert all(x in notes[0]['details_ru']for x in re.findall(r'^  Разбор: (.+)$',prior,re.M))
assert all(x in notes[0]['evidence_paths']for x in re.findall(r'^  Основание: (.+)$',prior,re.M))
assert all((R/f).is_file()for f in notes[0]['evidence_paths'])
print(f'PASS player action routing:1 scoped refinement,6 full support;7 C/8 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,23 primary direct calls,8 vslots,4 selectors,2 punch pipelines,6 mode writes,ordered/NaN gates and return-item mutation ordering verified. PostThink remains partial; no runtime parity claimed.')
