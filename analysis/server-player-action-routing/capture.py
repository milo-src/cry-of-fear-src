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
primary=['100ead70'];support='100e2380 100e2530 100e01e0 1011a800 100f91b0 1000e1f0'.split()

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
for a in support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'; text=p.read_text(encoding='utf8');e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(p)))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')


def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]


















p=R/'decompiled/server/partial-pass/functions/0x100ead70.c'
e['source_c'].insert(0,dict(entry='0x100ead70',primary=True,scope='scoped refinement: action routing 100ec74d..100ed61e only; not full PostThink',**ref(p)))
capture('100ead70',0x100ec74d,0x100ed61f,'postthink-action-routing')
capture('100ead70',0x100ead70,0x100ead8e,'postthink-this-binding')
e['bounded_primary']=['postthink-action-routing','postthink-this-binding']
e['support_documents']=[ref(R/p)for p in ['decompiled/server/partial-pass/functions/0x100ead70.c', 'analysis/movement/health-stamina.md', 'analysis/movement/health-evidence/capture.json', 'analysis/graphics/music-server-protocol.md', 'analysis/abi/GiveFnptrsToDll.asm', 'external/hlsdk-portable/engine/eiface.h', 'decompiled/server/partial-pass/functions/0x100ea5c0.c', 'decompiled/server/partial-pass/functions/0x100ea600.c', 'analysis/graphics/music-server-state-contract.md', 'analysis/graphics/music-server-state-evidence.json', 'analysis/graphics/music-server-state-stop-early.asm', 'analysis/graphics/music-server-state-stop-late.asm', 'analysis/full-reverse-pass197-verification.json', 'analysis/server-action-weapon/contract.md', 'analysis/server-dual-flare-cleanup/contract.md', 'analysis/graphics/music-server-notes.json', 'analysis/graphics/music-server-state-notes.json', 'analysis/server-player-action-routing/prior-reviews.txt']]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-g43-fire-reload/contract.md','analysis/server-g43-lifecycle/contract.md','analysis/server-item-lifecycle/contract.md','decompiled/server/partial-pass/functions/0x100e7af0.c','external/hlsdk-portable/common/const.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101a9ae4,0x101a8b30]]
e['constants']=[dict(address=hex(a),format='<f',value=struct.unpack('<f',keep(a,4,'float constant'))[0])for a in [0x101a1390,0x101a1380,0x101a1ea0,0x101a1eb8,0x101a9724,0x101a1eec,0x101a1f34,0x101a9728]]
e['vtables']=[];e['rtti']=[]
for vp,slots in [(0x101a4da8,[4,8,0x228]),(0x101a990c,[0x144,0x14c,0x150,0x158,0x1c4])]:
 col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'));e['rtti'].append(dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8)))
 e['vtables'].append(dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in slots]))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
