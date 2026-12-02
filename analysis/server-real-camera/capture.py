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
primary='1005c770 1005c7d0 1005c830 1005c850 1005c860 1005c880 1005c890 1005c910 1005c9a0 1005ca00 1005ca80 1005cb20 1005cb30 100e4f80'.split();support='1000e850 1000e9b0 1000e9e0 10119790 1011a030 10017780 10017ba0 1000f530 1000e2e0'.split()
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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass173-verification.json','analysis/server-inventory-drop/evidence.json','analysis/server-animation-state/contract.md','analysis/server-animation-state/evidence.json','analysis/server-mp5-mode-persistence/contract.md','analysis/server-entity-lifecycle/contract.md','external/hlsdk-portable/engine/eiface.h']]

e['support_documents'] += [ref(R/p)for p in ['analysis/server-spraycan/contract.md','external/hlsdk-portable/dlls/cbase.h','analysis/server-mp5-precache-reload/contract.md','analysis/server-mp5-precache-reload/10116990-0.asm','analysis/server-mp5-mode-persistence/10118460-0.asm','analysis/server-mp5-mode-persistence/10118480-0.asm']]
def dword(a,label):return struct.unpack('<I',keep(a,4,label))[0]
e['vtables']=[];e['rtti']=[]
for addr,size in [(0x101b4888,0x120),(0x101b49ac,0x11c)]:
 e['vtables'].append(dict(address=hex(addr),slots=[dict(offset=hex(o),target=hex(dword(addr+o,'vtable slot')))for o in range(0,size,4)]))
 col=dword(addr-4,'RTTI pointer');cf=struct.unpack('<IIIII',keep(col,20,'RTTI COL'));ty=cf[3];hier=cf[4]
 hd=struct.unpack('<IIII',keep(hier,16,'class hierarchy'));assert hd[2]<16
 rr=dict(vptr=hex(addr),col=hex(col),type=hex(ty),name=string(ty+8),hierarchy=hex(hier),bases=[])
 for i in range(hd[2]):
  bd=dword(hd[3]+4*i,'base descriptor pointer');a,n,m,p,v,flags=struct.unpack('<IIiiiI',keep(bd,24,'base descriptor'));rr['bases'].append(dict(descriptor=hex(bd),name=string(a+8),mdisp=m,pdisp=p,vdisp=v,attributes=flags))
 e['rtti'].append(rr)
e['vtables'].append(dict(address='0x101a4da8',slots=[dict(offset=hex(o),target=hex(dword(0x101a4da8+o,'player consumer slot')))for o in [0x25c]]))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101b4ae4,0x101b4b00,0x101b4ac8,0x101e5844,0x101a988c,0x101aa610,0x101b4b0c,0x101b4b3c,0x101b4b5c,0x101a2130]]
e['field_descriptors']=[]
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'))
wanted={'BASE':[0x80],'ENTVARS':[0,0x108,0x10c,0x118,0x12c,0x134,0x1d0,0x1d8,0x258,0x25c,0x260],'MONSTER':[0x308],'PLAYER':[0x2510,0x24dc,0x230c,0x252c],'ITEM':[0x160]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
for i in range(5):
 va=0x10211178+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'CBaseAnimating descriptor'))
 e['field_descriptors'].append(dict(table='ANIMATING',record_va=hex(va),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured real_camera/view_point and player frame consumer')
