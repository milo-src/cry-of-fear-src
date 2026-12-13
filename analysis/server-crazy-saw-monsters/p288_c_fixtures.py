"""Bounded decoded sawrunner instructions; explicit external mocks, no DLL execution."""
from pathlib import Path
import json,struct,hashlib,subprocess,re,shutil,importlib.util,itertools,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('roof_sawrunner_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
def prepare():
 d=json.loads((P/'p288_c.json').read_text('utf8'));b=Path(d['binary']).read_bytes();H=lambda q:hashlib.sha256(q).hexdigest();assert H(b)==d['binary_sha256'];pe=int.from_bytes(b[60:64],'little');o=pe+24;ss=o+int.from_bytes(b[pe+20:pe+22],'little');base=int.from_bytes(b[o+28:o+32],'little');secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[pe+6:pe+8],'little'))]
 def raw(a,n):
  for _,_,v,s,p in secs:
   k=a-base-v
   if 0<=k and k+n<=s:return b[p+k:p+k+n]
  raise AssertionError((a,n))
 for r in d['raw']:assert raw(int(r['address'],16),r['bytes']).hex()==r['bytes_hex']and H(raw(int(r['address'],16),r['bytes']))==r['sha256']
 for r in d['ranges']+d['dependencies']:assert H((ROOT/r.get('source',r.get('path'))).read_bytes())==r.get('source_sha256',r.get('sha256'))
 cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
 for r in d['dependencies']:
  if 'catalog_review'in r:assert r['catalog_review']in cat
 vm.ins.clear();vm.nextpc.clear();ends={}
 for r in d['ranges']:
  a,z=int(r['entry'],16),int(r['end_exclusive'],16);assert raw(a,z-a).hex()==r['native_hex']and H(raw(a,z-a))==r['native_sha256'];s=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',d['binary']],text=True);pc=a;order=[]
  for l in s.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',l)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==z and [dict(address=hex(a),instruction=vm.ins[a])for a in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[z])));ends[a]={x for x in order if vm.ins[x].startswith('ret')}
 return d,ends
