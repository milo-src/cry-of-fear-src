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
primary=[];support=['10012310']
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


e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass109-verification.json','analysis/server-telescope-checkbrush/contract.md','analysis/server-telescope-camera/contract.md','analysis/server-scene-brushes/contract.md','analysis/client-queue/contract.md','analysis/client-queue/notes.json','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/pmtrace.h','external/hlsdk-portable/pm_shared/pm_defs.h']]
server=e
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll');b=B.read_bytes();assert sha(b)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
pe=pe_metadata(b);base=int(pe['image_base'],16)
e=dict(binary=B.as_posix(),sha256=sha(b),sources=[],ranges=[],raw=[])
for p in ['decompiled/client/captures/graphics-client-fog-waterlevel/000-pseudocode.c','decompiled/client/captures/movement-client-fov-audit/001-pseudocode.c','decompiled/client/captures/movement-client-view-audit/005-pseudocode.c']:
 e['sources'].append(ref(R/p))
for a,lo,hi,label in [('1007c9f0',0x1007c9f0,0x1007cacd,'client-message'),('100af790',0x100afc08,0x100afd93,'client-finish-producer'),('10012d30',0x10012d30,0x10012d5b,'client-physent-index'),('1007b580',0x1007b913,0x1007ba16,'client-mouse-telescope'),('1007c5db',0x1007c5db,0x1007c5f4,'client-message-binding'),('100789a6',0x100789a6,0x10078a0a,'client-cancel-site1'),('10078cc1',0x10078cc1,0x10078cff,'client-cancel-site2'),('100799e9',0x100799e9,0x10079a43,'client-cancel-site3')]:
 capture(a,lo,hi,label)
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x1014f824,0x1015a4c0,0x10150300]]
e['float_literals']=[dict(address=hex(a),value=struct.unpack('<f',keep(a,4,'float literal'))[0])for a in [0x1014dea0,0x1014a310,0x1013ef34,0x1013ef3c,0x1013ef48,0x10150154,0x1013e428]]
names=[]
header=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text(encoding='utf8').split('typedef struct cl_enginefuncs_s',1)[1]
for line in header.splitlines():
 m=re.search(r'\(\*(\w+)\)',line)
 if m:names.append(m[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x101b2608)//4,name=names[(a-0x101b2608)//4])for a in [0x101b2650,0x101b2654,0x101b2668,0x101b2694,0x101b26dc,0x101b26f4]]
server['client_support']=e;e=server
from layout import result as layout
e['sdk_layout']=layout
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('PASS server producer plus 8 client native ranges; 0 new cards')
