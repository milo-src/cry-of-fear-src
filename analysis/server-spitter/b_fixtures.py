"""Bounded CSpitter decoded instruction fixtures. Stdout only; never execute DLL."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py';H=lambda q:hashlib.sha256(q).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('sewer_combat_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
OWN={0x10073120,0x10073300,0x100735a0,0x10073c50}

def prepare():
 data=json.loads((P/'native.json').read_text('utf8'));support=json.loads((P/'b_support.json').read_text('utf8'));b=Path(data['binary']).read_bytes();assert H(b)==data['binary_sha256']==support['binary_sha256'];nt=int.from_bytes(b[60:64],'little');o=nt+24;ss=o+int.from_bytes(b[nt+20:nt+22],'little');base=int.from_bytes(b[o+28:o+32],'little');sec=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[nt+6:nt+8],'little'))]
 def raw(a,n):
  for _,_,v,s,p in sec:
   k=a-base-v
   if 0<=k and k+n<=s:return b[p+k:p+k+n]
  raise AssertionError((a,n))
 cat=(P/'b_prior_reviews.txt').read_text('utf8')
 for r in support['raw']:
  q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex']and H(q)==r['sha256']
 for r in support['dependencies']:assert H((ROOT/r['source']).read_bytes())==r['source_sha256']and r.get('review','')in cat
 vm.ins.clear();vm.nextpc.clear();ends={}
 for r in data['ranges']:
  a,z=int(r['entry'],16),int(r['end_exclusive'],16)
  if a not in OWN:continue
  q=raw(a,z-a);assert q.hex()==r['native_hex']and H(q)==r['native_sha256'];src=(ROOT/r['source']).read_bytes();assert H(src)==r['source_sha256'];m=re.search(rb'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',src);assert int(m[1],16)==a and int(m[2],16)+1==z
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',data['binary']],text=True);pc=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==z and[dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[z])));ends[a]={x for x in order if vm.ins[x].startswith('ret')}
 assert set(ends)==OWN
 return support,ends


# CPU implementation below.
class CPU(vm.VM):
 M,V,V2,VT,G,G2,T,TV,TV2,TT,EV,I,TR,S=range(0x20000,0x2e000,0x1000)
 T2,TVB,T3,TVC=0x30000,0x31000,0x32000,0x33000
 def __init__(self,data):
  super().__init__();self.hooks={};self.seen={};self.alive=1;self.force=20.;self.result=0x98765432;self.valid=[0,0];self.resolve=[];self.sphere=[];self.floats=[];self.yaw=0.;self.controller=123.;self.attachment=(10.,20.,30.);self.normal=(.25,.5,.75)
  for a,n in[(self.M,0x400),(self.V,0x300),(self.V2,0x300),(self.VT,0x300),(self.G,0x100),(self.G2,0x100),(self.T,0x100),(self.TV,0x300),(self.TV2,0x300),(self.T2,0x100),(self.TVB,0x300),(self.T3,0x100),(self.TVC,0x300),(self.I,0x300)]:
   for i in range(n):self.put(a+i,0,1)
  for r in data['raw']:
   for i,b in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,b,1)
  self.r['ecx']=self.M;self.put(self.M,self.VT);self.put(self.M+4,self.V)
  for t,v in[(self.T,self.TV),(self.T2,self.TVB),(self.T3,self.TVC)]:self.put(t+4,v);self.vec(v+8,[100,200,300]);self.vec(v+0x178,[1,2,3]);self.put(v,0x80)
  for off in[8,0x13c,0xbc,0x238]:self.put(self.VT+off,0x780000+off)
  for a in[0x102230b4,0x10223000,0x10223004,0x10223008,0x10223010,0x1022301c]:self.put(a,a-0x10000000)
  self.put(0x10223188,self.G)
  for g,n in[(self.G,10),(self.G2,100)]:self.put(g,vm.bits(n));self.put(g+0x98,self.S)
  self.text(self.S+0x80,'player');self.text(self.S+0xa0,'door_target');self.text(self.S+0xc0,'monster')
  for v in[self.V,self.V2]:self.put(v+0x20c,v+0x800);self.put(v+0x164,vm.bits(100));self.vec(v+0x20,[1,2,3]);self.vec(v+8,[3,4,5])
  self.put(self.M+0x368,vm.bits(9));self.put(self.M+0x180,0x10);self.put(self.M+0x21c,0x1234);self.put(0x10231f28,0x8123,2);self.put(0x10231f20,0xfffe,2)
 def width(self,x):return 128 if x.startswith('XMMWORD PTR') else super().width(x)
 def wr(self,x,v):
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def vec(self,a,v):
  for i,x in enumerate(v):self.put(a+4*i,vm.bits(x))
 def vector(self,a):return tuple(self.get(a+4*i)for i in range(3))
 def fp(self,x):assert self.fpu_depth==0;self.st0=x;self.fpu_depth=1;self.fp_pushes+=1
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0;res=self.result
  if t==0x78013c:name='init';ev=(name,cx)
  elif t==0x780008:name='schedule';pop=4;ev=(name,cx,arg(0))
  elif t==0x7800bc:name='alive';res=self.alive;ev=(name,cx)
  elif t==0x780238:name='pain';ev=(name,cx)
  elif t==0x10087da0:name='force';pop=4;ev=(name,cx,arg(0));self.fp(self.force)
  elif t==0x1008bc50:name='base_damage';pop=16;ev=(name,cx,*[arg(i)for i in range(4)])
  elif t==0x101186b0:name='sphere';res=self.sphere.pop(0);ev=(name,arg(0),arg(1),arg(2),res)
  elif t==0x100c20c0:name='sequence';pop=4;ev=(name,cx,self.string(arg(0)))
  elif t==0x10101ff0:name='firetargets';ev=(name,self.string(arg(0)),*[arg(i)for i in range(1,5)])
  elif t==0x10017780:name='valid';res=self.valid.pop(0);ev=(name,cx,res)
  elif t==0x100177a0:name='resolve';res=self.resolve.pop(0);ev=(name,cx,res)
  elif t==0x100c2760:name='yaw';pop=12;ev=(name,cx,*[arg(i)for i in range(3)]);self.fp(self.yaw)
  elif t==0x1000eb70:name='controller';pop=8;ev=(name,cx,arg(0),arg(1));self.fp(self.controller)
  elif t==0x10119320:name='makevectors';ev=(name,arg(0),self.vector(arg(0)))
  elif t==0x1000e7c0:name='attachment';pop=12;ev=(name,cx,arg(0));self.vec(arg(1),self.attachment);self.vec(arg(2),[77,88,99])
  elif t==0x10017e70:name='normalize';pop=4;ev=(name,cx,self.vector(cx),arg(0));res=arg(0);self.vec(arg(0),self.normal)
  elif t==0x2230b4:name='randomfloat';ev=(name,arg(0),arg(1));self.fp(vm.f32(self.floats.pop(0)))
  elif t==0x223000:name='begin';ev=(name,arg(0),arg(1),self.vector(arg(2)),arg(3))
  elif t in[0x223008,0x223010,0x22301c]:name={0x223008:'byte',0x223010:'short',0x22301c:'coord'}[t];ev=(name,arg(0))
  elif t==0x223004:name='end';ev=(name,)
  elif t==0x10041ce0:name='shoot';ev=(name,*[arg(i)for i in range(7)])
  elif t==0x100c0430:name='base_think';ev=(name,cx)
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res&0xffffffff,ecx=0xcccccccc,edx=0xdddddddd);self.r['esp']+=pop
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['mulsd','cvtpd2ps','movq','unpcklps','fstp','jb','ucomisd','sqrtsd','fadd']:
    self.trace.append(pc);self.steps+=1
    if op=='mulsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))*vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='movq':self.wr(ps[0],self.rd(ps[1])&0xffffffffffffffff)
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='jb':
     if self.c:nxt=int(tail,16)
    elif op=='ucomisd':
     x,y=vm.doublevalue(self.rd(ps[0])),vm.doublevalue(self.rd(ps[1]));nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    elif op=='fadd':assert self.fpu_depth==1;self.st0+=vm.value(self.rd(tail))
    else:
     assert self.fpu_depth==1
     if tail!='st(0)':self.wr(tail,vm.bits(self.st0))
     self.st0=None;self.fpu_depth=0;self.fp_pops+=1
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data,ends=prepare();coverage=set();cases=steps=0;groups={}
 def go(v,a,args=()):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  v.put(0x8004+4*len(args),0xa55ac33c);saved={r:v.r[r]for r in['ebp','ebx','esi','edi']};v.run(a,ends[a]);v.trace.append(v.pc);v.steps+=1
  op=vm.ins[v.pc].split();cleanup=int(op[1],0)if len(op)>1 else 0;assert cleanup==len(args)*4 and v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.get(0x8004+len(args)*4)==0xa55ac33c and saved=={r:v.r[r]for r in saved};assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  coverage.update(v.trace);steps+=v.steps;cases+=1;groups[hex(a)]=groups.get(hex(a),0)+1
 def eqbits(a,b):assert a==b or(math.isnan(vm.value(a))and math.isnan(vm.value(b))),(hex(a),hex(b))
 def eq(a,f):eqbits(a,vm.bits(f))
 def trunc(x):
  x=vm.f32(x);return (0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))&0xffffffff
 # Exported activation always executes inherited init before setting m_iActivated.
 for activated in[0,1,0xffffffff]:
  v=CPU(data);v.put(v.M+0x370,activated);v.put(v.M+0x374,7);v.hooks['init']=lambda q,n:(q.put(q.M+0x370,9),q.put(q.M+0x78,0xdead));go(v,0x10073120);assert v.events==[('init',v.M)]and v.get(v.M+0x370)==1 and v.get(v.M+0x374)==7 and v.get(v.M+0x78)==0xdead
 for active,activating in itertools.product([0,1,0xffffffff],[0,1,0xffffffff]):
  if not(active or activating):continue
  v=CPU(data);v.put(v.M+0x370,active);v.put(v.M+0x374,activating);go(v,0x10073300);assert v.events==[('schedule',v.M,vm.bits(.1))]
 for label,target in itertools.product(['','player','Player','playerx','play','plaYer','monster','z'],[0,0xa0]):
  v=CPU(data);v.text(v.S+0x80,label);v.sphere=[v.T,0];v.put(v.V+0x1cc,target);go(v,0x10073300)
  assert v.events[0]==('sphere',0,v.V+8,vm.bits(128),v.T)
  if label=='player':
   assert v.events[1:3]==[('sequence',v.M,'appear'),('schedule',v.M,0x3f28f5c3)]and v.get(v.M+0x78)==0x10073120 and v.get(v.M+0x374)==1 and v.get(v.M+0x368)==vm.bits(11)
   if target:assert v.events[-1]==('firetargets','door_target',v.T,v.T,3,0)
   else:assert len(v.events)==3
  else:assert v.events[-2:]==[('sphere',v.T,v.V+8,vm.bits(128),0),('schedule',v.M,vm.bits(.1))]
 v=CPU(data);v.sphere=[0];go(v,0x10073300);assert v.events==[('sphere',0,v.V+8,vm.bits(128),0),('schedule',v.M,vm.bits(.1))]
 # Continue using the prior search object while freshly taking monster origin and classname globals.
 v=CPU(data);v.put(v.TV,0xc0);v.sphere=[v.T,v.T2];v.hooks['sphere']=lambda q,n:q.put(q.M+4,q.V2)if n==1 else None;v.hooks['schedule']=lambda q,n:(q.put(0x10223188,q.G2),q.put(q.V2+0x1cc,0xa0),q.put(q.M+0x78,0xdead));go(v,0x10073300);assert v.events[1]==('sphere',v.T,v.V2+8,vm.bits(128),v.T2)and v.get(v.M+0x368)==vm.bits(101)and v.get(v.M+0x78)==0x10073120 and v.events[-1]==('firetargets','door_target',v.T2,v.T2,3,0)
 # Deadlines: strict ordered now>deadline; even an alive no-shot path receives a new cooldown.
 for deadline,now,alive in itertools.product([9.,10.,11.,math.nan],[10.,math.nan],[0,1,0x100]):
  v=CPU(data);v.put(v.M+0x368,vm.bits(deadline));v.put(v.G,vm.bits(now));v.alive=alive;v.floats=[1.5];go(v,0x100735a0);expired=now>deadline
  assert v.seen.get('alive',0)==int(expired)and v.seen.get('randomfloat',0)==int(expired and bool(alive));eq(v.get(v.M+0x368),vm.f32(vm.f32(now+1)+1.5)if expired and alive else deadline);assert v.events[-1]==('base_think',v.M)
 # Two checks differ: first false skips controller; second false resets controller1 tozero.
 v=CPU(data);v.valid=[1,0,0];v.floats=[0];go(v,0x100735a0);assert ('controller',v.M,1,0)in v.events and v.fp_pushes==v.fp_pops==2
 for yaw in[-721.,-540.,-181.,-180.,-0.,180.,181.,540.,721.,math.nan,math.inf,-math.inf]:
  v=CPU(data);v.yaw=yaw;v.valid=[1,1,0];v.resolve=[v.T];v.floats=[0];go(v,0x100735a0);r=vm.f32(yaw)
  if r>180:r=vm.f32(r-360)
  if r< -180:r=vm.f32(r+360)
  c=[e for e in v.events if e[0]=='controller'][0];eq(c[3],r);assert ('yaw',v.M,*map(vm.bits,[97,196,295]))in v.events and v.fp_pushes==v.fp_pops==3
 # First monster pev snapshot survives resolver; after yaw callback a fresh monster yaw is used.
 v=CPU(data);v.valid=[1,1,0];v.resolve=[v.T];v.floats=[0];v.yaw=200;v.vec(v.V2+8,[1000,2000,3000]);v.put(v.V2+0x54,vm.bits(50));v.hooks['resolve']=lambda q,n:q.put(q.M+4,q.V2);go(v,0x100735a0);assert ('yaw',v.M,*map(vm.bits,[97,196,295]))in v.events and ('controller',v.M,1,vm.bits(150))in v.events
 # Shots use independent enemy resolutions for view_ofs and origin. Spread is not renormalized.
 for flags,modela,modelb,spread in itertools.product([0,0x10,0x100,0x110],[0,0x7fff,0x8000,0xffff],[1,0xffff],[(-.05,.05,-.05),(0.,0.,0.)]):
  v=CPU(data);v.valid=[0,1];v.resolve=[v.T2,v.T3];v.floats=list(spread)+[2]if flags&0x10 else[2];v.put(v.M+0x180,flags);v.put(0x10231f28,modela,2);v.put(0x10231f20,modelb,2);v.vec(v.TVB+0x178,[7,8,9]);v.vec(v.TVC+8,[101,202,303]);go(v,0x100735a0)
  assert v.events[-1]==('base_think',v.M)and v.get(v.M+0x368)==vm.bits(13)
  if not flags&0x10:assert 'shoot'not in v.seen;continue
  norm=[e for e in v.events if e[0]=='normalize'][0];assert norm[2]==tuple(map(vm.bits,[98,190,282]))
  signed16=lambda x:(x if x<0x8000 else x-0x10000)&0xffffffff
  wire=[e for e in v.events if e[0]in['begin','byte','coord','short','end']];assert wire==[('begin',4,23,tuple(map(vm.bits,[10,20,30])),0),('byte',115),('coord',vm.bits(10)),('coord',vm.bits(20)),('coord',vm.bits(30)),('short',signed16(modela)),('short',signed16(modelb)),('byte',247),('byte',4),('end',)]
  velocity=[vm.bits(vm.f32(vm.f32(a+vm.f32(b))*900))for a,b in zip(v.normal,spread)];assert ('shoot',v.V,*map(vm.bits,v.attachment),*velocity)in v.events
  assert [e[1:]for e in v.events if e[0]=='randomfloat']==[(0xbd4ccccd,0x3d4ccccd),(0xbd4ccccd,0x3d4ccccd),(0xbd4ccccd,0),(0,vm.bits(2))]
  assert [e[2]for e in v.events if e[0]=='sequence']==['spit']
 # Fresh sprite reads across callbacks; shooting owner after sequence; clock after cooldown RNG.
 v=CPU(data);v.valid=[0,1];v.resolve=[v.T,v.T];v.floats=[0,0,0,1.5];v.hooks['short']=lambda q,n:q.put(0x10231f20,0x8001,2)if n==1 else None;v.hooks['sequence']=lambda q,n:q.put(q.M+4,q.V2);v.hooks['randomfloat']=lambda q,n:q.put(0x10223188,q.G2)if n==4 else None;go(v,0x100735a0);assert ('short',0xffff8001)in v.events and [e for e in v.events if e[0]=='shoot'][0][1]==v.V2 and v.get(v.M+0x368)==vm.bits(102.5)
 v=CPU(data);v.valid=[0,0];v.floats=[1];v.hooks['base_think']=lambda q,n:q.put(q.M+0x368,vm.bits(-20));go(v,0x100735a0);assert v.get(v.M+0x368)==vm.bits(-20)
 # Damage oracle follows float32 operation order and double0.3. Force remains explicitly mocked.
 for kind,origin,damage,alive,gate in itertools.product([0,2,3,6,0x80000002],[(0.,0.,0.),(3.,4.,0.),(-3.,0.,4.)],[0.,10.,-3.5],[0,1,0x100],[0,1,0x100]):
  v=CPU(data);v.vec(v.V+8,origin);v.alive=alive;v.put(v.M+0x1fc,gate);go(v,0x10073c50,[v.I,0x1234,vm.bits(damage),kind])
  scale=vm.f32(float(vm.f32(damage))*.3)if kind==2 else damage;assert v.events[-1]==('base_damage',v.M,v.I,0x1234,vm.bits(scale),kind)and v.r['eax']==v.result
  assert v.seen.get('force',0)==int(kind==2)and v.seen.get('pain',0)==int(bool(alive)and(gate&255)==0)
  if kind==2:
   assert v.events[0]==('force',v.M,vm.bits(damage));length=vm.f32(math.sqrt(vm.f32(vm.f32(vm.f32(origin[1]*origin[1])+vm.f32(origin[0]*origin[0]))+vm.f32(origin[2]*origin[2]))));direction=(0,0,1)if length==0 else tuple(vm.f32(x*vm.f32(1/length))for x in origin)
   assert v.vector(v.V+0x20)==tuple(vm.bits(vm.f32(vm.f32(d*20)+n))for d,n in zip(direction,[1,2,3]))
  else:assert v.vector(v.V+0x20)==tuple(map(vm.bits,[1,2,3]))
 for origin in[(math.nan,0,0),(math.inf,0,0),(-math.inf,0,0)]:
  v=CPU(data);v.vec(v.V+8,origin);go(v,0x10073c50,[v.I,0,vm.bits(10),2]);eq(v.get(v.V+0x20),math.nan)
  for off,n in[(0x24,2),(0x28,3)]:eq(v.get(v.V+off),math.nan if math.isnan(origin[0])else n)
 for force in[0.,-20.,math.nan,math.inf,-math.inf]:
  v=CPU(data);v.force=force;v.vec(v.V+8,[0,0,0]);go(v,0x10073c50,[v.I,0,vm.bits(-10),2]);eq(v.get(v.V+0x28),force+3);eq(v.get(v.V+0x20),0*force+1);assert v.events[-1][4]==vm.bits(-3)
 v=CPU(data);v.vec(v.V+8,[3,4,0]);v.vec(v.V2+0x20,[100,200,300]);v.hooks['force']=lambda s,n:(s.put(s.M+4,s.V2),s.put(0x800c,vm.bits(20)));v.hooks['pain']=lambda s,n:(s.put(0x8004,s.I+4),s.put(0x8008,0x8765),s.put(0x800c,vm.bits(999)),s.put(0x8010,6));go(v,0x10073c50,[v.I,0,vm.bits(10),2]);assert v.vector(v.V2+0x20)==tuple(map(vm.bits,[112,216,300]));assert v.events[0]==('force',v.M,vm.bits(10))and v.events[-1]==('base_damage',v.M,v.I+4,0x8765,vm.bits(6),6)
 v=CPU(data);v.vec(v.V+8,[13,24,35]);v.vec(v.I+0xc4,[9,18,28]);v.vec(v.I+0xd0,[11,22,32]);go(v,0x10073c50,[v.I,0,vm.bits(10),2]);delta=[3,4,5];length=vm.f32(math.sqrt(50));assert v.vector(v.V+0x20)==tuple(vm.bits(vm.f32(vm.f32(vm.f32(q*vm.f32(1/length))*20)+n))for q,n in zip(delta,[1,2,3]))
 # Distinguish the literal double0.3 from a rounded float0.3 multiplier.
 for damage in[3.,7.,100.9,12345.67,math.nan,math.inf,-math.inf]:
  v=CPU(data);go(v,0x10073c50,[v.I,0,vm.bits(damage),2]);actual=v.events[-1][4];expected=vm.bits(float(vm.f32(damage))*.3);eqbits(actual,expected)
  if math.isfinite(damage):assert expected!=vm.bits(vm.f32(damage)*vm.f32(.3))
 # Alive callback mutations affect the later waiting BYTE gate; saved damage precedes this callback.
 v=CPU(data);v.hooks['alive']=lambda s,n:(s.put(s.M+0x1fc,1,1),s.put(0x800c,vm.bits(99)));go(v,0x10073c50,[v.I,0,vm.bits(10),3]);assert 'pain'not in v.seen and v.events[-1][4]==vm.bits(10)
 missing=sorted(set(vm.ins)-coverage);assert missing==[0x10073d0c],[(hex(x),vm.ins[x])for x in missing]
 return dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),groups=groups,missing=[dict(address=hex(x),instruction=vm.ins[x])for x in missing],target_executed=False,limits=['External calls, normalizer, EHANDLE resolvers, controller/yaw, projectile and inherited Think are explicit mocks.','Native x87 FADD of fixture float32 inputs uses an exact host-double sum before float32 store; arbitrary extended-precision environments are not claimed.','CRT negative-sqrt fallback static-only: squared float sum is nonnegative or unordered under ordinary masked FP.','No original DLL/game execution or runtime equivalence.'])
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
