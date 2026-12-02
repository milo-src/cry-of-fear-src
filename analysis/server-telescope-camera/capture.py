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
primary='1007d100 1007d1c0 1007d1e0 1007d2e0 1007d840'.split()
support='1011a030 10116990 1000aba0'.split()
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


e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass108-verification.json','analysis/server-telescope-checkbrush/contract.md','analysis/server-legacy-keypad/contract.md','analysis/server-handles/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h']]
e['caller_source']=ref(R/'decompiled/server/partial-pass/functions/0x10018d60.c')
capture('10018d60',0x1001c150,0x1001c1e4,'command-cancel')
capture('10018d60',0x1001c4d1,0x1001c731,'command-finish')
e['literals']=[dict(address=hex(a),text=string(a)) for a in [0x101b82a0,0x101a8ca0,0x101a8ce4,0x101a8cf4]]
keep(0x101a1370,4,'float comparison zero')
vt=0x101bc7d8
e['vtables']=[dict(name='CFixedCamera',address=hex(vt),slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(vt+o,4,'CFixedCamera slot'))[0]))for o in range(0,0x240,4)])]
col=struct.unpack('<I',keep(vt-4,4,'RTTI locator pointer'))[0];data=keep(col,20,'RTTI locator');td=struct.unpack_from('<I',data,12)[0]
e['rtti']=[dict(name='CFixedCamera',locator=hex(col),type_descriptor=hex(td),decorated_name=string(td+8))]
hier=struct.unpack_from('<I',data,16)[0];h=struct.unpack('<4I',keep(hier,16,'RTTI hierarchy'))
e['base_types']=[]
for d in struct.unpack('<'+'I'*h[2],keep(h[3],h[2]*4,'base descriptor pointers')):
 x=struct.unpack('<6I',keep(d,24,'base descriptor'));e['base_types'].append(string(x[0]+8))
fields=[]
for i in range(49):
 a=0x10216e08+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
 if off not in {0x224,0x31c}:continue
 keep(a,16,'MONSTER descriptor');fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
e['save_tables']=[dict(name='MONSTER',address='0x10216e08',fields=fields)]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-monster-initialization/contract.md','analysis/server-entity-predicates/contract.md','external/hlsdk-portable/dlls/cbase.h']]
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f48,0x10222f50,0x10222f5c,0x102230c4,0x102230c8,0x10223000,0x10223004,0x10223008,0x10223010,0x10223020]]
nt=struct.unpack_from('<I',b,60)[0];ex=base+struct.unpack_from('<I',b,nt+24+96)[0]
nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
e['exports']=[]
for ix in range(nn):
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0];name='cof_telescope_camera'
 if raw(va,len(name)+1)==name.encode()+b'\0':
  oi=struct.unpack('<H',keep(base+ot+2*ix,2,'export ordinal'))[0];target=base+struct.unpack('<I',keep(base+ft+oi*4,4,'export target'))[0]
  e['exports'].append(dict(name=string(va),target=hex(target)))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
