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

assert e['primary']=='10021c40 10022cd0 10022e60 10023330'.split()
assert not e['target_executed'] and len(e['source_c'])==16 and len(e['ranges'])==17
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10021c4d mov edi,ecx
10021c4f mov DWORD PTR [esp],0x0
10021c67 push 0x1
10021c69 fstp DWORD PTR [esp+0x20]
10021c7e push 0x2
10021c8c mov DWORD PTR [esp],0x43960000
10021cb6 mov esi,0x101aa604
10021cef cmp ebx,DWORD PTR [edi+0x114]
10021cf5 je 0x10021d4a
10021cf7 mov ecx,DWORD PTR [edi+0x118]
10021cff je 0x10021d4a
10021d01 mov DWORD PTR [edi+0x114],ebx
10021d0a push 0x0
10021d0c push 0x5
10021d0e mov edx,DWORD PTR [eax+0x1d8]
10021d16 je 0x10021d3c
10021d26 push 0x101aa690
10021d30 add esp,0x8
10021d34 push DWORD PTR [edi+0x118]
10021d3c push 0x101aa6a8
10021d51 mov DWORD PTR [esp],0x43960000
10021d66 jne 0x10021cb0
10021d79 cmp eax,0xfffffffd
10021d7c je 0x10021e0c
10021d8f cmp eax,0xfffffffd
10021d92 je 0x10021e0c
10021da2 ucomiss xmm0,xmm1
10021da9 jnp 0x10021e0c
10021e02 mov DWORD PTR [eax+0x168],0x0
10021e19 cmp eax,0xfffffffd
10021e1c jne 0x10021e82
10021e2e je 0x10021e82
10021e3b ucomiss xmm0,DWORD PTR ds:0x101a1390
10021e46 jnp 0x10021e82
10021e78 mov DWORD PTR [eax+0x168],0x3f800000
10021e92 je 0x10021ef8
10021ea4 jne 0x10021ef8
10021eb1 ucomiss xmm0,DWORD PTR ds:0x101a1380
10021ebc jnp 0x10021ef8
10021eee mov DWORD PTR [eax+0x168],0x40000000
10021f08 jne 0x10021f99
10021f1e jne 0x10021f99
10021f2b ucomiss xmm0,DWORD PTR ds:0x101a1ea0
10021f36 jnp 0x10021f99
10021f8f mov DWORD PTR [eax+0x168],0x40400000
10021f99 cmp DWORD PTR [edi+0x118],0x0
10021fae mov DWORD PTR [eax+0x114],0x0
10021fc3 mov DWORD PTR [eax+0x114],0x1
10021fd0 movss xmm1,DWORD PTR [eax+0x60]
10021fd5 comiss xmm1,DWORD PTR ds:0x101a1380
10021fdc ja 0x10021fff
10021fde movss xmm0,DWORD PTR ds:0x101a1f60
10021fe6 comiss xmm0,xmm1
10021fe9 ja 0x10021fff
10021fec mov DWORD PTR [eax+0x24c],0x0
10021ff6 mov DWORD PTR [esp],0x0
10021fff cmp DWORD PTR [eax+0x24c],0x1
10022009 mov DWORD PTR [esp],0xc2700000
10022014 mov DWORD PTR [eax+0x24c],0x5
10022026 fstp st(0)
10022028 cmp DWORD PTR [eax+0x24c],0x2
10022032 mov DWORD PTR [eax+0x24c],0x5
1002203c mov DWORD PTR [esp],0x42700000
10022043 push 0x0
1002204c fstp st(0)
10022058 comiss xmm0,DWORD PTR [edi+0x104]
1002205f jbe 0x10022256
10022077 movss xmm3,DWORD PTR ds:0x101a1de8
1002208e mulss xmm1,xmm3
10022092 mulss xmm0,xmm3
10022096 mulss xmm2,xmm3
100220a7 movq QWORD PTR [ecx+0x20],xmm2
100220ac mov DWORD PTR [ecx+0x28],eax
100220b2 movss xmm2,DWORD PTR [ecx+0x5c]
100220c1 mulss xmm1,xmm3
100220c5 mulss xmm0,xmm3
100220c9 mulss xmm2,xmm3
100220da movq QWORD PTR [ecx+0x5c],xmm2
100220df mov DWORD PTR [ecx+0x64],eax
10022108 cvtps2pd xmm0,xmm1
1002210e ucomisd xmm1,xmm0
10022112 ja 0x1002211a
10022114 sqrtsd xmm0,xmm0
1002211f movss xmm3,DWORD PTR ds:0x101a4718
1002212a cvtsd2ss xmm1,xmm0
10022131 jbe 0x1002218c
10022139 movss xmm0,DWORD PTR ds:0x101a1390
10022147 xorps xmm1,xmm1
1002214a xorps xmm2,xmm2
1002214f divss xmm0,xmm1
10022159 mulss xmm1,DWORD PTR [esi+0x20]
1002215e mulss xmm2,DWORD PTR [esi+0x24]
10022163 mulss xmm0,DWORD PTR [esi+0x28]
10022168 mulss xmm1,xmm3
1002216c mulss xmm2,xmm3
10022170 mulss xmm0,xmm3
100221af cvtps2pd xmm0,xmm1
100221bb sqrtsd xmm0,xmm0
100221c6 movss xmm3,DWORD PTR ds:0x101a1eec
100221d8 jbe 0x10022230
100221f6 divss xmm0,xmm1
1002223c addsd xmm0,QWORD PTR ds:0x101a1df8
10022244 cvtpd2ps xmm0,xmm0
10022248 movss DWORD PTR [edi+0x104],xmm0
1002225a comiss xmm0,DWORD PTR [edi+0x100]
10022261 jbe 0x100224d2
10022275 ucomiss xmm0,xmm1
1002227c jnp 0x100224d2
1002228e push 0x1
10022298 mov DWORD PTR [esp+0x4],0x3f800000
100222a7 call DWORD PTR ds:0x102230b4
100222ad fstp DWORD PTR [esp+0x14]
100222c0 call DWORD PTR ds:0x102230b4
100222cc fstp DWORD PTR [esp+0x10]
100222d8 ucomiss xmm0,DWORD PTR ds:0x101a1390
100222e3 jnp 0x100222f6
100222e5 ucomiss xmm0,DWORD PTR ds:0x101a1ea0
100222f0 jp 0x1002239b
10022303 cmp eax,0xfffffffd
1002231a addss xmm0,DWORD PTR ds:0x101a1390
10022334 je 0x10022310
1002233a push DWORD PTR ds:0x10226644
10022340 push 0x2
10022342 call DWORD PTR ds:0x10223000
1002235c call DWORD PTR ds:0x1022301c
10022373 call DWORD PTR ds:0x1022301c
10022384 call DWORD PTR ds:0x1022301c
1002238a push 0xa
1002238c call DWORD PTR ds:0x10223010
10022395 call DWORD PTR ds:0x10223004
100223ad call DWORD PTR ds:0x102230b4
100223c6 call DWORD PTR ds:0x102230b4
100223df push 0x2
100223f1 ucomiss xmm0,DWORD PTR ds:0x101a1380
100223fc jnp 0x1002240f
100223fe ucomiss xmm0,DWORD PTR ds:0x101a1ea0
10022409 jp 0x100224ac
1002241c cmp eax,0xfffffffd
1002242b addss xmm0,DWORD PTR ds:0x101a1390
10022445 je 0x10022421
1002244b push DWORD PTR ds:0x10226644
10022451 push 0x2
1002249b push 0xa
100224b8 addsd xmm0,QWORD PTR ds:0x101a1df8
100224c4 movss DWORD PTR [edi+0x100],xmm0
100224d6 comiss xmm0,DWORD PTR [edi+0x10c]
100224dd jbe 0x10022610
1002250c cvtps2pd xmm0,xmm2
10022515 sqrtsd xmm0,xmm0
10022524 comiss xmm0,DWORD PTR ds:0x101a1ee0
1002252b jbe 0x100225ef
10022531 mov esi,0x3
10022543 mov DWORD PTR [esp+0x4],0x40800000
10022552 call DWORD PTR ds:0x102230b4
1002256b call DWORD PTR ds:0x102230b4
10022575 push DWORD PTR ds:0x10226644
1002257f push 0x2
1002258d movss xmm0,DWORD PTR [eax+0x8]
100225a6 movss xmm0,DWORD PTR [eax+0xc]
100225bf movss xmm0,DWORD PTR [eax+0x10]
100225cf push 0x3c
100225e0 sub esi,0x1
100225e3 jne 0x10022540
100225f6 addsd xmm0,QWORD PTR ds:0x101a1e18
10022602 movss DWORD PTR [edi+0x10c],xmm0
10022614 comiss xmm0,DWORD PTR [edi+0x108]
1002261b jbe 0x1002265a
1002261d push 0x101aa610
1002262c cmp DWORD PTR [ecx+0x12c],eax
10022632 je 0x1002265a
10022634 push 0x101aa610
10022643 mov DWORD PTR [eax+0x248],0x0
10022650 mov DWORD PTR [eax+0x168],0x0
1002265f mov DWORD PTR [esp],0x0
10022666 call DWORD PTR [eax+0x8]
10022669 movss xmm0,DWORD PTR [esp+0x14]
10022672 movss DWORD PTR [esp],xmm0
10022682 ret
10022ce0 cmp DWORD PTR [eax+0x248],0x1
10022ce7 je 0x10022e4f
10022d01 movss xmm3,DWORD PTR ds:0x101aa97c
10022d25 subss xmm4,xmm0
10022d32 subss xmm2,xmm0
10022d3b subss xmm0,xmm1
10022d7a cvtps2pd xmm0,xmm1
10022d86 sqrtsd xmm0,xmm0
10022d91 movss xmm4,DWORD PTR ds:0x101a4718
10022d9c cvtsd2ss xmm2,xmm0
10022da5 jbe 0x10022e0d
10022db3 movss xmm2,DWORD PTR ds:0x101a1390
10022dc8 divss xmm0,xmm2
10022e0d cmp DWORD PTR [edi+0x248],0x2
10022e14 je 0x10022e25
10022e16 push 0x101aa624
10022e31 addsd xmm0,QWORD PTR ds:0x101a1e10
10022e3d movss DWORD PTR [esi+0x108],xmm0
10022e45 mov DWORD PTR [ecx+0x248],0x2
10022e54 ret
10022e70 cmp DWORD PTR [eax+0x248],0x2
10022e77 je 0x10022fd3
10022e8e movss xmm1,DWORD PTR ds:0x101aa97c
10022eb0 addss xmm0,DWORD PTR [ecx+0x28]
10022eb9 addss xmm3,DWORD PTR [ecx+0x20]
10022ebe addss xmm2,DWORD PTR [ecx+0x24]
10022efe cvtps2pd xmm0,xmm1
10022f0a sqrtsd xmm0,xmm0
10022f15 movss xmm4,DWORD PTR ds:0x101a4718
10022f29 jbe 0x10022f91
10022f4c divss xmm0,xmm2
10022f91 cmp DWORD PTR [edi+0x248],0x1
10022f98 je 0x10022fa9
10022f9a push 0x101aa618
10022fb5 addsd xmm0,QWORD PTR ds:0x101a1e48
10022fc1 movss DWORD PTR [esi+0x108],xmm0
10022fc9 mov DWORD PTR [ecx+0x248],0x1
10022fd8 ret
10023330 ret 0x0
100e6799 push 0xffffffff
100e679b push 0x101daf48
100e67a5 call DWORD PTR ds:0x10223074
100e67b2 mov ds:0x10226644,eax
1000e7d5 call DWORD PTR ds:0x1022309c
1000e7df ret 0xc
10119784 jmp DWORD PTR ds:0x10222ffc
10119320 jmp DWORD PTR ds:0x10222f94
1000e659 addss xmm3,DWORD PTR ds:0x101a1dcc
1000e66f mulss xmm4,DWORD PTR ds:0x101a1dcc
1000e6e8 call DWORD PTR [edx+0x11c]
1000e723 ret 0x4
''')
direct_text='''10021c56 1000eda0
10021c6d 1000e7c0
10021c80 1000e7c0
10021c96 101186b0
10021d2b 1011a8a0
10021d42 10119810
10021d5a 101186b0
10021d71 10119780
10021d87 10119780
10021dd0 10023330
10021df7 10023330
10021e11 10119780
10021e23 10119780
10021e6d 10023330
10021e87 10119780
10021e99 10119780
10021ee3 10023330
10021efd 10119780
10021f13 10119780
10021f5d 10023330
10021f84 10023330
1002201e 1000eb70
10022047 1000eb70
1002206c 10119320
1002211a 1016be90
100221c1 1016be90
10022290 1000e7c0
100222fb 10119780
10022329 10119780
100223e1 1000e7c0
10022414 10119780
1002243a 10119780
1002251b 1016be90
10022624 1000e9b0
1002263b 10023130
10022677 1000e5f0
10022cf1 10119320
10022d8c 1016be90
10022e1d 10023130
10022e81 10119320
10022f10 1016be90
10022fa1 10023130'''
direct={int(a,16):int(d,16)for a,d in (l.split()for l in direct_text.splitlines())}
for a,d in direct.items():rel(a,d);at(a,f'call {hex(d)}')
for a,t in expected.items():at(a,t)
primary_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
actual={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in primary_ranges)}
assert actual==direct and raw(0x10023330,3)==b'\xc2\x00\x00'
# The fixed-window consumer has no read of its sole formal stack argument.
assert not any('[ebp+0x8]'in t for a,t in ins.items()if 0x1000e5f0<=a<=0x1000e723)
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,fl=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert (ty,off,n,fl,string(nm))==(f['type_id'],int(f['offset'],16),f['count'],f['flags'],f['name']);fields[f['name']]=off
assert len(fields)==14 and fields['frags']==0x168 and fields['message']==0x1d8
for i,f in enumerate(e['boat_save_fields']):
 ty,nm,off,n,fl=struct.unpack('<IIIhH',raw(0x10211fc0+16*i,16));assert (ty,off,n,fl,string(nm))==(15,0x100+4*i,1,0,'boattime'+str(i+1));assert (ty,off,n,fl,string(nm))==(f['type_id'],int(f['offset'],16),f['count'],f['flags'],f['name'])
v=e['vtables'][0];assert int(v['address'],16)==0x101a7eb8
assert {int(x['offset'],16):int(x['target'],16)for x in v['slots']}=={4:0x10017110,8:0x1000e1f0,0x2c:0x100231b0,0x30:0x10022ff0,0x11c:0x10022c30}
for x in v['slots']:assert struct.unpack('<I',raw(0x101a7eb8+int(x['offset'],16),4))[0]==int(x['target'],16)
col=struct.unpack('<I',raw(0x101a7eb4,4))[0];typ=struct.unpack('<I',raw(col+12,4))[0];assert string(typ+8)=='.?AVCBoat@@'
for x in e['literals']:assert string(int(x['address'],16))==x['value']
assert [x['value']for x in e['literals']]==['boat_exit','idle','row_forward','row_backwards',"Кн. 'USE' - сойти на %s",'Кнопка USE - причалить','Ripple']
constant_expected={0x101a1390:('f',1),0x101a1380:('f',2),0x101a1ea0:('f',3),0x101a1f60:('f',-2),0x101a1de8:('f',.85),0x101a4718:('f',70),0x101a1eec:('f',20),0x101a1ee0:('f',10),0x101aa97c:('f',2.5),0x101a1df8:('d',.1),0x101a1e18:('d',.25),0x101a1e10:('d',.2),0x101a1e48:('d',.5)}
assert len(e['constants'])==len(constant_expected)
for x in e['constants']:
 a=int(x['address'],16);fmt,value=constant_expected[a];assert x['format']==fmt;bs=raw(a,struct.calcsize(fmt));assert bs==struct.pack('<'+fmt,value) and struct.unpack('<'+fmt,bs)[0]==x['value']
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];erv=struct.unpack_from('<I',blob,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+4*oi,4))[0]
 if f'{fr+0x10000000:08x}'in e['primary']:found.append(dict(name=string(0x10000000+nr),entry=hex(fr+0x10000000),ordinal=ob+oi))
assert found==e['exports']==[dict(name='?BoatThink@CBoat@@QAEXXZ',entry='0x10021c40',ordinal=24)]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert [n['address'][2:]for n in notes]==e['primary']
for n in notes:assert all((R/p).is_file()for p in n['evidence_paths'])
print(f'PASS CBoat motion:4 new full bodies;16 C/17 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(actual)} primary direct calls,5 vslots,14 entvars+4 timer descriptors,13 FP constants,export24,Ripple registration. Input/client/CRT/runtime remain open.')

