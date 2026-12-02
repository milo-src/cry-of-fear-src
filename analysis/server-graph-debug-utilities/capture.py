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
primary='100cf190 10119620 10119330 1011934f 10119420 10119480'.split()
support='10119320 1011a800 100cef90 10041710'.split()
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

a='100dc0d0';p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'
e['source_c'].append(dict(entry='0x'+a,primary=False,review_scope='caller window only',**ref(p)))
capture(a,0x100dc5fd,0x100dc63f,'impulse199-graph-call')
e['support_documents']=[ref(R/p)for p in ['analysis/server-debug-impulses/contract.md','analysis/server-graph-entities/contract.md','analysis/server-monster-pathfinding/contract.md','analysis/full-reverse-pass99-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/edict.h','external/hlsdk-portable/common/const.h']]
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101d6828,0x101d684c,0x101d6790]]
e['float_literals']=[dict(address=hex(a),value=struct.unpack('<f',keep(a,4,'float constant'))[0])for a in [0x101a1ed8,0x101d54b8]]
e['double_literals']=[dict(address=hex(a),value=struct.unpack('<d',keep(a,8,'double constant'))[0])for a in [0x101a1e48,0x101e5a60,0x101e5a68]]
e['particle_direction_storage']=dict(address='0x10222f34',length=12,scope='No file-backed bytes at this VA; mutable process storage, not a captured live zero vector.')
keep(0x1021aae0,102*16,'full ENTVARS table for parametric field absence check')
fields=[]
for i in range(102):
 a=0x1021aae0+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
 if off in {8,0x20,0x50,0x80,0x8c,0x98,0x9c,0xc4,0xd0,0x1a8,0x20c}:
  keep(a,16,'ENTVARS descriptor');fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
e['save_tables']=[dict(name='ENTVARS',address='0x1021aae0',fields=fields)]
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f74,0x10222f94,0x10222fc4,0x10222ff0,0x10223000,0x10223004,0x10223008,0x1022301c,0x1022303c,0x10223068]]
e['saved_c_references']={}
files=sorted((R/'decompiled/server/partial-pass/functions').glob('*.c'))
for a in ['100cf190','10119620','10119330','1011934f','10119420','10119480']:
 found=[]
 for p in files:
  if p.stem=='0x'+a:continue
  if 'FUN_'+a+'(' in p.read_text(encoding='utf8'):found.append(ref(p))
 e['saved_c_references'][a]=dict(scope='literal FUN_address( in other saved partial-pass C; not exhaustive binary xrefs',searched_files=len(files),matches=found)
e['limits']=['Static server graph diagnostic and engine utility wrappers; no target execution.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
