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
slots={int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}
for off,d in slots.items():assert struct.unpack('<I',raw(0x101b4b78+off,4))[0]==d
expected={0x2c:0x1005d330,0x30:0x1005d170,0x13c:0x1005ccc0,0x144:0x1005cba0,0x14c:0x1005cd20,0x158:0x1005cd60,0x198:0x1011f5d0,0x1a4:0x1005d210,0x1c4:0x1005d400,0x1cc:0x1005d320,0x1d4:0x1005cc00}
assert all(slots[o]==d for o,d in expected.items())
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==.5
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
rv=struct.unpack_from('<I',b,nt+120)[0];x=struct.unpack('<IIHHIIIIIII',raw(base+rv,40));ob,nf,nn,funcs,names,ords=x[5:]
found=[];wanted={0x1005d490:('weapon_hammer',822),0x1005d4a0:('weapon_nightstick',829)}
for i in range(nn):
 nm=base+struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];entry=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if entry in wanted:
  name,ordinal=wanted[entry];assert raw(nm,len(name)+1)==name.encode()+b'\0' and ob+oi==ordinal;found.append(dict(name=name,entry=hex(entry),ordinal=ordinal))
assert len(found)==2 and found==e['exports']
# Independently compare every instruction of the full motion bodies. Branch
# targets inside each body normalize to offsets; external call targets stay exact.
def normalized(path,start,end):
 out={};pos=start
 for line in path.read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   a=int(m[1],16);bs=bytes.fromhex(m[2]);assert a==pos and raw(a,len(bs))==bs;pos+=len(bs)
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
   a=int(parts[0][:-1],16);t=' '.join(parts[2].split());m=re.fullmatch(r'(j\w+) 0x([0-9a-f]+)',t)
   if m and start<=int(m[2],16)<end:t=m[1]+' BODY+'+hex(int(m[2],16)-start)
   out[a-start]=t
 assert pos==end
 return out
