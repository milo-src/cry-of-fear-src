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
primary='100af790 1006d9e0 10065ef0'.split()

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











for a,f,scope in [('100af790','graphics-client-fog-waterlevel/000-pseudocode.c','bounded waterlevel publish and viewmodel wet probe'),('1006d9e0','graphics-studio-flow-routing/004-pseudocode.c','bounded wet timers reset and pool reset call'),('10065ef0','graphics-studio-mesh-materials/000-pseudocode.c','bounded nonchrome wet RGB gate and divisor'),('10073610','movement-client-fov-think/000-pseudocode.c','bounded drip cadence already reviewed PASS208')]:
 e['source_c'].append(dict(entry='0x'+a,primary=a in primary,scope=scope,**ref(R/'decompiled/client/captures'/f)))
for a,start,end,label in [('100af790',0x100af790,0x100af7b0,'waterlevel-publish'),('100af790',0x100afaf5,0x100afb99,'viewmodel-water-probe'),('1006d9e0',0x1006dbda,0x1006dc02,'wet-reset'),('1006d9e0',0x1006dcd3,0x1006dcd8,'pool-reset-call'),('10065ef0',0x10065ef0,0x10065f05,'mesh-owner-entry'),('10065ef0',0x1006747d,0x100676dd,'wet-material-branch'),('10073610',0x10073610,0x10073700,'drip-cadence'),('1001d5a0',0x1001d5a0,0x1001d5de,'engine-binding')]:capture(a,start,end,label)
e['support_documents']=[ref(R/f)for f in ['analysis/full-reverse-pass208-verification.json','analysis/client-wet-state/previous-reviews.json','analysis/client-weather-pools/contract.md','analysis/client-weather-pools/evidence.json','analysis/client-ripple-lifecycle/contract.md','analysis/graphics/studio-material-contract.md','analysis/graphics/studio-chrome-contract.md','analysis/graphics/renderer-bootstrap-contract.md','analysis/graphics/client-renderer.md','analysis/graphics/gl-catalog-cleanup-notes.json','analysis/graphics/studio-material-catalog-notes.json','analysis/graphics/renderer-bootstrap-notes.json','analysis/graphics/native-gl-dispatch-map.json','external/hlsdk-portable/common/ref_params.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/engine/cdll_int.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014dd38,0x1014dd48,0x1014dd68,0x1014de3c,0x1014dd74]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack('<'+f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x1013ccf0,'f'),(0x1013e3e0,'f'),(0x1013ee40,'d')]]
e['runtime_globals']=[dict(address=hex(a),size=n,purpose=t)for a,n,t in [(0x105595a0,4,'last accepted viewmodel water probe time'),(0x105595a4,4,'wet duration10 seconds'),(0x105595a8,4,'next drip time'),(0x105595ac,4,'drip sequence counter'),(0x1054506c,4,'ref_params waterlevel int'),(0x10556b48,4,'material alternate-owner gate,meaning not redefined here')]]
e['scope']='Three existing large functions refined in bounded ranges only; zero new C/REVIEW; no full-body closure'
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured bounded wet-state producer/reset/material links;zero new functions')
