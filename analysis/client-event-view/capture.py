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
primary='1004e250 1004dfe0 1004e390 1004e3b0 1004e3c0'.split()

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











sources=[(a,f'decompiled/client/captures/event-view-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x1004e30e,0x1004dff1,0x1004e3a1,0x1004e3ba,0x1004e3c6]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
capture('finishladder',0x1006e2e0,0x1006e2eb,'finishladder-native')
capture('finishladder-registration',0x1006d3f2,0x1006d402,'finishladder-registration')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass243-verification.json','decompiled/client/captures/event-view-native/capture.json','analysis/client-event-shell/contract.md','analysis/client-event-shell/evidence.json','analysis/client-event-shell/1004e310.asm','analysis/client-event-shell/1004e370.asm','analysis/client-camera-attach/contract.md','analysis/client-view-control/contract.md','analysis/movement/ladders.md','analysis/movement/ladder-think.asm','decompiled/server/partial-pass/functions/0x1004ed40.c','external/hlsdk-portable/common/event_args.h','external/hlsdk-portable/common/event_api.h','external/hlsdk-portable/common/r_efx.h','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/cl_dll/ev_common.cpp','external/hlsdk-portable/cl_dll/eventscripts.h']+[f'analysis/client-event-view/rea-{suffix}.json'for suffix in ['evidence','request','verification','failed-001-procedure_pseudo_code','failed-007-procedure_info']]]
e['constants']=[dict(address=hex(a),size=4,value=struct.unpack('<f',keep(a,4,'float constant'))[0])for a in [0x1013f534,0x1013e3e0]]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014ead4]]
e['provider_limitations']=[dict(address='0x1006e2e0',status='not recognized as procedure by Ghidra',disposition='native callback and registration analyzed as support; no fabricated provider C and no new REVIEW counted')]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 5 event view bodies plus native finishladder callback/registration; static only')
