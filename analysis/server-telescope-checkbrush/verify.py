from pathlib import Path
import json,re,struct,hashlib
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert hashlib.sha256(b).hexdigest()==e['sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
ss=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in ss:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for q in e['source_c']+e['support_documents']+[e['caller_source'],e['registration_source']]:assert sha(R/q['path'])==q['sha256']
rows=0
for q in e['ranges']:
 p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
 assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
 for line in p.read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bs))==bs;pos+=len(bs);rows+=1
 assert pos==hi
for q in e['raw']:
 bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs

def expect(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,op,target):
 bs=bytes.fromhex(op);assert raw(a,len(bs))==bs
 assert a+len(bs)+4+struct.unpack('<i',raw(a+len(bs),4))[0]==target

assert len(e['primary'])==21 and len(e['source_c'])==30 and len(e['ranges'])==33
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x100289cd:'mov DWORD PTR [ecx+0x1ec],eax',0x100289d3:'mov DWORD PTR [edi+0xc],0x1',
0x10028a1d:'mov DWORD PTR [ebx+0x17c],eax',0x10028a23:'mov DWORD PTR [edi+0xc],0x1',
0x10028a6e:'cvtdq2ps xmm0,xmm0',0x10028a71:'movss DWORD PTR [ebx+0x184],xmm0',0x10028a79:'mov DWORD PTR [edi+0xc],0x1',
0x10028aa9:'call DWORD PTR [eax+0x40]',0x10028aac:'mov eax,0x8',0x1007d1d9:'call DWORD PTR [eax+0x40]',0x1007d1dc:'xor eax,eax',
0x10028ac3:'mov ecx,DWORD PTR [eax+0x1ec]',0x10028acb:'je 0x10028ae1',
0x10028b95:'call DWORD PTR [eax+0x30]',0x10028b9b:'mov DWORD PTR [eax+0x10c],0x4',0x10028ba8:'mov DWORD PTR [eax+0x108],0x7',
0x10028bb5:'add eax,0x8',0x10028bb9:'push esi',0x10028bc2:'lea eax,[ecx+0xe8]',0x10028bc9:'lea eax,[ecx+0xdc]',
0x10028bf1:'call DWORD PTR ds:0x10222f50',0x10028c05:'mov DWORD PTR [esi+0x180],0x0',0x10028c16:'jp 0x10028c22',
0x10028c18:'mov DWORD PTR [esi+0x184],0x40000000',0x10028c26:'mov DWORD PTR [eax+0x134],0x0',
0x10028c5c:'je 0x10028d75',0x10028c66:'call DWORD PTR [eax+0xd0]',0x10028c75:'push DWORD PTR [esi+0x17c]',
0x10028c98:'comiss xmm0,DWORD PTR [eax]',0x10028c9b:'ja 0x10028d75',0x10028caf:'test ebx,ebx',
0x10028cba:'test BYTE PTR [ecx+0x1a4],0x1',0x10028cc1:'je 0x10028cf8',0x10028cc3:'mov eax,DWORD PTR [ebx+0x2040]',
0x10028cc9:'cmp eax,0x270f',0x10028cce:'je 0x10028d17',0x10028cd1:'lea eax,[ebp-0x104]',0x10028cd7:'push 0x101ac114',
0x10028ce2:'push 0x0',0x10028ce4:'push 0x5',0x10028ced:'push ebx',0x10028cfd:'mov ecx,DWORD PTR [ecx+0x1d8]',
0x10028d29:'push 0x64',0x10028d38:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x10028d40:'mov DWORD PTR [esp],0x3f800000',
0x10028d4b:'push 0x0',0x10028d60:'movss xmm0,DWORD PTR [esi+0x184]',0x10028d68:'addss xmm0,DWORD PTR [eax]',0x10028d6c:'movss DWORD PTR [esi+0x180],xmm0',0x10028d84:'ret 0x10',
0x1007d1f0:'ret 0x0',0x1007d3cc:'je 0x1007d421',0x1007d3d2:'call DWORD PTR [eax+0xd0]',0x1007d3ee:'mov ecx,DWORD PTR [eax+0x1d8]',0x1007d417:'mov DWORD PTR [eax+0x168],0x3f800000',0x1007d424:'ret 0x10',
0x1007d44c:'je 0x1007d80f',0x1007d456:'call DWORD PTR [eax+0xd0]',0x1007d47f:'movss xmm0,DWORD PTR [ecx+0x168]',
0x1007d48e:'jnp 0x1007d4de',0x1007d490:'movss xmm0,DWORD PTR [ecx+0x164]',0x1007d49f:'jp 0x1007d4de',
0x1007d4a1:'push DWORD PTR [edi+0x2040]',0x1007d4a7:'lea eax,[ebp-0x84]',0x1007d4ad:'push 0x101bc788',
0x1007d4b8:'push 0x0',0x1007d4ba:'push 0x5',0x1007d4c3:'push edi',0x1007d4db:'ret 0x10',
0x1007d4df:'lea ebx,[esi+0xdc]',0x1007d4e5:'push edi',0x1007d4e6:'mov ecx,ebx',
0x1007d4f0:'cmp DWORD PTR [eax+0x1d8],0x0',0x1007d4f9:'lea ecx,[esi+0xe4]',0x1007d506:'jne 0x1007d552',
0x1007d537:'movq xmm0,QWORD PTR [eax+0x50]',0x1007d53c:'movq QWORD PTR [esi+0xec],xmm0',0x1007d547:'mov DWORD PTR [esi+0xf4],eax',
0x1007d555:'cmp DWORD PTR [edx+0x114],0x0',0x1007d562:'push 0x101bc7a4',0x1007d573:'mov DWORD PTR [eax+0x114],0x1',
0x1007d599:'cmovnp ecx,eax',0x1007d5a9:'movss DWORD PTR [edx+0x164],xmm0',0x1007d5c3:'jnp 0x1007d6d3',
0x1007d5d9:'push DWORD PTR ds:0x102265cc',0x1007d5ea:'mov DWORD PTR [esp],0x43af0000',0x1007d5f1:'call DWORD PTR ds:0x1022301c',0x1007d5f7:'push 0x1',0x1007d5ff:'push 0x1',
0x1007d622:'push DWORD PTR ds:0x102265fc',0x1007d630:'push 0x2',0x1007d648:'push 0x0',0x1007d64a:'mov ecx,edi',
0x1007d64f:'mov DWORD PTR [eax+0x274],0x420c0000',0x1007d65e:'push esi',0x1007d672:'lea ecx,[eax+0x370]',
0x1007d68c:'je 0x1007d80e',0x1007d69d:'push DWORD PTR ds:0x10226630',0x1007d6be:'call DWORD PTR ds:0x10223064',
0x1007d6e3:'push DWORD PTR ds:0x102265cc',0x1007d6f4:'mov DWORD PTR [esp],0x43af0000',0x1007d701:'push 0x0',0x1007d709:'push 0x1',
0x1007d72c:'push DWORD PTR ds:0x102265fc',0x1007d73a:'push 0x0',0x1007d752:'push 0x0',0x1007d759:'mov DWORD PTR [eax+0x274],0x42b40000',
0x1007d774:'lea ecx,[eax+0x370]',0x1007d77f:'push 0x1',0x1007d781:'mov ecx,edi',0x1007d797:'je 0x1007d80e',
0x1007d7a4:'push DWORD PTR ds:0x10226630',0x1007d7b2:'push 0xffffffff',
0x1007d7c7:'cvttss2si eax,DWORD PTR [eax+0x50]',0x1007d7e0:'cvttss2si eax,DWORD PTR [eax+0x54]',0x1007d7f9:'cvttss2si eax,DWORD PTR [eax+0x58]',0x1007d81e:'ret 0x10',
0x100deffe:'or DWORD PTR [eax+0x1a8],0x1000',0x100df022:'and DWORD PTR [eax+0x1a8],0xffffefff',
0x10017ba9:'cmp edx,DWORD PTR [ecx+0x4]',0x10017bac:'je 0x10017bb0',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a in [0x1007d380,0x1007d2a0]:
 assert ins[a+5]=='call DWORD PTR [eax+0x30]' and ins[a+0xb]=='mov DWORD PTR [eax+0x10c],0x0'
 assert ins[a+0x18]=='mov DWORD PTR [eax+0x118],0x80' and ins[a+0x26]=='mov DWORD PTR [eax+0x108],0x0'
