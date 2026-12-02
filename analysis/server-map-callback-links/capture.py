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
primary='10013f60 10014250 10014b40 100155f0 10016750 10016760 10016780 100167c0'.split()
support=[];factories=[]
for a,name in [('10016750','CEnvSpark'),('10016760','CEnvGlobal'),('10016780','CEnvState'),('100167c0','CMultiSource')]:
 at=int(a,16);assert raw(at,1)==b'\xe9'
 dst=at+5+struct.unpack('<i',raw(at+1,4))[0];support.append(f'{dst:08x}')
 assert raw(dst+0x48,2)==b'\xc7\x00'
 factories.append((struct.unpack('<I',raw(dst+0x4a,4))[0],71,'.?AV'+name+'@@'))
support+=['10016770','10017250']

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
for v,count,expected in [(0x101a4da8,145,'.?AVCBasePlayer@@'),(0x101a5948,71,'.?AVCRotButton@@')]+factories:
 slots=struct.unpack('<'+'I'*count,keep(v,count*4,'vtable prefix'))
 col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name==expected
 ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
  f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
 e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='prefix through requested consumer slot; not total class vtable extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))






e['save_tables']=[]
e['constants']=[]
e['literals']=[]
nt=struct.unpack_from('<I',b,60)[0];exrva,exsize=struct.unpack_from('<II',b,nt+24+96)
header=struct.unpack('<IIHHIIIIIII',keep(base+exrva,40,'export directory'))
ordbase,nfunc,nname,funcs,names,ords=header[5:]
def cstr(a):
 out=bytearray()
 while raw(a+len(out),1)!=b'\0':out+=raw(a+len(out),1);assert len(out)<2048
 return out.decode('ascii')
e['exports']=[]
for i in range(nname):
 np=struct.unpack('<I',raw(base+names+i*4,4))[0];name=cstr(base+np)
 if name in ['env_debris','env_global','env_spark','env_state','multisource']:
  oi=struct.unpack('<H',keep(base+ords+i*2,2,'export ordinal index'))[0]
  frva=struct.unpack('<I',keep(base+funcs+oi*4,4,'export function RVA'))[0]
  keep(base+names+i*4,4,'export name pointer');string(base+np)
  assert not exrva<=frva<exrva+exsize
  e['exports'].append(dict(name=name,ordinal=ordbase+oi,index=oi,name_index=i,target=hex(base+frva),name_va=hex(base+np),eat_slot=hex(base+funcs+oi*4),ordinal_slot=hex(base+ords+i*2),name_slot=hex(base+names+i*4)))
assert len(e['exports'])==5
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f9c,0x10223044]]
e['support_documents']=[ref(R/p)for p in ['analysis/server-button-variants/contract.md','analysis/server-queue-a/contract-extra.md','analysis/server-queue-a/contract-global.md','analysis/server-environment-exports/contract.md','analysis/server-player-use-revive/contract.md','analysis/server-entity-small-methods/contract.md','analysis/full-reverse-pass84-verification.json','external/hlsdk-portable/engine/eiface.h']]
e['limits']=['Static small player/button callbacks and environmental export/factory aliases; no runtime execution or full gameplay reconstruction claim.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
