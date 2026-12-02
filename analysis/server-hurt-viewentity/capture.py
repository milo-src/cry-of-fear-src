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
primary='10108430 10115ee0 10110de0 10112f60 1010b700 1010f100'.split();support='100125e0 10117180 1010ba80 10119fe0 1000e1f0'.split()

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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass213-verification.json','analysis/client-view-control/contract.md','analysis/client-observer-modes/contract.md','analysis/server-player-client-update/contract.md','analysis/server-player-client-update/10117180-0.asm','analysis/server-player-environment/contract.md','analysis/server-player-animation-selector/evidence.json','analysis/server-visibility-spectator/contract.md','analysis/server-targets/contract.md','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm']]
for a,scope in [('100e5fc0','ViewEntity registration only'),('100ead70','two ViewEntity send blocks only')]:
 e['source_c'].append(dict(entry='0x'+a,primary=False,scope=scope,**ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c')))
for a,lo,hi,label in [('100e5fc0',0x100e64de,0x100e64f8,'viewentity-registration'),('100ead70',0x100ee6fe,0x100ee746,'viewentity-send-first'),('100ead70',0x100ef068,0x100ef0b0,'viewentity-send-tail')]:capture(a,lo,hi,label)
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101dadb0]]
e['constants']=[]
for a,fmt in [(0x101a1370,'f'),(0x101a1390,'f'),(0x101a1dd8,'f'),(0x101a1e48,'d'),(0x101a13e0,'4I')]:
 x=keep(a,struct.calcsize('<'+fmt),'FP constant');e['constants'].append(dict(address=hex(a),format=fmt,value=list(struct.unpack('<'+fmt,x))))
vp=0x101e1774;col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
e['rtti']=[dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8))]
e['vtables']=[dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in [4,8,0x24,0x2c,0x30,0x38,0x3c,0xd0]])]
old=json.loads((R/'analysis/server-player-animation-selector/evidence.json').read_text(encoding='utf8'));e['save_tables']=[]
want={'PLAYER':['m_iViewEntIndex','m_bNoDeadFade'],'ENTVARS':['origin','absmin','absmax','view_ofs','health','takedamage','impulse','spawnflags','solid','target','targetname','dmg','dmgtime','pain_finished','iuser1','iuser2']}
for t in old['save_tables']:
 chosen=[]
 for i,f in enumerate(t['fields']):
  if f['name']in want.get(t['name'],[]):
   a=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'native field descriptor'))
   assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];chosen.append(dict(**f,record_va=hex(a)))
 if chosen:e['save_tables'].append(dict(name=t['name'],address=t['address'],fields=chosen))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:];e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if base+fr in [int(a,16)for a in primary]:e['exports'].append(dict(name=string(base+nr),ordinal=ob+oi,entry=hex(base+fr)))
e['literal_search']=[dict(token=t.decode(),ascii_occurrences=b.count(t),utf16le_occurrences=b.count(t.decode().encode('utf-16le')),scope='whole raw server file; absence is not command reachability proof')for t in [b'follownext',b'specmode']]
e['viewentity_id_absolute_byte_candidates']=[]
needle=struct.pack('<I',0x102265a8);pos=0
while(pos:=b.find(needle,pos))>=0:
 for sec in pe['sections']:
  if sec['raw_offset']<=pos<sec['raw_offset']+sec['raw_size']:e['viewentity_id_absolute_byte_candidates'].append(hex(base+int(sec['rva'],16)+pos-sec['raw_offset']))
 pos+=1
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 6 complete saved C bodies plus bounded ViewEntity bridge; static only')
