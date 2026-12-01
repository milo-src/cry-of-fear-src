"""Static CHeadCrab lifecycle, sound, geometry and damage-policy overrides."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent;sys.path.insert(0,str(ROOT/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes();SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
assert hashlib.sha256(b).hexdigest()==SHA;pe=pe_metadata(b);BASE=int(pe['image_base'],16)
PRIMARY='100c2ae0 100c2b40 100c2ba0 100c2bc0 100c2c40 100c2c50 100c2c60 100c2cc0 100c2cf0 100c2d00 100c3010 100c3140 100c31a0 100c3240 100c3310 100c33a0 100c3530 100c3560'.split()
SUPPORT='10116990 10116a30 1011a030 100c0200 100fc9f0 1008bc50 100c2010 1000f230 100b4aa0 1000db80 100c2d10 100c3070 100c34b0 1000aad0 100c1a70 1000e8d0 10017740 1000e1f0'.split()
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
for nm,a,offsets in [('CHeadCrab',0x101d5644,range(0,148*4,4)),('CGenericMonster',0x101ce36c,range(0,144*4,4))]:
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
for cls,a,n in [('ENTVARS',0x1021aae0,102),('BASE',0x10211760,22),('ANIMATING',0x10211178,5),('MONSTER',0x10216e08,49)]:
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
e['support_documents']=[ref(ROOT/p)for p in dict.fromkeys(['analysis/server-headcrab-leap-combat/contract.md','analysis/server-monster-damage/contract.md','analysis/server-monster-attack-dispatch/contract.md','analysis/server-monster-scheduler/contract.md','analysis/server-monster-state/contract.md','analysis/server-monster-events/contract.md','analysis/server-monster-shared-hooks/contract.md','analysis/server-monster-attack-dispatch/contract.md','analysis/server-monster-diagnostics-hooks/contract.md','analysis/server-generic-monster-lifecycle/contract.md','external/hlsdk-portable/dlls/activity.h','external/hlsdk-portable/dlls/schedule.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/progdefs.h','analysis/exports/hl.csv'])]

e['index']=ref(ROOT/'decompiled/server/partial-pass/index.json')


e['explicit_strings']=[]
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
  keep(a,5,'instruction-aligned direct call/jump to CHeadCrab lifecycle family')
  matches.append(dict(address=hex(a),target=hex(target),mnemonic=m[3],bytes_hex=q.hex()))
e['direct_edge_scan']=dict(command=cmd,listing_sha256=h(listing.encode()),targets=[hex(a)for a in sorted(targets)],matches=matches,scope='objdump instruction-aligned E8/E9 in static .text only; indirect calls, computed pointers, aliases and undecoded data are excluded.')

e['baseline']=dict(reviewed=2400,pending=6255,source='analysis/full-reverse-pass43-verification.json')
e['baseline_report']=ref(ROOT/'analysis/full-reverse-pass43-verification.json')

e['accounting']=dict(new_primary=PRIMARY,updated_existing=[])
prior=OUT/'evidence.json'
old=json.loads(prior.read_text(encoding='utf8')) if prior.exists() else {}
if 'pending_checks' in old:e['pending_checks']=old['pending_checks']
else:
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8');e['pending_checks']=[]
 for a in PRIMARY:
  block=cat.split('[FUNCTION server:0x'+a+']',1)[1].split('[/FUNCTION]',1)[0];assert 'REVIEW' not in block
  e['pending_checks'].append(dict(entry='0x'+a,block=block,catalog_sha256=h(cat.encode('utf8'))))
e['schedules']=[]
for i in range(2):
 p=struct.unpack('<I',keep(0x10217754+4*i,4,'HeadCrab schedule pointer'))[0]
 task,count,cond,sound,nm=struct.unpack('<5I',keep(p,20,'schedule descriptor'))
 ts=[]
 for j in range(count):
  x=keep(task+8*j,8,'schedule task');tid,val=struct.unpack('<If',x);ts.append(dict(address=hex(task+8*j),id=hex(tid),parameter=val,bytes_hex=x.hex()))
 e['schedules'].append(dict(pointer_address=hex(0x10217754+4*i),address=hex(p),task_address=hex(task),name_address=hex(nm),name=st(nm),conditions=hex(cond),sound_mask=hex(sound),tasks=ts))
e['sounds']=[]
for label,addr,num in [('idle',0x1021775c,3),('alert',0x10217768,1),('pain',0x1021776c,3),('attack',0x10217778,3),('death',0x10217784,2),('bite',0x1021778c,1)]:
 e['sounds'].append(dict(label=label,address=hex(addr),names=[st(struct.unpack('<I',keep(addr+4*i,4,'sound pointer'))[0])for i in range(num)]))
e['constants']=[]
for addr,fmt in [(0x101a1370,'f'),(0x101a1384,'f'),(0x101a1e50,'d'),(0x101a1390,'f'),(0x101a1ee4,'f'),(0x101a1e78,'d'),(0x101d58b8,'d'),(0x101d58c0,'f'),(0x101a1f34,'f'),(0x101a1380,'f'),(0x101a9724,'f'),(0x101a1e18,'d')]:
 x=keep(addr,struct.calcsize(fmt),'native FP constant');e['constants'].append(dict(address=hex(addr),format=fmt,value=struct.unpack('<'+fmt,x)[0]))
e['model_name']=dict(address='0x101d5894',text=st(0x101d5894))
remap=keep(0x100c3384,28,'SetYawSpeed activity remap')
targets=struct.unpack('<4I',keep(0x100c3374,16,'SetYawSpeed switch targets'))
e['yaw_speed_switch']=dict(remap_address='0x100c3384',target_address='0x100c3374',targets=list(map(hex,targets)),cases=[dict(activity=i+1,index=x,target=hex(targets[x]))for i,x in enumerate(remap)])
e['extra_constants']=[dict(address=hex(a),format=fmt,value=struct.unpack('<'+fmt,keep(a,struct.calcsize(fmt),'native FP constant'))[0])for a,fmt in [(0x101a1df8,'d'),(0x101a5e1c,'f'),(0x101a9724,'f')]]
state=struct.unpack('<I',keep(0x102176c4,4,'diagnostic state2 name pointer'))[0]
e['state2_name']=dict(pointer_address='0x102176c4',address=hex(state),name=st(state))
# Independently raw-pin a bounded native writer, not a full initializer review.
start=0x100ae130;end=0x100ae151
cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
t=subprocess.check_output(cmd,text=True);p=OUT/'gravity-initializer-prefix.asm';p.write_text(t,encoding='utf8',newline='\n')
e['ranges'].append(dict(**ref(p),command=cmd,entry='0x100ae130',start=hex(start),end_exclusive=hex(end),binary_range_sha256=h(raw(start,end-start)[0]),scope='Bounded initializer prefix only; saved C absent, no REVIEW.'))
keep(start,end-start,'bounded gravity cvar pointer binding')
e['gravity_binding']=dict(writer='0x100ae146',global_pointer='0x10222ed8',literal_address='0x101cd9c8',literal=st(0x101cd9c8),condition='If this initializer prefix executes, CVarGetPointer result is stored. Runtime ordering and later writers remain unproven.')
e['concrete_primary_bindings']={a:[dict(class_name=t['name'],vtable=t['address'],slot=x['offset'])for t in e['vtables']for x in t['slots']if x['target']=='0x'+a]for a in PRIMARY}
for nm,p in [('const_header' ,'external/hlsdk-portable/common/const.h'),('usermessage_registry','analysis/network/usermessage-registry.json')]:e[nm]=ref(ROOT/p)
e['saved_c_lexical_references']={a:[p.relative_to(ROOT).as_posix() for p in sorted((ROOT/'decompiled/server/partial-pass/functions').glob('*.c')) if p.name!='0x'+a+'.c' and ('FUN_'+a+'(') in p.read_text(encoding='utf8')] for a in PRIMARY}
(OUT/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
assert h(B.read_bytes())==SHA
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',len(e['raw']),'raw')



