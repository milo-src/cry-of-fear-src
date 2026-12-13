"""Independent original-PE descriptor and RTTI binding. Never loads the DLL."""
from pathlib import Path
import hashlib,json,struct
P=Path(__file__).resolve().parent;R=P.parents[1]
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
digest=hashlib.sha256(b).hexdigest()
assert digest=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];opt=nt+24;base=struct.unpack_from('<I',b,opt+28)[0]
sh=opt+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in sections:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
def va(off):
 for s in sections:
  if s[4]<=off<s[4]+s[3]:return base+s[2]+off-s[4]
 raise AssertionError(off)
pins={}
def pin(a,n,label):
 q=raw(a,n);pins[(a,n)]=dict(address=hex(a),bytes_hex=q.hex(),label=label);return q
def u32(a):return struct.unpack('<I',raw(a,4))[0]
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return pin(a,n+1,'native string')[:-1].decode('ascii')
def hits(q):
 out=[]
 for s in sections:
  start=s[4];end=start+s[3];at=b.find(q,start,end)
  while at>=0:out.append(dict(file_offset=at,address=hex(va(at))));at=b.find(q,at+1,end)
 return out
rest=[0x1011e820,0x1011e860,0x1011e8a0,0x1011e8e0,0x1011e920,0x1011e960,0x1011e9a0,0x1011e9e0,0x1011eae0,0x1011eb20,0x1011eb60,0x1011eba0,0x1011ebe0,0x1011ec20,0x1011ec60]
save=[0x1011eea0,0x1011ef00,0x1011ef60,0x1011efc0,0x1011f020,0x1011f080,0x1011f0e0,0x1011f140,0x1011f2c0,0x1011f320,0x1011f380,0x1011f3e0,0x1011f440,0x1011f4a0,0x1011f500]
sizes=list(struct.unpack('<18I',pin(0x1021b140,72,'original generic serializer size table')))
assert sizes==[4,4,4,4,4,4,4,12,12,4,4,4,4,2,1,4,4,4]
rows=[]
for rd,wr in zip(rest,save):
 rc=pin(rd,49,'full Restore body');wc=pin(wr,95,'full Save body')
 assert rc[0x1a]==wc[0x22]==0x6a and rc[0x1c]==wc[0x24]==rc[0x22]==wc[0x36]==0x68
 count=rc[0x1b];table=u32(rd+0x1d);section=u32(rd+0x23)
 assert count==wc[0x23] and table==u32(wr+0x25) and section==u32(wr+0x37)
 name=string(section);fields=[]
 for i in range(count):
  a=table+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',pin(a,16,'save descriptor'))
  assert 0<=ty<18 and n>0
  fields.append(dict(record_va=hex(a),type_id=ty,name_pointer=hex(nm),name=string(nm),offset=hex(off),count=n,flags=flags,generic_bytes=sizes[ty]*n))
 overlaps=[]
 for i,f in enumerate(fields):
  lo=int(f['offset'],16);hi=lo+f['generic_bytes']
  for j,g in enumerate(fields[:i]):
   gl=int(g['offset'],16);gh=gl+g['generic_bytes']
   if max(lo,gl)<min(hi,gh):overlaps.append(dict(first=j,second=i,start=hex(max(lo,gl)),end_exclusive=hex(min(hi,gh)),identical_descriptor=raw(table+16*i,16)==raw(table+16*j,16)))
 pointers={kind:hits(struct.pack('<I',a))for kind,a in [('save',wr),('restore',rd)]}
 vtables=[]
 for hit in hits(struct.pack('<II',wr,rd)):
  vt=int(hit['address'],16)-0x38;col=u32(vt-4)
  sig,offset,cd,td,chd=struct.unpack('<5I',pin(col,20,'RTTI complete object locator'))
  assert (sig,offset,cd)==(0,0,0)
  type_name=string(td+8);assert type_name=='.?AV'+name+'@@'
  pin(vt-4,0x44,'COL pointer and vtable through Restore slot')
  pin(td,8,'RTTI type descriptor prefix');pin(chd,16,'class hierarchy descriptor')
  vtables.append(dict(vptr=hex(vt),col=hex(col),type_descriptor=hex(td),type_name=type_name,chd=hex(chd),save_slot=hex(vt+0x38),restore_slot=hex(vt+0x3c)))
 rtti={tag:hits((tag+name+'@@\0').encode())for tag in ['.?AV','.?AU']}
 rows.append(dict(section_name=name,section_pointer=hex(section),restore=hex(rd),save=hex(wr),table=hex(table),count=count,fields=fields,overlaps=overlaps,entry_pointer_occurrences=pointers,rtti_name_occurrences=rtti,vtables=vtables,linkage='RTTI and Save/Restore vtable slots'if vtables else 'section literal only; runtime class attachment not established'))
assert len(rows)==15 and sum(len(q['fields'])for q in rows)==34
assert sum(bool(q['vtables'])for q in rows)==7
support=['analysis/server-serializer/contract.md','analysis/server-serializer/evidence.json','analysis/server-spread-callers/contract.md','analysis/server-m16-controls/contract.md']
e=dict(binary=B.as_posix(),binary_sha256=digest,target_executed=False,method='Independent PE32 mapping, individual native immediates, all declared descriptors and raw-section occurrence scans; no reachability/dead-code inference',classes=rows,generic_sizes=sizes,raw=list(pins.values()),support=[dict(path=x,sha256=hashlib.sha256((R/x).read_bytes()).hexdigest())for x in support])
(P/'metadata.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured15 section bindings /34 descriptors /7 RTTI-linked pairs; 8 section-only pairs')
