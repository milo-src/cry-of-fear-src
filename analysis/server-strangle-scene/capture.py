"""Reproducible static evidence; never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2]; O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll'); b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b); base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary=['100766f0','10076750','10076790','100767d0','10076830','10076880','10076d10','10076f70'];support=[]
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
def capture(a,start,end,label):
 cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
 asm=subprocess.check_output(cmd,text=True); out=O/(label+'.asm');out.write_text(asm,encoding='utf8',newline='\n');pos=start
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16); chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
 assert pos==end
 e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(out),binary_range_sha256=sha(raw(start,end-start))))
for a in primary+support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'; text=p.read_text(encoding='utf8');e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(p)))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')


def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]













e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass160-verification.json','analysis/server-camera-cutscene/contract.md','analysis/server-camera-cutscene/evidence.json','analysis/client-camera-attach/contract.md','analysis/client-camera-view/contract.md','analysis/server-cutscene-lifecycle/contract.md','analysis/server-inventory-drop/evidence.json','analysis/server-parent-tree/contract.md','analysis/server-serializer/contract.md','analysis/server-entity-predicates/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-monster-named-sequence/contract.md','analysis/server-monster-events/contract.md','analysis/server-entity-lifecycle/contract.md','analysis/server-monster-damage/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/studio.h','external/hlsdk-portable/common/const.h']]
init=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ENTVARS':[0,0x8,0x50,0x74,0x10c,0x118,0x164,0x184,0x19c,0x1b8,0x1cc,0x1d0,0x1d8,0x248], 'PLAYER':[0x43c,0x5ac,0x60c], 'BASE':[0x78]}
for t in init['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'))
   assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
e['save_tables']=[dict(name='CCoFStrangle',address='0x10212df8',fields=[])]
for va in range(0x10212df8,0x10212e18,16):
 ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native Strangle descriptor'))
 e['save_tables'][0]['fields'].append(dict(type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
e['vtables']=[]
for vt,col,td,name,slots in [(0x101baec8,0x101fbf74,0x1021db18,'CCoFStrangle',[4,8,0x2c,0x30,0x34,0x38,0x3c,0xe8])]:
 assert struct.unpack('<I',keep(vt-4,4,'COL pointer'))[0]==col
 r=struct.unpack('<IIIII',keep(col,20,'RTTI COL'));assert r[3]==td and r[:3]==(0,0,0)
 assert string(td+8)=='.?AV'+name+'@@'
 e['vtables'].append(dict(name=name,address=hex(vt),col=hex(col),type_descriptor=hex(td),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vt+off,4,'virtual slot'))[0]))for off in slots]))
a='100e5fc0';p=R/f'decompiled/server/partial-pass/functions/0x{a}.c';e['source_c'].append(dict(entry='0x'+a,primary=False,scope='HealthCap registration only',**ref(p)))
capture(a,0x100e66f4,0x100e6712,'healthcap-registry')
model=B.parents[1]/'models/cutscene/strangle_simon.mdl';mb=model.read_bytes()
n,off=struct.unpack_from('<ii',mb,164);assert mb[:8]==b'IDST\x0a\0\0\0'
e['model_asset']=dict(path=model.as_posix(),sha256=sha(mb),size=len(mb),header_hex=mb[:244].hex(),sequence_count=n,sequences=[],attachments=[])
for i in range(n):
 a=off+176*i;r=mb[a:a+176];assert len(r)==176
 ne,ei=struct.unpack_from('<ii',r,48);events=[]
 for j in range(ne):
  er=mb[ei+76*j:ei+76*(j+1)];assert len(er)==76
  frame,code,typ=struct.unpack_from('<iii',er)
  events.append(dict(index=j,offset=ei+76*j,record_hex=er.hex(),frame=frame,code=code,type=typ,options=er[12:].split(b'\0')[0].decode()))
 e['model_asset']['sequences'].append(dict(index=i,offset=a,record_hex=r.hex(),name=r[:32].split(b'\0')[0].decode(),fps=struct.unpack_from('<f',r,32)[0],flags=struct.unpack_from('<i',r,36)[0],frames=struct.unpack_from('<i',r,56)[0],events=events))
na,ao=struct.unpack_from('<ii',mb,212);e['model_asset']['attachment_count']=na
nb,bo=struct.unpack_from('<ii',mb,140)
for i in range(na):
 a=ao+i*88;r=mb[a:a+88];assert len(r)==88
 bone=struct.unpack_from('<i',r,36)[0];assert 0<=bone<nb;br=mb[bo+bone*112:bo+(bone+1)*112]
 e['model_asset']['attachments'].append(dict(index=i,offset=a,record_hex=r.hex(),bone=bone,origin=list(struct.unpack_from('<3f',r,40)),bone_offset=bo+bone*112,bone_record_hex=br.hex(),bone_name=br[:32].split(b'\0')[0].decode()))
e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),4 if m[1]=='DWORD'else 8,'native constant operand')
 for a in [int(v,16)for v in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  if a in seen:continue
  seen.add(a);v=raw(a,128).split(b'\0',1)[0]
  if v and all(c in (9,10,13)or 32<=c<127 for c in v):e['literals'].append(dict(address=hex(a),value=string(a)))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))




(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 8 Strangle primary, 9 C / 9 ASM, native descriptors and original model')
