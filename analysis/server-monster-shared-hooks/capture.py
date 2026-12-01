"""Static shared monster virtual hooks; original ABI and native state transitions."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent;sys.path.insert(0,str(ROOT/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes();SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
assert hashlib.sha256(b).hexdigest()==SHA;pe=pe_metadata(b);BASE=int(pe['image_base'],16)
PRIMARY='10012910 10012920 10013280 10013290 100132b0 10013480 10013510 10013590 10014b20 1008cd60 100b0690 100bc790 100bc7b0 100bda10 100bda40 100c1f20 100c23b0'.split()
SUPPORT='100b4aa0 1008cd80 1000aa50 1008ca70 1000d4a0 1000d5f0 10013550 100fc9f0'.split()
SUPPORT=list(dict.fromkeys(SUPPORT))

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

e['vtables']=[]
for nm,a,offsets in [('CGenericMonster',0x101ce36c,range(0,144*4,4)),('CBasePlayer',0x101a4da8,range(0,152*4,4))]:
 slots=[]
 for off in offsets:
  x=keep(a+off,4,nm+' vtable slot');slots.append(dict(offset=hex(off),target=hex(struct.unpack('<I',x)[0])))
 e['vtables'].append(dict(name=nm,address=hex(a),slots=slots))
 col=struct.unpack('<I',keep(a-4,4,nm+' COL pointer'))[0]
 x=keep(col,20,nm+' COL');sig,off,cd,typ,hier=struct.unpack('<5I',x)
 keep(typ,8,nm+' type descriptor header');st(typ+8)
 ch=struct.unpack('<4I',keep(hier,16,'RTTI hierarchy'))
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'RTTI base descriptor pointers')):
  r=struct.unpack('<6I',keep(d,24,'RTTI base descriptor'));st(r[0]+8)

e['save_tables']=[]
for cls,a,n in [('ENTVARS',0x1021aae0,102),('BASE',0x10211760,22),('ANIMATING',0x10211178,5),('MONSTER',0x10216e08,49),('PLAYER',0x10217fe8,207),('GENERIC',0x10216978,4)]:
 x=keep(a,16*n,cls+' native descriptors');rr=dict(name=cls,address=hex(a),fields=[])
 for i in range(n):
  t,nm,off,c,fl=struct.unpack_from('<IIIhh',x,i*16);rr['fields'].append(dict(type_id=t,name=st(nm),offset=hex(off),count=c,flags=fl))
 e['save_tables'].append(rr)
# Retain immediate strings and raw static float operands from the exact bounded ASM.
for r in e['ranges']:
 t=(ROOT/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD|XMMWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):
  keep(int(m[2],16),{'DWORD':4,'QWORD':8,'XMMWORD':16}[m[1]],'native literal operand')
 for a in [int(x,16)for x in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  try:
   x,off=raw(a,256);v=x.split(b'\0',1)[0]
   if v and all(c in (9,10,13)or 32<=c<127 for c in v):st(a)
  except (ValueError,UnicodeDecodeError):pass


header=ROOT/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text().split('typedef struct enginefuncs_s',1)[1]);base=0x10222f48
e['api_binding']=dict(initializer='0x100b4aa0',base=hex(base),copied_dwords=144,header=ref(header),slots=[dict(slot=i,name=names[i],address=hex(base+i*4))for i in range(144)])
e['support_documents']=[ref(ROOT/p)for p in ['analysis/server-monster-decisions/contract.md','analysis/server-monster-attack-policy/contract.md','analysis/server-monster-melee-geometry/contract.md','analysis/server-generic-monster-lifecycle/contract.md','analysis/server-flier-combat/contract.md','analysis/server-follower-schedule-io/contract.md','external/hlsdk-portable/dlls/activity.h','external/hlsdk-portable/dlls/monsters.h','external/hlsdk-portable/engine/studio.h','external/hlsdk-portable/engine/progdefs.h','analysis/exports/hl.csv'] if (ROOT/p).exists()]
e['index']=ref(ROOT/'decompiled/server/partial-pass/index.json')


e['explicit_strings']=[dict(address=hex(a),text_latin1=st(a))for a in [0x101a4068]]
# Native export bindings and bounded exact LE32 references; absence is not a full call graph.
nt=struct.unpack_from('<I',b,0x3c)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(BASE+erv,40,'PE export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(BASE+names+4*i,4)[0])[0];oi=struct.unpack('<H',raw(BASE+ords+2*i,2)[0])[0];fr=struct.unpack('<I',raw(BASE+funcs+4*oi,4)[0])[0]
 if BASE+fr in [int(a,16)for a in PRIMARY]:
  keep(BASE+names+4*i,4,'export name RVA');keep(BASE+ords+2*i,2,'export ordinal');keep(BASE+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=st(BASE+nr),entry=hex(BASE+fr),ordinal=ob+oi,name_index=i))
e['exact_le32_data_refs']=dict(method='All byte offsets in raw PE .rdata/.data only, exact preferred-base LE32 values. Not instruction decoding, runtime scan or complete xrefs.',sections=[],targets={})
for sec in pe['sections']:
 if sec['name'] not in ['.rdata','.data']:continue
 e['exact_le32_data_refs']['sections'].append(dict(name=sec['name'],rva=sec['rva'],raw_offset=sec['raw_offset'],raw_size=sec['raw_size'],sha256=h(b[sec['raw_offset']:sec['raw_offset']+sec['raw_size']])))
for a in PRIMARY:
 vals=[]
 for sec in e['exact_le32_data_refs']['sections']:
  data=b[sec['raw_offset']:sec['raw_offset']+sec['raw_size']];off=0
  while True:
   off=data.find(struct.pack('<I',int(a,16)),off)
   if off<0:break
   va=BASE+int(sec['rva'],16)+off;keep(va,4,'exact LE32 function-address data reference');vals.append(hex(va));off+=1
 e['exact_le32_data_refs']['targets']['0x'+a]=vals

# Reproducible direct E8/E9 reconnaissance: decode static .text in memory, no ignored cache needed.
cmd=[shutil.which('objdump'),'-d','-M','intel','-j','.text',str(B)]
listing=subprocess.check_output(cmd,text=True)
targets={int(a,16) for a in PRIMARY}
matches=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if not m:continue
 a=int(m[1],16);q=bytes.fromhex(m[2]);target=int(m[4],16)
 if target in targets and len(q)==5 and q[0] in (0xe8,0xe9):
  assert raw(a,5)[0]==q and (a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==target
  keep(a,5,'instruction-aligned direct call/jump to shared monster hook family')
  matches.append(dict(address=hex(a),target=hex(target),mnemonic=m[3],bytes_hex=q.hex()))
e['direct_edge_scan']=dict(command=cmd,listing_sha256=h(listing.encode()),targets=[hex(a)for a in sorted(targets)],matches=matches,scope='objdump instruction-aligned E8/E9 in static .text only; indirect calls, computed pointers, aliases and undecoded data are excluded.')

e['baseline']=dict(reviewed=2305,pending=6350,source='analysis/full-reverse-pass40-verification.json')
e['baseline_report']=ref(ROOT/'analysis/full-reverse-pass40-verification.json')

e['accounting']=dict(new_primary=PRIMARY,updated_existing=[])
prior=OUT/'evidence.json'
old=json.loads(prior.read_text(encoding='utf8')) if prior.exists() else {}
if 'pending_checks' in old:e['pending_checks']=old['pending_checks']
else:
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8');e['pending_checks']=[]
 for a in PRIMARY:
  block=cat.split('[FUNCTION server:0x'+a+']',1)[1].split('[/FUNCTION]',1)[0];assert 'REVIEW' not in block
  e['pending_checks'].append(dict(entry='0x'+a,block=block,catalog_sha256=h(cat.encode('utf8'))))
e['mutable_inputs']=[]
for addr,size,label in [(0x10226489,1,'sound volume policy'),(0x10222f34,12,'shared stopped vector')]:
 for sec in pe['sections']:
  d=addr-BASE-int(sec['rva'],16)
  if 0<=d and d+size<=sec['virtual_size']:
   rec=dict(address=hex(addr),size=size,label=label,section=sec['name'],section_delta=d,raw_size=sec['raw_size'],raw_backed=d+size<=sec['raw_size'],runtime_value='not observed')
   if rec['raw_backed']:keep(addr,size,label+' initial PE bytes only')
   e['mutable_inputs'].append(rec)
# Exactly forty schedule pointers used by the wrapper; raw descriptors/tasks, no task-execution claim.
e['generic_schedule_table']=dict(address='0x10213130',count=40,records=[])
for i,a in enumerate(struct.unpack('<40I',keep(0x10213130,160,'base schedule pointer array'))):
 tasks,n,mask,sounds,name=struct.unpack('<5I',keep(a,20,'native schedule descriptor'))
 assert n<256
 payload=keep(tasks,n*8,'native task rows') if n else b''
 e['generic_schedule_table']['records'].append(dict(index=i,address=hex(a),task_array=hex(tasks),task_count=n,condition_mask=hex(mask),sound_mask=hex(sounds),name=st(name),tasks=[dict(id=struct.unpack_from('<I',payload,j*8)[0],data_bits=hex(struct.unpack_from('<I',payload,j*8+4)[0]))for j in range(n)]))
e['support_dispatch_tables']=[dict(address=hex(a),count=n,targets=[hex(x)for x in struct.unpack('<'+'I'*n,keep(a,n*4,'support GetScheduleOfType switch table'))])for a,n in [(0x1008cc9c,42),(0x1008cd44,7)]]
e['concrete_primary_bindings']={a:[dict(class_name=t['name'],vtable=t['address'],slot=x['offset'])for t in e['vtables']for x in t['slots']if x['target']=='0x'+a]for a in PRIMARY}
for nm,p in [('const_header' ,'external/hlsdk-portable/common/const.h'),('usermessage_registry','analysis/network/usermessage-registry.json')]:e[nm]=ref(ROOT/p)
e['saved_c_lexical_references']={a:[p.relative_to(ROOT).as_posix() for p in sorted((ROOT/'decompiled/server/partial-pass/functions').glob('*.c')) if p.name!='0x'+a+'.c' and ('FUN_'+a+'(') in p.read_text(encoding='utf8')] for a in PRIMARY}
(OUT/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
assert h(B.read_bytes())==SHA
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',len(e['raw']),'raw')



