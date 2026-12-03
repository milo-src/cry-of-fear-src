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
primary='1008b3f0 10090130 1008b6a0 10052aa0'.split()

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











sources=[(a,f'decompiled/client/captures/studio-weapon-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x1008b69e,0x100905e9,0x1008b9fa,0x10052b14]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
capture('registration',0x1006c559,0x1006c569,'event-registration')
capture('consumer',0x1008dfff,0x1008e12f,'player-weapon-consumer')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass241-verification.json','decompiled/client/captures/studio-weapon-native/capture.json','analysis/client-studio-player/contract.md','analysis/client-studio-pose/contract.md','analysis/client-overlay-render/contract.md','analysis/client-queue/contract-extra.md','analysis/graphics/lighting.md','analysis/graphics/gl-capability-contract.md','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/com_model.h','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/event_args.h','external/hlsdk-portable/common/event_api.h','external/hlsdk-portable/common/r_efx.h','external/hlsdk-portable/common/dlight.h']+[f'analysis/client-studio-weapon/{pre}-{suf}.json'for pre in ['rea','rea-support']for suf in ['evidence','request','verification']]]
e['constants']=[dict(address=hex(a),size=n,value=struct.unpack('<d'if n==8 else '<f',keep(a,n,'numeric constant'))[0])for a,n in [(0x10149830,4),(0x10149848,8),(0x1013ef34,4),(0x1013e418,4),(0x1013ccf0,4)]]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014e760,0x10149630,0x1014963c,0x10149650,0x10149664,0x101496fc,0x101516d4,0x101516f8,0x10151720,0x101516b8]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 4 native bodies, event registration and player consumer; static only')
