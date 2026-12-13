"""PASS287 static roof-boss head instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('rifle_reload_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')


def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 p=Path(__file__).with_name('p287_b.json')
 if not p.exists():p=Path(__file__).with_name('audit-b.json')
 data=json.loads(p.read_text(encoding='utf8'));vm.ins.clear();vm.nextpc.clear()
 for r in data['ranges']:
  a,end=int(r['start'],16),int(r['end_exclusive'],16);q=raw(a,end-a);assert q.hex()==r['native_hex'] and hashlib.sha256(q).hexdigest()==r['native_sha256']
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a}',f'--stop-address={end}',str(BINARY)],text=True);pos=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
    pc=int(parts[0][:-1],16);order.append(pc);vm.ins[pc]=' '.join(parts[2].split())
  assert pos==end;assert [dict(address=hex(pc),instruction=vm.ins[pc])for pc in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 for r in data['raw']:
  q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex'] and hashlib.sha256(q).hexdigest()==r['sha256']
 for r in data['ranges']+data['dependencies']:
  assert hashlib.sha256((ROOT/r['source']).read_bytes()).hexdigest()==r['source_sha256']
 return data

class VM(vm.VM):
 H,V,V2,V3,VT,VT2,G,G2,E,EV,EVT,T,TVT,O,OUT,ANGLES=0x30000,0x31000,0x32000,0x33000,0x34000,0x35000,0x36000,0x37000,0x40000,0x41000,0x42000,0x44000,0x45000,0x46000,0x47000,0x48000
 def __init__(self):
  super().__init__();self.r['ecx']=self.H;self.hooks={};self.cvar=0.;self.gate=1;self.matches=[1,1,1];self.match_i=0;self.visible=1;self.candidate=self.T;self.random=[.05,-.075,.025];self.random_i=0;self.coord_i=0
  self.put(self.H,self.VT);self.put(self.H+4,self.V);self.put(self.H+0x78,0x1234);self.put(self.H+0x7c,0x5678);self.put(self.H+0x368,vm.bits(20));self.put(self.H+0x36c,vm.bits(250));self.vec(self.H+0x2f4,(100,200,300));self.put(self.H+0x184,0x49100);self.put(self.H+0x188,7)
  for v in [self.V,self.V2,self.V3]:
   for off in [0x104,0x10c,0x164,0x170,0x19c,0x1e4]:self.put(v+off,0)
   self.vec(v+8,(1,2,3));self.vec(v+0x20,(4,5,6));self.vec(v+0x50,(91,92,93));self.put(v+0xb4,12);self.put(v+0x164,vm.bits(100));self.put(v+0x170,vm.bits(1));self.put(v+0x1e4,vm.bits(25));self.put(v+0x20c,v+0x800);self.put(v+0x10c,3)
  self.put(self.E,self.EVT);self.put(self.E+4,self.EV);self.put(self.EV+0x170,vm.bits(1));self.put(self.EV+0x20c,0x49000);self.put(self.EV+0xb4,77);self.put(self.EVT+0xd0,0x7700d0);self.put(self.EVT+0x64,0x770064)
  for vt,shift in [(self.VT,0),(self.VT2,0x1000)]:
   for off in [0x124,0x14c,0x114]:self.put(vt+off,0x770000+off+shift)
  self.put(self.T,self.TVT);self.put(self.TVT+0x108,0x770108);self.put(self.O+0x228,0,1);self.vec(self.OUT,(20,30,40));self.vec(self.ANGLES,(31,32,33));self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(50))
  for off in [0x00,0x04,0x08,0x10,0x1c,0x2c,0xb4]:self.put(0x10223000+off,0x780000+off)
  self.put(0x10231f28,0x12348001);self.put(0x10231f20,0xabcdffff);self.put(0x101a1370,0);self.put(0x101a1390,vm.bits(1));self.put(0x101a1eb8,vm.bits(4));self.put(0x101a1dcc,vm.bits(.1));self.put(0x101a1df8,vm.doublebits(.1),8);self.put(0x8004,self.E);self.put(0x8008,0x12345678)
 def vec(self,p,x):
  for i,q in enumerate(x):self.put(p+4*i,vm.bits(q))
 def getvec(self,p):return tuple(vm.value(self.get(p+4*i))for i in range(3))
 def fp(self,x):assert self.fpu_depth==0;self.st0=x;self.fpu_depth=1;self.fp_pushes+=1
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=0xabc123ef;cleanup=0
  if target==0x100687c0:
   old=self.r['esp'];self.r['esp']-=4;self.put(self.r['esp'],0xbeef1234);self.run(target,{0x10068958});self.trace.append(self.pc);self.steps+=1;assert self.get(self.r['esp'])==0xbeef1234;self.r['esp']+=8;assert self.r['esp']==old+4;return
  if target==0x780000:name='begin';e=(name,*[arg(i)for i in range(4)],self.get(self.V+0x164))
  elif target in [0x780008,0x780010]:name='byte' if target==0x780008 else 'short';e=(name,arg(0))
  elif target==0x78001c:name='coord';self.coord_i+=1;e=(name,arg(0),self.coord_i)
  elif target==0x780004:name='end';e=(name,)
  elif target==0x78002c:name='cvar';e=(name,arg(0));self.fp(self.cvar)
  elif target==0x100fc9f0:name='sound';e=(name,*[arg(i)for i in range(7)])
  elif target==0x7700d0:name='gate';e=(name,cx);result=self.gate
  elif target==0x770064:name='damage';e=(name,cx,*[arg(i)for i in range(4)]);cleanup=16
  elif target==0x1000eda0:name='advance';e=(name,cx,arg(0));cleanup=4;self.fp(.123)
  elif target==0x10017780:
   name='match';e=(name,cx,self.match_i);result=self.matches[self.match_i];self.match_i+=1
  elif target in [0x770124,0x771124]:name='look';e=(name,cx,arg(0),target);cleanup=4
  elif target in [0x77014c,0x77114c]:name='candidate';e=(name,cx,target);result=self.candidate
  elif target==0x10017740:name='assign';e=(name,cx,arg(0));cleanup=4
  elif target in [0x10017790,0x100177a0]:name='resolve' if target==0x10017790 else 'resolve2';e=(name,cx);result=self.T
  elif target in [0x770114,0x771114]:name='visible';e=(name,cx,arg(0),target);result=self.visible;cleanup=4
  elif target==0x770108:name='bodytarget';e=(name,cx,arg(0),arg(1));result=self.OUT;cleanup=8;self.vec(arg(0),(999,998,997))
  elif target==0x7800b4:name='random';e=(name,arg(0),arg(1),self.random_i);self.fp(self.random[self.random_i]);self.random_i+=1
  elif target==0x1011a8d0:name='angles';e=(name,arg(0),arg(1),self.getvec(arg(1)));result=self.ANGLES;self.vec(arg(0),(991,992,993))
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(e)
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=cleanup;self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
  # Explicit caller-saved XMM clobber exposes values incorrectly retained over mocks.
  for i in range(6):self.r['xmm'+str(i)]=0x7fc00000
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  local={'cvtpd2ps','addsd','movsd','movq','unpcklps','fadd','fstp','neg','cmovp','ucomisd','comisd','sqrtsd','ucomiss','comiss'}
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in local:
    self.trace.append(pc);self.steps+=1
    if op in ['movsd','movq']:self.wr(ps[0],self.rd(ps[1]))
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&vm.MASK)|((self.rd(ps[1])&vm.MASK)<<32))
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    elif op in ['ucomisd','comisd','ucomiss','comiss']:
     cv=vm.doublevalue if op.endswith('sd')else vm.value;x,y=[cv(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='neg':x=self.rd(tail);self.wr(tail,-x);self.flag(0,x,self.width(tail))
    elif op=='cmovp':
     if self.p:self.wr(ps[0],self.rd(ps[1]))
    elif op=='fadd':assert self.fpu_depth==1;self.st0+=vm.value(self.rd(tail))
    else:
     assert self.fpu_depth==1
     if tail!='st(0)':self.wr(tail,vm.bits(self.st0))
     self.st0=None;self.fpu_depth-=1;self.fp_pops+=1
   else:
    candidates={nxt}
    if op.startswith('j')and tail.startswith('0x'):candidates.add(int(tail,16))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t.startswith('ret')};groups={}
 def go(v,start,group):
  nonlocal cases,steps
  old={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(start,ends);assert old=={r:v.r[r]for r in old};ret=v.pc;inst=vm.ins[ret].split();v.pc=v.get(v.r['esp']);v.r['esp']+=4+(int(inst[1],0)if len(inst)>1 else 0)
  assert v.pc==0xdeadbeef and v.r['esp']==(0x8008 if start in [0x10068740,0x100687c0,0x1006a070]else 0x8004);assert v.get(0x8008)==0x12345678 and v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  cases+=1;steps+=v.steps+1;covered.update(v.trace);covered.add(ret);groups[group]=groups.get(group,0)+1
 def check(a,b):assert a==vm.bits(b)or(math.isnan(vm.value(a))and math.isnan(b)),(hex(a),b)
 def vcheck(v,p,x):
  for i,y in enumerate(x):check(v.get(p+4*i),y)
 # Both scheduling starters: full bodies, mixed precision, no velocity/solid/expiry rewrite.
 for start,now in itertools.product([0x10069ac0,0x10069af0],[0.,-0.,-.1,10.,16777216.,-100.,float('inf'),float('nan')]):
  v=VM();v.put(v.G,vm.bits(now));before=v.getvec(v.V+0x20);go(v,start,'starters');assert not v.events and v.getvec(v.V+0x20)==before and v.get(v.V+0x10c)==3 and v.get(v.H+0x368)==vm.bits(20)
  check(v.get(v.V+0x104),vm.f32(now)+(4 if start==0x10069ac0 else .1));assert v.get(v.H+0x78)==(0x101028e0 if start==0x10069ac0 else 0x10069b60);assert v.get(v.H+0x7c)==(0x10068740 if start==0x10069ac0 else 0x1006a070)
 # DieTouch gate matrix, wrappers and effect order; sign-extended model WORDs.
 for start,present,takedamage,gate,owner,cvar in itertools.product([0x100687c0,0x10068740],[0,1],[0.,-0.,1.,-1.,float('nan')],[0,1,0x100],[0,1],[0.,-0.,1.,-1.,float('nan')]):
  v=VM();v.put(0x8004,v.E if present else 0);v.put(v.EV+0x170,vm.bits(takedamage));v.gate=gate;v.cvar=cvar;v.put(v.V+0x19c,v.O if owner else 0);go(v,start,'death and dart gates')
  names=[e[0]for e in v.events];damage=present and takedamage!=0 and gate!=0
  assert names[:10]==['begin','byte','coord','coord','coord','short','short','byte','byte','end'];assert ('short',0xffff8001)in v.events and ('short',0xffffffff)in v.events
  assert v.events[0]==('begin',4,23,v.V+8,0,vm.bits(-1));assert [e[1]for e in v.events if e[0]=='byte']==[115,247,5];assert [e[1]for e in v.events if e[0]=='coord']==[vm.bits(x)for x in (1,2,3)]
  sound=next(e for e in v.events if e[0]=='sound');assert sound==('sound',v.V+0x800,2,0x101b7dd4 if cvar==0 else 0x101b7dc0,vm.bits(1),vm.bits(.8),0,100)
  assert ('gate'in names)==bool(present and takedamage!=0)and('damage'in names)==bool(damage)
  if damage:assert v.events[-1]==('damage',v.E,v.V,v.O+0x80 if owner else 0,vm.bits(25),2)
  assert v.get(v.V+0x164)==vm.bits(-1)and v.get(v.V+0xb4)==0 and v.get(v.V+0x10c)==0 and v.get(v.H+0x78)==0x101028e0 and v.get(v.H+0x7c)==0x5678 and v.get(v.V+0x104)==vm.bits(11)
 # TrackTouch owner/model exceptions, and the actual nested native DieTouch body.
 for owned,same in itertools.product([0,1],[0,1]):
  v=VM();v.put(v.V+0x19c,0x49000 if owned else 0);v.put(v.EV+0xb4,12 if same else 77);go(v,0x1006a070,'track touch');assert v.get(v.V+0x10c)==0
  if owned or same:assert not v.events and v.get(v.H+0x78)==0x1234 and v.get(v.V+0xb4)==12 and v.get(v.V+0x164)==vm.bits(100)
  else:assert v.events and v.get(v.H+0x78)==0x101028e0
 # Reference math uses explicit float32 operation order; no VM branch/intermediate values.
 f=vm.f32
 def norm(a,yfirst=False):
  x,y,z=a;first,second=(y,x)if yfirst else(x,y);length=f(math.sqrt(f(f(f(first*first)+f(second*second))+f(z*z))))
  if length==0:return (0.,0.,1.)
  inv=f(1/length);return tuple(f(q*inv)for q in a)
 def oracle(pos,vel,lkp,speed,visible,jitter):
  dest=tuple(f(q)for q in lkp)if visible else tuple(f(f(f(q*speed)*f(.1))+p)for q,p in zip(vel,lkp))
  desired=norm(tuple(f(p-q)for p,q in zip(dest,pos)),True)
  x,y,z=vel;length=f(math.sqrt(f(f(f(x*x)+f(y*y))+f(z*z))))
  current=desired if length<.1 else norm(vel)
  out=norm(tuple(f(a+b)for a,b in zip(current,desired)),True)
  if jitter:out=tuple(f(a+b)for a,b in zip(out,(.05,-.075,.025)))
  return dest,tuple(f(a*speed)for a in out)
 # Lifetime ordered boundary including NaN; animation always precedes expiry.
 for now,expiry in itertools.product([9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')]):
  v=VM();v.put(v.G,vm.bits(now));v.put(v.H+0x368,vm.bits(expiry));go(v,0x10069b60,'expiry');assert v.events[0]==('advance',v.H,0);check(v.get(v.V+0x104),now+.1)
  if now>expiry:assert len(v.events)==1 and v.get(v.H+0x7c)==0 and v.get(v.H+0x78)==0x101028e0 and v.get(v.V+0x10c)==3
  else:assert v.get(v.H+0x7c)==0x5678 and v.get(v.V+0x10c)==2
 vectors=[((0,0,0),(0,0,0),(0,0,0)),((0,0,0),(-1,0,0),(10,0,0)),((1,2,3),(.05,0,0),(100,200,300)),((0,0,0),(.1,0,0),(0,10,0)),((1,2,3),(4,5,6),(20,30,40)),((0,0,0),(1e20,-1e20,1e20),(1e20,2e20,3e20)),((0,0,0),(float('nan'),0,0),(10,20,30))]
 for first,second,vis,jitter,speed,vec in itertools.product([0,1],[0,1],[0,1],[0,1],[0.,-3.,250.],vectors):
  v=VM();pos,vel,lkp=vec;pos=tuple(map(f,pos));vel=tuple(map(f,vel));lkp=tuple(map(f,lkp));v.vec(v.V+8,pos);v.vec(v.V+0x20,vel);v.vec(v.H+0x2f4,lkp);v.vec(v.OUT,lkp);v.put(v.H+0x36c,vm.bits(speed));v.matches=[first,second,1];v.visible=vis;v.put(v.V+0x19c,v.O);v.put(v.O+0x228,0x20 if jitter else 0,1);go(v,0x10069b60,'tracking math and acquisition');names=[e[0]for e in v.events]
  dest,out=oracle(pos,vel,lkp,speed,bool(second and vis),jitter);vcheck(v,v.H+0x2f4,dest);vcheck(v,v.V+0x20,out);vcheck(v,v.V+0x50,(31,32,33));assert v.get(v.V+0x10c)==2 and v.r['eax']==1
  assert ('look'in names)==(not first)and('assign'in names)==(not first)and('visible'in names)==bool(second)and('bodytarget'in names)==bool(second and vis)
  if not first:assert ('look',v.H,0x200,0x770124)in v.events and ('assign',v.H+0x184,v.T)in v.events
  if second and vis:assert next(e for e in v.events if e[0]=='bodytarget')[1::2]==(v.T,v.V+8)
  assert names.count('random')==(3 if jitter else 0)
  for e in v.events:
   if e[0]=='random':assert e[1:3]==(vm.bits(-.1),vm.bits(.1))
 # Callback mutation: fresh V per effect coordinate, post-sound target and post-damage cleanup.
 v=VM();v.vec(v.V2+8,(21,22,23));v.vec(v.V3+8,(31,32,33));v.hooks['begin']=lambda q:q.put(q.H+4,q.V2)
 v.hooks['coord']=lambda q:q.put(q.H+4,q.V3 if q.coord_i==1 else q.V)
 v.hooks['cvar']=lambda q:q.put(q.H+4,q.V2)
 v.hooks['gate']=lambda q:(q.put(q.H+4,q.V3),q.put(q.V3+0x19c,q.O),q.put(q.V3+0x1e4,vm.bits(79)))
 v.hooks['damage']=lambda q:(q.put(q.H+4,q.V2),q.put(0x10223188,q.G2))
 go(v,0x100687c0,'death callback reloads');assert [e[1]for e in v.events if e[0]=='coord']==[vm.bits(21),vm.bits(32),vm.bits(3)];assert next(e for e in v.events if e[0]=='sound')[1]==v.V2+0x800;assert v.events[-1]==('damage',v.E,v.V3,v.O+0x80,vm.bits(79),2);assert v.get(v.V2+0xb4)==0 and v.get(v.V2+0x104)==vm.bits(51)and v.get(v.V+0xb4)==12
 # Cached vtable at ResolvePrivate, fresh table after search and fresh V after BodyTarget.
 v=VM();v.matches=[0,1,0];v.hooks['look']=lambda q:q.put(q.H,q.VT2);v.hooks['resolve']=lambda q:q.put(q.H,q.VT)
 v.hooks['bodytarget']=lambda q:(q.put(q.H+4,q.V2),q.put(0x10223188,q.G2));v.hooks['angles']=lambda q:q.put(q.H+4,q.V3)
 go(v,0x10069b60,'tracking callback reloads');assert ('candidate',v.H,0x77114c)in v.events and ('visible',v.H,v.T,0x771114)in v.events
 assert v.get(v.V2+0x104)==vm.bits(50.1)and v.get(v.V+0x10c)==3 and v.get(v.V3+0x10c)==2 and v.r['eax']==0;vcheck(v,v.V3+0x50,(31,32,33))
 # RNG caches V independently for each component; changed ownership is not retested.
 v=VM();v.put(v.V+0x19c,v.O);v.put(v.O+0x228,0x20,1)
 def change(q):
  q.put(q.H+4,q.V2 if q.random_i==1 else q.V3);q.put(q.O+0x228,0,1)
 v.hooks['random']=change;go(v,0x10069b60,'jitter cached vectors');assert v.random_i==3;check(v.get(v.V2+0x24),5-.075);check(v.get(v.V3+0x28),f(f(6+.025)*250));check(v.get(v.V3+0x20),1000);assert v.get(v.V3+0x10c)==2
 # Candidate pointer is forwarded even NULL; final handle probe determines incidental EAX.
 v=VM();v.matches=[0,0,0];v.candidate=0;go(v,0x10069b60,'null candidate');assert ('assign',v.H+0x184,0)in v.events and v.r['eax']==0
 # Attacker pointer arithmetic is raw modulo32, including wrap to NULL.
 v=VM();v.put(v.V+0x19c,0xffffff80);go(v,0x100687c0,'owner wrap');assert v.events[-1]==('damage',v.E,v.V,0,vm.bits(25),2)
 missing=sorted(set(vm.ins)-covered);allowed=[0x10069d28,0x10069dc7,0x10069e05,0x10069e0d,0x10069e15,0x10069e1d,0x10069ed9];assert missing==allowed,[(hex(p),vm.ins[p])for p in missing]
 report='# PASS287 B decoded-instruction fixture report\n\n'+f'PASS: {cases} cases; {steps} decoded instruction steps; {len(covered)}/{len(vm.ins)} primary instructions visited. All 6 bodies have entry-to-return fixtures; all 1867 PE bytes and canonical source hashes independently revalidated.\n\n'+''.join(f'- {g}: {n} cases.\n'for g,n in groups.items())+'\nStatic-only instructions:\n'+''.join(f'- `{hex(p)}` `{vm.ins[p]}`.\n'for p in missing)+'\nThe three CRT sqrt fallbacks require a negative sum of squares; four zero-speed normalization instructions are dominated by the earlier speed < 0.1 branch. No forced-PC coverage. All seven read and pinned, not fixture-executed.\n\nExternal mocks: engine message calls/CVar/RNG, EmitSound, target predicates/damage, animation advance, EHANDLE helpers, monster search/candidate/visibility/BodyTarget, VectorAngles. Calls enforce stack cleanup and clobber EAX/ECX/EDX/XMM0–5, preserve nonvolatiles, track ST0 push/pop. TrackTouch executes actual decoded DieTouch as a nested call; DartTouch executes the actual tail jump. Semantic reference vector math is only an oracle compared against decoded instructions, never counted alone.\n\nLimits: no DLL/game execution, no scheduler/collision/network/audio/engine math validation, no live RNG, no MXCSR rounding/FTZ/DAZ or x87 80-bit exceptional payload/precision proof. NaN checks compare category, not payload. Synthetic callbacks test ordering only, not whether real engine callbacks mutate objects this way.\n'
 Path(__file__).with_name('p287_b_fixtures.md').write_text(report,encoding='utf8');print(report)
if __name__=='__main__':run()
