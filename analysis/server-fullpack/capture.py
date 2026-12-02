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
primary='10018870 10119fb0 1011a870 1001da90 1001dad0 10018cd0'.split()
support=['100125e0']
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


e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass112-verification.json','analysis/movement/client.md','analysis/movement/trigger-visibility-audit.md','analysis/telescope-client-bridge/contract.md','analysis/server-entity-small-methods/contract.md','analysis/server-spread-callers/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/usercmd.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/util.h']]
e['save_tables']=[]
for name,addr,count,wanted in [('ENTVARS',0x1021aae0,102,None),('PLAYER_SELECTED',0x10217fe8,207,{0x2288,0x233c,0xc4})]:
 fields=[]
 for i in range(count):
  a=addr+i*16;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if wanted is not None and off not in wanted:continue
  keep(a,16,name+' descriptor');fields.append(dict(record_va=hex(a),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
api=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10223140,0x10223164,0x10223064,0x10223068,0x1022305c,0x10222f54]]
dll=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('// Initialize/shutdown',1)[1].split('} DLL_FUNCTIONS;',1)[0])
e['dll_slots']=[dict(slot=i,name=dll[i],address=hex(0x102119f8+4*i),target=hex(struct.unpack('<I',keep(0x102119f8+4*i,4,'DLL_FUNCTIONS callback'))[0]))for i in [39,43,44]]
e['constants']=[dict(address='0x101a1ec0',value=struct.unpack('<d',keep(0x101a1ec0,8,'animtime multiplier double'))[0]),dict(address='0x101a1370',value=struct.unpack('<f',keep(0x101a1370,4,'ordered compare float'))[0])]
from layout import result
e['sdk_layout']=result
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} full C / {len(e['ranges'])} native ranges / {len(primary)} primary")
