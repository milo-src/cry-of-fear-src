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
primary='100da1a0 100f4c30 100f66c0 101196c0 100e2a60'.split()
support='100dff60 101180b0 10119320 10119900 1011a800 1000e1f0 10017110'.split()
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

e['vtables']=[]
v=0x101db614;count=59
slots=struct.unpack('<'+'I'*count,keep(v,count*4,'CSprayCan vtable prefix'))
col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name=='.?AVCSprayCan@@'
ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
 f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
e['vtables'].append(dict(address=hex(v),rtti=name,bases=bases,scope='prefix, not full extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))
e['save_tables']=[]
for name,addr,count,wanted in [('ENTVARS',0x1021aae0,102,{0,8,0x50,0x74,0xb8,0x134,0x170,0x178,0x188,0x19c,0x1a8,0x1d0}),('PLAYER',0x10217fe8,207,{0x2664,0x1ea0})]:
 fields=[]
 for i in range(count):
  a=addr+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if off in wanted:
   keep(a,16,name+' descriptor');fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
e['float_literals']=[dict(address=hex(a),value=struct.unpack('<f',keep(a,4,'float constant'))[0])for a in [0x101a1390,0x101afec4,0x101a9728,0x101a1370]]
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101a8520,0x101a855c,0x101a85c0,0x101a858c,0x101db950,0x101db958,0x101db970,0x101db984]]
cv=struct.unpack('<5I',keep(0x102146b0,20,'on-disk cvar descriptor, mutable at runtime'))
e['cooldown_cvar']=dict(address='0x102146b0',name=string(cv[0]),default_string=string(cv[1]),flags=cv[2],disk_value_bits=hex(cv[3]),disk_next=hex(cv[4]),runtime_value_address='0x102146bc')
jt=struct.unpack('<5I',keep(0x100e2edc,20,'impulse jump destinations'));ix=keep(0x100e2ef0,106,'impulse case byte map')
e['impulse_cases']=[dict(impulse=i+99,selector=n,target=hex(jt[n]))for i,n in enumerate(ix)]
dname,dindex=struct.unpack('<Ii',keep(0x1021b940+10*8,8,'decal ordinal10 on-disk entry'))
e['ordinary_decal']=dict(ordinal=10,name=string(dname),disk_index=dindex,index_va=hex(0x1021b944+10*8),scope='mutable runtime index, not observed loaded texture')
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f94,0x10222fc4,0x10222f9c,0x10223044,0x10223000,0x10223004,0x10223008,0x10223010,0x1022301c,0x1022303c,0x10223064,0x10223074]]
e['support_documents']=[ref(R/p)for p in ['analysis/server-player-ammo-customization/contract.md','analysis/server-monster-death/contract.md','analysis/server-player-use-revive/contract.md','analysis/server-dispatch/contract.md','analysis/graphics/engine-wire-contract.md','analysis/full-reverse-pass97-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
e['limits']=['Static server spray/impulse bodies. Live customization resource loading, actual decal placement and engine callback timing remain external; no game execution.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
