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
primary=['1005a2c0','1005a380','1005b2c0','1005bd30','1005bda0','1005bdf0'];support=['1001dad0']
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

e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass164-verification.json','analysis/server-fullpack/contract.md','analysis/server-clientdata/contract.md','analysis/server-multiplayer-flow/contract.md','analysis/server-player-equipment/contract.md','analysis/server-item-pickup/contract.md','analysis/server-ammo-lifecycle/contract.md','analysis/server-inventory-drop/evidence.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/cdll_int.h']]
e['vtables']=[]
for v,slots in [(0x101b4614,[0x2c,0x30,0x118,0x11c]),(0x101b4288,[0x118])]:
 col=struct.unpack('<I',keep(v-4,4,'RTTI pointer'))[0]
 td=struct.unpack('<5I',keep(col,20,'RTTI complete object locator'))[3]
 name=string(td+8)
 e['vtables'].append(dict(address=hex(v),rtti=name,slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(v+off,4,'vtable slot'))[0]))for off in slots]))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101b4734,0x101ab53c,0x101af530,0x101b4750]]
for lo,hi,label in [(0x1005a320,0x1005a37c,'weapon-factory'),(0x1005c3a0,0x1005c3a5,'ammo-export'),(0x1005c3b0,0x1005c3b5,'weapon-export')]:capture('support',lo,hi,label)
# Export table records establishing the named thunks, independently checked in verify.py.
nt=struct.unpack_from('<I',b,60)[0];ex=base+struct.unpack_from('<I',b,nt+120)[0]
d=struct.unpack('<IIHHIIIIIII',keep(ex,40,'export directory'));e['exports']=[]
for i in range(d[7]):
 np=base+struct.unpack('<I',raw(base+d[9]+4*i,4))[0]
 n=0
 while raw(np+n,1)!=b'\0':n+=1
 name=raw(np,n).decode()
 if name in ['ammo_mp5','weapon_mp5']:
  keep(base+d[9]+4*i,4,'export name pointer');string(np)
  ix=struct.unpack('<H',keep(base+d[10]+2*i,2,'export ordinal index'))[0]
  dest=base+struct.unpack('<I',keep(base+d[8]+4*ix,4,'export function RVA'))[0]
  e['exports'].append(dict(name=name,address=hex(dest),ordinal=d[5]+ix))

CB=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll');cb=CB.read_bytes();assert sha(cb)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
cp=pe_metadata(cb);cbase=int(cp['image_base'],16)
def craw(a,n):
 for sec in cp['sections']:
  d=a-cbase-int(sec['rva'],16)
  if 0<=d and d+n<=sec['raw_size']:return cb[sec['raw_offset']+d:sec['raw_offset']+d+n]
 raise ValueError(hex(a))
e['client_support']=dict(binary=CB.as_posix(),sha256=sha(cb),sources=[ref(R/p)for p in ['decompiled/client/captures/graphics-client-first/007-pseudocode.c','decompiled/client/captures/movement-client-pass1/000-pseudocode.c']],ranges=[],raw=[],scope='Native role updater and two group predicates, bounded startup and CreateMove stores; no new client C or REVIEW')
for lo,hi,label in [(0x1006d402,0x1006d412,'role-command-registration'),(0x1006e210,0x1006e2da,'role-refresh'),(0x1006f090,0x1006f103,'donator-group'),(0x1006f110,0x1006f183,'mapper-group'),(0x1007a272,0x1007a2b5,'startup-role-gates'),(0x1007a41f,0x1007a4b8,'startup-role-result'),(0x1007a880,0x1007a898,'create-move-arguments'),(0x1007acaa,0x1007acd8,'create-move-role-stores')]:
 text=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(CB)],text=True)
 p=O/(label+'.asm');p.write_text(text,encoding='utf8',newline='\n');pos=lo
 for line in text.splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and craw(at,len(bs))==bs;pos+=len(bs)
 assert pos==hi,(label,hex(pos),hex(hi))
 e['client_support']['ranges'].append(dict(start=hex(lo),end_exclusive=hex(hi),**ref(p),binary_range_sha256=sha(craw(lo,hi-lo))))
for a,n,label in [(0x1014ed98,16,'role override double constants'),(0x1014eae4,16,'role command name')]:
 x=craw(a,n);e['client_support']['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label))
# Import names: parse the IAT correspondence without executing SteamAPI.
cnt=struct.unpack_from('<I',cb,60)[0];imprva=struct.unpack_from('<I',cb,cnt+128)[0]
e['client_support']['imports']=[];cur=cbase+imprva
while any(craw(cur,20)):
 oft,stamp,chain,nm,ft=struct.unpack('<5I',craw(cur,20));j=0
 while (value:=struct.unpack('<I',craw(cbase+(oft or ft)+4*j,4))[0]):
  slot=cbase+ft+4*j
  if slot in [0x1013a314,0x1013a318]:
   assert value<0x80000000
   a=cbase+value+2;n=0
   while craw(a+n,1)!=b'\0':n+=1
   for addr,size in [(cur,20),(cbase+(oft or ft)+4*j,4),(a,n+1)]:e['client_support']['raw'].append(dict(address=hex(addr),bytes_hex=craw(addr,size).hex(),label='Steam import identity'))
   e['client_support']['imports'].append(dict(slot=hex(slot),name=craw(a,n).decode()))
  j+=1
 cur+=20
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured six MP5/ammo bodies, RTTI/export bindings and client/server role bridge; static only')

