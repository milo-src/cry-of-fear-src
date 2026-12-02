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
primary='100df180 100a4d80 100aa1d0 100aa1e0 100aa1f0 100aa200 10102fc0 10102fb0 1008f920 101019d0 1009ca80 1009d3e0 10102290 10090280 100aa540'.split();support='10119680 10118460 10118480 10119fe0 10047fd0 10102350'.split()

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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass175-verification.json','analysis/server-player-frame-utilities/contract.md','analysis/server-player-frame-utilities/100e4ef0-0.asm','analysis/server-player-frame-utilities/101186b0-0.asm','analysis/server-targets/contract.md','analysis/server-rules-bootstrap/contract.md','analysis/server-inventory-drop/evidence.json','external/hlsdk-portable/engine/eiface.h']]
e['support_documents'] += [ref(R/p)for p in ['external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/gamerules.h','analysis/server-multiplayer-flow/contract.md']]
e['source_c'].append(dict(entry='0x10120eb0',primary=False,scope='reset window only',**ref(R/'decompiled/server/partial-pass/functions/0x10120eb0.c')))
capture('10120eb0',0x10120f30,0x10120f3a,'10120eb0-reset');e['ranges'][-1]['scope']='bounded reset window, not complete caller'
def dword(a,label):return struct.unpack('<I',keep(a,4,label))[0]
e['spawn_index_switch']=[hex(x)for x in struct.unpack('<4I',keep(0x100df67c,16,'client index 1..4 branch targets'))]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101c9ce4,0x101c9cf4,0x101c9d04,0x101c9d14,0x101db510,0x101db524,0x101db538,0x101db550,0x101a52a0]]
tables=[0x101c9bc8,0x101c9d28,0x101df30c,0x101a249c]
e['vtables']=[dict(address=hex(a),slots=[dict(offset=hex(o),target=hex(dword(a+o,'vtable slot')))for o in [0x2c,0x34,0x38,0x3c,0x58,0x5c,0xe8]])for a in tables]
e['rtti']=[]
for addr in tables:
 col=dword(addr-4,'RTTI COL ptr');cf=struct.unpack('<IIIII',keep(col,20,'RTTI COL'));ty=cf[3];hier=cf[4];hd=struct.unpack('<IIII',keep(hier,16,'hierarchy'));assert hd[2]<16
 rr=dict(vptr=hex(addr),col=hex(col),type=hex(ty),name=string(ty+8),hierarchy=hex(hier),bases=[])
 for i in range(hd[2]):
  bd=dword(hd[3]+4*i,'base descriptor ptr');a,n,m,p,v,flags=struct.unpack('<IIiiiI',keep(bd,24,'base descriptor'));rr['bases'].append(dict(descriptor=hex(bd),name=string(a+8),mdisp=m,pdisp=p,vdisp=v,attributes=flags))
 e['rtti'].append(rr)
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ENTVARS':[0x8,0x50,0x74,0xa0,0x10c,0x118,0x1a4,0x1d4,0x1d8,0x248]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
e['zero_fill_storage']=[]
for a,n in [(0x10222f34,12),(0x10226714,4)]:
 sec=next(s for s in pe['sections']if int(s['rva'],16)+base<=a and a+n<=int(s['rva'],16)+base+s['virtual_size'])
 assert a>=base+int(sec['rva'],16)+sec['raw_size']
 e['zero_fill_storage'].append(dict(address=hex(a),size=n,file_backed=False,section=sec))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[];export_names=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 end=0
 while raw(base+nr+end,1)!=b'\0':end+=1
 export_names.append(raw(base+nr,end).decode())
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
e['info_player_coop_named_export_present']='info_player_coop' in export_names
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured spawn selection/control')
