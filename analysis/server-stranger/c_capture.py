"""PASS293 CStranger supporting identity capture. Static PE reads only, no target execution."""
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
for name,v,factory in [('CStranger',0x101bac60,0x10075f30)]:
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
pin(base+er,40,'export directory');j['export_scan']=dict(named_exports=nn,function_slots=nf)
for i in range(nn):
 name=z(base+u(base+an+4*i));oi=struct.unpack('<H',raw(base+ao+2*i,2))[0];target=base+u(base+af+4*oi)
 if name=='monster_stranger' or 'CStranger' in name:
  j['exports'].append(dict(name=name,entry=hex(target),ordinal=ordinal+oi));pin(base+af+4*oi,4,'export function RVA');pin(base+an+4*i,4,'export name RVA');pin(base+ao+2*i,2,'export ordinal index');string(base+u(base+an+4*i),'export name')

# Skill producer is support, not a new fully reviewed function in this packet.
a=0x100af810;n=0x754;src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c'
asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',str(B)],text=True)
q=raw(a,n);j['skill_producer']=dict(entry=hex(a),bytes=n,source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),native_hex=q.hex(),native_sha256=sha(q),assembly=asm)
j['skill_bindings']=[]
lines=asm.splitlines()
for i,line in enumerate(lines):
 m=re.search(r'fstp\s+DWORD PTR ds:(0x[0-9a-f]+)',line)
 if m and int(m[1],16)in [0x1022682c]:
  window=lines[max(0,i-3):i+1];ps=re.search(r'push\s+(0x[0-9a-f]+)','\n'.join(window));assert ps
  addr=int(ps[1],16);name=string(addr,'skill cvar name')
  j['skill_bindings'].append(dict(global_address=m[1],cvar=name,cvar_address=hex(addr),producer_instructions=window))
assert len(j['skill_bindings'])==1
j['dependencies']=[]
cat=(Path(__file__).parent/'c_prior_reviews.txt').read_text('utf8')
for a in [0x100af810,0x100fc6c0,0x100b4aa0,0x10116990,0x10116a30,0x1011a030,0x100c0200,0x100c1ec0,0x100c19a0]:
 src=ROOT/f'decompiled/server/partial-pass/functions/{hex(a)}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m
 j['dependencies'].append(dict(source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
for source in ['analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h']:
 j['dependencies'].append(dict(source=source,source_sha256=sha((ROOT/source).read_bytes())))
j['monster_descriptors']=[]
for a in range(0x10216e08,0x10216e08+49*16,16):
 typ,name,off,cnt,flags=struct.unpack('<IIIHH',raw(a,16));pin(a,16,'inherited serializer descriptor');s=string(name,'inherited descriptor name')
 j['monster_descriptors'].append(dict(address=hex(a),type=typ,name=s,offset=hex(off),count=cnt,flags=flags))
pin(0x10212df0,8,'two sound sample pointers')
for a in [u(0x10212df0),u(0x10212df4),0x101baea4,0x101aaf1c,0x101aaf80]:string(a,'model, sound or cvar name')
pin(0x10116990,78,'complete precache model wrapper support')
pin(0x10116a30,10,'complete precache sound tailforward support')
pin(0x1011a030,29,'complete SetBounds adapter support')
pin(0x100b4aa0,34,'original engine API table binding')
pin(0x100c1ee2,15,'CBaseMonster Save count49 table10216e08 provenance')
j['interfunction_gaps']=[]
scope=json.loads((OUT/'scope.json').read_text('utf8'))['functions']
for r,t in zip(scope,scope[1:]):
 a=int(r['entry'],16)+r['bytes'];e=int(t['entry'],16);assert e>=a;q=raw(a,e-a)
 j['interfunction_gaps'].append(dict(start=hex(a),end_exclusive=hex(e),bytes_hex=q.hex(),only_padding=all(x in(0xcc,0x90)for x in q)))
j['pe_mapping']=dict(image_base=hex(base),sections=[dict(name=n.rstrip(b'\0').decode(),virtual_size=vs,rva=hex(rva),raw_size=rs,raw_pointer=rp)for n,vs,rva,rs,rp in sections])
for r in j['raw']:
 a=int(r['address'],16)
 for _,_,rva,rs,rp in sections:
  if 0<=a-base-rva and a-base-rva+r['size']<=rs:r['file_offset']=rp+a-base-rva;break
assert sum(s['is_override']for s in j['classes'][0]['slots'])==11
assert all(g['only_padding']for g in j['interfunction_gaps'])
assert {s['entry']for s in j['classes'][0]['slots']if s['is_override']}|{'0x10075f30','0x100766e0'}=={s['entry']for s in scope}
assert j['skill_bindings'][0]['cvar']=='sk_stranger_health'
assert j['exports']==[dict(name='monster_stranger',entry='0x100766e0',ordinal=706)]
print(json.dumps(j,ensure_ascii=True,indent=2))
