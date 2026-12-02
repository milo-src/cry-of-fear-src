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

assert e['primary']=='100853f0 10085570 10085660 100857d0 10083660 100836c0 10084860 100853c0 100857e0'.split()
assert not e['target_executed'] and len(e['ranges'])==13 and len(e['source_c'])==12
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100853fa mov DWORD PTR [esp],0x40800000
10085403 call DWORD PTR [eax+0x8]
1008540a push 0x0
1008540c push 0x1
1008540e push 0x16
10085410 mov DWORD PTR [esi+0x78],0x10085660
10085417 call DWORD PTR [eax+0x198]
1008541d push 0xf
1008541f push 0xa
10085421 mov DWORD PTR [esi+0x148],0x0
1008542b call DWORD PTR ds:0x102230b0
10085431 mov DWORD PTR [esi+0x144],eax
1008543d mov DWORD PTR [esp+0x4],0x447a0000
10085445 mov DWORD PTR [esp],0x40000000
10085455 mov DWORD PTR [esp+0x4],0x42c80000
1008545d mov DWORD PTR [esp],0x41400000
1008546d mov DWORD PTR [ebp-0xc],0x437f0000
10085477 mov DWORD PTR [ebp-0x8],0x0
1008547e mov DWORD PTR [ebp-0x4],0x0
10085485 push 0x0
10085487 push 0x7d
1008548c mov DWORD PTR [esp+0x4],0x0
10085494 mov DWORD PTR [esp],0x40000000
100854b0 mov ecx,0x101aeab4
100854b8 push 0x0
100854ba mov DWORD PTR [eax+0x260],0x41200000
100854c9 sub ecx,DWORD PTR [eax+0x98]
100854cf push ecx
100854d0 mov ecx,DWORD PTR [esi+0x160]
100854db push 0x2
100854dd push 0x0
100854df call DWORD PTR ds:0x102230b0
100854eb je 0x10085530
100854f0 je 0x10085513
100854f5 jne 0x10085564
100854f9 push eax
1008550c push 0x101aeb0c
10085529 push 0x101aeae4
10085546 push 0x101aeabc
10085551 push 0x2
10085561 add esp,0x1c
10085579 push 0xff
10085581 mov DWORD PTR [ebp-0xc],0x43000000
1008558a mov DWORD PTR [ebp-0x8],0x43000000
10085594 mov DWORD PTR [ebp-0x4],0x43000000
1008559b mov DWORD PTR [esp+0x4],0x0
100855a3 mov DWORD PTR [esp],0x3f000000
100855b1 mov DWORD PTR [esi+0x78],0x0
100855b8 mov DWORD PTR [esi+0x148],0x0
100855c2 mov DWORD PTR [esi+0x140],0x0
100855e5 ucomiss xmm0,DWORD PTR ds:0x101a1ee0
100855ed test ah,0x44
100855f0 jp 0x100855fc
100855f2 mov DWORD PTR [ecx+0x260],0x0
10085604 push 0x1
10085606 call DWORD PTR [eax+0x198]
10085615 addss xmm0,DWORD PTR ds:0x101a1390
10085623 movss DWORD PTR [eax+0x308],xmm0
10085634 addss xmm0,DWORD PTR ds:0x101a1390
1008563c movss DWORD PTR [esi+0x1d8],xmm0
10085644 movss DWORD PTR [esi+0x1d0],xmm0
1008564c movss DWORD PTR [esi+0x1cc],xmm0
10085663 cmp DWORD PTR [esi+0x1e4],0x0
1008566a je 0x100856c4
10085672 push 0x1
10085677 mov DWORD PTR [eax+0x164],0x0
10085681 mov ecx,DWORD PTR [esi+0x160]
10085689 push DWORD PTR [ecx+0x4]
1008568c call DWORD PTR [eax+0x6c]
1008568f push 0xa
10085691 push 0x0
10085693 call DWORD PTR ds:0x102230b0
10085699 mov ecx,DWORD PTR [esi+0x160]
1008569f add esp,0x8
100856a4 push 0x1
100856a6 push ecx
100856a7 sub esp,0xc
100856aa push esp
100856ab call DWORD PTR [eax+0x104]
100856b1 push 0x1
100856b3 push 0x0
100856b5 push 0x101be37c
100856bf add esp,0x20
100856c6 call DWORD PTR [eax+0x190]
100856d7 mov eax,DWORD PTR [esi]
100856dc addsd xmm0,QWORD PTR ds:0x101a1e18
100856e8 movss DWORD PTR [esi+0x1b0],xmm0
100856f1 jmp DWORD PTR [eax+0x17c]
100857d0 mov eax,0x1
100857d5 ret
1008366e call DWORD PTR ds:0x10222f9c
10083678 lea esi,[eax+0x80]
10083681 mov ecx,DWORD PTR [esi+0x20c]
1008368b mov eax,DWORD PTR [ecx+0x7c]
10083690 jne 0x100836b9
10083692 push 0xe0
10083698 call DWORD PTR ds:0x10223044
100836a6 je 0x100836b4
100836a8 mov DWORD PTR [eax],0x101be494
100836ae mov DWORD PTR [eax+0x4],esi
100836b4 xor eax,eax
100836b6 mov DWORD PTR [eax+0x4],esi
100836c6 mov ecx,DWORD PTR ds:0x10222ee4
100836ce je 0x1008372c
100836d2 call DWORD PTR [eax+0x20]
100836d7 je 0x1008372c
100836d9 push 0x0
100836db push 0x36
100836dd mov ecx,DWORD PTR [ebp+0x8]
100836e0 push 0x101adf64
100836e5 push 0x12
100836e9 call DWORD PTR [eax+0x94]
100836ef cmp eax,0xffffffff
100836f2 je 0x10083735
100836f4 mov eax,DWORD PTR [esi+0x4]
100836f7 push 0x64
100836f9 push 0x0
100836fe mov DWORD PTR [esp+0x4],0x3f4ccccd
10083706 mov DWORD PTR [esp],0x3f800000
1008370d push 0x101ab53c
10083712 push 0x3
10083714 push DWORD PTR [eax+0x20c]
10083722 mov eax,0x1
10083729 ret 0x4
1008372c push 0x0
1008372e push 0xb4
10083735 xor eax,eax
10083739 ret 0x4
10084860 push 0x101be5b4
1008486a push 0x101ab53c
10084874 add esp,0x8
100853c5 call DWORD PTR [eax+0x30]
100853cb push 0x101be5b4
100853d0 push DWORD PTR [eax+0x20c]
100853d6 call DWORD PTR ds:0x10222f50
1011f68b fadd DWORD PTR [ebp+0x8]
1011f691 fstp DWORD PTR [ebp+0x8]
1011f699 movss DWORD PTR [esi+0x58],xmm0
1011f69e movss DWORD PTR [eax+0x104],xmm0
1011f6a8 ret 0x4
1011ab25 fld DWORD PTR [eax]
1000d5b1 addss xmm0,DWORD PTR [ecx+0x8]
1000d5c2 addss xmm0,DWORD PTR [ecx+0xc]
1000d5d4 addss xmm0,DWORD PTR [ecx+0x10]
1000d5df ret 0x4
100e241f call DWORD PTR [eax+0x180]
100e2425 mov esi,DWORD PTR [esi+eax*4+0x2514]
''')
for a,t in expected.items():at(a,t)
calls={0x10085465:0x10119de0,0x100854a2:0x10119c00,0x100854d6:0x100f3d90,0x1008555c:0x100fc9f0,0x100855cc:0x10119c00,0x100856ba:0x10116a40,0x1008371a:0x100fc9f0,0x10084865:0x10116990,0x1008486f:0x10116a30,0x1011f686:0x1011ab20}
for a,d in calls.items():rel(a,d)
rel(0x100853e2,0x1011f7d0,0xe9);rel(0x100857e0,0x10083660,0xe9)
assert [q['value']for q in e['constants']]==[10.,1.,.25]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['suicide']+[f'player/Vocal/Suicide/suicide_panic{i}.wav'for i in [1,2,3]]+['weapons/vp70/vp70_fire.wav','models/ammo/vp70_clip.mdl','weapons/item_get.wav','vp70']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [(x['vptr'],x['name'])for x in e['rtti']]==[('0x101be1a4','.?AVCVP70@@'),('0x101be494','.?AVCVP70Ammo@@'),('0x101a4da8','.?AVCBasePlayer@@')]
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']
tables={0x101be1a4:{8:0x1011f680,0x178:0x100853f0,0x17c:0x10085570,0x180:0x100857d0,0x190:0x1011e4a0,0x198:0x1011f5d0},0x101be494:{0x2c:0x100853c0,0x30:0x10084860,0x11c:0x100836c0},0x101a4da8:{0x6c:0x100e59f0,0x94:0x100e04d0,0x104:0x1000d5a0}}
assert {int(t['address'],16):{int(x['offset'],16):int(x['target'],16)for x in t['slots']}for t in e['vtables']}==tables
for vp,slots in tables.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
fields={}
for q in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert string(nm)==q['name'];fields[q['table'],off]=q['name']
for k,v in {('ENTVARS',0x164):'health',('ENTVARS',0x260):'fuser3',('ITEM',0x140):'m_iSuicideState',('ITEM',0x144):'m_iSuicideButtonsNeeded',('ITEM',0x148):'m_iSuicideButtonsPressed'}.items():assert fields[k]==v
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,ft,ntab,ot=ex[5:];exports=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+ntab+4*i,4))[0];ix=struct.unpack('<H',raw(base+ot+2*i,2))[0];va=base+struct.unpack('<I',raw(base+ft+4*ix,4))[0]
 if f'{va:08x}'in e['primary']:exports.append(dict(name=string(base+nr),entry=hex(va),ordinal=ob+ix))
assert exports==e['exports']==[dict(name='?SuicideShot@CVP70@@QAEXXZ',entry='0x10085660',ordinal=313),dict(name='ammo_vp70',entry='0x100857e0',ordinal=389)]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,name in {0x10222f50:'pfnSetModel',0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x102230b0:'pfnRandomLong'}.items():assert api[(a-0x10222f48)//4]==name
assert {k:((f&0x44).bit_count()%2==0)for k,f in [('zero',0x40),('less',1),('greater',0),('NaN',0x45)]}==dict(zero=False,less=True,greater=True,NaN=True)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==9 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS VP70 special/ammo:9 new primary,3 support+1 bounded inventory caller;12 C/13 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(calls)} direct calls+2 tail jumps;RTTI,vtable,exports,descriptors,ABI/FP/order checked. Static only.')

