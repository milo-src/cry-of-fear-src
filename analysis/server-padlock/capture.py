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
primary='10018740 100b66f0 100b6460 100b6250 100b63e0 100b6280 100b5f60 100b60b0 100b61b0 100b5ea0 1001e650'.split()
support='100b6520 100b6230 10017740 10017780 100177a0 10017ba0 100125e0 1000e9b0 1000e9e0 100deff0 1000e1f0 10017110'.split()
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


e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass104-verification.json','analysis/server-password-note/contract.md','analysis/server-password-note/evidence.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
e['caller_source']=ref(R/'decompiled/server/partial-pass/functions/0x10018d60.c')
e['vtables']=[];e['rtti']=[]
label='CItemPadlock';vt=0x101a7318
e['vtables'].append(dict(name=label,address=hex(vt),slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(vt+o,4,label+' vtable'))[0]))for o in [4,8,0x2c,0x30,0x34,0x38,0x3c,0x40,0x5c,0xdc,0xe8]]))
col=struct.unpack('<I',keep(vt-4,4,label+' RTTI pointer'))[0];data=keep(col,20,label+' locator');td=struct.unpack_from('<I',data,12)[0]
e['rtti'].append(dict(name=label,locator=hex(col),type_descriptor=hex(td),decorated_name=string(td+8)))
e['save_tables']=[]
for name,addr,count,wanted in [('CBaseAnimating',0x10211178,5,None),('PLAYER',0x10217fe8,207,{0x2350}),('CBaseEntity',0x10211760,22,{0x78}),('ENTVARS',0x1021aae0,102,{0x114,0x12c,0x134,0x138,0x13c,0x1a8,0x1cc,0x1d8,0x248,0x24c,0x250,0x254,0x258,0x25c,0x260,0x264})]:
 fields=[]
 for i in range(count):
  a=addr+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if wanted is not None and off not in wanted:continue
  keep(a,16,name+' descriptor')
  fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
capture('10018d60',0x1001c8e5,0x1001c9d3,'padlock-command-dispatch')
capture('100e5fc0',0x100e65f2,0x100e6610,'padlock-registration')
e['messages']=[dict(name=string(0x101dae48),size=1,global_address='0x102265d0',size_push='0x100e65f2',name_push='0x100e65f4',name_va='0x101dae48',registration_call='0x100e65fe',id_store='0x100e660b')]
e['jump_tables']=[dict(address=hex(a),targets=[hex(x)for x in struct.unpack('<'+'I'*n,keep(a,n*4,label))])for a,n,label in [(0x100b6200,9,'digit to angle jump table'),(0x100b63c8,4,'ring selector jump table')]]
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101d20c0,0x101d20f4,0x101d20dc,0x101aa610,0x101b6408,0x101a988c,0x101a2130,0x101a8d6c,0x101a8d7c]]
nt=struct.unpack_from('<I',b,60)[0];ex=base+struct.unpack_from('<I',b,nt+24+96)[0]
header=keep(ex,40,'export directory');nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',header,20)
e['exports']=[]
for i in range(nn):
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0];va=base+np;n=0
 while raw(va+n,1)!=b'\0':n+=1;assert n<2048
 nm=raw(va,n).decode('ascii')
 if nm not in ['item_padlock','?Check@CItemPadlock@@QAEXXZ','?Finished@CItemPadlock@@QAEXXZ']:continue
 keep(base+ntab+4*i,4,'export name pointer');string(va)
 ordinal=struct.unpack('<H',keep(base+ot+2*i,2,'export ordinal index'))[0]
 entry=base+struct.unpack('<I',keep(base+ft+4*ordinal,4,'export function RVA'))[0]
 e['exports'].append(dict(name=nm,entry=hex(entry),ordinal_index=ordinal))
assert len(e['exports'])==3
cat=(R/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8');docs=set()
for key in ['server:0x1000e9b0','server:0x1000e9e0','server:0x1000eb70','server:0x10119fe0','server:0x10119c00','server:0x10118460','server:0x100fc9f0','server:0x10117180','server:0x100deff0','server:0x1000e1f0','server:0x101023c0','server:0x1000eaa0','server:0x1000ea60','server:0x10101ff0']:
 m=re.search(r'^\[REVIEW '+key+r'\]\n(.*?)^\[/REVIEW\]',cat,re.M|re.S);assert m,key
 for path in re.findall(r'^  Основание: (.+)$',m[1],re.M):
  if path.endswith('.md') and (R/path).parent!=O:docs.add(path)
e['support_documents'] += [ref(R/p)for p in sorted(docs)]
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
allasm='\n'.join((R/q['path']).read_text()for q in e['ranges'])
slots={int(a,16) for a in re.findall(r'call\s+DWORD PTR ds:(0x[0-9a-f]+)',allasm)}
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in sorted(slots)if 0<=a-0x10222f48<len(api)*4]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
