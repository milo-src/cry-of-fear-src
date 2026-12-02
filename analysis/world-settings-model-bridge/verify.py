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
cr,ci,crows=module(e['client_support'],'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
assert e['primary']==[] and len(e['source_c'])==len(e['ranges'])==1
assert len(e['client_support']['sources'])==2 and len(e['client_support']['ranges'])==3
assert e['world_keyvalue_slot']==struct.unpack('<I',raw(0x101e6a7c,4))[0]==0x101208e0
assert e['wave_scale']==struct.unpack('<d',raw(0x101a1e08,8))[0]==.125
assert [q['name']for q in e['api_slots']]==['pfnAllocString','pfnCVarSetFloat','pfnCVarSetString']
keys=['skyname','materialstxt','sounds','nosimon','WaveHeight','MaxRange','chaptertitle','player1','player2','player3','player4','customsleeve','customfingers','customgloves','doctormap','startdark','newunit','gametitle','mapteams','defaultteam','allowmonsters','noitemdropping','lobbymap','dualrevolver']
assert [q['value']for q in e['keys']]==keys
assert [q['value']for q in e['cvars']]==['sv_skyname','sv_custommaterials','sv_wateramp','sv_newunit','mp_allowmonsters']
for q in e['keys']+e['cvars']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
for q in e['client_support']['literals']:assert cr(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'

def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def cat(a,t):assert ci[a]==t,(hex(a),ci.get(a),t)
def rel(reader,a,t):assert reader(a,1)==b'\xe8' and a+5+struct.unpack('<i',reader(a+1,4))[0]==t
for q,a in zip(e['keys'][:3],[0x101208f2,0x10120933,0x10120988]):at(a,f'mov ecx,{q["address"]}')
for q,a in zip(e['keys'][3:],[0x101209de,0x10120a18,0x10120a77,0x10120ab5,0x10120aea,0x10120b1c,0x10120b4e,0x10120b80,0x10120bb2,0x10120be4,0x10120c16,0x10120c48,0x10120c7a,0x10120cb7,0x10120d00,0x10120d3d,0x10120d72,0x10120daf,0x10120dee,0x10120e27,0x10120e5b]):
 at(a,f'push {q["address"]}');rel(raw,a+6,0x1000aba0)
for a,d in [(0x10120b08,0xe0),(0x10120b3a,0xe4),(0x10120b6c,0xe8),(0x10120b9e,0xec),(0x10120bd0,0xf0),(0x10120c02,0xf4),(0x10120c34,0xf8),(0x10120c66,0xdc)]:
 at(a,f'mov DWORD PTR [ebx+{d:#x}],eax');at(a-9,'call DWORD PTR ds:0x10223054');at(a+6,'mov DWORD PTR [esi+0xc],0x1')
anchors={
0x101208eb:'mov BYTE PTR ds:0x10222f24,0x0',0x10120971:'call DWORD PTR ds:0x10223038',0x1012097a:'mov DWORD PTR [esi+0xc],0x1',0x101209cb:'mov DWORD PTR [ecx+0x8c],eax',0x101209fd:'je 0x10120e19',0x10120a04:'mov BYTE PTR ds:0x10222f24,0x1',0x10120a32:'fmul QWORD PTR ds:0x101a1e08',0x10120a3b:'fstp DWORD PTR [ebp+0x8]',0x10120a43:'movss DWORD PTR [eax+0x148],xmm0',0x10120a4b:'mov DWORD PTR [esi+0xc],0x1',0x10120a55:'movss xmm0,DWORD PTR [eax+0x148]',0x10120a62:'push 0x101e70c8',0x10120a67:'call DWORD PTR ds:0x10223034',0x10120a97:'fstp DWORD PTR [ebp+0x8]',0x10120aa0:'movss DWORD PTR [eax+0x1fc],xmm0',0x10120ad7:'mov DWORD PTR [ecx+0x1d4],eax',0x10120c97:'mov DWORD PTR [esi+0xc],0x1',0x10120ca0:'je 0x10120e97',0x10120cac:'or DWORD PTR [eax+0x1a4],0x1',0x10120cd6:'je 0x10120e19',0x10120cdd:'mov DWORD PTR [esp],0x3f800000',0x10120ce4:'push 0x101e7140',0x10120ce9:'call DWORD PTR ds:0x10223034',0x10120d1f:'je 0x10120e19',0x10120d29:'or DWORD PTR [eax+0x1a4],0x2',0x10120d5f:'mov DWORD PTR [ecx+0x1b0],eax',0x10120d91:'je 0x10120e19',0x10120d9b:'or DWORD PTR [eax+0x1a4],0x4',0x10120dc9:'fstp DWORD PTR [ebp+0x8]',0x10120dcc:'fld DWORD PTR [ebp+0x8]',0x10120dcf:'fstp DWORD PTR [esp]',0x10120dd2:'push 0x101cb648',0x10120dd7:'call DWORD PTR ds:0x10223034',0x10120e0d:'je 0x10120e19',0x10120e12:'or DWORD PTR [eax+0x1a4],0x8',0x10120e1a:'mov DWORD PTR [esi+0xc],0x1',0x10120e48:'mov DWORD PTR [ecx+0x248],eax',0x10120e7c:'mov DWORD PTR [ecx+0x250],eax',0x10120e8f:'push esi',0x10120e90:'mov ecx,ebx',0x10120e9b:'ret 0x4',
}
for a,t in anchors.items():at(a,t)
for a in [0x101209bc,0x101209f3,0x10120c8f,0x10120ccc,0x10120d15,0x10120d87,0x10120e03,0x10120e3c,0x10120e70]:rel(raw,a,0x1016b55e)
for a in [0x10120a2d,0x10120a8c,0x10120dc4]:rel(raw,a,0x1016f5ec)
rel(raw,0x10120e92,0x1000dba0)
assert sum(t=='call DWORD PTR ds:0x10223054'for t in ins.values())==10
assert all(t=='ret 0x4'for t in ins.values()if t.startswith('ret'))
assert [t for t in ins.values()if t.startswith('mov BYTE PTR ds:0x10222f24,')]==['mov BYTE PTR ds:0x10222f24,0x0','mov BYTE PTR ds:0x10222f24,0x1']

assert cr(0x1003a170,13)==bytes.fromhex('c6 05 c7 26 4d 10 00 b8 01 00 00 00 c3')
client_anchors={0x10038993:'push 0x1003a170',0x10038998:'push 0x10146288',0x1003899d:'call DWORD PTR ds:0x101b2650',0x100648e3:'cmp DWORD PTR ds:0x104d26c8,0x0',0x100648ee:'jne 0x10064900',0x100648f0:'mov eax,ds:0x1018fe8c',0x100648f5:'mov ds:0x104d26c8,eax',0x100648fb:'mov ds:0x1018fe8c,eax',0x10064900:'cmp BYTE PTR ds:0x104d26c7,0x0',0x10064907:'jne 0x10064a29',0x1006490d:'mov BYTE PTR ds:0x104d26c7,0x0',0x10064916:'je 0x10064a29',0x1006491c:'push 0x1014d858',0x10064934:'je 0x1006493d',0x10064936:'push 0x1014d860',0x1006493d:'push 0x1014d87c',0x1006494f:'mov edx,eax',0x1006495f:'cmp ecx,0x2',0x10064962:'jbe 0x10064a13',0x10064970:'mov al,BYTE PTR [ecx+0x1018a1dc]',0x10064994:'je 0x100649fc',0x100649a0:'mov al,BYTE PTR [ecx+0x1018a1d8]',0x100649ca:'mov eax,ds:0x1014d894',0x100649d5:'mov DWORD PTR [ecx],eax',0x100649dc:'mov DWORD PTR [ecx+0x4],eax',0x100649e5:'mov WORD PTR [ecx+0x8],ax',0x100649ee:'mov BYTE PTR [ecx+0xa],al',0x10064a04:'push 0x1018a1dc',0x10064a0e:'mov edx,eax',0x10064a13:'movzx eax,BYTE PTR ds:0x104d26c7',0x10064a1a:'test edx,edx',0x10064a1c:'mov ecx,0x1',0x10064a21:'cmovne eax,ecx',0x10064a24:'mov ds:0x104d26c7,al',0x10064a37:'ret'}
for a,t in client_anchors.items():cat(a,t)
for a in [0x10064922,0x1006498a]:rel(cr,a,0x100d3cf0)
for a in [0x10064942,0x10064a09]:rel(cr,a,0x10069630)
assert json.loads((P/'notes.json').read_text(encoding='utf8'))=={'functions':[]}
print(f'PASS world/model bridge: 1 server + 3 client ranges / {rows+crows} byte rows / 24 world keys; 0 new cards; static only')

