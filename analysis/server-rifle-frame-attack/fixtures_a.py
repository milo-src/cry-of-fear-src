"""Bounded decoded CRifle primary instructions. External callees explicitly mocked."""
from pathlib import Path
import json,hashlib,struct,subprocess,re,shutil,importlib.util,itertools,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('rifle_primary_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
def prepare():
 p=P/'audit-a.json'
 if not p.exists():p=P/'audit-a.json'
 d=json.loads(p.read_text('utf8'));b=Path(d['binary']).read_bytes();H=lambda q:hashlib.sha256(q).hexdigest();assert H(b)==d['binary_sha256'];pe=int.from_bytes(b[60:64],'little');o=pe+24;ss=o+int.from_bytes(b[pe+20:pe+22],'little');base=int.from_bytes(b[o+28:o+32],'little');secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[pe+6:pe+8],'little'))]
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
 vm.ins.clear();vm.nextpc.clear()
 for r in d['ranges']:
  a,z=int(r['entry'],16),int(r['end_exclusive'],16);assert raw(a,z-a).hex()==r['native_hex']and H(raw(a,z-a))==r['native_sha256'];s=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',d['binary']],text=True);pc=a;order=[]
  for l in s.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',l)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==z and [dict(address=hex(a),instruction=vm.ins[a])for a in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[z])))
 for r in d['points']:assert vm.ins[int(r['address'],16)]==r['instruction']
 return d
