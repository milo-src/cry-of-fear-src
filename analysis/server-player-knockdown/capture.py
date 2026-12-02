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
primary=['100e9eb0','100ead70'];support=['1000f390','10013560']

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

for a in ['100e9eb0']+support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c';t=p.read_text(encoding='utf8')
 e['source_c'].append(dict(entry='0x'+a,primary=a in primary,scope='full native body',**ref(p)))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',t)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')
p=R/'decompiled/server/partial-pass/functions/0x100ead70.c'
e['source_c'].append(dict(entry='0x100ead70',primary=True,scope='scoped refinement: knockdown, recovery and pending-item restore only; full PostThink remains partial',**ref(p)))
for lo,hi,label in [(0x100ebe0c,0x100ec218,'postthink-fall-land-lie'),(0x100ee393,0x100ee5ed,'postthink-getup'),(0x100edfb4,0x100ee068,'postthink-pending-item'),(0x100ead70,0x100ead8e,'postthink-this-binding'),(0x100ec647,0x100ec6a9,'postthink-underwater-pain-reset')]:
 capture('100ead70',lo,hi,label)
e['bounded_primary']=['postthink-fall-land-lie','postthink-getup','postthink-pending-item','postthink-this-binding','postthink-underwater-pain-reset']
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]
prior=(O/'prior-reviews.txt').read_text(encoding='utf8')
docs=re.findall(r'^  Основание: (.+)$',prior,re.M)+[
 'analysis/full-reverse-pass198-verification.json','analysis/server-player-knockdown/prior-reviews.txt',
 'analysis/server-player-action-routing/notes.json','analysis/server-player-action-routing/contract.md',
 'analysis/server-punch-resolution/contract.md','analysis/server-punch-resolution/evidence.json',
 'analysis/server-player-animation-selector/contract.md','analysis/server-player-animation-selector/evidence.json',
 'analysis/server-player-animation-request/contract.md',
 'analysis/server-taller-combat/contract.md','analysis/server-taller-combat/evidence.json',
 'analysis/server-glock-suicide-taclight/contract.md','analysis/server-animation-state/contract.md',
 'analysis/network/usermessage-registry.json','external/hlsdk-portable/engine/progdefs.h',
 'analysis/graphics/music-server-notes.json','analysis/graphics/music-server-state-notes.json'
]
e['support_documents']=[ref(R/p)for p in dict.fromkeys(docs)]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101db3e8,0x101db1f0,0x101db3f4,0x101db408,0x101bc1fc,0x101a9ae4,0x101a8ec0,0x101a8ee4,0x101a8f08]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack(f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x101a1380,'<f'),(0x101a1370,'<f'),(0x101a1dd8,'<f'),(0x101a1ea0,'<f'),(0x101a9724,'<f'),(0x101a1ef4,'<f')]]
e['sound_tables']=[]
for a,n,label in [(0x10217e78,16,'Simon pain'),(0x10217f08,10,'multiplayer police pain'),(0x10217f6c,8,'doctor pain')]:
 ptrs=struct.unpack('<'+'I'*n,keep(a,4*n,label+' pointers'))
 e['sound_tables'].append(dict(address=hex(a),count=n,label=label,entries=[dict(index=i,address=hex(p),sample=string(p))for i,p in enumerate(ptrs)]))
e['vtables']=[]
for vp,slots in [(0x101a4da8,[0xbc])]:
 e['vtables'].append(dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in slots]))
old=json.loads((R/'analysis/server-player-animation-selector/evidence.json').read_text(encoding='utf8'))
e['save_tables']=[]
for t in old['save_tables']:
 chosen=[]
 for i,f in enumerate(t['fields']):
  if (t['name'],f['name']) in [('PLAYER','m_bWaitingToFall'),('ENTVARS','punchangle'),('ENTVARS','v_angle'),('ENTVARS','fuser1'),('ENTVARS','fuser3'),('ENTVARS','vuser1'),('ENTVARS','vuser4')]:
   a=int(t['address'],16)+16*i
   ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'native field descriptor'))
   assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
   assert string(nm)==f['name']
   chosen.append(dict(**f,record_va=hex(a)))
 if chosen:e['save_tables'].append(dict(name=t['name'],address=t['address'],fields=chosen))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured full pain helper, 2 support bodies and 5 scoped PostThink ranges; no target execution')
