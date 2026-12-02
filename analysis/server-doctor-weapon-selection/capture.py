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
primary='1008fb00 1008fb60 1009cc90 1009cce0 100a3ad0 100a3b10 100aa280 100aa290'.split();support=[]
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






e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass148-verification.json','analysis/server-doctor-boss-support/contract.md','analysis/server-doctor-boss-decision/contract.md','analysis/server-doctor-boss-think/contract.md','analysis/server-doctor-boss-lifecycle/contract.md','analysis/server-skill-refresh/contract.md','analysis/server-skill-refresh/evidence.json','analysis/server-skill-refresh/100af810-0.asm','analysis/server-bullet-traces/contract.md','analysis/server-targets/contract.md','analysis/server-monster-initialization/evidence.json','analysis/server-toggle-persistence/contract.md','external/hlsdk-portable/engine/progdefs.h']]
for v,col,td,name in [(0x101c77c0,0x101fe2a4,0x1021e74c,'CCoFDoctorWeaponSet'),(0x101c78e0,0x101fe2f4,0x1021e770,'CCoFDoctorWeaponTrigger')]:
 keep(v-4,0x120,name+' COL and vtable prefix')
 keep(col,20,name+' COL')
 keep(td,8+len('.?AV'+name+'@@')+1,name+' type descriptor')
init=json.loads((R/'analysis/server-monster-initialization/evidence.json').read_text(encoding='utf8'))
e['field_descriptors']=[]
for t in init['save_tables']:
 if t['name']!='ENTVARS':continue
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16) in [0x74,0x1cc,0x1d8,0x248]:
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native ENTVARS descriptor'))
   assert string(nm)==f['name'];e['field_descriptors'].append(dict(record_va=hex(va),**f))

capture('100af810',0x100afb41,0x100afb71,'skill-doctor-writes-support')
e['skill_links']=[dict(push=hex(p),call=hex(p+5),store=hex(p+10),literal=hex(lit),destination=hex(dst),name=string(lit))for p,lit,dst in [(0x100afb41,0x101cde14,0x102267d0),(0x100afb51,0x101cde28,0x102267d4),(0x100afb61,0x101cde38,0x102267d8)]]
# Only these two installed map files are scoped here; read-only evidence, no game run.
e['map_evidence']=[]
classes={'cof_doctorweaponset','cof_doctorweapontrigger','cof_doctorshoot','monster_doctorboss','doctor_helper'}
for name in ['c_asylum1','c_attic']:
 p=B.parents[1]/'maps'/(name+'.bsp');blob=p.read_bytes();ver,off,n=struct.unpack_from('<iii',blob)
 assert ver==30 and off>=124 and 0<n and off+n<=len(blob)
 lump=blob[off:off+n];records=[]
 for ordinal,m in enumerate(re.finditer(rb'\{[^{}]*\}',lump)):
  pairs=[(k.decode('cp1251'),v.decode('cp1251'))for k,v in re.findall(rb'"([^"\r\n]*)"\s*"([^"\r\n]*)"',m[0])]
  if dict(pairs).get('classname') in classes:
   # Strict residue check for the selected simple quoted key/value records.
   residue=re.sub(rb'"([^"\r\n]*)"\s*"([^"\r\n]*)"',b'',m[0][1:-1]);assert not residue.strip()
   records.append(dict(record_ordinal=ordinal,lump_offset=m.start(),file_offset=off+m.start(),raw_hex=m[0].hex(),pairs=pairs))
 e['map_evidence'].append(dict(file=p.as_posix(),sha256=sha(blob),version=ver,entity_lump_offset=off,entity_lump_length=n,entity_lump_sha256=sha(lump),records=records))

e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),4 if m[1]=='DWORD'else 8,'native constant operand')
 for a in [int(v,16)for v in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  if a in seen:continue
  seen.add(a);v=raw(a,256).split(b'\0',1)[0]
  if v and all(c in (9,10,13)or 32<=c<127 for c in v):e['literals'].append(dict(address=hex(a),value=string(a)))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))


(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 8 new primary')
