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

primary='101078f0 10115cd0 10110710 1010c380 10109d10 1010faf0 1010f470 1010e980 10108550 10115f00 10110ed0 10112970 101132e0 10108790 10115f80 101110b0 1010d5a0 101100f0 1010f870 10113380'.split()
ends='1010794c 10115cd5 1011075c 1010c3ed 10109d39 1010fb4f 1010f4a1 1010e98f 101085ac 10115f05 10110f35 10112999 10113378 101087ec 10115f85 1011112c 1010d65b 1011014f 1010f8a1 10113562'.split()
expected_ranges={a:(int(a,16),int(hi,16))for a,hi in zip(primary,ends)}
assert e['primary']==primary and len(e['source_c'])==27 and len(e['ranges'])==28 and not e['target_executed']
assert {f['entry'][2:]:(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in primary}==expected_ranges
# Authored semantic checkpoints. Complete byte coverage is checked independently above.
points={
0x10109d19:'mov eax,DWORD PTR [edx+0x108]',0x10109d1f:'cmp eax,0xb',0x10109d22:'je 0x10109d35',0x10109d24:'cmp eax,0xa',0x10109d27:'je 0x10109d35',0x10109d29:'mov eax,DWORD PTR [ecx+0xdc]',0x10109d2f:'mov DWORD PTR [edx+0x120],eax',0x10109d36:'ret 0x4',
0x10110717:'mov DWORD PTR [eax+0x10c],0x1',0x10110729:'mov edx,DWORD PTR [esi+0xb8]',0x10110736:'push DWORD PTR [esi+0x20c]',0x1011073c:'call DWORD PTR ds:0x10222f50',0x10110742:'mov eax,DWORD PTR [edi+0x4]',0x10110748:'mov DWORD PTR [eax+0x108],0x0',0x10110752:'mov DWORD PTR [edi+0x7c],0x10109d10',0x1011075b:'ret',
0x1010c387:'mov edx,0x101e0354',0x1010c392:'mov cl,BYTE PTR [eax]',0x1010c394:'cmp cl,BYTE PTR [edx]',0x1010c3b9:'jne 0x1010c3df',0x1010c3bb:'push DWORD PTR [esi+0x8]',0x1010c3c3:'fdiv QWORD PTR ds:0x101a4710',0x1010c3cc:'fstp DWORD PTR [edi+0xdc]',0x1010c3d3:'mov DWORD PTR [esi+0xc],0x1',0x1010c3dc:'ret 0x4',0x1010c3ea:'ret 0x4',
0x1010e980:'mov ecx,DWORD PTR [ecx+0x14]',0x1010e983:'test ecx,ecx',0x1010e985:'je 0x1010e98c',0x1010e989:'call DWORD PTR [eax+0x40]',0x1010e98c:'xor eax,eax',0x1010e98e:'ret',
0x10110ed3:'push DWORD PTR [esi+0x4]',0x10110ede:'mov ecx,esi',0x10110ee5:'mov ecx,esi',0x10110eef:'mov DWORD PTR [eax+0x1fc],0x43480000',0x10110efc:'mov DWORD PTR [esi+0x150],0x43160000',0x10110f06:'cmp DWORD PTR [eax+0x1d0],0x0',0x10110f0d:'je 0x10110f33',0x10110f0f:'mov DWORD PTR [eax+0x10c],0x0',0x10110f1c:'add eax,0x8',0x10110f20:'push esi',0x10110f29:'mov DWORD PTR [esi+0x80],0x10112f60',0x10110f34:'ret',
0x101132e9:'mov edx,DWORD PTR [eax+0x4]',0x101132ec:'mov eax,DWORD PTR [edx+0x1a8]',0x101132f2:'test al,0x20',0x101132f4:'je 0x10113372',0x101132fb:'addss xmm0,DWORD PTR ds:0x101a1390',0x10113303:'movss DWORD PTR [edx+0x10],xmm0',0x10113308:'test eax,0x200',0x1011330d:'je 0x1011331a',0x1011330f:'and eax,0xfffffdff',0x10113314:'mov DWORD PTR [edx+0x1a8],eax',0x1011331e:'mov DWORD PTR [esp],0x0',0x10113325:'movss xmm2,DWORD PTR [eax+0x1fc]',0x1011332d:'movss xmm3,DWORD PTR [eax+0x44]',0x10113332:'movss xmm1,DWORD PTR [eax+0x48]',0x10113337:'movss xmm0,DWORD PTR [eax+0x4c]',0x1011333c:'mulss xmm0,xmm2',0x10113340:'mulss xmm3,xmm2',0x10113344:'mulss xmm1,xmm2',0x10113353:'movq QWORD PTR [edx+0x20],xmm3',0x10113358:'mov DWORD PTR [edx+0x28],eax',0x1011335b:'movss xmm0,DWORD PTR [ecx+0x150]',0x10113363:'addss xmm0,DWORD PTR [edx+0x28]',0x10113368:'movss DWORD PTR [edx+0x28],xmm0',0x1011336f:'call DWORD PTR [eax+0x8]',0x10113375:'ret 0x4',
0x10112976:'mov DWORD PTR [eax+0x10c],0x0',0x10112983:'add eax,0x8',0x10112987:'push esi',0x10112990:'mov DWORD PTR [esi+0x78],0x0',0x10112998:'ret',
0x101110bb:'ucomiss xmm0,DWORD PTR ds:0x10222f34',0x101110c3:'test ah,0x44',0x101110c6:'jp 0x101110f3',0x101110cd:'ucomiss xmm0,DWORD PTR ds:0x10222f38',0x101110d8:'jp 0x101110f3',0x101110df:'ucomiss xmm0,DWORD PTR ds:0x10222f3c',0x101110ea:'jp 0x101110f3',0x101110ec:'mov DWORD PTR [ecx+0x54],0x43b40000',0x101110fd:'test BYTE PTR [eax+0x1a4],0x2',0x10111104:'je 0x10111113',0x10111106:'mov DWORD PTR [eax+0x10c],0x0',0x10111113:'add eax,0x8',0x10111116:'mov DWORD PTR [esi+0x80],0x10112f60',0x10111120:'push eax',0x10111121:'push esi',0x1011112b:'ret',
0x1010d5ab:'mov esi,0x101dfe18',0x1010d5b5:'mov cl,BYTE PTR [eax]',0x1010d5dc:'jne 0x1010d5fe',0x1010d5de:'push DWORD PTR [edi+0x8]',0x1010d5e1:'call DWORD PTR ds:0x10223054',0x1010d5ea:'mov DWORD PTR [ebx+0x184],eax',0x1010d5f0:'mov DWORD PTR [edi+0xc],0x1',0x1010d5fe:'mov eax,0x101dfe08',0x1010d62a:'jne 0x1010d64c',0x1010d62c:'push DWORD PTR [edi+0x8]',0x1010d62f:'call DWORD PTR ds:0x10223054',0x1010d638:'mov DWORD PTR [ebx+0x180],eax',0x1010d63e:'mov DWORD PTR [edi+0xc],0x1',0x1010d658:'ret 0x4',
0x1011338e:'mov esi,DWORD PTR [ebx+0x4]',0x10113391:'mov eax,DWORD PTR [esi+0x108]',0x10113397:'cmp eax,0xc',0x1011339a:'ja 0x101133aa',0x1011339c:'movzx eax,BYTE PTR [eax+0x1011356c]',0x101133a3:'jmp DWORD PTR [eax*4+0x10113564]',0x101133ad:'test BYTE PTR [eax+0x1a4],0x4',0x101133b4:'je 0x101133c3',0x101133b6:'test BYTE PTR [esi+0x1a8],0x20',0x101133bd:'je 0x10113559',0x101133c3:'mov ecx,DWORD PTR [edi+0x180]',0x101133cb:'je 0x101133f2',0x101133da:'push eax',0x101133db:'push ebx',0x101133df:'push edi',0x101133e0:'push eax',0x101133f2:'movq xmm0,QWORD PTR [eax+0x44]',0x101133f7:'mov eax,DWORD PTR [eax+0x4c]',0x101133fa:'mov ecx,DWORD PTR [edi+0x184]',0x1011340a:'je 0x10113448',0x10113419:'push eax',0x1011341a:'push ebx',0x10113432:'fstp DWORD PTR [ebp+0x8]',0x1011343a:'mulss xmm1,xmm0',0x1011343e:'mulss xmm3,xmm0',0x10113442:'mulss xmm4,xmm0',0x10113457:'mov ecx,DWORD PTR [edi+0x4]',0x1011345d:'movss xmm0,DWORD PTR [ecx+0x1fc]',0x10113465:'ucomiss xmm0,xmm5',0x10113469:'test ah,0x44',0x1011346c:'jp 0x10113476',0x1011346e:'movss xmm0,DWORD PTR ds:0x101a1f1c',0x10113476:'mov eax,DWORD PTR [esi+0x10c]',0x1011347c:'mulss xmm4,xmm0',0x10113480:'mulss xmm3,xmm0',0x10113484:'mulss xmm1,xmm0',0x10113499:'je 0x10113559',0x1011349f:'cmp eax,0x4',0x101134a2:'je 0x10113559',0x101134a8:'test BYTE PTR [ecx+0x1a4],0x1',0x101134af:'je 0x10113505',0x101134bb:'addss xmm2,xmm1',0x101134c4:'addss xmm0,xmm4',0x101134c8:'addss xmm1,xmm3',0x101134d7:'movq QWORD PTR [esi+0x20],xmm2',0x101134dc:'mov DWORD PTR [esi+0x28],eax',0x101134e4:'comiss xmm0,xmm5',0x101134e7:'jbe 0x101134f3',0x101134e9:'and DWORD PTR [esi+0x1a8],0xfffffdff',0x101134f3:'push edi',0x10113502:'ret 0x4',0x1011350b:'test ecx,0x400000',0x10113511:'je 0x1011353d',0x10113518:'addss xmm0,xmm1',0x10113526:'addss xmm0,xmm3',0x10113534:'addss xmm0,xmm4',0x10113542:'or ecx,0x400000',0x1011354b:'movq QWORD PTR [esi+0x2c],xmm0',0x10113550:'mov DWORD PTR [esi+0x34],eax',0x10113553:'mov DWORD PTR [esi+0x1a8],ecx',0x1011355f:'ret 0x4',
0x1000e1fa:'push 0x0',0x1000e202:'call DWORD PTR [eax+0x4]',0x10119aa7:'or DWORD PTR [eax+0x1a8],0x40000000',0x10119ab4:'mov DWORD PTR [eax+0x1d0],0x0',
}
for a,t in points.items():at(a,t)
factory={0xa:'test esi,esi',0xc:'jne 0x10108271',0xe:'call DWORD PTR ds:0x10222f9c',0x16:'je 0x1010826e',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x29:'je 0x10108282',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne 0x101082a9',0x32:None,0x37:'push ecx',0x38:'call DWORD PTR ds:0x10223044',0x46:'je 0x101082a4',0x48:None,0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}
for base,vp,size in [(0x101078f0,0x101e0224,0xe0),(0x10108550,0x101e1a00,0x180),(0x10108790,0x101e2d00,0x188)]:
 for off,t in factory.items():
  if t and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):op,d=t.split();t=op+' '+hex(int(d,16)+base-0x10108250)
  at(base+off,t or (f'push {hex(size)}' if off==0x32 else f'mov DWORD PTR [eax],{hex(vp)}'))
 ref=raw(0x10108430,0x5c);cur=raw(base,0x5c)
 assert bytes(v for i,v in enumerate(ref)if i not in range(0x33,0x37)and i not in range(0x4a,0x4e))==bytes(v for i,v in enumerate(cur)if i not in range(0x33,0x37)and i not in range(0x4a,0x4e))
# Save/Restore wrappers forward full EAX and preserve the stream ABI.
save_points={0x10:'test eax,eax',0x12:'jne 0x1010fb0a',0x17:'ret 0x4',0x1a:'mov ecx,DWORD PTR [esi+0x4]',0x22:None,0x24:None,0x29:'mov edx,DWORD PTR [ecx+0x1d0]',0x35:'push esi',0x36:None,0x3d:'je 0x1010fb3f',0x41:'mov ecx,edi',0x43:'push eax',0x4c:'ret 0x4',0x4f:'add eax,DWORD PTR [ecx]',0x51:'mov ecx,edi',0x53:'push eax',0x5c:'ret 0x4'}
restore_points={0xe:'test eax,eax',0x10:'jne 0x1010f487',0x14:'ret 0x4',0x17:'mov ecx,DWORD PTR [ebp+0x8]',0x1a:None,0x1c:None,0x21:'push esi',0x22:None,0x2e:'ret 0x4'}
for base,refbase,ps,count,table,label in [(0x1010faf0,0x1010faf0,save_points,1,0x1021a570,0x101e0340),(0x101100f0,0x1010faf0,save_points,2,0x1021a250,0x101e2e20),(0x1010f470,0x1010f470,restore_points,1,0x1021a570,0x101e0340),(0x1010f870,0x1010f470,restore_points,2,0x1021a250,0x101e2e20)]:
 for off,t in ps.items():
  if t and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):op,d=t.split();t=op+' '+hex(int(d,16)+base-refbase)
  if t is None:t='push '+hex(count if off in [0x22,0x1a] and ps is save_points or off==0x1a and ps is restore_points else table if off in [0x24,0x1c] else label)
  # Restore's label occupies22, whereas Save's count occupies22.
  if ps is restore_points and off==0x22:t='push '+hex(label)
  at(base+off,t)
