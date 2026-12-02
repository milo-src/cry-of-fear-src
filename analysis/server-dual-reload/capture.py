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
primary='10034540 10034b50 10034de0 100dff40 10032e20'.split();support='100dfe60 100f5eb0 10038f10 1011f680 1013f5f0'.split()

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





e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass183-verification.json','analysis/server-dual-deploy/contract.md','analysis/server-dual-frame/contract.md','analysis/server-item-rules/contract.md','analysis/server-player-state-hooks/contract.md','analysis/server-item-lifecycle/contract.md','analysis/server-inventory-drop/evidence.json','analysis/server-postrestore-placement/contract.md','external/hlsdk-portable/engine/eiface.h']]

capture('1017d4b9',0x1017d4b9,0x1017d4d5,'getcwd-backend-wrapper')
e['bounded_support']=['getcwd-backend-wrapper']
e['constants']=[dict(address=hex(a),value=struct.unpack('<f',keep(a,4,'float constant'))[0]) for a in [0x101a1380,0x101a1390]]
e['literals']=[dict(address=hex(a),value=string(a)) for a in [0x101adf18,0x101adf40,0x101adf64,0x101adf88,0x101adfa8,0x101adfc8,0x101adfe8,0x101adf20,0x101adf48,0x101adf6c]]
e['remap']=list(keep(0x10032e50,21,'ID1..21 remap'))
e['switch_targets']=[hex(x) for x in struct.unpack('<3I',keep(0x10032e44,12,'predicate jump targets'))]
e['rtti']=[]
vp=0x101ad704
col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'));e['rtti'].append(dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8)))
e['vtables']=[dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in [8,0x198,0x1bc,0x1c0,0x1c4]])]
e['field_descriptors']=[]
x=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'))
for t in x['save_tables']:
 for i,f in enumerate(t['fields']):
  if t['name']=='WEAPON' and int(f['offset'],16) in [0x1cc,0x1d0,0x1d8]:
   va=int(t['address'],16)+16*i;keep(va,16,'native WEAPON descriptor');e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f));string(struct.unpack('<I',raw(va+4,4))[0])
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
