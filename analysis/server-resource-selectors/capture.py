"""Capture original PE bytes; never load or execute the DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b);base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary={'101168b0':0x101168ec,'10116940':0x1011695a,'10116960':0x10116982,'101169e0':0x101169fa,'10116a00':0x10116a22}
support={'10116990':0x101169de,'10116a30':0x10116a3a,'10016070':0x1001649f,'10115680':0x101159e6}
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=list(primary),source_c=[],ranges=[],raw=[],support_documents=[])
for a,hi in {**primary,**support}.items():
 lo=int(a,16);p=O/(a+'.asm')
 asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(B)],text=True)
 p.write_text(asm,encoding='utf8',newline='\n');pos=lo
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16);q=bytes.fromhex(m[2]);assert at==pos and raw(at,len(q))==q;pos+=len(q)
 assert pos==hi
 e['ranges'].append(dict(entry='0x'+a,primary=a in primary,start=hex(lo),end_exclusive=hex(hi),**ref(p),binary_range_sha256=sha(raw(lo,hi-lo))))
 if a in primary:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c')))
 else:e['support_documents'].append(ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c'))
def keep(a,n,label):
 q=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=q.hex(),label=label));return q
e['switch_table']=[hex(a)for a in struct.unpack('<7I',keep(0x101168ec,28,'seven unsigned use-type selectors'))]
keep(0x100164a0,16,'support env_state state table, not a USE_TYPE table')
e['literals']={}
for a in [0x101e5864,0x101e586c,0x101e5874,0x101e5880,0x101e588c,0x101e5894,0x101e573c]:
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<1024
 e['literals'][hex(a)]=keep(a,n+1,'read-only literal').decode('ascii')[:-1]
e['support_documents'] += [ref(R/p)for p in ['analysis/full-reverse-pass261-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/cbase.h','analysis/server-world-bootstrap/contract.md','analysis/server-queue-a/contract-extra.md','analysis/server-wheelchair-browning/contract.md','analysis/server-crab/contract.md']]
e['support_documents'] += [ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-resources.md','audit-use-type.md','fixtures.md','fixtures.py']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured five primary bodies (180 bytes), four support bodies, use-type table and literals; static only')
