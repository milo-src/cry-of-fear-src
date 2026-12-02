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

assert e['primary']==['100437f0','10043ad0','10043dd0'] and not e['target_executed']
assert len(e['ranges'])==len(e['source_c'])==5
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1004380f push 0x101aec48
10043829 je 0x1004385c
10043843 push 0x101aec48
10043853 fstp DWORD PTR [esi+0x17c]
10043874 push 0x101aec5c
1004388a je 0x100438bd
100438a4 push 0x101aec5c
100438b4 fstp DWORD PTR [esi+0x180]
100438d5 push 0x101aec6c
100438eb je 0x1004391e
10043905 push 0x101aec6c
10043915 fstp DWORD PTR [esi+0x184]
10043936 push 0x101aec7c
1004394c je 0x1004397f
10043966 push 0x101aec7c
10043979 mov DWORD PTR [esi+0x188],eax
10043990 push DWORD PTR ds:0x10226668
100439a1 mov DWORD PTR [esp],0x0
100439ae mov DWORD PTR [esp],0x0
100439bb mov DWORD PTR [esp],0x0
100439c8 push 0x0
100439d0 push 0x0
100439ef push DWORD PTR ds:0x102265cc
10043a00 mov DWORD PTR [esp],0x43af0000
10043a0d push 0x0
10043a15 push 0x0
10043a35 mov DWORD PTR [eax+0x274],0x42b40000
10043a3f cmp DWORD PTR [esi+0x1e4],0x0
10043a4a push 0x10
10043a4e push 0x11
10043a50 call DWORD PTR [eax+0x198]
10043a56 mov BYTE PTR [esi+0x178],0x0
10043a6c cvtps2pd xmm0,xmm0
10043a6f addsd xmm0,QWORD PTR ds:0x101a1378
10043a77 cvtpd2ps xmm0,xmm0
10043a7b movss DWORD PTR [esi+0x1d4],xmm0
10043a83 movss DWORD PTR [esi+0x1d0],xmm0
10043a8b movss DWORD PTR [esi+0x1cc],xmm0
10043a96 push DWORD PTR [eax+0x21c]
10043a9f push DWORD PTR [eax+0x20c]
10043aa5 call DWORD PTR ds:0x10223070
10043aab add esp,0x4
10043aae push eax
10043ab9 add esp,0x8
10043abc fadd DWORD PTR [eax]
10043abe fstp DWORD PTR [esi+0x1d8]
10043c70 push DWORD PTR ds:0x10226668
10043c7e movss xmm0,DWORD PTR [esi+0x17c]
10043c94 movss xmm0,DWORD PTR [esi+0x180]
10043ca7 movss xmm0,DWORD PTR [esi+0x184]
10043cba push DWORD PTR [esi+0x188]
10043cc6 push 0x1
10043ce5 push DWORD PTR ds:0x102265cc
10043cf6 mov DWORD PTR [esp],0x43af0000
10043d03 push 0x0
10043d0b push 0x0
10043d24 movd xmm0,DWORD PTR [esi+0x188]
10043d2c cvtdq2ps xmm0,xmm0
10043d36 movss DWORD PTR [eax+0x274],xmm0
10043d3e cmp DWORD PTR [esi+0x1e4],0x0
10043d49 push 0x14
10043d4d push 0x15
10043d4f call DWORD PTR [eax+0x198]
10043d55 mov BYTE PTR [esi+0x178],0x1
10043d6b cvtps2pd xmm0,xmm0
10043d6e addsd xmm0,QWORD PTR ds:0x101a1378
10043d76 cvtpd2ps xmm0,xmm0
10043d7a movss DWORD PTR [esi+0x1d4],xmm0
10043d82 movss DWORD PTR [esi+0x1d0],xmm0
10043d8a movss DWORD PTR [esi+0x1cc],xmm0
10043d95 push DWORD PTR [eax+0x21c]
10043d9e push DWORD PTR [eax+0x20c]
10043da4 call DWORD PTR ds:0x10223070
10043daa add esp,0x4
10043dad push eax
10043db8 add esp,0x8
10043dbb fadd DWORD PTR [eax]
10043dbd fstp DWORD PTR [esi+0x1d8]
10043ddd mov ecx,DWORD PTR [esi+0x128]
10043de3 cmp ecx,0x2
10043de8 cmp DWORD PTR [esi+0x1f0],0x0
10043df1 mov DWORD PTR [esi+0x128],0x0
10043dfb xor ecx,ecx
10043dfd cmp BYTE PTR [esi+0x1a4],0x0
10043e10 cmp BYTE PTR [edx+0x1ee8],0x0
10043e2d ja 0x10043e8b
10043e3a ja 0x10043e8b
10043e47 ja 0x10043e8b
10043e54 ja 0x10043e8b
10043e56 test ecx,ecx
10043e5a cmp DWORD PTR [esi+0x140],ecx
10043e62 cmp BYTE PTR [esi+0x178],0x0
10043e6f mov BYTE PTR [esi+0x178],0x0
10043e76 call DWORD PTR [eax+0x130]
10043e7e mov BYTE PTR [esi+0x1a4],0x0
10043e85 call DWORD PTR [eax+0x1c0]
10043e8b cmp DWORD PTR [esi+0x128],0x0
10043e98 cmp DWORD PTR [esi+0x140],0x0
10043eae comiss xmm0,DWORD PTR [esi+0x1cc]
10043eb5 jbe 0x10043f27
10043eb7 comiss xmm0,DWORD PTR [esi+0x1d0]
10043ebe jbe 0x10043f27
10043ec0 comiss xmm0,DWORD PTR [esi+0x1d4]
10043ec7 jbe 0x10043f27
10043ec9 push 0x101aec8c
10043ece call DWORD PTR ds:0x1022302c
10043ed4 fstp DWORD PTR [esp+0x14]
10043ee1 ucomiss xmm0,DWORD PTR ds:0x101a1370
10043eec jp 0x10043f27
10043eee cmp BYTE PTR [esi+0x178],0x0
10043f00 mov eax,DWORD PTR [eax+0x184]
10043f06 or eax,DWORD PTR [ecx+0x22b4]
10043f0c or eax,DWORD PTR [ecx+0x22b0]
10043f12 test al,0x40
10043f1a mov BYTE PTR [esi+0x178],0x0
10043f21 call DWORD PTR [eax+0x130]
10043f27 cmp DWORD PTR [esi+0x140],0x2
10043f36 push 0x80
10043f5a mov DWORD PTR [esp+0x4],0x3f000000
10043f62 mov DWORD PTR [esp],0x3f000000
10043f7e test DWORD PTR [eax+0x22b0],0x801
10043f8e inc DWORD PTR [esi+0x148]
10043f97 mov DWORD PTR [esp+0x4],0x40000000
10043f9f mov DWORD PTR [esp],0x3e19999a
10043fa6 push 0x9
10043fa8 push 0x5
10043faa call DWORD PTR ds:0x102230b0
10043fb7 cvtdq2ps xmm0,xmm0
10043fbf push 0x9
10043fc1 push 0x5
10043fc3 call DWORD PTR ds:0x102230b0
10043fd6 cvtdq2ps xmm0,xmm0
10043fee call DWORD PTR ds:0x102230b0
10043ff7 cmp eax,0x2
10043ffc push 0xf
10043ffe push 0x0
10044000 call DWORD PTR ds:0x102230b0
10044009 add eax,0x5a
1004402a push 0x101a8b30
1004402f push 0x0
10044045 cmp eax,DWORD PTR [esi+0x144]
1004404b jl 0x10044057
10044051 call DWORD PTR [eax+0x17c]
10044057 cmp DWORD PTR [esi+0x140],0x1
10044064 mov ecx,DWORD PTR [esi+0x128]
1004406c je 0x1004410c
1004407b comiss xmm0,DWORD PTR [esi+0x12c]
10044082 jbe 0x1004410c
10044088 cmp DWORD PTR [esi+0x1e4],0x0
10044098 addsd xmm0,QWORD PTR ds:0x101a9900
100440a4 movss DWORD PTR [esi+0x1cc],xmm0
100440b8 addsd xmm0,QWORD PTR ds:0x101a1e28
100440c4 movss DWORD PTR [esi+0x1d8],xmm0
100440da mov DWORD PTR [esi+0x128],0x0
100440ea addsd xmm0,QWORD PTR ds:0x101a9900
100440f6 movss DWORD PTR [esi+0x12c],xmm0
100440fe je 0x10044106
10044100 push 0x20
10044106 push 0x21
10044115 comiss xmm0,DWORD PTR [esi+0x12c]
1004411c jbe 0x10044136
1004411e test ecx,ecx
10044126 mov DWORD PTR [esi+0x140],0x2
10044130 call DWORD PTR [eax+0x178]
10044149 mulss xmm0,xmm0
1004414d mulss xmm1,xmm1
10044151 addss xmm0,xmm1
10044158 cvtps2pd xmm0,xmm0
1004415f ja 0x10044167
10044161 sqrtsd xmm0,xmm0
1004416c cmp DWORD PTR [esi+0x1f0],0x0
10044173 cvtsd2ss xmm0,xmm0
10044177 movss DWORD PTR [esp+0x10],xmm0
10044183 cmp DWORD PTR [esi+0x140],0x0
10044190 cmp DWORD PTR [esi+0x128],0x2
100441a6 comiss xmm0,DWORD PTR [esi+0x1cc]
100441ad jbe 0x100445bf
100441ba test eax,eax
100441c2 cmp BYTE PTR [esi+0x178],0x0
100441d8 comiss xmm0,DWORD PTR [esi+0x1d4]
100441df jbe 0x10044289
100441e5 cmp DWORD PTR [esi+0x128],0x0
100441ff mov DWORD PTR [esi+0x128],0x5
10044213 push 0x22
10044217 push 0x23
10044247 fstp DWORD PTR [esp+0x14]
10044258 mulsd xmm1,QWORD PTR ds:0x101a1e48
10044263 addsd xmm1,xmm0
1004426b movss DWORD PTR [esi+0x1cc],xmm0
10044278 addss xmm2,DWORD PTR [eax]
1004427c movss DWORD PTR [esi+0x12c],xmm2
10044289 cmp DWORD PTR [esi+0x128],0x5
100442ad push 0x20
100442b1 push 0x21
100442e1 fstp DWORD PTR [esp+0x14]
100442ee addss xmm0,DWORD PTR [eax]
100442f2 movss DWORD PTR [esi+0x1cc],xmm0
100442ff addss xmm1,DWORD PTR [eax]
10044303 mov DWORD PTR [esi+0x128],0x0
1004430d movss DWORD PTR [esi+0x1d8],xmm1
10044321 comiss xmm1,xmm0
10044324 jbe 0x100443f9
10044333 test DWORD PTR [eax+0x1a8],0x40000
10044349 cmp eax,0x5
10044352 cmp eax,0x1
10044368 mov DWORD PTR [esi+0x128],0x1
1004437c push 0x22
10044380 push 0x23
100443b3 fstp DWORD PTR [esp+0xc]
100443c4 mulsd xmm1,QWORD PTR ds:0x101a1e48
100443cf addsd xmm1,xmm0
100443dd movss DWORD PTR [esi+0x1cc],xmm0
100443ed addss xmm2,DWORD PTR [eax]
100443f1 movss DWORD PTR [esi+0x12c],xmm2
100443ff mov edi,ecx
10044404 test DWORD PTR [edx+0x1a8],0x40000
10044417 jbe 0x100444f2
10044423 cmp eax,0x5
1004442c cmp eax,0x1
1004443e comiss xmm0,DWORD PTR [esi+0x12c]
10044445 jbe 0x100444f2
10044455 mulss xmm0,xmm0
10044459 mulss xmm1,xmm1
1004445d addss xmm0,xmm1
10044464 cvtps2pd xmm0,xmm0
1004446b ja 0x10044473
1004446d sqrtsd xmm0,xmm0
10044478 cvtsd2ss xmm0,xmm0
1004447f ucomiss xmm0,xmm1
10044486 jnp 0x100444f5
1004449f push 0x1e
100444a3 push 0x1f
100444d6 mov edi,DWORD PTR [esi+0x160]
100444dc fstp DWORD PTR [esp+0xc]
100444e6 addss xmm0,DWORD PTR [eax]
100444ea movss DWORD PTR [esi+0x12c],xmm0
100444f5 mov eax,DWORD PTR [edi+0x4]
100444f8 test DWORD PTR [eax+0x1a8],0x40000
10044504 comiss xmm1,DWORD PTR [esp+0x10]
10044509 jb 0x100445bf
10044518 comiss xmm0,DWORD PTR [esi+0x12c]
1004451f jbe 0x100445bf
1004452b cmp eax,0x5
10044534 cmp eax,0x1
10044554 push 0x20
10044558 push 0x21
1004458b fstp DWORD PTR [esp+0xc]
10044598 addss xmm0,DWORD PTR [eax]
1004459c movss DWORD PTR [esi+0x1cc],xmm0
100445a9 addss xmm1,DWORD PTR [eax]
100445ad mov DWORD PTR [esi+0x128],0x0
100445b7 movss DWORD PTR [esi+0x1d8],xmm1
100445bf mov ecx,esi
100f5da0 xor eax,eax
100f5da2 cmp BYTE PTR [ecx+0x3aa],al
100f5da8 setne al
100f5dab ret
1000f39d cmp eax,DWORD PTR [ecx+0xa4]
1000f3a3 jge 0x1000f3d4
1000f3b7 cmp eax,0x1
1000f3ba jle 0x1000f3d4
1000f3c1 cvtdq2ps xmm0,xmm0
1000f3c4 divss xmm0,DWORD PTR [edx+ecx*1+0x20]
1000f3cf fld DWORD PTR [ebp+0x8]
''')
# The script-reading prefix is instruction-for-instruction identical after relocation.
for a,op in list(expected.items()):
 if 0x100437f0<=a<0x1004397f:
  expected[a+0x2e0]=re.sub(r'0x10043[0-9a-f]{3}',lambda m:hex(int(m[0],16)+0x2e0),op)
for a,t in expected.items():at(a,t)
for lo,hi in [(0x100437f0,0x1004397f),(0x10043ad0,0x10043c5f)]:
 op=[(a,t)for a,t in sorted(ins.items())if lo<=a<hi]
 assert sum(t.startswith('call 0x100dff70')for _,t in op)==8
 assert sum(t=='call 0x1016f5ec'for _,t in op)==3
 assert sum(t=='call 0x1016b55e'for _,t in op)==1
 assert sum(t.startswith('mov cl,BYTE PTR [eax]')for _,t in op)==4
 assert sum(t=='test cl,cl'for _,t in op)==4
for a,b in [(0x10043aa5,0x10043aaf),(0x10043da4,0x10043dae),(0x10044233,0x1004423d),(0x100442cd,0x100442d7),(0x1004439c,0x100443a6),(0x100444bf,0x100444c9),(0x10044574,0x1004457e)]:
 at(a,'call DWORD PTR ds:0x10223070');at(a+6,'add esp,0x4');at(a+9,'push eax');rel(b,0x1000f390)
seq=[0x10223000]+[0x1022301c]*3+[0x10223008]*2+[0x10223004,0x10223000,0x1022301c,0x10223008,0x10223008,0x10223004,0x10223070]
for lo,hi in [(0x100437f0,0x10043ac9),(0x10043ad0,0x10043dc8)]:
 actual=[int(t.split('ds:')[1],16)for a,t in sorted(ins.items())if lo<=a<hi and t.startswith('call DWORD PTR ds:')];assert actual==seq
calls=[]
for a,t in sorted(ins.items()):
 if 0x10043dd0<=a<0x100445cc and re.fullmatch(r'call 0x[0-9a-f]+',t):calls.append(int(t.split()[1],16))
assert calls==[0x10119c00,0x10119de0,0x100fc9f0,0x1016be90,0x100f5da0,0x1000f390,0x1000f390,0x1000f390,0x1016be90,0x1000f390,0x1000f390,0x1011d560]
rel(0x100445c1,0x1011d560)
# ZF from clip comparison must survive the special-state timer writes.
for a,t in ins.items():
 if 0x10044088<a<0x100440fe:assert t.split()[0] in ['mov','movss','movd','push','cvtps2pd','addsd','cvtpd2ps'],(hex(a),t)
assert [q['value']for q in e['constants']]==[0,0.5,0.3,0.33,0.35]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['ironsights_toggle','ironsight_forward','ironsight_right','ironsight_up','ironsight_zoom','weapons/mobile/punch_swing.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
slots={0x12c:0x10043ad0,0x130:0x100437f0,0x13c:0x100435c0,0x140:0x1011c020,0x144:0x100434d0,0x14c:0x10043640,0x158:0x10043dd0,0x178:0x10045090,0x17c:0x10045220,0x198:0x1011f5d0,0x1c0:0x10044d60,0x1d4:0x100435b0}
assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}==slots
for off,target in slots.items():assert struct.unpack('<I',raw(0x101b00e8+off,4))[0]==target
col=struct.unpack('<I',raw(0x101b00e8-4,4))[0];tp=struct.unpack('<5I',raw(col,20))[3];assert string(tp+8)=='.?AVCG43@@'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==3 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS G43 frame:3 new primary+2 full support;5 C/5 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,12 vslots,4 message sequences,7 duration ABI sites,script lookups,FP gates and ordered state transitions verified. Static only; no runtime parity claimed.')

