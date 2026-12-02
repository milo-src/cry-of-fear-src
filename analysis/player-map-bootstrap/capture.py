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
primary=['100f1f30'];support=['100ea1f0','100f4050']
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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass165-verification.json','analysis/menu/switching.md','decompiled/server/captures/menu-switch-server-flow/002-pseudocode.c','analysis/player-role-mp5/contract.md','analysis/server-unlock-actions/contract.md','analysis/server-unlock-settings/contract.md','analysis/server-player-client-update/contract.md','analysis/server-event-effects/contract.md','analysis/server-postrestore-placement/contract.md','analysis/server-multiplayer-flow/contract.md','analysis/server-inventory-drop/evidence.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h']]
capture('100f6ca0',0x100f8432,0x100f844c,'update-client-bootstrap-gate')
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101ca414,0x101db8c4,0x101db8d8,0x101db8e4,0x101a8bd4,0x101db8f8,0x101db908,0x101db918,0x101db930,0x101a8bf0,0x101a8be0,0x101db940,0x101b5fb0]]
keep(0x101ddb00,16,'first deploy flags fill')
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in {'ENTVARS':[0x248,0x24c],'PLAYER':[0x3f4,0x5ec,0x2500]}.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name']
   e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured complete player map bootstrap; existing partial REVIEW will be expanded, not counted anew')

