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

assert len(e['primary'])==22 and len(set(e['primary']))==22
assert len(e['source_c'])==24 and len(e['ranges'])==27
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
   ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x100a71a3:'cmp BYTE PTR [ecx+0xdc],0x0',0x100a71aa:'jne 0x100a7212',
0x100a71b0:'test esi,esi',0x100a71b8:'call DWORD PTR [eax+0xd0]',
0x100a71ec:'push DWORD PTR [esi+0x2044]',0x100a71f8:'push 0x0',0x100a7200:'push 0x1',0x100a7213:'ret 0x10',
0x100a6ff6:'mov eax,DWORD PTR [esi]',0x100a6ff8:'call DWORD PTR [eax+0xd0]',
0x100a7017:'push 0x9',0x100a7019:'push 0x1',0x100a701b:'call DWORD PTR ds:0x102230b0',
0x100a7022:'lea eax,[ebp-0xc]',0x100a7025:'push 0x101c4fec',
0x100a7039:'mov DWORD PTR [esi+0x2040],eax',0x100a7042:'mov DWORD PTR [esi+0x2044],0x1',
0x100a7062:'push DWORD PTR [esi+0x2044]',0x100a706e:'push 0x0',0x100a7076:'push 0x0',0x100a7095:'ret 0x10',
0x100a70a9:'mov eax,DWORD PTR [esi]',0x100a70ab:'call DWORD PTR [eax+0xd0]',
0x100a70c9:'mov DWORD PTR [esi+0x2044],0x2',0x100a70e9:'push DWORD PTR [esi+0x2044]',
0x100a70f5:'push 0x0',0x100a70fd:'push 0x0',0x100a7110:'ret 0x10',
0x100a7120:'push 0x101a2130',0x100a7125:'push 0x0',
0x100a7148:'mov DWORD PTR [esi+0x2044],0x2',0x100a7152:'mov DWORD PTR [esi+0x2040],0x147f',
0x100a7172:'push DWORD PTR [esi+0x2044]',0x100a717e:'push 0x0',0x100a7186:'push 0x0',0x100a7198:'ret 0x10',
0x100e5895:'push 0x101dc8a4',0x100e589a:'push 0x0',0x100e58aa:'jne 0x100e58c2',
0x100e58b1:'push 0x4',0x100e58c2:'mov eax,DWORD PTR [edi+0x2040]',0x100e58c8:'cmp DWORD PTR [ebp+0x8],eax',
0x100e58cb:'jne 0x100e59a6',0x100e58d1:'cmp eax,0x270f',0x100e58d6:'je 0x100e59a6',
0x100e58e7:'mov BYTE PTR [eax+0xdc],0x1',0x100e58f1:'mov ecx,DWORD PTR [eax+0x1d8]',
0x100e5918:'mov eax,0x101dc8d4',0x100e591d:'push 0x0',0x100e591f:'push 0x5',0x100e5922:'push edi',
0x100e5936:'mov DWORD PTR [esp],0x0',0x100e5942:'push 0x3',0x100e5944:'push edi',0x100e5945:'push edi',
0x100e594c:'add eax,DWORD PTR [ecx+0x1cc]',0x100e5971:'push DWORD PTR [edi+0x2044]',
0x100e597d:'push 0x1',0x100e5985:'push 0x0',0x100e5990:'call DWORD PTR ds:0x10223004',
0x100e5996:'mov DWORD PTR [edi+0x2040],0x270f',0x100e59b1:'mov BYTE PTR [eax+0xdc],0x0',
0x100e59bb:'push 0x64',0x100e59bd:'push 0x0',0x100e59c2:'mov DWORD PTR [esp+0x4],0x3f4ccccd',
0x100e59ca:'mov DWORD PTR [esp],0x3f800000',0x100e59d1:'push 0x101c4d8c',0x100e59d6:'push 0x0',0x100e59e9:'ret 0x4',
0x100a6796:'cmp DWORD PTR [ebp+0x8],0x0',0x100a67a3:'push 0x101a2130',0x100a67a8:'push 0x0',
0x100a67d4:'mov edx,0x1',0x100a67d9:'lea esi,[ebx+0x7e8]',0x100a67f1:'cmp eax,0x1',0x100a67f4:'jb 0x100a680e',
0x100a67f7:'add esi,0x120',0x100a6800:'cmp edx,0x10',0x100a6803:'jle 0x100a67e3',
0x100a681b:'mov DWORD PTR [ebx+0x6c8],eax',0x100a682e:'lea edi,[ebx+0x688]',
0x100a684f:'mov DWORD PTR [ebx+0x708],eax',0x100a6868:'mov DWORD PTR [ebx+0x738],eax',0x100a6884:'add ebx,0x778',
0x100a68b3:'push DWORD PTR [ebp+0x8]',0x100a68bc:'push 0x1',0x100a68c7:'push DWORD PTR [eax+0x2040]',
0x100a68cd:'call DWORD PTR ds:0x10223010',0x100a68d9:'push DWORD PTR [eax+0x248]',
0x100a6977:'ret 0x10',
0x1009dae5:'call DWORD PTR [eax+0x30]',0x1009daeb:'mov DWORD PTR [eax+0x10c],0x0',
0x1009daf8:'mov DWORD PTR [eax+0x118],0x80',0x1009db06:'mov DWORD PTR [eax+0x108],0x0',
0x1009a5e0:'jne 0x1009a5e7',0x1009a5ec:'push 0x102140c8',0x1009a5f2:'push 0x101c4d64',
0x1009aed2:'jne 0x1009aeda',0x1009aee4:'push 0x102140c8',0x1009aee9:'mov edx,DWORD PTR [ecx+0x1d0]',
0x1009aef6:'push 0x101c4d64',0x1009aefd:'je 0x1009af0f',0x1009af0f:'add eax,DWORD PTR [ecx]',
0x100988e0:'mov ecx,DWORD PTR [ecx+0x14]',0x100988e5:'je 0x100988ec',0x100988e9:'call DWORD PTR [eax+0x40]',0x100988ec:'xor eax,eax',
0x1001941b:'push 0x1',0x1001941d:'call DWORD PTR ds:0x10223094',0x1001942c:'push eax',0x1001942d:'push ebx',0x10019436:'mov ecx,eax',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a in [0x1009da50,0x1009da80,0x1009dab0]:
 assert ins[a+3]=='mov DWORD PTR [eax+0x10c],0x0'
 assert ins[a+0x10]=='mov DWORD PTR [eax+0x118],0x80'
 assert ins[a+0x1d]=='mov DWORD PTR [eax+0x108],0x0'
 assert ins[a+0x27]=='ret' and not any('call' in t for p,t in ins.items()if a<=p<a+0x28)
