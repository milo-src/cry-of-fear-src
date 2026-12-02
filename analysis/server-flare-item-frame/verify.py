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
assert e['primary']==['1003df70'] and len(e['source_c'])==len(e['ranges'])==4 and not e['exports']
for off,d in [(8,0x1011f680),(0x158,0x1003df70),(0x198,0x1011f5d0)]:assert struct.unpack('<I',raw(0x101a7bbc+off,4))[0]==d
for a,x in [(0x101a1e48,.5),(0x101a9900,.33),(0x101a1e28,.35),(0x101a1e88,1.5),(0x101ab018,6.9)]:assert struct.unpack('<d',raw(a,8))[0]==x
anchors={
0x1003df7e:'mov ebx,DWORD PTR [esi+0x160]',0x1003df84:'mov edi,DWORD PTR [ebx+0x4]',0x1003dfa3:'ucomisd xmm1,xmm0',0x1003dfa7:'ja 0x1003dfaf',0x1003dfb4:'cmp BYTE PTR ds:0x10226477,0x0',0x1003dfc7:'test ebx,ebx',0x1003dfce:'cmp DWORD PTR [eax+0x248],0x1',0x1003dfd9:'push 0x20',0x1003e009:'mov DWORD PTR [esi+0x1fc],eax',
0x1003e00f:'cmp DWORD PTR [esi+0x1f0],0x0',0x1003e01c:'cmp DWORD PTR [esi+0x140],0x0',0x1003e029:'cmp DWORD PTR [esi+0x128],0x2',0x1003e03f:'comiss xmm0,DWORD PTR [esi+0x1cc]',0x1003e046:'jbe 0x1003e462',0x1003e04c:'mov ecx,DWORD PTR [esi+0x160]',0x1003e05f:'je 0x1003e10a',0x1003e065:'test ecx,ecx',0x1003e070:'mov DWORD PTR [esi+0x128],0x5',0x1003e090:'push 0x1d',0x1003e094:'push 0x1b',0x1003e0d5:'mulsd xmm1,QWORD PTR ds:0x101a1e48',0x1003e0e0:'addsd xmm1,xmm0',0x1003e0e8:'movss DWORD PTR [esi+0x1cc],xmm0',0x1003e0f9:'addss xmm0,xmm2',0x1003e0fd:'movss DWORD PTR [esi+0x12c],xmm0',
0x1003e10a:'cmp ecx,0x5',0x1003e12d:'push 0x1e',0x1003e131:'push 0x1c',0x1003e169:'addss xmm0,DWORD PTR [esp+0x18]',0x1003e16f:'movss DWORD PTR [esi+0x1cc],xmm0',0x1003e180:'addss xmm0,DWORD PTR [esp+0x18]',0x1003e186:'mov DWORD PTR [esi+0x128],0x0',0x1003e190:'movss DWORD PTR [esi+0x1d8],xmm0',
0x1003e1a4:'comiss xmm1,xmm0',0x1003e1a7:'jbe 0x1003e283',0x1003e1b6:'test DWORD PTR [eax+0x1a8],0x40000',0x1003e1cc:'cmp eax,0x5',0x1003e1d5:'cmp eax,0x1',0x1003e1e2:'mov DWORD PTR [esi+0x128],0x1',0x1003e202:'push 0xc',0x1003e206:'push 0x9',0x1003e24a:'mulsd xmm1,QWORD PTR ds:0x101a1e48',0x1003e255:'addsd xmm1,xmm0',0x1003e263:'movss DWORD PTR [esi+0x1cc],xmm0',0x1003e274:'addss xmm0,xmm2',0x1003e278:'movss DWORD PTR [esi+0x12c],xmm0',
0x1003e289:'mov edi,ecx',0x1003e28e:'test DWORD PTR [edx+0x1a8],0x40000',0x1003e29e:'comiss xmm1,xmm0',0x1003e2a1:'jbe 0x1003e37f',0x1003e2ad:'cmp eax,0x5',0x1003e2b6:'cmp eax,0x1',0x1003e2c8:'comiss xmm0,DWORD PTR [esi+0x12c]',0x1003e2cf:'jbe 0x1003e37f',0x1003e309:'ucomiss xmm0,xmm1',0x1003e30c:'lahf',0x1003e30d:'test ah,0x44',0x1003e310:'jnp 0x1003e382',0x1003e32c:'push 0xd',0x1003e330:'push 0xa',0x1003e363:'mov edi,DWORD PTR [esi+0x160]',0x1003e371:'addss xmm0,DWORD PTR [esp+0x10]',0x1003e377:'movss DWORD PTR [esi+0x12c],xmm0',
0x1003e37f:'xorps xmm1,xmm1',0x1003e382:'mov eax,DWORD PTR [edi+0x4]',0x1003e385:'test DWORD PTR [eax+0x1a8],0x40000',0x1003e38f:'je 0x1003e39c',0x1003e391:'comiss xmm1,DWORD PTR [esp+0x14]',0x1003e396:'jb 0x1003e462',0x1003e3a5:'comiss xmm0,DWORD PTR [esi+0x12c]',0x1003e3ac:'jbe 0x1003e462',0x1003e3c1:'cmp eax,0x1',0x1003e3e4:'push 0xe',0x1003e3e8:'push 0xb',0x1003e418:'fstp st(0)',0x1003e424:'addsd xmm0,QWORD PTR ds:0x101a9900',0x1003e430:'movss DWORD PTR [esi+0x1cc],xmm0',0x1003e444:'mov DWORD PTR [esi+0x128],0x0',0x1003e44e:'addsd xmm0,QWORD PTR ds:0x101a1e28',0x1003e45a:'movss DWORD PTR [esi+0x1d8],xmm0',
0x1003e46e:'comiss xmm0,DWORD PTR [ecx+0x208]',0x1003e475:'jbe 0x1003e6ad',0x1003e47b:'cmp DWORD PTR [ecx+0x248],0x1',0x1003e488:'cmp BYTE PTR [esi+0x1f8],0x0',0x1003e4a2:'and DWORD PTR [eax+0x5d0],0xffffffef',0x1003e4bb:'mov DWORD PTR [eax+0x248],0x2',0x1003e4cf:'mov DWORD PTR [eax+0x114],0x0',0x1003e504:'push 0x8',0x1003e50c:'push 0x0',0x1003e531:'push 0x1',0x1003e552:'push 0x101ae008',0x1003e55d:'push 0x1',0x1003e565:'push 0x101adccc',0x1003e570:'push 0x0',
0x1003e587:'cmp BYTE PTR [ecx+0x21ea],0x0',0x1003e596:'dec DWORD PTR [ecx+eax*4+0x2540]',0x1003e5a9:'cmp DWORD PTR [ecx+eax*4+0x2540],0x0',0x1003e5b1:'jge 0x1003e5c4',0x1003e5b3:'mov DWORD PTR [ecx+eax*4+0x2540],0x0',0x1003e5cf:'push DWORD PTR ds:0x102265b8',0x1003e5e9:'imul eax,DWORD PTR [esi+0x168],0x2c',0x1003e5f0:'push DWORD PTR [eax+0x102318a4]',0x1003e608:'push DWORD PTR [eax+ecx*4+0x2540]',0x1003e61e:'cmp BYTE PTR [esi+0x1fa],0x0',0x1003e638:'mov DWORD PTR [esi+0x120],eax',0x1003e640:'cmp BYTE PTR [esi+0x1f8],0x0',0x1003e651:'push 0x10',0x1003e65e:'mov DWORD PTR [esi+0x78],0x1003eb10',0x1003e665:'mov DWORD PTR [esp],0x3f800000',0x1003e66c:'call DWORD PTR [eax+0x8]',0x1003e681:'addsd xmm0,QWORD PTR ds:0x101a1e88',0x1003e68d:'movss DWORD PTR [eax+0x308],xmm0',0x1003e695:'movss DWORD PTR [esi+0x1d8],xmm0',0x1003e69d:'movss DWORD PTR [esi+0x1d0],xmm0',0x1003e6a5:'movss DWORD PTR [esi+0x1cc],xmm0',
0x1003e6b6:'cmp DWORD PTR [eax+0x248],0x1',0x1003e6c9:'test cl,0x10',0x1003e6ce:'cmp BYTE PTR [esi+0x1f9],0x0',0x1003e6d7:'or ecx,0x10',0x1003e6e9:'comiss xmm0,DWORD PTR [esi+0x1fc]',0x1003e6f0:'jbe 0x1003e76b',0x1003e6f2:'cmp BYTE PTR ds:0x10226477,0x0',0x1003e70b:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1003e713:'mov DWORD PTR [esp],0x3e99999a',0x1003e73d:'addsd xmm0,QWORD PTR ds:0x101ab018',0x1003e749:'movss DWORD PTR [esi+0x1fc],xmm0',0x1003e762:'and ecx,0xffffffef',0x1003e75c:'ret',0x1003e778:'ret'}
for a,t in anchors.items():at(a,t)
calls=[(0x1003dfaf,0x1016be90),(0x1003dffa,0x100fc9f0),(0x1003e052,0x100f5da0),(0x1003e0ba,0x1000f390),(0x1003e157,0x1000f390),(0x1003e22c,0x1000f390),(0x1003e2fd,0x1016be90),(0x1003e356,0x1000f390),(0x1003e40e,0x1000f390),(0x1003e4e8,0x100fc9f0),(0x1003e727,0x100fc9f0),(0x1003e751,0x1011d560),(0x1003e76d,0x1011d560)]
for a,d in calls:rel(a,d)
body={a:t for a,t in ins.items()if 0x1003df70<=a<0x1003e779}
assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
assert not any('+0x1d4]'in t or '+0x16c]'in t for t in body.values())
for seqpush,modelcall,duration in [(0x1003e0a1,0x1003e0b0,0x1003e0ba),(0x1003e13e,0x1003e14d,0x1003e157),(0x1003e213,0x1003e222,0x1003e22c),(0x1003e33d,0x1003e34c,0x1003e356),(0x1003e3f5,0x1003e404,0x1003e40e)]:
 at(seqpush,'push DWORD PTR [eax+0x21c]');at(modelcall,'call DWORD PTR ds:0x10223070');at(modelcall+6,'add esp,0x4');at(modelcall+9,'push eax');rel(duration,0x1000f390)
