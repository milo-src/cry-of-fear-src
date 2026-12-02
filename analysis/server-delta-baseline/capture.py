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
primary='1001db50 1001dce0 1001ddc0 1001de80 1001dfe0 1001e7e0 1001e8c0 1001db40 1001e080 1001e0f0'.split()
support=[]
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



for a,end,label in [(0x1001e940,0x1001e974,'register-encoders'),(0x1001dcd0,0x1001dcd3,'instanced-baselines'),(0x10018cc0,0x10018cc6,'allow-lag-compensation')]:
 capture(f'{a:x}',a,end,label)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass113-verification.json','analysis/server-fullpack/evidence.json','analysis/server-fullpack/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/common/weaponinfo.h','external/hlsdk-portable/dlls/effects.h']]
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
api=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x1022314c,0x10223150,0x10223158,0x1022315c,0x10223160]]
dll=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('// Initialize/shutdown',1)[1].split('} DLL_FUNCTIONS;',1)[0])
e['dll_slots']=[dict(slot=i,name=dll[i],address=hex(0x102119f8+4*i),target=hex(struct.unpack('<I',keep(0x102119f8+4*i,4,'DLL_FUNCTIONS callback'))[0]))for i in [40,41,42,45,46,47,49]]
e['field_tables']=[]
for name,table_base,count in [('custom',0x10211ac8,9),('entity',0x10211e08,6),('player',0x10211ee0,3)]:
 fields=[]
 for i in range(count):
  a=table_base+36*i;record=keep(a,36,name+' delta field');fields.append(dict(address=hex(a),name=record[:32].split(b'\0')[0].decode('ascii'),index_address=hex(a+32),initial_index=struct.unpack('<i',record[32:])[0]))
 e['field_tables'].append(dict(name=name,fields=fields))
e['registrations']=[dict(name=string(a),name_address=hex(a),callback=hex(cb))for a,cb in [(0x101a96a4,0x1001de80),(0x101a96b4,0x1001dce0),(0x101a96c4,0x1001e7e0)]]
e['constants']=[dict(address='0x101a1390',value=struct.unpack('<f',keep(0x101a1390,4,'baseline gravity one'))[0])]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} full C / {len(e['ranges'])} native ranges / {len(primary)} primary")
