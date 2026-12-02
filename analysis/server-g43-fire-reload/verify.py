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


assert e['primary']=='10044690 10044d60'.split()
assert not e['target_executed'] and len(e['ranges'])==11 and len(e['source_c'])==8
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100446ac comiss xmm0,xmm1
100446af ja 0x10044d4c
100446bb test BYTE PTR [eax+0x22b0],0x1
100446c2 je 0x10044d4c
100446c8 cmp DWORD PTR [edi+0x128],0x0
100446cf jne 0x10044d4c
100446d5 cmp DWORD PTR [edi+0x140],0x0
100446dc jne 0x10044d4c
100446e5 cmp DWORD PTR [eax+0x1c4],0x3
100446ec jne 0x1004474a
100446ee comiss xmm1,DWORD PTR [edi+0x1b0]
100446f5 jbe 0x10044d4c
100446fb cmp BYTE PTR [edi+0x178],0x0
10044706 push 0x0
10044708 push 0x1
1004470a mov eax,DWORD PTR [eax+0x198]
10044710 je 0x10044716
10044712 push 0xb
10044716 push 0x2
10044718 call eax
1004471e call DWORD PTR [eax+0x190]
10044730 addsd xmm0,QWORD PTR ds:0x101a1e48
1004473c movss DWORD PTR [edi+0x1b0],xmm0
1004474a cmp DWORD PTR [edi+0x1e4],0x0
10044751 jg 0x1004476c
10044753 cmp DWORD PTR [edi+0x1b8],0x0
1004475a jne 0x100446ee
10044760 call DWORD PTR [eax+0x1c0]
10044771 movss xmm0,DWORD PTR ds:0x101ab670
100447a2 push 0x1
100447b2 movss xmm0,DWORD PTR ds:0x101a1f28
100447d0 movss xmm0,DWORD PTR ds:0x101ab674
100447e4 addss xmm5,xmm1
100447e8 movss xmm0,DWORD PTR ds:0x101a1eec
100447f0 addss xmm4,xmm2
100447f4 push DWORD PTR [edi+0x1f8]
100447fa addss xmm6,xmm3
100447fe addss xmm5,xmm7
10044803 addss xmm4,DWORD PTR [ebp-0x8]
10044808 addss xmm6,DWORD PTR [ebp-0x4]
10044835 movss xmm5,DWORD PTR [eax+0x178]
10044845 addss xmm5,DWORD PTR [eax+0x8]
1004484a addss xmm4,DWORD PTR [eax+0xc]
1004485b movss xmm0,DWORD PTR ds:0x101a1f14
10044879 addss xmm5,xmm3
10044885 addss xmm4,xmm1
10044889 addss xmm0,DWORD PTR [eax+0x10]
1004488e addss xmm5,DWORD PTR [ebp-0x8]
10044893 addss xmm4,xmm6
10044897 addss xmm0,xmm2
100448a5 addss xmm0,xmm7
100448ae movss xmm0,DWORD PTR [eax+0x54]
100448b3 lea eax,[ebp-0x14]
100448b6 movss DWORD PTR [esp],xmm0
100448bc lea eax,[ebp-0x20]
100448ce push DWORD PTR [eax+0x20c]
100448d4 push 0x0
100448d6 push DWORD PTR ds:0x10226490
100448dc push 0x1
100448de call DWORD PTR ds:0x10223000
100448ed call DWORD PTR ds:0x10223064
100448f4 call DWORD PTR ds:0x10223010
100448fa push 0x101ab5e4
100448ff call DWORD PTR ds:0x10223020
10044905 push 0x1
10044907 call DWORD PTR ds:0x10223008
1004490d push 0x101b0334
10044912 call DWORD PTR ds:0x10223020
10044918 push 0x0
1004491a call DWORD PTR ds:0x10223010
10044923 call DWORD PTR ds:0x10223004
1004492f cmp BYTE PTR [eax+0x21ea],0x0
10044936 jne 0x1004493e
10044938 dec DWORD PTR [edi+0x1e4]
1004493e mov esi,DWORD PTR [eax+0x2814]
10044947 add eax,0x74
1004495f call DWORD PTR [eax+0x228]
1004496a movss xmm0,DWORD PTR ds:0x101a9728
10044977 push 0x0
10044992 push 0x0
10044998 push 0x0
1004499a push DWORD PTR [edi+0x168]
100449bd mov DWORD PTR [esp+0x4],0x0
100449ca mov DWORD PTR [esp],0x0
100449e2 lea eax,[ecx+0x8]
100449e6 movzx eax,WORD PTR ds:0x10231f50
100449ee mov DWORD PTR [esp],0x0
100449f6 push DWORD PTR [ecx+0x20c]
100449fe cmp esi,0x1
10044a01 setne al
10044a05 call DWORD PTR ds:0x10223134
10044a11 add esp,0x30
10044a14 push 0x0
10044a16 push 0x101b03a4
10044a23 mov DWORD PTR [esp+0x4],0x40a00000
10044a2b mov DWORD PTR [esp],0x40a00000
10044a32 push 0x8
10044a34 push 0xfffffff8
10044a36 call DWORD PTR ds:0x102230b0
10044a42 add esp,0x4
10044a49 cvtdq2ps xmm0,xmm0
10044a4c movss DWORD PTR [esp],xmm0
10044a5c movss xmm1,DWORD PTR ds:0x101a5e1c
10044a67 test DWORD PTR [eax+0x1a8],0x4000
10044a71 je 0x10044a7d
10044a73 movss xmm0,DWORD PTR ds:0x101a1dd8
10044a7d movss xmm1,DWORD PTR ds:0x101a1ed8
10044a85 movss xmm0,DWORD PTR ds:0x101b050c
10044a93 mov DWORD PTR [esp+0xc],0x40400000
10044a9b mov DWORD PTR [esp+0x8],0x3e800000
10044aa3 movss DWORD PTR [esp+0x4],xmm0
10044aa9 movss DWORD PTR [esp],xmm1
10044ab4 mov eax,DWORD PTR [edi+0x1e4]
10044abd cmp BYTE PTR [edi+0x178],0x0
10044ac4 mov esi,DWORD PTR [edi]
10044ac6 push 0x0
10044ac8 push 0x1
10044aca je 0x10044ae6
10044acc test eax,eax
10044ace jne 0x10044ad4
10044ad0 push 0xb
10044ad4 push 0x2
10044ad6 push 0x0
10044ad8 call DWORD PTR ds:0x102230b0
10044ae1 add eax,0xd
10044ae6 test eax,eax
10044ae8 jne 0x10044aee
10044aea push 0x3
10044aee push 0x2
10044af0 push 0x0
10044af2 call DWORD PTR ds:0x102230b0
10044afb add eax,0x4
10044b01 call DWORD PTR [esi+0x198]
10044b0d push 0x5
10044b1d or DWORD PTR [eax+0x118],0x2
10044b3c addss xmm2,DWORD PTR [eax+0x74]
10044b41 addss xmm1,DWORD PTR [eax+0x78]
10044b46 addss xmm0,DWORD PTR [eax+0x7c]
10044b72 call DWORD PTR [eax+0x228]
10044b82 mov DWORD PTR [esp],0x3e31d0d4
10044b8f movss xmm0,DWORD PTR [edi+0x198]
10044b97 addss xmm0,DWORD PTR [edi+0x19c]
10044b9f movss DWORD PTR [edi+0x19c],xmm0
10044bb9 addsd xmm0,QWORD PTR ds:0x101b0510
10044bc5 movss DWORD PTR [edi+0x1a0],xmm0
10044bcd push DWORD PTR [eax+0x2288]
10044bd3 push DWORD PTR [eax+0x4]
10044bd6 cvttss2si eax,DWORD PTR ds:0x1022686c
10044bde push eax
10044be5 push 0x2
10044be7 push 0x3
10044bee mov DWORD PTR [esp+0xc],0x46000000
10044bdf mov eax,DWORD PTR [edi+0x18c]
10044bfb mov eax,DWORD PTR [edi+0x190]
10044c04 mov eax,DWORD PTR [edi+0x194]
10044c36 push 0x1
10044c53 mov ecx,DWORD PTR [edi+0x160]
10044c68 addss xmm0,DWORD PTR ds:0x101a1390
10044c77 mov DWORD PTR [esp],0x40c00000
10044c7e movss DWORD PTR [edi+0x1d8],xmm0
10044c91 push 0x1
10044c93 push ecx
10044c94 sub esp,0xc
10044c99 push esp
10044c9a call DWORD PTR [eax+0x104]
10044ca0 push 0x1
10044ca2 push 0x0
10044ca4 push 0x101b02c0
10044cb4 add esp,0x20
10044cb7 movsd xmm1,QWORD PTR ds:0x101a1e70
10044cbf mov DWORD PTR [eax+0x2298],0x1
10044cdb addsd xmm0,QWORD PTR ds:0x101a1e10
10044ce7 movss DWORD PTR [eax+0x22a0],xmm0
10044cef cmp DWORD PTR [edi+0x1e4],0x0
10044d02 addsd xmm0,xmm1
10044d0a movss DWORD PTR [edi+0x1cc],xmm0
10044d1e addsd xmm0,xmm1
10044d26 movss DWORD PTR [edi+0x1d0],xmm0
10044d2e jg 0x10044d4c
10044d3c addsd xmm0,xmm1
10044d44 movss DWORD PTR [edi+0x1cc],xmm0
10044d63 mov edx,DWORD PTR [esi+0x1dc]
10044d69 mov eax,DWORD PTR [esi+0x160]
10044d6f mov edx,DWORD PTR [eax+edx*4+0x2540]
10044d76 test edx,edx
10044d78 jle 0x10044e52
10044d8b comiss xmm0,DWORD PTR [eax]
10044d8e ja 0x10044e52
10044d9a cmp eax,0x1
10044d9d je 0x10044e52
10044da3 cmp eax,0x2
10044da6 jg 0x10044e52
10044dac cmp DWORD PTR [esi+0x140],0x0
10044db3 jne 0x10044e52
10044db9 cmp BYTE PTR [esi+0x1a4],0x0
10044dc0 jne 0x10044e52
10044dc6 cmp BYTE PTR [esi+0x178],0x0
10044dcd je 0x10044dd8
10044dcf mov BYTE PTR [esi+0x1a4],0x1
10044dd8 mov ecx,DWORD PTR [esi+0x1e4]
10044dde mov eax,0xa
10044de3 sub eax,ecx
10044de5 cmp eax,edx
10044de7 jge 0x10044ded
10044de9 test eax,eax
10044deb je 0x10044e52
10044ded push 0x0
10044def push 0x0
10044df1 push ecx
10044df2 test ecx,ecx
10044df4 mov DWORD PTR [esi+0x128],0x2
10044dfe mov DWORD PTR [esi+0x1e4],0x0
10044e0a je 0x10044e30
10044e0c mov DWORD PTR [esp],0x402eb852
10044e13 push 0x1d
10044e15 push 0xa
10044e22 push 0x0
10044e24 push 0x101b03b0
10044e30 mov DWORD PTR [esp],0x404a3d71
10044e37 push 0x1c
10044e39 push 0xa
10044e46 push 0x0
10044e48 push 0x101b03bc
1011c566 cmp DWORD PTR [ebx+0x168],0x17
1011c56d je 0x1011c59e
1011c584 jle 0x1011c597
1011c589 sub eax,DWORD PTR [ebx+0x1e4]
1011c591 jge 0x1011c59e
1011c595 jne 0x1011c59e
1011c59b ret 0x14
1011c5a9 mov esi,DWORD PTR [ebx]
1011c5ad push 0x0
1011c5af call DWORD PTR [esi+0x1d0]
1011c5c1 call DWORD PTR [esi+0x198]
1011c5c8 mov DWORD PTR [ebx+0x1f0],0x1
1011c5d2 mov eax,0x1
1011c5d9 ret 0x14
1011d91f cmp DWORD PTR [edi+0x1f0],0x0
1011d92c movss xmm0,DWORD PTR [edx+0x308]
1011d94a jb 0x1011d9b6
1011d955 test BYTE PTR [ebx+0x102318ac],0x20
1011d95e mov ebx,DWORD PTR [ebx+0x102318a4]
1011d964 cmp eax,0x17
1011d967 jne 0x1011d971
1011d969 mov DWORD PTR [edi+0x1e4],ebx
1011d96f jmp 0x1011d9ac
1011d983 sub ebx,esi
1011d985 mov eax,DWORD PTR [ecx+edx*4+0x2540]
1011d98c cmp ebx,eax
1011d98e cmovge ebx,eax
1011d991 lea eax,[ebx+esi*1]
1011d994 mov DWORD PTR [edi+0x1e4],eax
1011d99a sub DWORD PTR [ecx+edx*4+0x2540],ebx
1011d9ac mov DWORD PTR [edi+0x1f0],0x0
100dfeac mov ecx,DWORD PTR [edx+0x28]
100dfeb1 mov ecx,DWORD PTR [edx+0x2c]
100dfeb7 mov ecx,DWORD PTR [edx+0x30]
100dfebe ret 0x8
100f9114 push 0x8
100f911c cvttss2si eax,DWORD PTR [ebp+0x8]
100f9122 call DWORD PTR ds:0x10223008
100f9132 ret 0x4
100f91c5 call DWORD PTR [eax+0x20]
100f9204 movzx eax,WORD PTR ds:0x10231f44
100f9222 push 0x10
100f9231 ret 0xc
100f9251 subss xmm0,xmm1
100f9255 movss DWORD PTR [eax+0x280],xmm0
100f926e movss DWORD PTR [eax+0x284],xmm0
100f9287 movss DWORD PTR [eax+0x288],xmm0
100f9292 ret 0xc
100ea251 cmp edi,0xffffffff
100ea254 je 0x100ea2fe
100ea25d cmp DWORD PTR [eax+0x12c],edi
100ea265 cmp DWORD PTR [esi+0xfc],0x0
100ea26e mov DWORD PTR [eax+0x134],0x0
100ea278 cmp BYTE PTR [ebp+0xc],0x0
100ea27c je 0x100ea2b0
100ea282 mov DWORD PTR [eax+0x130],edi
100ea2aa fstp DWORD PTR [esi+0x504]
100ea2b3 push edi
100ea2b4 push DWORD PTR [eax+0x20c]
100ea2ba call DWORD PTR ds:0x10223070
100ea2c0 add esp,0x4
100ea2c3 push eax
100ea2ce add esp,0x8
100ea2d1 fadd DWORD PTR [eax]
100ea2d6 fstp DWORD PTR [esi+0x4f4]
100ea2dc cmp DWORD PTR [eax+0x12c],edi
100ea2e2 je 0x100ea2fe
100ea2e4 mov DWORD PTR [eax+0x12c],edi
100ea2ef mov DWORD PTR [eax+0x134],0x0
100ea301 ret 0x8
100fc6d0 push DWORD PTR ds:0x10226728
100fc6dd push 0x101de4a8
100fc6ec call DWORD PTR ds:0x1022302c
100fc6f5 add esp,0x14
100fc702 ret
100af814 push 0x101a8818
100af819 call DWORD PTR ds:0x1022302c
100af81f fstp DWORD PTR [ebp-0x4]
100af822 cvttss2si eax,DWORD PTR [ebp-0x4]
100af82a mov ds:0x10222efc,eax
100af82f cmp eax,0x1
100af832 jge 0x100af83b
100af834 mov eax,0x1
100af83b mov ecx,0x4
100af842 cmovg eax,ecx
100af84d mov ds:0x10226728,eax
100afd67 push 0x101ce0bc
100afd71 fstp DWORD PTR ds:0x1022686c
''')
for a,t in expected.items():at(a,t)
calls={0x100448c0:0x1011cf70,0x1004494b:0x10119320,0x10044a1b:0x100ea240,0x10044a51:0x100f91b0,0x10044aaf:0x10119de0,0x10044b0f:0x100f2a50,0x10044b5e:0x10119320,0x10044b8a:0x100dfea0,0x10044c5a:0x10088ca0,0x10044c86:0x100f9100,0x10044ca9:0x10116a40,0x10044e17:0x1011c560,0x10044e29:0x100ea240,0x10044e3b:0x1011c560,0x10044e4d:0x100ea240}
actual={a:int(t[5:],16)for a,t in ins.items()if t.startswith('call 0x')and any(int(q['start'],16)<=a<int(q['end_exclusive'],16)for q in e['ranges']if q['entry'][2:]in e['primary'])};assert actual==calls
for a,d in calls.items():rel(a,d)
for a,d in [(0x1011c5a4,0x10120210),(0x1011d9a7,0x100f5eb0),(0x100ea24a,0x1000e9b0),(0x100ea2c4,0x1000f390),(0x100ea2f9,0x1000e9e0),(0x100afd6c,0x100fc6c0),(0x100fc6e3,0x1001f160)]:rel(a,d)
assert raw(0x1001f050,3)==bytes.fromhex('33c0c3')
# CMP/TEST flags must survive stores/SSE math until dependent branch.
for start,end in [(0x10044cef,0x10044d2e),(0x10044df2,0x10044e0a)]:
 assert all(t.split()[0] in ['mov','movss','movsd','cvtps2pd','cvtpd2ps','addsd']for a,t in ins.items()if start<a<end)
# No local primary/secondary lock in shared click route; no hidden helper duration reads.
assert not any(re.search(r'^(mov|movss) .*\[edi\+0x1(?:cc|d0|d8)\],',t)for a,t in ins.items()if 0x100446ee<=a<0x1004474a)
assert not any(re.search(r'\[ebp\+0x(?:10|14|18)\]',t)for a,t in ins.items()if 0x1011c560<=a<0x1011c5dc)
want={0x101b00e8:{0x190:0x1011e4a0,0x198:0x1011f5d0,0x1a4:0x10044690,0x1c0:0x10044d60,0x1d0:0x1001f050},0x101a4da8:{0x104:0x1000d5a0,0x228:0x100e01e0}}
for vp,slots in want.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
for q in e['rtti']:
 col=struct.unpack('<I',raw(int(q['vptr'],16)-4,4))[0];ty=struct.unpack('<5I',raw(col,20))[3];assert string(ty+8)==q['name']
assert [q['name']for q in e['rtti']]==['.?AVCG43@@','.?AVCBasePlayer@@']
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [round(q['value'],6)for q in e['constants']]==[40,200,220,20,80,32,6,.5,8,.4,1,.5,.95,.2,.9]
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [q['value']for q in e['literals']]==['aurora/gunsmoke.aur','models/weapons/g43/v_g43.mdl','m16_shoot','weapons_new/g43/g43_fire.wav','m16_reload','m16_reloadempty','sk_cof_g43','%s%d','difficulty']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert {q['address'][2:]for q in notes['functions']}==set(e['primary'])
prior=dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]',(P/'prior-reviews.txt').read_text(encoding='utf8'),re.M|re.S))
for q in notes['functions']:
 assert all((R/f).is_file()for f in q['evidence_paths'])
 assert all(f in q['evidence_paths']for f in re.findall(r'^  Основание: (.+)$',prior['server:'+q['address']],re.M))
print(f'PASS G43 fire/reload:2 refined primary+6 full support;8 C/11 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,15 primary direct calls,7 vslots,skill damage writer,FP/ABI/event stack,discard and reserve-debit refill verified. Static only; no runtime parity claimed.')
