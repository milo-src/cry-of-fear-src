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

assert len(e['primary'])==12 and len(e['source_c'])==15 and len(e['ranges'])==17
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x1009d775:'call DWORD PTR [eax+0x30]',0x1009d77b:'mov DWORD PTR [eax+0x10c],0x0',
0x1009d788:'mov DWORD PTR [eax+0x118],0x80',0x1009d796:'mov DWORD PTR [eax+0x108],0x0',
0x1009e1d5:'call DWORD PTR [eax+0x30]',0x1009e1db:'mov DWORD PTR [eax+0x10c],0x0',
0x1009e1e8:'mov DWORD PTR [eax+0x118],0x80',0x1009e1f5:'mov DWORD PTR [eax+0x108],0x0',
0x1009e203:'cmp DWORD PTR [eax+0x1d8],0x0',0x1009e20a:'jne 0x1009e248',0x1009e238:'push 0x101c6170',0x1009e23d:'push 0x1',
0x1009a6e0:'jne 0x1009a6e7',0x1009a6ea:'push 0x8',0x1009a6ec:'push 0x10214158',0x1009a6f2:'push 0x101c6108',
0x1009b062:'jne 0x1009b06a',0x1009b072:'push 0x8',0x1009b074:'push 0x10214158',0x1009b086:'push 0x101c6108',0x1009b08d:'je 0x1009b09f',0x1009b09f:'add eax,DWORD PTR [ecx]',
0x100a814a:'test edi,edi',0x100a8156:'call DWORD PTR [eax+0xd0]',0x100a815e:'je 0x100a8298',0x100a8167:'cmp DWORD PTR [eax+0x1d8],0x0',
0x100a81b2:'push DWORD PTR [edi+0x4]',0x100a81ca:'mov edx,0x101c61a0',0x100a81d6:'mov ecx,DWORD PTR [ecx+0x1d0]',
0x100a820e:'mov DWORD PTR [eax+0x20],0x0',0x100a8218:'mov DWORD PTR [eax+0x24],0x0',0x100a8222:'mov DWORD PTR [eax+0x260],0x3f800000',
0x100a8232:'mov ecx,DWORD PTR [esi+0xdc]',0x100a823a:'jne 0x100a829e',0x100a824f:'push DWORD PTR ds:0x102265c4',
0x100a8255:'push 0x1',0x100a8260:'mov ecx,DWORD PTR [eax+0x1d8]',0x100a8272:'call DWORD PTR ds:0x10223020',
0x100a8281:'call DWORD PTR ds:0x10223064',0x100a8288:'call DWORD PTR ds:0x10223010',0x100a829b:'ret 0x10',
0x100a82b0:'je 0x100a82dc',0x100a82c0:'je 0x100a8244',0x100a82cc:'push 0x0',0x100a82d6:'jne 0x100a8244',
0x100a82dc:'mov ecx,DWORD PTR [esi+0xe4]',0x100a82eb:'push 0x0',0x100a82ed:'push 0x5',0x100a82f8:'push edi',
0x100a9e3c:'je 0x100a9f71',0x100a9e4e:'je 0x100a9eb1',0x100a9ea7:'mov DWORD PTR [eax+0x260],0x0',
0x100a9eb4:'test BYTE PTR [eax+0x1a4],0x1',0x100a9ebb:'je 0x100a9f10',0x100a9eee:'mov ecx,DWORD PTR [esi+0xe0]',
0x100a9efd:'push 0x1',0x100a9f10:'mov ecx,DWORD PTR [esi+0xec]',0x100a9f1a:'movd xmm0,DWORD PTR [esi+0xf4]',
0x100a9f27:'cvtdq2ps xmm0,xmm0',0x100a9f39:'call DWORD PTR ds:0x10223034',0x100a9f45:'mov ecx,DWORD PTR [eax+0x1cc]',
0x100a9f5c:'push 0x3',0x100a9f64:'push edi',0x100a9f67:'push edi',0x100a9f74:'ret 0x4',
0x1009875c:'je 0x1009882f',0x1009876e:'je 0x100987d1',0x100987c7:'mov DWORD PTR [eax+0x260],0x0',
0x100987d1:'mov ecx,DWORD PTR [edi+0xf0]',0x100987db:'movd xmm0,DWORD PTR [edi+0xf8]',0x100987e8:'cvtdq2ps xmm0,xmm0',
0x100987fa:'call DWORD PTR ds:0x10223034',0x10098803:'mov ecx,DWORD PTR [edi+0xe8]',0x1009881a:'push 0x3',0x10098822:'push esi',0x10098825:'push esi',0x10098832:'ret 0x4',
0x1001ca0b:'call DWORD PTR ds:0x10223068',0x1001ca19:'call DWORD PTR ds:0x1022305c',0x1001ca2a:'mov eax,DWORD PTR [eax+0x7c]',
0x1001ca38:'mov edx,0x101a8d8c',0x1001ca87:'jne 0x1001cc40',0x1001ca8d:'push esi',0x1001ca8e:'push edi',0x1001ca97:'mov ecx,eax',
0x1001cae7:'call DWORD PTR ds:0x10223068',0x1001caf5:'call DWORD PTR ds:0x1022305c',0x1001cb06:'mov eax,DWORD PTR [eax+0x7c]',
0x1001cb14:'mov edx,0x101a8d8c',0x1001cb5f:'jne 0x1001cc40',0x1001cb65:'push esi',0x1001cb66:'push edi',0x1001cb6f:'mov ecx,eax',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,off in [(0x1009687a,0xec),(0x100968c9,0xf4),(0x10096919,0xf0),(0x1009694a,0xf8),(0x1009697c,0xdc),(0x100969ae,0xe0),(0x100969e0,0xe4),(0x10096a12,0xe8)]:
 assert ins[a]==f'mov DWORD PTR [edi+{off:#x}],eax';assert ins[a+6]=='mov DWORD PTR [esi+0xc],0x1'
