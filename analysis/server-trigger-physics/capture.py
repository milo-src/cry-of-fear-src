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
primary='101078f0 10115cd0 10110710 1010c380 10109d10 1010faf0 1010f470 1010e980 10108550 10115f00 10110ed0 10112970 101132e0 10108790 10115f80 101110b0 1010d5a0 101100f0 1010f870 10113380'.split();support='10102b80 10017ad0 100b8240 100b81e0 10119900 1000e1f0 10112f60'.split()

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



e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass216-verification.json','analysis/server-trigger-activation/contract.md','analysis/server-teleport-gravity/contract.md','analysis/server-button-lifecycle/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-serializer/contract.md','analysis/server-alias-state/contract.md','analysis/server-parent-tree/contract.md','analysis/graphics/server-effects.md','analysis/server-trigger-activation/evidence.json','analysis/server-toggle-persistence/contract.md','analysis/server-toggle-persistence/evidence.json','analysis/server-targets/contract.md','analysis/server-queue-b/contract-extra.md','analysis/server-calculation-resolvers/contract.md','analysis/server-calc-velocity-polar/contract.md','analysis/server-changelevel-lifecycle/contract.md','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm']]
e['constants']=[]
for a,fmt in [(0x101a1390,'f'),(0x101a1f1c,'f'),(0x101a4710,'d')]:
 x=keep(a,struct.calcsize('<'+fmt),'FP constant');e['constants'].append(dict(address=hex(a),format=fmt,value=list(struct.unpack('<'+fmt,x))))
e['rtti']=[];e['vtables']=[]
for vp in [0x101e0224,0x101e1a00,0x101e2d00]:
 col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
 e['rtti'].append(dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8)))
 e['vtables'].append(dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in [4,8,0x2c,0x30,0x34,0x38,0x3c,0x40,0xe0,0xe4]]))
old=json.loads((R/'analysis/server-toggle-persistence/evidence.json').read_text(encoding='utf8'));e['save_tables']=[]
want={'TOGGLE':['m_flHeight'],'BASE':['m_fNextThink'],'ENTVARS':['origin','velocity','basevelocity','movedir','movetype','solid','friction','flags','spawnflags','targetname','speed']}
for t in old['save_tables']:
 chosen=[]
 for i,f in enumerate(t['fields']):
  if f['name']in want.get(t['name'],[]):
   a=int(f.get('record_va',hex(int(t['address'],16)+16*i)),16);ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'native field descriptor'))
   assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];chosen.append({**f,'record_va':hex(a)})
 if chosen:e['save_tables'].append(dict(name=t['name'],address=t['address'],fields=chosen))

for name,a,count in [('FRICTION',0x1021a570,1),('PUSH',0x1021a250,2)]:
 fields=[]
 for i in range(count):
  va=a+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'class save descriptor'))
  fields.append(dict(record_va=hex(va),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(a),fields=fields))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101e0354,0x101e0340,0x101dfe18,0x101dfe08,0x101e2e20]]
e['switch']=dict(jump_table='0x10113564',targets=list(struct.unpack('<2I',keep(0x10113564,8,'movetype switch targets'))),map_address='0x1011356c',indices=list(keep(0x1011356c,13,'movetype 0..12 indices')))
capture('1016f5ec',0x1016f5ec,0x1016f5ff,'numeric-wrapper-native-only')
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:];e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if base+fr in [int(a,16)for a in primary]:e['exports'].append(dict(name=string(base+nr),ordinal=ob+oi,entry=hex(base+fr)))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 20 trigger physics bodies, seven support C bodies and numeric native wrapper; static only')
