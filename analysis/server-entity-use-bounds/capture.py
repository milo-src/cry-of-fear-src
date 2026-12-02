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
primary='10017720 10017730 10017aa0 10017ab0 10017ac0 10017d80 10017e10 10018070 100180e0'.split()
support='10116080 101028e0 1011c5e0 1011c7d0 1011a030 10109f30 1010b9c0 100612e0'.split()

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
e['save_tables']=[]
fields=[]
for i in range(102):
 a=0x1021aae0+16*i
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
 if off in [0xc4,0xd0,0xdc,0xe8,0x12c,0x1a8]:
  keep(a,16,'entvars descriptor');name=string(nm)
  fields.append(dict(record_va=hex(a),name=name,type_id=ty,offset=hex(off),count=n,flags=flags))
assert len(fields)==6
e['save_tables'].append(dict(address='0x1021aae0',scope='six selected native entvars fields, not contiguous rows',fields=fields))
e['constants']=[]
e['literals']=[dict(address='0x101a615c',text=string(0x101a615c))]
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
 if name in ['?DeadRemoveThink@CBaseEntity@@QAEXXZ','?DefaultUse@CBasePlayerAmmo@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z','?DefaultUse@CBasePlayerItem@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z']:
  oi=struct.unpack('<H',keep(base+ords+i*2,2,'export ordinal index'))[0]
  frva=struct.unpack('<I',keep(base+funcs+oi*4,4,'export function RVA'))[0]
  keep(base+names+i*4,4,'export name pointer');string(base+np)
  assert not exrva<=frva<exrva+exsize
  e['exports'].append(dict(name=name,ordinal=ordbase+oi,index=oi,name_index=i,target=hex(base+frva),name_va=hex(base+np),eat_slot=hex(base+funcs+oi*4),ordinal_slot=hex(base+ords+i*2),name_slot=hex(base+names+i*4)))
assert len(e['exports'])==3
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f5c,0x1022303c,0x10223070]]
e['support_documents']=[ref(R/p)for p in ['analysis/server-parent-tree/contract.md','analysis/server-handles/contract.md','analysis/server-item-lifecycle/contract.md','analysis/server-item-pickup/contract.md','analysis/server-save-dispatch/contract.md','analysis/server-monster-ground-probe/contract.md','analysis/full-reverse-pass85-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/studio.h','external/hlsdk-portable/dlls/cbase.cpp','external/hlsdk-portable/dlls/animating.cpp','external/hlsdk-portable/common/const.h']]
e['limits']=['Static use/remove adapters, serial-handle setter, bounds and dormant helpers; support callers are not newly credited. No runtime execution or original source equivalence claim.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