tails={0x10115cd0:0x101078f0,0x10115f00:0x10108550,0x10115f80:0x10108790}
for a,d in tails.items():rel(a,d,0xe9)
expected_calls={0x1010c3be:0x1016f5ec,0x1010c3e2:0x1000dba0,0x1010fafb:0x10018000,0x1010fb34:0x1011adc0,0x1010fb44:0x1011adc0,0x1010f479:0x10017f30,0x1010f497:0x10117010,0x10110ed6:0x10102b80,0x10110ee0:0x1010ba80,0x10110ee7:0x10017ad0,0x10110f21:0x10119fe0,0x10112988:0x10119fe0,0x101110f5:0x1010ba80,0x10111122:0x10119fe0,0x1010d64f:0x10102480,0x101100fb:0x10102b20,0x10110134:0x1011adc0,0x10110144:0x1011adc0,0x1010f879:0x10102890,0x1010f897:0x10117010,0x101133e1:0x100b8240,0x1011341b:0x100b81e0,0x101134f4:0x10119900}
direct={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in expected_ranges.values())};assert direct==expected_calls
for a,d in direct.items():rel(a,d)
branches=0
for a,t in ins.items():
 m=re.fullmatch(r'j\w+ (0x[0-9a-f]+)',t)
 if m:
  owner=next(((lo,hi)for lo,hi in expected_ranges.values()if lo<=a<hi),None)
  if owner:
   target=int(m[1],16);assert owner[0]<=target<owner[1]and target in ins or tails.get(a)==target,(hex(a),t);branches+=1
