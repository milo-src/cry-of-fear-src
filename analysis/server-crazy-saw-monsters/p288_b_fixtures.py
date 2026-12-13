"""Bounded decoded lifecycle instructions; explicit external mocks, no DLL execution."""
from pathlib import Path
import json,struct,hashlib,subprocess,re,shutil,importlib.util,itertools,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('roof_lifecycle_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
def prepare():
 d=json.loads((P/'p288_b.json').read_text('utf8'));b=Path(d['binary']).read_bytes();H=lambda q:hashlib.sha256(q).hexdigest();assert H(b)==d['binary_sha256'];pe=int.from_bytes(b[60:64],'little');o=pe+24;ss=o+int.from_bytes(b[pe+20:pe+22],'little');base=int.from_bytes(b[o+28:o+32],'little');secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[pe+6:pe+8],'little'))]
 def raw(a,n):
  for _,_,v,s,p in secs:
   k=a-base-v
   if 0<=k and k+n<=s:return b[p+k:p+k+n]
  raise AssertionError((a,n))
 for r in d['raw']:assert raw(int(r['address'],16),r['size']).hex()==r['bytes_hex']and H(raw(int(r['address'],16),r['size']))==r['sha256']
 for r in d['ranges']+d['dependencies']:assert H((ROOT/r.get('source',r.get('path'))).read_bytes())==r.get('source_sha256',r.get('sha256'))
 cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
 for r in d['dependencies']:
  if 'review'in r:assert r['review']in cat
 vm.ins.clear();vm.nextpc.clear();ends={}
 for r in d['ranges']:
  a,z=int(r['entry'],16),int(r['end_exclusive'],16);assert raw(a,z-a).hex()==r['native_hex']and H(raw(a,z-a))==r['native_sha256'];s=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',d['binary']],text=True);pc=a;order=[]
  for l in s.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',l)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==z and [dict(address=hex(a),instruction=vm.ins[a])for a in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[z])));ends[a]={x for x in order if vm.ins[x].startswith('ret')}
 for r in d['semantic_points']:assert vm.ins[int(r['address'],16)]==r['exact_instruction']
 return d,ends
