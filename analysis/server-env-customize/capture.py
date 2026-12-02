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
primary='10107830 10108f00 1010b4a0 1010bfd0 1010e950 1010ee90 1010f430 1010fa90 10110290 101106e0 10113720 10115ca0'.split();support='100125e0 1000aba0 10017f30 10018000 10017740 10017780 1000eb70 10118500 10118460 10119900 10116990 1011a030 1000aaf0 1000dba0 10017ba0 10118590 10118480'.split()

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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass232-verification.json','analysis/server-env-model-state/contract.md','analysis/server-multi-manager/contract.md','analysis/server-serializer/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
vp=struct.unpack('<I',keep(0x1010787a,4,'factory vptr immediate'))[0];col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
e['rtti']=[dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8))]
e['vtables']=[dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in [4,8,0x2c,0x30,0x34,0x38,0x3c,0x40,0x58,0x5c,0xe0,0xe4,0xe8]])]
fields=[]
for i in range(16):
 a=0x1021a090+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'save field'))
 fields.append(dict(record_va=hex(a),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
e['save_tables']=[dict(address='0x1021a090',fields=fields)]
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:];e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if base+fr in [int(a,16)for a in primary]:e['exports'].append(dict(name=string(base+nr),ordinal=ob+oi,entry=hex(base+fr)))
p=B.parents[1]/'maps/c_cof_cabin.bsp';blob=p.read_bytes();off,n=struct.unpack_from('<ii',blob,4)
assert sha(blob)=='dc15282bab893872686d21354b7dd41eac8d4c17412f23bc6c40380f0b6c3368'
lump=blob[off:off+n];matches=[]
for i,m in enumerate(re.finditer(rb'\{[^{}]*\}',lump)):
 pairs=re.findall(rb'"([^"\r\n]*)"\s*"([^"\r\n]*)"',m[0]);d=dict(pairs)
 if d.get(b'classname')==b'env_customize' or d.get(b'targetname') in [b'skybox',b'2polis1mdl_inv',b'2polis2mdl_inv'] or i in [191,315,318,319,322,323,324]:matches.append(dict(index=i,lump_offset=m.start(),text=m[0].decode('cp1251'),pairs=[[k.decode('cp1251'),v.decode('cp1251')]for k,v in pairs]))
e['map_followup']=dict(binary_path=p.as_posix(),file_sha256=sha(blob),entity_lump_offset=off,entity_lump_size=n,entity_lump_sha256=sha(lump),matches=matches)
addresses=set()
for a in primary:
 for line in (O/(a+'-0.asm')).read_text().splitlines():
  # Only operands in the static string region; float constants recorded separately.
  for token in re.findall(r'0x[0-9a-f]+',line.split('\t')[-1]):
   x=int(token,16)
   if 0x101b0000<=x<0x101f0000 and x!=vp:addresses.add(x)
addresses.update([0x101a2d8c,0x101a72fc])
e['literals']=[dict(address=hex(a),value=string(a))for a in sorted(addresses)]
e['float_constants']=[dict(address=hex(a),value=struct.unpack('<f',keep(a,4,'float constant'))[0])for a in [0x101a13d0,0x101afed4]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured env_customize native bodies, descriptors and cabin bindings; static only')
