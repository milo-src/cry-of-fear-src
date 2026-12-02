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
for q in e['source_c']+e['support_documents']+[e['caller_source'],e['client_decoder_route']]:assert sha(R/q['path'])==q['sha256']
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

assert e['primary']=='10095670 10099110 1009a450 1009ac80 1009cd30 100a3b90 1001e630 100aa2a0 100da6d0 100f0aa0'.split()
assert len(e['ranges'])==22 and len(e['source_c'])==19
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
   ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x100aa2a0:'jmp 0x10018560',0x1001e630:'mov ecx,DWORD PTR [ecx+0x14]',
0x1001e635:'je 0x1001e63c',0x1001e639:'call DWORD PTR [eax+0x40]',0x1001e63c:'xor eax,eax',
0x100956b1:'lea edx,[ebx+0xdc]',0x1009570c:'lea edx,[ebx+0xfc]',0x10095761:'lea edx,[ebx+0x11c]',
0x10095798:'lea edx,[ebx+0x13c]',0x100957d1:'lea edx,[ebx+0x15c]',0x10095808:'lea edx,[ebx+0x17c]',
0x10095841:'lea edx,[ebx+0x19c]',0x10095878:'lea edx,[ebx+0x1bc]',0x100958e3:'lea edx,[ebx+0x1e0]',
0x100958b1:'call DWORD PTR ds:0x10223054',0x100958ba:'mov DWORD PTR [ebx+0x1dc],eax',
0x1009590d:'mov ecx,ebx',0x10095918:'ret 0x4',
0x10099110:'mov ecx,DWORD PTR [ecx+0x1dc]',0x10099118:'je 0x1009912e',
0x1009cd36:'call DWORD PTR [eax+0x30]',0x1009cd4d:'cmp eax,0x1',0x1009cd50:'ja 0x1009cd83',
0x1009cd87:'mov DWORD PTR [eax+0x10c],0x0',0x1009cd94:'mov DWORD PTR [eax+0x118],0x80',
0x1009cda2:'mov DWORD PTR [eax+0x108],0x0',
0x1009a460:'jne 0x1009a467',0x1009a467:'mov ecx,DWORD PTR [ebp+0x8]',0x1009a46a:'push 0xa',
0x1009ac92:'jne 0x1009ac9a',0x1009aca9:'mov edx,DWORD PTR [ecx+0x1d0]',
0x1009acbd:'je 0x1009accf',0x1009acc1:'mov ecx,edi',0x1009accf:'add eax,DWORD PTR [ecx]',
0x100a3b9c:'je 0x100a3c77',0x100a3ba6:'call DWORD PTR [eax+0xd0]',
0x100a3bae:'je 0x100a3c77',0x100a3bc3:'je 0x100a3c77',
0x100a3bca:'lea ecx,[esi+0x630]',0x100a3be0:'push DWORD PTR ds:0x10226588',
0x100a3c7a:'ret 0x10',
0x100da70f:'je 0x100dacbe',0x100da715:'lea ebx,[ecx+0x7e8]',
0x100da730:'cmp ecx,0x1',0x100da733:'jbe 0x100da770',0x100da76a:'je 0x100dacbe',
0x100da771:'add esi,0x120',0x100da777:'cmp edi,0x10',0x100da77a:'jle 0x100da722',
0x100da799:'cmp ecx,0x1',0x100da79c:'jb 0x100da7b5',0x100da7ab:'cmp esi,0x10',
0x100da7bc:'call DWORD PTR ds:0x102230d4',0x100da7c8:'add esp,0x4',
0x100da844:'push 0x1',0x100da846:'push 0x40',0x100da851:'push 0x1',
0x100da883:'test BYTE PTR [ebp+eax*1-0x330],0x6',0x100da88b:'jne 0x100dac78',
0x100da8cc:'test BYTE PTR [ecx+eax*1+0xc],0x6',0x100da8d1:'jne 0x100dac46',
0x100da8e6:'cmp eax,0x1',0x100da8e9:'jne 0x100dac0d',
0x100da949:'mov BYTE PTR [edx+eax*1-0x1],cl',0x100da957:'cmp eax,0x100',
0x100da95c:'jae 0x100dacdc',0x100da962:'push 0x0',0x100da971:'push 0x2',
0x100da984:'add esp,0x8',0x100da994:'add esp,0x10',
0x100da99d:'lea eax,[eax+eax*8]',0x100da9a0:'shl eax,0x5',
0x100dab4e:'push DWORD PTR ds:0x10226648',0x100dab68:'push 0x0',0x100dab70:'push 0x0',0x100dab78:'push 0x0',
0x100dac34:'je 0x100da8e0',0x100dacd9:'ret 0x4',
0x100f0aa9:'lea eax,[edx-0x1]',0x100f0aac:'cmp eax,0xf',0x100f0aaf:'ja 0x100f0b8f',
0x100f0ad9:'cmp eax,0x1',0x100f0adc:'jbe 0x100f0b8d',0x100f0aed:'push DWORD PTR ds:0x10226588',
0x100f0b91:'ret 0x4',
0x1001a030:'call DWORD PTR ds:0x10223094',0x1001a03f:'push eax',0x1001a040:'push ebx',
0x1001a046:'add esp,0x4',0x1001a049:'mov ecx,eax',0x1001a080:'je 0x1001cc40',
0x1001a086:'lea ecx,[esi+0x630]',0x1001a093:'je 0x1001cc40',
0x1001a0a4:'mov eax,DWORD PTR [eax+0x4]',0x1001a0b0:'mov ecx,esi',0x1001a0b8:'push 0x0',0x1001a0ba:'lea ecx,[esi+0x630]',
0x1002f5a7:'push 0xa',0x1002f5cf:'push DWORD PTR [ebp+0x8]',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,t in [(0x1009590f,0x1000dba0),(0x10099128,0x10116a30),(0x1009a459,0x10017f30),(0x1009a477,0x10117010),(0x1009ac8b,0x10018000),(0x1009acc4,0x1011adc0),(0x1009acd4,0x1011adc0),(0x100a3bb7,0x100125e0),(0x100a3bd0,0x10017740),(0x100da85a,0x1002f8d0),(0x100da8bf,0x1002f550),(0x100dac22,0x1002f550),(0x100da979,0x1011a8a0),(0x100da989,0x10119810),(0x100dacdc,0x1013dd48),(0x1001a037,0x1016b55e),(0x1001a04b,0x100f0aa0),(0x1001a08c,0x10017780),(0x1001a09f,0x100177a0),(0x1001a0a8,0x10018560),(0x1001a0b3,0x100da6d0),(0x1001a0c0,0x10017740),(0x1002f5d6,0x1002f350)]:rel(a,'e8',t)
rel(0x100aa2a0,'e9',0x10018560)
# Count exact wire writes in complete sender bodies, including ordering.
def calls_between(lo,hi):
 return [t for a,t in sorted(ins.items())if lo<=a<hi and t.startswith('call DWORD PTR ds:0x102230')]
