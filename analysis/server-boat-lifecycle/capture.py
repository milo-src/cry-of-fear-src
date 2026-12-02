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
primary='10022c30 10022ff0 10023030 10023070 100230d0 100231b0'.split();support='1000ea60 1000eaa0 10116990 10116a30 10119fe0 1011a030 10023130 100fc9f0'.split()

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


def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]




















e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass203-verification.json','analysis/server-boat-boarding/contract.md','analysis/server-boat-motion/contract.md','analysis/server-boat-motion/evidence.json','analysis/server-animation-state/contract.md','analysis/server-player-animation-selector/evidence.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/studio.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-serializer/contract.md','analysis/server-serializer/evidence.json']]
e['literals']=[dict(address=hex(a),value=string(a)) for a in [0x101aa5fc,0x101aa610,0x101aa654,0x101aa668,0x101aa67c,0x101aa6c0,0x101aa6d0,0x101a615c,0x101e573c,0x101a8e8c]]
vp=0x101a7eb8;col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
e['rtti']=[dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8))]
e['vtables']=[dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in [4,8,0x2c,0x30,0x38,0x3c,0x11c]])]
keep(vp,0x128,'bounded vtable scan; no claim about later slots')
e['constants']=[dict(address='0x101a1e18',format='d',value=struct.unpack('<d',keep(0x101a1e18,8,'volume multiplier'))[0])]
e['save_tables']=[]
for name,a,n in [('CBoat',0x10211fc0,4),('CBaseAnimating',0x10211178,5)]:
 fields=[]
 for i in range(n):
  at=a+16*i;ty,nm,off,count,flags=struct.unpack('<IIIhH',keep(at,16,'save field'))
  fields.append(dict(record_va=hex(at),type_id=ty,name=string(nm),offset=hex(off),count=count,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(a),fields=fields))
old=json.loads((R/'analysis/server-player-animation-selector/evidence.json').read_text(encoding='utf8'))
for t in old['save_tables']:
 chosen=[]
 for i,f in enumerate(t['fields']):
  if t['name']=='ENTVARS' and f['name'] in ['classname','targetname','origin','movetype','solid','body','gravity','friction','sequence']:
   a=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'native entvars descriptor'))
   assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
   assert string(nm)==f['name'];chosen.append(dict(**f,record_va=hex(a)))
 if chosen:e['save_tables'].append(dict(name=t['name'],address=t['address'],fields=chosen))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')

print('Captured six CBoat lifecycle functions and eight support bodies')
