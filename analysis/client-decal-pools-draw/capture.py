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
primary='10057950 10057990 10057cc0 100586c0 1005fec0'.split()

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











sources=[(a,f'decompiled/client/captures/decal-pools-draw-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x10057988,0x100579b3,0x10057d38,0x100587cd,0x1005fecf]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
capture('known-group-head-release',0x10058680,0x1005869f,'known-group-head-release')
capture('known-group-chain-release',0x10057920,0x10057949,'known-group-chain-release')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass251-verification.json','decompiled/client/captures/decal-pools-draw-native/capture.json','analysis/client-decal-lifecycle/contract.md','analysis/client-impact-objects/contract.md','analysis/client-queue/contract-shader.md','analysis/client-queue/texture-stage-cache.asm','analysis/graphics/native-gl-dispatch-map.json','analysis/graphics/studio-material-contract.md','external/hlsdk-portable/engine/cdll_int.h','external/xash3d-fwgs/ref/gl/gl_export.h']+[f'analysis/client-decal-pools-draw/rea-{n}.json'for n in ['evidence','request','verification']]]
e['constants']=[dict(address='0x1013ccec',size=4,value=struct.unpack('<f',keep(0x1013ccec,4,'ordered zero gate'))[0])]
e['literals']=[]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured5 new pool/replay/draw/teardown bodies and2 known release ranges; static only')