for a,size,vt in [(0x10090be0,0xe0,0x101c09a4),(0x10090ac0,0x368,0x101c4da8),(0x10090b20,0x368,0x101c4ff8),(0x10090b80,0x368,0x101c5240)]:
 assert ins[a+0xe]=='call DWORD PTR ds:0x10222f9c'
 assert ins[a+0x21]=='mov ecx,DWORD PTR [esi+0x20c]'
 assert ins[a+0x2b]=='mov eax,DWORD PTR [ecx+0x7c]'
 assert ins[a+0x32]==f'push {size:#x}'
 assert ins[a+0x38]=='call DWORD PTR ds:0x10223044'
 assert ins[a+0x48]==f'mov DWORD PTR [eax],{vt:#x}'
 assert ins[a+0x54]=='xor eax,eax' and ins[a+0x56]=='mov DWORD PTR [eax+0x4],esi'
for a,t in [(0x10019424,0x1016b55e),(0x1001942e,0x100125e0),(0x10019438,0x100e5890),
(0x100a7009,0x100125e0),(0x100a702b,0x1001f160),(0x100a7034,0x1016b55e),
(0x100a70b8,0x100125e0),(0x100a7127,0x10118460),(0x100a7137,0x100125e0),(0x100a71c5,0x100125e0),
(0x100e589e,0x10118460),(0x100e58df,0x10090be0),(0x100e590e,0x1011a8a0),(0x100e5923,0x10119810),
(0x100e592b,0x10090be0),(0x100e5953,0x10101ff0),(0x100e59a9,0x10090be0),(0x100e59de,0x100fc9f0),
(0x100a67aa,0x10118460),(0x100a67be,0x100125e0),
(0x1009a5d9,0x10017f30),(0x1009a5f7,0x10117010),(0x1009aecb,0x10018000),(0x1009af04,0x1011adc0),(0x1009af14,0x1011adc0),
(0x100992a5,0x10116a30),(0x100992af,0x10116a30),(0x100992b9,0x10116a30)]:rel(a,'e8',t)
for a,t in [(0x100aa380,0x10090be0),(0x100aa390,0x10090ac0),(0x100aa3a0,0x10090b20),(0x100aa3b0,0x10090b80)]:rel(a,'e9',t)
assert not any('0x2040' in t for p,t in ins.items() if 0x100a70a0<=p<0x100a7113)
assert sum(t=='call DWORD PTR ds:0x10223020'for p,t in ins.items()if 0x100a6790<=p<0x100a697a)==11
fields=0
for tab in e['save_tables']:
 for f in tab['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==14
assert [(f['name'],f['offset'],f['type_id'])for f in e['save_tables'][0]['fields']]==[('m_IsCorrect','0xdc',12)]
assert [(f['name'],f['offset'],f['type_id'])for f in e['save_tables'][1]['fields']]==[('m_iKeypadNumber','0x2040',10),('m_iKeypadType','0x2044',10)]
for tab in e['vtables']:
 for q in tab['slots']:assert struct.unpack('<I',raw(int(tab['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
for q in e['rtti']:
 assert q['decorated_name']=='.?AV'+q['name']+'@@'
 assert raw(int(q['type_descriptor'],16)+8,len(q['decorated_name'])+1)==q['decorated_name'].encode()+b'\0'
for q in e['literals']:
 bs=q['text'].encode('cp1251')+b'\0';assert raw(int(q['address'],16),len(bs))==bs
assert next(q['text']for q in e['literals']if q['address']=='0x101c4fec')=='279%i'
assert raw(0x101a8cf4,6)==b'nerds\0'
for q in e['messages']:
 expect(int(q['size_push'],16),'6a'+bytes([q['size']&255]).hex())
 expect(int(q['name_push'],16),'68'+struct.pack('<I',int(q['name_va'],16)).hex())
 expect(int(q['registration_call'],16),'ff1574302210')
 expect(int(q['id_store'],16),'a3'+struct.pack('<I',int(q['global_address'],16)).hex())
ex=base+struct.unpack_from('<I',b,nt+24+96)[0];nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
found={}
for ix in range(nn):
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0]
 for name in ['cof_keypad','cof_keypad2','cof_keypad3','cof_keypad4']:
  if raw(va,len(name)+1)==name.encode()+b'\0':
   oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];found[name]=base+struct.unpack('<I',raw(base+ft+oi*4,4))[0]
assert found=={'cof_keypad':0x100aa380,'cof_keypad2':0x100aa390,'cof_keypad3':0x100aa3a0,'cof_keypad4':0x100aa3b0}
assert found=={q['name']:int(q['target'],16)for q in e['exports']}
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==22 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS 24 C / 27 ASM / {rows} byte rows / {fields} fields / 22 new cards; static only')
