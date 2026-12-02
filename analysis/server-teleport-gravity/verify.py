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

primary='10111760 101111c0 101089d0 10115fd0 10108370 1010b640 10110d70 10115ec0 10108b60'.split()
ends='10111bfa 101111d1 10108a2c 10115fd5 101083cc 1010b670 10110d81 10115ec5 10108ba0'.split()
expected_ranges={a:(int(a,16),int(hi,16))for a,hi in zip(primary,ends)}
assert e['primary']==primary and len(e['source_c'])==14 and len(e['ranges'])==14 and not e['target_executed']
assert {f['entry'][2:]:(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in primary}==expected_ranges
# Authored checkpoints for the actual ABI, gates, arithmetic and observable writes.
# Full byte mapping above is separate from semantic interpretation.
points={
0x1011177b:'test BYTE PTR [eax+0x1a8],0x28',0x10111782:'je 0x10111bf2',0x10111789:'push DWORD PTR [esi+0x17c]',0x10111797:'test eax,eax',0x10111799:'je 0x10111bf2',0x1011179f:'push DWORD PTR [esp+0x1c]',0x101117a3:'mov ecx,esi',0x101117aa:'test eax,eax',0x101117ac:'je 0x10111bf2',0x101117b5:'mov ecx,DWORD PTR [eax+0x1cc]',0x101117c7:'push 0x0',0x101117d7:'je 0x10111bf2',0x101117e0:'mov edx,DWORD PTR [ecx+0x1d8]',0x101117f3:'push 0x0',0x10111803:'je 0x10111ace',
0x10111809:'mov ecx,DWORD PTR [eax+0x4]',0x10111810:'mov eax,DWORD PTR [eax+0x4]',0x1011181c:'subss xmm0,DWORD PTR [ecx+0x8]',0x1011182c:'subss xmm0,DWORD PTR [ecx+0xc]',0x1011183c:'add eax,0x50',0x1011183f:'subss xmm0,DWORD PTR [ecx+0x10]',0x10111844:'push eax',0x10111845:'add ecx,0x50',0x10111855:'je 0x10111a7d',0x10111863:'movss xmm0,DWORD PTR [eax+0x54]',0x1011186d:'subss xmm0,DWORD PTR [eax+0x54]',0x1011187b:'addss xmm0,DWORD PTR [eax+0x54]',0x10111880:'movss DWORD PTR [eax+0x54],xmm0',0x10111887:'call DWORD PTR [eax+0xd0]',0x1011188d:'mov eax,DWORD PTR [edi+0x4]',0x10111890:'add eax,0x20',0x101118b1:'addss xmm0,DWORD PTR [esp+0x18]',
0x101118dd:'mulss xmm2,xmm2',0x101118e1:'mulss xmm1,xmm1',0x101118e5:'mulss xmm0,xmm0',0x101118e9:'addss xmm2,xmm1',0x101118f0:'addss xmm2,xmm0',0x101118f4:'cvtps2pd xmm0,xmm2',0x101118f7:'ucomisd xmm1,xmm0',0x101118fb:'ja 0x10111903',0x101118fd:'sqrtsd xmm0,xmm0',0x10111910:'cvtsd2ss xmm2,xmm0',0x10111914:'movss xmm3,DWORD PTR [eax+0x28]',0x10111919:'movss xmm1,DWORD PTR [eax+0x2c]',0x1011191e:'movss xmm0,DWORD PTR [eax+0x30]',0x1011193c:'movq QWORD PTR [esi+0x20],xmm3',0x10111941:'mov DWORD PTR [esi+0x28],eax',0x10111944:'mov eax,DWORD PTR [edi+0x4]',0x1011194c:'xorps xmm0,XMMWORD PTR ds:0x101a13e0',0x10111953:'movss DWORD PTR [eax+0x28],xmm0',
0x10111978:'subss xmm2,DWORD PTR [ecx+0x4]',0x1011197d:'subss xmm1,DWORD PTR [ecx+0x8]',0x10111982:'subss xmm0,DWORD PTR [ecx]',0x101119b4:'lea eax,[esp+0x38]',0x101119be:'movss xmm0,DWORD PTR [esp+0x40]',0x101119c8:'addss xmm0,DWORD PTR [esp+0x28]',0x101119cf:'movss DWORD PTR [esp+0x44],xmm0',0x101119e9:'mulss xmm0,xmm0',0x101119ed:'mulss xmm1,xmm1',0x101119f1:'addss xmm1,xmm0',0x101119ff:'addss xmm1,xmm0',0x10111a03:'cvtps2pd xmm0,xmm1',0x10111a0d:'ja 0x10111a15',0x10111a0f:'sqrtsd xmm0,xmm0',0x10111a34:'cvtsd2ss xmm1,xmm0',0x10111a45:'addss xmm3,xmm0',0x10111a52:'subss xmm3,DWORD PTR [esp+0x34]',0x10111a58:'subss xmm2,xmm0',0x10111a65:'subss xmm2,DWORD PTR [esp+0x38]',0x10111a6b:'addss xmm4,xmm0',0x10111a75:'subss xmm4,DWORD PTR [esp+0x30]',0x10111a89:'mov eax,DWORD PTR [edi+0x4]',0x10111a96:'addss xmm2,xmm3',0x10111aa3:'addss xmm1,DWORD PTR [esp+0x8]',0x10111aa9:'addss xmm0,xmm4',
0x10111b00:'call eax',0x10111b0a:'je 0x10111b17',0x10111b0f:'subss xmm0,DWORD PTR [eax+0xe4]',0x10111b17:'addss xmm0,DWORD PTR ds:0x101a1390',0x10111b42:'movq QWORD PTR [ecx+0x50],xmm0',0x10111b4a:'mov DWORD PTR [ecx+0x58],eax',0x10111b50:'movq xmm0,QWORD PTR ds:0x10222f34',0x10111b58:'movq QWORD PTR [ecx+0x2c],xmm0',0x10111b5d:'mov eax,ds:0x10222f3c',0x10111b62:'mov DWORD PTR [ecx+0x34],eax',0x10111b6d:'movq QWORD PTR [ecx+0x20],xmm0',0x10111b75:'mov DWORD PTR [ecx+0x28],eax',0x10111b82:'call eax',0x10111b86:'je 0x10111bb1',0x10111b8f:'add ecx,0x74',0x10111b95:'movq xmm0,QWORD PTR [eax+0x50]',0x10111b9a:'movq QWORD PTR [ecx],xmm0',0x10111ba1:'mov DWORD PTR [ecx+0x8],eax',0x10111ba7:'mov DWORD PTR [eax+0xa0],0x1',0x10111bb1:'mov eax,DWORD PTR [esp+0x1c]',0x10111bb6:'mov DWORD PTR [esp],0x0',0x10111bbd:'push 0x3',0x10111bbf:'and DWORD PTR [eax+0x1a8],0xfffffdff',0x10111bc9:'mov DWORD PTR [eax+0xa0],0x1',0x10111bd6:'push esi',0x10111bd7:'push edi',0x10111bd8:'mov ecx,DWORD PTR [eax+0x1ec]',0x10111bf7:'ret 0x4',
0x10108b66:'movss xmm0,DWORD PTR [ecx]',0x10108b6a:'ucomiss xmm0,DWORD PTR [edx]',0x10108b6e:'test ah,0x44',0x10108b71:'jp 0x10108b97',0x10108b78:'ucomiss xmm0,DWORD PTR [edx+0x4]',0x10108b7d:'test ah,0x44',0x10108b80:'jp 0x10108b97',0x10108b87:'ucomiss xmm0,DWORD PTR [edx+0x8]',0x10108b8c:'test ah,0x44',0x10108b8f:'jp 0x10108b97',0x10108b91:'xor eax,eax',0x10108b94:'ret 0x4',0x10108b97:'mov eax,0x1',0x10108b9d:'ret 0x4',
0x1010b64a:'mov ecx,esi',0x1010b64e:'call DWORD PTR [eax+0xd0]',0x1010b654:'test eax,eax',0x1010b656:'je 0x1010b66a',0x1010b658:'mov eax,DWORD PTR [edi+0x4]',0x1010b65b:'mov ecx,DWORD PTR [esi+0x4]',0x1010b65e:'mov eax,DWORD PTR [eax+0x11c]',0x1010b664:'mov DWORD PTR [ecx+0x11c],eax',0x1010b66d:'ret 0x4',
0x10110d78:'mov DWORD PTR [esi+0x7c],0x1010b640',0x10110d80:'ret',0x101111c8:'mov DWORD PTR [esi+0x7c],0x10111760',0x101111d0:'ret',
0x10119feb:'call DWORD PTR [eax+0xd0]',0x10119ff6:'je 0x1011a00d',0x10119ffc:'movq QWORD PTR [esi+0x618],xmm0',0x1011a007:'mov DWORD PTR [esi+0x620],eax',0x1011a011:'push DWORD PTR [eax+0x20c]',0x1011a017:'call DWORD PTR ds:0x10222fb8',0x10119320:'jmp DWORD PTR ds:0x10222f94',0x1011a8ec:'call DWORD PTR ds:0x10222f70',0x1011a8fd:'mov eax,esi',0x10118599:'call 0x10118980',0x101185a3:'jne 0x101185b8',0x101185b0:'call 0x10118480',
}
for a,t in points.items():at(a,t)
factory={0xa:'test esi,esi',0xc:'jne 0x10108271',0xe:'call DWORD PTR ds:0x10222f9c',0x16:'je 0x1010826e',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x29:'je 0x10108282',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne 0x101082a9',0x32:'push 0x180',0x37:'push ecx',0x38:'call DWORD PTR ds:0x10223044',0x46:'je 0x101082a4',0x48:None,0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}
for base,vp in [(0x10108370,0x101e3414),(0x101089d0,0x101e30a0)]:
 for off,t in factory.items():
  if t and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):op,d=t.split();t=op+' '+hex(int(d,16)+base-0x10108250)
  at(base+off,t or f'mov DWORD PTR [eax],{hex(vp)}')
 ref=raw(0x10108430,0x5c);cur=raw(base,0x5c);assert ref[:0x4a]+ref[0x4e:]==cur[:0x4a]+cur[0x4e:]
tails={0x10115ec0:0x10108370,0x10115fd0:0x101089d0}
for a,d in tails.items():rel(a,d,0xe9)
expected_calls={0x10110d73:0x1010ba80,0x101111c3:0x1010ba80,0x1011178f:0x10119060,0x101117a5:0x10109c40,0x101117c9:0x10118590,0x101117f5:0x10118590,0x1011184e:0x10108b60,0x10111899:0x1011a8d0,0x101118c6:0x10119320,0x10111903:0x1016be90,0x1011199e:0x1011a8d0,0x101119b9:0x10119320,0x101119d5:0x10119320,0x10111a15:0x1016be90,0x10111ac1:0x10119fe0,0x10111b2b:0x10119fe0,0x10111bea:0x10101ff0}
direct={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in expected_ranges.values())};assert direct==expected_calls
for a,d in direct.items():rel(a,d)
branches=0
for a,t in ins.items():
 m=re.fullmatch(r'j\w+ (0x[0-9a-f]+)',t)
 if m:
  owner=next(((lo,hi)for lo,hi in expected_ranges.values()if lo<=a<hi),None)
  if owner:
   target=int(m[1],16);assert owner[0]<=target<owner[1]and target in ins or tails.get(a)==target,(hex(a),t);branches+=1
