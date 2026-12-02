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
for q in e['source_c']+e['support_documents']+[e['caller_source']]:assert sha(R/q['path'])==q['sha256']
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

assert e['primary']=='100185c0 100aa1c0 10099270 1009d7b0 1009a510 1009ada0 100a6980 100934a0'.split()
assert len(e['ranges'])==18 and len(e['source_c'])==15
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
   ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x100185ce:'call DWORD PTR ds:0x10222f9c',0x100185d8:'lea esi,[eax+0x80]',
0x100185e1:'mov ecx,DWORD PTR [esi+0x20c]',0x100185eb:'mov eax,DWORD PTR [ecx+0x7c]',
0x100185f0:'jne 0x10018619',0x100185f2:'push 0x15c',0x10018608:'mov DWORD PTR [eax],0x101a755c',
0x10018614:'xor eax,eax',0x10018616:'mov DWORD PTR [eax+0x4],esi',
0x100aa1c0:'jmp 0x100185c0',0x1009929b:'ret',
0x1009d7b5:'call DWORD PTR [eax+0x30]',0x1009d7c0:'mov DWORD PTR [eax+0x10c],0x0',
0x1009d7cd:'mov DWORD PTR [eax+0x108],0x0',0x1009d7da:'mov DWORD PTR [eax+0x118],0x0',
0x1009d7e7:'mov DWORD PTR [eax+0x134],0x0',0x1009d7fa:'call DWORD PTR ds:0x10222f50',
0x1009d809:'cmp DWORD PTR [ecx+0x248],eax',0x1009d813:'mov DWORD PTR [ecx+0x114],eax',
0x1009d81c:'mov DWORD PTR [eax+0x160],0x64',0x1009d826:'call DWORD PTR ds:0x102230b0',
0x1009d833:'mov DWORD PTR [ecx+0x24c],eax',0x1009d839:'call DWORD PTR ds:0x102230b0',
0x1009d844:'mov DWORD PTR [ecx+0x250],eax',0x1009d84d:'mov DWORD PTR [eax+0x258],0x0',
0x1009d860:'push DWORD PTR [eax*4+0x10213f14]',0x1009d867:'lea eax,[esi+0xdc]',
0x1009d87e:'push DWORD PTR [eax*4+0x102141e8]',0x1009d885:'lea eax,[esi+0x11c]',
0x1009a520:'jne 0x1009a527',0x1009a527:'mov ecx,DWORD PTR [ebp+0x8]',
0x1009a52a:'push 0x2',0x1009a52c:'push 0x1021420c',0x1009a53e:'ret 0x4',
0x1009adb2:'jne 0x1009adba',0x1009adc9:'mov edx,DWORD PTR [ecx+0x1d0]',
0x1009addd:'je 0x1009adef',0x1009ade1:'mov ecx,edi',0x1009adef:'add eax,DWORD PTR [ecx]',
0x1009adf1:'mov ecx,edi',0x1009adfc:'ret 0x4',
0x100a6999:'je 0x100a6a49',0x100a69a3:'call DWORD PTR [eax+0xd0]',
0x100a69ab:'je 0x100a6a49',0x100a69c0:'je 0x100a6a49',
0x100a69c6:'push DWORD PTR [esi+0x2368]',0x100a69cf:'push DWORD PTR [esi+0x2364]',
0x100a69d5:'push DWORD PTR [esi+0x2360]',0x100a69db:'push DWORD PTR [esi+0x235c]',
0x100a6a3f:'mov DWORD PTR [esi+0x1ea0],0x1',0x100a6a58:'ret 0x10',
0x100934be:'lea edx,[ebx+0xdc]',0x100934f4:'lea ecx,[ebx+0x11c]',
0x10093529:'jne 0x10093818',0x10093531:'jne 0x10093818',
0x10093540:'jne 0x100938e0',0x10093546:'mov DWORD PTR [eax+0x248],0x1',
0x10093563:'mov DWORD PTR [esp],edi',0x10093566:'push 0x3',
0x1009356e:'push ebx',0x10093571:'push esi',0x1009357d:'mov ecx,esi',
0x10093587:'je 0x100937ee',0x1009359f:'je 0x100937ee',
0x10093606:'cvttss2si eax,DWORD PTR [eax+0x258]',
0x1009362d:'lea esi,[edi+0x7e8]',0x10093649:'cmp ecx,0x1',0x1009364c:'jb 0x10093665',
0x1009364f:'add esi,0x120',0x10093658:'cmp edx,0x10',0x1009365b:'jle 0x10093636',
0x10093668:'lea edx,[edx+edx*8]',0x10093670:'shl edx,0x5',
0x10093679:'lea esi,[ebx+0x6c8]',0x10093681:'lea edi,[ebx+0x688]',
0x100936ad:'mov DWORD PTR [ecx+0x708],eax',0x100936cf:'mov DWORD PTR [ecx+0x738],eax',
0x100936c9:'add ebx,0x778',
0x100937e4:'mov DWORD PTR [edi+0x1ea0],0x1',0x100937fc:'ucomiss xmm0,xmm1',
0x10093800:'test ah,0x44',0x10093803:'jp 0x100938e0',0x10093809:'mov DWORD PTR [ecx+0x258],0x3f800000',
0x1009381d:'mov DWORD PTR [eax+0x248],0x0',0x100938a0:'setne al',0x100938ae:'setne al',
0x100938d6:'mov DWORD PTR [eax+0x1ea0],0x1',0x100938f2:'mov DWORD PTR [ecx+0x114],eax',
0x10093905:'ret 0xc',
0x10019f3b:'push 0x2',0x10019f47:'push 0x1',0x10019f53:'push edi',0x10019f5f:'mov ecx,eax',
0x1001f163:'lea eax,[ebp+0x10]',0x1001f16c:'push 0xffffffff'
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,t in [(0x10099275,0x10116a30),(0x1009927f,0x10116a30),(0x10099289,0x10116a30),(0x10099293,0x10116990),(0x1009d86e,0x1016f700),(0x1009d88c,0x1016f700),(0x1009a519,0x10017f30),(0x1009a537,0x10117010),(0x1009adab,0x10018000),(0x1009ade4,0x1011adc0),(0x1009adf4,0x1011adc0),(0x100a69b4,0x100125e0),(0x100a69e7,0x1001f160),(0x10093573,0x10101ff0),(0x100935c6,0x1001f160),(0x1009386e,0x1001f160),(0x10093728,0x1016b55e),(0x10019f29,0x10118460),(0x10019f57,0x100185c0),(0x10019f61,0x100934a0)]:rel(a,'e8',t)
expect(0x1009d805,'6a08 6a01');expect(0x1009d82f,'6a08 6a01')
for a in [0x1009d842,0x1009d876]:expect(a,'6a40')
for q in e['messages']:
 assert raw(int(q['size_push'],16),2)==b'\x6a\xff'
 expect(int(q['name_push'],16),'68'+struct.pack('<I',int(q['name_va'],16)).hex())
 expect(int(q['registration_call'],16),'ff1574302210')
 expect(int(q['id_store'],16),'a3'+struct.pack('<I',int(q['global_address'],16)).hex())
 assert raw(int(q['name_va'],16),len(q['name'])+1)==q['name'].encode()+b'\0'
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==14 and e['save_tables'][1]['fields']==[]
assert [(f['name'],f['offset'],f['type_id'],f['count'])for f in e['save_tables'][0]['fields']]==[('m_sUserName','0xdc',14,64),('m_sPassword','0x11c',14,64)]
for i in range(207):assert struct.unpack_from('<I',raw(0x10217fe8+16*i,16),8)[0]not in [0x1ea0,0x235c,0x2360,0x2364,0x2368]
for t in e['vtables']:
 for slot in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(slot['offset'],16),4))[0]==int(slot['target'],16)
assert e['rtti']['name']=='.?AVCCofComputer@@'
assert raw(int(e['rtti']['type_descriptor'],16)+8,len(e['rtti']['name'])+1)==b'.?AVCCofComputer@@\0'
assert len(e['credentials'])==16
for q in e['credentials']:
 assert struct.unpack('<I',raw(int(q['pointer_va'],16),4))[0]==int(q['string_va'],16)
 assert raw(int(q['string_va'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
 assert len(q['text'])<64 and q['index']in range(1,9)
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert raw(0x101a8cf4,6)==b'nerds\0'
assert raw(0x101c6474,9)==b'%i%i%i%i\0'
# Note read layout matches the already-reviewed UpdateClientData sender.
assert [x+0x120 for x in [0x6c8,0x6d8,0x6e8,0x6f8,0x688,0x698,0x6a8,0x6b8,0x708,0x738,0x778]]==[0x7f8+x for x in [-0x10,0,0x10,0x20,-0x50,-0x40,-0x30,-0x20,0x30,0x60,0xa0]]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==8 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/path).is_file()for q in notes for path in q['evidence_paths'])
print(f'PASS 15 C / 18 ASM / {rows} byte rows / {fields} fields / 16 credential strings / 8 cards; static only')
