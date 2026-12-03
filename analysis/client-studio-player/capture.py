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
primary='1008dad0 1008bd20 1008e780 1008efe0 1008ea00 1008e270 1008eae0 10091790'.split()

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











sources=[(a,f'decompiled/client/captures/studio-player-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends=[0x1008e15c,0x1008bdc1,0x1008e9ff,0x1008f0b0,0x1008ead5,0x1008e52f,0x1008edcc,0x10091829]
for a,hi in zip(primary,ends):capture(a,int(a,16),hi,a)
for lo,hi,name in [(0x1010b963,0x1010b99c,'stricmp-ascii'),(0x1010b99c,0x1010b9e5,'stricmp-entry'),(0x1010b9e5,0x1010ba73,'stricmp-locale'),(0x100f7c30,0x100f7c3a,'atan2-entry'),(0x10119130,0x10119180,'atan2-dispatch-entry')]:capture(name,lo,hi,name)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass240-verification.json','decompiled/client/captures/studio-player-native/capture.json','analysis/client-studio-lifetime/contract.md','analysis/client-studio-pose/contract.md','analysis/client-studio-animation/contract.md','analysis/client-studio-decode/contract.md','analysis/client-overlay-render/contract.md','analysis/graphics/studio-lighting-contract.md','external/hlsdk-portable/engine/studio.h','external/hlsdk-portable/common/r_studioint.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/com_model.h','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/triangleapi.h','external/hlsdk-portable/common/const.h']+[f'analysis/client-studio-player/{pre}-{suf}.json'for pre in ['rea','rea-math']for suf in ['evidence','request','verification']]]
e['constants']=[dict(address=hex(a),size=n,value=struct.unpack('<d'if n==8 else '<f',keep(a,n,'numeric constant'))[0])for a,n in [(0x1013eee8,4),(0x1013ef00,4),(0x1013f530,4),(0x101468c0,8),(0x1013f548,4),(0x1014a2e0,4),(0x1013ef64,4),(0x101517d8,4),(0x1013ee68,8),(0x10149868,8),(0x101517b8,8),(0x1013ef3c,4),(0x1013ef48,4),(0x1013e400,8),(0x1013e3f8,8),(0x1013e424,4),(0x1013e41c,4),(0x1013e42c,4),(0x1013e428,4),(0x1013ccf0,4),(0x1013e3e0,4),(0x1013ee48,8)]]
keep(0x1013e430,16,'four sign-bit XOR masks')
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101516b8,0x10162921]]
e['vtables']=[]
for addr in [0x1014b134,0x101515ec]:
 targets=struct.unpack('<25I',keep(addr,100,'class method slots'))
 e['vtables'].append(dict(address=hex(addr),slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(targets)]))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 8 primary bodies, 5 bounded CRT identification ranges; static only')
