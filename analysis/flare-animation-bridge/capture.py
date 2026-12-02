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
primary='1003dc60 1003e9f0'.split();support='1003ee20 1011f680 1011f5d0'.split()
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






e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass137-verification.json','analysis/server-flare-world-throw/contract.md','analysis/server-flare-world-lifecycle/contract.md','analysis/server-flare-world-lifecycle/notes.json','analysis/server-dual-flare-ignite/contract.md','analysis/server-weapon-animation/contract.md','analysis/server-item-lifecycle/contract.md','analysis/telephone-client-bridge/contract.md','analysis/weapons/client.md','analysis/movement/ladder-sound-client-static/capture.json','analysis/movement/ladder-sound-client.md','analysis/movement/ladder-sound-notes.json','analysis/movement/ladder-model-events.json','analysis/movement/runtime-verification.json','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/studio.h','external/hlsdk-portable/common/studio_event.h','external/hlsdk-portable/engine/cdll_int.h']]
keep(0x101a7bbc,0x1cc,'CFlare vtable')
e['field_correction']=[]
for a in [0x1021adc0,0x1021add0]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'native ENTVARS field descriptor'))
 e['field_correction'].append(dict(record=hex(a),name=string(nm),offset=hex(off),type=ty))
e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),4 if m[1]=='DWORD'else 8,'native constant operand')
 for a in [int(v,16)for v in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  if a in seen:continue
  seen.add(a);v=raw(a,256).split(b'\0',1)[0]
  if v and all(c in (9,10,13)or 32<=c<127 for c in v):e['literals'].append(dict(address=hex(a),value=string(a)))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
server_e=e
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll');b=B.read_bytes()
assert sha(b)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
pe=pe_metadata(b);base=int(pe['image_base'],16)
e=dict(binary=B.as_posix(),sha256=sha(b),sources=[ref(R/'decompiled/client/captures/ladder-sound-client/000-pseudocode.c')],ranges=[],raw=[],scope='Only HUD_StudioEvent dispatch prefix and event5051; formatter is native-only support')
capture('1004c6c0',0x1004c6c0,0x1004c733,'client-studio-dispatch')
capture('1004c6c0',0x1004cfc2,0x1004d009,'client-flare-5051')
capture('1000c900',0x1000c900,0x1000c931,'client-format-support')
keep(0x1004d1d8,94,'studio event remap 5001..5094')
keep(0x1004d194,17*4,'studio event jump destinations')
e['command_format']=string(0x10149770)
e['event5051']=dict(remap=raw(0x1004d1d8+5051-5001,1)[0],destination=hex(struct.unpack('<I',raw(0x1004d194+10*4,4))[0]))
server_e['client_support']=e;e=server_e
model=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/models/weapons/flare/v_flare.mdl');mb=model.read_bytes()
assert mb[:4]==b'IDST' and struct.unpack_from('<i',mb,4)[0]==10
assert struct.unpack_from('<i',mb,72)[0]==len(mb)
n,idx=struct.unpack_from('<ii',mb,164);assert 0<n<1024 and idx+n*176<=len(mb)
asset=dict(path=model.as_posix(),sha256=sha(mb),size=len(mb),header_hex=mb[:244].hex(),sequence_count=n,sequences=[])
for i in range(n):
 q=idx+i*176;fps,flags=struct.unpack_from('<fi',mb,q+32);ne,ei,nf=struct.unpack_from('<iii',mb,q+48)
 assert 0<=ne<1024 and 0<=ei and ei+ne*76<=len(mb)
 seq=dict(index=i,offset=q,record_hex=mb[q:q+176].hex(),name=mb[q:q+32].split(b'\0')[0].decode('ascii'),fps=fps,flags=flags,frames=nf,events=[])
 for j in range(ne):
  z=ei+j*76;fr,ev,ty=struct.unpack_from('<iii',mb,z)
  seq['events'].append(dict(offset=z,record_hex=mb[z:z+76].hex(),frame=fr,event=ev,type=ty,options=mb[z+12:z+76].split(b'\0')[0].decode('ascii')))
 asset['sequences'].append(seq)
e['model_asset']=asset
for archive in ['prior-client-review.txt','prior-spawn-review.txt']:
 for name in re.findall(r'^  Основание: (.+)$',(O/archive).read_text(encoding='utf8'),re.M):
  if name not in {x['path'] for x in e['support_documents']}:e['support_documents'].append(ref(R/name))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 2 new server + 2 refined entries')
