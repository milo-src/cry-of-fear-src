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
primary=['1001ed60'];support=[]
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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass163-verification.json','analysis/server-dispatch/contract.md','analysis/server-fullpack/contract.md','analysis/server-delta-baseline/contract.md','analysis/server-inventory-drop/evidence.json','analysis/server-item-lifecycle/contract.md','analysis/server-spread-callers/contract.md','analysis/movement/client.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/pm_shared/pm_info.h','decompiled/server/partial-pass/functions/0x100e0310.c']]
e['support_documents'].append(ref(O/'layout.py'))
init=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ENTVARS':[0,0x8,0x20,0x68,0xbc,0x164,0x16c,0x178,0x1a8,0x1b8,0x1c4,0x1c8,0x268,0x274,0x280,0x28c], 'PLAYER':[0x252c], 'ITEM':[0x118], 'WEAPON':[0x19c]}
for t in init['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'))
   assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
e['dll_slots']=[dict(slot=38,name='pfnUpdateClientData',address='0x10211a90',target=hex(struct.unpack('<I',keep(0x10211a90,4,'DLL_FUNCTIONS callback'))[0]))]
e['literals']=[dict(address='0x101a96d4',value=string(0x101a96d4))]
CB=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll');cb=CB.read_bytes();assert sha(cb)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
cp=pe_metadata(cb);cbase=int(cp['image_base'],16)
def craw(a,n):
 for sec in cp['sections']:
  d=a-cbase-int(sec['rva'],16)
  if 0<=d and d+n<=sec['raw_size']:return cb[sec['raw_offset']+d:sec['raw_offset']+d+n]
 raise ValueError(hex(a))
e['client_support']=dict(binary=CB.as_posix(),sha256=sha(cb),sources=[ref(R/'decompiled/client/captures/movement-client-pass1/006-pseudocode.c')],ranges=[],raw=[],scope='HUD_TxferPredictionData argument binding and custom tail only; not a new whole-function REVIEW')
for lo,hi,label in [(0x1004de00,0x1004de41,'prediction-arguments'),(0x1004df28,0x1004dfc7,'prediction-custom-tail')]:
 text=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(CB)],text=True)
 p=O/(label+'.asm');p.write_text(text,encoding='utf8',newline='\n');pos=lo
 for line in text.splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and craw(at,len(bs))==bs;pos+=len(bs)
 assert pos==hi
 e['client_support']['ranges'].append(dict(entry='0x1004de00',start=hex(lo),end_exclusive=hex(hi),**ref(p),binary_range_sha256=sha(craw(lo,hi-lo))))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured UpdateClientData and bounded client custom-tail preservation, native fields and callback slot')