# Enumerate the comparison flag cases; do not model UCOMISS as an epsilon test.
for zf,pf,expected in [(1,0,False),(0,0,True),(1,1,True)]:
 masked=((zf<<6)|(pf<<2))&0x44;assert (masked.bit_count()%2==0)==expected
rt=[(0x101e3414,0x10201e9c,0x1021fc68,'CTriggerGravity',0x10110d70),(0x101e30a0,0x10201d88,0x1021fc08,'CTriggerTeleport',0x101111c0)]
for ix,(vp,col,ty,name,spawn)in enumerate(rt):
 assert struct.unpack('<I',raw(vp-4,4))[0]==col and struct.unpack('<5I',raw(col,20))[3]==ty and string(ty+8)=='.?AV'+name+'@@'
 slots={4:0x10017110,8:0x1000e1f0,0x2c:spawn,0x30:0x1000df90,0x34:0x10102480,0x38:0x10102b20,0x3c:0x10102890,0x40:0x1010e940}
 assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][ix]['slots']}==slots
 for off,d in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==d
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[t['name'],f['name']]=(ty,off,flags)
assert fields=={('TOGGLE','m_sMaster'):(1,0x17c,0),('ENTVARS','origin'):(8,8,0),('ENTVARS','velocity'):(7,0x20,0),('ENTVARS','basevelocity'):(7,0x2c,0),('ENTVARS','angles'):(7,0x50,0),('ENTVARS','v_angle'):(7,0x74,0),('ENTVARS','fixangle'):(0,0xa0,0),('ENTVARS','mins'):(7,0xdc,1),('ENTVARS','gravity'):(0,0x11c,0),('ENTVARS','flags'):(0,0x1a8,0),('ENTVARS','target'):(1,0x1cc,1),('ENTVARS','message'):(1,0x1d8,0),('ENTVARS','noise'):(17,0x1ec,0)}
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f70:'pfnVecToAngles',0x10222f94:'pfnMakeVectors',0x10222fb8:'pfnSetOrigin'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000') and raw(0x100b4ab0,7)==bytes.fromhex('bf482f2210f3a5')
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1 and struct.unpack('<4I',raw(0x101a13e0,16))==(0x80000000,)*4
sdk=(R/'external/hlsdk-portable/common/const.h').read_text()
for n,bit in [('FL_CLIENT',3),('FL_MONSTER',5),('FL_ONGROUND',9)]:assert re.search(n+r'\s+\(1<<'+str(bit)+r'\)',sdk)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'trigger_gravity':(781,0x10115ec0),'trigger_teleport':(802,0x10115fd0),'?GravityTouch@CTriggerGravity@@QAEXPAVCBaseEntity@@@Z':(141,0x1010b640),'?TeleportTouch@CTriggerTeleport@@QAEXPAVCBaseEntity@@@Z':(317,0x10111760)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==9 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS teleport-gravity:9 complete saved C,14 C/14 ASM/{rows} byte rows,{len(points)+2*len(factory)} checkpoints,{branches} primary branches,{len(direct)} direct calls,2 tails,5 API slots,13 native fields,4 exports; static only')
