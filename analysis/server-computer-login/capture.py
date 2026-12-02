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
primary='100185c0 100aa1c0 10099270 1009d7b0 1009a510 1009ada0 100a6980 100934a0'.split()
support='1001f160 10001790 100125e0 10017f30 10018000 10117010 1011adc0'.split()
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
cat=(R/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
docs={'analysis/full-reverse-pass101-verification.json','analysis/server-player-client-update/contract.md','analysis/server-debug-impulses/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h'}
for a in support+['10101ff0','10118460','10116a30','10116990']:
 m=re.search(r'^\[REVIEW server:0x'+a+r'\]\n(.*?)^\[/REVIEW\]',cat,re.M|re.S)
 if m:
  for path in re.findall(r'^  Основание: (.+)$',m[1],re.M):
   if path.endswith('.md'):docs.add(path)
e['support_documents']=[ref(R/p)for p in sorted(docs)]
e['vtables']=[dict(address='0x101a755c',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101a755c+o,4,'computer virtual slot'))[0]))for o in [0x2c,0x30,0x38,0x3c,0xd0,0xe8]])]
e['save_tables']=[]
fields=[]
for i in range(2):
 a=0x1021420c+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'CCofComputer descriptor'))
 fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
e['save_tables'].append(dict(name='CCofComputer',address='0x1021420c',fields=fields))
e['credentials']=[]
for label,addr in [('user',0x10213f14),('password',0x102141e8)]:
 for i in range(1,9):
  ptr=struct.unpack('<I',keep(addr+4*i,4,label+' pointer'))[0]
  e['credentials'].append(dict(kind=label,index=i,pointer_va=hex(addr+4*i),string_va=hex(ptr),text=string(ptr)))
# Save complete player descriptors as native evidence for GUI lock and four digits.
keep(0x10217fe8,207*16,'full PLAYER descriptors; selected offsets have no dedicated names')
fields=[]
for i in range(207):
 a=0x10217fe8+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
 if off in [0x1ea0,0x235c,0x2360,0x2364,0x2368]:
  keep(a,16,'selected PLAYER descriptor')
  fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
e['save_tables'].append(dict(name='PLAYER',address='0x10217fe8',fields=fields))
fields=[]
for i in range(102):
 a=0x1021aae0+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
 if off in [0x108,0x10c,0x114,0x118,0x134,0x160,0x1cc,0x1d0,0x248,0x24c,0x250,0x258]:
  keep(a,16,'selected ENTVARS descriptor')
  fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
e['save_tables'].append(dict(name='ENTVARS',address='0x1021aae0',fields=fields))
e['caller_source']=ref(R/'decompiled/server/partial-pass/functions/0x10018d60.c')
capture('10018d60',0x10019efd,0x10019f77,'computercheck-caller')
capture('100e5fc0',0x100e65aa,0x100e65c8,'computer-registration')
capture('100e5fc0',0x100e67ab,0x100e67c9,'addnote-registration')
e['messages']=[dict(name='Computer',size=-1,global_address='0x102265ec',size_push='0x100e65aa',name_push='0x100e65ac',name_va='0x101dae1c',registration_call='0x100e65b6',id_store='0x100e65c3'),dict(name='AddNote',size=-1,global_address='0x10226648',size_push='0x100e67ab',name_push='0x100e67ad',name_va='0x101daf50',registration_call='0x100e67b7',id_store='0x100e67c4')]
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101c63e8,0x101c63f8,0x101c6420,0x101c643c,0x101c6458,0x101c6474,0x101a8cf4,0x101a8624,0x101a8840,0x101dae1c,0x101daf50]]
col=struct.unpack('<I',keep(0x101a7558,4,'computer RTTI locator pointer'))[0]
data=keep(col,20,'computer RTTI locator');td=struct.unpack_from('<I',data,12)[0]
e['rtti']=dict(locator=hex(col),type_descriptor=hex(td),name=string(td+8))
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
allasm='\n'.join((R/q['path']).read_text()for q in e['ranges'])
slots={int(a,16) for a in re.findall(r'call\s+DWORD PTR ds:(0x[0-9a-f]+)',allasm)}
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in sorted(slots)if 0<=a-0x10222f48<len(api)*4]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
