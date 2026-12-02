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
for off,d in slots.items():assert struct.unpack('<I',raw(0x101aa13c+off,4))[0]==d
expected={0x2c:0x10021790,0x30:0x100215b0,0x13c:0x100210d0,0x144:0x10021050,0x14c:0x10021130,0x158:0x100211a0,0x198:0x1011f5d0,0x1a4:0x10021620,0x1c4:0x10021860,0x1cc:0x10021780,0x1d4:0x10021070}
assert all(slots[o]==d for o,d in expected.items())
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==.5
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
rv=struct.unpack_from('<I',b,nt+120)[0];x=struct.unpack('<IIHHIIIIIII',raw(base+rv,40));ob,nf,nn,funcs,names,ords=x[5:]
found=[]
for i in range(nn):
 nm=base+struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];entry=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if entry==0x100218f0:
  assert raw(nm,len(b'weapon_axe\0'))==b'weapon_axe\0';found.append(dict(name='weapon_axe',entry=hex(entry),ordinal=ob+oi))
assert found==e['exports']==[dict(name='weapon_axe',entry='0x100218f0',ordinal=810)]
anchors={
0x10021020:'jne 0x10021049',0x10021022:'push 0x1f8',0x10021038:'mov DWORD PTR [eax],0x101aa13c',0x1002103e:'mov DWORD PTR [eax+0x4],esi',0x10021044:'xor eax,eax',0x10021046:'mov DWORD PTR [eax+0x4],esi',
0x10021050:'push 0x0',0x10021052:'push 0x0',0x10021054:'push 0x101a9b48',0x10021059:'push 0x0',0x1002105b:'push 0x101a9af4',0x10021060:'push 0x101aa368',
0x10021084:'ja 0x100210c2',0x10021091:'ja 0x100210c2',0x1002109e:'ja 0x100210c2',0x100210a0:'cmp DWORD PTR [ecx+0x128],0x0',0x100210a9:'cmp DWORD PTR [ecx+0x140],0x0',0x100210b2:'push 0x257',0x100210b7:'push 0x0',0x100210b9:'call DWORD PTR ds:0x102230b0',
0x100210e6:'mov DWORD PTR [eax+0x18],ecx',0x100210e9:'mov DWORD PTR [eax+0x8],0x0',0x100210f0:'mov DWORD PTR [eax+0xc],0xffffffff',0x100210f7:'mov DWORD PTR [eax+0x10],0x0',0x100210fe:'mov DWORD PTR [eax+0x14],0xffffffff',0x10021105:'mov DWORD PTR [eax+0x1c],0xffffffff',0x1002110c:'mov DWORD PTR [eax],0x2',0x10021112:'mov DWORD PTR [eax+0x4],0x0',0x10021119:'mov DWORD PTR [eax+0x20],0x18',0x10021120:'mov DWORD PTR [eax+0x28],0x1',0x1002112d:'ret 0x4',
0x1002113b:'push 0x3',0x1002113f:'call DWORD PTR [eax+0x198]',0x1002115d:'call DWORD PTR ds:0x10223070',0x10021174:'fadd DWORD PTR [eax]',0x10021185:'movss DWORD PTR [eax+0x308],xmm0',
0x100211e3:'cmp DWORD PTR [esi+0x1f0],0x0',0x100211fa:'cmp DWORD PTR [esi+0x140],0x0',0x10021207:'cmp DWORD PTR [esi+0x128],0x2',0x10021224:'jbe 0x1002159e',0x1002122a:'mov ecx,edi',0x10021241:'jne 0x10021343',0x1002124c:'push 0x4',0x10021250:'mov DWORD PTR [esi+0x128],0x5',0x1002129d:'mulsd xmm1,QWORD PTR ds:0x101a1e48',0x100212b0:'movss DWORD PTR [esi+0x1cc],xmm0',0x100212c1:'movss DWORD PTR [esi+0x12c],xmm2',
0x100212cb:'cmp ecx,0x5',0x100212d8:'push 0x6',0x1002132e:'mov DWORD PTR [esi+0x128],0x0',0x10021338:'movss DWORD PTR [esi+0x1d8],xmm1',0x1002134f:'jbe 0x100213fe',0x1002135e:'test DWORD PTR [eax+0x1a8],0x40000',0x1002138a:'push 0x4',0x1002138c:'mov DWORD PTR [esi+0x128],0x1',0x100213d8:'addss xmm0,DWORD PTR [eax]',0x100213dc:'movss DWORD PTR [esi+0x1cc],xmm0',0x100213f0:'movss DWORD PTR [esi+0x12c],xmm1',
0x10021409:'test DWORD PTR [edx+0x1a8],0x40000',0x1002141c:'jbe 0x100214e8',0x10021434:'jne 0x100214e8',0x1002144a:'jbe 0x100214e8',0x1002148b:'jnp 0x100214eb',0x10021495:'push 0x5',0x100214cc:'mov edi,DWORD PTR [esi+0x160]',0x100214e0:'movss DWORD PTR [esi+0x12c],xmm0',0x100214ee:'test DWORD PTR [eax+0x1a8],0x40000',0x100214ff:'jb 0x1002159e',0x10021515:'jbe 0x1002159e',0x10021529:'jne 0x1002159e',0x10021533:'push 0x6',0x1002157b:'movss DWORD PTR [esi+0x1cc],xmm0',0x1002158c:'mov DWORD PTR [esi+0x128],0x0',0x10021596:'movss DWORD PTR [esi+0x1d8],xmm1',
0x100215dc:'je 0x100215e7',0x100215f0:'je 0x100215fb',0x100215fb:'push 0x101aa388',0x10021605:'push 0x101aa3a4',0x1002160f:'push 0x101aa3bc',
0x10021633:'ja 0x10021723',0x10021639:'cmp DWORD PTR [esi+0x128],0x0',0x10021646:'cmp DWORD PTR [esi+0x140],0x0',0x10021659:'push 0x2',0x1002165b:'call DWORD PTR [eax+0x198]',0x10021668:'mov DWORD PTR [esp],0x3e851eb8',0x10021671:'call DWORD PTR [eax+0x8]',0x1002167a:'mov DWORD PTR [eax+0x78],0x100e6bc0',0x100216b0:'fadd DWORD PTR [eax]',0x100216bf:'fstp DWORD PTR [esi+0x1cc]',0x100216c8:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x100216d0:'mov DWORD PTR [esp],0x3f800000',0x100216d7:'push 0x101aa388',0x100216dc:'push 0x1',0x1002171b:'fadd DWORD PTR [eax]',0x1002171d:'fstp DWORD PTR [esi+0x1d8]',
0x100217aa:'call DWORD PTR [eax+0x30]',0x100217b3:'mov DWORD PTR [esi+0x168],0x18',0x100217e8:'mov DWORD PTR [esi+0x1e4],0xffffffff',0x100217f9:'cmp DWORD PTR [esi+0x110],0x0',0x1002181a:'sub ecx,DWORD PTR [eax+0x98]',0x10021820:'mov DWORD PTR [esi+0x110],ecx',0x10021826:'je 0x10021810',0x10021832:'mov DWORD PTR [esi+0x110],eax',0x10021840:'mov DWORD PTR [eax+0x160],0x63',0x10021855:'mov DWORD PTR [esi+0x10c],ecx',
0x1002187b:'ja 0x100218e7',0x10021891:'ja 0x100218e7',0x1002189e:'ja 0x100218e7',0x100218a8:'push 0x1',0x100218aa:'call DWORD PTR [eax+0x198]',0x100218df:'fadd DWORD PTR [eax]',0x100218e1:'fstp DWORD PTR [esi+0x1d8]',
}
for a,t in anchors.items():at(a,t)
calls=[(0x10021065,0x1011c1a0),(0x10021167,0x1000f390),(0x1002122c,0x100f5da0),(0x10021282,0x1000f390),(0x10021302,0x1000f390),(0x100213be,0x1000f390),(0x100214bf,0x1000f390),(0x1002155d,0x1000f390),(0x100215a0,0x1011d560),(0x100215b8,0x10116990),(0x100215c2,0x10116990),(0x100215cc,0x10116990),(0x100215df,0x10116940),(0x100215f3,0x10116940),(0x10021600,0x10116a30),(0x1002160a,0x10116a30),(0x10021614,0x10116a30),(0x100216a3,0x1000f390),(0x100216e4,0x100fc9f0),(0x1002170e,0x1000f390),(0x100217f4,0x1011d150),(0x10021867,0x1011ab20),(0x100218d2,0x1000f390)]
for a,d in calls:rel(a,d)
rel(0x100218f0,0x10020ff0,0xe9)
assert raw(0x10021780,6)==bytes.fromhex('b8 01 00 00 00 c3')
def body(lo,hi):return {a:t for a,t in ins.items()if lo<=a<=hi}
assert not any('[eax+0x24]'in t for t in body(0x100210d0,0x1002112f).values())
assert not any('0x21f0'in t for t in body(0x10021620,0x10021724).values())
assert [t for t in body(0x10021070,0x100210c2).values()if t.startswith('call')]==['call DWORD PTR ds:0x102230b0']
assert not any(t.startswith('mov DWORD PTR')for t in body(0x10021070,0x100210c2).values())
assert [a for a,t in body(0x100211a0,0x100215aa).items()if t=='ret']==[0x100215aa]
assert len([t for t in body(0x100211a0,0x100215aa).values()if t.startswith('mulsd')])==1
assert not any('0x128'in t or '0x140'in t for t in body(0x10021860,0x100218eb).values())
assert not any('+0x78]'in t for t in body(0x10021130,0x10021190).values())
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==12 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Axe: 15 C / 15 ASM / {rows} byte rows / 12 new cards; lifecycle, random idle RNG, motion, primary and idle; hit callback remains partial')
