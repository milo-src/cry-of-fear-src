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
primary='1004e5f0 1004e5b0 1004e890'.split()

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











sources=[(a,f'decompiled/client/captures/event-bullets-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x1004e88a,0x1004e5ea,0x1004ea3d]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass245-verification.json','decompiled/client/captures/event-bullets-native/capture.json','analysis/client-event-impact/contract.md','analysis/client-event-view/contract.md','external/hlsdk-portable/common/r_efx.h','external/hlsdk-portable/common/event_api.h','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/pmtrace.h','external/hlsdk-portable/pm_shared/pm_defs.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/cl_dll/ev_hldm.cpp','external/hlsdk-portable/cl_dll/ev_hldm.h']+[f'analysis/client-event-bullets/rea-{suffix}.json'for suffix in ['evidence','request','verification']]]
e['constants']=[dict(address=hex(a),size=4,value=struct.unpack('<f',keep(a,4,'float constant'))[0])for a in [0x1013ccf0,0x1013ccec]]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101498b0,0x101498c4,0x101498d8,0x101498ec,0x10149900,0x10149914,0x10149920]]
e['switch_targets']=[hex(x)for x in struct.unpack('<5I',keep(0x1004ea40,20,'ricochet jump table'))]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 3 complete bullet/impact bodies and ricochet switch table; static only')
