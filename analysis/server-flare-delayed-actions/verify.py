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
assert e['primary']=='1003dd10 1003f110 1003eb10'.split() and len(e['source_c'])==len(e['ranges'])==5
assert {(q['name'],q['entry'],q['ordinal'])for q in e['exports']}=={('?Ignite@CFlare@@QAEXXZ','0x1003dd10',145),('?Redeploy@CFlare@@QAEXXZ','0x1003eb10',237),('?ThrowRemove@CFlare@@QAEXXZ','0x1003f110',329)}
for off,d in [(8,0x1011f680),(0x160,0x1011dfd0),(0x198,0x1011f5d0)]:assert struct.unpack('<I',raw(0x101a7bbc+off,4))[0]==d
for a,x in [(0x101ab018,6.9),(0x101a1e88,1.5),(0x101ae0b8,.86)]:assert struct.unpack('<d',raw(a,8))[0]==x
anchors={0x1003dd15:'movss xmm0,DWORD PTR ds:0x10226730',0x1003dd20:'addss xmm0,DWORD PTR [eax]',0x1003dd2e:'movss DWORD PTR [eax+0x208],xmm0',0x1003dd4d:'mov DWORD PTR [eax+0x248],0x1',0x1003dd39:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1003dd41:'mov DWORD PTR [esp],0x3f800000',0x1003dd5d:'push 0x0',0x1003dd88:'mov DWORD PTR [esp],0x3e99999a',0x1003dd94:'push 0x1',0x1003dda9:'cmp BYTE PTR [esi+0x1f9],0x0',0x1003ddb7:'addsd xmm0,QWORD PTR ds:0x101ab018',0x1003ddc3:'movss DWORD PTR [esi+0x1fc],xmm0',0x1003ddcb:'jne 0x1003ddda',0x1003ddd3:'or DWORD PTR [eax+0x5d0],0x10',0x1003df62:'jmp DWORD PTR ds:0x10223004',
0x1003f130:'push 0x8',0x1003f138:'push 0x0',0x1003f14c:'mov DWORD PTR [eax+0x248],0x0',0x1003f162:'cmp DWORD PTR [ecx+eax*4+0x2540],0x1',0x1003f16a:'jl 0x1003f1d2',0x1003f16c:'cmp BYTE PTR [esi+0x1fa],0x0',0x1003f173:'jne 0x1003f45f',0x1003f17e:'mov DWORD PTR [esi+0x78],0x1003eb10',0x1003f185:'mov DWORD PTR [esp],0x3f000000',0x1003f18c:'call DWORD PTR [eax+0x8]',0x1003f1a1:'addsd xmm0,QWORD PTR ds:0x101a1e88',0x1003f1ad:'movss DWORD PTR [eax+0x308],xmm0',0x1003f1b5:'movss DWORD PTR [esi+0x1d8],xmm0',0x1003f1bd:'movss DWORD PTR [esi+0x1d0],xmm0',0x1003f1c5:'movss DWORD PTR [esi+0x1cc],xmm0',0x1003f1d2:'cmp DWORD PTR [ecx+0x2534],0x0',0x1003f1db:'push 0x1',0x1003f1e4:'push 0x101ade50',0x1003f1f8:'push 0x101ade50',0x1003f221:'je 0x1003f454',0x1003f27c:'mov BYTE PTR [eax],0x0',0x1003f2bd:'mov DWORD PTR [eax+0x3dc],0x0',0x1003f31c:'mov BYTE PTR [eax],0x0',0x1003f35d:'mov DWORD PTR [eax+0x3e0],0x0',0x1003f3b9:'mov BYTE PTR [edi+0x214c],al',0x1003f3fd:'mov DWORD PTR [eax+0x3e4],0x0',0x1003f41e:'btr ecx,eax',0x1003f438:'add eax,DWORD PTR [esi+0x110]',0x1003f44d:'call DWORD PTR [eax+0x90]',0x1003f458:'call DWORD PTR [eax+0x160]',
0x1003eb2a:'push 0x8',0x1003eb32:'push 0x1',0x1003eb51:'and DWORD PTR [eax+0x5d0],0xffffffef',0x1003eb5b:'mov BYTE PTR [esi+0x1fa],0x0',0x1003eb62:'mov BYTE PTR [esi+0x1f8],0x0',0x1003eb69:'mov DWORD PTR [eax+0x160],0x0',0x1003eb76:'mov DWORD PTR [eax+0x248],0x0',0x1003eb83:'mov DWORD PTR [eax+0x1b8],0x0',0x1003eb90:'mov DWORD PTR [eax+0x208],0x0',0x1003eb9c:'call DWORD PTR [eax+0x198]',0x1003ebb4:'addsd xmm0,QWORD PTR ds:0x101ae0b8',0x1003ebc0:'movss DWORD PTR [eax+0x308],xmm0',0x1003ebc8:'movss DWORD PTR [esi+0x1d8],xmm0',0x1003ebd0:'movss DWORD PTR [esi+0x1d0],xmm0',0x1003ebd8:'movss DWORD PTR [esi+0x1cc],xmm0'}
for a,t in anchors.items():at(a,t)
calls=[(0x1003dd68,0x100fc9f0),(0x1003dd9c,0x100fc9f0),(0x1003f1dd,0x100f1c20),(0x1003f1e9,0x100e2380),(0x1003f1fd,0x100f1a50),(0x1003f204,0x100e2530),(0x1003f213,0x100f1df0),(0x1003f43f,0x100e2240)]
for a,d in calls:rel(a,d)
for entry in e['primary']:
 q=next(q for q in e['ranges']if q['entry']=='0x'+entry);lo,hi=int(q['start'],16),int(q['end_exclusive'],16);body={a:t for a,t in ins.items()if lo<=a<hi}
 assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==[(a,d)for a,d in calls if lo<=a<hi]
 assert not any('+0x1d4]'in t for t in body.values())