class CPU(vm.VM):
 W,WV,WT,G,G2,P,P2,PT=0x30000,0x31000,0x32000,0x33000,0x34000,0x40000,0x48000,0x52000
 def __init__(self,data):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.seen={};self.rng=0;self.result=0xaabbccdd
  for a,n in[(self.W,0x220),(self.WV,0x300),(self.WT,0x240),(self.G,0xa0),(self.G2,0xa0),(self.P,0x4000),(self.P2,0x4000),(self.PT,0x240)]:
   for i in range(n):self.put(a+i,0,1)
  for row in data['raw']:
   q=bytes.fromhex(row['bytes_hex']);a=int(row['address'],16)
   for i,x in enumerate(q):self.put(a+i,x,1)
  self.put(self.W,self.WT);self.put(self.W+4,self.WV);self.put(self.W+0x160,self.P);self.put(self.WV+0x20c,0x80000);self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(100));self.put(0x10226490,51);self.put(0x10231f50,0x1234,2);self.put(0x10226864,vm.bits(77.9))
  for slot in[0x190,0x198,0x1c0]:self.put(self.WT+slot,0x770000+slot)
  for slot in[0x104,0x228]:self.put(self.PT+slot,0x780000+slot)
  for p in[self.P,self.P2]:
   self.put(p,self.PT);self.put(p+4,p+0x3000);self.put(p+0x3000+0x20c,p+0x3800);self.put(p+0x22b0,1,1);self.put(p+0x2288,12345);self.put(p+0x2814,1)
   self.vec(p+0x3000+8,[1,2,3]);self.vec(p+0x3000+0x178,[4,5,6]);self.vec(p+0x3000+0x68,[10,20,30]);self.vec(p+0x3000+0x74,[.25,.5,.75])
  self.vec(self.G+0x40,[0,0,1]);self.vec(self.G+0x28,[1,0,0]);self.vec(self.G2+0x40,[1,0,0]);self.vec(self.G2+0x28,[0,1,0]);self.put(self.W+0x1e4,5);self.put(self.W+0x168,11);self.vec(self.W+0x18c,[.1,.2,.3]);self.put(self.W+0x198,vm.bits(.5));self.put(self.W+0x19c,vm.bits(.25));self.put(self.W+0x1f8,9);self.put(self.W+0x1fc,vm.bits(4));self.put(0x8004,0x12345678)
  for a in[0x10223000,0x10223004,0x10223008,0x10223010,0x10223020,0x10223064,0x102230b0,0x10223134]:self.put(a,a-0x10000000)
 def vec(self,a,v):
  for i,x in enumerate(v):self.put(a+4*i,vm.bits(x))
 def vector(self,a):return tuple(self.get(a+4*i)for i in range(3))
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0;res=self.result
  engine={0x223000:('begin',4),0x223004:('end',0),0x223008:('byte',1),0x223010:('short',1),0x223020:('string',1),0x223064:('index',1),0x2230b0:('random',2)}
  if target in engine:
   name,n=engine[target];ev=(name,*[arg(i)for i in range(n)])
   if name=='index':res=37
   if name=='random':res=self.rng&0xffffffff
  elif target in[0x770190,0x770198,0x7701c0]:
   name={0x770190:'empty',0x770198:'animation',0x7701c0:'reload'}[target];assert cx==self.W;pop=12 if name=='animation'else 0;ev=(name,*[arg(i)for i in range(pop//4)])
  elif target in[0x780104,0x780228]:
   name='position104'if target==0x780104 else'gunposition';out=arg(0);v=self.get(cx+4);self.vec(out,[vm.f32(vm.value(self.get(v+8+4*i))+vm.value(self.get(v+0x178+4*i)))for i in range(3)]);res=out;pop=4;ev=(name,cx,self.vector(out))
  elif target==0x223134:
   name='event';ev=(name,*[arg(i)for i in range(12)],self.vector(arg(4)),self.vector(arg(5)))
  elif target==0x100ea240:name='named';pop=8;ev=(name,cx,arg(0),arg(1))
  elif target==0x100f91b0:name='impulse';pop=12;ev=(name,cx,arg(0),arg(1),arg(2))
  elif target==0x10119de0:name='shake';ev=(name,arg(0),self.vector(arg(0)),*[arg(i)for i in range(1,5)])
  elif target==0x100f2a50:name='selector';pop=4;ev=(name,cx,arg(0))
  elif target==0x10119320:
   name='makevectors';ev=(name,self.vector(arg(0)));self.vec(self.get(0x10223188)+0x28,[.5,.25,.125])
  elif target==0x100dfea0:
   name='forward';pop=8;ev=(name,cx,arg(1));out=arg(0);g=self.get(0x10223188)
   for i in range(3):self.put(out+4*i,self.get(g+0x28+4*i))
   res=out
  elif target==0x10088ca0:
   name='bullets';pop=68;ev=(name,cx,*[arg(i)for i in range(1,17)]);self.vec(arg(0),[.001,.002,0]);res=arg(0)
  elif target==0x100f9100:name='knock';pop=4;ev=(name,cx,arg(0),self.get(self.W+0x1d8))
  elif target==0x10116a40:name='sfx';ev=(name,*[arg(i)for i in range(8)])
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r['esp']+=pop;self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r[f'xmm{i}']=0x7ff00000deadbeef
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['addsd','cvtpd2ps','movsd','setne']:
    self.trace.append(pc);self.steps+=1
    if op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='movsd':self.wr(ps[0],self.rd(ps[1]))
    else:self.wr(tail,int(not self.z))
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self
def run():
 data=prepare();cases=steps=0;coverage=set();kinds={};ends={0x10067307,0x10067327,0x100678ae}
 def go(v):
  nonlocal cases,steps
  old={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.run(0x10067260,ends);assert old=={r:v.r[r]for r in old};assert v.get(v.r['esp'])==0xdeadbeef and v.get(0x8004)==0x12345678;v.r['esp']+=4;assert v.r['esp']==0x8004;assert v.fpu_depth==0;coverage.update(v.trace);coverage.add(v.pc);cases+=1;steps+=v.steps+1;kinds[hex(v.pc)]=kinds.get(hex(v.pc),0)+1
 def eq(a,b):assert a==vm.bits(b)or(math.isnan(vm.value(a))and math.isnan(b))
 # Early deadline/state/button gates, including NaN and independent BYTE bit masking.
 for deadline,state,script,button in itertools.product([-math.inf,9,10,11,math.nan,math.inf],[0,1],[0,1],[0,1,2,3,0x100]):
  v=CPU(data);v.put(v.W+0x1cc,vm.bits(deadline));v.put(v.W+0x128,state);v.put(v.W+0x140,script);v.put(v.P+0x22b0,button);go(v);ok=not(deadline>10 or state or script)and bool(button&1);assert bool(v.events)==ok
  if not ok:assert v.get(v.W+0x1e4)==5
 # Water has priority over ammo/reload. Signed clip <=0 follows reload gate or strict dry timer.
 for water,clip,reload,dry in itertools.product([0,2,3,4],[-2147483648,-1,0,1,2147483647],[0,1],[-math.inf,9,10,11,math.nan,math.inf]):
  v=CPU(data);v.put(v.P+0x3000+0x1c4,water);v.put(v.W+0x1e4,clip);v.put(v.W+0x1b8,reload);v.put(v.W+0x1b0,vm.bits(dry));go(v)
  if water==3 or(clip<=0 and reload):
   if 10>dry:assert v.events==[('animation',18,1,0),('empty',)]and v.get(v.W+0x1b0)==vm.bits(10.25)
   else:assert not v.events
   assert v.get(v.W+0x1e4)==clip&0xffffffff
  elif clip<=0:assert v.events==[('reload',)]and v.get(v.W+0x1e4)==clip&0xffffffff
  else:assert any(e[0]=='bullets'for e in v.events)
 # Complete shot contract with independent expected arguments and exact operation order.
 for raised,crouch,infinite,eventmode,rng in itertools.product([0,1,255,0x100],[0,1],[0,1,0x100],[0,1,2],[-9,0,9]):
  v=CPU(data);v.put(v.W+0x106,raised);v.put(v.P+0x3000+0x1a8,0x4000 if crouch else 0);v.put(v.P+0x21ea,infinite);v.put(v.P+0x2814,eventmode);v.rng=rng;go(v);on=bool(raised&255);get=lambda name:next(e for e in v.events if e[0]==name)
  assert [e[0]for e in v.events]==['begin','index','short','string','byte','string','short','end','gunposition','event','named','random','impulse','shake','animation','selector','makevectors','gunposition','forward','bullets','knock','position104','sfx']
  assert v.events[:8]==[('begin',1,51,0,v.P+0x3800),('index',0x80000),('short',37),('string',0x101ab5e4),('byte',1),('string',0x101b76c8),('short',0),('end',)]
  assert v.get(v.W+0x1e4)==(5 if infinite&255 else 4)
  ev=get('event');assert ev[1:5]==(int(eventmode!=1),v.P+0x3800,0x1234,0);assert ev[5]==v.P+0x3008 and ev[7:13]==(0,0,11,0,0,0);assert ev[-2]==tuple(map(vm.bits,[1,2,3]))and ev[-1]==tuple(map(vm.bits,[5,7,41]))
  assert get('named')==('named',v.P,0x101b7834,0);assert get('random')==('random',(-4 if on else -9)&0xffffffff,4 if on else 9)
  assert get('impulse')==('impulse',v.P,vm.bits(rng),vm.bits(3 if on else 4),vm.bits(2 if on else 4))
  shake=(2,.1,.1,2)if on and crouch else(5,.25,.15,2)if on else(5,.3,.2,4)if crouch else(7,.4,.3,6)
  assert get('shake')[3:]==tuple(map(vm.bits,shake));assert get('animation')==('animation',3,1,0);assert get('selector')==('selector',v.P,5);assert get('makevectors')==('makevectors',tuple(map(vm.bits,[10.25,20.5,30.75])))
  bullet=get('bullets');spread=(0x3c0f0846,)*3 if on else tuple(map(vm.bits,[.1,.2,.3]));assert bullet==('bullets',v.P,1,*map(vm.bits,[5,7,9]),*map(vm.bits,[.5,.25,.125]),*spread,vm.bits(8192),0x17,2,77,v.P+0x3000,12345)
  assert get('knock')==('knock',v.P,vm.bits(3 if on else 5),vm.bits(10.58));assert get('sfx')==('sfx',0x101b7648,0,1,*map(vm.bits,[5,7,9]),v.P,1)
  assert v.get(v.P+0x3000+0x118)&2 and v.get(v.W+0x19c)==vm.bits(.75)and v.get(v.W+0x1a0)==vm.bits(11.8)
  assert v.get(v.W+0x1f8)==(1 if on else 9);eq(v.get(v.W+0x1fc),10.66 if on else 4);assert v.get(v.W+0x200)==1;eq(v.get(v.W+0x204),10.76);assert v.get(v.P+0x2298)==1;eq(v.get(v.P+0x22a0),10.2)
  assert all(v.get(v.W+x)==vm.bits(11.66)for x in[0x1cc,0x1d0,0x1d4,0x1d8]);assert v.get(v.W+0x106)==raised
 # Damage conversion uses CVTTSS2SI, no clamp; fresh state reads allow different raised decisions.
 for damage in[-3.9,0,77.9,2147483648.,-2147483648.,math.inf,-math.inf,math.nan]:
  v=CPU(data);v.put(0x10226864,vm.bits(damage));go(v);f=vm.f32(damage);expected=0x80000000 if not math.isfinite(f)or f>=2147483648 or f< -2147483648 else int(f)&0xffffffff;assert next(e for e in v.events if e[0]=='bullets')[-3]==expected
 # Particle End can change ammo/owner; eligibility is NOT rechecked after the packet.
 v=CPU(data);v.hooks['end']=lambda q,n:(q.put(q.W+0x1e4,0),q.put(q.W+0x160,q.P2));go(v);assert v.get(v.W+0x1e4)==0xffffffff and next(e for e in v.events if e[0]=='bullets')[1]==v.P2
 # Event mode is cached before first position callback, whereas later receiver and vectors are fresh.
 v=CPU(data)
 def gunhook(q,n):
  if n==1:q.put(q.P+0x2814,0);q.put(q.W+0x160,q.P2);q.put(0x10223188,q.G2)
 v.hooks['gunposition']=gunhook;go(v);ev=next(e for e in v.events if e[0]=='event');assert ev[1]==0 and ev[2]==v.P2+0x3800 and ev[-1]==tuple(map(vm.bits,[37,7,9]))
 # Recoil branch chosen before RNG; following shake/spread/knock/eject choices reread raised.
 v=CPU(data);v.hooks['random']=lambda q,n:q.put(q.W+0x106,1,1);v.hooks['impulse']=lambda q,n:q.put(q.W+0x106,0,1);v.hooks['selector']=lambda q,n:q.put(q.W+0x106,1,1);v.hooks['bullets']=lambda q,n:q.put(q.W+0x106,0,1);v.hooks['sfx']=lambda q,n:q.put(q.W+0x106,1,1);go(v)
 assert next(e for e in v.events if e[0]=='impulse')[-2:]==(vm.bits(4),vm.bits(4));assert next(e for e in v.events if e[0]=='bullets')[9:12]==(0x3c0f0846,)*3;assert next(e for e in v.events if e[0]=='knock')[2]==vm.bits(5);assert v.get(v.W+0x1f8)==1
 # The transient .58 idle write precedes Knock; late helpers change the time used by final deadlines.
 v=CPU(data);v.hooks['knock']=lambda q,n:(q.put(q.W+0x1d8,vm.bits(-7)),q.put(0x10223188,q.G2));go(v);assert v.get(v.W+0x1d8)==vm.bits(101.66)and v.get(v.W+0x204)==vm.bits(100.76)
 for now in[math.nan,math.inf,-math.inf,16777216.]:
  v=CPU(data);v.put(v.G,vm.bits(now));v.put(v.W+0x1cc,vm.bits(-math.inf));go(v)
  for off in[0x1cc,0x1d0,0x1d4,0x1d8]:eq(v.get(v.W+off),vm.f32(vm.f32(now)+1.66))
 assert coverage==set(vm.ins),(set(vm.ins)-coverage)
 return dict(result='PASS',cases=cases,steps=steps,primary_bytes=1615,covered_instructions=len(coverage),total_instructions=len(vm.ins),uncovered=[],return_paths=kinds,target_executed=False,new_review_credit=0)
if __name__=='__main__':print(json.dumps(run(),indent=2))
