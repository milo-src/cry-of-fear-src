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
assert len(e['primary'])==len(e['source_c'])==len(e['ranges'])==24 and not e['exports']
slots={0x38:0x1011f200,0x3c:0x1011ea60,0x4c:0x1011f6b0,0x120:0x1001e0d0,0x124:0x1001e760,0x128:0x1001e0b0,0x12c:0x1001e5d0,0x130:0x1001e5c0,0x13c:0x1003dc00,0x150:0x1001f040,0x154:0x1001e5f0,0x16c:0x1011f5c0,0x174:0x1001e120,0x178:0x1001ed20,0x17c:0x1001ed30,0x180:0x1001f080,0x18c:0x10018cb0,0x1ac:0x1001ed50,0x1b0:0x1001f070,0x1b4:0x1001e920,0x1b8:0x1001e930,0x1bc:0x1001e0c0,0x1c0:0x1001e980,0x1c8:0x1011ece0}
assert set(e['primary'])=={f'{v:08x}'for v in slots.values()}
for off,d in slots.items():assert struct.unpack('<I',raw(0x101a7bbc+off,4))[0]==d
assert struct.unpack('<I',raw(0x101a7bbc+0x184,4))[0]==0x1011d030
for a,d in [(0x101de3b0+0x1c,0x100fc2d0),(0x101d608c+0x1c,0x100c8920)]:assert struct.unpack('<I',raw(a,4))[0]==d
for a,f in [(0x101a9720,.75),(0x101bef50,24.),(0x101a1370,0.),(0x101a1ee4,16.)]:assert struct.unpack('<f',raw(a,4))[0]==f
assert raw(0x101af17c,7)==b'flares\0' and raw(0x101e67ec,7)==b'CFlare\0'
expected=[(12,'m_bThrowing',0x1f8),(15,'m_fNextBurnTime',0x1fc),(12,'m_bThrown',0x1f9)]
for i,(ty,name,off)in enumerate(expected):
 a=0x1021b820+16*i;t,nm,o,c,f=struct.unpack('<IIIhH',raw(a,16));assert(t,o,c,f)==(ty,off,1,0) and raw(nm,len(name)+1)==name.encode()+b'\0'
 q=e['save_tables'][0]['fields'][i];assert(q['type_id'],q['name'],int(q['offset'],16),q['count'],q['flags'])==(ty,name,off,1,0)
noops='1001e760 1001e5d0 1001e5c0 1001f040 1001e5f0 1001ed20 1001ed30 1001ed50 1001f070 1001e920 1001e930 1001e980'.split()
for a in noops:
 at(int(a,16),'ret 0x0');assert raw(int(a,16),3)==bytes.fromhex('c20000')
 q=next(q for q in e['ranges']if q['entry']=='0x'+a);assert int(q['end_exclusive'],16)-int(q['start'],16)==3
for a,expected_bytes in [(0x1001e0b0,'33c0c3'),(0x1001f080,'33c0c3'),(0x1001e120,'8bc1c3'),(0x1011f5c0,'83c8ffc3'),(0x1001e0c0,'d90520971a10c3')]:
 q=next(q for q in e['ranges']if int(q['entry'],16)==a);bs=bytes.fromhex(expected_bytes);assert raw(a,len(bs))==bs and int(q['end_exclusive'],16)-a==len(bs)
