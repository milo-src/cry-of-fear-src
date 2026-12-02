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
primary='1006e530 1006fa50 1006e9c0 100716f0 10086190'.split()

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











meta=json.loads((R/'decompiled/client/captures/boat-bridge-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((O/'rea-evidence.json').read_text(encoding='utf8'));records={q['evidence_id']:q for q in rea['records']}
for f in meta['functions']:
 a=f['procedure'].split(':')[-1];e['source_c'].append(dict(entry=a,primary=True,scope='full body',**ref(R/'decompiled/client/captures/boat-bridge-native'/f['file'])))
 info=records[f['info_evidence_id']]['normalized_result'];assert info['entrypoint']==a
 for k,t in enumerate(info['body']['ranges']):capture(a[2:],int(t['start'],16),int(t['end'],16)+1,a[2:]+'-'+str(k))
sources=[('10080850','graphics-studio-flow-abi/001-pseudocode.c','full body'),('10080910','graphics-music-wire/001-pseudocode.c','full body'),('10080a10','graphics-music-wire/002-pseudocode.c','full body'),('1001d5a0','graphics-studio-draw-routing/003-pseudocode.c','full body'),('1006cf00','graphics-client-first/005-pseudocode.c','bounded hook block'),('10073610','movement-client-fov-think/000-pseudocode.c','bounded boat command producer'),('10079a60','graphics-client-first/007-pseudocode.c','bounded cl_ripples registration')]
for a,f,scope in sources:e['source_c'].append(dict(entry='0x'+a,primary=False,scope=scope,**ref(R/'decompiled/client/captures'/f)))
for a,lo,hi,label in [('10080850',0x10080850,0x10080879,'reader-init'),('10080910',0x10080910,0x10080939,'reader-coord'),('10080a10',0x10080a10,0x10080a5a,'reader-short'),('1001d5a0',0x1001d5a0,0x1001d5de,'engine-binding'),('1006cf00',0x1006d289,0x1006d2ac,'message-hooks'),('10073610',0x10073700,0x10073765,'boat-command-producer'),('10079a60',0x10079f95,0x10079fbd,'ripples-registration')]:capture(a,lo,hi,label)
e['support_documents']=[ref(R/f)for f in ['analysis/full-reverse-pass205-verification.json','analysis/client-boat-bridge/rea-evidence.json','analysis/client-boat-bridge/rea-verification.json','analysis/client-boat-bridge/rea-request.json','analysis/client-boat-bridge/rea-close.json','decompiled/client/captures/boat-bridge-native/capture.json','analysis/server-boat-boarding/contract.md','analysis/server-boat-motion/contract.md','analysis/server-boat-steering/contract.md','analysis/server-boat-markers/contract.md','analysis/client-camera-attach/contract.md','analysis/graphics/weather.md','analysis/graphics/music-message-contract.md','analysis/graphics/engine-wire-contract.md','external/hlsdk-portable/engine/cdll_int.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014e9d8,0x1014e9e0,0x1014f060,0x1014f068,0x1014f074,0x1014f080,0x10150fe0,0x10151000,0x1014fc08,0x1013c8c4]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack('<'+f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x1013ccec,'f'),(0x1013c700,'d'),(0x1013ee58,'d')]]
e['runtime_globals']=[dict(address=hex(a),size=n,purpose=t)for a,n,t in [(0x10542bbc,4,'borrowed boat entity pointer'),(0x10543398,4,'cl_ripples cvar pointer'),(0x1054504c,4,'FX live count'),(0x105440b4,16,'shared reader'),(0x10543428,4,'forward button state'),(0x10543434,4,'back button state'),(0x10543458,4,'left button state'),(0x10543464,4,'right button state'),(0x1019023c,16,'FX pool base/sentinel/head metadata; runtime values')]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured five new client functions, reader support and bounded hooks/input/cvar binding')
