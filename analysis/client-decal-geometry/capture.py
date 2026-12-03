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
primary='100587d0 100579c0 10069eb0 10058d20'.split()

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











sources=[(a,f'decompiled/client/captures/decal-geometry-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x10058cb5,0x10057cb9,0x10069eeb,0x10058df4]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
capture('known-vector-ma',0x10094770,0x100947b9,'known-vector-ma')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass252-verification.json','decompiled/client/captures/decal-geometry-native/capture.json','analysis/client-decal-pools-draw/contract.md','analysis/client-decal-lifecycle/contract.md','analysis/client-impact-objects/contract.md','analysis/client-queue/contract-shader.md','analysis/client-queue/texture-binding-cache.asm','analysis/graphics/studio-chrome-contract.md','analysis/graphics/native-gl-dispatch-map.json','analysis/graphics/gl-optional-dispatch-map.json','external/xash3d-fwgs/ref/gl/gl_export.h']+[f'analysis/client-decal-geometry/{prefix}-{n}.json'for prefix in ['rea','rea-extra']for n in ['evidence','request','verification']]]
e['constants']=[dict(address=hex(a),size=4,value=struct.unpack('<f',keep(a,4,label))[0])for a,label in [(0x1013e428,'negate basis'),(0x1013ccf0,'UV offset one'),(0x1013ee28,'UV half')]]
e['literals']=[]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured4 new decal geometry/teardown bodies and1 known VectorMA range; static only')
