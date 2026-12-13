"""Original CSwitchblade PE evidence, static reads only; never loads the DLL."""
from pathlib import Path
import hashlib,json,struct,sys,subprocess,re
P=Path(__file__).resolve().parent;R=P.parents[1]
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
b=B.read_bytes();sha=lambda q:hashlib.sha256(q).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b);base=int(pe['image_base'],16);pins={}
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError((hex(a),n))
def pin(a,n,label):
 q=raw(a,n);pins[a,n]=dict(address=hex(a),bytes_hex=q.hex(),label=label);return q
def u32(a):return struct.unpack('<I',raw(a,4))[0]
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return pin(a,n+1,'native literal')[:-1].decode('ascii')
def ref(path):return dict(path=path.relative_to(R).as_posix(),sha256=sha(path.read_bytes()))
primary=['10079270', '100792d0', '100792e0', '10079560', '10079690', '100798b0', '10079910', '10079920', '10079990', '10079ea0', '10079f50', '1007a110', '1007a2b0', '1007a2d0', '1007a350', '1007a360', '1007a440', '1007a4c0', '1007a4d0']
idx=json.loads((R/'decompiled/server/partial-pass/index.json').read_text(encoding='utf8'))
ranges=[];sources=[]
for a in primary:
 row=next(x for x in idx['functions']if x['address']=='0x'+a)
 sources.append(dict(entry='0x'+a,primary=True,**ref(R/'decompiled/server/partial-pass'/row['relative_path'])))
 for rr in row['body']['ranges']:
  lo=int(rr['start'],16);hi=int(rr['end'],16)+1;p=P/f'{lo:08x}.asm'
  asm=subprocess.check_output(['objdump','-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(B)],text=True)
  p.write_text(asm,encoding='utf8',newline='\n');pos=lo;instructions=[]
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);bc=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bc))==bc;pos+=len(bc)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):instructions.append(dict(address='0x'+fs[0][:-1],instruction=' '.join(fs[2].split())))
  assert pos==hi
  ranges.append(dict(entry='0x'+a,start=hex(lo),end_exclusive=hex(hi),native_hex=raw(lo,hi-lo).hex(),native_sha256=sha(raw(lo,hi-lo)),instructions=instructions,**ref(p)))
v=0x101bb808;parent=0x101a7804;col=u32(v-4)
sig,off,cd,td,chd=struct.unpack('<5I',pin(col,20,'CSwitchblade COL'))
assert(sig,off,cd)==(0,0,0);assert string(td+8)=='.?AVCSwitchblade@@'
pin(td,8,'type descriptor prefix');_,attrs,n,ba=struct.unpack('<4I',pin(chd,16,'class hierarchy'))
pin(ba,4*n,'base array');bases=[]
for i in range(n):
 d=u32(ba+4*i);t,contained,mdisp,pdisp,vdisp,flags=struct.unpack('<IIiiiI',pin(d,24,'base class descriptor'))
 bases.append(dict(descriptor=hex(d),type=hex(t),name=string(t+8),contained=contained,mdisp=mdisp,pdisp=pdisp,vdisp=vdisp,flags=flags))
slots=list(struct.unpack('<118I',pin(v,472,'all CSwitchblade virtual slots')))
pslots=list(struct.unpack('<118I',pin(parent,472,'all actual weapon parent virtual slots')))
pin(v-4,4,'COL pointer');pin(v+472,16,'table boundary / next literal')
changed=[dict(offset=hex(i*4),target=hex(t),parent=hex(pslots[i]))for i,t in enumerate(slots)if t!=pslots[i]]
# Export identity from the original PE name, ordinal and address arrays.
nt=struct.unpack_from('<I',b,60)[0];opt=nt+24;erv,esz=struct.unpack_from('<II',b,opt+96)
edir=base+erv;ex=struct.unpack('<IIHHIIIIIII',pin(edir,40,'export directory'))
ordbase,nfunc,nname,fa,na,oa=ex[5:];exports=[]
wanted={'weapon_knife','weapon_switchblade','?BloodFingerprint@CSwitchblade@@QAEXXZ'}
for i in range(nname):
 nameva=base+u32(base+na+4*i)
 n=0
 while raw(nameva+n,1)!=b'\0': n+=1
 name=raw(nameva,n).decode('ascii')
 if name in wanted:
  oi=struct.unpack('<H',pin(base+oa+2*i,2,'export ordinal cell'))[0]
  pin(base+na+4*i,4,'export name pointer');target=base+struct.unpack('<I',pin(base+fa+4*oi,4,'export function cell'))[0]
  exports.append(dict(name=string(nameva),ordinal=ordbase+oi,target=hex(target)))
assert len(exports)==3
pin(0x101a9720,4,'float return constant 0.75')
assert struct.unpack('<f',raw(0x101a9720,4))[0]==0.75
pin(0x1021b700,32,'original CSwitchblade persistence descriptors')
assert u32(0x1021b708)==0x204 and u32(0x1021b718)==0x1f8
assert string(u32(0x1021b704))=='b_KnifeStance' and string(u32(0x1021b714))=='m_iBloodAmount'
assert raw(v+472,19)==b'weapon_switchblade\0'
assert len(changed)==16 and slots[0x19c//4]==0x1011f640
assert raw(0x100792b8,6)==bytes.fromhex('c70008b81b10')
support=['analysis/server-player-branch-knife/contract.md','analysis/server-syringe-controls/contract.md','analysis/server-weapon-persistence/contract.md','decompiled/server/partial-pass/index.json']
e=dict(binary=B.as_posix(),binary_sha256=sha(b),target_executed=False,primary=primary,source_c=sources,ranges=ranges,raw=list(pins.values()),vptr=hex(v),parent_vptr=hex(parent),col=hex(col),type_descriptor=hex(td),chd=hex(chd),bases=bases,slots=[hex(t)for t in slots],changed_slots=changed,exports=exports,support=[ref(R/p)for p in support])
(P/'identity.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(dict(bodies=len(ranges),bytes=sum(len(bytes.fromhex(t['native_hex']))for t in ranges),instructions=sum(len(t['instructions'])for t in ranges),changed_slots=changed,exports=exports)))
