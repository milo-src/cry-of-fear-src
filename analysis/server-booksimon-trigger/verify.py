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
slots={int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}
for off,d in slots.items():assert struct.unpack('<I',raw(0x101e4d44+off,4))[0]==d
assert slots[0x2c]==0x10110b20 and slots[0xd0]==0x1000db80
assert raw(0x1000db80,3)==bytes.fromhex('33 c0 c3')
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
# Decode PE exports independently of capture output names.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
rv=struct.unpack_from('<I',b,nt+120)[0];x=struct.unpack('<IIHHIIIIIII',raw(base+rv,40));ob,nf,nn,funcs,names,ords=x[5:]
def cstr(a):
 out=bytearray()
 while raw(a+len(out),1)!=b'\0':out+=raw(a+len(out),1);assert len(out)<1000
 return out.decode('ascii')
found=[]
for i in range(nn):
 nm=base+struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];entry=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if entry in [0x1010ec60,0x10115dd0]:found.append(dict(name=cstr(nm),entry=hex(entry),ordinal=ob+oi))
assert found==e['exports']==[dict(name='?PlayerTouch@CTriggerBookSimon@@QAEXPAVCBaseEntity@@@Z',entry='0x1010ec60',ordinal=225),dict(name='trigger_booksimon',entry='0x10115dd0',ordinal=762)]
anchors={
0x10107e94:'mov esi,DWORD PTR [ebp+0x8]',0x10107e9e:'call DWORD PTR ds:0x10222f9c',0x10107ea6:'je 0x10107eae',0x10107ea8:'lea esi,[eax+0x80]',0x10107eb1:'mov ecx,DWORD PTR [esi+0x20c]',0x10107ebb:'mov eax,DWORD PTR [ecx+0x7c]',0x10107ec0:'jne 0x10107ee9',0x10107ec2:'push 0x180',0x10107ec8:'call DWORD PTR ds:0x10223044',0x10107ed6:'je 0x10107ee4',0x10107ed8:'mov DWORD PTR [eax],0x101e4d44',0x10107ede:'mov DWORD PTR [eax+0x4],esi',0x10107ee4:'xor eax,eax',0x10107ee6:'mov DWORD PTR [eax+0x4],esi',
0x10110b28:'mov eax,DWORD PTR [esi+0x4]',0x10110b2b:'add eax,0x8',0x10110b2e:'mov DWORD PTR [esi+0x7c],0x1010ec60',0x10110b35:'push eax',0x10110b36:'push esi',0x10110b40:'ret',
0x1010ec66:'mov ecx,DWORD PTR [ebp+0x8]',0x1010ec69:'test ecx,ecx',0x1010ec6b:'je 0x1010ed2c',0x1010ec73:'call DWORD PTR [eax+0xd0]',0x1010ec7b:'je 0x1010ed2c',0x1010ec84:'cmp DWORD PTR [eax+0x248],0x1',0x1010ec8b:'jne 0x1010ed2c',0x1010ec91:'mov ecx,DWORD PTR [eax+0x1d8]',0x1010ec99:'je 0x1010ed2c',0x1010ecad:'push 0x0',0x1010ecb9:'je 0x1010ecd7',
0x1010ecbb:'mov ecx,DWORD PTR [eax+0x4]',0x1010ecbe:'push 0x0',0x1010ecc0:'lea eax,[ecx+0x50]',0x1010ecc4:'lea eax,[ecx+0x8]',0x1010ecc8:'push 0x101a21e4',0x1010ecd5:'jmp 0x1010ece7',0x1010ecd7:'push 0x101e4e64',0x1010ecdc:'push 0x4',0x1010ecde:'call DWORD PTR ds:0x1022303c',0x1010ece7:'mov eax,DWORD PTR [esi+0x4]',0x1010ecea:'mov ecx,DWORD PTR [eax+0x1cc]',0x1010ecf2:'je 0x1010ed16',
0x1010ecfa:'mov DWORD PTR [esp],0x0',0x1010ed01:'push 0x3',0x1010ed09:'push esi',0x1010ed0c:'push esi',0x1010ed0d:'push eax',0x1010ed16:'push esi',0x1010ed1c:'mov eax,DWORD PTR [esi+0x4]',0x1010ed22:'mov DWORD PTR [eax+0x248],0x0',0x1010ed2e:'ret 0x4',
0x1010bacc:'mov DWORD PTR [edx+0x10c],0x1',0x1010bad9:'mov DWORD PTR [eax+0x108],0x0',0x1010bb25:'jp 0x1010bb34',0x1010bb2a:'or DWORD PTR [eax+0x118],0x80',0x10119feb:'call DWORD PTR [eax+0xd0]',0x10119ff6:'je 0x1011a00d',0x1011a017:'call DWORD PTR ds:0x10222fb8',0x10119aa7:'or DWORD PTR [eax+0x1a8],0x40000000',0x10119ab4:'mov DWORD PTR [eax+0x1d0],0x0',
}
for a,t in anchors.items():at(a,t)
for a,d in [(0x10110b23,0x1010ba80),(0x10110b37,0x10119fe0),(0x1010ecaf,0x10118590),(0x1010eccd,0x10017950),(0x1010ed0e,0x10101ff0),(0x1010ed17,0x10119900)]:rel(a,d)
rel(0x10115dd0,0x10107e90,0xe9)
# The old packets already establish these writers; pin the actual bridge bytes too.
assert raw(0x100ca2b5,10)==bytes.fromhex('c7 80 48 02 00 00 01 00 00 00')
assert raw(0x10086492,13)==bytes.fromhex('8b 8e 84 03 00 00 56 81 c1 90 03 00 00')
assert raw(0x1008649f,5)==bytes.fromhex('e8 9c 12 f9 ff')
assert raw(0x1008631b,12)==bytes.fromhex('8b 8e 84 03 00 00 81 c1 90 03 00 00')
assert raw(0x10086327,5)==bytes.fromhex('e8 14 14 f9 ff')
# Consumption is after callbacks; no early clear or retry following failed Create.
assert [a for a,t in ins.items()if 0x1010ec60<=a<=0x1010ed30 and t=='mov DWORD PTR [eax+0x248],0x0']==[0x1010ed22]
assert [t for a,t in ins.items()if 0x1010ecd2<=a<0x1010ecd7]==['add esp,0x10','jmp 0x1010ece7']
assert not any('0x248'in t for a,t in ins.items()if 0x10110b20<=a<=0x10110b40)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Book Simon trigger: 8 C / 8 ASM / {rows} byte rows / 4 new cards; exports, activation and wheelchair bridge bytes; static only')

