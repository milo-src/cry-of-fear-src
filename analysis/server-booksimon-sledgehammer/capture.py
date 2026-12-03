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
primary=['10024680', '100246e0', '100246f0', '10024700', '10024720', '10024740', '10024850', '10024860', '100249d0', '10024c70', '10024ca0', '10024dc0', '10024e00', '10024f70', '10025230']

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











# Class identity, bounded vtable, native selector and target tables.
keep(0x101aacb4,4,'RTTI COL pointer')
keep(0x101f9510,20,'RTTI CompleteObjectLocator CBookSimonSledgehammer')
keep(0x1021cb9c,35,'RTTI TypeDescriptor CBookSimonSledgehammer')
keep(0x101f9524,16,'RTTI ClassHierarchyDescriptor')
keep(0x101f9534,24,'RTTI six base descriptor pointers')
keep(0x101aacb8,0x244,'CBookSimonSledgehammer bounded vtable pointer run')
slots={0x2c:0x10024e00,0x30:0x10024c70,0x34:0x100bf970,0x38:0x100c1ec0,0x3c:0x100c19a0,0x50:0x10024700,0x54:0x10024720,0x64:0x10024f70,0x6c:0x10024860,0x11c:0x10024740,0x134:0x100249d0,0x13c:0x100c0200,0x144:0x100876d0,0x170:0x100246e0,0x174:0x100246f0,0x1b0:0x10024ca0,0x1c0:0x10024dc0,0x1dc:0x10024850}
for off,t in slots.items():assert struct.unpack('<I',raw(0x101aacb8+off,4))[0]==t
e['vtables']=[dict(address='0x101aacb8',class_name='CBookSimonSledgehammer',slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()])]
selectors=keep(0x10024d98,30,'SetActivity selectors for activities1..30')
targets=struct.unpack('<4I',keep(0x10024d88,16,'SetActivity four jump targets'))
e['activity_dispatch']=dict(selector_address='0x10024d98',targets_address='0x10024d88',selectors=list(selectors),targets=[hex(t)for t in targets])
e['literals']={hex(a):string(a)for a in [0x1021cba4,0x101aaf38,0x101a4068,0x101aaf98,0x101aaf68,0x101aafac,0x101aafc4,0x101aafdc,0x101a8ac8,0x101aaff4,0x101aaefc,0x101aaf1c,0x101aaf80,0x101a2130]}
for a,n,label in [(0x101ab018,8,'double6.9'),(0x101ab020,4,'float-99'),(0x101a1dd8,4,'float0.5'),(0x101a1390,4,'float1'),(0x101a1378,8,'double0.3')]:keep(a,n,label)
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
nnames=ed[7];funcs=base+ed[8];names=base+ed[9];ords=base+ed[10]
export_name=b'monster_booksimonsledgehammer\0'
for i in range(nnames):
 nm=base+struct.unpack('<I',raw(names+4*i,4))[0]
 if raw(nm,len(export_name))==export_name:
  ordinal=struct.unpack('<H',keep(ords+2*i,2,'export ordinal index'))[0]
  keep(names+4*i,4,'export name pointer');target=base+struct.unpack('<I',keep(funcs+4*ordinal,4,'export target RVA'))[0]
  assert target==0x10025230
  e['export']=dict(name=string(nm),target=hex(target),directory=hex(directory),ordinal_index=ordinal,name_index=i);break
else:raise AssertionError('export missing')

sources=[(a,f'decompiled/server/partial-pass/functions/0x{a}.c')for a in primary]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
for a,hi in zip(primary,[268584668, 268584677, 268584693, 268584721, 268584762, 268585037, 268585051, 268585410, 268586095, 268586143, 268586374, 268586484, 268586854, 268587556, 268587573]):capture(a,int(a,16),hi,a)

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass259-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/dlls/monsters.h','external/hlsdk-portable/dlls/schedule.h','analysis/server-monster-melee-geometry/contract.md','analysis/server-monster-damage/contract.md','analysis/server-monster-controls/contract.md','analysis/server-monster-hearing/contract.md','analysis/server-targets/contract.md','analysis/server-ambient-routing/contract.md','analysis/server-booksimon-combat/contract.md','analysis/server-monster-initialization/contract.md','analysis/server-monster-death/contract.md','analysis/server-booksimon-think/contract.md','analysis/server-booksimon-lifecycle/contract.md','analysis/server-animation-state/contract.md','analysis/server-staticdecal-lifecycle/native_vm.py','analysis/server-customdecal-senders/native_vm.py','analysis/server-monster-decisions/contract.md','analysis/server-handles/contract.md','analysis/server-client-effects/contract.md']]

e['support_documents'] += [ref(O/n)for n in ['audit-combat.md','audit-lifecycle.md','audit-behavior.md','rea-evidence.json','rea-request.json','rea-verification.json']]+[ref(p)for p in sorted(O.glob('*-procedure_info.json'))]

(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured15 original BookSimonSledgehammer bodies; static only')
