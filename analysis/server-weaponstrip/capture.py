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
primary='100da200 100e5470 100f1820 100f19f0 100f8f20 100fa190 100f0f60 1011cd20 100f0fa0'.split()
support='10017f30 10018000 1000aba0 1000dba0 100fc420 100c90a0 100135b0 100dfe60 100f1440 1011ab20 100e5fc0 1016b55e'.split()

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
for v,count,expected in [(0x101dbfd4,59,'.?AVCStripWeapons@@'),(0x101a4da8,151,'.?AVCBasePlayer@@'),(0x101de3b0,10,'.?AVCHalfLifeRules@@'),(0x101d608c,10,'.?AVCHalfLifeMultiplay@@')]:
 slots=struct.unpack('<'+'I'*count,keep(v,count*4,'vtable prefix'))
 col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name==expected
 ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
  f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
 e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='prefix through requested consumer slot; not total class vtable extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))






e['save_tables']=[]
for name,addr,count,wanted in [('ENTVARS',0x1021aae0,102,{0,0x1d0,0x1a4,0x16c,0xbc,0xc0}),('STRIP',0x10218ce8,19,None),('PLAYER',0x10217fe8,207,{0x2514,0x252c,0x2530,0x2534,0x253c,0x2540}),('ITEM',0x1021b188,26,{0x164,0x168}),('WEAPON',0x1021b328,27,{0x1d8,0x1e4})]:
 fields=[]
 for i in range(count):
  a=addr+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if wanted is None or off in wanted:
   keep(a,16,name+' descriptor');fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
key_names=[0x101dc100,0x101dc108,0x101b7820,0x101dc110,0x101dc11c,0x101db164,0x101db15c,0x101dc128,0x101dc134,0x101dc13c,0x101dc148,0x101dc158,0x101db1a8,0x101db1ac,0x101db1b4,0x101db1b8,0x101db1c0,0x101db1c4,0x101db1cc]
ammo_names=[0x101db140,0x101db144,0x101b91e0,0x101db148,0x101db150,0x101db164,0x101db15c,0x101db16c,0x101db17c,0x101db184,0x101db190,0x101db1a0,0x101db1a8,0x101db1ac,0x101db1b4,0x101db1b8,0x101db1c0,0x101db1c4,0x101db1cc]
e['key_ammo_map']=[dict(offset=hex(0xdc+i*4),key=string(k),key_va=hex(k),ammo_name=string(a),ammo_va=hex(a))for i,(k,a)in enumerate(zip(key_names,ammo_names))]
e['string_display_encoding']='cp1251; ASCII unaffected; ammo101b91e0 is raw e4f0eee1eee2e8eae0, no runtime transcoding inferred'
e['literals']=[dict(address=hex(a),text=string(a))for a in sorted(set(key_names+ammo_names+[0x101dc0f0,0x101daad0]))]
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
 if name in ['player_weaponstrip']:
  oi=struct.unpack('<H',keep(base+ords+i*2,2,'export ordinal index'))[0]
  frva=struct.unpack('<I',keep(base+funcs+oi*4,4,'export function RVA'))[0]
  keep(base+names+i*4,4,'export name pointer');string(base+np)
  assert not exrva<=frva<exrva+exsize
  e['exports'].append(dict(name=name,ordinal=ordbase+oi,index=oi,name_index=i,target=hex(base+frva),name_va=hex(base+np),eat_slot=hex(base+funcs+oi*4),ordinal_slot=hex(base+ords+i*2),name_slot=hex(base+names+i*4)))
assert len(e['exports'])==1
api=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f9c,0x10223044,0x10223068,0x1022305c,0x10223000,0x10223004,0x10223008,0x10223074]]
e['support_documents']=[ref(R/p)for p in ['analysis/server-loadsaved/contract.md','analysis/server-changelevel-activation/contract.md','analysis/server-client-effects/contract.md','analysis/server-inventory-removal/contract.md','analysis/server-inventory-release/contract.md','analysis/server-glock-persistence-sync/contract.md','analysis/full-reverse-pass95-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
e['limits']=['Static CStripWeapons entry points and inventory/ammo adjustment; arbitrary virtual callbacks, actual removal lifetime and engine runtime effects remain external. No game execution.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