for a,size,vt in [(0x10090760,0xdc,0x101c815c),(0x10018680,0xfc,0x101a743c)]:
 assert ins[a+0xe]=='call DWORD PTR ds:0x10222f9c'
 assert ins[a+0x21]=='mov ecx,DWORD PTR [esi+0x20c]' and ins[a+0x2b]=='mov eax,DWORD PTR [ecx+0x7c]'
 assert ins[a+0x32]==f'push {size:#x}' and ins[a+0x38]=='call DWORD PTR ds:0x10223044'
 assert ins[a+0x48]==f'mov DWORD PTR [eax],{vt:#x}'
 assert ins[a+0x54]=='xor eax,eax' and ins[a+0x56]=='mov DWORD PTR [eax+0x4],esi'
for a,t in [(0x1009a6d9,0x10017f30),(0x1009a6f7,0x10117010),(0x1009b05b,0x10018000),(0x1009b094,0x1011adc0),(0x1009b0a4,0x1011adc0),
(0x100968c1,0x1016b55e),(0x10096942,0x1016b55e),(0x10096a29,0x1000dba0),
(0x100a81b5,0x100125e0),(0x100a82a9,0x100e2380),(0x100a82cf,0x100e2240),(0x100a82f9,0x10119810),
(0x100a9e9c,0x100125e0),(0x100a9ec1,0x100125e0),(0x100a9ee9,0x100e2380),(0x100a9f0a,0x100e2240),(0x100a9f69,0x10101ff0),
(0x100987bc,0x100125e0),(0x10098827,0x10101ff0),(0x1001ca8f,0x10018680),(0x1001cb67,0x10018680),
(0x1001ca99,0x100a9e30),(0x1001cb71,0x10098750)]:rel(a,'e8',t)
rel(0x100aa100,'e9',0x10090760);rel(0x100aa630,'e9',0x10018680)
fields=0
for tab in e['save_tables']:
 for f in tab['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==8
assert [(f['offset'],f['type_id'])for f in e['save_tables'][0]['fields']]==[('0xf4',10),('0xec',1),('0xdc',1),('0xe0',1),('0xe4',1),('0xe8',1),('0xf0',1),('0xf8',10)]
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
 for name in ['cof_addcodenote','cof_yesno']:
  if raw(va,len(name)+1)==name.encode()+b'\0':
   oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];found[name]=base+struct.unpack('<I',raw(base+ft+oi*4,4))[0]
assert found=={'cof_addcodenote':0x100aa100,'cof_yesno':0x100aa630}
assert found=={q['name']:int(q['target'],16)for q in e['exports']}
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==12 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS 15 C / 17 ASM / {rows} byte rows / {fields} fields / 12 new cards; static only')
