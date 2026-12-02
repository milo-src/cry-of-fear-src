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
primary='100279b0 10026b90 10027280 100279a0'.split()
support='1000faa0 1011f5d0 1000f390 100fc9f0 10119320 1011a800 101186b0 10101ff0 1013f5f0 100e01e0 100880a0 100882c0 10013ef0 1008bc50 100e5fc0 100b4aa0'.split()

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
 return keep(a,n+1,'literal').decode('ascii')[:-1]

e['vtables']=[]
for v,count,expected in [(0x101ab67c,128,'.?AVCCamera@@'),(0x101a41ec,71,'.?AVCCameraSpot@@'),(0x101a4da8,139,'.?AVCBasePlayer@@'),(0x101ce36c,139,'.?AVCGenericMonster@@')]:
 slots=struct.unpack('<'+'I'*count,keep(v,count*4,'vtable prefix'))
 col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name==expected
 ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
  f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
 e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='prefix through requested consumer slot; not total class vtable extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))






e['save_tables']=[]
for name,addr,count,wanted in [('ENTVARS_SELECTED',0x1021aae0,102,{0,8,0x74,0x178,0x1a4,0x1cc,0x21c}),('ITEM_SELECTED',0x1021b188,26,{0x128,0x160}),('WEAPON_SELECTED',0x1021b328,27,{0x1cc,0x1d0,0x1d8})]:
 fields=[]
 for i in range(count):
  at=addr+16*i;f=struct.unpack('<IIIhH',raw(at,16))
  if f[2]in wanted:
   keep(at,16,name+' descriptor');fields.append(dict(record_va=hex(at),type_id=f[0],name=string(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101ab8f8,0x101ab8d8,0x101ab918,0x101a60d8,0x101dace8,0x101db01c]]
e['constants']=[dict(address='0x101ab92c',value=struct.unpack('<f',keep(0x101ab92c,4,'photo ray range'))[0])]
nt=struct.unpack_from('<I',b,60)[0];exrva,exsize=struct.unpack_from('<II',b,nt+24+96)
header=struct.unpack('<IIHHIIIIIII',keep(base+exrva,40,'export directory'))
ordbase,nfunc,nname,funcs,names,ords=header[5:]
def cstr(a):
 out=bytearray()
 while raw(a+len(out),1)!=b'\0':out+=raw(a+len(out),1);assert len(out)<2048
 return out.decode('ascii')
e['exports']=[]
for i in range(nname):
 np=struct.unpack('<I',raw(base+names+i*4,4))[0];name=cstr(base+np)
 if name in ['weapon_camera','camera_spot']:
  oi=struct.unpack('<H',keep(base+ords+i*2,2,'export ordinal index'))[0]
  frva=struct.unpack('<I',keep(base+funcs+oi*4,4,'export function RVA'))[0]
  keep(base+names+i*4,4,'export name pointer');string(base+np)
  assert not exrva<=frva<exrva+exsize
  e['exports'].append(dict(name=name,ordinal=ordbase+oi,index=oi,name_index=i,target=hex(base+frva),name_va=hex(base+np),eat_slot=hex(base+funcs+oi*4),ordinal_slot=hex(base+ords+i*2),name_slot=hex(base+names+i*4)))
assert len(e['exports'])==2
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f9c,0x10223044,0x10223000,0x1022301c,0x10223008,0x10223004,0x10223070,0x10223074,0x10222f94,0x10222fc4,0x10222f88,0x10223060]]
e['support_documents']=[ref(R/p)for p in ['analysis/server-scene-brushes/contract.md','analysis/server-monster-damage/contract.md','analysis/server-glock-actions/contract.md','analysis/server-glock-attacks/contract.md','analysis/server-monster-melee-geometry/contract.md','analysis/server-entity-damage-visibility/contract.md','analysis/server-targets/contract.md','analysis/network/usermessage-registry.md','analysis/graphics/camera-capture-contract.md','analysis/graphics/engine-wire-contract.md','analysis/full-reverse-pass78-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
e['limits']=['Static CCamera PrimaryAttack and factories/alias; remaining concrete lifecycle and movement animation callbacks not closed by this packet. No runtime visual or freeze parity claimed.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