for a,size,vt in [(0x10028920,0x188,0x101abfd0),(0x1007d160,0xf8,0x101bc660),(0x1007d0a0,0xdc,0x101bca20)]:
 assert ins[a+0xe]=='call DWORD PTR ds:0x10222f9c'
 assert ins[a+0x21]=='mov ecx,DWORD PTR [esi+0x20c]' and ins[a+0x2b]=='mov eax,DWORD PTR [ecx+0x7c]'
 assert ins[a+0x32]==f'push {size:#x}' and ins[a+0x38]=='call DWORD PTR ds:0x10223044'
 assert ins[a+0x48]==f'mov DWORD PTR [eax],{vt:#x}'
 assert ins[a+0x54]=='xor eax,eax' and ins[a+0x56]=='mov DWORD PTR [eax+0x4],esi'
for a,t in [(0x10028a62,0x1016b55e),(0x10028a8a,0x10102480),(0x10028adb,0x10116a30),
(0x10028bba,0x10119fe0),(0x10028bd1,0x1011a030),(0x10028c7b,0x10119060),(0x10028ca5,0x100125e0),
(0x10028cdd,0x1001f160),(0x10028cee,0x10119810),(0x10028d0f,0x10119810),(0x10028d53,0x100fc9f0),
(0x1007d3df,0x100125e0),(0x1007d408,0x10118590),(0x1007d467,0x100125e0),(0x1007d4b3,0x1001f160),(0x1007d4c4,0x10119810),
(0x1007d4e8,0x10017740),(0x1007d4ff,0x10017780),(0x1007d51f,0x10118590),(0x1007d54d,0x10017740),(0x1007d568,0x10119810),
(0x1007d659,0x100deff0),(0x1007d678,0x10017740),(0x1007d685,0x10017780),(0x1007d77a,0x10017740),(0x1007d783,0x100deff0),(0x1007d790,0x10017780),
(0x10028af9,0x10017f30),(0x10028b17,0x10117010),(0x10028b3b,0x10018000),(0x10028b74,0x1011adc0),(0x10028b84,0x1011adc0),
(0x1007d209,0x10017f30),(0x1007d227,0x10117010),(0x1007d24b,0x10018000),(0x1007d284,0x1011adc0),(0x1007d294,0x1011adc0)]:rel(a,'e8',t)
rel(0x10028d90,'e9',0x10028920);rel(0x1007d830,'e9',0x1007d160);rel(0x1007d850,'e9',0x1007d0a0)
for a,table,block in [(0x10028af0,0x1021203c,0x101ac0f0),(0x1007d200,0x10212f60,0x101bc77c)]:
 assert ins[a+0x1a]=='push 0x3' and ins[a+0x1c]==f'push {table:#x}' and ins[a+0x22]==f'push {block:#x}'
