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
primary=[];support=[]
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


e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass111-verification.json','analysis/server-telephone/contract.md','analysis/server-telephone/evidence.json','analysis/server-multiplayer-flow/contract.md','analysis/menu/vgui.md','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/event_api.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h']]
e['source_c'].append(dict(entry='0x10018d60',primary=False,**ref(R/'decompiled/server/partial-pass/functions/0x10018d60.c')))
capture('10018d60',0x10019516,0x10019556,'server-freeze1024')
capture('10018d60',0x100195e5,0x10019625,'server-unfreeze1024')
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101a8554,0x101a8618]]
server=e
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll');b=B.read_bytes();assert sha(b)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
pe=pe_metadata(b);base=int(pe['image_base'],16)
e=dict(binary=B.as_posix(),sha256=sha(b),sources=[],ranges=[],raw=[])
for p in ['decompiled/client/captures/vgui-menu-messages/008-pseudocode.c','decompiled/client/captures/vgui-menu-actions/019-pseudocode.c','decompiled/client/captures/vgui-menu-actions/020-pseudocode.c','decompiled/client/captures/vgui-menu-actions/021-pseudocode.c','decompiled/client/captures/vgui-menu-panels/022-pseudocode.c']:
 e['sources'].append(ref(R/p))
for lo,hi,label in [(0x100335f0,0x100336c7,'action'),(0x10033700,0x10033784,'digit'),(0x10033790,0x10033851,'submit'),(0x10033860,0x1003389f,'reset'),(0x100338a0,0x10033a65,'message'),(0x10033a70,0x10033a84,'binding'),(0x10033a90,0x10033a9e,'action-signal'),(0x10033aa0,0x10033b44,'fade'),(0x10033b50,0x10033bf1,'visible'),(0x10080850,0x10080879,'begin-read'),(0x100808b0,0x100808df,'read-byte'),(0x100808e0,0x1008090f,'read-char'),(0x10080a60,0x10080ab4,'read-string'),(0x10032d24,0x10032d2a,'ctor-vtable'),(0x100335a2,0x100335cc,'ctor-reset')]:
 capture(f'{lo:08x}',lo,hi,label)
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x1013b108,0x10143760,0x10144348,0x1014493c,0x1014495c,0x1014497c,0x101449a0,0x101449ac,0x10144a10,0x10144a34,0x10144a44]]
capture('1010c169',0x1010c169,0x1010c19e,'itoa-wrapper')
capture('1010bba9',0x1010bba9,0x1010bc49,'itoa-core')
e['sources'].append(ref(R/'decompiled/client/captures/vgui-menu-panels/023-pseudocode.c'))
e['action_table']=list(struct.unpack('<12I',keep(0x100336c8,48,'12 action destinations; data not instructions')))
e['panel_vtable']=list(struct.unpack('<11I',keep(0x10144738,44,'CTelephone vtable through isVisible')))
e['action_vtable']=list(struct.unpack('<I',keep(0x10144938,4,'CTelephoneHandler_Command vtable')))
e['fade_rate']=struct.unpack('<d',keep(0x10144a58,8,'double fade rate'))[0]
names=[]
header=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text(encoding='utf8').split('typedef struct cl_enginefuncs_s',1)[1]
for line in header.splitlines():
 m=re.search(r'\(\*(\w+)\)',line)
 if m:names.append(m[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x101b2608)//4,name=names[(a-0x101b2608)//4])for a in [0x101b2650,0x101b2654,0x101b2660,0x101b26d4]]
server['client_support']=e;e=server
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('PASS telephone client native capture; no target execution; 0 new saved-C cards')
