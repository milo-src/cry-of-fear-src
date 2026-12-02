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
assert e['primary']=='1003d6a0 1003ebf0 1003f470'.split() and len(e['source_c'])==len(e['ranges'])==10 and not e['exports']
for off,d in [(0x144,0x1003d6a0),(0x1a8,0x1003ebf0),(0x1c4,0x1003f470),(0x198,0x1011f5d0)]:assert struct.unpack('<I',raw(0x101a7bbc+off,4))[0]==d
for off,d in [(4,0x10017110),(8,0x1000e1f0),(0x228,0x100e01e0)]:assert struct.unpack('<I',raw(0x101a4da8+off,4))[0]==d
assert struct.unpack('<d',raw(0x101ab018,8))[0]==6.9
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.0 and struct.unpack('<f',raw(0x101a9728,4))[0]==32.0
anchors={
0x1003d6a6:'mov WORD PTR [esi+0x1f8],0x0',0x1003d6af:'mov DWORD PTR [esi+0x128],0x0',0x1003d6b9:'cmp DWORD PTR [eax+0x248],0x1',0x1003d6c0:'jne 0x1003d8ef',0x1003d6cc:'test eax,eax',0x1003d6ce:'je 0x1003d8d1',0x1003d86b:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1003d873:'mov DWORD PTR [esp],0x3e99999a',0x1003d87f:'push 0x1',0x1003d8a1:'addsd xmm0,QWORD PTR ds:0x101ab018',0x1003d8ad:'movss DWORD PTR [esi+0x1fc],xmm0',0x1003d8bb:'test al,0x10',0x1003d8bf:'cmp BYTE PTR [esi+0x1f9],0x0',0x1003d8c8:'or eax,0x10',0x1003d8cb:'mov DWORD PTR [ecx+0x5d0],eax',0x1003d8da:'push 0x1',0x1003d904:'cmp BYTE PTR [eax+ecx*1+0x3f4],0x0',0x1003d90e:'push 0x1f',0x1003d915:'mov BYTE PTR [eax+ecx*1+0x3f4],0x1',0x1003d92b:'push 0x0',
0x1003ebfb:'movss xmm1,DWORD PTR [eax]',0x1003ec0a:'comiss xmm0,xmm1',0x1003ec0d:'ja 0x1003ee09',0x1003ec1b:'comiss xmm0,xmm1',0x1003ec1e:'ja 0x1003ee09',0x1003ec24:'cmp DWORD PTR [esi+0x128],0x0',0x1003ec31:'cmp DWORD PTR [esi+0x140],0x0',0x1003ec46:'mov DWORD PTR [esp],0x3e99999a',0x1003ec4f:'call DWORD PTR [eax+0x8]',0x1003ec58:'push 0x0',0x1003ec5a:'push 0x101af184',0x1003ec5f:'mov DWORD PTR [eax+0x78],0x100f9790',0x1003ec77:'xor bl,bl',0x1003ec7c:'add eax,0x74',0x1003ec94:'call DWORD PTR [eax+0x228]',0x1003ec9f:'movss xmm1,DWORD PTR ds:0x101a9728',0x1003ecc0:'mulss xmm0,xmm1',0x1003ecc4:'mulss xmm2,xmm1',0x1003ecc8:'addss xmm0,DWORD PTR [ebp-0xc]',0x1003eccd:'mulss xmm3,xmm1',0x1003ecd1:'addss xmm2,DWORD PTR [ebp-0x8]',0x1003ecd6:'addss xmm3,DWORD PTR [ebp-0x4]',0x1003ecf6:'push 0x0',
0x1003ed02:'movss xmm0,DWORD PTR [ebp-0x40]',0x1003ed12:'comiss xmm0,xmm1',0x1003ed15:'jb 0x1003ed52',0x1003ed2d:'push 0x3',0x1003ed2f:'push 0x0',0x1003ed4b:'comiss xmm1,xmm0',0x1003ed4e:'jbe 0x1003ed7b',0x1003ed50:'mov bl,0x1',0x1003ed52:'comiss xmm1,xmm0',0x1003ed55:'jbe 0x1003ed7b',0x1003ed57:'mov eax,DWORD PTR [ebp-0x20]',0x1003ed5a:'test eax,eax',0x1003ed5e:'push eax',0x1003ed5f:'call DWORD PTR ds:0x1022305c',0x1003ed6c:'cmp DWORD PTR [eax+0x7c],0x0',0x1003ed75:'movzx ebx,bl',0x1003ed78:'cmovne ebx,ecx',0x1003ed86:'cmp DWORD PTR [eax+0x248],0x1',0x1003ed93:'push 0x16',0x1003ed97:'push 0x17',0x1003ed9f:'push 0x11',0x1003eda3:'push 0x12',0x1003eda5:'call DWORD PTR [edx+0x198]',0x1003edbb:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1003edc3:'mov DWORD PTR [esp],0x3f800000',0x1003edca:'push 0x101a8b30',0x1003edcf:'push 0x0',0x1003ede8:'addss xmm0,DWORD PTR ds:0x101a1390',0x1003edf1:'movss DWORD PTR [esi+0x1d8],xmm0',0x1003edf9:'movss DWORD PTR [esi+0x1d0],xmm0',0x1003ee01:'movss DWORD PTR [esi+0x1cc],xmm0',
0x1003f484:'fstp DWORD PTR [ebp-0x4]',0x1003f487:'comiss xmm0,DWORD PTR [ebp-0x4]',0x1003f48b:'ja 0x1003f514',0x1003f491:'cmp DWORD PTR [esi+0x128],0x0',0x1003f4ab:'comiss xmm0,xmm1',0x1003f4ae:'ja 0x1003f514',0x1003f4b8:'comiss xmm0,xmm1',0x1003f4bb:'ja 0x1003f514',0x1003f4c8:'cmp DWORD PTR [eax+0x248],0x1',0x1003f4d1:'push 0x5',0x1003f4d5:'push 0x2',0x1003f4d7:'call DWORD PTR [edx+0x198]',0x1003f4e6:'push DWORD PTR [eax+0x21c]',0x1003f4f5:'call DWORD PTR ds:0x10223070',0x1003f4fb:'add esp,0x4',0x1003f4fe:'push eax',0x1003f50c:'fadd DWORD PTR [eax]',0x1003f50e:'fstp DWORD PTR [esi+0x1d8]',
0x1000e202:'call DWORD PTR [eax+0x4]',0x1000e206:'ret 0x4',0x100e0228:'ret 0x4',0x1011a805:'cmp DWORD PTR [ebp+0x10],0x1',0x1011a80c:'mov DWORD PTR [ebp+0x10],eax',0x1011a810:'jmp DWORD PTR ds:0x10222fc4',0x1011a7ec:'mov DWORD PTR [ebp+0x10],eax',0x1011a7f0:'jmp DWORD PTR ds:0x10222fd0',0x1011ab25:'fld DWORD PTR [eax]',0x10119320:'jmp DWORD PTR ds:0x10222f94'}
for a,t in anchors.items():at(a,t)
calls=[(0x1003d887,0x100fc9f0),(0x1003d8e8,0x1011c1a0),(0x1003d924,0x1011c1a0),(0x1003d939,0x1011c1a0),(0x1003ec6c,0x100ea240),(0x1003ec80,0x10119320),(0x1003ecfd,0x1011a800),(0x1003ed36,0x1011a7e0),(0x1003edd7,0x100fc9f0),(0x1003f477,0x1011ab20),(0x1003f4ff,0x1000f390)]
for a,d in calls:rel(a,d)
for entry in e['primary']:
 q=next(q for q in e['ranges']if q['entry']=='0x'+entry);lo,hi=int(q['start'],16),int(q['end_exclusive'],16);body={a:t for a,t in ins.items()if lo<=a<hi}
 assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==[(a,d)for a,d in calls if lo<=a<hi]
 assert not any('+0x1d4]'in t for t in body.values())
