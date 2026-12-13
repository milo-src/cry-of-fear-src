"""PASS290 CZombie supporting identity capture. Static PE reads only, no target execution."""
from pathlib import Path
import hashlib,json,struct,subprocess,re
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).parent
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
sha=lambda q:hashlib.sha256(q).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];op=nt+24;sz=struct.unpack_from('<H',b,nt+20)[0]
base=struct.unpack_from('<I',b,op+28)[0]
sections=[struct.unpack_from('<8sIIII',b,op+sz+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for _,vs,rva,rs,rp in sections:
  d=a-base-rva
  if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
 raise ValueError(hex(a))
def u(a):return struct.unpack('<I',raw(a,4))[0]
def z(a):
 out=b''
 while raw(a,1)!=b'\0':out+=raw(a,1);a+=1;assert len(out)<2048
 return out.decode('ascii')
j=dict(binary=B.as_posix(),binary_sha256=sha(b),target_executed=False,new_review_credit=0,raw=[],classes=[],exports=[],references={})
def pin(a,n,label):
 q=raw(a,n);j['raw'].append(dict(address=hex(a),size=n,bytes_hex=q.hex(),sha256=sha(q),label=label))
def string(a,label):
 s=z(a);pin(a,len(s)+1,label);return s
parent=0x101a4a3c
pc=u(parent-4);pt=u(pc+12);assert string(pt+8,'parent RTTI type name')=='.?AVCBaseMonster@@'
pin(pc,20,'parent COL');pin(pt,8,'parent type descriptor prefix')
pin(parent-4,584,'CBaseMonster COL pointer and145 slots')
for name,v,factory in [('CZombie',0x101b9b74,0x10071950)]:
 col=u(v-4);sig,off,cd,td,chd=struct.unpack('<IIIII',raw(col,20));pin(col,20,name+' COL')
 assert string(td+8,'type name')=='.?AV'+name+'@@';pin(td,8,'type descriptor prefix')
 hs,ha,nb,arr=struct.unpack('<IIII',raw(chd,16));pin(chd,16,'CHD');pin(arr,nb*4,'base descriptor array')
 bases=[]
 for i in range(nb):
  d=u(arr+4*i);bt,contained,md,pd,vd,attrs=struct.unpack('<IIiiiI',raw(d,24));pin(d,24,'base descriptor');pin(bt,8,'base type descriptor prefix')
  bases.append(dict(descriptor=hex(d),type_descriptor=hex(bt),name=string(bt+8,'base type name'),contained_bases=contained,pmd=[md,pd,vd],attributes=attrs))
 slots=[]
 for i in range(145):
  a=u(v+4*i);p=u(parent+4*i);assert 0x10001000<=a<0x10199000
  slots.append(dict(offset=hex(i*4),entry=hex(a),parent_entry=hex(p),is_override=a!=p))
 pin(v-4,584,name+' COL pointer and145 slots')
 following=string(v+580,name+' vtable end literal')
 j['classes'].append(dict(name=name,factory=hex(factory),allocation_bytes=0x36c,vptr=hex(v),parent_vptr=hex(parent),vtable_slots=145,vtable_end_exclusive=hex(v+580),following_literal=following,rtti=dict(col=hex(col),signature=sig,object_offset=off,constructor_displacement=cd,type_descriptor=hex(td),chd=hex(chd),hierarchy_signature=hs,hierarchy_attributes=ha,base_array=hex(arr)),bases=bases,slots=slots))
er=struct.unpack_from('<I',b,op+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(base+er,40));_,_,_,_,_,ordinal,nf,nn,af,an,ao=ed
pin(base+er,40,'export directory');j['export_scan']=dict(named_exports=nn,function_slots=nf,omitted_helper_named_exports=[])
for i in range(nn):
 name=z(base+u(base+an+4*i));oi=struct.unpack('<H',raw(base+ao+2*i,2))[0];target=base+u(base+af+4*oi)
 if name in ['monster_slower','monster_zombie'] or 0x100722b0<=target<0x1007252d:
  j['exports'].append(dict(name=name,entry=hex(target),ordinal=ordinal+oi));pin(base+af+4*oi,4,'export function RVA');pin(base+an+4*i,4,'export name RVA');pin(base+ao+2*i,2,'export ordinal index');string(base+u(base+an+4*i),'export name')
 if 0x100722b0<=target<0x1007252d:j['export_scan']['omitted_helper_named_exports'].append(name)
# Skill producer is support, not a new fully reviewed function in this packet.
a=0x100af810;n=0x754;src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c'
asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',str(B)],text=True)
q=raw(a,n);j['skill_producer']=dict(entry=hex(a),bytes=n,source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),native_hex=q.hex(),native_sha256=sha(q),assembly=asm)
j['skill_bindings']=[]
lines=asm.splitlines()
for i,line in enumerate(lines):
 m=re.search(r'fstp\s+DWORD PTR ds:(0x[0-9a-f]+)',line)
 if m and int(m[1],16)in [0x102267b0,0x102267b4,0x102267b8]:
  window=lines[max(0,i-3):i+1];ps=re.search(r'push\s+(0x[0-9a-f]+)','\n'.join(window));assert ps
  addr=int(ps[1],16);name=string(addr,'skill cvar name')
  j['skill_bindings'].append(dict(global_address=m[1],cvar=name,cvar_address=hex(addr),producer_instructions=window))
assert len(j['skill_bindings'])==3
j['dependencies']=[]
cat=(Path(__file__).parent/'c_prior_reviews.txt').read_text('utf8')
for a in [269154320, 269469376, 269087744, 269033984, 268609760, 269003904, 269035104, 268529936, 268493296, 269175456]:
 src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m
 j['dependencies'].append(dict(source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
def disasm(a,e):
 asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={e}',str(B)],text=True)
 pc=a;rows=[]
 for line in asm.splitlines():
  m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
  if m:
   at=int(m[1],16);q=bytes.fromhex(m[2]);assert at==pc and raw(at,len(q))==q;pc+=len(q)
   rows.append(dict(address=hex(at),instruction=' '.join(m[3].split())))
 assert pc==e
 q=raw(a,e-a)
 return dict(entry=hex(a),end_exclusive=hex(e),bytes=e-a,native_hex=q.hex(),native_sha256=sha(q),assembly=asm,instructions=rows)
j['omitted_helper']=disasm(0x100722b0,0x1007252d)
j['omitted_helper'].update(source=None,canonical_source_present=False,new_review_credit=0,calling_convention='callee cleans 12 bytes; incoming ECX unused',provider_inventory='REA procedure_info and procedure_pseudo_code both report No procedure exists; see rea/019 and 020')
assert j['omitted_helper']['bytes']==637
for a,n,label in [(0x100722a8,8,'pre-helper INT3 padding'),(0x1007252d,3,'post-helper NOP'),(0x10072530,16,'four switch targets; data not instructions'),(0x101a1eec,4,'float20'),(0x101a1efc,4,'float50'),(0x101ac82c,4,'float minus50'),(0x101a1380,4,'float2'),(0x101c0404+8,4,'CSprite virtual8'),(0x101ac480+8,4,'CGib virtual8')]:pin(a,n,label)
string(0x101ac814,'head burst sprite');string(0x101ac7f8,'head gib model')
j['switch_targets']=[hex(u(0x10072530+4*i))for i in range(4)]
j['support_ranges']=[]
for a in [0x1009f400,0x10092200,0x1002a8e0,0x1008ac80,0x10092660,0x1000e1f0,0x100c1ec0]:
 src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c'
 # Canonical exports record the exact original native extent in their header.
 text=src.read_text('utf8');m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text);assert m and int(m[1],16)==a
 n=int(m[2],16)+1-a;row=disasm(a,a+n);row.update(source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()));j['support_ranges'].append(row)
j['references']=dict(scan_scope='all file-backed section bytes, overlapping DWORD and E8/E9 byte candidates; no CFG/external-runtime proof',target_start='0x100722b0',target_end_exclusive='0x1007252d',absolute_dword_candidates=[],relative_e8_e9_candidates=[])
for name,vs,rva,rs,rp in sections:
 data=b[rp:rp+rs];va=base+rva;section=name.rstrip(b'\0').decode()
 for i in range(max(0,len(data)-3)):
  target=struct.unpack_from('<I',data,i)[0]
  if 0x100722b0<=target<0x1007252d:j['references']['absolute_dword_candidates'].append(dict(address=hex(va+i),target=hex(target),section=section))
 for i in range(max(0,len(data)-4)):
  if data[i]in(0xe8,0xe9):
   target=(va+i+5+struct.unpack_from('<i',data,i+1)[0])&0xffffffff
   if 0x100722b0<=target<0x1007252d:j['references']['relative_e8_e9_candidates'].append(dict(address=hex(va+i),target=hex(target),opcode=hex(data[i]),section=section))
j['interfunction_gaps']=[]
scope=json.loads((OUT/'scope.json').read_text('utf8'))['functions']
for r,t in zip(scope,scope[1:]):
 a=int(r['entry'],16)+r['bytes'];e=int(t['entry'],16);assert e>=a;q=raw(a,e-a)
 j['interfunction_gaps'].append(dict(start=hex(a),end_exclusive=hex(e),bytes_hex=q.hex(),only_padding=all(x in(0xcc,0x90)for x in q),contains_omitted_helper=a==0x100722a8))
j['pe_mapping']=dict(image_base=hex(base),sections=[dict(name=n.rstrip(b'\0').decode(),virtual_size=vs,rva=hex(rva),raw_size=rs,raw_pointer=rp)for n,vs,rva,rs,rp in sections])
for r in j['raw']:
 a=int(r['address'],16)
 for _,_,rva,rs,rp in sections:
  if 0<=a-base-rva and a-base-rva+r['size']<=rs:r['file_offset']=rp+a-base-rva;break
assert sum(s['is_override']for s in j['classes'][0]['slots'])==14
j['monster_descriptors']=[]
for a in range(0x10216e08,0x10216e08+49*16,16):
 typ,name,off,cnt,flags=struct.unpack('<IIIHH',raw(a,16));pin(a,16,'inherited serializer descriptor');s=string(name,'inherited descriptor name')
 j['monster_descriptors'].append(dict(address=hex(a),type=typ,name=s,offset=hex(off),count=cnt,flags=flags))
for a in [0x100c1ec0,0x100c19a0]:
 src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m
 j['dependencies'].append(dict(source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
for r in j['raw']:
 a=int(r['address'],16)
 for _,_,rva,rs,rp in sections:
  if 0<=a-base-rva and a-base-rva+r['size']<=rs:r['file_offset']=rp+a-base-rva;break
print(json.dumps(j,ensure_ascii=True,indent=2))
