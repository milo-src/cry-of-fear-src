"""Static multiplayer death entry, third-person producer and survival factory evidence."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent;sys.path.insert(0,str(ROOT/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes();SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
assert hashlib.sha256(b).hexdigest()==SHA;pe=pe_metadata(b);BASE=int(pe['image_base'],16)
PRIMARY='100e9230 100f68a0 10090400'.split()
SUPPORT='100e59f0 100f3a40 100f2e10 100b4aa0 10017ad0 100deff0 10017740 10017780 100177a0 101005c0 10100910 101008e0 100ea600 100ddc60 10119680 100fc430 100c90b0 100fc4b0 100c9160 1000e1f0 10017110 100fc9f0 100f9140 100f91b0 10118460 10101ff0 1000e9b0 1000e9e0 1000f390 10013560 100e9ab0 10118480 1000f530'.split()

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

e['accounting']=dict(new_primary=PRIMARY,updated_existing=[],support_review_count=0,baseline_reviewed=2150,baseline_pending=6505)
e['support_documents']=[ref(ROOT/p)for p in ['analysis/server-player-death-entry/contract.md','analysis/server-weapon-melee/contract.md','analysis/server-glock-suicide-taclight/contract.md','analysis/server-glock-deploy/contract.md','analysis/server-handles/contract.md','analysis/server-client-effects/contract.md','analysis/server-serializer/contract.md','analysis/network/usermessage-registry.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/weapons.h']]
catalog=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8');e['pending_checks']=[]
for a in PRIMARY:
 block=catalog.split('[FUNCTION server:0x'+a+']',1)[1].split('[/FUNCTION]',1)[0];assert '[REVIEW' not in block;e['pending_checks'].append(dict(entry='0x'+a,block=block))
e['baseline_report']=ref(ROOT/'analysis/full-reverse-pass31-verification.json')
e['index']=ref(ROOT/'decompiled/server/partial-pass/index.json')
e['vtables']=[]
for cls,a,n in [('CBasePlayer',0x101a4da8,0x258),('CCoFSurvivalMode',0x101c3458,0xec),('CHalfLifeRules',0x101de3b0,0x78),('CHalfLifeMultiplay',0x101d608c,0x78)]:
 x=keep(a,n,cls+' native vtable prefix');r=dict(class_name=cls,address=hex(a),slots=[dict(offset=hex(i),target=hex(struct.unpack_from('<I',x,i)[0]))for i in range(0,n,4)])
 col=struct.unpack('<I',keep(a-4,4,'COL pointer'))[0];f=struct.unpack('<5I',keep(col,20,'COL'));r['col']=hex(col);r['rtti_name']=st(f[3]+8)
 ch=struct.unpack('<4I',keep(f[4],16,'RTTI class hierarchy'));ds=struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor array'));r['bases']=[]
 for d in ds:
  z=struct.unpack('<6I',keep(d,24,'RTTI base descriptor'));r['bases'].append(dict(name=st(z[0]+8),mdisp=z[2],pdisp=z[3],vdisp=z[4]))
 e['vtables'].append(r)
e['save_tables']=[]
for cls,a,n in [('PLAYER',0x10217fe8,207),('ENTVARS',0x1021aae0,102),('ITEM',0x1021b188,26),('WEAPON',0x1021b328,27),('GLOCK',0x1021b570,2),('BASE',0x10211760,22)]:
 x=keep(a,n*16,cls+' descriptors');r=dict(name=cls,address=hex(a),fields=[])
 for i in range(n):
  ty,nm,off,c,fl=struct.unpack_from('<IIIhh',x,i*16);r['fields'].append(dict(type_id=ty,name=st(nm),offset=hex(off),count=c,flags=fl))
 e['save_tables'].append(r)
header=ROOT/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text().split('typedef struct enginefuncs_s',1)[1]);base=0x10222f48
e['api_binding']=dict(initializer='0x100b4aa0',base=hex(base),copied_dwords=144,header=ref(header),slots=[dict(slot=i,name=names[i],address=hex(base+i*4))for i in range(144)])
e['primary_data_operands']=[];e['literals']=[]
for a in PRIMARY:
 t=(OUT/(a+'-0.asm')).read_text()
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
e['messages']=[]
j=json.loads((ROOT/'analysis/network/usermessage-registry.json').read_text(encoding='utf8'))
e['messages']=[{k:m[k]for k in ['name','id_global','registered_size','registration_line']}for m in j['messages']if m['id_global'] in ['0x102265cc','0x102264d0','0x102264cc','0x10226520','0x102265f4','0x102265b4','0x1022660c','0x10226628','0x102266a4','0x1022667c','0x10226658','0x10226544','0x102265ac']]
e['message_registry']=ref(ROOT/'analysis/network/usermessage-registry.json')
e['chapter_literal']=dict(address='0x101ca428',bytes_hex=keep(0x101ca428,11,'native CP1251 chapter message with terminator').hex(),decoded_cp1251=raw(0x101ca428,10)[0].decode('cp1251'))
e['float_constants']=[]
for a,n in [(0x101a13c0,4),(0x101a1ee0,4),(0x101a1f00,4)]:
 x=keep(a,n,'death/suit float constant');e['float_constants'].append(dict(address=hex(a),size=n,value=struct.unpack('<d' if n==8 else '<f',x)[0]))

OUT.joinpath('evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8');assert h(B.read_bytes())==SHA
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',len(e['raw']),'raw')