for call in [0x1003d8e8,0x1003d924,0x1003d939]:at(call+5,'pop esi');at(call+6,'ret')
for lo,hi,pathpush,pathptr,attachment in [(0x1003d6d4,0x1003d72f,0x1003d703,0x101aaf98,0),(0x1003d72f,0x1003d793,0x1003d767,0x101aafac,0),(0x1003d793,0x1003d7f4,0x1003d7c8,0x101aafc4,0),(0x1003d7f4,0x1003d85b,0x1003d82c,0x101aafdc,2)]:
 body={a:t for a,t in ins.items()if lo<=a<hi};seq=[int(t.rsplit(':',1)[1],16)for t in body.values()if t.startswith('call DWORD PTR ds:')]
 assert seq==[0x10223000,0x10223064,0x10223010,0x10223020,0x10223008,0x10223020,0x10223010,0x10223004]
 at(pathpush,f'push {pathptr:#x}')
 assert sum(t=='push 0x101adccc'for t in body.values())==1 and sum(t=='push 0x1'for t in body.values())==2
 last=max(a for a,t in body.items()if t=='call DWORD PTR ds:0x10223010');at(last-2,f'push {attachment:#x}')
# Model records are re-decoded from the original asset, not trusted as labels.
m=e['model_asset'];blob=Path(m['path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==m['sha256'] and len(blob)==m['size']
assert blob[:244].hex()==m['header_hex'] and blob[:4]==b'IDST'
n,off=struct.unpack_from('<ii',blob,164);assert n==32==m['sequence_count']
for q in m['sequences']:
 a=off+q['index']*176;data=blob[a:a+176];assert a==q['offset'] and data.hex()==q['record_hex']
 assert data[:32].split(b'\0')[0].decode()==q['name'];assert struct.unpack_from('<f',data,32)[0]==q['fps'];assert struct.unpack_from('<i',data,56)[0]==q['frames']
for ix,name,frames in [(0,'flare_draw',25),(1,'draw_lit',30),(31,'draw_first',45),(2,'flare_idle',1),(5,'flare_idle_lit',1),(17,'melee_unlit',35),(18,'melee_unlit_miss',35),(22,'melee_lit',35),(23,'melee_lit_miss',35)]:
 q=m['sequences'][ix];assert(q['name'],q['fps'],q['frames'])==(name,30.0,frames)
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(cards)==3 and {q['address'][2:]for q in cards}==set(e['primary'])
print(f'PASS standalone flare hand actions: 10 C / 10 ASM / {rows} byte rows; Deploy/SecondaryAttack/WeaponIdle, player scheduler distinct from weapon, trace branch asymmetry, packet order, EAX and x87 ABI, 32 original model records')
