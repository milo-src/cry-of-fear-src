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
primary=['10091d20','1009ea80','10099670','100975e0','1009b350','1009a8d0','10093e40','100ad010','100ad0b0']
support=['1002a8e0','1008ac80','10116990','10116a30','10102ac0','10102850','10102b80','101021d0','101023c0','1000aba0','1016b55e','10119320']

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
for v,count,expected in [(0x101c11e4,72,'.?AVCGibShooter@@'),(0x101c14d0,72,'.?AVCEnvShooter@@')]:
 slots=struct.unpack('<'+'I'*count,keep(v,count*4,'vtable prefix'))
 col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name==expected
 ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
  f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
 e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='prefix through requested consumer slot; not total class vtable extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))
e['save_tables']=[]
for label,addr,count,selected in [('CBaseDelay',0x10219a68,3,None),('CGibShooter',0x10213ba0,12,None),('ENTVARS_SELECTED',0x1021aae0,102,{0x8,0x20,0x44,0x50,0x1a4,0x1d0})]:
 fields=[]
 for i in range(count):
  at=addr+16*i;f=struct.unpack('<IIIhH',raw(at,16))
  if selected is None or f[2]in selected:
   keep(at,16,label+' descriptor');fields.append(dict(record_va=hex(at),type_id=f[0],name=string(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
 e['save_tables'].append(dict(name=label,address=hex(addr),fields=fields))
capture('1016f5ec',0x1016f5ec,0x1016f5ff,'1016f5ec-numeric-wrapper')
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101c1304,0x101c1310,0x101bec70,0x101bec84,0x101becac,0x101c1348,0x101bfa10,0x101c1328,0x101bfa4c,0x101bfa5c,0x101c1338,0x101bfa78,0x101bfa88,0x101bfa98,0x101bfaa8,0x101bfabc,0x101bece8]]
e['material_switch']=dict(address='0x100ad080',bytes_hex=keep(0x100ad080,36,'material 0..8 switch').hex())
e['sound_arrays']=[]
for addr,n in [(0x10214470,3),(0x1021447c,6),(0x10214494,3),(0x102144a0,3),(0x102144ac,3)]:
 ptrs=struct.unpack('<'+'I'*n,keep(addr,n*4,'material sound pointers'))
 e['sound_arrays'].append(dict(address=hex(addr),pointers=[hex(a)for a in ptrs],names=[string(a)for a in ptrs]))
e['constants']=[dict(address=hex(a),bytes_hex=keep(a,4,label).hex(),label=label)for a,label in [(0x101a1370,'zero'),(0x101a13d0,'up sentinel yaw'),(0x101a1f60,'down sentinel yaw')]]
header=R/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x10222f9c,0x10223044,0x10223054,0x10222f58,0x1022302c,0x102230b0,0x102230b4,0x1022303c]]
for p in ['analysis/server-env-shooter-shot/contract.md','analysis/server-sprite-consumers/contract.md','analysis/server-calculation-resolvers/contract.md','analysis/server-targets/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h','analysis/full-reverse-pass59-verification.json','analysis/server-gib-shooter-dispatch/contract.md','analysis/server-serializer/contract.md']:e['support_documents'].append(ref(R/p))
e['limits']=['Nine shooter/material lifecycle primary; engine allocation/physics and CGib callbacks remain separate.', 'Support captures add no REVIEW; static only, no game or runtime-equivalence claim.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
