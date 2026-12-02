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

assert e['primary']=='10084ce0 10083850 10084c20 10085700 100839c0 10084880 10083600 100857f0'.split()
assert not e['target_executed'] and len(e['ranges'])==len(e['source_c'])==14
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10084ce9 cmp DWORD PTR [esi+0x128],0x0
10084cf0 jne 0x1008528c
10084cf6 cmp DWORD PTR [esi+0x140],0x0
10084cfd jne 0x1008528c
10084d0c cmp DWORD PTR [eax+0x1c4],0x3
10084d13 jne 0x10084d77
10084d1e comiss xmm0,DWORD PTR [esi+0x1b0]
10084d25 jbe 0x1008528c
10084d40 push 0xb
10084d44 push 0x5
10084d4c call DWORD PTR [eax+0x190]
10084d5e addsd xmm0,QWORD PTR ds:0x101a1e18
10084d6a movss DWORD PTR [esi+0x1b0],xmm0
10084d77 cmp DWORD PTR [esi+0x1e4],0x0
10084d7e jg 0x10084d96
10084d80 cmp DWORD PTR [esi+0x1b8],0x0
10084d87 jne 0x10084d15
10084d8b call DWORD PTR [eax+0x1c0]
10084da3 push 0x1
10084da5 push DWORD PTR [esi+0x1fc]
10084e17 addss xmm5,xmm1
10084e23 addss xmm4,xmm2
10084e27 addss xmm6,xmm3
10084e2b addss xmm5,xmm7
10084e2f addss xmm4,DWORD PTR [ebp-0x8]
10084e34 addss xmm6,DWORD PTR [ebp-0x4]
10084e73 mov eax,DWORD PTR [esi+0x4]
10084e82 movss xmm5,DWORD PTR [eax+0x178]
10084e92 addss xmm5,DWORD PTR [eax+0x8]
10084ea8 addss xmm5,xmm3
10084ebd addss xmm5,DWORD PTR [ebp-0x8]
10084edd movss xmm0,DWORD PTR [eax+0x54]
10084efd push DWORD PTR [eax+0x20c]
10084f03 push 0x0
10084f05 push DWORD PTR ds:0x10226490
10084f0b push 0x1
10084f0d call DWORD PTR ds:0x10223000
10084f13 mov eax,DWORD PTR [esi+0x4]
10084f1c call DWORD PTR ds:0x10223064
10084f23 call DWORD PTR ds:0x10223010
10084f29 push 0x101ab5e4
10084f2e call DWORD PTR ds:0x10223020
10084f34 push 0x1
10084f36 call DWORD PTR ds:0x10223008
10084f3c push 0x101add8c
10084f41 call DWORD PTR ds:0x10223020
10084f47 push 0x0
10084f49 call DWORD PTR ds:0x10223010
10084f52 call DWORD PTR ds:0x10223004
10084f5e cmp BYTE PTR [eax+0x21ea],0x0
10084f65 jne 0x10084f6d
10084f67 dec DWORD PTR [esi+0x1e4]
10084f88 call DWORD PTR [eax+0x228]
10084f94 push 0x0
10084f96 push 0x101be464
10084fa0 push 0x2
10084fa2 push 0x0
10084fa4 call DWORD PTR ds:0x102230b0
10084fb0 je 0x10084fe5
10084fb5 je 0x10084fc9
10084fba jne 0x1008500a
10084fbf mov DWORD PTR [esp+0x8],0xbf800000
10084fcc mov DWORD PTR [esp+0x8],0x3f800000
10084fd4 mov DWORD PTR [esp+0x4],0x3f800000
10084fdc mov DWORD PTR [esp],0xbf800000
10084fe8 mov DWORD PTR [esp+0x8],0x3f800000
10084ff0 mov DWORD PTR [esp+0x4],0x3f800000
10084ff8 mov DWORD PTR [esp],0x3f800000
1008501b test DWORD PTR [eax+0x1a8],0x4000
10085025 je 0x10085034
10085052 mov DWORD PTR [esp+0xc],0x40000000
1008508b push 0xa
1008508f push 0x4
10085099 push 0x5
100850a9 or DWORD PTR [eax+0x118],0x2
100850c8 addss xmm2,DWORD PTR [eax+0x74]
100850cd addss xmm1,DWORD PTR [eax+0x78]
100850d2 addss xmm0,DWORD PTR [eax+0x7c]
100850fe call DWORD PTR [eax+0x228]
1008510e mov DWORD PTR [esp],0x3e31d0d4
1008511b movss xmm0,DWORD PTR [esi+0x198]
10085123 addss xmm0,DWORD PTR [esi+0x19c]
1008512b movss DWORD PTR [esi+0x19c],xmm0
10085145 addsd xmm0,QWORD PTR ds:0x101a1e28
10085151 movss DWORD PTR [esi+0x1a0],xmm0
10085159 push DWORD PTR [eax+0x2288]
1008515f push DWORD PTR [eax+0x4]
10085162 cvttss2si eax,DWORD PTR ds:0x10226858
1008516b mov eax,DWORD PTR [esi+0x18c]
10085171 push 0x2
10085173 push 0x3
1008517a mov DWORD PTR [esp+0xc],0x46000000
10085187 mov eax,DWORD PTR [esi+0x190]
10085190 mov eax,DWORD PTR [esi+0x194]
100851c2 push 0x1
100851df mov ecx,DWORD PTR [esi+0x160]
100851e5 push eax
100851eb push 0x64
100851ed push 0x0
100851fb mov DWORD PTR [esp+0x4],0x3f4ccccd
10085203 mov DWORD PTR [esp],0x3f800000
1008520a push 0x101be37c
1008520f push 0x1
10085222 add esp,0x18
10085225 mov DWORD PTR [esp],0x40400000
10085237 mov DWORD PTR [eax+0x2298],0x1
10085253 addsd xmm0,QWORD PTR ds:0x101a1e10
1008525f movss DWORD PTR [eax+0x22a0],xmm0
10085267 inc DWORD PTR [esi+0x1f8]
1008526d cmp DWORD PTR [esi+0x1f8],0x3
10085274 jge 0x1008528c
1008527b mov DWORD PTR [esp],0x3cdd2f1b
10085282 call DWORD PTR [eax+0x8]
10085285 mov DWORD PTR [esi+0x78],0x10084ce0
1008489d ja 0x10084ac3
100848ae ja 0x10084ac3
100848ce cmp DWORD PTR [edi+0x1f8],0x3
100848d5 jl 0x100848e1
100848d7 mov DWORD PTR [edi+0x1f8],0x0
100848e8 jg 0x10084974
100848f7 jne 0x10084904
100848f9 call DWORD PTR [eax+0x1c0]
10084911 push 0xb
10084915 push 0x5
10084933 addsd xmm0,QWORD PTR ds:0x101a1e68
1008493f movss DWORD PTR [edi+0x1d0],xmm0
10084947 movss DWORD PTR [edi+0x1cc],xmm0
1008495b addsd xmm0,QWORD PTR ds:0x101a1e68
10084967 movss DWORD PTR [edi+0x1d8],xmm0
1008497b mov esi,DWORD PTR [eax+0x2814]
1008499c call DWORD PTR [eax+0x228]
100849ca push DWORD PTR [edi+0x168]
10084a0f lea eax,[ebp-0x18]
10084a12 push eax
10084a13 lea eax,[ecx+0x8]
10084a16 push eax
10084a17 movzx eax,WORD PTR ds:0x10231f50
10084a2f cmp esi,0x1
10084a32 setne al
10084a36 call DWORD PTR ds:0x10223134
10084a3c add esp,0x30
10084a4b movsd xmm1,QWORD PTR ds:0x101b0a10
10084a63 movss DWORD PTR [edi+0x1cc],xmm0
10084a7f movss DWORD PTR [edi+0x1d0],xmm0
10084a9b movss DWORD PTR [edi+0x1d4],xmm0
10084aaf addsd xmm0,QWORD PTR ds:0x101b9400
10084abb movss DWORD PTR [edi+0x1d8],xmm0
10084c37 ja 0x10084cd4
10084c48 ja 0x10084cd4
10084c60 cmp BYTE PTR [esi+0x178],0x0
10084c69 mov ecx,DWORD PTR [esi+0x160]
10084c70 mov DWORD PTR [esp],0x3e99999a
10084c79 call DWORD PTR [eax+0x8]
10084c84 push 0x101be458
10084c89 mov DWORD PTR [eax+0x78],0x100f9790
10084ca3 push 0x15
10084cb4 addss xmm0,DWORD PTR ds:0x101a1390
10084cbc movss DWORD PTR [esi+0x1d8],xmm0
10084cc4 movss DWORD PTR [esi+0x1d0],xmm0
10084ccc movss DWORD PTR [esi+0x1cc],xmm0
1008571b ja 0x100857b6
1008572c ja 0x100857b6
1008573d ja 0x100857b6
10085757 test BYTE PTR [eax+0x22b0],0x40
10085760 push 0x101aec8c
10085765 call DWORD PTR ds:0x1022302c
10085776 ucomiss xmm0,DWORD PTR ds:0x101a1370
1008577e test ah,0x44
10085781 jp 0x1008578c
1008578a jne 0x100857b6
10085794 sete al
10085799 mov BYTE PTR [esi+0x178],al
100857a5 call DWORD PTR [eax+0x12c]
100857b0 call DWORD PTR [eax+0x130]
10083867 ja 0x10083930
10083878 ja 0x10083930
10083889 ja 0x10083930
100838b2 push 0x257
100838c2 cmp eax,0x32
100838c5 jne 0x10083930
100838c7 push 0x2
100838e3 cmp DWORD PTR [esi+0x1e4],eax
100838eb push eax
100838f2 push 0x14
100838fc cmp DWORD PTR [esi+0x1e4],0x0
1008390d push 0x13
10083917 cmp DWORD PTR [esi+0x1e4],0x0
10083928 push 0x12
100839c7 push 0x3
100839cb call DWORD PTR [eax+0x198]
100839e4 addsd xmm0,QWORD PTR ds:0x101a1e48
100839f0 movss DWORD PTR [eax+0x308],xmm0
1008360e call DWORD PTR ds:0x10222f9c
10083618 lea esi,[eax+0x80]
10083621 mov ecx,DWORD PTR [esi+0x20c]
1008362b mov eax,DWORD PTR [ecx+0x7c]
10083630 jne 0x10083659
10083632 push 0x200
10083638 call DWORD PTR ds:0x10223044
10083646 je 0x10083654
10083648 mov DWORD PTR [eax],0x101be1a4
1008364e mov DWORD PTR [eax+0x4],esi
10083654 xor eax,eax
10083656 mov DWORD PTR [eax+0x4],esi
1011f68b fadd DWORD PTR [ebp+0x8]
1011f691 fstp DWORD PTR [ebp+0x8]
1011f699 movss DWORD PTR [esi+0x58],xmm0
1011f69e movss DWORD PTR [eax+0x104],xmm0
1011f6a8 ret 0x4
1011ab25 fld DWORD PTR [eax]
1000e1fa push 0x0
1000e202 call DWORD PTR [eax+0x4]
1000e206 ret 0x4
100e0201 addss xmm2,DWORD PTR [eax+0x8]
100e0206 addss xmm1,DWORD PTR [eax+0xc]
100e020b addss xmm0,DWORD PTR [eax+0x10]
100e0228 ret 0x4
''')
for a,t in expected.items():at(a,t)
calls={0x10084eef:0x1011cf70,0x10084f74:0x10119320,0x10084f9b:0x100ea240,0x10085005:0x100f91b0,0x1008506c:0x10119de0,0x1008509b:0x100f2a50,0x100850ea:0x10119320,0x10085116:0x100dfea0,0x100851e6:0x10088ca0,0x10085217:0x100fc9f0,0x1008522c:0x100f9100,0x10084988:0x10119320,0x10084a41:0x10084ce0,0x10084c96:0x100ea240,0x1011f686:0x1011ab20}
for a,d in calls.items():rel(a,d)
rel(0x100857f0,0x10083600,0xe9)
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
assert [q['value']for q in e['constants']]==[40.,200.,220.,20.,80.,2.,f32(.1),5.,.25,f32(.15),32.,1.,0.,.25,.35,.2,.8,.55,.6,.5]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['aurora/gunsmoke.aur','models/weapons/vp70/v_vp70.mdl','vp70_shoot','weapons/vp70/vp70_fire.wav','vp70_melee','ironsights_toggle']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [(x['vptr'],x['name'])for x in e['rtti']]==[('0x101be1a4','.?AVCVP70@@'),('0x101a4da8','.?AVCBasePlayer@@')]
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']
tables={0x101be1a4:{8:0x1011f680,0x12c:0x10083cd0,0x130:0x10083a00,0x14c:0x100839c0,0x190:0x1011e4a0,0x198:0x1011f5d0,0x1a4:0x10084880,0x1a8:0x10084c20,0x1ac:0x10085700,0x1c0:0x10084ad0},0x101a4da8:{4:0x10017110,8:0x1000e1f0,0x228:0x100e01e0}}
assert {int(t['address'],16):{int(x['offset'],16):int(x['target'],16)for x in t['slots']}for t in e['vtables']}==tables
for vp,slots in tables.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
fields={}
for q in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert string(nm)==q['name'];fields[q['table'],off]=q['name']
assert fields['WEAPON',0x198]=='m_flKickPerShot' and fields['WEAPON',0x18c]=='m_AccuracyVector' and fields['PLAYER',0x22b0]=='m_afButtonPressed' and fields['PLAYER',0x21ea]=='m_bInfiniteAmmo'
# Decode PE exports independently of capture's directory record, including name and ordinal.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,ft,ntab,ot=ex[5:];exports=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+ntab+4*i,4))[0];ix=struct.unpack('<H',raw(base+ot+2*i,2))[0];va=base+struct.unpack('<I',raw(base+ft+4*ix,4))[0]
 if f'{va:08x}'in e['primary']:exports.append(dict(name=string(base+nr),entry=hex(va),ordinal=ob+ix))
assert exports==e['exports']==[dict(name='?Shoot@CVP70@@QAEXXZ',entry='0x10084ce0',ordinal=269),dict(name='weapon_vp70',entry='0x100857f0',ordinal=840)]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,name in {0x10222f94:'pfnMakeVectors',0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x10223020:'pfnWriteString',0x1022302c:'pfnCVarGetFloat',0x10223064:'pfnIndexOfEdict',0x102230b0:'pfnRandomLong',0x10223134:'pfnPlaybackEvent'}.items():assert api[(a-0x10222f48)//4]==name
assert {k:((f&0x44).bit_count()%2==0)for k,f in [('zero',0x40),('less',1),('greater',0),('NaN',0x45)]}==dict(zero=False,less=True,greater=True,NaN=True)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==8 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS VP70: 8 primary (7 new+1 refined),6 support;14 C/14 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(calls)} direct calls+factory jump;constants,RTTI,vtable,exports,fields,ABI/protocol/FP gates checked. Static only.')

