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

assert e['primary']=='1003bbd0 1003c2c0'.split()
assert not e['target_executed'] and len(e['ranges'])==7 and len(e['source_c'])==6
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1003bbec comiss xmm0,xmm1
1003bbef ja 0x1003c2b4
1003bbf5 cmp DWORD PTR [edi+0x128],0x0
1003bc02 cmp DWORD PTR [edi+0x140],0x0
1003bc18 cmp DWORD PTR [eax+0x1c4],0x3
1003bc28 jbe 0x1003c2b4
1003bc32 call DWORD PTR [eax+0x190]
1003bc44 addsd xmm0,QWORD PTR ds:0x101a1e18
1003bc50 movss DWORD PTR [edi+0x1b0],xmm0
1003bc5e cmp DWORD PTR [edi+0x1e4],0x0
1003bc65 jg 0x1003bd22
1003bc6b cmp DWORD PTR [edi+0x1b8],0x0
1003bc78 call DWORD PTR [eax+0x1c0]
1003bc8b jbe 0x1003c2b4
1003bc95 call DWORD PTR [eax+0x190]
1003bc9b cmp BYTE PTR [edi+0x178],0x0
1003bca9 movsd xmm1,QWORD PTR ds:0x101a1e48
1003bcc4 movss DWORD PTR [edi+0x1b0],xmm0
1003bce0 movss DWORD PTR [edi+0x1cc],xmm0
1003bd04 movss DWORD PTR [edi+0x1d0],xmm0
1003bd0c je 0x1003bd18
1003bd0e push 0x15
1003bd18 push 0x14
1003bd58 push 0x1
1003bdaa push DWORD PTR [edi+0x1f8]
1003be64 movss xmm0,DWORD PTR [eax+0x54]
1003be6c movss DWORD PTR [esp],xmm0
1003be8c push DWORD PTR ds:0x10226490
1003be92 push 0x1
1003be94 call DWORD PTR ds:0x10223000
1003bea3 call DWORD PTR ds:0x10223064
1003beaa call DWORD PTR ds:0x10223010
1003beb0 push 0x101ab5e4
1003beb5 call DWORD PTR ds:0x10223020
1003bebb push 0x1
1003bebd call DWORD PTR ds:0x10223008
1003bec3 push 0x101aebb4
1003bec8 call DWORD PTR ds:0x10223020
1003bece push 0x0
1003bed0 call DWORD PTR ds:0x10223010
1003bed9 call DWORD PTR ds:0x10223004
1003bee5 cmp BYTE PTR [eax+0x21ea],0x0
1003beee dec DWORD PTR [edi+0x1e4]
1003bef4 mov esi,DWORD PTR [eax+0x2814]
1003befd add eax,0x74
1003bf15 call DWORD PTR [eax+0x228]
1003bf20 movss xmm0,DWORD PTR ds:0x101a9728
1003bf50 push DWORD PTR [edi+0x168]
1003bf73 mov DWORD PTR [esp+0x4],0x0
1003bf80 mov DWORD PTR [esp],0x0
1003bf98 lea eax,[ecx+0x8]
1003bf9c movzx eax,WORD PTR ds:0x10231f50
1003bfa4 mov DWORD PTR [esp],0x0
1003bfac push DWORD PTR [ecx+0x20c]
1003bfb4 cmp esi,0x1
1003bfb7 setne al
1003bfbb call DWORD PTR ds:0x10223134
1003bfc4 mov DWORD PTR [esp+0x4],0x3f800000
1003bfcc mov DWORD PTR [esp],0x3f800000
1003bfd3 push 0x2
1003bfd5 push 0xfffffffe
1003bfd7 call DWORD PTR ds:0x102230b0
1003bfea cvtdq2ps xmm0,xmm0
1003c008 test DWORD PTR [eax+0x1a8],0x4000
1003c03f mov DWORD PTR [esp+0xc],0x40000000
1003c047 movss DWORD PTR [esp+0x8],xmm1
1003c04d movss DWORD PTR [esp+0x4],xmm0
1003c053 movss DWORD PTR [esp],xmm2
1003c063 cmp BYTE PTR [edi+0x178],0x0
1003c078 push 0x11
1003c07c push 0x4
1003c086 push 0x5
1003c096 or DWORD PTR [eax+0x118],0x2
1003c0b5 addss xmm2,DWORD PTR [eax+0x74]
1003c0ba addss xmm1,DWORD PTR [eax+0x78]
1003c0bf addss xmm0,DWORD PTR [eax+0x7c]
1003c0eb call DWORD PTR [eax+0x228]
1003c0fb mov DWORD PTR [esp],0x3e31d0d4
1003c108 movss xmm0,DWORD PTR [edi+0x198]
1003c110 addss xmm0,DWORD PTR [edi+0x19c]
1003c118 movss DWORD PTR [edi+0x19c],xmm0
1003c132 addsd xmm0,QWORD PTR ds:0x101a1e18
1003c13e movss DWORD PTR [edi+0x1a0],xmm0
1003c146 push DWORD PTR [eax+0x2288]
1003c14c push DWORD PTR [eax+0x4]
1003c14f mov eax,DWORD PTR [edi+0x18c]
1003c155 push 0xf
1003c157 push 0x2
1003c159 push 0x3
1003c160 mov DWORD PTR [esp+0xc],0x46000000
1003c16d mov eax,DWORD PTR [edi+0x190]
1003c176 mov eax,DWORD PTR [edi+0x194]
1003c1a8 push 0x1
1003c1c5 mov ecx,DWORD PTR [edi+0x160]
1003c1da addss xmm0,DWORD PTR ds:0x101a1390
1003c1e9 movss DWORD PTR [edi+0x1d8],xmm0
1003c1f1 mov DWORD PTR [esp],0x3f800000
1003c203 push 0x1
1003c205 push ecx
1003c206 sub esp,0xc
1003c20b push esp
1003c20c call DWORD PTR [eax+0x104]
1003c212 push 0x1
1003c214 push 0x0
1003c216 push 0x101aeb34
1003c226 add esp,0x20
1003c231 mov DWORD PTR [eax+0x2298],0x1
1003c24d addsd xmm0,QWORD PTR ds:0x101a1e10
1003c259 movss DWORD PTR [eax+0x22a0],xmm0
1003c261 cmp DWORD PTR [edi+0x1e4],0x0
1003c274 addsd xmm0,QWORD PTR ds:0x101aeca0
1003c280 movss DWORD PTR [edi+0x1cc],xmm0
1003c295 movss DWORD PTR [edi+0x1d0],xmm0
1003c29d jg 0x1003c2b4
1003c2ac movss DWORD PTR [edi+0x1cc],xmm0
1003c2d0 ja 0x1003c36e
1003c2dc cmp eax,0x1
1003c2e5 cmp eax,0x2
1003c2e8 jg 0x1003c36e
1003c2ee cmp DWORD PTR [ecx+0x140],0x0
1003c2f7 imul eax,DWORD PTR [ecx+0x168],0x2c
1003c2fe mov edx,DWORD PTR [ecx+0x1e4]
1003c304 cmp edx,DWORD PTR [eax+0x102318a4]
1003c30a je 0x1003c36e
1003c30c cmp BYTE PTR [ecx+0x1a4],0x0
1003c315 cmp BYTE PTR [ecx+0x178],0x0
1003c31e mov BYTE PTR [ecx+0x1a4],0x1
1003c326 mov DWORD PTR [ecx+0x138],0x0
1003c330 mov DWORD PTR [ecx+0x128],0x2
1003c33a mov DWORD PTR [ecx+0x1e4],0x0
1003c344 push 0x0
1003c346 push 0x1
1003c349 test edx,edx
1003c34d mov DWORD PTR [esp],0x40200000
1003c354 push 0x5
1003c356 push 0x1e
1003c35e mov DWORD PTR [esp],0x40666666
1003c365 push 0x6
1003c367 push 0x1e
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
''')
for a,t in expected.items():at(a,t)
calls={0x1003be76:0x1011cf70,0x1003bf01:0x10119320,0x1003bff2:0x100f91b0,0x1003c059:0x10119de0,0x1003c088:0x100f2a50,0x1003c0d7:0x10119320,0x1003c103:0x100dfea0,0x1003c1cc:0x10088ca0,0x1003c1f8:0x100f9100,0x1003c21b:0x10116a40,0x1003c358:0x1011c560,0x1003c369:0x1011c560}
actual={a:int(t[5:],16)for a,t in ins.items()if t.startswith('call 0x')and any(int(q['start'],16)<=a<int(q['end_exclusive'],16)for q in e['ranges']if q['entry'][2:]in e['primary'])};assert actual==calls
for a,d in calls.items():rel(a,d)
rel(0x1011c5a4,0x10120210);rel(0x1011d9a7,0x100f5eb0)
assert raw(0x1001f050,3)==bytes.fromhex('33c0c3')
want={0x101ae8dc:{0x190:0x1011e4a0,0x198:0x1011f5d0,0x1a4:0x1003bbd0,0x1c0:0x1003c2c0,0x1d0:0x1001f050},0x101a4da8:{0x104:0x1000d5a0,0x228:0x100e01e0}}
for vp,slots in want.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
for q in e['rtti']:
 col=struct.unpack('<I',raw(int(q['vptr'],16)-4,4))[0];ty=struct.unpack('<5I',raw(col,20))[3];assert string(ty+8)==q['name']
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [round(q['value'],6)for q in e['constants']]==[40,200,220,20,80,32,2,.1,5,.25,.15,1,.25,.5,.2,.06]
for q in e['literals']:assert string(int(q['address'],16))==q['value']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert {q['address'][2:]for q in notes['functions']}==set(e['primary'])
prior=dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]',(P/'prior-reviews.txt').read_text(encoding='utf8'),re.M|re.S))
for q in notes['functions']:
 assert all((R/f).is_file()for f in q['evidence_paths'])
 assert all(f in q['evidence_paths']for f in re.findall(r'^  Основание: (.+)$',prior['server:'+q['address']],re.M))
print(f'PASS FAMAS fire/reload:2 refined primary+4 full support;6 C/7 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,12 primary direct calls,7 vslots,constants,FP/ABI/event stack and ID23 reserve-free refill verified. Static only; no runtime parity claimed.')

