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
assert e['primary']=='100fc2d0 100c8920 100f5e50 1001ec70 1001f050 1003d940'.split() and len(e['source_c'])==len(e['ranges'])==6 and not e['exports']
for a,d in [(0x101de3b0+0x1c,0x100fc2d0),(0x101d608c+0x1c,0x100c8920),(0x101a7bbc+0x1cc,0x1001ec70),(0x101a7bbc+0x1d0,0x1001f050),(0x101a7bbc+0x1d4,0x1003d940)]:assert struct.unpack('<I',raw(a,4))[0]==d
# Full SP/MP bodies are identical except for the relocation of two external CALLs.
sp=bytearray(raw(0x100fc2d0,0xf4));mp=bytearray(raw(0x100c8920,0xf4))
for start in [0x100fc2d0,0x100c8920]:
 q=next(q for q in e['ranges']if int(q['entry'],16)==start);assert int(q['end_exclusive'],16)-start==0xf4
 for off in [0x77,0xd6]:rel(start+off,0x100f5e50)
for off in [0x78,0xd7]:sp[off:off+4]=mp[off:off+4]=bytes(4)
assert sp==mp
anchors={0x100fc2e8:'call DWORD PTR [eax+0x148]',0x100fc2fb:'add ecx,0x2514',0x100fc310:'imul eax,DWORD PTR [esi+0x168],0x2c',0x100fc317:'mov ecx,DWORD PTR [eax+0x102318b0]',0x100fc31d:'cmp ecx,0xffffffff',0x100fc320:'jle 0x100fc352',0x100fc329:'cmp ecx,DWORD PTR [eax+0x102318b0]',0x100fc331:'cmp esi,edi',0x100fc339:'call DWORD PTR [eax+0x140]',0x100fc341:'je 0x100fc378',0x100fc34c:'test eax,eax',0x100fc34e:'jne 0x100fc3ab',0x100fc350:'jmp 0x100fc378',0x100fc352:'cmp ecx,ebx',0x100fc354:'jle 0x100fc378',0x100fc35e:'call DWORD PTR [eax+0x140]',0x100fc368:'imul eax,DWORD PTR [esi+0x168],0x2c',0x100fc36f:'mov DWORD PTR [ebp-0x8],esi',0x100fc372:'mov ebx,DWORD PTR [eax+0x102318b0]',0x100fc378:'mov esi,DWORD PTR [esi+0x164]',0x100fc392:'cmp eax,0x6',0x100fc395:'jl 0x100fc307',0x100fc3a0:'je 0x100fc3b9',0x100fc3ab:'pop edi',0x100fc3ad:'mov eax,0x1',0x100fc3b6:'ret 0x8',0x100fc3bb:'xor eax,eax',0x100fc3c1:'ret 0x8',
0x100f5e5e:'call DWORD PTR [eax+0x140]',0x100f5e64:'test eax,eax',0x100f5e66:'jne 0x100f5e6e',0x100f5e6b:'ret 0x4',0x100f5e75:'mov ecx,DWORD PTR [esi+0x252c]',0x100f5e7d:'je 0x100f5e87',0x100f5e81:'call DWORD PTR [eax+0x14c]',0x100f5e87:'mov DWORD PTR [esi+0x2538],edi',0x100f5e8d:'mov eax,0x1',0x100f5e93:'mov BYTE PTR [esi+0x1ef9],0x1',0x100f5e9c:'ret 0x4',
0x1003d948:'movss xmm1,DWORD PTR [eax]',0x1003d954:'comiss xmm0,xmm1',0x1003d957:'ja 0x1003da3e',0x1003d965:'comiss xmm0,xmm1',0x1003d968:'ja 0x1003da3e',0x1003d976:'comiss xmm0,xmm1',0x1003d979:'ja 0x1003da3e',0x1003d97f:'cmp DWORD PTR [esi+0x128],0x0',0x1003d98c:'cmp DWORD PTR [esi+0x140],0x0',0x1003d999:'push 0x257',0x1003d99e:'push 0x0',0x1003d9a0:'call DWORD PTR ds:0x102230b0',0x1003d9a9:'cmp eax,0x32',0x1003d9ac:'jne 0x1003da3e',0x1003d9b2:'push 0x2',0x1003d9b4:'push 0x0',0x1003d9b6:'call DWORD PTR ds:0x102230b0',0x1003d9c2:'je 0x1003da1a',0x1003d9c7:'je 0x1003d9f4',0x1003d9cc:'jne 0x1003da3e',0x1003d9df:'cmp DWORD PTR [eax+0x248],0x1',0x1003d9e8:'push 0x1a',0x1003d9ee:'push 0x15',0x1003da05:'cmp DWORD PTR [eax+0x248],0x1',0x1003da0e:'push 0x19',0x1003da14:'push 0x14',0x1003da2b:'cmp DWORD PTR [eax+0x248],0x1',0x1003da34:'push 0x18',0x1003da3a:'push 0x13'}
for a,t in anchors.items():at(a,t)
rel(0x100f5e70,0x100f1440)
assert sorted((a,int(t[5:],16))for a,t in ins.items()if t.startswith('call 0x'))==[(0x100c8997,0x100f5e50),(0x100c89f6,0x100f5e50),(0x100f5e70,0x100f1440),(0x100fc347,0x100f5e50),(0x100fc3a6,0x100f5e50)]
for a,bs in [(0x1001ec70,bytes.fromhex('b801000000c3')),(0x1001f050,bytes.fromhex('33c0c3'))]:
 assert raw(a,len(bs))==bs;q=next(q for q in e['ranges']if int(q['entry'],16)==a);assert int(q['end_exclusive'],16)==a+len(bs)
fidget={a:t for a,t in ins.items()if 0x1003d940<=a<0x1003da40}
assert not any(re.match(r'(?:mov|movss|fstp) (?:DWORD|BYTE|WORD) PTR \[esi',t)for t in fidget.values())
assert [t for t in fidget.values()if t.startswith('call')]==['call DWORD PTR ds:0x102230b0']*2+['call edx']*6
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(cards)==6 and {q['address'][2:]for q in cards}==set(e['primary'])
cat=(R/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
reviewed=set(re.findall(r'^\[REVIEW server:0x([0-9a-f]+)\]',cat,re.M))|set(e['primary'])
assert all(f'{struct.unpack("<I",raw(0x101a7bbc+off,4))[0]:08x}'in reviewed for off in range(0,0x1d8,4))
m=e['model_asset'];blob=Path(m['path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==m['sha256'] and len(blob)==m['size']
assert blob[:244].hex()==m['header_hex'] and blob[:4]==b'IDST'
n,off=struct.unpack_from('<ii',blob,164);assert n==32==m['sequence_count']
for q in m['sequences']:
 a=off+q['index']*176;data=blob[a:a+176];assert a==q['offset'] and data.hex()==q['record_hex']
 assert data[:32].split(b'\0')[0].decode()==q['name'];assert struct.unpack_from('<f',data,32)[0]==q['fps'];assert struct.unpack_from('<i',data,56)[0]==q['frames']
for start,prefix in [(19,'unlit_fidget'),(24,'lit_fidget')]:
 for i in range(3):q=m['sequences'][start+i];assert(q['name'],q['fps'],q['frames'])==(prefix+str(i+1),30.0,30)
print(f'PASS next-weapon rules and flare tail: 6 C / 6 ASM / {rows} byte rows; full SP/MP normalized body equivalence, deferred switch, fidget RNG/ABI, all 118 checked CFlare slots have REVIEW, 32 model records')
