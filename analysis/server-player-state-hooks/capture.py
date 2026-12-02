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
primary='100f1940 100f0520 100dd970 100f6950 100db090 100db0a0 100f6510 100df690 100f5eb0'.split();support='1011b640 100dfe60 100db130'.split()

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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass177-verification.json','analysis/server-player-placement-restore/contract.md','analysis/server-inventory-drop/evidence.json','analysis/server-item-rules/contract.md','analysis/server-graph-lifecycle/contract.md','analysis/server-graph-lifecycle/100ccde0.asm','analysis/server-serializer/contract.md','analysis/server-monster-state/contract.md','analysis/server-postrestore-placement/contract.md','analysis/graphics/music-server-state-contract.md','analysis/graphics/music-server-state-evidence.json','analysis/graphics/music-server-state-save.asm','analysis/graphics/music-server-state-notes.json','decompiled/server/partial-pass/functions/0x1011adc0.c','decompiled/server/partial-pass/functions/0x1011b320.c','decompiled/server/partial-pass/functions/0x1011b190.c','decompiled/server/partial-pass/functions/0x10116420.c','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/dlls/player.h']]
def dword(a,label):return struct.unpack('<I',keep(a,4,label))[0]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-radius-damage/contract.md','analysis/network/usermessage-registry.md','external/hlsdk-portable/dlls/monsters.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101db5ac,0x101db5cc,0x101db5e4,0x101db5ec,0x101a2496]]
ammo=[(0x101db140,0x8c),(0x101db144,0x90),(0x101db150,0xa8),(0x101db148,0x94),(0x101b91e0,0x98),(0x101db164,0x9c),(0x101db15c,0xa0),(0x101db1a0,0xa4),(0x101db1a8,0xac),(0x101db1ac,0xb0),(0x101db1b4,0xb4),(0x101db1b8,0xb8),(0x101db1c0,0xbc),(0x101db1c4,0xc0)]
e['ammo_cache']=[dict(address=hex(a),name=string(a),player_offset=hex(o))for a,o in ammo]
e['hitgroup_switch']=[hex(x)for x in struct.unpack('<9I',keep(0x100f6a10,36,'hitgroup1..9 jump targets'))]
keep(0x101a1370,4,'TraceAttack takedamage comparison zero')
slots=[0x30,0x38,0x50,0x60,0x84,0x88,0xd8,0xf8]
e['vtables']=[dict(address='0x101a4da8',slots=[dict(offset=hex(o),target=hex(dword(0x101a4da8+o,'player virtual slot')))for o in slots])]
col=dword(0x101a4da4,'RTTI COL ptr');cf=struct.unpack('<IIIII',keep(col,20,'RTTI COL'));ty=cf[3];hier=cf[4];hd=struct.unpack('<IIII',keep(hier,16,'hierarchy'));assert hd[2]<16
rr=dict(vptr='0x101a4da8',col=hex(col),type=hex(ty),name=string(ty+8),hierarchy=hex(hier),bases=[])
for i in range(hd[2]):
 bd=dword(hd[3]+4*i,'base descriptor ptr');a,n,m,p,v,flags=struct.unpack('<IIiiiI',keep(bd,24,'base descriptor'));rr['bases'].append(dict(descriptor=hex(bd),name=string(a+8),mdisp=m,pdisp=p,vdisp=v,attributes=flags))
e['rtti']=[rr]
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ENTVARS':[0x170,0x214],'BASE':[o for a,o in ammo],'MONSTER':[0x21c,0x30c],'PLAYER':[0x1ea4,0x24a0,0x24a8,0x24c8,0x1f18,0x24fc,0x24d4,0x2318,0x2320,0x2330,0x2810,0x24f4,0x280c,0x24cc,0x4c8,0x2668,0x22e4,0x2540]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
keep(0x10217fe8,207*16,'PLAYER table used by Save')
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured player hooks, TraceAttack switch, Save and ammo mirror')
