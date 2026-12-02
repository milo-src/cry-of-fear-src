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
primary=['10090670','10090740','10090780']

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











sources=[(a,f'decompiled/client/captures/dual-messages-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
old=json.loads((R/'analysis/client-scene-messages/evidence.json').read_text(encoding='utf8'))
for q in old['source_c']:
 if q['entry'][2:]in ['10080850','100808b0','10080a60','1001d5a0','10053820']:sources.append((q['entry'][2:],q['path']))
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(R/p)))
for a,lo,hi in [('10090670',0x10090670,0x10090739),('10090740',0x10090740,0x10090775),('10090780',0x10090780,0x10090852),('10080850',0x10080850,0x10080879),('100808b0',0x100808b0,0x100808df),('100808e0',0x100808e0,0x1008090f),('10080a10',0x10080a10,0x10080a5a),('10080a60',0x10080a60,0x10080ab4),('100ae780',0x100ae780,0x100ae790),('1008bc10',0x1008bc10,0x1008bc54),('1001d5a0',0x1001d5a0,0x1001d5de),('10053820',0x10053820,0x10053855)]:capture(a,lo,hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass234-verification.json','analysis/client-dual-messages/rea-evidence.json','analysis/client-dual-messages/rea-request.json','analysis/client-dual-messages/rea-verification.json','decompiled/client/captures/dual-messages-native/capture.json','analysis/client-scene-messages/contract.md','analysis/client-scene-messages/evidence.json','analysis/server-player-death-entry/contract.md','analysis/server-player-death-entry/evidence.json','analysis/server-dual-frame/contract.md','analysis/server-dual-frame/evidence.json','analysis/server-dual-pistol-shots/contract.md','analysis/server-dual-pistol-shots/evidence.json','analysis/server-dual-item-frame/contract.md','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/r_studioint.h','external/hlsdk-portable/engine/studio.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101495c0,0x1015175c,0x10151768,0x10151774,0x10151780]]
e['historical_dependency_mismatch']=dict(**ref(R/'analysis/server-glock-suicide-taclight/contract.md'),recorded_sha256='927b0a1d30c171f17c05343e51a9642e9ed659a1f38b9f7c1455931fd240adfe',source_evidence='analysis/server-player-death-entry/evidence.json',scope='Old support-document pin differs; original sender C/ASM independently rechecked; old packet not declared replayed')
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured three client dual-message bodies and bounded parser/API/lookup support; static only')
