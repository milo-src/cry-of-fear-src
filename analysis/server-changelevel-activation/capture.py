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
primary='10109d40 10107890 101106f0 1010eeb0 1010e960 10111c00 100fc420 100c90a0'.split()
support='1010b9c0 1010ada0 10017740 10102930 100167d0 10119900 1000e1f0 10017110 10102ac0 10102850 10016c80 10016a30 10101a30 10101ee0 10017790 10017ba0'.split()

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
 return keep(a,n+1,'literal').decode('ascii')[:-1]

e['vtables']=[]
for v,count,expected in [(0x101e2538,59,'.?AVCFireAndDie@@'),(0x101de3b0,10,'.?AVCHalfLifeRules@@'),(0x101d608c,10,'.?AVCHalfLifeMultiplay@@'),(0x101a4da8,53,'.?AVCBasePlayer@@')]:
 slots=struct.unpack('<'+'I'*count,keep(v,count*4,'vtable prefix'))
 col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name==expected
 ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
  f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
 e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='prefix through requested consumer slot; not total class vtable extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))






e['save_tables']=[]
for name,addr,count,wanted in [('ENTVARS',0x1021aae0,102,{0,8,0x1cc,0x1e8}),('CHANGELEVEL',0x1021a1f0,4,None),('DELAY',0x10219a68,3,None),('PLAYER',0x10217fe8,207,{0x4c8}),('BASE',0x10211760,22,{0x14})]:
 fields=[]
 for i in range(count):
  a=addr+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if wanted is None or off in wanted:
   keep(a,16,name+' descriptor');fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101e2880,0x101e28b4,0x101e2654,0x101df4c4]]
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10223068,0x1022305c,0x10223060,0x10222f60,0x1022303c,0x10222f9c,0x10223044]]
e['support_documents']=[ref(R/p)for p in ['analysis/server-transition-selection/contract.md','analysis/server-changelevel-lifecycle/contract.md','analysis/server-queue-b/contract-extra.md','analysis/server-queue-a/contract-global.md','analysis/server-button-dispatch/contract.md','analysis/server-parent-tree/contract.md','analysis/server-inventory-release/contract.md','analysis/full-reverse-pass91-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/gamerules.h','external/hlsdk-portable/common/const.h']]
e['limits']=['Static ChangeLevel activation plus CFireAndDie lifecycle and concrete rules gate; arbitrary callbacks and actual engine travel remain external, no runtime execution.','IsDeathmatch is a proposed semantic name based on slot sequence and ChangeLevel consumer, not an original symbol recovered from this body or an exact SDK vtable-offset match.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
