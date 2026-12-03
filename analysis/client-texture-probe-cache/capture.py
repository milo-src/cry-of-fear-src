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
primary='100692d0 1006a1f0 100630e0'.split()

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











sources=[(a,f'decompiled/client/captures/texture-probe-cache-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x100693ce,0x1006a30c,0x10063148]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
capture('known-material-attach',0x10069410,0x1006962d,'known-material-attach')
capture('known-detail-parser',0x1006a420,0x1006a6e1,'known-detail-parser')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass255-verification.json','decompiled/client/captures/texture-probe-cache-native/capture.json','analysis/client-decal-input-detail-cache/contract.md','analysis/client-decal-basis-owners/contract.md','analysis/graphics/studio-texture-loader-contract.md','analysis/graphics/surface-flag-producers.md','analysis/graphics/lighting.md','decompiled/client/captures/shader-pass-inputs/005-pseudocode.c','decompiled/client/captures/shader-pass-routing/001-pseudocode.c','analysis/graphics/renderer-bootstrap-contract.md','analysis/graphics/gl-capability-contract.md','analysis/graphics/gl-optional-dispatch-map.json','decompiled/client/captures/graphics-gl-capabilities/001-pseudocode.c','analysis/graphics/native-gl-dispatch-map.json','decompiled/client/captures/graphics-blur-material-state/004-pseudocode.c','decompiled/client/captures/graphics-lighting-core/002-pseudocode.c','external/hlsdk-portable/engine/cdll_int.h']+[f'analysis/client-texture-probe-cache/rea-{n}.json'for n in ['evidence','request','verification']]+[f'analysis/client-texture-probe-cache/rea-scale-{n}.json'for n in ['evidence','request','verification']]]
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x1014e318,0x1014e148,0x1014e258,0x1014e274,0x1014e288]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured3 new texture bodies and2 previously reviewed support bodies; static only')
