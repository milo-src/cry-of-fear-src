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
primary=['100945e0','100b3240']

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












sources=[('100945e0','decompiled/client/captures/camera-view-native/000-pseudocode.c'),('100b3240','decompiled/client/captures/camera-view-native/001-pseudocode.c'),('1008cee0','decompiled/client/captures/menu-sky-render/002-pseudocode.c'),('100af790','decompiled/client/captures/graphics-client-fog-waterlevel/000-pseudocode.c'),('10080850','decompiled/client/captures/graphics-studio-flow-abi/001-pseudocode.c'),('100808b0','decompiled/client/captures/graphics-music-wire/000-pseudocode.c')]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=a in primary,scope='bounded camera block only' if a in ['1008cee0','100af790'] else 'full body',**ref(R/p)))
for a,lo,hi,label in [('100945e0',0x100945e0,0x10094730,'100945e0'),('100b3240',0x100b3240,0x100b3293,'100b3240'),('1008cee0',0x1008d958,0x1008daa2,'studio-camera-capture'),('100af790',0x100afe25,0x100afefc,'view-camera-consume'),('100b3053',0x100b3053,0x100b3063,'coop-hook'),('100f7c30',0x100f7c30,0x100f7c3a,'atan2-wrapper'),('10080850',0x10080850,0x10080879,'read-begin'),('100808b0',0x100808b0,0x100808df,'read-byte')]:capture(a,lo,hi,label)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass159-verification.json','analysis/client-camera-view/rea-evidence.json','analysis/client-camera-view/rea-verification.json','analysis/client-camera-view/rea-request.json','decompiled/client/captures/camera-view-native/capture.json','analysis/client-camera-attach/contract.md','analysis/client-camera-attach/evidence.json','analysis/client-camera-attach/1001d5a0.asm','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/ref_params.h','analysis/client-queue/contract.md']]
e['literals']=[dict(address='0x1015a5f0',value=string(0x1015a5f0))]
keep(0x1013e3f8,64,'angle constants and sign mask');keep(0x10162920,64,'atan2 runtime descriptor; full CRT special cases not reviewed')
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 2 new client bodies and bounded attachment/view bridge; no target execution')
