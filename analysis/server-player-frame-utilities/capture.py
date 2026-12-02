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
primary='100e2a30 100e3010 100e4bf0 100e4e50 100e4ef0 100e5000 100e52a0 100d9f60 100f4a90 100fa150'.split();support='101186b0 100dc080'.split()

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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass174-verification.json','analysis/server-real-camera/contract.md','analysis/server-inventory-drop/evidence.json','analysis/player-role-mp5/contract.md','analysis/server-multiplayer-flow/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/dlls/weapons.h']]

for a,lo,hi in [('10018d60',0x1001b7dd,0x1001b811),('100df180',0x100df4c4,0x100df4ea),('100ef2d0',0x100f0204,0x100f0221),('100e08b0',0x100e08b0,0x100e08f7)]:
 e['source_c'].append(dict(entry='0x'+a,primary=False,scope='caller window only; full C retained as context',**ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c')))
 capture(a,lo,hi,a+'-caller');e['ranges'][-1]['scope']='bounded caller window, not complete caller'
e['support_documents'] += [ref(R/p)for p in ['analysis/server-monster-hearing/contract.md','analysis/server-monster-initialization/contract.md','analysis/server-alias-state/contract.md','analysis/server-targets/contract.md','analysis/server-real-camera/1000e9b0-0.asm','analysis/server-real-camera/1000f530-0.asm','analysis/server-mp5-precache-reload/contract.md']]
def dword(a,label):return struct.unpack('<I',keep(a,4,label))[0]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101dbfac,0x101a8b88,0x101adcb8,0x101db538,0x101a8464,0x101dbfb4]]
e['id_switch']=dict(index_base=1,index_max=13,selector_address='0x100e4c20',selectors=list(keep(0x100e4c20,13,'weapon ID selector bytes')),target_address='0x100e4c18',targets=[hex(x)for x in struct.unpack('<II',keep(0x100e4c18,8,'weapon ID branch targets'))])
e['pose_names']=[dict(index=i,address=hex(dword(0x10218cd8+4*i,'pose name pointer')),value=string(struct.unpack('<I',raw(0x10218cd8+4*i,4))[0]))for i in range(4)]
e['vtables']=[dict(address=hex(addr),slots=[dict(offset=hex(o),target=hex(dword(addr+o,'vtable slot')))for o in offsets])for addr,offsets in [(0x101a4da8,[0x10c]),(0x101dbd68,[0x2c,0x30,0x34,0x38,0x3c,0x58,0x5c,0x140])]]
e['rtti']=[]
for addr in [0x101a4da8,0x101dbd68]:
 col=dword(addr-4,'RTTI COL ptr');cf=struct.unpack('<IIIII',keep(col,20,'RTTI COL'));ty=cf[3];hier=cf[4];hd=struct.unpack('<IIII',keep(hier,16,'hierarchy'));assert hd[2]<16
 rr=dict(vptr=hex(addr),col=hex(col),type=hex(ty),name=string(ty+8),hierarchy=hex(hier),bases=[])
 for i in range(hd[2]):
  bd=dword(hd[3]+4*i,'base descriptor ptr');a,n,m,p,v,flags=struct.unpack('<IIiiiI',keep(bd,24,'base descriptor'));rr['bases'].append(dict(descriptor=hex(bd),name=string(a+8),mdisp=m,pdisp=p,vdisp=v,attributes=flags))
 e['rtti'].append(rr)
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ENTVARS':[0x8,0xb0,0x114,0x118,0x12c,0x164],'PLAYER':[0x229c,0x252c],'MONSTER':[0x308,0x31c]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
nt=struct.unpack_from('<I',b,60)[0];imp_rva,imp_size=struct.unpack_from('<II',b,nt+128);e['imports']=[]
for di in range(imp_size//20):
 da=base+imp_rva+di*20;desc=struct.unpack('<5I',raw(da,20))
 if not any(desc):break
 oft,stamp,chain,nm,iat=desc;j=(0x101a11ac-(base+iat))//4
 if j<0:continue
 for k in range(j+1):
  val=struct.unpack('<I',raw(base+(oft or iat)+k*4,4))[0]
  if val==0:break
 else:
  keep(da,20,'PE import descriptor');keep(base+(oft or iat)+j*4,4,'selected lookup thunk');keep(0x101a11ac,4,'SteamFriends initial IAT');keep(base+val,2,'import hint')
  e['imports'].append(dict(iat='0x101a11ac',library=string(base+nm),name=string(base+val+2)))
assert e['imports']==[dict(iat='0x101a11ac',library='steam_api.dll',name='SteamFriends')]
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured player frame/control utilities')
