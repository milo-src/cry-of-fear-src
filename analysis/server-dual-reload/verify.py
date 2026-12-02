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

assert e['primary']=='10034540 10034b50 10034de0 100dff40 10032e20'.split()
assert not e['target_executed'] and len(e['ranges'])==11 and len(e['source_c'])==10
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10034543 sub esp,0x108
10034554 lea eax,[ebp-0x108]
10034568 push 0x101adf88
10034573 add esp,0xc
10034576 test eax,eax
10034578 je 0x10034b3f
1003457e mov eax,DWORD PTR [esi+0x128]
10034584 cmp eax,0x1
10034587 je 0x10034b3f
1003458d cmp eax,0x2
10034590 jg 0x10034b3f
10034596 mov eax,ds:0x102119d0
1003459b cmp eax,0x1
1003459e je 0x10034b3f
100345a4 cmp eax,0x2
100345a7 jg 0x10034b3f
100345b2 movss xmm0,DWORD PTR [esi+0x1cc]
100345ba movss xmm1,DWORD PTR [eax]
100345be comiss xmm0,xmm1
100345c1 ja 0x10034b3f
100345c7 movss xmm0,DWORD PTR [esi+0x1d0]
100345cf comiss xmm0,xmm1
100345d2 ja 0x10034b3f
100345d8 push DWORD PTR [esi+0x204]
100345e6 test al,al
100345e8 je 0x10034600
100345ea push DWORD PTR [esi+0x200]
100345f8 test al,al
100345fa jne 0x10034b3f
10034600 mov eax,DWORD PTR [esi+0x200]
1003461b jne 0x100348a3
1003463b cmp DWORD PTR [ecx+eax*1],0x0
1003463f jle 0x10034b3f
10034645 cmp DWORD PTR [esi+0x204],0x6
1003464c jne 0x10034b3f
1003465c mov edx,0x8
10034671 sub edx,DWORD PTR [eax+0x5e0]
1003467a jl 0x10034699
10034699 test edx,edx
1003469b je 0x10034b3f
100346a9 push 0x3
100346ab call DWORD PTR [eax+0x198]
100346c7 push 0x101adfc8
100346f5 cmp DWORD PTR [esi+0x204],0x6
10034712 mov ecx,0x8
10034721 sub ecx,DWORD PTR [edx+0x5e0]
1003472a jl 0x10034749
1003474b je 0x10034b3f
10034751 cmp DWORD PTR [edx+0x5e0],0x0
10034768 push 0x8
1003476c push 0x9
1003476e call eax
10034786 push 0x101adfe8
100347b4 cmp DWORD PTR [esi+0x204],0x6
100347d1 mov ecx,0xf
100347e0 sub ecx,DWORD PTR [edx+0x5e0]
100347e9 jl 0x10034808
1003480a je 0x10034b3f
10034810 cmp DWORD PTR [edx+0x5e0],0x0
10034827 push 0x8
1003482b push 0x9
1003482d call eax
10034845 push 0x101adfa8
10034850 push 0x0
10034852 mov DWORD PTR [eax+0x5e0],0x0
10034865 addss xmm0,DWORD PTR ds:0x101a1380
10034870 movss DWORD PTR [esi+0x1d8],xmm0
10034878 movss DWORD PTR [esi+0x1d0],xmm0
10034880 push DWORD PTR [eax+0x20c]
1003488d add esp,0x18
10034892 mov DWORD PTR [esi+0x78],0x10034de0
10034899 mov DWORD PTR [esp],0x3f800000
100348a0 call DWORD PTR [eax+0x8]
100348a3 mov eax,DWORD PTR [esi+0x204]
100348be jne 0x10034b3f
100348e2 jle 0x10034b3f
100348e8 cmp DWORD PTR [esi+0x200],0x6
10034905 mov ecx,0x8
10034914 sub ecx,DWORD PTR [edx+0x5dc]
1003491d jl 0x1003493c
1003493e je 0x10034b3f
10034944 push 0x3
10034946 push edx
10034947 mov ecx,0x102118c0
10034995 cmp DWORD PTR [esi+0x200],0x6
100349b2 mov ecx,0x8
100349c1 sub ecx,DWORD PTR [edx+0x5dc]
100349ca jl 0x100349e9
100349eb je 0x10034b3f
100349f1 mov eax,DWORD PTR [edx+0x5dc]
100349fc neg eax
100349fe sbb eax,eax
10034a00 add eax,0x9
10034a4e cmp DWORD PTR [esi+0x200],0x6
10034a6b mov ecx,0xf
10034a7a sub ecx,DWORD PTR [edx+0x5dc]
10034a83 jl 0x10034aa2
10034aa4 je 0x10034b3f
10034aaa mov eax,DWORD PTR [edx+0x5dc]
10034ab5 neg eax
10034ab7 sbb eax,eax
10034ab9 add eax,0x9
10034ae4 push 0x0
10034ae6 mov DWORD PTR [eax+0x5dc],0x0
10034af9 addss xmm0,DWORD PTR ds:0x101a1380
10034b01 movss DWORD PTR [esi+0x1d8],xmm0
10034b09 movss DWORD PTR [esi+0x1cc],xmm0
10034b11 movss DWORD PTR ds:0x102119bc,xmm0
10034b1c push DWORD PTR [eax+0x20c]
10034b29 add esp,0x18
10034b2e mov DWORD PTR [esi+0x78],0x10034b50
10034b35 mov DWORD PTR [esp],0x3f800000
10034b3c call DWORD PTR [eax+0x8]
10034b4d ret
10034b54 mov eax,DWORD PTR [esi+0x204]
10034b6f jne 0x10034dbf
10034b85 mov edi,0x8
10034b94 sub edi,DWORD PTR [ecx+0x5dc]
10034b9d jl 0x10034bbc
10034bbc add DWORD PTR [ecx+0x5dc],edi
10034bdc sub DWORD PTR [ecx+eax*1],edi
10034bea push 0x1
10034bf7 mov DWORD PTR [esi+0x1f0],0x0
10034c1c push 0x101adf6c
10034c36 mov edi,0x8
10034c45 sub edi,DWORD PTR [ecx+0x5dc]
10034c4e jl 0x10034c6d
10034c6d add DWORD PTR [ecx+0x5dc],edi
10034c8d sub DWORD PTR [ecx+eax*1],edi
10034c9b push 0x6
10034ca8 mov DWORD PTR [esi+0x1f0],0x0
10034ccd push 0x101adf48
10034ce7 mov edi,0xf
10034cf6 sub edi,DWORD PTR [ecx+0x5dc]
10034cff jl 0x10034d1e
10034d1e add DWORD PTR [ecx+0x5dc],edi
10034d3e sub DWORD PTR [ecx+eax*1],edi
10034d4c push 0x6
10034d59 mov DWORD PTR [esi+0x1f0],0x0
10034d7e push 0x101adf20
10034d8e addss xmm0,DWORD PTR ds:0x101a1390
10034d96 movss DWORD PTR [esi+0x1d8],xmm0
10034d9e movss DWORD PTR [esi+0x1cc],xmm0
10034da6 movss DWORD PTR ds:0x102119bc,xmm0
10034db1 push DWORD PTR [eax+0x20c]
10034dbc add esp,0x1c
10034dc1 ret
10034de4 mov eax,DWORD PTR [esi+0x200]
10034dff jne 0x10035041
10034e15 mov edi,0x8
10034e24 sub edi,DWORD PTR [ecx+0x5e0]
10034e2d jl 0x10034e4c
10034e4c add DWORD PTR [ecx+0x5e0],edi
10034e6c sub DWORD PTR [ecx+eax*1],edi
10034e82 push 0x1
10034e84 mov DWORD PTR [esi+0x1f0],0x0
10034e8e call DWORD PTR [eax+0x198]
10034eaa push 0x101adf6c
10034ec4 mov edi,0x8
10034ed3 sub edi,DWORD PTR [ecx+0x5e0]
10034edc jl 0x10034efb
10034efb add DWORD PTR [ecx+0x5e0],edi
10034f1b sub DWORD PTR [ecx+eax*1],edi
10034f31 push 0x6
10034f33 mov DWORD PTR [esi+0x1f0],0x0
10034f3d call DWORD PTR [eax+0x198]
10034f59 push 0x101adf48
10034f73 mov edi,0xf
10034f82 sub edi,DWORD PTR [ecx+0x5e0]
10034f8b jl 0x10034faa
10034faa add DWORD PTR [ecx+0x5e0],edi
10034fca sub DWORD PTR [ecx+eax*1],edi
10034fe0 push 0x6
10034fe2 mov DWORD PTR [esi+0x1f0],0x0
10034fec call DWORD PTR [eax+0x198]
10035008 push 0x101adf20
10035018 addss xmm0,DWORD PTR ds:0x101a1390
10035023 movss DWORD PTR [esi+0x1d8],xmm0
1003502b movss DWORD PTR [esi+0x1d0],xmm0
10035033 push DWORD PTR [eax+0x20c]
1003503e add esp,0x1c
10035043 ret
10032e23 mov eax,DWORD PTR [ebp+0x8]
10032e26 dec eax
10032e27 cmp eax,0x14
10032e2a ja 0x10032e3e
10032e2c movzx eax,BYTE PTR [eax+0x10032e50]
10032e33 jmp DWORD PTR [eax*4+0x10032e44]
10032e3a mov al,0x1
10032e3d ret
10032e3e xor al,al
10032e41 ret
100dff43 push 0x104
100dff48 push DWORD PTR [ebp+0x8]
100dff50 add esp,0x8
100dff54 ret
1017d4be xor eax,eax
1017d4c0 push eax
1017d4c1 push eax
1017d4c2 push 0x1
1017d4c4 push DWORD PTR [ebp+0xc]
1017d4c7 push DWORD PTR [ebp+0x8]
1017d4ca push eax
1017d4d0 add esp,0x18
1017d4d4 ret
''')
for a,t in expected.items():at(a,t)
calls={0x1003455d:0x100dff40,0x1003456e:0x1013f5f0,0x100345de:0x10032e20,0x100345f0:0x10032e20,0x10034886:0x100fc9f0,0x10034b22:0x100fc9f0,0x10034b45:0x1013dbb3,0x10034db7:0x100fc9f0,0x10035039:0x100fc9f0,0x100dff4b:0x1017d4b9,0x1017d4cb:0x1017ce2a}
for a in [0x1003494c,0x10034a05,0x10034abe,0x10034c01,0x10034cb2,0x10034d63]:calls[a]=0x10038f10
for a in [0x10034be5,0x10034c96,0x10034d47,0x10034e75,0x10034f24,0x10034fd3]:calls[a]=0x100f5eb0
for a,d in calls.items():rel(a,d)
# Count all lookup sites, including the conditional re-lookup in every branch.
for lo,hi,n in [(0x10034540,0x10034b4e,18),(0x10034b50,0x10034dc2,9),(0x10034de0,0x10035044,9)]:
 sites=[a for a,t in ins.items() if lo<=a<hi and t=='call 0x100dfe60'];assert len(sites)==n
 for a in sites:rel(a,0x100dfe60)
# Six magout setups and six magin setups: volume=1, attenuation=0, flags=0,pitch=100.
for a in [0x100346b1,0x10034770,0x1003482f,0x10034951,0x10034a0a,0x10034ac3,0x10034c06,0x10034cb7,0x10034d68,0x10034e94,0x10034f43,0x10034ff2]:
 at(a,'push 0x64');at(a+2,'push 0x0');at(a+4,'sub esp,0x8');at(a+7,'mov DWORD PTR [esp+0x4],0x0');at(a+15,'mov DWORD PTR [esp],0x3f800000')
assert [q['value']for q in e['constants']]==[2.,1.]
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert [q['value']for q in e['literals']]==['glock','p345','vp70','editor321@planethalflife.com','weapons/glock/glock_magout.wav','weapons/vp70/vp70_magout.wav','weapons/p345/p345_magout.wav','weapons/glock/glock_magin.wav','weapons/p345/p345_magin.wav','weapons/vp70/vp70_magin.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
remap=list(raw(0x10032e50,21));targets=struct.unpack('<3I',raw(0x10032e44,12))
assert remap==e['remap'] and list(map(hex,targets))==e['switch_targets']
assert targets==(0x10032e3a,0x10032e3e,0x10032e3e)
assert [i+1 for i,x in enumerate(remap) if targets[x]==0x10032e3a]==[1,2,5,6,10,12,13,16]
tables={0x101ad704:{8:0x1011f680,0x198:0x1011f5d0,0x1bc:0x1001e0c0,0x1c0:0x10034540,0x1c4:0x10036e00}}
assert {int(t['address'],16):{int(x['offset'],16):int(x['target'],16)for x in t['slots']}for t in e['vtables']}==tables
for vp,slots in tables.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
assert [(x['vptr'],x['name'])for x in e['rtti']]==[('0x101ad704','.?AVCDualWeapon@@')]
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']
fields={}
for q in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert string(nm)==q['name'];fields[off]=q['name']
assert fields=={0x1cc:'m_flNextPrimaryAttack',0x1d0:'m_flNextSecondaryAttack',0x1d8:'m_flTimeWeaponIdle'}
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,ft,ntab,ot=ex[5:];exports=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+ntab+4*i,4))[0];ix=struct.unpack('<H',raw(base+ot+2*i,2))[0];va=base+struct.unpack('<I',raw(base+ft+4*ix,4))[0]
 if f'{va:08x}'in e['primary']:exports.append(dict(name=string(base+nr),entry=hex(va),ordinal=ob+ix))
assert exports==e['exports']==[dict(name='?ReloadFinishLeft@CDualWeapon@@QAEXXZ',entry='0x10034b50',ordinal=240),dict(name='?ReloadFinishRight@CDualWeapon@@QAEXXZ',entry='0x10034de0',ordinal=241)]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==5 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS dual reload:5 primary+5 full support+1 bounded CRT wrapper;10 C/11 ASM/{rows} byte rows;{len(expected)} checkpoints+60 sound-setup checks,59 direct calls;RTTI,vtable,exports,descriptors,remap,ABI/FP/order verified. Static only.')

