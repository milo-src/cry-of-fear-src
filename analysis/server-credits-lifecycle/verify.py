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

primary='1008f9e0 1009cb20 100aa240'.split()
ends=[0x1008fa3c,0x1009cb85,0x100aa245]
assert e['primary']==primary and len(e['source_c'])==6 and len(e['ranges'])==6 and not e['target_executed']
for a,end in zip(primary,ends):
 q=next(q for q in e['ranges']if q['entry']=='0x'+a);assert(int(q['start'],16),int(q['end_exclusive'],16))==(int(a,16),end)
a=raw(0x1008f9e0,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0xdc and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101c8a70
assert struct.unpack('<I',raw(0x101c8a6c,4))[0]==0x101fe750
assert struct.unpack('<5I',raw(0x101fe750,20))[3]==0x1021e940 and string(0x1021e948)=='.?AVCCoFCredits@@'
slots={0x2c:0x1009cb20,0x30:0x1000df90,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x100a2710}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101c8a70+off,4))[0]==dst
points="""1009cb21|mov esi,ecx
1009cb23|mov eax,DWORD PTR [esi+0x4]
1009cb26|add eax,0x8
1009cb29|push eax
1009cb2a|push esi
1009cb30|mov eax,DWORD PTR [esi+0x4]
1009cb33|add esp,0x8
1009cb36|mov DWORD PTR [eax+0x10c],0x0
1009cb40|mov eax,DWORD PTR [esi+0x4]
1009cb43|mov DWORD PTR [eax+0x118],0x80
1009cb4d|mov ecx,DWORD PTR [esi+0x4]
1009cb50|movq xmm0,QWORD PTR ds:0x10222f34
1009cb58|movq QWORD PTR [ecx+0x74],xmm0
1009cb5d|mov eax,ds:0x10222f3c
1009cb62|mov DWORD PTR [ecx+0x7c],eax
1009cb65|mov eax,DWORD PTR [esi+0x4]
1009cb69|movss xmm0,DWORD PTR [eax+0x258]
1009cb71|comiss xmm0,DWORD PTR ds:0x101a1f3c
1009cb78|jbe 0x1009cb84
1009cb7a|mov DWORD PTR [eax+0x258],0x442f0000
1009cb84|ret
10119feb|call DWORD PTR [eax+0xd0]
10119ffc|movq QWORD PTR [esi+0x618],xmm0
1011a007|mov DWORD PTR [esi+0x620],eax
1011a011|push DWORD PTR [eax+0x20c]
1011a017|call DWORD PTR ds:0x10222fb8
1000df40|mov ecx,DWORD PTR [ecx+0x14]
1000df45|je 0x1000df4c
1000df49|call DWORD PTR [eax+0x40]
1000df4c|xor eax,eax
1000df4e|ret"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x1009cb2b:0x10119fe0}
for a,d in calls.items():rel(a,d)
rel(0x100aa240,0x1008f9e0,0xe9)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x100aa240;branches+=1
assert raw(0x101a1f3c,4)==struct.pack('<f',700.0)==bytes.fromhex('00002f44')
assert e['constants']==[dict(address='0x101a1f3c',float32=700.0)]
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222fb8:'pfnSetOrigin',}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
assert re.search(r'#define\s+SOLID_NOT\s+0\b',header)
assert re.search(r'#define\s+EF_NODRAW\s+128\b',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'cof_credits':(430,0x100aa240)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
doc=e['map_followup'];blob=Path(doc['binary_path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==doc['file_sha256']
assert struct.unpack_from('<i',blob,0)[0]==30
off,n=struct.unpack_from('<ii',blob,4);assert(off,n)==(doc['entity_lump_offset'],doc['entity_lump_size']);lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256']
# Independent token walk rather than the capture's block regex.
tokens=list(re.finditer(rb'"([^"\r\n]*)"|[{}]',lump));parsed=[];i=0
while i<len(tokens):
 start=tokens[i];assert start[0]==b'{';i+=1;pairs=[]
 while tokens[i][0]!=b'}':
  k,v=tokens[i],tokens[i+1];assert k[1]is not None and v[1]is not None;pairs.append([k[1].decode('cp1251'),v[1].decode('cp1251')]);i+=2
 end=tokens[i];i+=1;parsed.append(dict(index=len(parsed),lump_offset=start.start(),text=lump[start.start():end.end()].decode('cp1251'),pairs=pairs))
assert doc['matches']==[parsed[i]for i in [315,318,324,347,352,353,354]]
entities=[dict(x['pairs'])for x in parsed]
for name,ids in [('multiwin',[324]),('multiend1',[315,318]),('creditss',[347]),('killconctext',[353]),('triggern',[352]),('triggern_on',[354])]:
 assert [i for i,x in enumerate(entities)if x.get('targetname')==name]==ids
assert entities[324]==dict(origin='296 83 185',killkukljud='0',e1music223='35',killconctext='34',creditss='35',blurratilldet2='1',gaytt='0',doc_vis='0',polis1mdl_inv='0',**{'2polis1mdl_inv':'0','polis2mdl_inv':'0','2polis2mdl_inv':'0'},fadeinfromwin='1',fadeintowin='0',multiend1='1',targetname='multiwin',classname='multi_manager')
assert entities[347]==dict(origin='340 83 195',iuser1='15',message='cc4_credits.txt',targetname='creditss',spawnflags='4',classname='cof_credits')
assert entities[353]==dict(origin='325 83 195',iuser1='20',targetname='killconctext',spawnflags='1',classname='cof_credits')
assert entities[352]['target']=='multiwin' and entities[354]['target']=='triggern'
assert entities[315]['classname']==entities[318]['classname']=='multi_manager'
assert entities[315]['trigger_stats']=='100' and entities[318]['statskamera1']=='34'
# Existing Use evidence, preserved and separately tied to the original DLL bytes.
u=json.loads((R/'analysis/server-unlock-callers/evidence.json').read_text(encoding='utf8'))
q=next(q for q in u['ranges']if int(q['start'],16)==0x100a2710)
lo,hi=int(q['start'],16),int(q['end_exclusive'],16)
assert sha(R/q['path'])==q['sha256'] and hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==3 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS credits lifecycle:3 new,6 C/6 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,1 direct call,1 tail,9 virtual slots,3 API slots,1 float constant,1 export,7 BSP snippets; existing Use pinned, static only')