for lo,hi,seq in [(0x1003e4ed,0x1003e51a,[0x10223000,0x10223008,0x10223004]),(0x1003e51a,0x1003e581,[0x10223000,0x10223064,0x10223010,0x10223020,0x10223008,0x10223020,0x10223010,0x10223004]),(0x1003e5c4,0x1003e61e,[0x10223000,0x10223008,0x10223008,0x10223010,0x10223004])]:
 assert [int(t.rsplit(':',1)[1],16)for a,t in body.items()if lo<=a<hi and t.startswith('call DWORD PTR ds:')]==seq
# Decode original model independently of the earlier evidence's sequence labels.
m=e['model_asset'];blob=Path(m['path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==m['sha256'] and len(blob)==m['size']
assert blob[:244].hex()==m['header_hex'] and blob[:4]==b'IDST'
n,off=struct.unpack_from('<ii',blob,164);assert n==32==m['sequence_count']
for q in m['sequences']:
 a=off+q['index']*176;data=blob[a:a+176];assert a==q['offset'] and data.hex()==q['record_hex']
 assert data[:32].split(b'\0')[0].decode()==q['name'];assert struct.unpack_from('<f',data,32)[0]==q['fps'];assert struct.unpack_from('<i',data,56)[0]==q['frames']
for ix,expected in {9:'flare_sprint_unlit_to',10:'flare_sprint_unlit_idle',11:'flare_sprint_unlit_from',12:'flare_sprint_lit_to',13:'flare_sprint_lit_idle',14:'flare_sprint_lit_from',16:'discard',27:'jump_to_unlit',28:'jump_from_unlit',29:'jump_lit_to',30:'jump_lit_from'}.items():
 assert m['sequences'][ix]['name']==expected,(ix,m['sequences'][ix]['name'])
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(cards)==1 and cards[0]['address']=='0x1003df70'
print(f'PASS standalone flare ItemPostFrame: 4 C / 4 ASM / {rows} byte rows; full primary body, movement/expiry/sound/common-frame, model ABI and 32 original model sequence records')
