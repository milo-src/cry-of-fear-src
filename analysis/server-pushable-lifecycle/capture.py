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
primary=['100ad910','100adac0','100acb90','100ace50','100ad850','100ad8b0','100ad7d0','100ad810','100adea0','100ae060','100acb80']
support=['100ad400','100ad5b0','100ad150','1000aba0','101023c0','10018000','10017f30','1011adc0','10117010','10119fe0','1011a030','1013df50','1016b55e']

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
for v,count,expected in [(0x101cb060,71,'.?AVCBreakable@@'),(0x101cb3ec,71,'.?AVCPushable@@')]:
 slots=struct.unpack('<'+'I'*count,keep(v,count*4,'vtable prefix'))
 col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name==expected
 ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
  f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
 e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='prefix through requested consumer slot; not total class vtable extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))
e['save_tables']=[]
for label,addr,count,selected in [('BASE_SELECTED',0x10211760,22,{0x64,0x7c,0x80}),('CBreakable',0x10214528,10,None),('CPushable',0x102145c8,2,None),('ENTVARS_SELECTED',0x1021aae0,102,{0,8,0x50,0x20,0xb8,0xdc,0xe8,0x108,0x10c,0x110,0x120,0x14c,0x150,0x164,0x170,0x178,0x188,0x1a4,0x1a8,0x1d0,0x210})]:
 fields=[]
 for i in range(count):
  at=addr+16*i;f=struct.unpack('<IIIhH',raw(at,16))
  if selected is None or f[2]in selected:
   keep(at,16,label+' descriptor');fields.append(dict(record_va=hex(at),type_id=f[0],name=string(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
 e['save_tables'].append(dict(name=label,address=hex(addr),fields=fields))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101cb17c,0x101cb188,0x101cb194,0x101cb19c,0x101cb1a8,0x101cb1b4,0x101cb1bc,0x101cb1c8,0x101cb1d4,0x101cb1e8,0x101cb1ec,0x101cb1f4,0x101cb1fc,0x101cb208,0x101cb214,0x101cb218,0x101cb508,0x101cb514,0x101cb51c,0x101becdc,0x101a6198]]
ptrs=struct.unpack('<25I',keep(0x102144b8,100,'spawnobject classname pointers'))
e['spawn_objects']=[]
for i,a in enumerate(ptrs):
 if not a:e['spawn_objects'].append(dict(index=i,pointer=hex(a),name=None));continue
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 x=keep(a,n+1,'spawnobject raw classname')
 e['spawn_objects'].append(dict(index=i,pointer=hex(a),name=x[:-1].decode('cp1251'),encoding='cp1251 display; raw bytes authoritative',bytes_hex=x.hex(),address=hex(a)))
e['constants']=[dict(address=hex(a),bytes_hex=keep(a,n,label).hex(),label=label,value=struct.unpack('<d'if n==8 else '<f',raw(a,n))[0])for a,n,label in [(0x101a1dd8,4,'eye center factor'),(0x101a1390,4,'origin lift'),(0x101cb530,4,'friction maximum'),(0x101afecc,4,'speed origin'),(0x101cb528,8,'buoyancy scale')]]
e['reference_vector']=dict(address='0x10222f34',scope='Runtime global in virtual-only section tail; no file bytes or immutable-zero assertion',sections=pe['sections'])
header=R/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x10222f50,0x10222f5c,0x10222fb8,0x10222ff4,0x10223054]]
for p in ['analysis/server-gib-shooter-lifecycle/contract.md','analysis/server-gib-collision/contract.md','analysis/server-serializer/contract.md','analysis/server-calculation-resolvers/contract.md','analysis/server-mapcycle/contract.md','analysis/server-parent-tree/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/cbase.h','analysis/full-reverse-pass62-verification.json','analysis/server-pushable-foundation/contract.md']:e['support_documents'].append(ref(R/p))

e['limits']=['Eleven breakable/pushable lifecycle bodies; damage/death/respawn callbacks and engine physics remain separate.', 'Support captures add no REVIEW; static only, no game or runtime-equivalence claim.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
