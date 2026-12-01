"""Reproducible static evidence; never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2]; O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll'); b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b); base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary=['100b8110','100b81e0','100b8240','1011a590']
support=['10118500','10118590','1011a6c0','1000d450','1000d480','1000d470','100b4aa0','1013dbb3']
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
def capture(a,start,end,label):
 cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
 asm=subprocess.check_output(cmd,text=True); out=O/(label+'.asm');out.write_text(asm,encoding='utf8',newline='\n');pos=start
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16); chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
 assert pos==end
 e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(out),binary_range_sha256=sha(raw(start,end-start))))
for a in primary+support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'; text=p.read_text(encoding='utf8');e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(p)))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')
capture('1016f5ec',0x1016f5ec,0x1016f5ff,'1016f5ec-parser-wrapper')
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('ascii')[:-1]
e['strings']=[dict(address=hex(a),text=string(a)) for a in [0x101d2ba8,0x101d2be0,0x101d2c18,0x101a2d8c]]
# The fallback vector resides beyond raw data. Preserve loader-zero semantics,
# not fabricated file bytes or a claim that runtime contents are constant.
a=0x10222f34
s=next(s for s in pe['sections'] if 0<=a-base-int(s['rva'],16)<max(s['raw_size'],s['virtual_size']))
delta=a-base-int(s['rva'],16);assert delta>=s['raw_size'] and delta+12<=s['virtual_size']
e['fallback_vector']=dict(address=hex(a),size=12,section=s,section_offset=delta,initial_loader_bytes='00'*12,runtime_immutable=False)
e['default_slots']=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(0x101a249c+off,4,'CPointEntity slot'))[0]))for off in [0x18,0x1c,0x20]]
header=R/'external/hlsdk-portable/engine/eiface.h'
names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x1022303c,0x10223060,0x102230b4]]
for p in ['analysis/server-targets/contract.md','analysis/server-entity-defaults/contract.md','analysis/server-pendulum-lifecycle/contract.md','external/hlsdk-portable/engine/eiface.h','analysis/full-reverse-pass44-verification.json']:e['support_documents'].append(ref(R/p))
e['direct_edges']=[]
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s+(e[89](?: [0-9a-f]{2}){4})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at+5+struct.unpack('<i',bs[1:])[0]==int(m[4],16)
   e['direct_edges'].append(dict(source=q['entry'],address=m[1],target='0x'+m[4],bytes_hex=bs.hex(),mnemonic=m[3]))
e['limits']=['Four new primary candidates; catalog not changed by capture.','Support contracts establish inherited names and deeper resolver policy; no fresh full review of every transitive descendant.','No runtime equivalence, resource availability or CRT full parsing grammar claimed.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('PASS 12 saved C / 13 native ranges / 4 primary candidates')
