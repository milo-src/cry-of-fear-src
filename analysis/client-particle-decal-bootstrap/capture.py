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
primary='100944a0 10094470 10093ff0 10059110 10058cc0'.split()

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











sources=[(a,f'decompiled/client/captures/particle-decal-bootstrap-native/{i:03d}-pseudocode.c')for i,a in zip([0,1,2,4,5],primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x10094505,0x100944a0,0x10093ff5,0x10059441,0x10058d12]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
capture('identity-no-procedure',0x10093fe0,0x10093fe3,'identity-no-procedure')
capture('group-constructor-ret',0x100578f1,0x100578f4,'group-constructor-ret')
capture('known-vector-transform',0x10091790,0x10091829,'known-vector-transform')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass249-verification.json','decompiled/client/captures/particle-decal-bootstrap-native/capture.json','analysis/client-particle-update/contract.md','analysis/client-studio-player/contract.md','analysis/graphics/renderer-bootstrap-contract.md','decompiled/client/captures/graphics-hud-lifetime/001-pseudocode.c','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/triangleapi.h']+[f'analysis/client-particle-decal-bootstrap/{n}.json'for n in ['rea-evidence','rea-request','rea-verification','rea-info-envelopes','failed-003-procedure_pseudo_code','failed-009-procedure_info']]]
e['constants']=[dict(address=hex(a),size=n,value=struct.unpack('<d'if n==8 else'<f',keep(a,n,'constant'))[0])for a,n in [(0x1013c700,8),(0x1013eee0,8),(0x1013ccec,4)]]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014c324,0x1014c338,0x1014c354,0x1014c384,0x1014c3b8,0x1014c3f0,0x1014c414]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured5 new bodies, known transform and2 bounded support ranges; static only')
