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

assert e['primary']=='1003ac00 1003ace0 1003ada0 1003ae20 1003ae60 1003b130 1003b420'.split()
assert not e['target_executed'] and len(e['ranges'])==10 and len(e['source_c'])==9
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1003ac03 xor eax,eax
1003ac05 cmp DWORD PTR [esi+0x140],0x29a
1003ac0f mov DWORD PTR [esi+0x128],0x0
1003ac19 sete al
1003ac1c cmp DWORD PTR [esi+0x1e4],0xfffffd66
1003ac26 mov DWORD PTR [esi+0x140],eax
1003ac2e mov DWORD PTR [esi+0x1e4],0x0
1003ac44 cmp BYTE PTR [eax+ecx*1+0x3f4],0x0
1003ac4c jne 0x1003acbc
1003ac55 mov BYTE PTR [eax+ecx*1+0x3f4],0x1
1003ac75 push 0x101aebf8
1003ac7a push 0x2
1003ac87 push 0x0
1003ac89 push 0x0
1003ac8b push 0x101aec30
1003ac90 push DWORD PTR [esi+0x160]
1003aca0 push 0x0
1003aca2 push 0x0
1003aca4 push 0x101ab5d8
1003aca9 push 0x2
1003acab push 0x101a9af4
1003acb0 push 0x101aebb4
1003acc5 push 0x1
1003acbb ret
1003acd9 ret
1003acf7 ja 0x1003ad9a
1003ad08 ja 0x1003ad9a
1003ad19 ja 0x1003ad9a
1003ad1b cmp DWORD PTR [esi+0x128],0x0
1003ad24 cmp DWORD PTR [esi+0x140],0x0
1003ad2d push 0x257
1003ad32 push 0x0
1003ad34 call DWORD PTR ds:0x102230b0
1003ad3d cmp eax,0x32
1003ad42 cmp BYTE PTR [esi+0x178],0x0
1003ad4b push 0x2
1003ad4d push 0x0
1003ad4f call DWORD PTR ds:0x102230b0
1003ad65 jne 0x1003ad9a
1003ad67 push eax
1003ad6e push 0xe
1003ad80 push 0xd
1003ad92 push 0xc
1003adb6 mov DWORD PTR [eax+0x18],edx
1003adb9 mov DWORD PTR [eax+0x8],0x101aec28
1003adc0 mov DWORD PTR [eax+0xc],0x96
1003adc7 mov DWORD PTR [eax+0x10],0x0
1003adce mov DWORD PTR [eax+0x14],0xffffffff
1003add5 mov DWORD PTR [eax+0x1c],0x1e
1003addc mov DWORD PTR [eax],0x4
1003ade2 mov DWORD PTR [eax+0x4],0x0
1003ade9 mov DWORD PTR [eax+0x24],0x0
1003adf0 mov DWORD PTR [ecx+0x168],0x17
1003adfa mov DWORD PTR [eax+0x20],0x17
1003ae01 mov DWORD PTR [eax+0x28],0x5
1003ae08 mov eax,0x1
1003ae0e ret 0x4
1003ae27 push 0x3
1003ae2b call DWORD PTR [eax+0x198]
1003ae40 cvtps2pd xmm0,xmm0
1003ae44 addsd xmm0,QWORD PTR ds:0x101a1e48
1003ae4c cvtpd2ps xmm0,xmm0
1003ae50 movss DWORD PTR [eax+0x308],xmm0
1003ae58 ret
1003ae95 jne 0x1003ae90
1003ae99 je 0x1003aecc
1003aec3 fstp DWORD PTR [esi+0x17c]
1003aef6 jne 0x1003aef1
1003aefa je 0x1003af2d
1003af24 fstp DWORD PTR [esi+0x180]
1003af57 jne 0x1003af52
1003af5b je 0x1003af8e
1003af85 fstp DWORD PTR [esi+0x184]
1003afb8 jne 0x1003afb3
1003afbc je 0x1003afef
1003afe9 mov DWORD PTR [esi+0x188],eax
1003b000 push DWORD PTR ds:0x10226668
1003b006 push 0x1
1003b011 mov DWORD PTR [esp],0x0
1003b01e mov DWORD PTR [esp],0x0
1003b02b mov DWORD PTR [esp],0x0
1003b038 push 0x0
1003b040 push 0x0
1003b05f push DWORD PTR ds:0x102265cc
1003b070 mov DWORD PTR [esp],0x43af0000
1003b0a2 push 0x12
1003b0a7 mov DWORD PTR [eax+0x274],0x42b40000
1003b0b3 call DWORD PTR [eax+0x198]
1003b0b9 mov BYTE PTR [esi+0x178],0x0
1003b0d2 addsd xmm0,QWORD PTR ds:0x101a1378
1003b0de movss DWORD PTR [esi+0x1d4],xmm0
1003b0e6 movss DWORD PTR [esi+0x1d0],xmm0
1003b0ee movss DWORD PTR [esi+0x1cc],xmm0
1003b0f9 push DWORD PTR [eax+0x21c]
1003b108 call DWORD PTR ds:0x10223070
1003b10e add esp,0x4
1003b111 push eax
1003b11c add esp,0x8
1003b11f fadd DWORD PTR [eax]
1003b121 fstp DWORD PTR [esi+0x1d8]
1003b165 jne 0x1003b160
1003b169 je 0x1003b19c
1003b193 fstp DWORD PTR [esi+0x17c]
1003b1c6 jne 0x1003b1c1
1003b1ca je 0x1003b1fd
1003b1f4 fstp DWORD PTR [esi+0x180]
1003b227 jne 0x1003b222
1003b22b je 0x1003b25e
1003b255 fstp DWORD PTR [esi+0x184]
1003b288 jne 0x1003b283
1003b28c je 0x1003b2bf
1003b2b9 mov DWORD PTR [esi+0x188],eax
1003b2d0 push DWORD PTR ds:0x10226668
1003b2de movss xmm0,DWORD PTR [esi+0x17c]
1003b2f4 movss xmm0,DWORD PTR [esi+0x180]
1003b307 movss xmm0,DWORD PTR [esi+0x184]
1003b31a push DWORD PTR [esi+0x188]
1003b326 push 0x1
1003b345 push DWORD PTR ds:0x102265cc
1003b356 mov DWORD PTR [esp],0x43af0000
1003b384 movd xmm0,DWORD PTR [esi+0x188]
1003b38c cvtdq2ps xmm0,xmm0
1003b396 push 0xf
1003b398 movss DWORD PTR [eax+0x274],xmm0
1003b3a2 call DWORD PTR [eax+0x198]
1003b3a8 mov BYTE PTR [esi+0x178],0x1
1003b3c1 addsd xmm0,QWORD PTR ds:0x101a1378
1003b3cd movss DWORD PTR [esi+0x1d4],xmm0
1003b3d5 movss DWORD PTR [esi+0x1d0],xmm0
1003b3dd movss DWORD PTR [esi+0x1cc],xmm0
1003b3e8 push DWORD PTR [eax+0x21c]
1003b3f7 call DWORD PTR ds:0x10223070
1003b3fd add esp,0x4
1003b400 push eax
1003b40b add esp,0x8
1003b40e fadd DWORD PTR [eax]
1003b410 fstp DWORD PTR [esi+0x1d8]
1003b42d cmp DWORD PTR [esi+0x128],0x2
1003b436 cmp DWORD PTR [esi+0x1f0],0x0
1003b43f mov DWORD PTR [esi+0x128],0x0
1003b449 cmp DWORD PTR [esi+0x140],0x2
1003b458 push 0x80
1003b47c mov DWORD PTR [esp+0x4],0x3f000000
1003b484 mov DWORD PTR [esp],0x3f000000
1003b4a0 test DWORD PTR [eax+0x22b0],0x801
1003b4b0 inc DWORD PTR [esi+0x148]
1003b4b9 mov DWORD PTR [esp+0x4],0x40000000
1003b4c1 mov DWORD PTR [esp],0x3e19999a
1003b4c8 push 0x9
1003b4ca push 0x5
1003b4d9 cvtdq2ps xmm0,xmm0
1003b4e1 push 0x9
1003b4e3 push 0x5
1003b4f8 cvtdq2ps xmm0,xmm0
1003b519 cmp eax,0x2
1003b51e push 0xf
1003b52b add eax,0x5a
1003b54c push 0x101a8b30
1003b551 push 0x0
1003b567 cmp eax,DWORD PTR [esi+0x144]
1003b56d jl 0x1003b579
1003b573 call DWORD PTR [eax+0x17c]
1003b579 cmp DWORD PTR [esi+0x140],0x1
1003b580 movsd xmm1,QWORD PTR ds:0x101a9900
1003b58e mov ecx,DWORD PTR [esi+0x128]
1003b5a8 jbe 0x1003b615
1003b5b1 push 0xa
1003b5b5 addsd xmm0,xmm1
1003b5bd movss DWORD PTR [esi+0x1cc],xmm0
1003b5d1 addsd xmm0,QWORD PTR ds:0x101a1e28
1003b5dd movss DWORD PTR [esi+0x1d8],xmm0
1003b5f3 mov DWORD PTR [esi+0x128],0x0
1003b605 movss DWORD PTR [esi+0x12c],xmm0
1003b625 jbe 0x1003b63f
1003b627 test ecx,ecx
1003b62f mov DWORD PTR [esi+0x140],0x2
1003b639 call DWORD PTR [eax+0x178]
1003b63f cmp BYTE PTR [esi+0x1a4],0x0
1003b652 cmp BYTE PTR [ecx+0x1ee8],0x0
1003b660 movss xmm0,DWORD PTR [ecx+0x1ee4]
1003b66f ja 0x1003b6d3
1003b67c ja 0x1003b6d3
1003b689 ja 0x1003b6d3
1003b696 ja 0x1003b6d3
1003b698 cmp DWORD PTR [esi+0x128],0x0
1003b6a1 cmp DWORD PTR [esi+0x140],0x0
1003b6b7 mov BYTE PTR [esi+0x178],0x0
1003b6be call DWORD PTR [eax+0x130]
1003b6c6 mov BYTE PTR [esi+0x1a4],0x0
1003b6cd call DWORD PTR [eax+0x1c0]
1003b6d3 mov edi,DWORD PTR [esi+0x160]
1003b6e6 mulss xmm0,xmm0
1003b6ea mulss xmm1,xmm1
1003b6ee addss xmm0,xmm1
1003b6f5 cvtps2pd xmm0,xmm0
1003b6fc ja 0x1003b704
1003b6fe sqrtsd xmm0,xmm0
1003b710 cvtsd2ss xmm0,xmm0
1003b714 movss DWORD PTR [esp+0x10],xmm0
1003b71a jne 0x1003bb28
1003b727 jne 0x1003bb28
1003b734 je 0x1003bb28
1003b74a jbe 0x1003bb28
1003b75f cmp BYTE PTR [esi+0x178],0x0
1003b77c jbe 0x1003b818
1003b789 jne 0x1003b897
1003b797 push 0x16
1003b799 mov DWORD PTR [esi+0x128],0x5
1003b7c7 add esp,0x4
1003b7d5 fstp DWORD PTR [esp+0x14]
1003b7e6 mulsd xmm1,QWORD PTR ds:0x101a1e48
1003b7f1 addsd xmm1,xmm0
1003b7f9 movss DWORD PTR [esi+0x1cc],xmm0
1003b80a addss xmm0,xmm2
1003b80e movss DWORD PTR [esi+0x12c],xmm0
1003b818 cmp DWORD PTR [esi+0x128],0x5
1003b829 push 0x17
1003b865 addss xmm0,DWORD PTR [esp+0x14]
1003b86b movss DWORD PTR [esi+0x1cc],xmm0
1003b87c addss xmm0,DWORD PTR [esp+0x14]
1003b882 mov DWORD PTR [esi+0x128],0x0
1003b88c movss DWORD PTR [esi+0x1d8],xmm0
1003b897 movss xmm1,DWORD PTR [esp+0x10]
1003b8a3 jbe 0x1003b96d
1003b8b2 test DWORD PTR [eax+0x1a8],0x40000
1003b8c8 cmp eax,0x5
1003b8d1 cmp eax,0x1
1003b8e2 push 0x8
1003b8e4 mov DWORD PTR [esi+0x128],0x1
1003b934 mulsd xmm1,QWORD PTR ds:0x101a1e48
1003b93f addsd xmm1,xmm0
1003b94d movss DWORD PTR [esi+0x1cc],xmm0
1003b95e addss xmm0,xmm2
1003b962 movss DWORD PTR [esi+0x12c],xmm0
1003b973 mov edi,ecx
1003b978 test DWORD PTR [edx+0x1a8],0x40000
1003b98b jbe 0x1003ba57
1003b9b9 jbe 0x1003ba57
1003b9c9 mulss xmm0,xmm0
1003b9cd mulss xmm1,xmm1
1003b9d1 addss xmm0,xmm1
1003b9df ja 0x1003b9e7
1003b9e1 sqrtsd xmm0,xmm0
1003b9ec cvtsd2ss xmm0,xmm0
1003b9f3 ucomiss xmm0,xmm1
1003b9f7 test ah,0x44
1003b9fa jnp 0x1003ba5a
1003ba04 push 0x9
1003ba3b mov edi,DWORD PTR [esi+0x160]
1003ba49 addss xmm0,DWORD PTR [esp+0xc]
1003ba4f movss DWORD PTR [esi+0x12c],xmm0
1003ba5a mov eax,DWORD PTR [edi+0x4]
1003ba6e jb 0x1003bb28
1003ba84 jbe 0x1003bb28
1003ba90 cmp eax,0x5
1003ba99 cmp eax,0x1
1003baaa push 0xa
1003bade fstp st(0)
1003baea addsd xmm0,QWORD PTR ds:0x101a9900
1003baf6 movss DWORD PTR [esi+0x1cc],xmm0
1003bb0a mov DWORD PTR [esi+0x128],0x0
1003bb14 addsd xmm0,QWORD PTR ds:0x101a1e28
1003bb20 movss DWORD PTR [esi+0x1d8],xmm0
1003bb28 mov ecx,esi
1003bb34 ret
1011d589 call DWORD PTR [eax+0x1d4]
100f5da0 xor eax,eax
100f5da2 cmp BYTE PTR [ecx+0x3aa],al
100f5da8 setne al
100f5dab ret
1000f39d cmp eax,DWORD PTR [ecx+0xa4]
1000f3a3 jge 0x1000f3d4
1000f3ab imul eax,eax,0xb0
1000f3ba jle 0x1000f3d4
1000f3c1 cvtdq2ps xmm0,xmm0
1000f3c4 divss xmm0,DWORD PTR [edx+ecx*1+0x20]
''')
for a,t in expected.items():at(a,t)
calls={0x1003ac82:0x100fc9f0,0x1003ac96:0x10119810,0x1003acb5:0x1011c1a0,0x1003acd3:0x1011c1a0,0x1003b112:0x1000f390,0x1003b401:0x1000f390,0x1003b492:0x10119c00,0x1003b507:0x10119de0,0x1003b559:0x100fc9f0,0x1003b704:0x1016be90,0x1003b752:0x100f5da0,0x1003b7cb:0x1000f390,0x1003b853:0x1000f390,0x1003b916:0x1000f390,0x1003b9e7:0x1016be90,0x1003ba2e:0x1000f390,0x1003bad4:0x1000f390,0x1003bb2a:0x1011d560}
for a in [0x1003ae84,0x1003aeb8,0x1003aee9,0x1003af19,0x1003af4a,0x1003af7a,0x1003afab,0x1003afdb,0x1003b154,0x1003b188,0x1003b1b9,0x1003b1e9,0x1003b21a,0x1003b24a,0x1003b27b,0x1003b2ab]:calls[a]=0x100dff70
for a in [0x1003aebe,0x1003af1f,0x1003af80,0x1003b18e,0x1003b1ef,0x1003b250]:calls[a]=0x1016f5ec
for a in [0x1003afe1,0x1003b2b1]:calls[a]=0x1016b55e
actual={a:int(t[5:],16)for a,t in ins.items()if t.startswith('call 0x')and any(int(q['start'],16)<=a<int(q['end_exclusive'],16)for q in e['ranges']if q['entry'][2:]in e['primary'])};assert actual==calls
for a,d in calls.items():rel(a,d)
# Exact engine message write sequence for each full iron body.
for lo,hi in [(0x1003aff8,0x1003b096),(0x1003b2c8,0x1003b37c)]:
 targets=[t for a,t in sorted(ins.items())if lo<=a<hi and t.startswith('call ')]
 assert targets==['call DWORD PTR ds:0x'+x for x in ['10223000','1022301c','1022301c','1022301c','10223008','10223008','10223004','10223000','1022301c','10223008','10223008','10223004']]
want={0x12c:0x1003b130,0x130:0x1003ae60,0x13c:0x1003ada0,0x140:0x1011c020,0x144:0x1003ac00,0x14c:0x1003ae20,0x158:0x1003b420,0x178:0x1003c580,0x17c:0x1003c700,0x198:0x1011f5d0,0x1c0:0x1003c2c0,0x1d4:0x1003ace0}
for off,target in want.items():assert struct.unpack('<I',raw(0x101ae8dc+off,4))[0]==target
assert e['vtables']==[dict(address='0x101ae8dc',slots=[dict(offset=hex(off),target=hex(t))for off,t in want.items()])]
for q in e['rtti']:
 col=struct.unpack('<I',raw(int(q['vptr'],16)-4,4))[0];ty=struct.unpack('<5I',raw(col,20))[3];assert string(ty+8)==q['name']=='.?AVCFAMAS@@'
assert [q['value']for q in e['constants']]==[0.5,0.3,0.33,0.35]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert string(0x101aec28)=='famas' and string(0x101ab5d8)=='onehanded'
# No cvar/release block or writes to secondary deadline in this concrete frame.
frame=[t for a,t in ins.items()if 0x1003b420<=a<=0x1003bb34]
assert not any('ds:0x1022302c' in t for t in frame)
assert not any(re.match(r'mov(?:ss)? DWORD PTR \[esi\+0x1d0\],',t)for t in frame)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert {q['address'][2:]for q in notes['functions']}==set(e['primary'])
assert all((R/f).is_file()for q in notes['functions']for f in q['evidence_paths'])
print(f'PASS FAMAS frame:7 primary+2 full support;9 C/10 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(calls)} primary direct calls,2 message sequences,RTTI/12 slots,FP/ABI/state order and fixed sprint-exit timings verified. Static only; no runtime parity claimed.')

