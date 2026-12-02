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
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert e['primary']=='1003da40 1003ee20 1003e950 1001e600'.split() and not e['target_executed']
assert len(e['source_c'])==11 and len(e['ranges'])==11
assert e['exports']==[dict(name='?FlareThink@CFlare@@QAEXXZ',entry='0x1003da40',ordinal=130)]
for off,d in [(8,0x1011f680),(0x2c,0x1003ee20),(0x30,0x1003e950),(0x40,0x1001e600)]:assert struct.unpack('<I',raw(0x101a7bbc+off,4))[0]==d
assert struct.unpack('<d',raw(0x101ab018,8))[0]==6.9
anchors={
0x1003da46:'cmp DWORD PTR [eax+0x19c],0x0',0x1003da4d:'je 0x1003da7c',0x1003da4f:'push 0x64',0x1003da51:'push 0x20',0x1003da56:'mov DWORD PTR [esp+0x4],0x0',0x1003da5e:'mov DWORD PTR [esp],0x0',0x1003da65:'push 0x101a8ac8',0x1003da6a:'push 0x1',0x1003da7b:'ret',0x1003da7f:'mov DWORD PTR [esp],0x3dcccccd',0x1003da86:'call DWORD PTR [eax+0x8]',
0x1003da95:'comiss xmm0,DWORD PTR [ecx+0x208]',0x1003da9c:'jbe 0x1003db02',0x1003da9e:'cmp DWORD PTR [ecx+0x248],0x1',0x1003daa7:'mov DWORD PTR [ecx+0x160],0x0',0x1003dabb:'mov DWORD PTR [eax+0x248],0x2',0x1003dad7:'mov DWORD PTR [eax+0x114],0x0',0x1003daf9:'mov DWORD PTR [esi+0x78],0x0',0x1003db01:'ret',
0x1003db02:'comiss xmm0,DWORD PTR [ecx+0x1b8]',0x1003db09:'jbe 0x1003db5c',0x1003db0b:'push 0x64',0x1003db0d:'push 0x0',0x1003db12:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1003db1a:'mov DWORD PTR [esp],0x3e99999a',0x1003db45:'addsd xmm0,QWORD PTR ds:0x101ab018',0x1003db51:'movss DWORD PTR [eax+0x1b8],xmm0',
0x1003db5c:'test DWORD PTR [ecx+0x1a8],0x200',0x1003db66:'je 0x1003dbf9',0x1003db6c:'mov DWORD PTR [ecx+0x50],0x0',0x1003db76:'mov DWORD PTR [eax+0x58],0x0',0x1003db86:'test cl,cl',0x1003db88:'jns 0x1003dba3',0x1003db8a:'and ecx,0xffffff7f',0x1003db99:'or DWORD PTR [eax+0x118],0x2',0x1003dba3:'mov DWORD PTR [eax+0x10c],0x1',0x1003dbb3:'push eax',0x1003dbb4:'push esi',0x1003dbc0:'mov DWORD PTR [esi+0x80],0x10017ac0',0x1003dbcc:'je 0x1003dbd8',0x1003dbd0:'call DWORD PTR [eax+0x40]',0x1003dbd3:'and eax,0x2',0x1003dbd8:'mov eax,0x2',0x1003dbdd:'or eax,0x8',0x1003dbe0:'mov DWORD PTR [esi+0x108],eax',0x1003dbe9:'cmp DWORD PTR [eax+0x254],0x1',0x1003dbf0:'jne 0x1003dbf9',0x1003dbf2:'mov DWORD PTR [esi+0x7c],0x1011c7d0',
0x1003ee3a:'call DWORD PTR [eax+0x30]',0x1003ee43:'mov DWORD PTR [esi+0x168],0xd',0x1003ee4f:'je 0x1003ee61',0x1003ee61:'push 0x101af0cc',0x1003ee6f:'call DWORD PTR ds:0x10222f50',0x1003ee85:'mov DWORD PTR [esi+0x158],0xa',0x1003ee8f:'mov DWORD PTR [esi+0x15c],0xd',0x1003eea1:'comiss xmm1,xmm0',0x1003eea4:'cvttss2si eax,xmm1',0x1003eea8:'ja 0x1003eeaf',0x1003eeaa:'mov eax,0x1',0x1003eeaf:'mov DWORD PTR [esi+0x1f4],eax',
0x1003eeb5:'cmp DWORD PTR [esi+0x110],0x0',0x1003eeca:'sub ecx,DWORD PTR [eax+0x98]',0x1003eed0:'mov DWORD PTR [esi+0x110],ecx',0x1003eed6:'je 0x1003eec0',0x1003eed8:'mov eax,DWORD PTR [esi+0x174]',0x1003eee2:'mov DWORD PTR [esi+0x110],eax',0x1003eeee:'cmp eax,0x1',0x1003eef1:'jne 0x1003f0c9',0x1003eefc:'mov DWORD PTR [esi+0x78],0x1003da40',0x1003ef03:'mov DWORD PTR [esp],0x0',0x1003ef0a:'call DWORD PTR [eax+0x8]',0x1003ef14:'mov DWORD PTR [eax+0x160],0xa5',0x1003f0cd:'mov DWORD PTR [edx+0x160],0x63',0x1003f0da:'cmp DWORD PTR [edx+0x248],0x2',0x1003f0e3:'mov DWORD PTR [edx+0x160],0x0',0x1003f0f2:'mov ecx,0x101af0cc',0x1003f0fd:'mov DWORD PTR [esi+0x10c],ecx',0x1003f104:'ret',
0x1001e600:'mov eax,DWORD PTR [ecx+0x108]',0x1001e606:'or eax,0x2',0x1001e609:'ret',0x1003e971:'mov eax,DWORD PTR [esi+0x16c]',0x1003e97c:'je 0x1003e987',0x1003e987:'mov eax,DWORD PTR [esi+0x170]',0x1003e990:'je 0x1003e99b',0x10116a34:'jmp DWORD PTR ds:0x10222f4c',
}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1003da72,0x100fc9f0),(0x1003daf1,0x100fc9f0),(0x1003db2e,0x100fc9f0),(0x1003dbb5,0x10119fe0),(0x1003ee7a,0x1011d150),(0x10017ac6,0x1011c7d0)]:rel(a,d)
assert [(a,t)for a,t in ins.items()if 0x1003ee20<=a<0x1003f105 and t.startswith('call 0x')]==[(0x1003ee7a,'call 0x1011d150')]
assert not any('0x10223000' in t for a,t in ins.items()if 0x1003da40<=a<0x1003dbfb)
packets=[(0x1003ef10,0x1003ef6e,0x1003ef42,0x101aaf98,'aurora/signal.aur'),(0x1003ef6e,0x1003efc5,0x1003ef99,0x101aafac,'aurora/blacksmoke.aur'),(0x1003efc5,0x1003f019,0x1003efed,0x101aafc4,'aurora/flare_sparks.aur'),(0x1003f019,0x1003f070,0x1003f044,0x101aafdc,'aurora/flare_glow.aur'),(0x1003f070,0x1003f0c7,0x1003f098,0x101ae008,'aurora/flare_extinguish.aur')]
for lo,hi,push,ptr,path in packets:
 body={a:t for a,t in ins.items()if lo<=a<hi}
 seq=[t for t in body.values()if t.startswith('call DWORD PTR ds:')]
 assert seq==['call DWORD PTR ds:'+hex(x)for x in [0x10223000,0x10223064,0x10223010,0x10223020,0x10223008,0x10223020,0x10223010,0x10223004]]
 assert sum(t=='push 0x2'for t in body.values())==1
 assert sum(t=='push DWORD PTR ds:0x10226490'for t in body.values())==1
 assert sum(t=='push 0x101af0cc'for t in body.values())==1
 at(push,f'push {ptr:#x}');assert raw(ptr,len(path)+1)==path.encode()+b'\0'
 for a,t in body.items():
  if t=='call DWORD PTR ds:0x10223008':at(a-2,'push 0x0')
 short=max(a for a,t in body.items()if t=='call DWORD PTR ds:0x10223010');at(short-2,'push 0x0')
