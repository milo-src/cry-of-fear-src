"""PASS289 supporting identity capture. Static PE reads only, no target execution."""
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
for name,v,factory in [('CSewerboss',0x101b8c28,0x1006c060)]:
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
 j['classes'].append(dict(name=name,factory=hex(factory),allocation_bytes=0x370,vptr=hex(v),parent_vptr=hex(parent),vtable_slots=145,vtable_end_exclusive=hex(v+580),following_literal=following,rtti=dict(col=hex(col),signature=sig,object_offset=off,constructor_displacement=cd,type_descriptor=hex(td),chd=hex(chd),hierarchy_signature=hs,hierarchy_attributes=ha,base_array=hex(arr)),bases=bases,slots=slots))
er=struct.unpack_from('<I',b,op+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(base+er,40));_,_,_,_,_,ordinal,nf,nn,af,an,ao=ed
for i in range(nn):
 name=z(base+u(base+an+4*i));oi=struct.unpack('<H',raw(base+ao+2*i,2))[0];target=base+u(base+af+4*oi)
 if any(t in name.lower()for t in ['sewerboss']):j['exports'].append(dict(name=name,entry=hex(target),ordinal=ordinal+oi))
# Skill producer is support, not a new fully reviewed function in this packet.
a=0x100af810;n=0x754;src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c'
asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',str(B)],text=True)
q=raw(a,n);j['skill_producer']=dict(entry=hex(a),bytes=n,source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),native_hex=q.hex(),native_sha256=sha(q),assembly=asm)
j['skill_bindings']=[]
lines=asm.splitlines()
for i,line in enumerate(lines):
 m=re.search(r'fstp\s+DWORD PTR ds:(0x[0-9a-f]+)',line)
 if m and int(m[1],16)in [0x1022678c,0x10226790]:
  window=lines[max(0,i-3):i+1];ps=re.search(r'push\s+(0x[0-9a-f]+)','\n'.join(window));assert ps
  addr=int(ps[1],16);name=string(addr,'skill cvar name')
  j['skill_bindings'].append(dict(global_address=m[1],cvar=name,cvar_address=hex(addr),producer_instructions=window))
assert len(j['skill_bindings'])==2
j['dependencies']=[]
cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
for a in [0x100af810,0x100fc6c0,0x100c1ec0,0x100c19a0,0x100bd850,0x100bd890,0x100bd7b0,0x100bd810]:
 src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m
 j['dependencies'].append(dict(source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
# Inherited serializer table omits flinch deadline368 and own timer36c; own serializer is separately pinned.
j['monster_descriptors']=[]
for a in range(0x10216e08,0x10216e08+49*16,16):
 typ,name,off,cnt,flags=struct.unpack('<IIIHH',raw(a,16));pin(a,16,'inherited serializer descriptor');s=string(name,'inherited descriptor name')
 j['monster_descriptors'].append(dict(address=hex(a),type=typ,name=s,offset=hex(off),count=cnt,flags=flags))
assert not any(int(d['offset'],16)in(0x368,0x36c)for d in j['monster_descriptors'])
pin(0x10212c28,16,'CSewerboss own time descriptor');string(u(0x10212c2c),'CSewerboss own time field name')
scope=json.loads((OUT/'scope.json').read_text('utf8'))['functions'];seen={r['entry']for r in scope}
assert all(s['entry']in seen for c in j['classes']for s in c['slots']if s['is_override'])
assert all(e['entry']in seen for e in j['exports'])
j['interfunction_gaps']=[]
for r,t in zip(scope,scope[1:]):
 a=int(r['entry'],16)+r['bytes'];e=int(t['entry'],16);assert e>=a
 q=raw(a,e-a);j['interfunction_gaps'].append(dict(start=hex(a),end_exclusive=hex(e),bytes_hex=q.hex(),only_padding=all(x in(0xcc,0x90)for x in q)))
print(json.dumps(j,ensure_ascii=False,indent=2))
