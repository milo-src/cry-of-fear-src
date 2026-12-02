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
primary='100af610 100c8a20 100f14c0'.split();support='100f39e0 1011a030 100ea5c0'.split()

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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass176-verification.json','analysis/server-player-spawn-selection/contract.md','analysis/server-player-spawn-selection/evidence.json','analysis/server-inventory-drop/evidence.json','analysis/server-rules-bootstrap/contract.md','analysis/server-postrestore-placement/contract.md','analysis/server-targets/contract.md','analysis/server-monster-initialization/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/movement/health-stamina.md','analysis/graphics/music-server-protocol.md','decompiled/server/partial-pass/functions/0x100ea5c0.c','analysis/graphics/music-server-state-contract.md','analysis/graphics/music-server-state-evidence.json','analysis/graphics/music-server-state-restore.asm','decompiled/server/partial-pass/functions/0x10117010.c','decompiled/server/partial-pass/functions/0x10116c50.c','analysis/graphics/music-server-notes.json','analysis/graphics/music-server-state-notes.json']]
def dword(a,label):return struct.unpack('<I',keep(a,4,label))[0]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-monster-state/contract.md','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/cbase.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101db5e4,0x101db5f4,0x101db584,0x101be9f4,0x101a1234,0x101a1d74,0x101a1470,0x101cb728,0x101cb740,0x101cb754,0x101a1c8c,0x101a1c90,0x101a1c94,0x101a1d78,0x101db604]]
e['origin_z_increment']=dict(address='0x101a1390',value=struct.unpack('<f',keep(0x101a1390,4,'spawn Z increment'))[0])
e['vtables']=[dict(address=hex(a),slots=[dict(offset=hex(o),target=hex(dword(a+o,'vtable slot')))for o in offs])for a,offs in [(0x101de3b0,[0x20,0x60]),(0x101d608c,[0x20,0x60]),(0x101a4da8,[0x3c])]]
e['rtti']=[]
for addr in [0x101de3b0,0x101d608c,0x101a4da8]:
 col=dword(addr-4,'RTTI COL ptr');cf=struct.unpack('<IIIII',keep(col,20,'RTTI COL'));ty=cf[3];hier=cf[4];hd=struct.unpack('<IIII',keep(hier,16,'hierarchy'));assert hd[2]<16
 rr=dict(vptr=hex(addr),col=hex(col),type=hex(ty),name=string(ty+8),hierarchy=hex(hier),bases=[])
 for i in range(hd[2]):
  bd=dword(hd[3]+4*i,'base descriptor ptr');a,n,m,p,v,flags=struct.unpack('<IIiiiI',keep(bd,24,'base descriptor'));rr['bases'].append(dict(descriptor=hex(bd),name=string(a+8),mdisp=m,pdisp=p,vdisp=v,attributes=flags))
 e['rtti'].append(rr)
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ENTVARS':[0x8,0x20,0x50,0x68,0x74,0xa0,0xb4,0x1cc,0x1a8],'MONSTER':[0x31c],'PLAYER':[0x24ec,0x2310,0x2318,0x231c,0x2320,0x2334,0x618,0x614,0x43c,0x438]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
keep(0x10217fe8,207*16,'complete PLAYER descriptor range read by Restore')
e['player_reader_table']=dict(address='0x10217fe8',count=207,record_size=16,has_pending2314=any(int(f['offset'],16)==0x2314 for t in fields['save_tables']if t['name']=='PLAYER'for f in t['fields']))
sec=next(s for s in pe['sections']if int(s['rva'],16)+base<=0x10222f34 and 0x10222f34+12<=int(s['rva'],16)+base+s['virtual_size'])
assert 0x10222f34>=base+int(sec['rva'],16)+sec['raw_size']
e['zero_fill_storage']=[dict(address='0x10222f34',size=12,file_backed=False,section=sec)]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured player placement/Restore, preserving prior evidence and legacy note snapshots')
