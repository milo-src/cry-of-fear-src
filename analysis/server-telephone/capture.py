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
primary='10018620 1007cba0 1007cc10 1007cc50 1007cc90 1007cd50 1007cdb0 1007cdf0 1007ceb0 1007cf70 1007d020 1007d090'.split()
support='10017740 10017780 100177a0 10017ba0 1000e1f0'.split()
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


e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass110-verification.json','analysis/server-handles/contract.md','analysis/server-targets/contract.md','analysis/server-serializer/contract.md','analysis/server-parent-tree/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h']]
e['caller_source']=ref(R/'decompiled/server/partial-pass/functions/0x10018d60.c')
capture('10018d60',0x1001c731,0x1001c7f7,'commands-right-wrong')
vt=int(re.search(r'mov\s+DWORD PTR \[eax\],(0x[0-9a-f]+)',(O/'10018620-0.asm').read_text())[1],16)
e['vtables']=[dict(name='CCofTelephone',address=hex(vt),slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(vt+o,4,'vtable slot'))[0]))for o in [4,8,0x2c,0x30,0x34,0x38,0x3c,0x40,0xe8]])]
col=struct.unpack('<I',keep(vt-4,4,'RTTI pointer'))[0];data=keep(col,20,'RTTI locator');td=struct.unpack_from('<I',data,12)[0]
e['rtti']=[dict(name='CCofTelephone',locator=hex(col),type_descriptor=hex(td),decorated_name=string(td+8))]
e['save_tables']=[]
ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(0x10212f50,16,'telephone descriptor'))
e['save_tables'].append(dict(name='CCofTelephone',address='0x10212f50',fields=[dict(record_va='0x10212f50',type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags)]))
fields=[]
for i in range(102):
 a=0x1021aae0+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
 if off not in {0x164,0x168,0x1bc,0x1c0}:continue
 keep(a,16,'ENTVARS field-label correction');fields.append(dict(record_va=hex(a),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
e['save_tables'].append(dict(name='ENTVARS',address='0x1021aae0',fields=fields))
capture('100e5fc0',0x100e672a,0x100e6744,'telephone-registration')
e['registration_source']=ref(R/'decompiled/server/partial-pass/functions/0x100e5fc0.c')
e['message']=dict(name=string(0x101daf04),name_va='0x101daf04',size=-1,id_global='0x1022662c')
e['support_documents'] += [ref(R/p)for p in ['analysis/server-queue-b/contract-parent.md','analysis/server-telescope-checkbrush/notes.json','analysis/server-telescope-checkbrush/contract.md','analysis/server-telescope-camera/contract.md','analysis/telescope-client-bridge/contract.md','external/hlsdk-portable/engine/progdefs.h']]
e['literals']=[]
for q in e['ranges']:
 asm=(R/q['path']).read_text()
 for a in dict.fromkeys(int(a,16)for a in re.findall(r'push\s+0x(101[a-f][0-9a-f]{4})',asm)):
  if all(q['address']!=hex(a)for q in e['literals']):e['literals'].append(dict(address=hex(a),text=string(a)))
nt=struct.unpack_from('<I',b,60)[0];ex=base+struct.unpack_from('<I',b,nt+24+96)[0];nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
e['exports']=[]
for ix in range(nn):
 oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];target=base+struct.unpack('<I',raw(base+ft+oi*4,4))[0]
 if target not in [int(a,16)for a in primary]:continue
 va=base+struct.unpack('<I',keep(base+ntab+4*ix,4,'export name RVA'))[0];keep(base+ot+2*ix,2,'export ordinal');keep(base+ft+oi*4,4,'export target')
 e['exports'].append(dict(name=string(va),target=hex(target)))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
