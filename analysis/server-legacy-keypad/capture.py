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
primary='10090be0 10090ac0 10090b20 10090b80 100aa380 100aa390 100aa3a0 100aa3b0 1009a5d0 1009aec0 100a6fe0 100a70a0 100a7120 100a71a0 100e5890 100a6790 1009dae0 1009da50 1009da80 1009dab0 100992a0 100988e0'.split()
support='100125e0 1001f160'.split()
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


e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass105-verification.json','analysis/server-entity-lifecycle/contract.md','analysis/server-document/contract.md','analysis/server-targets/contract.md','analysis/server-client-effects/contract.md','analysis/server-multiplayer-flow/contract.md','analysis/server-serializer/contract.md','analysis/server-parent-tree/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
e['caller_source']=ref(R/'decompiled/server/partial-pass/functions/0x10018d60.c')
capture('10018d60',0x10019409,0x1001944e,'command-keypadnumber')
capture('100e5fc0',0x100e6465,0x100e647e,'register-Keypad')
capture('100e5fc0',0x100e67ab,0x100e67c9,'register-AddNote')
e['registration_source']=ref(R/'decompiled/server/partial-pass/functions/0x100e5fc0.c')
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101dc8a4,0x101dc8b0,0x101dc8d4,0x101a124c,0x101c4d64,0x101c4d70,0x101c4d8c,0x101b6d68,0x101c4fec,0x101a8cf4,0x101a2130,0x101a8688,0x101dad6c,0x101daf50]]
e['messages']=[dict(name='Keypad',name_va='0x101dad6c',size=3,global_address='0x1022658c',size_push='0x100e6465',name_push='0x100e6467',registration_call='0x100e646c',id_store='0x100e6479'),dict(name='AddNote',name_va='0x101daf50',size=-1,global_address='0x10226648',size_push='0x100e67ab',name_push='0x100e67ad',registration_call='0x100e67b7',id_store='0x100e67c4')]
nt=struct.unpack_from('<I',b,60)[0];ex=base+struct.unpack_from('<I',b,nt+24+96)[0]
nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
e['exports']=[]
for ix in range(nn):
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0]
 for name in ['cof_keypad','cof_keypad2','cof_keypad3','cof_keypad4']:
  if raw(va,len(name)+1)==name.encode()+b'\0':
   oi=struct.unpack('<H',keep(base+ot+2*ix,2,'export ordinal'))[0]
   target=base+struct.unpack('<I',keep(base+ft+oi*4,4,'export target'))[0]
   e['exports'].append(dict(name=string(va),target=hex(target)))
e['vtables']=[];e['rtti']=[]
for a,label in [('10090be0','CCofKeypad'),('10090ac0','CCofKeypad2'),('10090b20','CCofKeypad3'),('10090b80','CCofKeypad4')]:
 asm=(O/(a+'-0.asm')).read_text();vt=int(re.search(r'mov\s+DWORD PTR \[eax\],(0x[0-9a-f]+)',asm)[1],16)
 e['vtables'].append(dict(name=label,address=hex(vt),slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(vt+o,4,label+' vtable'))[0]))for o in [0x2c,0x30,0x34,0x38,0x3c,0x40,0xe8]]))
 col=struct.unpack('<I',keep(vt-4,4,label+' RTTI pointer'))[0];data=keep(col,20,label+' locator');td=struct.unpack_from('<I',data,12)[0]
 e['rtti'].append(dict(name=label,locator=hex(col),type_descriptor=hex(td),decorated_name=string(td+8)))
label='CCofCodeNote';vt=0x101c815c
e['vtables'].append(dict(name=label,address=hex(vt),slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(vt+o,4,label+' vtable'))[0]))for o in [0x2c,0x30,0x34,0x38,0x3c,0x40,0xe8]]))
col=struct.unpack('<I',keep(vt-4,4,label+' RTTI pointer'))[0];data=keep(col,20,label+' locator');td=struct.unpack_from('<I',data,12)[0]
e['rtti'].append(dict(name=label,locator=hex(col),type_descriptor=hex(td),decorated_name=string(td+8)))
e['save_tables']=[]
for name,addr,count,wanted in [('CCofKeypad',0x102140c8,1,None),('PLAYER',0x10217fe8,207,{0x2040,0x2044}),('ENTVARS',0x1021aae0,102,{0x1cc,0x1d0,0x1d8,0x248,0x24c,0x250,0x254,0x258,0x25c,0x260,0x264})]:
 fields=[]
 for i in range(count):
  a=addr+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if wanted is not None and off not in wanted:continue
  keep(a,16,name+' descriptor')
  fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
allasm='\n'.join((R/q['path']).read_text()for q in e['ranges'])
slots={int(a,16) for a in re.findall(r'call\s+DWORD PTR ds:(0x[0-9a-f]+)',allasm)}
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in sorted(slots)if 0<=a-0x10222f48<len(api)*4]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
