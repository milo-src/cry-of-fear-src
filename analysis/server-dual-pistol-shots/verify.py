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

assert e['primary']=='10032330 10033c90 10035050'.split()
assert not e['target_executed'] and len(e['ranges'])==len(e['source_c'])==9
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1003233a cmp DWORD PTR [esi+0x128],0x0
10032347 cmp DWORD PTR ds:0x102119d0,0x0
10032363 test eax,0x40000
1003236e test eax,0x200
10032379 mov bl,BYTE PTR [ebp+0x8]
10032386 test al,0x1
1003239b comiss xmm0,DWORD PTR [eax]
1003239e ja 0x10032b1e
100323a4 cmp DWORD PTR [ecx+0x5dc],0x0
100323ab jg 0x1003243f
100323b5 call DWORD PTR [eax+0x190]
100323c7 addsd xmm0,QWORD PTR ds:0x101a1e68
100323d3 movss DWORD PTR [esi+0x1cc],xmm0
100323e3 test eax,0x800
100323fb comiss xmm0,DWORD PTR [eax]
100323fe ja 0x10032b1e
10032404 cmp DWORD PTR [ecx+0x5e0],0x0
10032411 call DWORD PTR [eax+0x190]
10032423 addsd xmm0,QWORD PTR ds:0x101a1e68
1003242f movss DWORD PTR [esi+0x1d0],xmm0
1003243f cmp DWORD PTR [edx+0x1c4],0x3
1003244c call DWORD PTR [eax+0x190]
1003245e addsd xmm0,QWORD PTR ds:0x101a1e18
1003246e movss DWORD PTR ds:0x102119b0,xmm0
10032476 movss DWORD PTR [esi+0x1cc],xmm0
10032486 movss DWORD PTR [esi+0x1d8],xmm0
1003248e movss DWORD PTR [esi+0x1d0],xmm0
10032567 push 0x1
10032569 push DWORD PTR [esi+0x21c]
1003257e mov eax,DWORD PTR [esi+0x4]
100325c8 subss xmm5,DWORD PTR [ebp+0x8]
100325cd subss xmm4,xmm6
100325df subss xmm0,xmm7
100325ff movss xmm1,DWORD PTR ds:0x101a5e1c
1003269c addss xmm5,DWORD PTR [ebp+0x8]
100326a1 addss xmm4,xmm6
100326b3 addss xmm0,xmm7
100326e4 push DWORD PTR ds:0x10226490
10032708 push 0x101ab5e4
10032720 push 0x0
10032722 push DWORD PTR [esi+0x200]
10032745 movss xmm1,DWORD PTR ds:0x101a1f68
10032763 mov DWORD PTR [esp+0x8],0x40000000
1003276b mov DWORD PTR [esp+0x4],0x40000000
10032773 movss DWORD PTR [esp],xmm1
1003278e test DWORD PTR [eax+0x1a8],0x4000
1003279a movss xmm0,DWORD PTR ds:0x101a1dcc
100327a7 movss xmm1,DWORD PTR ds:0x101ae06c
100327b4 movss xmm0,DWORD PTR ds:0x101ae074
100327c2 mov DWORD PTR [esp+0xc],0x40000000
100327ca movss DWORD PTR [esp+0x8],xmm1
100327d0 movss DWORD PTR [esp+0x4],xmm0
100327ff or DWORD PTR [eax+0x118],0x2
10032854 call DWORD PTR [eax+0x228]
10032864 mov DWORD PTR [esp],0x3e31d0d4
10032877 mov ecx,DWORD PTR [eax+0x2288]
10032890 push DWORD PTR [esi+0x210]
10032896 push 0x2
10032898 push 0x3
1003289f mov DWORD PTR [esp+0xc],0x46000000
100328e7 push 0x1
10032919 addss xmm0,DWORD PTR ds:0x101a1390
10032921 movss DWORD PTR ds:0x102119b0,xmm0
1003292e push DWORD PTR [esi+0x218]
10032934 push 0x2
10032936 push 0x3
100329bf movss DWORD PTR [esi+0x1d8],xmm0
100329ce mov DWORD PTR [esp],0x40a00000
100329da push 0xa
100329dc push 0x0
100329de call DWORD PTR ds:0x102230b0
100329ed mov al,BYTE PTR [ecx+0x21ea]
100329fb dec DWORD PTR [ecx+0x5dc]
10032a07 dec DWORD PTR [ecx+0x5e0]
10032a15 push 0x1
10032a17 push ecx
10032a18 sub esp,0xc
10032a1b push esp
10032a1c call DWORD PTR [eax+0x104]
10032a22 push 0x1
10032a24 push 0x0
10032a26 push 0x101adef4
10032a30 add esp,0x20
10032a40 mov DWORD PTR [eax+0x2298],0x1
10032a5c addsd xmm0,QWORD PTR ds:0x101a1e10
10032a68 movss DWORD PTR [eax+0x22a0],xmm0
10032a80 neg eax
10032a82 sbb eax,eax
10032a84 add eax,0x3
10032a93 push DWORD PTR [esi+0x204]
10032aa5 fadd DWORD PTR [eax]
10032aad fstp DWORD PTR [esi+0x1cc]
10032abe push DWORD PTR ds:0x10226614
10032acc push 0x0
10032ae7 cmp DWORD PTR [ecx+0x5e0],0x0
10032af0 push 0x0
10032af2 push 0x1
10032afa je 0x10032b00
10032afc push 0x2
10032b00 push 0x3
10032b02 call eax
10032b04 push DWORD PTR [esi+0x200]
10032b18 fstp DWORD PTR [esi+0x1d0]
10032b23 ret 0x4
10033cd9 mov bl,BYTE PTR [ebp+0x8]
10033ce6 test al,0x1
10033d02 ja 0x1003444f
10033d15 comiss xmm1,DWORD PTR ds:0x102119ac
10033d1c jbe 0x1003444f
10033d26 call DWORD PTR [eax+0x190]
10033d38 addsd xmm0,QWORD PTR ds:0x101a1e18
10033d44 movss DWORD PTR ds:0x102119ac,xmm0
10033d54 test eax,0x800
10033d73 ja 0x1003444f
10033d82 comiss xmm1,DWORD PTR [esi+0x1b0]
10033d89 jbe 0x1003444f
10033d93 call DWORD PTR [eax+0x190]
10033da5 addsd xmm0,QWORD PTR ds:0x101a1e68
10033db1 movss DWORD PTR [esi+0x1b0],xmm0
10033dc1 cmp DWORD PTR [edx+0x1c4],0x3
10033dc8 je 0x10033d82
10033f2b movss xmm1,DWORD PTR ds:0x101a1ee0
10034071 movss xmm1,DWORD PTR ds:0x101a1f70
10034082 mov DWORD PTR [esp+0x8],0x40800000
1003408a mov DWORD PTR [esp+0x4],0x40800000
10034092 movss DWORD PTR [esp],xmm1
100340b9 movss xmm0,DWORD PTR ds:0x101ae070
100340c3 movss xmm1,DWORD PTR ds:0x101a5e1c
100340cb movss xmm0,DWORD PTR ds:0x101a1dd4
100340e1 mov DWORD PTR [esp+0x8],0x3e19999a
100340e9 movss DWORD PTR [esp+0x4],xmm0
100340ef movss DWORD PTR [esp],xmm1
10034113 or DWORD PTR [eax+0x118],0x2
10034168 call DWORD PTR [eax+0x228]
1003418b mov DWORD PTR [esi+0x19c],0x40a00000
100341ae push DWORD PTR [esi+0x210]
100341b4 push 0x2
100341b6 push 0x3
1003423f movss DWORD PTR ds:0x102119b0,xmm0
1003424c push DWORD PTR [esi+0x218]
10034252 push 0x2
10034254 push 0x3
100342dd movss DWORD PTR [esi+0x1d8],xmm0
100342ec mov DWORD PTR [esp],0x41000000
100342fc call DWORD PTR ds:0x102230b0
10034314 call DWORD PTR [eax+0x104]
1003431e push 0x101ade8c
10034331 mov DWORD PTR [eax+0x2298],0x1
1003434d addsd xmm0,QWORD PTR ds:0x101a1e10
10034367 mov cl,BYTE PTR [eax+0x21ea]
10034379 dec DWORD PTR [eax+0x5dc]
1003437f push DWORD PTR [esi+0x204]
10034395 fstp DWORD PTR [esi+0x1cc]
100343ac neg eax
100343ae sbb eax,eax
100343b0 add eax,0x3
100343d0 push DWORD PTR ds:0x10226614
100343de push 0x0
100343fb dec DWORD PTR [eax+0x5e0]
10034401 push DWORD PTR [esi+0x200]
10034417 fstp DWORD PTR [esi+0x1d0]
1003442e cmp DWORD PTR [ecx+0x5e0],0x0
1003443d je 0x1003444b
1003443f push 0x2
10034441 call eax
1003444b push 0x3
1003444d call eax
10034454 ret 0x4
10035099 mov bl,BYTE PTR [ebp+0x8]
100350a6 test al,0x1
100350c2 ja 0x100357f0
100350d5 comiss xmm1,DWORD PTR ds:0x102119ac
100350dc jbe 0x100357f0
100350e6 call DWORD PTR [eax+0x190]
100350f8 addsd xmm0,QWORD PTR ds:0x101a1e18
10035104 movss DWORD PTR ds:0x102119ac,xmm0
10035114 test eax,0x800
10035133 ja 0x100357f0
10035142 comiss xmm1,DWORD PTR [esi+0x1b0]
10035149 jbe 0x100357f0
10035153 call DWORD PTR [eax+0x190]
10035165 addsd xmm0,QWORD PTR ds:0x101a1e68
10035171 movss DWORD PTR [esi+0x1b0],xmm0
10035181 cmp DWORD PTR [edx+0x1c4],0x3
10035188 je 0x10035142
100352eb movss xmm1,DWORD PTR ds:0x101a1ee0
10035431 movss xmm1,DWORD PTR ds:0x101a1f70
10035442 mov DWORD PTR [esp+0x8],0x40800000
1003544a mov DWORD PTR [esp+0x4],0x40800000
10035452 movss DWORD PTR [esp],xmm1
10035471 movss xmm0,DWORD PTR ds:0x101a9724
10035479 movss xmm1,DWORD PTR ds:0x101ae070
10035483 movss xmm0,DWORD PTR ds:0x101a5e1c
1003548b movss xmm1,DWORD PTR ds:0x101a1dd4
100354a1 mov DWORD PTR [esp+0x8],0x3e19999a
100354a9 movss DWORD PTR [esp+0x4],xmm1
100354af movss DWORD PTR [esp],xmm0
100354d3 or DWORD PTR [eax+0x118],0x2
10035528 call DWORD PTR [eax+0x228]
1003554b mov DWORD PTR [esi+0x19c],0x41000000
1003556e push DWORD PTR [esi+0x210]
10035574 push 0x2
10035576 push 0x3
100355ff movss DWORD PTR ds:0x102119b0,xmm0
1003560c push DWORD PTR [esi+0x218]
10035612 push 0x2
10035614 push 0x3
1003569d movss DWORD PTR [esi+0x1d8],xmm0
100356ac mov DWORD PTR [esp],0x41000000
100356bc call DWORD PTR ds:0x102230b0
100356d4 call DWORD PTR [eax+0x104]
100356de push 0x101adeac
100356f1 mov DWORD PTR [eax+0x2298],0x1
1003570d addsd xmm0,QWORD PTR ds:0x101a1e10
10035727 mov cl,BYTE PTR [eax+0x21ea]
10035735 dec DWORD PTR [eax+0x5dc]
1003573b push DWORD PTR [esi+0x204]
10035751 fstp DWORD PTR [esi+0x1cc]
1003575c push 0x3
1003577f push DWORD PTR ds:0x10226614
1003578d push 0x0
100357aa dec DWORD PTR [eax+0x5e0]
100357b0 push DWORD PTR [esi+0x200]
100357c6 fstp DWORD PTR [esi+0x1d0]
100357d9 push 0x0
100357db push 0x1
100357dd cmp DWORD PTR [ecx+0x5e0],0x0
100357e4 mov ecx,esi
100357e6 mov eax,DWORD PTR [eax+0x198]
100357ec push 0x3
100357ee call eax
100357f5 ret 0x4
10031df0 fld DWORD PTR ds:0x101ae070
10031e0e fld DWORD PTR ds:0x101ae074
10031e2c fld DWORD PTR ds:0x101ae080
100dfebe ret 0x8
100f9114 push 0x8
100f911c cvttss2si eax,DWORD PTR [ebp+0x8]
100f9132 ret 0x4
10038f1e mov DWORD PTR [ecx+0x418],eax
10038f2a ret 0x8
''')
for a,t in expected.items():at(a,t)
seq={
 '10032330':'1011cf70 1011cf70 10031f00 100f91b0 10119de0 100f2a50 10119320 100dfea0 10088ca0 10088ca0 100f9100 10116a40 10036540 10038f10 10031dd0 10031dd0',
 '10033c90':'1011cf70 1011cf70 10031f00 100f91b0 10119de0 100f2a50 10119320 100dfea0 10088ca0 10088ca0 100f9100 10116a40 10031dd0 10036540 10038f10 10031dd0 10036540',
 '10035050':'1011cf70 1011cf70 10031f00 100f91b0 10119de0 100f2a50 10119320 100dfea0 10088ca0 10088ca0 100f9100 10116a40 10031dd0 10036540 10038f10 10031dd0 10036540'}
calls=0
for q in e['ranges']:
 k=q['entry'][2:]
 if k not in seq:continue
 lo,hi=int(q['start'],16),int(q['end_exclusive'],16);block={a:t for a,t in ins.items()if lo<=a<hi}
 actual=[(a,int(t.split()[1],16))for a,t in block.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)]
 assert [d for a,d in actual]==[int(x,16)for x in seq[k].split()]
 for a,d in actual:rel(a,d);calls+=1
 assert sum(t=='mov bl,BYTE PTR [ebp+0x8]'for t in block.values())==1
 assert not any('+0x1fc]'in t for t in block.values())
 assert sum(t=='call DWORD PTR ds:0x102230b0'for t in block.values())==1
 assert not any(t.startswith('mov ') and ('+0x78]'in t.split(',')[0] or '0x102119d8' in t.split(',')[0])for t in block.values())
 assert sum(t.startswith('mov DWORD PTR [esi+0x19c],')for t in block.values())==(k!='10032330')
assert calls==50
vals=[40,220,200,20,80,6,-6,2,5,.1,.15,.25,10,-10,.2,.35,1,.55,.9,.8,.25,.2]
assert len(vals)==len(e['constants'])
for q,v in zip(e['constants'],vals):
 f=q['format'];n=struct.calcsize(f);assert raw(int(q['address'],16),n)==struct.pack(f,v);assert q['value']==struct.unpack(f,struct.pack(f,v))[0]
assert [q['value']for q in e['literals']]==['aurora/gunsmoke.aur','weapons_new/glock/glock_fire.wav','weapons_new/p345/p345_fire.wav','weapons_new/revolver/revolver_fire.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
tables={0x101ad704:{0x190:0x1011e4a0,0x198:0x1011f5d0},0x101a4da8:{0x104:0x1000d5a0,0x228:0x100e01e0}}
assert {int(t['address'],16):{int(x['offset'],16):int(x['target'],16)for x in t['slots']}for t in e['vtables']}==tables
for vp,slots in tables.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
assert [q['name']for q in e['rtti']]==['.?AVCDualWeapon@@','.?AVCBasePlayer@@']
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']
for mode,t in zip([1,0],e['route_tables']):
 targets=struct.unpack('<12I',raw(int(t['address'],16),48));ids=raw(int(t['remap_address'],16),21)
 assert list(map(hex,targets))==t['targets']and list(ids)==t['indices']
 for i,d in zip([3,7,21],[0x10032330,0x10033c90,0x10035050]):
  a=targets[ids[i-1]];assert raw(a,2)==bytes([0x6a,mode]);rel(a+2,d);assert raw(a+7,1)==b'\xc3'
t=e['interval_switch'];targets=struct.unpack('<11I',raw(int(t['address'],16),44));ids=raw(int(t['remap_address'],16),21)
assert list(map(hex,targets))==t['targets']and list(ids)==t['indices']
assert [targets[ids[i-1]]for i in [3,7,21]]==[0x10031df0,0x10031e0e,0x10031e2c]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for addr,n in {0x102230b0:'pfnRandomLong',0x10223064:'pfnIndexOfEdict',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x10223020:'pfnWriteString'}.items():assert api[(addr-0x10222f48)//4]==n
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==3 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS dual pistol shots:3 primary+6 full support;9 C/9 ASM/{rows} byte rows;{len(expected)} checkpoints,{calls} primary direct calls+6 route calls,3 route/interval tables,RTTI/4 vslots,constants,FP/ABI/hand snapshot/message and debit order verified. Static only; no runtime parity claimed.')

