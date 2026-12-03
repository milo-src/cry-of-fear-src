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
primary=['10023610', '10024670', '10024510', '100240e0', '10024410', '10024450', '10023760', '10023670', '100237c0', '10024160', '100244b0', '100245e0', '10024500', '10023900']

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
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]











# Class identity, native save descriptor, literal spellings and exact floating constants.
keep(0x101aa98c,4,'RTTI COL pointer')
keep(0x101f94b4,20,'RTTI CompleteObjectLocator CBookLaser')
keep(0x1021cb80,24,'RTTI TypeDescriptor CBookLaser')
keep(0x101f94c8,16,'RTTI ClassHierarchyDescriptor')
keep(0x101aa990,0x1d0,'CBookLaser vtable through ShouldWeaponIdle')
slots={0x2c:0x10024510,0x30:0x100240e0,0x38:0x10024450,0x3c:0x10024410,
       0x118:0x100244c0,0x13c:0x10023760,0x144:0x10023670,0x14c:0x100237c0,
       0x158:0x10023900,0x198:0x1011f5d0,0x1a4:0x10024160,0x1a8:0x100244b0,
       0x1c4:0x100245e0,0x1cc:0x10024500}
for off,target in slots.items():assert struct.unpack('<I',raw(0x101aa990+off,4))[0]==target
e['vtables']=[dict(address='0x101aa990',class_name='CBookLaser',slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()])]
keep(0x10212000,16,'CBookLaser save descriptor')
assert struct.unpack('<I',keep(0x1021b140+12*4,4,'native generic serializer width type12'))[0]==4
e['save_tables']=[dict(address='0x10212000',fields=[dict(record_va='0x10212000',type_id=12,offset='0x1f8',count=1,flags=0,name='m_bShooting')])]
e['literals']={hex(a):string(a)for a in [0x101aa980,0x101aab68,0x101aab74,0x101aab88,0x101aabb4,0x101aabe0,0x101aac0c,0x101aac20,0x101aac48,0x101aac70,0x101aac9c,0x101a9af4,0x101a9b48]}
for a,n,label in [(0x101a1df8,8,'double0.1'),(0x101a1e48,8,'double0.5'),(0x101a1380,4,'float2')]:keep(a,n,label)
keep(0x101a4da8+0x228,4,'CBasePlayer gun position virtual228')

nt=struct.unpack_from('<I',b,60)[0];export_rva=struct.unpack_from('<I',b,nt+24+96)[0];directory=base+export_rva
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
nnames=ed[7];funcs=base+ed[8];names=base+ed[9];ords=base+ed[10]
for i in range(nnames):
 nm=base+struct.unpack('<I',raw(names+4*i,4))[0]
 if raw(nm,17)==b'weapon_booklaser\0':
  ordinal=struct.unpack('<H',keep(ords+2*i,2,'export ordinal index'))[0]
  keep(names+4*i,4,'export name pointer');target=base+struct.unpack('<I',keep(funcs+4*ordinal,4,'export target RVA'))[0]
  e['export']=dict(name=string(nm),target=hex(target),directory=hex(directory),ordinal_index=ordinal,name_index=i);break
else:raise AssertionError('export missing')

sources=[(a,f'decompiled/server/partial-pass/functions/0x{a}.c')for a in primary]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
for a,hi in zip(primary,[268580460, 268584565, 268584413, 268583255, 268584001, 268584111, 268580800, 268580694, 268581109, 268583940, 268584115, 268584556, 268584198, 268583121]):capture(a,int(a,16),hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass258-verification.json', 'decompiled/server/partial-pass/index.json', 'external/hlsdk-portable/engine/eiface.h', 'external/hlsdk-portable/common/const.h', 'external/hlsdk-portable/dlls/weapons.h', 'external/hlsdk-portable/dlls/saverestore.h', 'analysis/server-staticdecal-lifecycle/contract.md', 'analysis/server-branch-weapon/contract.md', 'analysis/server-camera-photo/contract.md', 'analysis/server-client-effects/contract.md', 'analysis/server-glock-deploy/contract.md', 'analysis/server-action-weapon/contract.md', 'analysis/server-glock-frame/contract.md', 'analysis/server-dual-flare-cleanup/contract.md', 'analysis/server-dual-vp70/contract.md', 'analysis/server-bullet-traces/contract.md', 'analysis/server-ambient-routing/contract.md', 'analysis/server-axe/contract.md', 'analysis/server-world-bootstrap/contract.md']]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-serializer/contract.md','analysis/server-spread-callers/contract.md','analysis/server-item-lifecycle/contract.md','analysis/server-staticdecal-lifecycle/native_vm.py']]
e['support_documents'] += [ref(O/n)for n in ['audit-actions.md','audit-frame.md','audit-lifecycle.md']]
e['support_documents'] += [ref(O/n)for n in ['rea-evidence.json','rea-request.json','rea-verification.json']]+[ref(p)for p in sorted(O.glob('*-procedure_info.json'))]

(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured14 original BookLaser bodies; static only')
