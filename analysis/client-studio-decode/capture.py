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
primary='1008bdd0 1008c200 1008c040 100913f0 10090dd0 10091750'.split()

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











sources=[(a,f'decompiled/client/captures/studio-decode-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
ends={'1008bdd0':0x1008c007,'1008c200':0x1008c3ec,'1008c040':0x1008c1fa,'100913f0':0x10091744,'10090dd0':0x10090f0c,'10091750':0x10091784}
for a,hi in ends.items():capture(a,int(a,16),hi,a)
for lo,hi,name in [(0x100f7c40,0x100f7c71,'acos-entry'),(0x100f8149,0x100f815f,'acos-fallback-abi'),(0x1011995f,0x101199b0,'acos-x87-identification')]:capture(name,lo,hi,name)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass239-verification.json','decompiled/client/captures/studio-decode-native/capture.json','analysis/client-studio-animation/contract.md','analysis/client-studio-animation/evidence.json','analysis/client-studio-pose/contract.md','analysis/client-studio-lifetime/contract.md','analysis/client-queue/contract.md','analysis/graphics/studio-chrome-contract.md','external/hlsdk-portable/engine/studio.h']+[f'analysis/client-studio-decode/{pre}-{suf}.json'for pre in ['rea','rea-math']for suf in ['evidence','request','verification']]]
e['constants']=[dict(address=hex(a),size=n,value=struct.unpack('<d'if n==8 else '<f',keep(a,n,'numeric constant'))[0])for a,n in [(0x10150ac8,8),(0x1014a310,4),(0x1014c808,8),(0x101517e0,8),(0x101517e8,8),(0x1013e3f0,8),(0x101468e0,8),(0x1013c700,8),(0x1013eec0,8),(0x1013ccf0,4)]]
keep(0x1013e430,16,'four sign-bit XOR masks')
e['controller_dispatch']=dict(targets=[hex(v)for v in struct.unpack('<3I',keep(0x1008c008,12,'controller type dispatch targets'))],indices=list(keep(0x1008c014,32,'controller type1..32 dispatch indices')))
e['literals']=[dict(address='0x101629e0',value=string(0x101629e0))]
e['vtables']=[]
for addr in [0x1014b134,0x101515ec]:
 targets=struct.unpack('<25I',keep(addr,100,'class method slots'))
 e['vtables'].append(dict(address=hex(addr),slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(targets)]))
e['body_range_note']='Quaternion capture includes six alignment NOP bytes [1009150a,10091510) outside the two Ghidra body ranges. Controller dispatch data is retained as raw bytes, not instructions.'
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 6 decoder/math bodies, 3 bounded acos support ranges, constants and dispatch data; static only')
