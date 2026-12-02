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

assert e['primary']=='100338b0 10035f40 10030e90 10038de0 10038e30 10038e40 10038e50'.split()
assert not e['target_executed'] and len(e['ranges'])==14 and len(e['source_c'])==13
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100338c5 test eax,0x40000
100338ca jne 0x10033a2d
100338d0 test eax,0x200
100338d5 je 0x10033a2d
100338db cmp BYTE PTR [ebp+0x8],0x0
100338df je 0x100339c0
100338e5 cmp DWORD PTR [ecx+0x1e98],0x1
100338ec jne 0x10033951
100338f8 push 0x8
10033901 mov DWORD PTR ds:0x102119d8,0x9
1003390b addsd xmm0,QWORD PTR ds:0x101a9b50
10033913 cvtpd2ps xmm0,xmm0
10033917 movss DWORD PTR ds:0x102119dc,xmm0
10033933 addss xmm0,DWORD PTR ds:0x101a1390
1003393b movss DWORD PTR ds:0x102119b0,xmm0
10033943 mov ecx,DWORD PTR [esi+0x160]
10033949 movss DWORD PTR [esi+0x1cc],xmm0
10033951 cmp DWORD PTR [ecx+0x1e98],0x0
10033958 jne 0x10033a2d
10033968 push 0x4
10033971 mov DWORD PTR ds:0x102119d8,0x8
1003397b addsd xmm0,QWORD PTR ds:0x101ae098
10033983 cvtpd2ps xmm0,xmm0
10033987 movss DWORD PTR ds:0x102119dc,xmm0
100339a3 addss xmm0,DWORD PTR ds:0x101a1390
100339ab movss DWORD PTR ds:0x102119b0,xmm0
100339b3 movss DWORD PTR [esi+0x1cc],xmm0
100339bd ret 0x4
100339c0 mov eax,DWORD PTR [ecx+0x1e98]
100339c6 cmp eax,0x1
100339d0 mov DWORD PTR [esp],0x3f28f5c3
100339d7 call DWORD PTR [eax+0x8]
100339de push 0x8
100339e4 jne 0x10033a2d
100339eb mov DWORD PTR [esp],0x3e6b851f
100339f2 call DWORD PTR [eax+0x8]
100339f9 push 0x4
100339ff mov DWORD PTR [esi+0x78],0x10033810
10033a06 call DWORD PTR [eax+0x198]
10033a15 addss xmm0,DWORD PTR ds:0x101a1390
10033a1d movss DWORD PTR [esi+0x1d0],xmm0
10033a25 movss DWORD PTR [esi+0x1d8],xmm0
10033a2f ret 0x4
10035f49 mov bl,BYTE PTR [ebp+0x8]
10035f53 movss xmm0,DWORD PTR [esi+0x1cc]
10035f5d movss xmm0,DWORD PTR [esi+0x1d0]
10035f65 comiss xmm0,DWORD PTR [eax]
10035f68 ja 0x100360e6
10035f7d test eax,0x40000
10035f88 test eax,0x200
10035f93 cmp DWORD PTR [esi+0x128],0x0
10035f9a jne 0x100360e6
10035fa0 cmp DWORD PTR ds:0x102119d0,0x0
10035fa7 jne 0x100360e6
10035fad push 0x2
10035faf push 0x0
10035fb1 call DWORD PTR ds:0x102230b0
10035fbc je 0x10035fe9
10035fcb jne 0x10036017
10035fcd push 0x13
10035fd1 push 0x12
10035fd5 push 0x8
10035fd7 push DWORD PTR [esi+0x160]
10035fdd mov ecx,0x102118c0
10035ff6 jne 0x10036017
10035ff8 push eax
10035ff9 push 0x1
10035ffb push 0x13
10035fff push 0x0
10036001 push 0x1
10036003 push 0x12
10036007 push 0x0
10036009 push 0x1
1003600b push 0x8
10036011 call DWORD PTR [eax+0x198]
1003601d push 0x64
1003601f push 0x0
10036027 mov DWORD PTR [esp+0x4],0x3f4ccccd
1003602f mov DWORD PTR [esp],0x3f800000
10036036 push 0x101ade60
1003603b push 0x0
1003603d push DWORD PTR [eax+0x20c]
10036048 mov ecx,DWORD PTR [esi+0x160]
1003604e add esp,0x18
10036053 mov DWORD PTR [esp],0x3e23d70a
1003605a call DWORD PTR [eax+0x8]
1003605d mov eax,DWORD PTR [esi+0x160]
10036065 mov DWORD PTR [eax+0x78],0x100e87d0
10036070 push DWORD PTR [esi+0x204]
10036080 fadd DWORD PTR [eax]
10036082 fstp DWORD PTR [esi+0x1cc]
10036096 addsd xmm0,QWORD PTR ds:0x101ae0c0
1003609e cvtpd2ps xmm0,xmm0
100360a2 movss DWORD PTR ds:0x102119b0,xmm0
100360ab ret 0x4
100360ae push DWORD PTR [esi+0x200]
100360be fadd DWORD PTR [eax]
100360c0 fstp DWORD PTR [esi+0x1d0]
100360d2 addsd xmm0,QWORD PTR ds:0x101ae0c0
100360da cvtpd2ps xmm0,xmm0
100360de movss DWORD PTR [esi+0x1d8],xmm0
100360e9 ret 0x4
10030e99 mov bl,BYTE PTR [ebp+0x8]
10030ea3 movss xmm0,DWORD PTR [esi+0x1cc]
10030ead movss xmm0,DWORD PTR [esi+0x1d0]
10030eb5 comiss xmm0,DWORD PTR [eax]
10030eb8 ja 0x10030ffc
10030ecd test eax,0x40000
10030ed8 test eax,0x200
10030ee3 push 0x1
10030ee5 push 0x0
10030ee7 call DWORD PTR ds:0x102230b0
10030ef3 je 0x10030efe
10030ef8 jne 0x10030f9d
10030f00 je 0x10030f54
10030f02 push 0x11
10030f04 push DWORD PTR [esi+0x160]
10030f0a mov ecx,0x102118c0
10030f20 mov DWORD PTR ds:0x102119d8,0xa
10030f2a addsd xmm0,QWORD PTR ds:0x101ae0a8
10030f32 cvtpd2ps xmm0,xmm0
10030f36 movss DWORD PTR ds:0x102119dc,xmm0
10030f3e movss xmm0,DWORD PTR [eax]
10030f42 addss xmm0,DWORD PTR ds:0x101a1390
10030f4a movss DWORD PTR [esi+0x1cc],xmm0
10030f5c push 0x11
10030f5e call DWORD PTR [eax+0x198]
10030f64 mov ecx,DWORD PTR [esi+0x160]
10030f6b mov DWORD PTR [esp],0x3eae147b
10030f74 call DWORD PTR [eax+0x8]
10030f7d mov DWORD PTR [eax+0x78],0x100e6e90
10030f8d addss xmm0,DWORD PTR ds:0x101a1390
10030f95 movss DWORD PTR [esi+0x1d0],xmm0
10030f9d mov eax,DWORD PTR [esi+0x160]
10030fa3 push 0x64
10030fa5 push 0x0
10030fad mov DWORD PTR [esp+0x4],0x3f4ccccd
10030fb5 mov DWORD PTR [esp],0x3f800000
10030fbc push 0x101ab3f0
10030fc1 push 0x1
10030fc3 push DWORD PTR [eax+0x20c]
10030fda addss xmm0,DWORD PTR ds:0x101a1390
10030fe7 movss DWORD PTR ds:0x102119b0,xmm0
10030ff1 ret 0x4
10030ff4 movss DWORD PTR [esi+0x1d8],xmm0
10030fff ret 0x4
10033816 cmp DWORD PTR [eax+0x1e98],0x0
1003381f mov DWORD PTR [eax+0x1e98],0x0
10033839 and eax,0xfffffffe
10033852 and eax,0xfffffffd
1003385c cmp DWORD PTR [eax+0x1f14],0x0
10033863 jne 0x1003389b
10033871 or edx,0x1
1003388c and edx,0xfffffffd
1003389b mov DWORD PTR [eax+0x1e98],0x1
1000e1fa push 0x0
1000e1fd movss DWORD PTR [esp],xmm0
1000e202 call DWORD PTR [eax+0x4]
1000e206 ret 0x4
1011f68b fadd DWORD PTR [ebp+0x8]
1011f691 fstp DWORD PTR [ebp+0x8]
1011f699 movss DWORD PTR [esi+0x58],xmm0
1011f69e movss DWORD PTR [eax+0x104],xmm0
1011f6a8 ret 0x4
10031e04 fld DWORD PTR ds:0x101ae07c
10038ff8 mov ecx,DWORD PTR [esi+0x118]
10039000 jle 0x1003917f
1003900f comiss xmm0,DWORD PTR [esi+0x11c]
10039016 jbe 0x1003917f
10039020 ja 0x10039175
10039026 jmp DWORD PTR [ecx*4+0x1003937c]
100390a3 cmp DWORD PTR [eax+0x1f14],0x0
100390aa jne 0x100390e0
100390b7 or ecx,0x1
100390d1 and ecx,0xfffffffd
100390e0 mov DWORD PTR [eax+0x1e98],0x1
10039100 and ecx,0xfffffffe
1003911a and ecx,0xfffffffd
10039129 mov DWORD PTR [eax+0x1e98],0x0
10039175 mov DWORD PTR [esi+0x118],0x0
''')
for a,t in expected.items():at(a,t)
calls={0x10033925:0x10038f10,0x10033995:0x10038f10,0x10035fe2:0x10038f10,0x10036043:0x100fc9f0,0x10036076:0x10031dd0,0x100360b4:0x10031dd0,0x10030f0f:0x10038f10,0x10030fc9:0x100fc9f0,0x10039043:0x100e87d0,0x10039053:0x100e80b0,0x10039063:0x100e8440,0x1003913b:0x100e6e90,0x1011f686:0x1011ab20}
for a,d in calls.items():rel(a,d)
forwarders={0x10038de0:0x100e6e90,0x10038e30:0x100e80b0,0x10038e40:0x100e8440,0x10038e50:0x100e87d0}
for a,d in forwarders.items():
 assert raw(a,8)==bytes.fromhex('8b89e800000085c9');assert raw(a+8,2)==bytes.fromhex('0f85');assert a+14+struct.unpack('<i',raw(a+10,4))[0]==d;assert raw(a+14,1)==b'\xc3'
 assert [x for x in ins if a<=x<a+15]==[a,a+6,a+8,a+14]
assert [q['value']for q in e['constants']]==[.66,.23,.34,1.2,1.,struct.unpack('<f',struct.pack('<f',.8))[0]]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['weapons/switchblade/switchblade_swing.wav','weapons/branch/branch_swing.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
t=e['interval_switch'];targets=struct.unpack('<11I',raw(int(t['address'],16),44));ids=raw(int(t['remap_address'],16),21)
assert list(map(hex,targets))==t['targets'] and list(ids)==t['indices'];assert targets[ids[5]]==0x10031e04
assert e['dispatch_table']==list(map(hex,struct.unpack('<11I',raw(0x1003937c,44))))==list(map(hex,[0x1003902d,0x1003903d,0x1003904d,0x1003905d,0x1003906d,0x1003907d,0x1003908d,0x1003909d,0x100390ef,0x10039135,0x10039142]))
tables={0x101ad704:{8:0x1011f680,0x198:0x1011f5d0},0x101a4da8:{4:0x10017110,8:0x1000e1f0}}
assert {int(t['address'],16):{int(x['offset'],16):int(x['target'],16)for x in t['slots']}for t in e['vtables']}==tables
for vp,slots in tables.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
assert [(x['vptr'],x['name'])for x in e['rtti']]==[('0x101ad704','.?AVCDualWeapon@@'),('0x101a4da8','.?AVCBasePlayer@@')]
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,ft,ntab,ot=ex[5:];exports=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+ntab+4*i,4))[0];ix=struct.unpack('<H',raw(base+ot+2*i,2))[0];va=base+struct.unpack('<I',raw(base+ft+4*ix,4))[0]
 if f'{va:08x}'in e['primary']+e['related_export_entries']:exports.append(dict(name=string(base+nr),entry=hex(va),ordinal=ob+ix))
assert exports==e['exports'] and len(exports)==9
names=['MeleeHitThinkBranch','MeleeHitThinkSwitchblade2','MeleeHitThinkSwitchblade3','MeleeHitThinkSwitchblade']
for j,((a,d),name) in enumerate(zip(forwarders.items(),names)):
 ordinal=[179,190,192,194][j]
 assert dict(name=f'?{name}@CBasePlayer@@QAEXXZ',entry=hex(d),ordinal=ordinal)in exports
 assert dict(name=f'?{name}@CDualWeaponRight@@QAEXXZ',entry=hex(a),ordinal=ordinal+1)in exports
assert dict(name='?MobileFlashToggle@CDualWeapon@@QAEXXZ',entry='0x10033810',ordinal=200)in exports
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert api[(0x102230b0-0x10222f48)//4]=='pfnRandomLong'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==7 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS dual deferred actions:7 primary+6 full support+1 bounded dispatch;13 C/14 ASM/{rows} byte rows;{len(expected)} checkpoints,{len(calls)} direct calls+4 conditional tail transfers;RTTI,vtable,9 exports,timing/dispatch tables,ABI/FP/order verified. Static only; hit targets remain pending.')

