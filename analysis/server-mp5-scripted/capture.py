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
primary=['1005bf40','1005c0c0','1005c1b0'];support=['1011f680','1011ab20','1011e4a0','1000d5a0']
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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass169-verification.json','analysis/server-inventory-drop/evidence.json','analysis/server-mp5-frame/contract.md','analysis/server-glock-actions/contract.md','analysis/server-glock-suicide-taclight/contract.md','analysis/server-player-death-entry/contract.md','analysis/server-player-multiplayer-death/contract.md','analysis/server-weapon-animation/contract.md','analysis/server-client-effects/contract.md','analysis/network/playsfx-server-contract.md','external/hlsdk-portable/engine/eiface.h']]
e['vtables']=[dict(address='0x101b4288',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101b4288+o,4,'CMp5 slot'))[0]))for o in [8,0x178,0x17c,0x190,0x198]])]
keep(0x101b4284,4,'RTTI pointer');keep(0x101fb088,20,'RTTI COL');string(0x1021d62c)
e['vtables'].append(dict(address='0x101a4da8',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101a4da8+o,4,'CBasePlayer slot'))[0]))for o in [0x6c,0x104]]))
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'BASE':[0x58,0x78],'ITEM':[0x140,0x144,0x148,0x160],'WEAPON':[0x1b0,0x1b4,0x1cc,0x1d0,0x1d4,0x1d8,0x1e4],'MONSTER':[0x308],'ENTVARS':[0x104,0x164,0x178,0x260]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101aeab4,0x101aeabc,0x101aeae4,0x101aeb0c,0x101b4460,0x101ad0f8,0x101ad118]]
e['constants']=[dict(address=hex(a),format=fmt,value=struct.unpack(fmt,keep(a,struct.calcsize(fmt),'FP constant'))[0])for a,fmt in [(0x101a1ee0,'<f'),(0x101a1390,'<f'),(0x101a1e18,'<d')]]
# Independently decoded PE EAT binding, not just the saved C comment.
nt=struct.unpack_from('<I',b,60)[0];export_va=base+struct.unpack_from('<I',b,nt+120)[0]
ed=keep(export_va,40,'IMAGE_EXPORT_DIRECTORY');ordinal_base,nfunc,nname,funcs,names,ordinals=struct.unpack_from('<6I',ed,16)
matches=[]
for i in range(nname):
 name_rva=struct.unpack('<I',raw(base+names+i*4,4))[0];a=base+name_rva;n=0
 while raw(a+n,1)!=b'\0':n+=1
 if raw(a,n)==b'?SuicideShot@CMp5@@QAEXXZ':
  slot=struct.unpack('<H',keep(base+ordinals+i*2,2,'export ordinal index'))[0]
  keep(base+names+i*4,4,'export name pointer');target=base+struct.unpack('<I',keep(base+funcs+slot*4,4,'export EAT slot'))[0]
  matches.append(dict(name=string(a),ordinal=ordinal_base+slot,address=hex(target),name_pointer_va=hex(base+names+i*4),ordinal_index_va=hex(base+ordinals+i*2),eat_va=hex(base+funcs+slot*4),export_directory=hex(export_va)))
assert len(matches)==1 and matches[0]['ordinal']==307 and matches[0]['address']=='0x1005c1b0';e['exports']=matches
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured CMp5 scripted begin/cancel/shot')
