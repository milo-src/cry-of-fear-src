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
  assert '.byte' not in p.read_text() and '(bad)' not in p.read_text(),p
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
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode('cp1251')

primary='10091360 1009e0c0 100a7f00 100aa5d0'.split()
ends=[0x100913bc,0x1009e0f1,0x100a7fa7,0x100aa5d5]
assert e['primary']==primary and len(e['source_c'])==7 and len(e['ranges'])==7 and not e['target_executed']
for a,end in zip(primary,ends):
 q=next(q for q in e['ranges']if q['entry']=='0x'+a);assert(int(q['start'],16),int(q['end_exclusive'],16))==(int(a,16),end)
a=raw(0x10091360,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0xdc and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101c5ea8
assert struct.unpack('<I',raw(0x101c5ea4,4))[0]==0x101fdd88
assert struct.unpack('<5I',raw(0x101fdd88,20))[3]==0x1021e548 and string(0x1021e550)=='.?AVCCofTriggerOn@@'
slots={0x2c:0x1009e0c0,0x30:0x1000df90,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df20,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x100a7f00}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101c5ea8+off,4))[0]==dst
points="""1009e0c5|call DWORD PTR [eax+0x30]
1009e0cb|mov DWORD PTR [eax+0x10c],0x0
1009e0d8|mov DWORD PTR [eax+0x118],0x80
1009e0e6|mov DWORD PTR [eax+0x108],0x0
100a7f03|mov ecx,DWORD PTR [eax+0x1cc]
100a7f0e|add ecx,DWORD PTR [eax+0x98]
100a7f14|push ecx
100a7f15|push 0x0
100a7f21|je 0x100a7fa4
100a7f28|mov esi,DWORD PTR [eax+0x4]
100a7f2b|mov edx,0x101c5fc4
100a7f3c|add ecx,DWORD PTR [esi]
100a7f42|cmp bl,BYTE PTR [edx]
100a7f4d|cmp bl,BYTE PTR [edx+0x1]
100a7f5a|jne 0x100a7f40
100a7f60|sbb eax,eax
100a7f62|or eax,0x1
100a7f68|je 0x100a7f99
100a7f6a|mov eax,0x101c5fd4
100a7f72|cmp dl,BYTE PTR [eax]
100a7f7d|cmp dl,BYTE PTR [eax+0x1]
100a7f8a|jne 0x100a7f70
100a7f90|sbb eax,eax
100a7f92|or eax,0x1
100a7f97|jne 0x100a7fa3
100a7f99|mov DWORD PTR [esi+0x248],0x0
100a7fa4|ret 0x10
1000df90|ret 0x0"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x100a7f17:0x10118590}
for a,d in calls.items():rel(a,d)
rel(0x100aa5d0,0x10091360,0xe9)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x100aa5d0;branches+=1
assert {int(q['address'],16):q['value']for q in e['literals']}=={0x101c5fc4:'trigger_once',0x101c5fd4:'trigger_multiple'}
assert string(0x101c5fc4)=='trigger_once' and string(0x101c5fd4)=='trigger_multiple'
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
assert re.search(r'#define\s+SOLID_NOT\s+0\b',header)
assert re.search(r'#define\s+EF_NODRAW\s+128\b',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'cof_triggeron':(512,0x100aa5d0)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
doc=e['map_followup'];blob=Path(doc['binary_path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==doc['file_sha256']
off,n=struct.unpack_from('<ii',blob,4);assert(off,n)==(doc['entity_lump_offset'],doc['entity_lump_size']);lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256']
blocks=list(re.finditer(rb'\{[^{}]*\}',lump));q=doc['matches'][0];assert len(doc['matches'])==1 and q['index']==352 and blocks[352][0].decode('cp1251')==q['text'] and blocks[352].start()==q['lump_offset']
entities=[dict(re.findall(rb'"([^"\r\n]*)"\s*"([^"\r\n]*)"',m[0]))for m in blocks]
assert sum(x.get(b'targetname')==b'triggern'for x in entities)==1
assert entities[352]=={b'model':b'*43',b'targetname':b'triggern',b'iuser1':b'1',b'target':b'multiwin',b'classname':b'trigger_once'}
assert entities[354][b'target']==b'triggern' and entities[354][b'classname']==b'cof_triggeron'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==4 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS trigger-on:4 new,7 C/7 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,1 direct call,1 tail,9 virtual slots,2 API slots,2 literals,1 export,1 BSP followup; static only')
