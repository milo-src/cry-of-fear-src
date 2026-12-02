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
primary='100f6ca0 100e2f60 10117180'.split()
support='100e5fc0 10017780 100177a0 100e4c30 100e4d60 100125e0 10119680 10090400 100f1ec0'.split()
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
 # Display-only decoding: the binary passes these bytes unchanged to registry lookup.
 return keep(a,n+1,'literal').decode('cp1251')[:-1]

cat=(R/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
docs={'analysis/full-reverse-pass100-verification.json','analysis/server-debug-impulses/contract.md','analysis/server-player-ammo-customization/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h'}
for a in support+['100e4360','100deff0','100dd000','100dfe60','100f1f30','10118460','10101ff0']:
 m=re.search(r'^\[REVIEW server:0x'+a+r'\]\n(.*?)^\[/REVIEW\]',cat,re.M|re.S)
 if m:
  for path in re.findall(r'^  Основание: (.+)$',m[1],re.M):
   if path.endswith('.md'):docs.add(path)
prior=json.loads((O/'prior-review.json').read_text(encoding='utf8'))
e['prior_review_sources']=[ref(R/p) for p in prior['evidence_paths']]
docs.add((O/'prior-review.json').relative_to(R).as_posix())
e['support_documents']=[ref(R/p)for p in sorted(docs)]
e['metadata_gap']=dict(address='0x100f7589',bytes_hex=raw(0x100f7589,7).hex(),scope='gap between Ghidra ranges')
allasm='\n'.join((O/(a+'-'+str(i)+'.asm')).read_text()for a in primary for i in range(2 if a=='100f6ca0'else 1))
wanted_ids={int(a,16)for a in re.findall(r'push\s+DWORD PTR ds:(0x10226[0-9a-f]+)',allasm)}
instructions=[]
for line in (O/'100e5fc0-0.asm').read_text().splitlines():
 m=re.match(r'^([0-9a-f]{8}):\s+(?:[0-9a-f]{2}\s+)+\s*(push\s+0x[0-9a-f]+|call\s+DWORD PTR ds:0x10223074|mov\s+ds:0x[0-9a-f]+,eax)\s*$',line)
 if m:instructions.append((int(m[1],16),m[2]))
stack=[];pending=None;e['messages']=[]
for at,ins in instructions:
 if ins.startswith('push'):
  stack.append((at,int(ins.split()[-1],16)))
 elif ins.startswith('call'):
  (sa,size),(na,name)=stack[-2:];stack=stack[:-2];pending=(at,sa,size,na,name)
 elif pending:
  dest=int(ins.split(':')[1].split(',')[0],16)
  if dest in wanted_ids:
   ca,sa,size,na,name=pending
   e['messages'].append(dict(global_address=hex(dest),name=string(name),size=size if size<0x80000000 else size-0x100000000,name_va=hex(name),size_push=hex(sa),name_push=hex(na),registration_call=hex(ca),id_store=hex(at)))
  pending=None
assert {int(q['global_address'],16)for q in e['messages']}==wanted_ids
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101ca414,0x101ac2bc,0x101dbbe0,0x101dbbf4,0x101dbc08,0x101dbc1c,0x101dbc2c,0x101a2496,0x101a858c,0x101dbc40,0x101dbc50,0x101a9af4,0x101dbc60,0x101dbc8c,0x101dbcb0,0x101a72fc,0x101dbcc0,0x101dbccc,0x101dbcec,0x101dbd0c,0x101dbd20,0x101dbd3c,0x101dbd5c]]
keep(0x101ddb00,16,'survival byte fill vector')
e['float_literals']=[dict(address='0x101a1390',value=struct.unpack('<f',keep(0x101a1390,4,'float one'))[0])]
e['double_literals']=[dict(address='0x101a1e10',value=struct.unpack('<d',keep(0x101a1e10,8,'double status interval'))[0])]
poff={int(x,16)for x in re.findall(r'\[ebx\+0x([0-9a-f]+)\]',allasm)}|{0x26d4,0x26d8,0x2758,0x2038}
e['save_tables']=[]
for name,addr,count,wanted in [('PLAYER',0x10217fe8,207,poff),('ENTVARS',0x1021aae0,102,{8,0x164,0x170,0x190,0x1a4,0x1a8,0x1c0,0x1dc,0x1e0,0x248,0x24c,0x26c})]:
 keep(addr,count*16,name+' full descriptors');fields=[]
 for i in range(count):
  a=addr+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if off in wanted:fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
e['player_fields_without_descriptor']=[hex(o)for o in sorted(poff-{int(f['offset'],16)for f in e['save_tables'][0]['fields']})]
e['player_vtable_update_slot']=dict(address='0x101a5000',bytes_hex=keep(0x101a4da8+0x258,4,'CBasePlayer update258 slot').hex())
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in sorted({int(x,16)for x in re.findall(r'call\s+DWORD PTR ds:(0x1022[0-9a-f]+)',allasm)})]
e['limits']=['Static server player update; client decoders and runtime behavior are separate.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
