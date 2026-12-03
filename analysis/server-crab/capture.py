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
primary=['1002a880', '1002a940', '1002a9a0', '1002aa00', '1002aa10', '1002aa20', '1002aa40', '1002ace0', '1002ad50', '1002ad60', '1002aed0', '1002af10', '1002af30', '1002afa0', '1002b0a0', '1002b0e0', '1002b4c0', '1002b6b0', '1002b720']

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











# Two concrete identities: CCrab and separate CGib ObjectCaps.
for vt,col,td,chd,name,size in [(0x101ac5a0,0x101f982c,0x1021ccac,0x101f9840,'.?AVCCrab@@',0x244),(0x101ac480,0x101f97e0,0x1021cc98,0x101f97f4,'.?AVCGib@@',0x11c)]:
 keep(vt-4,4,name+' COL pointer');keep(col,20,name+' COL');keep(td,8+len(name)+1,name+' TypeDescriptor');keep(chd,16,name+' CHD');keep(vt,size,name+' bounded vtable')
keep(0x1002a928,6,'already reviewed CGib factory vptr store')
crab={0x2c:0x1002b0e0,0x30:0x1002afa0,0x34:0x100bf970,0x38:0x100c1ec0,0x3c:0x100c19a0,0x40:0x1000df20,0x50:0x1002aa20,0x60:0x1002b6b0,0x64:0x1002b4c0,0x6c:0x1002ad60,0xbc:0x10013550,0x11c:0x1002aa40,0x134:0x1002aed0,0x13c:0x100c0200,0x144:0x100876d0,0x170:0x1002aa00,0x174:0x1002aa10,0x1c0:0x1002b0a0,0x1dc:0x1002ace0,0x230:0x1002a940,0x238:0x1002af30}
e['vtables']=[]
for addr,name,slots in [(0x101ac5a0,'CCrab',crab),(0x101ac480,'CGib',{0x40:0x1002af10})]:
 for off,t in slots.items():assert struct.unpack('<I',raw(addr+off,4))[0]==t
 e['vtables'].append(dict(address=hex(addr),class_name=name,slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()]))
e['sound_tables']=[];literals=[0x1021ccb4,0x1021cca0,0x101ac7e4,0x101ac7f8,0x101ac814,0x101aaf1c,0x101aaf80,0x101a4068]
for addr,count,kind in [(0x102120b8,3,'body_hit'),(0x102120c4,3,'wall_hit'),(0x102120d0,2,'miss'),(0x1021209c,2,'attack_voice'),(0x102120a4,3,'alert_voice'),(0x102120b0,2,'pain_voice')]:
 ptrs=struct.unpack('<'+str(count)+'I',keep(addr,4*count,'sound table '+kind));literals.extend(ptrs)
 e['sound_tables'].append(dict(address=hex(addr),kind=kind,pointers=[hex(a)for a in ptrs]))
e['literals']={hex(a):string(a)for a in literals}
for a,n,label in [(0x101a1370,4,'float0'),(0x101a1378,8,'double0.3'),(0x101a1380,4,'float2'),(0x101a1390,4,'float1'),(0x101a1dd8,4,'float0.5'),(0x101a1f1c,4,'float100'),(0x101ab020,4,'float-99')]:keep(a,n,label)
e['skill_slots']=[dict(address='0x10226818',name='sk_krypande_health'),dict(address='0x1022681c',name='sk_krypande_dmg_one_slash'),dict(address='0x10226820',name='sk_krypande_dmg_both_slash')]
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
nnames=ed[7];funcs=base+ed[8];names=base+ed[9];ords=base+ed[10]
export_name=b'monster_crab\0'
for i in range(nnames):
 nm=base+struct.unpack('<I',raw(names+4*i,4))[0]
 if raw(nm,len(export_name))==export_name:
  ordinal=struct.unpack('<H',keep(ords+2*i,2,'export ordinal index'))[0]
  keep(names+4*i,4,'export name pointer');target=base+struct.unpack('<I',keep(funcs+4*ordinal,4,'export target RVA'))[0]
  assert target==0x1002b720
  e['export']=dict(name=string(nm),target=hex(target),directory=hex(directory),ordinal_index=ordinal,name_index=i);break
else:raise AssertionError('export missing')
sources=[(a,f'decompiled/server/partial-pass/functions/0x{a}.c')for a in primary]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
for a,hi in zip(primary,[268609756, 268609946, 268610043, 268610053, 268610069, 268610097, 268610773, 268610882, 268610899, 268611266, 268611336, 268611362, 268611483, 268611743, 268611796, 268612139, 268613291, 268613396, 268613413]):capture(a,int(a,16),hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass260-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/dlls/monsters.h','external/hlsdk-portable/dlls/schedule.h','analysis/server-monster-melee-geometry/contract.md','analysis/server-monster-damage/contract.md','analysis/server-monster-controls/contract.md','analysis/server-monster-death/contract.md','analysis/server-monster-decisions/contract.md','analysis/server-monster-initialization/contract.md','analysis/server-animation-state/contract.md','analysis/server-ambient-routing/contract.md','analysis/server-skill-refresh/contract.md','analysis/server-skill-refresh/skill-writes.tsv','analysis/server-monster-gore-creation/contract.md','analysis/server-gib-collision/contract.md','analysis/server-staticdecal-lifecycle/native_vm.py','analysis/server-customdecal-senders/native_vm.py'] ]
e['support_documents'] += [ref(p)for p in sorted((O/'rea-main').glob('*.json'))]+[ref(p)for p in sorted((O/'rea-extra').glob('*.json'))]

e['support_documents'] += [ref(O/n)for n in ['audit-combat.md','audit-lifecycle.md','audit-behavior.md']]

(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured19 full original bodies, 18CCrab and separateCGibObjectCaps; static only')
