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
primary='10082f60 10082fc0 10083120 10083420 10083440 10083470 100834b0 10083510 100835f0 10018560 100b6520 100b6230'.split()
support='10017950 10017740 100185c0 100125e0 10119fe0 1011a030 1000eb70 100deff0 10117180 10118590 100f4090'.split()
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
docs={'analysis/full-reverse-pass102-verification.json','analysis/server-computer-login/contract.md','analysis/server-computer-login/evidence.json','analysis/server-player-client-update/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/cbase.h'}
for a in support+['10017f30','10018000','10117010','1011adc0','10116a30','10116990','100167d0']:
 m=re.search(r'^\[REVIEW server:0x'+a+r'\]\n(.*?)^\[/REVIEW\]',cat,re.M|re.S)
 if m:
  for path in re.findall(r'^  Основание: (.+)$',m[1],re.M):
   if path.endswith('.md') and (R/path).parent!=O:docs.add(path)
e['support_documents']=[ref(R/p)for p in sorted(docs)]
e['vtables']=[];e['rtti']=[]
for label,vt,offs in [('CPasswordNote',0x101bdfa4,[0x2c,0x30,0x34,0x38,0x3c,0x40,0xe8]),('CCoFDocument',0x101a7d98,[0x2c,0x30,0x34,0x38,0x3c,0x40,0xe8]),('CItemPadlock',0x101a7318,[0x2c,0x30,0x5c,0xe8])]:
 e['vtables'].append(dict(name=label,address=hex(vt),slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(vt+o,4,label+' vtable'))[0]))for o in offs]))
 col=struct.unpack('<I',keep(vt-4,4,label+' RTTI pointer'))[0];data=keep(col,20,label+' locator');td=struct.unpack_from('<I',data,12)[0]
 e['rtti'].append(dict(name=label,locator=hex(col),type_descriptor=hex(td),decorated_name=string(td+8)))
e['save_tables']=[]
for name,addr,count,wanted in [('CPasswordNote',0x102130c0,2,None),('CCoFDocument',0x10214018,10,None),('CBaseEntity',0x10211760,22,{0x14,0x18,0x60,0x64,0x80}),('ENTVARS',0x1021aae0,102,{8,0x10c,0x114,0x50,0xb8,0x160,0x1d8,0x248,0x24c,0x250,0x254,0x258,0x25c,0x260,0x264}),('PLAYER',0x10217fe8,207,{0x630,0x2350,0x235c,0x2360,0x2364,0x2368})]:
 fields=[]
 for i in range(count):
  a=addr+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if wanted is not None and off not in wanted:continue
  keep(a,16,name+' descriptor')
  fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
old=json.loads((R/'analysis/server-computer-login/evidence.json').read_text(encoding='utf8'))
e['credentials']=old['credentials']
for row in e['credentials']:
 keep(int(row['pointer_va'],16),4,'credential table link')
 assert string(int(row['string_va'],16))==row['text']
capture('100e5fc0',0x100e65bc,0x100e65da,'computer-user-registration')
capture('100e5fc0',0x100e65f2,0x100e6610,'padlock-registration')
e['messages']=[dict(name=string(0x101dae28),size=2,global_address='0x102265f0',size_push='0x100e65bc',name_push='0x100e65be',name_va='0x101dae28',registration_call='0x100e65c8',id_store='0x100e65d5'),dict(name=string(0x101dae48),size=1,global_address='0x102265d0',size_push='0x100e65f2',name_push='0x100e65f4',name_va='0x101dae48',registration_call='0x100e65fe',id_store='0x100e660b')]
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101be0c4,0x101be0d4,0x101be0e0,0x101a247c,0x101a2488,0x101a2490,0x101a8840,0x101be100,0x101be118,0x101be138,0x101be148,0x101be150,0x101be158,0x101be178,0x101be180]]
keep(0x101a1390,4,'float one for note z adjustment')
e['correction_sources']=[ref(R/'analysis/server-player-client-update'/n)for n in ['notes.json','100f6ca0-0.asm','100f6ca0-1.asm','10117180-0.asm']]
keep(0x100f7317,10,'own camera flags OR 0x80: FL_NOTARGET, not FL_FROZEN')
keep(0x100f74bf,10,'peer camera flags OR 0x80: FL_NOTARGET, not FL_FROZEN')
e['corrections']=dict(keys=['server:0x100f6ca0','server:0x10117180'],superseded_notes_path='analysis/server-player-client-update/notes.json',reason='Correct symbolic flag label only: camera OR 0x80 is FL_NOTARGET; FL_FROZEN is 0x1000. Raw opcode and receiver findings remain unchanged.')
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
allasm='\n'.join((R/q['path']).read_text()for q in e['ranges'])
slots={int(a,16) for a in re.findall(r'call\s+DWORD PTR ds:(0x[0-9a-f]+)',allasm)}
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in sorted(slots)if 0<=a-0x10222f48<len(api)*4]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