class NullWrite(Exception):pass
class CPU(vm.VM):
 M,V,V2,VT,G,G2,O,OV,OV2,OT,E,K,KE,KT,OWNER,OE,OWT,NEW,S = range(0x20000,0x33000,0x1000)
 def __init__(self,data,ends):
  super().__init__();self.ends=ends;self.hooks={};self.seen={};self.base_mask=0x40;self.alloc_result=self.NEW;self.create_result=self.E;self.hit=self.O;self.other_alive=1;self.players=[1,1];self.randoms=[0,10];self.cvar=16.75;self.force=20.;self.base_damage=0x98765432;self.offset_results=[0,0];self.snapshot=None
  for a,n in[(self.M,0x800),(self.V,0x300),(self.V2,0x300),(self.VT,0x300),(self.G,0x100),(self.G2,0x100),(self.O,0x800),(self.OV,0x300),(self.OV2,0x300),(self.OT,0x300),(self.E,0x300),(self.K,0x800),(self.KE,0x300),(self.KT,0x300),(self.OWNER,0x800),(self.OE,0x300),(self.OWT,0x300),(self.NEW,0x400)]:
   for i in range(n):self.put(a+i,0xa5,1)
  for r in data['raw']:
   for i,b in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,b,1)
  self.r['ecx']=self.M
  for m,v,t in[(self.M,self.V,self.VT),(self.O,self.OV,self.OT),(self.K,self.KE,self.KT),(self.OWNER,self.OE,self.OWT)]:self.put(m,t);self.put(m+4,v)
  for v in[self.V,self.V2,self.OV,self.OV2]:
   self.put(v+0x20c,self.E);self.put(v+0x174,0);self.put(v+0x164,vm.bits(100));self.put(v+0xb8,0);self.put(v+0x1a8,0);self.put(v+0x19c,0);self.put(v,0x44)
   for off in[8,12,16,0x20,0x24,0x28,0xc4,0xc8,0xcc,0xd0,0xd4,0xd8]:self.put(v+off,0)
   for off in[0x258,0x25c,0x260]:self.put(v+off,vm.bits(10))
  self.put(self.E+0x7c,0);self.put(self.KE+0x7c,self.K);self.put(self.OE+0x7c,self.OWNER)
  for t,o,f in[(self.VT,0xbc,0x10013550),(self.VT,0x30,0x1006b160),(self.VT,0x13c,0x100c0200),(self.VT,0x144,0x100876d0),(self.VT,0x238,0x10014050),(self.OT,0xbc,0x9000bc),(self.OT,0xd0,0x9000d0),(self.OT,0x6c,0x90006c),(self.KT,0xd0,0x9000d0),(self.OWT,0x54,0x900054)]:self.put(t+o,f)
  for a in[0x10222f9c,0x10223044,0x1022305c,0x102230b0,0x1022302c,0x10222f50]:self.put(a,a-0x10000000)
  self.put(0x10223188,self.G)
  for g,n in[(self.G,10),(self.G2,100)]:
   self.put(g,vm.bits(n));self.put(g+0x98,self.S)
   for i,x in enumerate([1.,2.,3.]):self.put(g+0x40+i*4,vm.bits(x))
  self.text(self.S+0x44,'monster_sawcrazy');self.text(self.S+0x80,'models/custom.mdl')
  for off in[0x1fc,0x200,0x2ec,0x368,0x214]:self.put(self.M+off,0)
  self.put(self.K+0x670,0xffffffff);self.put(self.K+0x674,7);self.put(0x8004,0x12345678)
 def width(self,x):return 128 if x.startswith('XMMWORD PTR') else super().width(x)
 def wr(self,x,v):
  if ('['in x or'ds:'in x)and self.address(x)<0x1000:raise NullWrite(self.address(x))
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def vec(self,a):return tuple(self.get(a+4*i)for i in range(3))
 def setvec(self,a,x):
  for i,q in enumerate(x):self.put(a+4*i,vm.bits(q))
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0;res=0xabcdef01
  if t==0x1006b160:
   self.events.append(('precache',));self.invoke(t,self.ends[t]);self.trace.append(self.pc);self.steps+=1;return
  if t==0x222f9c:name='create';ev=(name,);res=self.create_result
  elif t==0x223044:name='allocate';ev=(name,arg(0),arg(1));res=self.alloc_result
  elif t==0x22305c:name='offset';ev=(name,arg(0));res=self.offset_results.pop(0)
  elif t==0x100bf880:name='base_mask';ev=(name,cx);res=self.base_mask
  elif t==0x100fc9f0:name='emit';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif t==0x9000bc:name='other_alive';ev=(name,cx);res=self.other_alive
  elif t==0x10013550:name='self_alive';ev=(name,cx);res=int(self.get(self.get(cx+4)+0x174)!=2)
  elif t==0x9000d0:name='is_player';ev=(name,cx);res=self.players.pop(0)
  elif t==0x90006c:name='other_killed';ev=(name,cx,arg(0),arg(1),self.get(self.get(cx+4)+0x164));pop=8
  elif t==0x900054:name='owner_died';ev=(name,cx,arg(0));pop=4
  elif t==0x100befc0:name='award';ev=(name,cx,arg(0),arg(1));pop=8
  elif t==0x1008ac70:name='gib_decision';ev=(name,cx,arg(0));pop=4;res=0
  elif t==0x10087940:raise AssertionError('original always-zero gib decision cannot enter gib action')
  elif t==0x100876d0:name='become_dead';ev=(name,cx,self.get(cx+0x7c))
  elif t==0x10087950:name='melee';ev=(name,cx,*[arg(i)for i in range(5)]);pop=20;res=self.hit
  elif t==0x100c0430:name='base_think';ev=(name,cx)
  elif t==0x2230b0:name='random';ev=(name,arg(0),arg(1));res=self.randoms.pop(0)&0xffffffff
  elif t==0x22302c:
   name='cvar';ev=(name,self.string(arg(0)));assert self.fpu_depth==0;self.st0=self.cvar;self.fpu_depth=1;self.fp_pushes+=1
  elif t in[0x10116990,0x10116a30]:name='model_precache'if t==0x10116990 else'sound_precache';ev=(name,self.string(arg(0)))
  elif t==0x222f50:name='setmodel';ev=(name,arg(0),self.string(arg(1)))
  elif t==0x1011a030:name='bounds';ev=(name,arg(0),self.vec(arg(1)),self.vec(arg(2)))
  elif t==0x100c0200:name='init';ev=(name,cx);self.snapshot={a:self.get(a)for base,n in[(self.M,0x36c),(self.get(self.M+4),0x300)]for a in range(base,base+n,4)}
  elif t==0x10087da0:
   name='force';ev=(name,cx,arg(0));pop=4;assert self.fpu_depth==0;self.st0=self.force;self.fpu_depth=1;self.fp_pushes+=1
  elif t==0x10014050:name='pain_noop';ev=(name,cx)
  elif t==0x1008bc50:name='base_damage';ev=(name,cx,*[arg(i)for i in range(4)]);pop=16;res=self.base_damage
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd);self.r['esp']+=pop
  for i in range(8):self.r[f'xmm{i}']=0x7fa5a5a5
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['addsd','mulsd','cvtpd2ps','movq','unpcklps','fstp','jb','ucomisd','sqrtsd']:
    self.trace.append(pc);self.steps+=1
    if op in['addsd','mulsd']:
     x,y=vm.doublevalue(self.rd(ps[0])),vm.doublevalue(self.rd(ps[1]));self.wr(ps[0],vm.doublebits(x+y if op=='addsd' else x*y))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='movq':self.wr(ps[0],self.rd(ps[1])&0xffffffffffffffff)
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='jb':
     if self.c:nxt=int(tail,16)
    elif op=='ucomisd':
     x,y=vm.doublevalue(self.rd(ps[0])),vm.doublevalue(self.rd(ps[1]));nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    else:assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth=0;self.fp_pops+=1
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data,ends=prepare();coverage=set();cases=steps=0;groups={};faults=[]
 def go(v,a,args=(),label=None,fault=None):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  old={r:v.r[r]for r in['ebp','ebx','esi','edi']};v.r['ecx']=v.M
  try:
   v.run(a,{x for x,t in vm.ins.items()if t.startswith('ret')});assert fault is None
   op=vm.ins[v.pc].split();v.trace.append(v.pc);v.steps+=1;assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef;v.r['esp']+=4+(int(op[1],0)if len(op)>1 else 0)
   assert old=={r:v.r[r]for r in old};assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  except (NullWrite,KeyError)as ex:
   assert fault is not None and ex.args[0]==fault,(hex(a),ex.args,fault);faults.append(dict(entry=hex(a),pc=hex(v.trace[-1]),address=hex(fault)))
  coverage.update(v.trace);steps+=v.steps;cases+=1;lab=label or hex(a);groups[lab]=groups.get(lab,0)+1
 def eq(a,f):assert a==vm.bits(f)or(math.isnan(vm.value(a))and math.isnan(f)),(hex(a),f)
 def trunc(x):
  x=vm.f32(x);return (0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))&0xffffffff
 def emitted(v):return [e for e in v.events if e[0]=='emit']
 # Factory body and export tail-JMP; failure paths stay explicit symbolic faults.
 for start,provided,edict,existing,allocok in itertools.product([0x1006ac10,0x1006b5b0],[False,True],[0,CPU.E],[0,0x88123456],[False,True]):
  if not edict and existing:continue
  v=CPU(data,ends);v.put(v.V+0x20c,edict);v.put(v.E+0x7c,existing);v.alloc_result=v.NEW if allocok else 0;v.create_result=v.V-0x80;before=bytes(v.mem[v.NEW+i]for i in range(0x36c));go(v,start,[v.V if provided else 0],'factory',4 if not existing and not allocok else None)
  assert ('create' in v.seen)==(not provided)
  if existing:assert v.r['eax']==existing and'allocate'not in v.seen and v.get(0x8004)==v.V
  else:
   assert v.events[-1]==('allocate',edict,0x36c)and v.get(0x8004)==v.alloc_result
   if allocok:assert v.get(v.NEW)==0x101b857c and v.get(v.NEW+4)==v.V and bytes(v.mem[v.NEW+i]for i in range(8,0x36c))==before[8:]
 for start in[0x1006ac10,0x1006b5b0]:
  v=CPU(data,ends);v.create_result=0;go(v,start,[0],'factory-null-create',0x20c)
 for a in[0x1006ac70,0x1006ac80,0x1006ac90,0x1006aca0]:
  for x in[0,0xffffffff,0x80000000,0x7fc00000]:
   v=CPU(data,ends);go(v,a,[x,x]);assert v.r['eax']==0 and v.r['esp']==0x800c and not v.events
 for x in[0,1,7,0xffffffff,0x80000000]:
  v=CPU(data,ends);v.put(v.M+0x350,x);go(v,0x1006acb0);assert v.r['eax']==(x or 7)
 v=CPU(data,ends);go(v,0x1006acd0);assert v.events==[('emit',v.E,2,'sawcrazy/death.wav',vm.bits(1),vm.bits(.8),0,100)]
 # Original IgnoreConditions samples state and deadline after the base callback.
 for activity,deadline,now,mask in itertools.product([0,26,27,30,31],[9.,10.,11.,math.nan],[10.,math.nan],[0,0x40,0x80000000]):
  v=CPU(data,ends);v.put(v.M+0x214,activity);v.put(v.M+0x368,vm.bits(deadline));v.put(v.G,vm.bits(now));v.base_mask=mask;go(v,0x1006ad00)
  assert v.r['eax']==(mask|0x300 if activity==30 and deadline>=now else mask)
  eq(v.get(v.M+0x368),vm.f32(now+2)if activity in[26,27]and now>deadline else deadline)
 v=CPU(data,ends);v.hooks['base_mask']=lambda s,n:(s.put(s.M+0x214,30),s.put(s.M+0x368,vm.bits(101)),s.put(0x10223188,s.G2));go(v,0x1006ad00);assert v.r['eax']==0x340
 # Precache reads the current model id; all sound preloads unconditional.
 sounds=['sawcrazy/dblsawloop.wav','sawcrazy/death.wav','sawcrazy/random1.wav','sawcrazy/random2.wav','sawrunner/chainsaw_attack_hit.wav']
 for model in[0,0x80]:
  v=CPU(data,ends);v.put(v.V+0xb8,model);go(v,0x1006b160);assert v.events==[('model_precache','models/custom.mdl'if model else'models/sawcrazy.mdl')]+[('sound_precache',s)for s in sounds]
 # SawTouch does not use this or require IsPlayer: target alive, health0, own pev as attacker.
 for target,alive,change in itertools.product([0,CPU.O],[0,1,0x100,0x80000000],[False,True]):
  v=CPU(data,ends);v.other_alive=alive
  if change:v.hooks['other_alive']=lambda s,n:s.put(s.O+4,s.OV2)
  before=bytes(v.mem[v.M+i]for i in range(0x36c));go(v,0x1006b1c0,[target]);assert v.r['esp']==0x8008
  assert ('other_killed'in v.seen)==bool(target and alive)
  if target and alive:assert v.events[-1]==('other_killed',v.O,v.OV2 if change else v.OV,1,0)
  assert bytes(v.mem[v.M+i]for i in range(0x36c))==before
 for x in[-math.inf,-2147483904.,-2147483648.,-10.9,-0.,0.,16.75,2147483520.,2147483648.,math.inf,math.nan]:
  v=CPU(data,ends);v.cvar=x;go(v,0x1006b200);assert v.get(v.V+0xb0)==vm.bits(float(vm.signed(trunc(x))))
 # Spawn: intermediate writes before MonsterInit, chained timestamps after it.
 for scale,health,model in itertools.product([-16.75,0.,16.75,math.nan,2147483648.],[-5.,-0.,0.,90.,math.nan],[0,0x80]):
  v=CPU(data,ends);v.cvar=scale;v.put(v.V+0x164,vm.bits(health));v.put(v.V+0xb8,model);oldtouch=v.get(v.M+0x7c);go(v,0x1006b240)
  n=trunc(scale);neg=(-n)&0xffffffff;expected=[('bounds',v.V,(vm.bits(float(vm.signed(neg))),)*2+(0,),(vm.bits(float(vm.signed(n))),)*2+(vm.bits(72),))];assert [e for e in v.events if e[0]=='bounds']==expected
  ss=v.snapshot;eq(ss[v.V+0x164],150. if health==0 else health)
  for off,x in[(0x10c,3),(0x108,4),(0x178,0),(0x17c,0),(0x180,vm.bits(28))]:assert ss[v.V+off]==x
  for off,x in[(0x31c,247),(0x208,vm.bits(.5)),(0x224,0),(0x304,0x340)]:assert ss[v.M+off]==x
  assert v.get(v.M+0x7c)==oldtouch and all(v.get(v.V+off)==vm.bits(10)for off in[0x258,0x25c,0x260])
 v=CPU(data,ends);v.hooks['init']=lambda s,n:(s.put(s.M+4,s.V2),s.put(0x10223188,s.G2));go(v,0x1006b240);assert all(v.get(v.V2+off)==vm.bits(100)for off in[0x258,0x25c,0x260])and v.get(v.V+0x260)==vm.bits(10)
 # Think: strict ordered timing, independent loop/attack/idle clocks and full-width callbacks.
 for loop,attack,idle,dead in itertools.product([9.,10.,11.,math.nan],[9.,10.,11.,math.nan],[9.,10.,11.,math.nan],[0,2]):
  v=CPU(data,ends);v.hit=0;v.put(v.V+0x260,vm.bits(loop));v.put(v.V+0x25c,vm.bits(attack));v.put(v.V+0x258,vm.bits(idle));v.put(v.V+0x174,dead);go(v,0x1006af00)
  doattack=attack<10 and dead!=2;doidle=(not doattack)and idle<10
  assert ('melee'in v.seen)==doattack and('random'in v.seen)==doidle
  assert len([e for e in emitted(v)if e[3]=='sawcrazy/dblsawloop.wav'])==int(loop<10)
  eq(v.get(v.V+0x260),17 if loop<10 else loop);eq(v.get(v.V+0x25c),attack);eq(v.get(v.V+0x258),10.25 if doattack else 20 if doidle else idle)
  assert v.events[-1]==('base_think',v.M)
 for hit,player1,alive,player2 in itertools.product([0,CPU.O],[0,1,0x100],[0,1,0x100],[0,1,0x100]):
  v=CPU(data,ends);v.hit=hit;v.players=[player1,player2];v.other_alive=alive;v.put(v.V+0x25c,vm.bits(9));v.setvec(v.OV+0x20,[11,22,33]);go(v,0x1006af00)
  assert [e for e in v.events if e[0]=='melee']==[('melee',v.M,vm.bits(55),200,4,0,0)]
  sound=bool(hit and player1 and alive);knock=sound and player2!=0
  assert len([e for e in emitted(v)if e[3]==sounds[-1]])==int(sound)
  assert v.vec(v.OV+0x20)==tuple(map(vm.bits,[-89,-178,-267]if knock else[11,22,33]))
  if knock:assert v.get(v.OV+0x70)==vm.bits(-18)and v.get(v.OV+0x68)==vm.bits(5)
  assert v.get(v.V+0x25c)==vm.bits(9)and v.get(v.V+0x258)==vm.bits(10.25)
 for rng,delay in itertools.product([-1,0,1,2,0x80000000],[10,50,-1]):
  v=CPU(data,ends);v.randoms=[rng,delay];v.put(v.V+0x258,vm.bits(9));go(v,0x1006af00);assert len(emitted(v))==int(rng in[0,1]);eq(v.get(v.V+0x258),vm.f32(float(delay)+10))
 v=CPU(data,ends);v.put(v.V+0x260,vm.bits(9));v.hooks['emit']=lambda s,n:(s.put(s.M+4,s.V2),s.put(0x10223188,s.G2));v.put(v.V2+0x25c,vm.bits(100));v.put(v.V2+0x258,vm.bits(100));go(v,0x1006af00);assert v.get(v.V2+0x260)==vm.bits(107)
 # Killed: direct gib helper is original constant zero; do not mock impossible gib return.
 for latched,killer,owner,flag,health in itertools.product([0,0x80,0x180],[0,1,2],[0,1,2],[0,0x20],[-100.,-99.,0.,math.nan]):
  v=CPU(data,ends);v.put(v.M+0x2ec,latched);v.put(v.V2+0x20c,v.KE if killer else 0);v.put(v.KE+0x7c,v.K if killer==2 else 0);v.put(v.V+0x19c,v.OE if owner else 0);v.put(v.OE+0x7c,v.OWNER if owner==2 else 0);v.put(v.V+0x1a8,flag);v.put(v.V+0x164,vm.bits(health));go(v,0x1006ad70,[v.V2,2])
  first=not(latched&0x80);assert v.seen['gib_decision']==1 and len(emitted(v))==2*first
  if first:
   assert v.get(v.M+0x2ec)==(latched|0x80)and v.get(v.M+0x228)==8
   assert('award'in v.seen)==(killer==2)and('owner_died'in v.seen)==(owner==2)and('become_dead'in v.seen)==bool(flag)
   eq(v.get(v.V+0x164),0 if health< -99 else health)
   if flag:assert v.get(v.M+0x7c)==0
  else:assert not any(k in v.seen for k in['award','owner_died','become_dead'])
 for bit,player in itertools.product([0,0x4000000],[0,0x100]):
  v=CPU(data,ends);v.put(v.M+0x200,bit);v.put(v.V2+0x20c,v.KE);v.players=[player];go(v,0x1006ad70,[v.V2,0]);assert v.get(v.K+0x670)==(0 if bit and player else 0xffffffff)and v.get(v.K+0x674)==(8 if not bit and player else 7)
 v=CPU(data,ends);v.put(v.V2+0x20c,0);v.offset_results=[v.KE,v.OE];go(v,0x1006ad70,[v.V2,0]);assert v.seen['offset']==2 and v.seen['award']==1 and v.seen['owner_died']==1
 # Damage: exact bit-pattern==2, float32 vector math, double damage multiplier, live pev after force.
 for kind,origin,damage,dead,gate in itertools.product([0,2,3,6,0x80000002],[(0.,0.,0.),(3.,4.,0.),(-3.,0.,4.)],[0.,10.,-3.5],[0,2],[0,1,0x100]):
  v=CPU(data,ends);v.setvec(v.V+8,origin);v.setvec(v.V+0x20,[1,2,3]);v.put(v.V+0x174,dead);v.put(v.M+0x1fc,gate);go(v,0x1006b3c0,[v.OV,0x1234,vm.bits(damage),kind])
  scale=vm.f32(float(vm.f32(damage))*.3)if kind==2 else damage
  assert v.events[-1]==('base_damage',v.M,v.OV,0x1234,vm.bits(scale),kind)and v.r['eax']==v.base_damage and v.r['esp']==0x8014
  assert ('force'in v.seen)==(kind==2)and('pain_noop'in v.seen)==(dead!=2 and(gate&255)==0)
  if kind==2:
   length=vm.f32(math.sqrt(vm.f32(vm.f32(vm.f32(origin[1]*origin[1])+vm.f32(origin[0]*origin[0]))+vm.f32(origin[2]*origin[2]))));direction=(0,0,1)if length==0 else tuple(vm.f32(x*vm.f32(1/length))for x in origin)
   expect=tuple(vm.bits(vm.f32(vm.f32(d*20)+n))for d,n in zip(direction,[1,2,3]));assert v.vec(v.V+0x20)==expect
  else:assert v.vec(v.V+0x20)==tuple(map(vm.bits,[1,2,3]))
 v=CPU(data,ends);v.setvec(v.V+8,[3,4,0]);v.setvec(v.V2+0x20,[100,200,300]);v.hooks['force']=lambda s,n:s.put(s.M+4,s.V2);go(v,0x1006b3c0,[v.OV,0,vm.bits(10),2]);assert v.vec(v.V2+0x20)==tuple(map(vm.bits,[112,216,300]))
 # Additional live-clock and callback ordering witnesses; not a closed world assumption.
 for now in[math.nan,math.inf,-math.inf,16777216.]:
  v=CPU(data,ends);v.put(v.G,vm.bits(now));v.hit=0;go(v,0x1006af00)
  attack=now>10;assert ('melee'in v.seen)==attack
  if attack:eq(v.get(v.V+0x258),vm.f32(float(vm.f32(now))+.25));eq(v.get(v.V+0x260),vm.f32(now+7))
  assert not ('random'in v.seen) and v.get(v.V+0x25c)==vm.bits(10)
 v=CPU(data,ends);v.put(v.V+0x25c,vm.bits(9));v.hit=0;v.hooks['melee']=lambda s,n:s.put(0x10223188,s.G2);go(v,0x1006af00);assert v.get(v.V+0x258)==vm.bits(100.25)
 v=CPU(data,ends);v.put(v.V+0x25c,vm.bits(9));v.hooks['other_alive']=lambda s,n:s.put(s.O+4,s.OV2);v.setvec(v.OV2+0x20,[10,20,30]);go(v,0x1006af00);assert v.vec(v.OV2+0x20)==tuple(map(vm.bits,[-90,-180,-270]))and v.vec(v.OV+0x20)==(0,0,0)
 v=CPU(data,ends);v.put(v.V+0x258,vm.bits(9));v.hooks['random']=lambda s,n:s.put(0x10223188,s.G2)if n==2 else None;go(v,0x1006af00);assert v.get(v.V+0x258)==vm.bits(110)
 v=CPU(data,ends);v.put(v.V2+0x20c,0);v.put(v.V+0x1a8,0x20)
 def death_order(s,n):
  if n==1:assert s.get(s.M+0x2ec)&0x80==0
  else:assert s.get(s.M+0x2ec)&0x80
 v.hooks['emit']=death_order;v.hooks['become_dead']=lambda s,n:(s.put(s.M+4,s.V2),s.put(s.V2+0x164,vm.bits(-100)));go(v,0x1006ad70,[v.V2,0]);assert v.get(v.V2+0x164)==0 and v.get(v.V+0x164)==vm.bits(100)
 for x in[math.nan,math.inf,-math.inf]:
  v=CPU(data,ends);v.setvec(v.V+8,[x,0,0]);go(v,0x1006b3c0,[v.OV,0,vm.bits(10),2]);assert math.isnan(vm.value(v.get(v.V+0x20)))
  for off in[0x24,0x28]:eq(v.get(v.V+off),math.nan if math.isnan(x)else 0.)
  assert v.events[-1][4]==vm.bits(3)
 for force in[0.,-20.,math.nan,math.inf,-math.inf]:
  v=CPU(data,ends);v.force=force;go(v,0x1006b3c0,[v.OV,0,vm.bits(-10),2]);eq(v.get(v.V+0x28),force);eq(v.get(v.V+0x20),0*force+0.);assert v.events[-1][4]==vm.bits(-3)
 missing=sorted(set(vm.ins)-coverage)
 assert missing==[0x1006ad8f,0x1006ad91,0x1006ad96,0x1006ad97,0x1006ad98,0x1006b47c]
 result=dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[dict(address=hex(x),instruction=vm.ins[x])for x in missing],groups=groups,expected_faults=faults,target_executed=False,limits=['External calls explicitly mocked; only selected Precache executes nested decoded instructions.','Original direct gib predicate returns zero; dominated branch is static-only.','CRT negative-sqrt fallback is static-only; no PC forcing.','No original DLL/game execution or full runtime equivalence.'])
 result.update(binary_sha256=data['binary_sha256'],evidence_sha256=hashlib.sha256((P/'p288_b.json').read_bytes()).hexdigest(),vm_sha256=hashlib.sha256(VP.read_bytes()).hexdigest(),script_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
 (P/'p288_b_fixtures.md').write_text('# PASS288 B decoded instruction fixtures\n\n```json\n'+json.dumps(result,ensure_ascii=False,indent=2)+'\n```\n',encoding='utf8')
 return result
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
