"""Reproducible static evidence; never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2]; O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll'); b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
pe=pe_metadata(b); base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary=['1008bab0','1008bce0','1008c7e0']

e=dict(module='client',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
def capture(a,start,end,label):
 cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
 asm=subprocess.check_output(cmd,text=True); out=O/(label+'.asm');out.write_text(asm,encoding='utf8',newline='\n');pos=start
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16); chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
 assert pos==end
 e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(out),binary_range_sha256=sha(raw(start,end-start))))
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]











sources=[(a,f'decompiled/client/captures/overlay-render-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
old=json.loads((R/'analysis/client-scene-messages/evidence.json').read_text(encoding='utf8'))
for q in old['source_c']:
 if q['entry'][2:]in ['1001d5a0','10053820','1008cee0','100af790']:sources.append((q['entry'][2:],q['path']))
sources.append(('1004bb80','decompiled/client/captures/weapons-client-effects/001-pseudocode.c'))
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(R/p)))
for a,lo,hi in [('1008bab0',0x1008bab0,0x1008bb67),('1008bce0',0x1008bce0,0x1008bd1d),('1008c7e0',0x1008c7e0,0x1008ced3),('1004bb80',0x1004bb80,0x1004bc29),('100d2c80',0x100d2c80,0x100d2dda),('10072710',0x10072710,0x10072739),('1007d310',0x1007d310,0x1007d33b),('10093cf0',0x10093cf0,0x10093d0c),('10053800',0x10053800,0x1005380a),('1008cee0',0x1008cee0,0x1008cf6f),('100af790',0x100afa3c,0x100afa97),('reset-caller',0x1006dd1d,0x1006dd22),('1001d5a0',0x1001d5a0,0x1001d5de),('10053820',0x10053820,0x10053855)]:capture(a,lo,hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass235-verification.json','analysis/client-overlay-render/rea-evidence.json','analysis/client-overlay-render/rea-request.json','analysis/client-overlay-render/rea-verification.json','decompiled/client/captures/overlay-render-native/capture.json','analysis/client-scene-messages/contract.md','analysis/client-dual-messages/contract.md','analysis/client-boat-view/contract.md','analysis/graphics/client-renderer.md','analysis/graphics/studio-existing-audit.md','analysis/graphics/studio-lighting-contract.md','analysis/client-queue/contract-extra.md','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/r_studioint.h','external/hlsdk-portable/engine/studio.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/ref_params.h','external/hlsdk-portable/common/triangleapi.h','external/hlsdk-portable/common/r_efx.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014d3f4,0x1014d450,0x1014d46c,0x1014d490,0x1014d4ac,0x1014d500,0x1014d42c,0x1014d40c,0x101495c0]]
e['constants']=[dict(address=hex(a),size=n,value=struct.unpack('<d'if n==8 else '<f',keep(a,n,'float constant'))[0])for a,n in [(0x1013e428,4),(0x1013ef3c,4),(0x1014cd54,4),(0x1013e41c,4),(0x10149848,8),(0x10149838,4),(0x10149834,4)]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured overlay state/update/reset/render and bounded flash/entry support; static only')
