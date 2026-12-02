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
primary=['1006e4b0','1006f890']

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











sources=[('1006e4b0','decompiled/client/captures/camera-attach-native/000-pseudocode.c'),('1006f890','decompiled/client/captures/camera-attach-native/001-pseudocode.c'),('10080850','decompiled/client/captures/graphics-studio-flow-abi/001-pseudocode.c'),('100808b0','decompiled/client/captures/graphics-music-wire/000-pseudocode.c'),('10080a10','decompiled/client/captures/graphics-music-wire/002-pseudocode.c'),('1006cf00','decompiled/client/captures/graphics-client-first/005-pseudocode.c'),('1001d5a0','decompiled/client/captures/graphics-studio-draw-routing/003-pseudocode.c')]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=a in primary,scope='hook block only'if a=='1006cf00'else'full body',**ref(R/p)))
for a,lo,hi in [('1006e4b0',0x1006e4b0,0x1006e4cb),('1006f890',0x1006f890,0x1006f9c3),('10080850',0x10080850,0x10080879),('100808b0',0x100808b0,0x100808df),('100809b0',0x100809b0,0x10080a03),('10080a10',0x10080a10,0x10080a5a),('1006cf00',0x1006d2bc,0x1006d2cc),('1001d5a0',0x1001d5a0,0x1001d5de)]:capture(a,lo,hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass158-verification.json','analysis/client-camera-attach/rea-evidence.json','analysis/client-camera-attach/rea-verification.json','analysis/client-camera-attach/rea-request.json','decompiled/client/captures/camera-attach-native/capture.json','analysis/server-camera-cutscene/contract.md','analysis/server-camera-cutscene/evidence.json','analysis/server-camera-cutscene/100a43a0-0.asm','analysis/server-camera-cutscene/100a4670-0.asm','analysis/server-camera-cutscene/1009f4a0-0.asm','analysis/server-entity-lifecycle/contract.md','analysis/server-entity-lifecycle/evidence.json','analysis/server-monster-events/contract.md','external/hlsdk-portable/engine/cdll_int.h']]
e['literals']=[dict(address='0x1014e9f0',value=string(0x1014e9f0))]
e['runtime_globals']=[dict(address=hex(a),size=n,purpose=label)for a,n,label in [(0x10542bc0,24,'camera pointer/config/timers'),(0x105431b4,36,'transition vectors/angles'),(0x105595cc,12,'source vector'),(0x10550324,12,'detach source vector'),(0x10542bb3,1,'reset byte'),(0x10559514,1,'reset byte'),(0x105440b4,16,'shared message reader state')]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 2 new client bodies, 7 retained C / 8 ASM; target never executed')