expected=[(0x1003e958,0x10116990),(0x1003e962,0x10116990),(0x1003e96c,0x10116990),(0x1003e97f,0x10116940),(0x1003e993,0x10116940)]+[(a,0x10116a30)for a in [0x1003e9a0,0x1003e9aa,0x1003e9b4,0x1003e9be,0x1003e9c8,0x1003e9d2,0x1003e9dc]]
for a,d in expected:rel(a,d)
assert [(a,int(t[5:],16))for a,t in ins.items()if 0x1003e950<=a<0x1003e9e5 and t.startswith('call 0x')]==expected
for a,ptr,sample in [(0x1003e99b,0x101a8ac8,'flare_burn'),(0x1003e9a5,0x101aaff4,'flare_ignite'),(0x1003e9af,0x101a8ae8,'flare_movement1'),(0x1003e9b9,0x101a8b0c,'flare_movement2'),(0x1003e9c3,0x101af118,'flare_movement3'),(0x1003e9cd,0x101af13c,'flare_strike1'),(0x1003e9d7,0x101af15c,'flare_strike2')]:
 at(a,f'push {ptr:#x}');v=('weapons/flare/'+sample+'.wav').encode()+b'\0';assert raw(ptr,len(v))==v
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==4 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS world flare lifecycle: 11 C / 11 ASM / {rows} byte rows; 4 new; owner/strict deadlines, pickup flags, Spawn/FallInit, five Particle packets, model overrides and precache')
