"""Static CGenericMonster lifecycle, saved chest numbers and concrete Use callback."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent;sys.path.insert(0,str(ROOT/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes();SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
assert hashlib.sha256(b).hexdigest()==SHA;pe=pe_metadata(b);BASE=int(pe['image_base'],16)
PRIMARY='100b0b50 100b08c0 100b0770 100b09e0 100b0940 100b0650 100b0eb0'.split()
SUPPORT='100b4aa0 100b05e0 100125e0 1000aba0 1001f160 10001790 10118460 10118480 10116990 1011a030 1000eb40 1000f7c0 100bf970 100c1ec0 100c19a0'.split()

def h(x):return hashlib.sha256(x).hexdigest()
def raw(a,n):
 for s in pe['sections']:
  d=a-BASE-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:
   off=s['raw_offset']+d;return b[off:off+n],off
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(ROOT).as_posix(),sha256=h(p.read_bytes()))
e=dict(objdump=shutil.which('objdump'),objdump_version=subprocess.check_output([shutil.which('objdump'),'--version'],text=True).splitlines()[0],method='Read-only static saved C + bounded native objdump + PE raw reads; no target execution.',module='server',binary=B.as_posix(),sha256=SHA,target_executed=False,primary=PRIMARY,source_c=[],ranges=[],raw=[])
for a in PRIMARY+SUPPORT:
 p=ROOT/f'decompiled/server/partial-pass/functions/0x{a}.c';s=p.read_text(encoding='utf8');e['source_c'].append(dict(**ref(p),entry='0x'+a,primary=a in PRIMARY))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',s)):
  start=int(lo,16);end=int(hi,16)+1;cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)];t=subprocess.check_output(cmd,text=True);p=OUT/f'{a}-{k}.asm';p.write_text(t,encoding='utf8',newline='\n');pos=start
  for line in t.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);x=bytes.fromhex(m[2]);assert at==pos and raw(at,len(x))[0]==x;pos+=len(x)
  assert pos==end
  e['ranges'].append(dict(**ref(p),command=cmd,entry='0x'+a,start=hex(start),end_exclusive=hex(end),binary_range_sha256=h(raw(start,end-start)[0])))
def keep(a,n,label):
 x,off=raw(a,n);r=dict(address=hex(a),bytes_hex=x.hex(),file_offset=hex(off),sha256=h(x),label=label);e['raw'].append(r);return x
def st(a):
 n=0
 while raw(a+n,1)[0]!=b'\0':n+=1;assert n<4096
 return keep(a,n+1,'native literal').decode('latin1')[:-1]

e['accounting']=dict(new_primary=PRIMARY,updated_existing=[],support_review_count=0,baseline_reviewed=2286,baseline_pending=6369)
e['support_documents']=[ref(ROOT/p)for p in ['analysis/server-animation-state/contract.md', 'analysis/server-studio-controls/contract.md', 'analysis/server-monster-state/contract.md', 'analysis/server-state-reader/contract.md', 'analysis/server-serializer/contract.md', 'analysis/server-unlock-actions/contract.md', 'analysis/server-player-use-revive/contract.md', 'analysis/server-monster-named-sequence/contract.md', 'analysis/server-monster-gib-policy/contract.md', 'analysis/network/usermessage-registry.json', 'external/hlsdk-portable/engine/eiface.h', 'external/hlsdk-portable/engine/progdefs.h', 'external/hlsdk-portable/engine/studio.h', 'external/hlsdk-portable/common/const.h', 'external/hlsdk-portable/dlls/cbase.h']]
baseline_path=OUT/'pending-baseline.json'
assert h(baseline_path.read_bytes())=='75f977d6a779334aca43bf62721f5329aa0bdad116220c821c5525040ad5690e'
frozen=json.loads(baseline_path.read_text(encoding='utf8'))
assert frozen['accounting']==e['accounting']
e['pending_baseline']=ref(baseline_path)
e['pending_checks']=frozen['pending_checks']
e['baseline_report']=frozen['baseline_report']
assert h((ROOT/e['baseline_report']['path']).read_bytes())==e['baseline_report']['sha256']

e['index']=ref(ROOT/'decompiled/server/partial-pass/index.json')
e['vtables']=[]
for cls,a,n in [('CGenericMonster',0x101ce36c,0x240),('CBasePlayer',0x101a4da8,0x1c4)]:
 x=keep(a,n,cls+' native vtable prefix');r=dict(class_name=cls,address=hex(a),slots=[dict(offset=hex(i),target=hex(struct.unpack_from('<I',x,i)[0]))for i in range(0,n,4)])
 col=struct.unpack('<I',keep(a-4,4,'COL pointer'))[0];f=struct.unpack('<5I',keep(col,20,'COL'));r['col']=hex(col);r['rtti_name']=st(f[3]+8)
 ch=struct.unpack('<4I',keep(f[4],16,'RTTI class hierarchy'));ds=struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor array'));r['bases']=[]
 for d in ds:
  z=struct.unpack('<6I',keep(d,24,'RTTI base descriptor'));r['bases'].append(dict(name=st(z[0]+8),mdisp=z[2],pdisp=z[3],vdisp=z[4]))
 e['vtables'].append(r)
e['save_tables']=[]
for cls,a,n in [('GENERIC',0x10216978,4),('MONSTER',0x10216e08,49),('PLAYER',0x10217fe8,207),('ENTVARS',0x1021aae0,102),('BASE',0x10211760,22),('ANIMATING',0x10211178,5)]:
 x=keep(a,n*16,cls+' descriptors');r=dict(name=cls,address=hex(a),fields=[])
 for i in range(n):
  ty,nm,off,c,fl=struct.unpack_from('<IIIhh',x,i*16);r['fields'].append(dict(type_id=ty,name=st(nm),offset=hex(off),count=c,flags=fl))
 e['save_tables'].append(r)
header=ROOT/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1]);base=0x10222f48
assert names[143]=='pfnGetPlayerAuthId'
e['api_binding']=dict(initializer='0x100b4aa0',base=hex(base),copied_dwords=144,header=ref(header),slots=[dict(slot=i,name=names[i],address=hex(base+i*4))for i in range(144)])
e['primary_data_operands']=[];e['literals']=[]
for a in PRIMARY:
 t=(OUT/(a+'-0.asm')).read_text(encoding='utf8')
 for ptr in sorted(set(int(x,16)for x in re.findall(r'0x(101[a-f][0-9a-f]{4})',t))):
  keep(ptr,16,'primary absolute operand '+a);e['primary_data_operands'].append(dict(entry=a,address=hex(ptr)))
  try:
   x=raw(ptr,256)[0].split(b'\0',1)[0]
   if x and all(c in (9,10,13)or 32<=c<127 for c in x):e['literals'].append(dict(address=hex(ptr),text=st(ptr)))
  except ValueError:pass
# Export identities are independently decoded from the PE EAT.
nt=struct.unpack_from('<I',b,0x3c)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',keep(BASE+erv,40,'PE export directory'));ob,nf,nn,funcs,names,ords=ex[5:];e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(BASE+names+4*i,4)[0])[0];oi=struct.unpack('<H',raw(BASE+ords+2*i,2)[0])[0];fr=struct.unpack('<I',raw(BASE+funcs+4*oi,4)[0])[0]
 if BASE+fr in [int(a,16)for a in PRIMARY]:
  keep(BASE+names+4*i,4,'export name RVA');keep(BASE+ords+2*i,2,'export ordinal');keep(BASE+funcs+4*oi,4,'export function RVA');e['exports'].append(dict(name=st(BASE+nr),entry=hex(BASE+fr),ordinal=ob+oi,name_index=i))
e['type_sizes']=list(struct.unpack('<18I',keep(0x1021b140,72,'serializer native type sizes')))
j=json.loads((ROOT/'analysis/network/usermessage-registry.json').read_text(encoding='utf8'))
e['messages']=[{k:m[k]for k in ['name','id_global','registered_size','registration_line']}for m in j['messages']if False]
e['message_registry']=ref(ROOT/'analysis/network/usermessage-registry.json')

e['float_constants']=[]
for a,n in [(0x101a1dd8,4)]:
 x=keep(a,n,'native FP constant');e['float_constants'].append(dict(address=hex(a),size=n,value=struct.unpack('<d' if n==8 else '<f',x)[0]))


# Native references supplement saved C; indirect dispatch is represented by RTTI slots.
cmd=[shutil.which('objdump'),'-d','-M','intel','-j','.text',str(B)]
listing=subprocess.check_output(cmd,text=True);matches=[];targets={int(a,16)for a in PRIMARY}
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if not m:continue
 a=int(m[1],16);q=bytes.fromhex(m[2]);target=int(m[4],16)
 if target in targets and len(q)==5 and q[0]in(0xe8,0xe9):
  assert raw(a,5)[0]==q and (a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==target
  keep(a,5,'direct incoming instruction');matches.append(dict(address=hex(a),target=hex(target),mnemonic=m[3],bytes_hex=q.hex()))
e['direct_edges']=dict(command=cmd,listing_sha256=h(listing.encode()),matches=matches,scope='Static instruction-aligned E8/E9 .text only; not a complete indirect call graph.')
e['data_refs']=[]
for a in PRIMARY:
 for sec in pe['sections']:
  if sec['name']not in('.rdata','.data'):continue
  data=b[sec['raw_offset']:sec['raw_offset']+sec['raw_size']];pos=0
  while True:
   pos=data.find(struct.pack('<I',int(a,16)),pos)
   if pos<0:break
   at=BASE+int(sec['rva'],16)+pos;keep(at,4,'exact little-endian function-address reference');e['data_refs'].append(dict(target='0x'+a,address=hex(at),section=sec['name']));pos+=1




e['spawn_sign_mask']=dict(address='0x101a13e0',bytes_hex=keep(0x101a13e0,16,'XORPS sign mask').hex())
def zero_fill(a,n):
 for sec in pe['sections']:
  delta=a-BASE-int(sec['rva'],16)
  if sec['raw_size']<=delta and delta+n<=sec['virtual_size']:
   return dict(address=hex(a),size=n,section=sec['name'],section_rva=sec['rva'],delta=delta,raw_size=sec['raw_size'],virtual_size=sec['virtual_size'],file_backed=False,loader_zero_fill=True,runtime_stability_not_proven=True)
 raise ValueError(hex(a))
e['initial_size_comparison_global']=zero_fill(0x10222f34,12)
e['generic_bindings']=[dict(slot=hex(off),target=hex(struct.unpack('<I',raw(0x101ce36c+off,4)[0])[0])) for off in [0x2c,0x30,0x34,0x38,0x3c,0x50,0xe8,0x13c,0x1c0]]
e['stdio_option_address']='0x10220aa8'
keep(0x10220aa8,8,'initial image of mutable CRT formatting option words')
e['support_literals']=[dict(address=hex(a),text=st(a))for a in [0x101a72fc,0x101e573c,0x101d4dfc,0x101d522c,0x101d523c,0x101cb1fc,0x101d4b0c,0x101d5250]]

OUT.joinpath('evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8');assert h(B.read_bytes())==SHA
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',len(e['raw']),'raw')
