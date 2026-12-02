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

from layout import result as layout
raw,ins,rows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
assert len(e['primary'])==6 and len(e['source_c'])==len(e['ranges'])==7
assert e['sdk_layout']==layout and layout['state']['size']==0x154
fields={}
for tab in e['save_tables']:
 for f in tab['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
  if tab['name']=='ENTVARS':fields[f['name']]=off
assert len(fields)==102 and e['save_tables'][1]['fields']==[]
for n,off in {'origin':8,'velocity':0x20,'basevelocity':0x2c,'angles':0x50,'modelindex':0xb4,'model':0xb8,'weaponmodel':0xc0,'mins':0xdc,'maxs':0xe8,'movetype':0x108,'solid':0x10c,'skin':0x110,'body':0x114,'effects':0x118,'friction':0x120,'gravity':0x11c,'light_level':0x124,'sequence':0x12c,'frame':0x134,'animtime':0x138,'framerate':0x13c,'controller':0x140,'blending':0x144,'scale':0x148,'rendermode':0x14c,'renderamt':0x150,'rendercolor':0x154,'renderfx':0x160,'health':0x164,'owner':0x19c,'aiment':0x198,'flags':0x1a8}.items():assert fields[n]==off,n
for q in e['dll_slots']:assert struct.unpack('<I',raw(int(q['address'],16),4))[0]==int(q['target'],16)
assert [(q['slot'],q['name'],q['target'])for q in e['dll_slots']]==[(39,'pfnAddToFullPack','0x10018870'),(43,'pfnCmdStart','0x1001dad0'),(44,'pfnCmdEnd','0x1001da90')]
assert [q['name']for q in e['api_slots']]==['pfnCheckVisibility','pfnSetGroupMask','pfnIndexOfEdict','pfnPEntityOfEntIndex','pfnPEntityOfEntOffset','pfnModelIndex']
assert struct.unpack('<d',raw(0x101a1ec0,8))[0]==1000. and struct.unpack('<f',raw(0x101a1370,4))[0]==0.
anchors={
0x1001887f:'cmp DWORD PTR [esi+0x198],0x80',0x10018889:'jne 0x10018893',0x1001888d:'jne 0x1001893d',0x10018893:'cmp DWORD PTR [esi+0x134],0x0',0x100188ab:'add eax,DWORD PTR [esi+0x138]',0x100188b1:'je 0x1001893d',0x100188bd:'and eax,0x4000000',0x100188c4:'je 0x100188f2',0x100188c8:'jne 0x1001893d',0x100188d0:'cmp eax,0x46',0x100188d5:'cmp eax,0x89',0x100188dc:'cmp eax,0x55',0x100188e5:'call DWORD PTR ds:0x10223140',
0x100188f2:'test DWORD PTR [esi+0x228],0x100',0x100188fe:'test BYTE PTR [ebp+0x18],0x1',0x10018904:'cmp DWORD PTR [esi+0x21c],ebx',0x1001890a:'je 0x1001893d',0x1001890c:'mov eax,DWORD PTR [ebx+0x2c4]',0x10018914:'je 0x10018956',0x10018916:'push 0x0',0x1001892b:'mov ecx,DWORD PTR ds:0x10231058',0x10018935:'test DWORD PTR [ebx+0x2c4],eax',0x1001893b:'jne 0x10018951',0x1001893f:'xor eax,eax',0x10018943:'ret',0x10018944:'cmp ecx,0x1',0x1001894f:'jne 0x1001893d',
0x10018956:'push 0x14c',0x1001895b:'lea eax,[edi+0x8]',0x1001896c:'mov DWORD PTR [edi+0x4],eax',0x10018974:'test DWORD PTR [esi+0x228],0x20000000',0x10018986:'cmovne eax,ecx',0x10018989:'mov DWORD PTR [edi],eax',0x10018996:'mulsd xmm0,QWORD PTR ds:0x101a1ec0',0x1001899e:'cvttsd2si eax,xmm0',0x100189aa:'divsd xmm0,QWORD PTR ds:0x101a1ec0',0x100189b6:'movss DWORD PTR [edi+0x5c],xmm0',
0x10018a94:'jne 0x10018ae1',0x10018aa8:'jnp 0x10018ae1',0x10018ab9:'jp 0x10018ae1',0x10018aca:'jp 0x10018ae1',0x10018adb:'jp 0x10018ae1',0x10018add:'or BYTE PTR [edi+0x44],0x1',0x10018af6:'call DWORD PTR ds:0x10223064',0x10018afc:'mov DWORD PTR [edi+0x34],eax',
0x10018b65:'cvttss2si eax,DWORD PTR [esi+0x1d0]',0x10018b79:'cvttss2si eax,DWORD PTR [esi+0x1d4]',0x10018b81:'mov BYTE PTR [edi+0x50],al',0x10018b84:'cvttss2si eax,DWORD PTR [esi+0x1d8]',0x10018b8c:'mov BYTE PTR [edi+0x51],al',0x10018b8f:'cvttss2si eax,DWORD PTR [esi+0x1dc]',0x10018ba1:'mov BYTE PTR [edi+0x52],al',0x10018b70:'mov eax,DWORD PTR [esi+0x1e0]',0x10018b76:'mov DWORD PTR [edi+0x54],eax',
0x10018b97:'mov DWORD PTR [edi+0x94],0x0',0x10018bae:'push eax',0x10018baf:'call DWORD PTR ds:0x10223064',0x10018bbe:'mov DWORD PTR [edi+0x98],0x0',0x10018bde:'cmp ecx,0x1',0x10018be1:'jl 0x10018bf6',0x10018be8:'cmp ecx,DWORD PTR [eax+0x90]',0x10018bee:'jg 0x10018bf6',0x10018bf0:'mov DWORD PTR [edi+0x98],ecx',
0x10018bf8:'jne 0x10018c0e',0x10018bfa:'mov eax,DWORD PTR [esi+0x290]',0x10018c00:'mov DWORD PTR [edi+0xa8],eax',0x10018c3c:'call DWORD PTR ds:0x10222f54',0x10018c5d:'and eax,0x4000000',0x10018c62:'mov DWORD PTR [edi+0xb0],eax',0x10018c8b:'shr ecx,0xe',0x10018c8e:'and ecx,0x1',0x10018c97:'cvttss2si ecx,DWORD PTR [esi+0x1e4]',0x10018c9f:'mov DWORD PTR [edi+0xac],ecx',
0x10119fb9:'mov DWORD PTR ds:0x10231054,ecx',0x10119fbf:'mov ds:0x10231058,eax',0x10119fcb:'jmp DWORD PTR ds:0x10223164',0x1011a874:'mov DWORD PTR ds:0x10231054,0x0',0x1011a87e:'mov DWORD PTR ds:0x10231058,0x0',0x1011a888:'call DWORD PTR ds:0x10223164',
0x1001dad6:'mov eax,DWORD PTR [eax+0x28c]',0x1001dae1:'call DWORD PTR ds:0x1022305c',0x1001daef:'mov esi,DWORD PTR [eax+0x7c]',0x1001daf9:'mov eax,DWORD PTR [ecx+0x34]',0x1001dafc:'mov DWORD PTR [esi+0xc4],eax',0x1001db04:'movss xmm0,DWORD PTR [ecx+0xc]',0x1001db10:'seta al',0x1001db13:'mov DWORD PTR [esi+0x233c],eax',0x1001db1c:'mov eax,DWORD PTR [eax+0x244]',0x1001db26:'push 0x0',0x1001db34:'mov DWORD PTR [esi+0x2288],eax',
0x1001da96:'mov eax,DWORD PTR [eax+0x28c]',0x1001daa1:'call DWORD PTR ds:0x1022305c',0x1001dab8:'cmp DWORD PTR [eax+0x244],0x0',0x1001dabf:'je 0x1001dac7',
0x10018cd8:'jle 0x10018d12',0x10018ce5:'jg 0x10018d12',0x10018ce8:'call DWORD PTR ds:0x10223068',0x10018cf5:'cmp DWORD PTR [eax],0x0',0x10018cfa:'test DWORD PTR [eax+0x228],0x2008',0x10018d06:'sub eax,0xffffff80',0x10018d09:'mov DWORD PTR [ebp+0x8],eax',
0x10012610:'jne 0x10012639',0x10012612:'push 0x281c',0x10012628:'mov DWORD PTR [eax],0x101a4da8',0x10012634:'xor eax,eax',0x10012636:'mov DWORD PTR [eax+0x4],esi',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,op,t in [(0x10018919,0xe8,0x10119fb0),(0x10018951,0xe8,0x1011a870),(0x1001db29,0xe8,0x10119fb0),(0x1001dac2,0xe9,0x1011a870),(0x10018d0d,0xe9,0x100125e0)]:
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==t
# Native direct-copy operands, independently cross-checked against source/dest layouts.
copies=[('modelindex',0x10018a6c,0x10018a72),('frame',0x10018a75,0x10018a7b),('effects',0x10018a89,0x10018a8f),('scale',0x10018ae1,0x10018ae7),('movetype',0x10018b02,0x10018b08),('sequence',0x10018b0b,0x10018b11),('framerate',0x10018b14,0x10018b1a),('body',0x10018b1d,0x10018b23),('rendermode',0x10018b5c,0x10018b62),('renderfx',0x10018b70,0x10018b76),('friction',0x10018c68,0x10018c6e)]
for n,a,z in copies:
 assert ins[a]==f'mov eax,DWORD PTR [esi+{fields[n]+0x80:#x}]'
 assert ins[z]==f'mov DWORD PTR [edi+{layout["state"]["fields"][n]["offset"]:#x}],eax'
for ix in range(4):
 assert ins[0x10018b26+9*ix]==f'mov al,BYTE PTR [esi+{0x1c0+ix:#x}]'
 assert ins[0x10018b2c+9*ix]==f'mov BYTE PTR [edi+{0x68+ix:#x}],al'
for ix in range(2):
 assert ins[0x10018b4a+9*ix]==f'mov al,BYTE PTR [esi+{0x1c4+ix:#x}]'
 assert ins[0x10018b50+9*ix]==f'mov BYTE PTR [edi+{0x6c+ix:#x}],al'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {n['address'][2:]for n in notes}==set(e['primary'])
print(f'PASS fullpack: 7 C / 7 ASM / {rows} byte rows / 102 native fields / 6 new cards; static only')
