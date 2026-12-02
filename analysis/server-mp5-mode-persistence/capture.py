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
primary='1005c3a0 1005c3b0 1005c3c0 1005c420 1005c590 1005c5a0 1005c5f0 1005c760'.split();support='10119fe0 100e0310 100dfe60 10118460 10118480'.split()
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

e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass172-verification.json','analysis/server-inventory-drop/evidence.json','analysis/server-mp5-lifecycle/contract.md','analysis/server-mp5-primary/contract.md','analysis/player-role-mp5/contract.md','analysis/player-role-mp5/evidence.json','external/hlsdk-portable/engine/eiface.h','analysis/server-mp5-lifecycle/1005a320-0.asm','analysis/player-role-mp5/1005a2c0-0.asm']]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-inventory-combine/contract.md','analysis/server-item-rules/contract.md','analysis/server-ambient-lifecycle/contract.md','decompiled/server/partial-pass/functions/0x10017950.c','decompiled/server/partial-pass/functions/0x1005a320.c','decompiled/server/partial-pass/functions/0x1005a2c0.c']]
e['vtables']=[dict(address='0x101b4760',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101b4760+o,4,'mode entity slot'))[0]))for o in range(0,0x11c,4)])]
def dword(a,label):return struct.unpack('<I',keep(a,4,label))[0]
col=dword(0x101b475c,'mode RTTI pointer');col_fields=struct.unpack('<IIIII',keep(col,20,'mode RTTI COL'));typeptr=col_fields[3];hier=col_fields[4]
hd=struct.unpack('<IIII',keep(hier,16,'mode hierarchy'));assert hd[2]<16
e['rtti']=dict(vptr='0x101b4760',col=hex(col),type=hex(typeptr),name=string(typeptr+8),hierarchy=hex(hier),bases=[])
for i in range(hd[2]):
 bd=dword(hd[3]+4*i,'base descriptor pointer');a,n,m,p,v,flags=struct.unpack('<IIiiiI',keep(bd,24,'base descriptor'));e['rtti']['bases'].append(dict(descriptor=hex(bd),name=string(a+8),mdisp=m,pdisp=p,vdisp=v,attributes=flags))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101b487c,0x101a247c,0x101a2488,0x101a2490,0x101b4484,0x101a2130,0x101af530,0x101a72fc]]
e['cast_types']=[dict(address=hex(a),name=string(a+8))for a in [0x1021d650,0x1021d66c,0x1021c59c,0x1021d624]]
keep(0x101a1390,4,'ordered mode equality1')
keep(0x1000db80,3,'concrete mode entity IsPlayer returns zero')
# This vector is in the zero-filled virtual section tail, not file-backed bytes.
sec=next(s for s in pe['sections']if int(s['rva'],16)+base<=0x10222f34 and 0x10222f34+12<=int(s['rva'],16)+base+s['virtual_size'])
assert 0x10222f34>=base+int(sec['rva'],16)+sec['raw_size']
e['global_vector_storage']=dict(address='0x10222f34',size=12,file_backed=False,section=sec)
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'BASE':[0x14,0x18,0x60,0x64],'ENTVARS':[0x8,0x50,0x74,0x10c,0x118,0x164],'WEAPON':[0x1e4,0x1f4]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured MP5 mode persistence and entity export entry bodies')