anchors={0x10018cb0:'mov eax,DWORD PTR [ecx]',0x10018cb2:'push ecx',0x10018cb3:'call DWORD PTR [eax+0x184]',0x10018cb9:'mov eax,0x1',0x10018cbe:'ret',0x1001e0d3:'mov eax,DWORD PTR [ebp+0x8]',0x1001e0d6:'mov DWORD PTR [eax],0x0',0x1001e0dc:'mov DWORD PTR [eax+0x4],0x0',0x1001e0e3:'mov DWORD PTR [eax+0x8],0x0',0x1001e0eb:'ret 0x4',
0x1003dc0d:'add ecx,DWORD PTR [eax+0x98]',0x1003dc16:'mov DWORD PTR [eax+0x18],ecx',0x1003dc19:'mov DWORD PTR [eax+0x8],0x101af17c',0x1003dc20:'mov DWORD PTR [eax+0xc],0x5',0x1003dc27:'mov DWORD PTR [eax+0x10],0x0',0x1003dc2e:'mov DWORD PTR [eax+0x14],0xffffffff',0x1003dc35:'mov DWORD PTR [eax+0x1c],0xffffffff',0x1003dc3c:'mov DWORD PTR [eax],0x2',0x1003dc42:'mov DWORD PTR [eax+0x4],0x0',0x1003dc49:'mov DWORD PTR [eax+0x20],0xd',0x1003dc50:'mov DWORD PTR [eax+0x28],0x1',0x1003dc57:'mov eax,0x1',0x1003dc5d:'ret 0x4',
0x1011ea6e:'test eax,eax',0x1011ea70:'jne 0x1011ea77',0x1011ea74:'ret 0x4',0x1011ea77:'mov ecx,DWORD PTR [ebp+0x8]',0x1011ea7a:'push 0x3',0x1011ea7c:'push 0x1021b820',0x1011ea81:'push esi',0x1011ea82:'push 0x101e67ec',0x1011ea8e:'ret 0x4',
0x1011f210:'test eax,eax',0x1011f212:'jne 0x1011f21a',0x1011f217:'ret 0x4',0x1011f222:'push 0x3',0x1011f224:'push 0x1021b820',0x1011f229:'mov edx,DWORD PTR [ecx+0x1d0]',0x1011f236:'push 0x101e67ec',0x1011f23b:'test edx,edx',0x1011f23d:'je 0x1011f24f',0x1011f23f:'add eax,edx',0x1011f241:'mov ecx,edi',0x1011f24f:'add eax,DWORD PTR [ecx]',0x1011f251:'mov ecx,edi',0x1011f24c:'ret 0x4',0x1011f25c:'ret 0x4',
0x1011ece0:'mov edx,ecx',0x1011ece2:'push edx',0x1011ecec:'mov DWORD PTR [eax+0xbc],0x0',0x1011ecff:'mov DWORD PTR [eax+0xc0],0x0',0x1011ed09:'mov ecx,DWORD PTR ds:0x10222ee4',0x1011ed0f:'push DWORD PTR [edx+0x160]',0x1011ed17:'call DWORD PTR [eax+0x1c]',0x1011ed1a:'ret',
0x1011f6cb:'subss xmm2,xmm3',0x1011f6d4:'subss xmm1,xmm3',0x1011f6d8:'addss xmm0,DWORD PTR ds:0x101a1370',0x1011f6e3:'movq QWORD PTR [edx+0xc4],xmm2',0x1011f6f3:'mov DWORD PTR [edx+0xcc],eax',0x1011f6f9:'mov ecx,DWORD PTR [ecx+0x4]',0x1011f706:'addss xmm2,xmm3',0x1011f70f:'addss xmm1,xmm3',0x1011f713:'addss xmm0,DWORD PTR ds:0x101a1ee4',0x1011f726:'movq QWORD PTR [ecx+0xd0],xmm2',0x1011f72e:'mov DWORD PTR [ecx+0xd8],eax',0x1011f737:'ret'}
for a,t in anchors.items():at(a,t)
calls=[(0x1011ea69,0x1011e7a0),(0x1011ea87,0x10117010),(0x1011f20b,0x1011ede0),(0x1011f244,0x1011adc0),(0x1011f254,0x1011adc0)]
for a,d in calls:rel(a,d)
assert sorted((a,int(t[5:],16))for a,t in ins.items()if t.startswith('call 0x'))==calls
assert not any('+0x24]'in t for a,t in ins.items()if 0x1003dc00<=a<0x1003dc5e)
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(cards)==24 and {q['address'][2:]for q in cards}==set(e['primary'])
print(f'PASS flare descriptor/save/shared slots: 24 C / 24 ASM / {rows} byte rows; 3 overlapping descriptors, 24 vtable bindings, exact stub bodies, lost stack arguments/EAX, ItemInfo flags untouched')