for a,table,block in [(0x10028b30,0x1021203c,0x101ac0f0),(0x1007d240,0x10212f60,0x101bc77c)]:
 assert ins[a+0x22]=='push 0x3' and ins[a+0x24]==f'push {table:#x}' and ins[a+0x36]==f'push {block:#x}'
fields=0
for tab in e['save_tables']:
 for f in tab['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==7
assert [(f['offset'],f['type_id'])for f in e['save_tables'][0]['fields']]==[('0x180',15),('0x184',15),('0x17c',1)]
assert [(f['offset'],f['type_id'])for f in e['save_tables'][1]['fields']]==[('0xe4',4),('0xdc',4),('0xec',7)]
assert [(f['name'],f['offset'])for f in e['save_tables'][2]['fields']]==[('m_iKeypadNumber','0x2040')]
for tab in e['vtables']:
 for q in tab['slots']:assert struct.unpack('<I',raw(int(tab['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
for q in e['rtti']:
 assert q['decorated_name']=='.?AV'+q['name']+'@@'
 assert raw(int(q['type_descriptor'],16)+8,len(q['decorated_name'])+1)==q['decorated_name'].encode()+b'\0'
for q in e['literals']:
 bs=q['text'].encode('cp1251')+b'\0';assert raw(int(q['address'],16),len(bs))==bs
for q in e['messages']:
 expect(int(q['size_push'],16),'6a'+bytes([q['size']&255]).hex())
 expect(int(q['name_push'],16),'68'+struct.pack('<I',int(q['name_va'],16)).hex())
 expect(int(q['registration_call'],16),'ff1574302210')
 expect(int(q['id_store'],16),'a3'+struct.pack('<I',int(q['global_address'],16)).hex())
ex=base+struct.unpack_from('<I',b,nt+24+96)[0];nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
found={}
for ix in range(nn):
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0]
 for name in ['trigger_checkbrush','cof_telescope','cof_telescope_cancel']:
  if raw(va,len(name)+1)==name.encode()+b'\0':
   oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];found[name]=base+struct.unpack('<I',raw(base+ft+oi*4,4))[0]
assert found=={'trigger_checkbrush':0x10028d90,'cof_telescope':0x1007d830,'cof_telescope_cancel':0x1007d850}
assert found=={q['name']:int(q['target'],16)for q in e['exports']}
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==21 and {q['address'][2:]for q in notes}==set(e['primary'])
const=(R/'external/hlsdk-portable/common/const.h').read_text(encoding='utf8')
assert re.search(r'#define FL_FROZEN\s+\(1<<12\)',const)
print(f'PASS 30 C / 33 ASM / {rows} byte rows / {fields} fields / 21 new cards; static only')
