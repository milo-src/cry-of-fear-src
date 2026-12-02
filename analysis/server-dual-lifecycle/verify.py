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

assert e['primary']=='10031ca0 10031e90 10032070 10032150 10032240 10036610 10036e00 10038d50'.split()
assert not e['target_executed'] and len(e['ranges'])==16 and len(e['source_c'])==16
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10031cb5 test eax,0x40000
10031cba jne 0x10031dc0
10031cc0 test eax,0x200
10031cc5 je 0x10031dc0
10031cd1 mov bl,BYTE PTR [ebp+0x8]
10031cd8 movss xmm0,DWORD PTR [esi+0x1cc]
10031ce2 movss xmm0,DWORD PTR [esi+0x1d0]
10031cea comiss xmm0,DWORD PTR [eax]
10031ced ja 0x10031dbf
10031cf6 push 0x64
10031cf8 push 0x0
10031cfd mov DWORD PTR [esp+0x4],0x3f4ccccd
10031d05 mov DWORD PTR [esp],0x3f800000
10031d0c push 0x101a8cbc
10031d11 push 0x1
10031d13 push DWORD PTR [eax+0x20c]
10031d24 xor eax,eax
10031d29 cmp DWORD PTR [ecx+0x1ea8],eax
10031d2f sete al
10031d32 mov DWORD PTR [ecx+0x1ea8],eax
10031d3a je 0x10031d50
10031d3c push 0x3
10031d3e push DWORD PTR [esi+0x160]
10031d44 mov ecx,0x102118c0
10031d54 push 0x0
10031d56 push 0x1
10031d58 push 0x3
10031d5a call DWORD PTR [eax+0x198]
10031d66 cmp DWORD PTR [eax+0x1ea8],0x0
10031d6d mov ecx,DWORD PTR [eax+0x5d0]
10031d75 test cl,0x8
10031d78 jne 0x10031d8d
10031d7a or ecx,0x8
10031d7f test cl,0x8
10031d82 je 0x10031d8d
10031d84 and ecx,0xfffffff7
10031d87 mov DWORD PTR [eax+0x5d0],ecx
10031d96 cvtps2pd xmm0,xmm0
10031d99 addsd xmm0,QWORD PTR ds:0x101a1e48
10031da1 cvtpd2ps xmm0,xmm0
10031daa movss DWORD PTR [esi+0x1cc],xmm0
10031db4 ret 0x4
10031db7 movss DWORD PTR [esi+0x1d0],xmm0
10031dc2 ret 0x4
10031e96 mov ecx,DWORD PTR [eax]
10031e9d add ecx,DWORD PTR [eax+0x98]
10031ea6 mov DWORD PTR [eax+0x18],ecx
10031ea9 mov DWORD PTR [eax+0x8],0x0
10031eb0 mov DWORD PTR [eax+0xc],0xffffffff
10031eb7 mov DWORD PTR [eax+0x10],0x0
10031ebe mov DWORD PTR [eax+0x14],0xffffffff
10031ec5 mov DWORD PTR [eax+0x1c],0xffffffff
10031ecc mov DWORD PTR [eax],0x2
10031ed2 mov DWORD PTR [eax+0x4],0x0
10031ed9 mov DWORD PTR [eax+0x20],0xf
10031ee0 mov DWORD PTR [eax+0x28],0x1
10031ee7 mov DWORD PTR [eax+0x24],0x2
10031eee mov eax,0x1
10031ef4 ret 0x4
10032076 dec eax
10032077 cmp eax,0x14
1003207a ja 0x10032108
10032080 movzx eax,BYTE PTR [eax+0x10032138]
10032087 jmp DWORD PTR [eax*4+0x10032110]
1003208e cmp BYTE PTR [ebp+0xc],0x0
10032092 mov eax,DWORD PTR [ebp+0x10]
10032095 je 0x100320a7
10032097 cmp DWORD PTR [eax+0x5dc],0x0
1003209e je 0x100320d9
100320a0 mov eax,0xe
100320a7 cmp DWORD PTR [eax+0x5e0],0x0
100320ae jmp 0x1003209e
100320b0 mov eax,0x6
100320b7 cmp BYTE PTR [ebp+0xc],0x0
100320be je 0x100320d0
100320c0 cmp DWORD PTR [eax+0x5dc],0x0
100320c7 je 0x100320d9
100320c9 mov eax,0xc
100320d0 cmp DWORD PTR [eax+0x5e0],0x0
100320d7 jne 0x100320c9
100320d9 mov eax,0xf
100320e0 mov eax,0x7
100320e7 mov ecx,DWORD PTR [ebp+0x10]
100320ea push 0xd
100320f3 je 0x10032108
100320f8 cmp DWORD PTR [eax+0x248],0x1
100320ff je 0x100320a0
10032101 mov eax,0xb
10032108 or eax,0xffffffff
10032156 dec eax
10032157 cmp eax,0x14
1003215a ja 0x100321f6
10032160 movzx eax,BYTE PTR [eax+0x10032228]
10032167 jmp DWORD PTR [eax*4+0x100321fc]
1003216e mov eax,0x5
10032175 cmp BYTE PTR [ebp+0xc],0x0
1003217c je 0x10032187
1003217e cmp DWORD PTR [eax+0x5dc],0x0
10032187 cmp DWORD PTR [eax+0x5e0],0x0
1003218e je 0x100321ef
10032190 mov eax,0xc
10032197 mov eax,0x1
1003219e cmp BYTE PTR [ebp+0xc],0x0
100321a5 je 0x100321b7
100321a7 cmp DWORD PTR [eax+0x5dc],0x0
100321ae je 0x100321c0
100321b0 mov eax,0xb
100321b7 cmp DWORD PTR [eax+0x5e0],0x0
100321be jne 0x100321b0
100321c0 mov eax,0xe
100321c7 mov eax,0x6
100321ce mov ecx,DWORD PTR [ebp+0x10]
100321d1 push 0xd
100321da je 0x100321f6
100321df cmp DWORD PTR [eax+0x248],0x1
100321e6 je 0x100321ef
100321e8 mov eax,0xa
100321ef mov eax,0xd
100321f6 or eax,0xffffffff
10032246 dec eax
10032247 cmp eax,0x14
1003224a ja 0x100322e6
10032250 movzx eax,BYTE PTR [eax+0x10032314]
10032257 jmp DWORD PTR [eax*4+0x100322ec]
1003225e mov eax,0x4
10032265 cmp BYTE PTR [ebp+0xc],0x0
1003226c je 0x1003227e
1003226e cmp DWORD PTR [eax+0x5dc],0x0
10032275 je 0x10032287
10032277 mov eax,0xa
1003227e cmp DWORD PTR [eax+0x5e0],0x0
10032285 jne 0x10032277
10032287 mov eax,0xb
1003228e cmp BYTE PTR [ebp+0xc],0x0
10032295 je 0x100322a7
10032297 cmp DWORD PTR [eax+0x5dc],0x0
1003229e je 0x100322b0
100322a0 mov eax,0xa
100322a7 cmp DWORD PTR [eax+0x5e0],0x0
100322ae jne 0x10032277
100322b0 mov eax,0xd
100322b7 mov eax,0x5
100322be mov ecx,DWORD PTR [ebp+0x10]
100322c1 push 0xd
100322ca je 0x100322e6
100322cf cmp DWORD PTR [eax+0x248],0x1
100322d6 je 0x100322df
100322d8 mov eax,0x9
100322df mov eax,0xc
100322e6 or eax,0xffffffff
10036610 xor eax,eax
10036612 ret
10036e0d mov DWORD PTR [esp],0x3db27eb6
10036e14 push eax
10036e15 mov ecx,DWORD PTR [esi+0x160]
10036e2d comiss xmm0,DWORD PTR [eax]
10036e30 ja 0x10036fb5
10036e36 cmp DWORD PTR [esi+0x128],0x0
10036e3d jne 0x10036fb5
10036e43 cmp DWORD PTR [esi+0x140],0x0
10036e4a jne 0x10036fb5
10036e50 cmp DWORD PTR ds:0x102119d0,0x0
10036e57 jne 0x10036fb5
10036e6a fstp DWORD PTR [ebp-0x4]
10036e6d comiss xmm0,DWORD PTR [ebp-0x4]
10036e71 ja 0x10036fb5
10036e7c movss xmm0,DWORD PTR [esi+0x1cc]
10036e84 movss xmm1,DWORD PTR [eax]
10036e8b ja 0x10036fb5
10036e91 movss xmm0,DWORD PTR [esi+0x1d0]
10036e9c ja 0x10036fb5
10036ea2 mov eax,DWORD PTR [esi+0x200]
10036eac ja 0x10036fb5
10036eb2 movzx eax,BYTE PTR [eax+0x10036fe0]
10036eb9 jmp DWORD PTR [eax*4+0x10036fbc]
10036ec0 push 0x0
10036ec2 push 0x1
10036ec4 push 0x0
10036ecc push 0x0
10036ece push 0x1
10036edc cmp DWORD PTR [eax+0x1e98],0x0
10036ee3 je 0x10036eeb
10036ee5 push 0x5
10036ee7 call edx
10036ee9 jmp 0x10036f41
10036eeb push 0x0
10036ef5 push 0x0
10036ef7 push 0x1
10036f05 cmp DWORD PTR [eax+0x5e0],0x0
10036f0c jne 0x10036eeb
10036f0e push 0x1
10036f14 push 0x0
10036f16 push 0x1
10036f18 push 0x5
10036f20 push 0x0
10036f22 push 0x1
10036f24 push 0x2
10036f26 call DWORD PTR [eax+0x198]
10036f30 ret
10036f31 push 0x0
10036f33 push 0x1
10036f35 push 0xf
10036f3b call DWORD PTR [eax+0x198]
10036f4a push DWORD PTR [eax+0x21c]
10036f53 push DWORD PTR [eax+0x20c]
10036f59 call DWORD PTR ds:0x10223070
10036f5f add esp,0x4
10036f62 push eax
10036f6d add esp,0x8
10036f70 fadd DWORD PTR [eax]
10036f72 fstp DWORD PTR [esi+0x1d8]
10036f7c ret
10036f83 push 0xd
10036f8c je 0x10036fb5
10036f93 push 0x0
10036f95 push 0x1
10036f9f cmp DWORD PTR [eax+0x248],0x1
10036fa6 jne 0x10036fb1
10036fa8 push 0x5
10036fb0 ret
10036fb1 push 0x2
10036fb9 ret
10034480 mov eax,DWORD PTR [ecx+0x204]
1003449a push 0x1
10035800 mov eax,DWORD PTR [ecx+0x200]
1003581a push 0x0
1002f1b0 jne 0x1002f1d9
1002f1b2 push 0x220
1002f1c8 mov DWORD PTR [eax],0x101ad704
1002f1ce mov DWORD PTR [eax+0x4],esi
1002f1d4 xor eax,eax
1002f1d6 mov DWORD PTR [eax+0x4],esi
100dfebe ret 0x8
1000f39d cmp eax,DWORD PTR [ecx+0xa4]
1000f3a3 jge 0x1000f3d4
1000f3ab imul eax,eax,0xb0
1000f3c4 divss xmm0,DWORD PTR [edx+ecx*1+0x20]
1000f3cf fld DWORD PTR [ebp+0x8]
1000f3d4 fldz
''')
for a,t in expected.items():at(a,t)
calls={0x10031d19:0x100fc9f0,0x10031d49:0x10038f10,0x100320ec:0x100e0310,0x100321d3:0x100e0310,0x100322c3:0x100e0310,0x10036e1b:0x100dfea0,0x10036e5d:0x1011ab20,0x10036f63:0x1000f390,0x10036f85:0x100e0310,0x1003449c:0x10031ca0,0x1003581c:0x10031ca0}
for a,d in calls.items():rel(a,d)
rel(0x10038d50,0x1002f180,0xe9)
assert e['constants']==[dict(address='0x101a1e48',format='<d',value=.5)] and struct.unpack('<d',raw(0x101a1e48,8))[0]==.5
assert e['literals']==[dict(address='0x101a8cbc',value='items/flashlight1.wav')] and string(0x101a8cbc)=='items/flashlight1.wav'
groups={
 'selector_A':{0x100320b0:[1,10],0x1003208e:[3],0x100320d9:[6,19],0x100320b7:[7],0x100320c9:[12],0x100320e7:[13],0x100320e0:[16],0x100320a0:[21]},
 'selector_B':{0x1003216e:[1],0x10032175:[3],0x100321c0:[6,19],0x1003219e:[7],0x10032197:[10],0x100321b0:[12],0x100321ce:[13],0x100321c7:[16],0x100321ef:[21]},
 'selector_C':{0x1003225e:[1],0x10032265:[3],0x100322b0:[6,19],0x1003228e:[7],0x100322b7:[10,16],0x10032277:[12],0x100322be:[13],0x100322df:[21]},
 'idle':{0x10036ec0:[1,12,19,21],0x10036ec8:[2],0x10036ef1:[3,7],0x10036f41:[5,14],0x10036f14:[6],0x10036f1c:[10],0x10036f7d:[13],0x10036f31:[16]}}
defaults={'selector_A':0x10032108,'selector_B':0x100321f6,'selector_C':0x100322e6,'idle':0x10036fb5}
for q in e['switches']:
 targets=struct.unpack('<'+str(len(q['targets']))+'I',raw(int(q['address'],16),4*len(q['targets'])));ids=raw(int(q['remap_address'],16),21)
 assert list(map(hex,targets))==q['targets'] and list(ids)==q['indices'];assert [hex(targets[x])for x in ids]==q['id_targets']
 if q['label']in groups:
  expect=[defaults[q['label']]]*21
  for atv,nums in groups[q['label']].items():
   for num in nums:expect[num-1]=atv
  assert list(map(hex,expect))==q['id_targets'],q['label']
 else:assert q['id_targets'][0]==hex(0x1003449a if q['label']=='primary_route'else 0x1003581a)
tables={0x101ad704:{0x13c:0x10031e90,0x198:0x1011f5d0,0x1a4:0x10034480,0x1a8:0x10035800,0x1c4:0x10036e00,0x1d0:0x10036610}}
assert {int(t['address'],16):{int(x['offset'],16):int(x['target'],16)for x in t['slots']}for t in e['vtables']}==tables
for vp,slots in tables.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
assert [(x['vptr'],x['name'])for x in e['rtti']]==[('0x101ad704','.?AVCDualWeapon@@')]
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,ft,ntab,ot=ex[5:];exports=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+ntab+4*i,4))[0];ix=struct.unpack('<H',raw(base+ot+2*i,2))[0];va=base+struct.unpack('<I',raw(base+ft+4*ix,4))[0]
 if f'{va:08x}'in e['primary']:exports.append(dict(name=string(base+nr),entry=hex(va),ordinal=ob+ix))
assert exports==e['exports']==[dict(name='weapon_dualweapon',entry='0x10038d50',ordinal=816)]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert api[(0x10223070-0x10222f48)//4]=='pfnGetModelPtr'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==8 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS dual lifecycle:8 primary+8 full support;16 C/16 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(calls)} direct calls+1 export jump;RTTI,6 vslots,6 switch tables,ABI/FP/order verified. Static only.')