old=normalized(R/'analysis/server-axe/100211a0-0.asm',0x100211a0,0x100215ab)
new=normalized(P/'1005cd60-0.asm',0x1005cd60,0x1005d16b)
assert old.keys()==new.keys()
diff={k:(old[k],new[k])for k in old if old[k]!=new[k]}
assert diff=={0xac:('push 0x4','push 0xd'),0x138:('push 0x6','push 0xe'),0x1ea:('push 0x4','push 0xa'),0x2f5:('push 0x5','push 0xb'),0x393:('push 0x6','push 0xc')},diff
anchors={
0x1005cb70:'jne 0x1005cb99',0x1005cb72:'push 0x1f8',0x1005cb88:'mov DWORD PTR [eax],0x101b4b78',0x1005cb8e:'mov DWORD PTR [eax+0x4],esi',0x1005cb94:'xor eax,eax',0x1005cb96:'mov DWORD PTR [eax+0x4],esi',
0x1005cbab:'je 0x1005cbd4',0x1005cbaf:'call DWORD PTR [eax+0x20]',0x1005cbb4:'je 0x1005cbd4',0x1005cbbf:'push 0x1',0x1005cbc1:'push 0x101b4e98',0x1005cbc6:'push 0x101addac',0x1005cbdd:'push 0x1',0x1005cbdf:'push 0x101a9af4',
0x1005cc17:'ja 0x1005ccb1',0x1005cc28:'ja 0x1005ccb1',0x1005cc39:'ja 0x1005ccb1',0x1005cc3b:'cmp DWORD PTR [esi+0x128],0x0',0x1005cc44:'cmp DWORD PTR [esi+0x140],0x0',0x1005cc4d:'push 0x257',0x1005cc52:'push 0x0',0x1005cc54:'call DWORD PTR ds:0x102230b0',0x1005cc5d:'cmp eax,0x32',0x1005cc60:'jne 0x1005ccb1',0x1005cc62:'push 0x2',0x1005cc64:'push 0x0',0x1005cc66:'call DWORD PTR ds:0x102230b0',0x1005cc72:'je 0x1005cca1',0x1005cc77:'je 0x1005cc8f',0x1005cc7c:'jne 0x1005ccb1',0x1005cc7e:'push eax',0x1005cc85:'push 0x9',0x1005cc97:'push 0x7',0x1005cca9:'push 0x6',
0x1005ccd6:'mov DWORD PTR [eax+0x18],ecx',0x1005ccd9:'mov DWORD PTR [eax+0x8],0x0',0x1005cce0:'mov DWORD PTR [eax+0xc],0xffffffff',0x1005cce7:'mov DWORD PTR [eax+0x10],0x0',0x1005ccee:'mov DWORD PTR [eax+0x14],0xffffffff',0x1005ccf5:'mov DWORD PTR [eax+0x1c],0xffffffff',0x1005ccfc:'mov DWORD PTR [eax],0x2',0x1005cd02:'mov DWORD PTR [eax+0x4],0x0',0x1005cd09:'mov DWORD PTR [eax+0x20],0xc',0x1005cd10:'mov DWORD PTR [eax+0x28],0x1',0x1005cd1d:'ret 0x4',
0x1005cd27:'push 0x2',0x1005cd2b:'call DWORD PTR [eax+0x198]',0x1005cd44:'addsd xmm0,QWORD PTR ds:0x101a1e48',0x1005cd50:'movss DWORD PTR [eax+0x308],xmm0',
0x1005d1ce:'je 0x1005d1d9',0x1005d1e2:'je 0x1005d1ed',0x1005d1f5:'je 0x1005d20b',0x1005d1f9:'call DWORD PTR [eax+0x20]',0x1005d1fe:'je 0x1005d20b',
0x1005d223:'ja 0x1005d2c1',0x1005d231:'push 0x101b4ecc',0x1005d23b:'push 0x2',0x1005d23d:'push 0x0',0x1005d23f:'call DWORD PTR ds:0x102230b0',0x1005d24b:'je 0x1005d312',0x1005d254:'je 0x1005d2c3',0x1005d259:'jne 0x1005d2a4',0x1005d262:'mov DWORD PTR [esp],0x3e9eb852',0x1005d26b:'call DWORD PTR [eax+0x8]',0x1005d27a:'push 0x5',0x1005d27c:'mov DWORD PTR [eax+0x78],0x100e7140',0x1005d28c:'addss xmm0,DWORD PTR ds:0x101a1390',0x1005d296:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005d29e:'call DWORD PTR [eax+0x198]',0x1005d2b9:'movss DWORD PTR [esi+0x1d8],xmm0',0x1005d2c7:'push 0x4',0x1005d2cd:'call DWORD PTR [eax+0x198]',0x1005d2da:'mov DWORD PTR [esp],0x3e9eb852',0x1005d2e3:'call DWORD PTR [eax+0x8]',0x1005d2f4:'mov DWORD PTR [eax+0x78],0x100e7140',0x1005d308:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005d310:'jmp 0x1005d2ac',0x1005d316:'push 0x3',0x1005d318:'jmp 0x1005d2c9',
0x1005d34a:'call DWORD PTR [eax+0x30]',0x1005d353:'mov DWORD PTR [esi+0x168],0xc',0x1005d388:'mov DWORD PTR [esi+0x1e4],0xffffffff',0x1005d399:'cmp DWORD PTR [esi+0x110],0x0',0x1005d3ba:'sub ecx,DWORD PTR [eax+0x98]',0x1005d3c0:'mov DWORD PTR [esi+0x110],ecx',0x1005d3c6:'je 0x1005d3b0',0x1005d3d2:'mov DWORD PTR [esi+0x110],eax',0x1005d3e0:'mov DWORD PTR [eax+0x160],0x63',0x1005d3f5:'mov DWORD PTR [esi+0x10c],ecx',
0x1005d41b:'ja 0x1005d487',0x1005d431:'ja 0x1005d487',0x1005d43e:'ja 0x1005d487',0x1005d448:'push 0x0',0x1005d44a:'call DWORD PTR [eax+0x198]',0x1005d47f:'fadd DWORD PTR [eax]',0x1005d481:'fstp DWORD PTR [esi+0x1d8]',
}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1005cbcd,0x1011c1a0),(0x1005cbeb,0x1011c1a0),(0x1005d178,0x10116990),(0x1005d182,0x10116990),(0x1005d18c,0x10116990),(0x1005d196,0x10116a30),(0x1005d1a0,0x10116a30),(0x1005d1aa,0x10116a30),(0x1005d1b4,0x10116a30),(0x1005d1be,0x10116a30),(0x1005d1d1,0x10116940),(0x1005d1e5,0x10116940),(0x1005d205,0x10116990),(0x1005d236,0x100ea240),(0x1005d394,0x1011d150),(0x1005d407,0x1011ab20),(0x1005d472,0x1000f390)]:rel(a,d)
rel(0x1005d490,0x1005cb40,0xe9);rel(0x1005d4a0,0x1005cb40,0xe9)
assert raw(0x1005d320,6)==bytes.fromhex('b8 01 00 00 00 c3')
def body(lo,hi):return {a:t for a,t in ins.items()if lo<=a<=hi}
assert not any('[eax+0x24]'in t for t in body(0x1005ccc0,0x1005cd1f).values())
assert not any('0x21f0'in t or '0x128'in t or '0x140'in t for t in body(0x1005d210,0x1005d319).values())
assert [t for t in body(0x1005d210,0x1005d319).values()if t.startswith('call 0x')]==['call 0x100ea240']
assert not any('+0x78]'in t for t in body(0x1005cd20,0x1005cd58).values())
assert not any('0x128'in t or '0x140'in t for t in body(0x1005d400,0x1005d48b).values())
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==13 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Nightstick: 16 C / 16 ASM / {rows} byte rows / 13 new cards; alias/lifecycle/random idle/primary/motion; five exact sequence-only motion differences from Axe')