for lo,hi,pathpush,pathptr,name,attachment in [(0x1003ddda,0x1003de3b,0x1003de0f,0x101aaf98,'aurora/signal.aur',0),(0x1003de3b,0x1003de9f,0x1003de73,0x101aafac,'aurora/blacksmoke.aur',0),(0x1003de9f,0x1003df00,0x1003ded4,0x101aafc4,'aurora/flare_sparks.aur',0),(0x1003df00,0x1003df68,0x1003df38,0x101aafdc,'aurora/flare_glow.aur',2)]:
 body={a:t for a,t in ins.items()if lo<=a<hi};seq=[int(t.rsplit(':',1)[1],16)for t in body.values()if t.startswith(('call DWORD PTR ds:','jmp DWORD PTR ds:'))]
 assert seq==[0x10223000,0x10223064,0x10223010,0x10223020,0x10223008,0x10223020,0x10223010,0x10223004]
 at(pathpush,f'push {pathptr:#x}');assert raw(pathptr,len(name)+1)==name.encode()+b'\0'
 assert sum(t=='push 0x101adccc'for t in body.values())==1 and sum(t=='push 0x1'for t in body.values())==2
 assert sum(t=='mov eax,DWORD PTR [esi+0x160]'for t in body.values())==1
 assert not any('+0x16c]'in t for t in body.values())
 end=max(a for a,t in body.items()if t=='call DWORD PTR ds:0x10223010');at(end-2,f'push {attachment:#x}')
for lo,hi,slot,push in [(0x1003f27f,0x1003f2b7,1,0x1003f29e),(0x1003f31f,0x1003f357,2,0x1003f33e),(0x1003f3bf,0x1003f3f7,3,0x1003f3de)]:
 body={a:t for a,t in ins.items()if lo<=a<hi};seq=[t for t in body.values()if t.startswith('call')]
 assert seq==['call DWORD PTR ds:'+hex(x)for x in [0x10223000,0x10223008,0x10223008,0x10223004]];at(push,f'push {slot:#x}');at(push+8,'push 0x0')
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(cards)==3 and {q['address'][2:]for q in cards}==set(e['primary'])
print(f'PASS standalone flare delayed actions: 5 C / 5 ASM / {rows} byte rows; 3 new exports; Ignite/ThrowRemove/Redeploy, packet routes, inventory order and all four timers')
