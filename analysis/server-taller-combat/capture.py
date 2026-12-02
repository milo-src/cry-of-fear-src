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
primary='1007b7b0 1007b810 1007b870 1007b8d0 1007b8e0 1007b8f0 1007b910 1007b970 1007be10 1007be20 1007bf90 1007c000 1007c0a0 1007c1f0 1007c230 1007c380 1007c3d0 10119240 1011a860'.split();support=['100f91b0','10119320','1011a7e0']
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








e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass154-verification.json','analysis/server-sawer-combat/contract.md','analysis/server-monster-melee-geometry/contract.md','analysis/server-monster-melee-geometry/evidence.json','analysis/server-monster-damage/contract.md','analysis/server-monster-death/contract.md','analysis/server-monster-events/contract.md','analysis/server-monster-state/contract.md','analysis/server-monster-initialization/contract.md','analysis/server-weapon-melee/contract.md','analysis/server-skill-refresh/contract.md','analysis/server-inventory-drop/evidence.json','analysis/server-scripted-player-kill/contract.md','analysis/server-player-death-entry/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/studio.h']]
keep(0x101bbf70,0x244,'CTaller COL/vtable prefix')
keep(0x101fc17c,20,'CTaller COL')
keep(0x1021dbc0,8+len('.?AVCTaller@@')+1,'CTaller type descriptor')
e['sound_arrays']=[]
for addr in range(0x10212ef4,0x10212f10,4):
 ptr=struct.unpack('<I',keep(addr,4,'sound pointer'))[0]
 e['sound_arrays'].append(dict(address=hex(addr),pointers=[hex(ptr)],names=[string(ptr)]))
init=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'))
wanted={'ENTVARS':[0x8,0x20,0x50,0x68,0xb0,0xf4,0x164,0x178,0x260,0x280], 'MONSTER':[0x180,0x184,0x1fc,0x208,0x214,0x218,0x224,0x228,0x2ec,0x304,0x350], 'PLAYER':[0x3a8,0x4f4,0x500,0x50c,0x5b4]}
e['field_descriptors']=[]
for t in init['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'))
   assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
a='100af810';p=R/f'decompiled/server/partial-pass/functions/0x{a}.c';e['source_c'].append(dict(entry='0x'+a,primary=False,scope='two bounded skill writes only',**ref(p)))
capture(a,0x100afa5e,0x100afa7e,'skill-taller-writes')
model=B.parents[1]/'models/taller.mdl';mb=model.read_bytes()
n,off=struct.unpack_from('<ii',mb,164);assert mb[:8]==b'IDST\x0a\0\0\0'
e['model_asset']=dict(path=model.as_posix(),sha256=sha(mb),size=len(mb),header_hex=mb[:244].hex(),sequence_count=n,sequences=[],hitboxes=[])
for i in range(n):
 a=off+176*i;r=mb[a:a+176];assert len(r)==176
 ne,ei=struct.unpack_from('<ii',r,48);events=[]
 for j in range(ne):
  er=mb[ei+76*j:ei+76*(j+1)];assert len(er)==76
  frame,code,typ=struct.unpack_from('<iii',er)
  events.append(dict(index=j,offset=ei+76*j,record_hex=er.hex(),frame=frame,code=code,type=typ,options=er[12:].split(b'\0')[0].decode()))
 e['model_asset']['sequences'].append(dict(index=i,offset=a,record_hex=r.hex(),name=r[:32].split(b'\0')[0].decode(),fps=struct.unpack_from('<f',r,32)[0],flags=struct.unpack_from('<i',r,36)[0],activity=struct.unpack_from('<i',r,40)[0],weight=struct.unpack_from('<i',r,44)[0],frames=struct.unpack_from('<i',r,56)[0],events=events))
nh,ho=struct.unpack_from('<ii',mb,156)
for i in range(nh):
 a=ho+i*32;r=mb[a:a+32];assert len(r)==32
 e['model_asset']['hitboxes'].append(dict(index=i,offset=a,record_hex=r.hex(),bone=struct.unpack_from('<i',r)[0],group=struct.unpack_from('<i',r,4)[0]))

e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD|XMMWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),{'DWORD':4,'QWORD':8,'XMMWORD':16}[m[1]],'native constant operand')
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
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 19 new primary')
