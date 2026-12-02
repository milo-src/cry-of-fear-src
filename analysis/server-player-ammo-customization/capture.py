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
primary='100f1df0 100f1ec0 100f2d00 100f2df0 100dff60 1001d830 1001e6e0'.split()
support='100125e0 100183d0 100f66c0'.split()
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

# Supporting caller windows are deliberately bounded; their entire bodies are not newly reviewed.
windows=[('100e5fc0',0x100e6280,0x100e6299,'ammox-registration'),
 ('100f6ca0',0x100f8552,0x100f8582,'update-ammox-call'),
 ('100f4090',0x100f4681,0x100f468d,'spawn-framerate-call'),
 ('10032e70',0x10032f83,0x10032f97,'dual-fallback-call'),
 ('10036100',0x10036295,0x100362a9,'dual-throw-fallback-call'),
 ('1003f110',0x1003f204,0x1003f218,'flare-throw-fallback-call')]
for a,lo,hi,label in windows:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'
 e['source_c'].append(dict(entry='0x'+a,primary=False,review_scope='caller window only',**ref(p)))
 capture(a,lo,hi,label)
e['vtables']=[]
v=0x101a4da8;slots=struct.unpack('<151I',keep(v,151*4,'player vtable prefix'))
e['vtables'].append(dict(address=hex(v),scope='prefix, not full extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))
e['save_tables']=[]
keep(0x10217fe8,207*16,'complete PLAYER descriptor table for absence checks')
for name,addr,count,wanted in [('PLAYER',0x10217fe8,207,{0x2514,0x252c,0x2530,0x2534,0x2540,0x25c0,0x2660,0x2818}),('ITEM',0x1021b188,26,{0x160,0x164}),('ENTVARS',0x1021aae0,102,{0,0x118,0x134,0x19c})]:
 fields=[]
 for i in range(count):
  a=addr+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if off in wanted:
   keep(a,16,name+' descriptor');fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101c8148,0x101a9ae4,0x101dac54,0x101a9618,0x101a9644,0x101a9670]]
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
api=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f9c,0x10223044,0x10223000,0x10223004,0x10223008,0x10223010,0x10223034,0x1022303c,0x10223064,0x10223074,0x102230b0]]
e['dll_callbacks']=[dict(slot=i,name=n,address=hex(0x102119f8+4*i),target=hex(struct.unpack('<I',keep(0x102119f8+4*i,4,'DLL_FUNCTIONS callback'))[0]))for i,n in [(18,'pfnClientPutInServer'),(29,'pfnPlayerCustomization')]]
e['customization_layout']={'abi':'32-bit pointers, 4-byte alignment; mapped to retained SDK header and native accesses','resource.type':'0x44','nUserData2':'0x94','t_decal':3,'bInUse_checked':False,'bTranslated_checked':False}
e['support_documents']=[ref(R/p)for p in ['analysis/server-weaponstrip/contract.md','analysis/server-dispatch/contract.md','analysis/client-queue/contract-extra.md','analysis/full-reverse-pass96-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/custom.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
e['limits']=['Static server helpers only. Full update/spawn/weapon caller bodies, arbitrary item virtual callbacks, actual RNG outcomes, engine CVar timing and runtime equivalence remain outside this packet.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