sw=e['switch'];assert sw==dict(jump_table='0x10113564',targets=[0x10113559,0x101133aa],map_address='0x1011356c',indices=[0,1,1,1,1,1,1,0,0,1,1,1,0])
assert struct.unpack('<2I',raw(0x10113564,8))==tuple(sw['targets']) and list(raw(0x1011356c,13))==sw['indices']
assert [i for i,n in enumerate(sw['indices'])if sw['targets'][n]==0x10113559]==[0,7,8,12]
rt=[(0x101e0224,0x10201370,0x1021f884,'CFrictionModifier',0x10110710,0x1010c380,0x1010faf0,0x1010f470,0x1010e980,0x1000e2a0,0x1000e2b0),(0x101e1a00,0x102017a0,0x1021fa04,'CTriggerMonsterJump',0x10110ed0,0x10102480,0x10102b20,0x10102890,0x1010e940,0x10112970,0x101132e0),(0x101e2d00,0x10201c80,0x1021fbac,'CTriggerPush',0x101110b0,0x1010d5a0,0x101100f0,0x1010f870,0x1010e940,0x1000e2a0,0x10113380)]
for ix,(vp,col,ty,name,spawn,kv,save,restore,caps,think,touch)in enumerate(rt):
 assert struct.unpack('<I',raw(vp-4,4))[0]==col and struct.unpack('<5I',raw(col,20))[3]==ty and string(ty+8)=='.?AV'+name+'@@'
 slots={4:0x10017110,8:0x1000e1f0,0x2c:spawn,0x30:0x1000df90,0x34:kv,0x38:save,0x3c:restore,0x40:caps,0xe0:think,0xe4:touch}
 assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][ix]['slots']}==slots
 for off,d in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==d
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'] and n==1;fields[t['name'],f['name']]=(ty,off,flags)
assert fields=={('ENTVARS','origin'):(8,8,0),('ENTVARS','velocity'):(7,0x20,0),('ENTVARS','basevelocity'):(7,0x2c,0),('ENTVARS','movedir'):(7,0x44,0),('ENTVARS','solid'):(10,0x10c,0),('ENTVARS','movetype'):(10,0x108,0),('ENTVARS','friction'):(0,0x120,0),('ENTVARS','spawnflags'):(10,0x1a4,0),('ENTVARS','flags'):(0,0x1a8,0),('ENTVARS','targetname'):(1,0x1d0,1),('ENTVARS','speed'):(0,0x1fc,0),('BASE','m_fNextThink'):(15,0x58,0),('TOGGLE','m_flHeight'):(0,0x150,0),('FRICTION','m_frictionFraction'):(0,0xdc,0),('PUSH','m_iszPushVel'):(1,0x180,0),('PUSH','m_iszPushSpeed'):(1,0x184,0)}
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10223054:'pfnAllocString'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000') and raw(0x100b4ab0,7)==bytes.fromhex('bf482f2210f3a5')
for a,fmt,value in [(0x101a1390,'f',1.0),(0x101a1f1c,'f',100.0),(0x101a4710,'d',100.0)]:assert struct.unpack('<'+fmt,raw(a,struct.calcsize('<'+fmt)))[0]==value
literals={0x101e0354:'modifier',0x101e0340:'CFrictionModifier',0x101dfe18:'m_iszPushSpeed',0x101dfe08:'m_iszPushVel',0x101e2e20:'CTriggerPush'}
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
for a,s in literals.items():assert string(a)==s
sdk=(R/'external/hlsdk-portable/common/const.h').read_text()
for n,bit in [('FL_MONSTER',5),('FL_ONGROUND',9),('FL_BASEVELOCITY',22),('FL_KILLME',30)]:assert re.search(n+r'\s+\(1<<'+str(bit)+r'\)',sdk)
for n,num in [('MOVETYPE_NONE',0),('MOVETYPE_PUSH',7),('MOVETYPE_NOCLIP',8),('MOVETYPE_FOLLOW',12),('MOVETYPE_BOUNCE',10),('MOVETYPE_BOUNCEMISSILE',11),('SOLID_BSP',4)]:assert re.search(n+r'\s+'+str(num)+r'\b',sdk)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'func_friction':(579,0x10115cd0),'trigger_monsterjump':(786,0x10115f00),'trigger_push':(794,0x10115f80),'?ChangeFriction@CFrictionModifier@@QAEXPAVCBaseEntity@@@Z':(50,0x10109d10)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==20 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS trigger-physics:20 complete saved C,27 C/28 ASM/{rows} byte rows,{len(points)+3*len(factory)+2*len(save_points)+2*len(restore_points)} checkpoints,{branches} primary branches,{len(direct)} direct calls,3 tails,4 API slots,16 native fields,4 exports,13-case switch; static only')
