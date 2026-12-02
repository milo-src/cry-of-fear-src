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
primary='10027a20 10027ac0 10027b60 1007d860 1007db20 1007dbe0 1007dc10 1007dc50 1007dcb0 1007dd30 1007dfe0'.split();support=['10017ba0','10017740','10017950','10017780','100177a0','100125e0','10119de0','1000e7c0']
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






e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass152-verification.json','analysis/server-inventory-drop/evidence.json','analysis/server-player-death-entry/contract.md','analysis/server-player-multiplayer-death/contract.md','analysis/server-handles/contract.md','analysis/server-client-effects/contract.md','analysis/server-event-effects/contract.md','analysis/server-inventory-removal/contract.md','analysis/server-monster-initialization/contract.md','analysis/server-monster-events/contract.md','analysis/server-studio-events/contract.md','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md','analysis/server-monster-melee-geometry/contract.md','analysis/server-entity-restore-cache/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/studio.h','external/hlsdk-portable/engine/progdefs.h']]
keep(0x101abcb8,0x244,'ThirdPersonInteraction COL and vtable prefix')
keep(0x101f96d4,20,'ThirdPersonInteraction COL')
keep(0x1021cc2c,8+len('.?AVCThirdPersonInteraction@@')+1,'ThirdPersonInteraction type descriptor')
e['save_tables']=[]
fields=[]
for i in range(3):
 va=0x10212f90+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'ThirdPersonInteraction descriptor'))
 fields.append(dict(record_va=hex(va),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
e['save_tables'].append(dict(name='CThirdPersonInteraction',address='0x10212f90',fields=fields))
init=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'))
e['field_descriptors']=[]
for t in init['save_tables']:
 for i,f in enumerate(t['fields']):
  if (t['name']=='PLAYER'and int(f['offset'],16)in[0x5b4,0x1f29])or(t['name']=='ENTVARS'and int(f['offset'],16)in[0x114,0x1d8,0x274])or(t['name']=='MONSTER'and int(f['offset'],16)==0xfc):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'))
   assert string(nm)==f['name'];e['field_descriptors'].append(dict(record_va=hex(va),**f))

keep(0x101aba70,0x244,'ChainsawBoss COL and vtable prefix')
keep(0x101f9678,20,'ChainsawBoss COL')
keep(0x1021cc10,8+len('.?AVCChainsawBoss@@')+1,'ChainsawBoss type descriptor')
e['sound_arrays']=[]
for addr,n in [(0x10212010,2),(0x10212038,1)]:
 ptrs=struct.unpack('<'+'I'*n,keep(addr,4*n,'sound pointer table'))
 e['sound_arrays'].append(dict(address=hex(addr),pointers=[hex(x)for x in ptrs],names=[string(x)for x in ptrs]))
va=0x10211178+4*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'CBaseAnimating sequence-loop descriptor'))
e['field_descriptors'].append(dict(record_va=hex(va),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
model=B.parents[1]/'models/chainsawguy2.mdl';mb=model.read_bytes()
n,off=struct.unpack_from('<ii',mb,164);assert mb[:8]==b'IDST\x0a\0\0\0'and n==2
assert struct.unpack_from('<i',mb,72)[0]==len(mb)
e['model_asset']=dict(path=model.as_posix(),sha256=sha(mb),size=len(mb),header_hex=mb[:244].hex(),sequence_count=n,sequences=[])
for i in range(n):
 a=off+176*i;r=mb[a:a+176];assert len(r)==176
 ne,ei=struct.unpack_from('<ii',r,48);events=[]
 for j in range(ne):
  event=mb[ei+76*j:ei+76*(j+1)];assert len(event)==76
  frame,code,typ=struct.unpack_from('<iii',event)
  events.append(dict(index=j,offset=ei+76*j,record_hex=event.hex(),frame=frame,code=code,type=typ,options=event[12:].split(b'\0')[0].decode()))
 e['model_asset']['sequences'].append(dict(index=i,offset=a,record_hex=r.hex(),name=r[:32].split(b'\0')[0].decode(),fps=struct.unpack_from('<f',r,32)[0],flags=struct.unpack_from('<i',r,36)[0],frames=struct.unpack_from('<i',r,56)[0],events=events))
e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),4 if m[1]=='DWORD'else 8,'native constant operand')
 for a in [int(v,16)for v in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  if a in seen:continue
  seen.add(a);v=raw(a,256).split(b'\0',1)[0]
  if v and all(c in (9,10,13)or 32<=c<127 for c in v):e['literals'].append(dict(address=hex(a),value=string(a)))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))


(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 11 new primary')