class AccessFault(Exception):pass
class CPU(vm.VM):
 M,V,V2,VT,G,T,TV,EV,I,A,AT,O,OT,ED,OE,SB=0x30000,0x31000,0x32000,0x33000,0x34000,0x35000,0x36000,0x37000,0x38000,0x39000,0x3a000,0x3b000,0x3c000,0x40000,0x41000,0x42000
 def __init__(self,data,ends):
  super().__init__();self.ends=ends;self.r['ecx']=self.M;self.rng=[];self.cvar=16.;self.force=20.;self.melee=self.T;self.mask=0x4000;self.alive=1;self.isplayer=1;self.fallback=0;self.allocate=self.M;self.create=self.ED;self.base_result=0x87654321;self.events=[];self.hooks={};self.seen={};self.init_snapshot=None
  for a,n in[(self.M,0x36c),(self.V,0x300),(self.V2,0x300),(self.VT,0x244),(self.G,0xa0),(self.T,0x100),(self.TV,0x300),(self.EV,4),(self.I,0x300),(self.A,0x700),(self.AT,0x100),(self.O,0x100),(self.OT,0x100),(self.ED,0x400),(self.OE,0x400),(self.SB,0x100)]:
   for i in range(n):self.put(a+i,0,1)
  for row in data['raw']:
   for i,x in enumerate(bytes.fromhex(row['bytes_hex'])):self.put(int(row['address'],16)+i,x,1)
  for a in [0x10222f9c,0x10223044,0x102230b0,0x1022302c,0x1022305c,0x10222f50]:self.put(a,a-0x10000000)
  self.put(self.M,self.VT);self.put(self.M+4,self.V);self.put(self.T+4,self.TV);self.put(self.G,vm.bits(10));self.put(0x10223188,self.G);self.put(self.G+0x98,self.SB);self.text(self.SB+0x10,'models/custom.mdl');self.text(self.SB+0x40,'monster_sawrunner')
  for v in[self.V,self.V2]:self.put(v+0x20c,v+0x800);self.put(v,0x40);self.put(v+0x1a8,0x20);self.put(v+0x164,vm.bits(100));self.vec(v+8,[3,4,0]);self.vec(v+0x20,[1,2,3]);self.put(v+0x19c,self.OE)
  self.put(self.M+0x368,vm.bits(9));self.put(self.VT+0x30,0x1006bc20);self.put(self.VT+0x13c,0x100c0200);self.put(self.VT+0xbc,0x7700bc);self.put(self.VT+0x238,0x770238);self.put(self.VT+0x144,0x770144)
  self.put(self.I+0x20c,self.ED);self.put(self.ED+0x7c,self.A);self.put(self.ED+0x80+0x20c,self.ED);self.put(self.A,self.AT);self.put(self.AT+0xd0,0x7700d0);self.put(self.OE+0x7c,self.O);self.put(self.O,self.OT);self.put(self.OT+0x54,0x770054)
  self.vec(self.G+0x28,[1,2,3]);self.vec(self.G+0x40,[4,5,6]);self.vec(self.TV+0x20,[10,20,30]);self.put(self.TV+0x1a8,0x28)
  self.put(0x10226800,vm.bits(250));self.put(0x10226804,vm.bits(12.75));self.put(0x10226808,vm.bits(25.75));self.put(0x8004,0x12345678)
 def get(self,a,n=4):
  if a<0x1000:raise AccessFault(('read',hex(a),n))
  return super().get(a,n)
 def put(self,a,v,n=4):
  if a<0x1000:raise AccessFault(('write',hex(a),n))
  super().put(a,v,n)
 def vec(self,a,v):
  for i,x in enumerate(v):self.put(a+4*i,vm.bits(x))
 def vector(self,a):return tuple(self.get(a+4*i)for i in range(3))
 def width(self,x):return 128 if x.startswith('XMMWORD PTR')else super().width(x)
 def wr(self,x,v):
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0;res=self.base_result
  if target in[0x1006bc20,0x1006b6b0]:
   assert cx==self.M;self.events.append(('own',hex(target)));self.invoke(target,self.ends[target]);self.trace.append(self.pc);self.steps+=1;return
  if target==0x2230b0:
   name='rng';assert self.rng,'missing RNG value';res=self.rng.pop(0)&0xffffffff;ev=(name,arg(0),arg(1),res)
  elif target==0x22302c:
   name='cvar';ev=(name,self.string(arg(0)));assert self.fpu_depth==0;self.st0=self.cvar;self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x10087da0:
   name='force';pop=4;ev=(name,cx,arg(0));assert self.fpu_depth==0;self.st0=self.force;self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x10087950:name='melee';pop=20;res=self.melee;ev=(name,cx,*[arg(i)for i in range(5)])
  elif target==0x100fc9f0:name='emit';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif target in[0x10116990,0x10116a30]:name='model'if target==0x10116990 else'sound';ev=(name,self.string(arg(0)))
  elif target==0x222f50:name='setmodel';ev=(name,arg(0),self.string(arg(1)))
  elif target==0x1011a030:name='bounds';ev=(name,arg(0),self.vector(arg(1)),self.vector(arg(2)))
  elif target==0x100c0200:name='init';ev=(name,cx);self.init_snapshot=dict(self.mem)
  elif target==0x100bf310:name='base_event';pop=4;ev=(name,cx,arg(0))
  elif target==0x100bf880:name='base_mask';ev=(name,cx);res=self.mask
  elif target==0x1008ac70:name='shouldgib';pop=4;res=0;ev=(name,cx,arg(0))
  elif target==0x10087940:raise AssertionError('unreachable gib body')
  elif target==0x100befc0:name='award';pop=8;ev=(name,cx,arg(0),arg(1))
  elif target==0x22305c:name='fallback';ev=(name,arg(0));res=self.fallback
  elif target==0x7700d0:name='isplayer';ev=(name,cx);res=self.isplayer
  elif target==0x770054:name='owner';pop=4;ev=(name,cx,arg(0))
  elif target==0x770144:name='death_activity';ev=(name,cx)
  elif target==0x7700bc:name='alive';ev=(name,cx);res=self.alive
  elif target==0x770238:name='pain';ev=(name,cx)
  elif target==0x1008bc50:name='base_damage';pop=16;ev=(name,cx,*[arg(i)for i in range(4)])
  elif target==0x222f9c:name='create';ev=(name,);res=self.create
  elif target==0x223044:name='allocate';ev=(name,arg(0),arg(1));res=self.allocate
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r['esp']+=pop;self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r[f'xmm{i}']=0x7fa5a5a5
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc];self.active_pc=pc
   if op in['mulsd','cvtpd2ps','movq','unpcklps','fstp','jb','ucomisd','sqrtsd']:
    self.trace.append(pc);self.steps+=1
    if op=='mulsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))*vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='movq':self.wr(ps[0],self.rd(ps[1]))
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='ucomisd':
     x,y=[vm.doublevalue(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    elif op=='jb':
     if self.c:nxt=int(tail,16)
    else:assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth=0;self.fp_pops+=1
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self
def run():
 data,ends=prepare();cases=steps=0;coverage=set();kinds={};faults=[]
 def go(v,a,args=(),fault=None):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  old={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};stop=ends[a]if a!=0x1006c050 else ends[0x1006b5c0]
  try:v.run(a,stop)
  except AccessFault as e:
   assert fault==e.args[0],(fault,e.args);faults.append(dict(entry=hex(a),pc=hex(v.active_pc),access=e.args[0]));coverage.add(v.active_pc)
  else:
   assert fault is None;assert old=={r:v.r[r]for r in old};assert v.get(v.r['esp'])==0xdeadbeef;assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops;coverage.add(v.pc)
   ret=vm.ins[v.pc].split();v.r['esp']+=4+(int(ret[1],0)if len(ret)>1 else 0)
   expected={0x1006b710:8,0x1006b720:8,0x1006b750:4,0x1006ba20:8,0x1006be60:16}.get(a,0);assert v.r['esp']==0x8004+expected
  coverage.update(v.trace);cases+=1;steps+=v.steps+1;kinds[hex(a)]=kinds.get(hex(a),0)+1
 def cv(x):
  x=vm.f32(x);return (0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))&0xffffffff
 def eq(a,b):assert a==vm.bits(b)or(math.isnan(vm.value(a))and math.isnan(b)),(hex(a),b)
 def names(v):return [e[0]for e in v.events]
 # Factory/export: all supported native branches; NULL dereferences recorded symbolically.
 for entry in[0x1006b5c0,0x1006c050]:
  for existing,new in itertools.product([0,1],[0,1]):
   v=CPU(data,ends);pev=v.ED+0x80;v.put(v.ED+0x7c,v.A if existing else 0);go(v,entry,[0 if new else pev]);assert v.r['eax']==(v.A if existing else v.M)
   assert names(v)==(['create']if new else[])+([]if existing else['allocate'])
   if not existing:assert v.get(v.M)==0x101b895c and v.get(v.M+4)==pev and v.events[-1]==('allocate',v.ED,0x36c)
  v=CPU(data,ends);v.create=0;go(v,entry,[0],('read','0x20c',4))
  v=CPU(data,ends);v.put(v.ED+0x7c,0);v.allocate=0;go(v,entry,[v.ED+0x80],('write','0x4',4))
  v=CPU(data,ends);v.put(v.V+0x20c,0);go(v,entry,[v.V]);assert v.events==[('allocate',0,0x36c)]
 for a in[0x1006b710,0x1006b720]:
  for x,y in[(0,0),(0xffffffff,0x7fc00000),(0x7f800000,0x12345678)]:
   v=CPU(data,ends);go(v,a,[x,y]);assert v.r['eax']==0 and not v.events
 for x in[0,1,18,0xffffffff,0x80000000]:
  v=CPU(data,ends);v.put(v.M+0x350,x);go(v,0x1006b730);assert v.r['eax']==(x or 18)
 # Sound arrays are indexed directly; expected pitch calculations are integer wrap32.
 for pitch,index in itertools.product([0,5,9,0x7fffffff],[0,1,2]):
  v=CPU(data,ends);v.rng=[pitch,index];go(v,0x1006b620);assert names(v)==['rng','emit','rng','emit'];assert v.events[0][1:3]==(0,9);assert v.events[1]==('emit',v.V+0x800,0,'boss/sawer/chainsaw_loop.wav',vm.bits(1),vm.bits(.8),0,100);assert v.events[3]==('emit',v.V+0x800,2,f'sawrunner/sawrunner_alert{index+1}0.wav',vm.bits(1),vm.bits(.8),0,(pitch+95)&0xffffffff)
 for pitch,index in itertools.product([-5,0,5],[0,1]):
  v=CPU(data,ends);v.rng=[pitch,index];go(v,0x1006b6b0);assert v.events[:2]==[('rng',0xfffffffb,5,pitch&0xffffffff),('rng',0,1,index)];assert v.events[-1]==('emit',v.V+0x800,2,f'sawrunner/sawrunner_attack{index+1}.wav',vm.bits(1),vm.bits(.8),0,pitch+100)
 for pitch,gate,index in itertools.product([0,9],[-1,0,1,2,5,0x7fffffff],[0,1]):
  v=CPU(data,ends);v.rng=[pitch,gate,index];go(v,0x1006bbb0);assert names(v)==(['rng','rng','rng','emit']if gate<2 else['rng','rng'])
  if gate<2:assert v.events[-1]==('emit',v.V+0x800,2,f'sawrunner/sawrunner_pain{index+1}.wav',vm.bits(1),vm.bits(.8),0,pitch+95)
 # Event1/2 right basis minus/plus; event3 forward minus. Hit/miss filenames are reversed relative to helper NULL.
 for event,hit,flags,attack in itertools.product([1,2,3],[False,True],[0,8,32,40,0x100],[0,1]):
  v=CPU(data,ends);v.put(v.EV,event);v.melee=v.T if hit else 0;v.put(v.TV+0x1a8,flags);v.rng=[-3,0,attack]+([2,1]if attack else[]);before=v.vector(v.TV+0x20);go(v,0x1006b750,[v.EV]);assert v.events[0]==('melee',v.M,vm.bits(55),25 if event==3 else 12,0x1004,0,0)
  expected='sawrunner/chainsaw_attack_miss.wav'if hit else'sawrunner/chainsaw_attack_hit.wav';assert next(e for e in v.events if e[0]=='emit')==('emit',v.V+0x800,1,expected,vm.bits(1),vm.bits(.8),0,97)
  if hit and flags&0x28:
   basis=[1,2,3]if event==3 else[4,5,6];sign=1 if event==2 else-1;assert v.vector(v.TV+0x20)==tuple(vm.bits(vm.f32(x+sign*y*100))for x,y in zip([10,20,30],basis));assert v.get(v.TV+0x68)==vm.bits(5);assert v.get(v.TV+0x70)==(0 if event==3 else vm.bits(18 if event==2 else-18))
  else:assert v.vector(v.TV+0x20)==before and v.get(v.TV+0x68)==0 and v.get(v.TV+0x70)==0
  assert sum(e[0]=='emit'for e in v.events)==1+bool(attack)
 for event in[0,4,0xffffffff]:
  v=CPU(data,ends);v.put(v.EV,event);go(v,0x1006b750,[v.EV]);assert v.events==[('base_event',v.M,v.EV)]
 for x in[-5.7,0.,math.nan,math.inf,2147483648.]:
  v=CPU(data,ends);v.put(v.EV,1);v.put(0x10226804,vm.bits(x));v.rng=[0,0,0];go(v,0x1006b750,[v.EV]);assert v.events[0][3]==cv(x)
 for activity,deadline,now,mask in itertools.product([0,0x1a,0x1b,0x1e],[9.,10.,11.,math.nan],[10.,math.nan],[0,0x80000001]):
  v=CPU(data,ends);v.put(v.M+0x214,activity);v.put(v.M+0x368,vm.bits(deadline));v.put(v.G,vm.bits(now));v.mask=mask;go(v,0x1006b9b0);assert v.events==[('base_mask',v.M)];assert v.r['eax']==(mask|0x300 if activity==0x1e and deadline>=now else mask);eq(v.get(v.M+0x368),vm.f32(now+2)if activity in[0x1a,0x1b]and now>deadline else deadline)
 # Killed: concrete ShouldGib is pinned zero, leaving five dead instructions static-only.
 for latched,attacker,owner,flags,health,counter in itertools.product([0,1],[0,1,2],[0,1],[0,32],[-100.,-99.,math.nan],[0,1]):
  v=CPU(data,ends);v.put(v.M+0x2ec,0x80 if latched else 0);v.put(v.M+0x200,0x4000000 if counter else 0);v.put(v.I+0x20c,v.ED if attacker else 0);v.put(v.ED+0x7c,v.A if attacker==2 else 0);v.put(v.OE+0x7c,v.O if owner else 0);v.put(v.V+0x1a8,flags);v.put(v.V+0x164,vm.bits(health));v.put(v.M+0x7c,0x1234);v.put(v.A+0x670,0xffffffff);v.put(v.A+0x674,0xffffffff)
  go(v,0x1006ba20,[v.I,7]);assert names(v).count('shouldgib')==1
  if latched:assert names(v)==['shouldgib'];continue
  assert v.get(v.M+0x2ec)&0x80 and v.get(v.M+0x180)&0x100 and v.get(v.M+0x228)==8;assert v.get(v.M+0x7c)==(0 if flags&32 else 0x1234);eq(v.get(v.V+0x164),0 if health< -99 else health)
  sounds=[e for e in v.events if e[0]=='emit'];assert sounds==[('emit',v.V+0x800,0,'boss/sawer/chainsaw_loop.wav',0,0,32,100),('emit',v.V+0x800,1,'common/null.wav',vm.bits(1),vm.bits(.8),0,100)];assert names(v).count('award')==int(attacker==2);assert names(v).count('owner')==owner
  if attacker==2:assert v.get(v.A+(0x670 if counter else 0x674))==0
 for isplayer in[0,0x100]:
  v=CPU(data,ends);v.isplayer=isplayer;go(v,0x1006ba20,[v.I,0]);assert names(v).count('award')==bool(isplayer)
 v=CPU(data,ends);seen=[];v.hooks['emit']=lambda s,n:seen.append(s.get(s.M+0x2ec));go(v,0x1006ba20,[v.I,0]);assert seen==[0,128]
 # Model/resource order, then integer yaw and symmetric scale with signed NEG wrap.
 sounds=['chainsaw_attack_miss.wav','chainsaw_attack_hit.wav','sawrunner_attack1.wav','sawrunner_attack2.wav','sawrunner_alert10.wav','sawrunner_alert20.wav','sawrunner_alert30.wav','sawrunner_pain1.wav','sawrunner_pain2.wav']
 for custom in[False,True]:
  v=CPU(data,ends);v.put(v.V+0xb8,0x10 if custom else 0);go(v,0x1006bc20);assert v.events==[('model','models/custom.mdl'if custom else'models/sawrunner.mdl')]+[('sound','sawrunner/'+s)for s in sounds]+[('sound','boss/sawer/chainsaw_loop.wav')]
 nums=[-math.inf,-2147483648.,-16.9,-0.,0.,16.9,2147483520.,2147483648.,math.inf,math.nan]
 for x in nums:
  v=CPU(data,ends);v.cvar=x;go(v,0x1006bcd0);assert v.events==[('cvar','cof_monsterhumanyawspeed')];assert v.get(v.V+0xb0)==vm.bits(float(vm.signed(cv(x))))
 for x,health,custom in itertools.product(nums,[-1.,-0.,0.,5.,math.nan],[False,True]):
  v=CPU(data,ends);v.cvar=x;v.put(v.V+0xb8,0x10 if custom else 0);v.put(v.V+0x164,vm.bits(health));go(v,0x1006bd10);assert names(v)[0]=='own'and names(v)[-3:]==['cvar','bounds','init'];q=vm.signed(cv(x));neg=vm.signed((-q)&0xffffffff);bound=next(e for e in v.events if e[0]=='bounds');assert bound==('bounds',v.V,tuple(map(vm.bits,[neg,neg,0])),tuple(map(vm.bits,[q,q,72])));assert v.get(v.V+0x10c)==3 and v.get(v.V+0x108)==4 and v.get(v.M+0x31c)==247;eq(v.get(v.V+0x164),250 if health==0 else health);assert v.vector(v.V+0x178)==tuple(map(vm.bits,[0,0,28]));assert v.get(v.M+0x208)==vm.bits(.5)and v.get(v.M+0x224)==0 and v.get(v.M+0x304)==0x340
 # Damage2 only: independent oracle preserving float32 arithmetic/normalization order.
 def impulse(origin,mins,maxs,force):
  delta=[vm.f32(vm.f32(a)-vm.f32(vm.f32(vm.f32(b)+vm.f32(c))*.5))for a,b,c in zip(origin,mins,maxs)];sq=[vm.f32(x*x)for x in delta];length=vm.f32(math.sqrt(vm.f32(vm.f32(sq[1]+sq[0])+sq[2])))
  direction=[0.,0.,1.]if length==0 else[vm.f32(x*vm.f32(1/length))for x in delta]
  return [vm.f32(vm.f32(x*vm.f32(force))+v)for x,v in zip(direction,[1,2,3])]
 for bits,alive,waiting,damage,origin in itertools.product([0,2,3,0x1002],[0,1,0x100],[0,1,0x100],[-7.,0.,10.],[ [3.,4.,0.],[0.,0.,0.],[1e-30,0.,0.]]):
  v=CPU(data,ends);v.alive=alive;v.put(v.M+0x1fc,waiting);v.vec(v.V+8,origin);before=v.vector(v.V+0x20);go(v,0x1006be60,[v.I,0x99887766,vm.bits(damage),bits]);assert v.r['eax']==v.base_result;assert names(v).count('pain')==bool(alive and not(waiting&255));base=v.events[-1];assert base==('base_damage',v.M,v.I,0x99887766,vm.bits(float(vm.f32(damage))*.3)if bits==2 else vm.bits(damage),bits)
  assert names(v)[0]==('force'if bits==2 else'alive')
  if bits==2:
   assert v.events[0]==('force',v.M,vm.bits(damage));expected=impulse(origin,[0,0,0],[0,0,0],20)
   for i,x in enumerate(expected):eq(v.get(v.V+0x20+4*i),x)
  else:assert v.vector(v.V+0x20)==before
 # Asymmetric absolute bounds verify center coordinates and component order independently.
 for origin,mins,maxs in [([17.,-9.,31.],[-8.,6.,-2.],[10.,22.,14.]),([-3.5,9.25,4.],[-11.,-2.,7.],[5.,8.,19.]),([0.,0.,0.],[8.,-10.,12.],[-4.,18.,2.])]:
  v=CPU(data,ends);v.vec(v.V+8,origin);v.vec(v.I+0xc4,mins);v.vec(v.I+0xd0,maxs);v.force=-7.25;go(v,0x1006be60,[v.I,0,vm.bits(17.5),2]);expected=impulse(origin,mins,maxs,-7.25)
  for i,x in enumerate(expected):eq(v.get(v.V+0x20+4*i),x)
 # Callback re-read witnesses and full return propagation.
 v=CPU(data,ends);v.hooks['force']=lambda s,n:s.put(s.M+4,s.V2);go(v,0x1006be60,[v.I,0,vm.bits(10),2]);assert v.vector(v.V+0x20)==tuple(map(vm.bits,[1,2,3]));assert v.vector(v.V2+0x20)!=tuple(map(vm.bits,[1,2,3]))
 v=CPU(data,ends);v.hooks['alive']=lambda s,n:s.put(s.M+0x1fc,1,1);go(v,0x1006be60,[0,0,vm.bits(5),3]);assert 'pain'not in names(v)
 v=CPU(data,ends);v.hooks['base_mask']=lambda s,n:s.put(s.M+0x214,0x1e);v.put(v.M+0x368,vm.bits(11));go(v,0x1006b9b0);assert v.r['eax']==v.mask|0x300
 v=CPU(data,ends);v.hooks['cvar']=lambda s,n:s.put(s.M+4,s.V2);v.cvar=27.8;go(v,0x1006bcd0);assert v.get(v.V2+0xb0)==vm.bits(27)and v.get(v.V+0xb0)==0
 v=CPU(data,ends);v.rng=[0,0];v.hooks['emit']=lambda s,n:s.put(s.M+4,s.V2);go(v,0x1006b620);assert v.events[-1][1]==v.V2+0x800
 for fallback in[0,CPU.OE]:
  v=CPU(data,ends);v.put(v.V+0x19c,0);v.fallback=fallback;go(v,0x1006ba20,[v.I,0]);assert names(v).count('owner')==bool(fallback)
 for damage,force,origin in itertools.product([math.nan,math.inf,-math.inf],[0.,-5.,math.nan,math.inf],[[0.,0.,0.],[math.nan,0.,0.],[math.inf,0.,0.]]):
  v=CPU(data,ends);v.force=force;v.vec(v.V+8,origin);go(v,0x1006be60,[v.I,0,vm.bits(damage),2]);eq(v.events[-1][4],float(vm.f32(damage))*.3)
  for i,x in enumerate(impulse(origin,[0,0,0],[0,0,0],force)):eq(v.get(v.V+0x20+4*i),x)
 missing=sorted(set(vm.ins)-coverage);expected=[0x1006ba3f,0x1006ba41,0x1006ba46,0x1006ba47,0x1006ba48,0x1006bf1c];assert missing==expected,[hex(a)for a in missing]
 return dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[hex(a)for a in missing],static_only='Five gib-action instructions ruled out by exact zero helper; one negative squared-norm CRTsqrt call unreachable under modeled ordinary FP.',symbolic_faults=faults,cases_by_entry=kinds,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