assert calls_between(0x100a3be8,0x100a3c77)==['call DWORD PTR ds:0x10223000']+['call DWORD PTR ds:0x10223020']*9+['call DWORD PTR ds:0x10223004']
assert calls_between(0x100f0af5,0x100f0b8d)==['call DWORD PTR ds:0x10223000']+['call DWORD PTR ds:0x10223020']*11+['call DWORD PTR ds:0x10223004']
assert calls_between(0x100dab56,0x100dac01)==['call DWORD PTR ds:0x10223000','call DWORD PTR ds:0x10223008','call DWORD PTR ds:0x10223008','call DWORD PTR ds:0x10223010','call DWORD PTR ds:0x10223008']+['call DWORD PTR ds:0x10223020']*11+['call DWORD PTR ds:0x10223004']
for at,off in [(0x100da9a5,0x6c8),(0x100da9c8,0x6d8),(0x100da9ed,0x6e8),(0x100daa10,0x6f8),(0x100daa33,0x688),(0x100daa5d,0x698),(0x100daa80,0x6a8),(0x100daaa3,0x6b8)]:assert ins[at]==f'lea eax,[esi+{off:#x}]'
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert [(f['offset'],f['type_id'],f['count'])for f in e['save_tables'][0]['fields']]==[(hex(o),14,32)for o in [0xdc,0xfc,0x11c,0x13c,0x15c,0x17c,0x19c,0x1bc]]+[('0x1dc',17,1),('0x1e0',14,48)]
assert not e['save_tables'][1]['fields']
for t in e['vtables']:
 for slot in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(slot['offset'],16),4))[0]==int(slot['target'],16)
for q in e['rtti']:assert q['decorated_name']=='.?AVCCoFDocument@@'
for q in e['literals']:
 bs=q['text'].encode('cp1251')+b'\0';assert raw(int(q['address'],16),len(bs))==bs
assert {q['name']:q['size']for q in e['messages']}=={'NoteDoc':-1,'AddNote':-1}
for q in e['messages']:
 expect(int(q['size_push'],16),'6aff')
 expect(int(q['name_push'],16),'68'+struct.pack('<I',int(q['name_va'],16)).hex())
 expect(int(q['registration_call'],16),'ff1574302210')
 expect(int(q['id_store'],16),'a3'+struct.pack('<I',int(q['global_address'],16)).hex())
 assert raw(int(q['name_va'],16),len(q['name'])+1)==q['name'].encode()+b'\0'
# Decode PE exports independently of capture.py's metadata helper.
ex=base+struct.unpack_from('<I',b,nt+24+96)[0];nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
found=[]
for ix in range(nn):
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0]
 if raw(va,13)==b'cof_document\0':
  oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];found.append(base+struct.unpack('<I',raw(base+ft+oi*4,4))[0])
assert found==[0x100aa2a0]
const=(R/'external/hlsdk-portable/common/const.h').read_text(encoding='utf8')
assert re.search(r'#define EF_NODRAW\s+128',const)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==10 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS 19 C / 22 ASM / {rows} byte rows / {fields} fields / 10 new cards; static only')

