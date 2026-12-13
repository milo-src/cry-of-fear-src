"""Nine full CFaceless native bodies. External engine/dependency calls mocked.
No target DLL execution; float32 nearest rounding with masked exceptions.
"""
from pathlib import Path
import hashlib, importlib.util, itertools, json, math
P=Path(__file__).resolve().parent
VM_PATH=P.parent/'server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('faceless_bounded_vm',VM_PATH)
n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
J=json.loads((P/('audit-faceless.json' if (P/'audit-faceless.json').exists() else 'audit-faceless.json')).read_text())
ENTRIES={0x10039440,0x100394a0,0x10039500,0x10039510,0x10039520,0x100397a0,0x10039980,0x100399f0,0x10039ac0}
for body in J['ranges']:
 if int(body['entry'],16) not in ENTRIES:continue
 ins={int(i['address'],16):i['instruction'] for i in body['instructions']}
 order=sorted(ins);n.ins.update(ins);n.nextpc.update(zip(order,order[1:]+[int(body['end_exclusive'],16)]))
ENDS={pc for pc,t in n.ins.items() if t.startswith('ret')}
JBS={pc for pc,t in n.ins.items() if t.startswith('jb ')}
TABLES={0x10212248:[0x101ae2b0,0x101ae2d0],0x10212250:[0x101ae2f0,0x101ae310,0x101ae330],0x1021225c:[0x101ae350,0x101ae36c],0x10212264:[0x101ae22c,0x101ae248,0x101ae264],0x10212270:[0x101ae280,0x101ae298]}
class VM(n.VM):
 M,V,G,S=0x20000,0x21000,0x22000,0x23000
 def __init__(self):
  super().__init__();self.r['ecx']=self.M;self.events=[];self.random=[];self.hook=None;self.base_result=0x80000040;self.cvar=120.75
  for a,v in [(self.M+4,self.V),(self.V+0x20c,0x888),(self.V+0xb8,0),(self.V+0xb0,0),(self.M+0x350,0),(self.M+0x214,0),(self.M+0x368,n.bits(4.)),(0x10223188,self.G),(self.G,n.bits(5.)),(self.G+0x98,self.S),(0x102230b0,0x7000b0),(0x1022302c,0x70002c),(0x101a1380,n.bits(2.))]:self.put(a,v)
  for table,values in TABLES.items():
   for i,x in enumerate(values):self.put(table+4*i,x)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set) else {stop}
  while pc not in stops:
   if pc in JBS:
    self.trace.append(pc);self.steps+=1;pc=int(n.ins[pc].split()[1],16) if self.c else n.nextpc[pc]
   else:
    super().run(pc,stops|JBS);pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  cleanup=0;result=0xabcdef
  if target==0x7000b0:
   assert self.random;event=('rng',arg(0),arg(1));result=self.random.pop(0)&n.MASK
  elif target==0x100fc9f0:event=('sound',*[arg(i) for i in range(7)])
  elif target==0x100bf880:
   assert self.r['ecx']==self.M;event=('base_ignore',);result=self.base_result
  elif target==0x10116990:event=('precache_model',arg(0))
  elif target==0x10116a30:event=('precache_sound',arg(0))
  elif target==0x70002c:
   assert self.st0 is None;event=('cvar',arg(0));self.st0=self.cvar
  else:raise AssertionError(('unmodeled call',hex(target)))
  self.events.append(event);self.r['eax']=result;self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
  if self.hook:self.hook(self,event[0])
  self.r['esp']+=cleanup
 def entry(self,entry,args=()):
  saved={k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']}
  for i,x in enumerate(args):self.put(0x8004+4*i,x&n.MASK)
  self.run(entry,ENDS)
  assert all(self.r[k]==v for k,v in saved.items())
  assert self.get(self.r['esp'])==0xdeadbeef and not self.random
  cleanup=8 if entry in [0x10039500,0x10039510] else 0
  assert n.ins[self.pc]==('ret 0x8' if cleanup else 'ret')
  self.trace.append(self.pc);self.steps+=1
  self.r['esp']+=4+cleanup;self.pc=0xdeadbeef
  assert self.r['esp']==saved['esp']+4+cleanup
  return self

def run():
 cases=steps=0;coverage=set()
 def keep(v):
  nonlocal cases,steps
  cases+=1;steps+=v.steps;coverage.update(v.trace)
 for entry,lo,hi,add,table in [(0x10039440,0,9,95,0x10212250),(0x100394a0,-5,5,100,0x10212248)]:
  for pitch,index in itertools.product(range(lo,hi+1),range(len(TABLES[table]))):
   v=VM();v.random=[pitch,index];v.entry(entry)
   assert v.events==[('rng',lo&n.MASK,hi),('rng',0,len(TABLES[table])-1),('sound',0x888,2,TABLES[table][index],n.bits(1.),n.bits(.8),0,pitch+add)]
   keep(v)
  for pitch in [0x7fffffff,0xffffffff,0xffffffb0]:
   v=VM();v.random=[pitch,0];v.entry(entry);assert v.events[-1][-1]==(pitch+add)&n.MASK;keep(v)
  v=VM();v.random=[0,0]
  def fresh(v,name):
   if name=='rng' and len(v.events)==2:v.put(v.M+4,0x60000);v.put(0x6020c,0x999)
  v.hook=fresh;v.entry(entry);assert v.events[-1][1]==0x999;keep(v)
 for entry,eax,arg in itertools.product([0x10039500,0x10039510],[0,1,0x80000000,0xffffffff],[0,0xdeadbeef]):
  v=VM();v.r['eax']=eax;v.r['ecx']=0;v.entry(entry,[arg,arg^n.MASK]);assert v.r['eax']==0 and not v.events;keep(v)
 for override in [0,1,7,0xffffffff,0x80000000]:
  v=VM();v.put(v.M+0x350,override);v.entry(0x10039520);assert v.r['eax']==(override or 7);keep(v)
 for pitch,gate,index in itertools.product(range(10),range(6),range(2)):
  v=VM();v.random=[pitch,gate]+([index] if gate<2 else []);v.entry(0x10039980)
  expected=[('rng',0,9),('rng',0,5)]
  if gate<2:expected+=[('rng',0,1),('sound',0x888,2,TABLES[0x1021225c][index],n.bits(1.),n.bits(.8),0,pitch+95)]
  assert v.events==expected;keep(v)
 for gate in [-2147483648,-1,0,1,2,2147483647]:
  v=VM();v.random=[9,gate]+([1] if gate<2 else []);v.entry(0x10039980);assert len(v.events)==(4 if gate<2 else 2);keep(v)
 vals=[-math.inf,-1.,0.,4.,5.,6.,math.inf,math.nan]
 for activity,time,deadline,base in itertools.product([0,0x1a,0x1b,0x1e,0xffffffff],vals,vals,[0,0x80000040]):
  v=VM();v.base_result=base;v.put(v.M+0x214,activity);v.put(v.M+0x368,n.bits(deadline));v.put(v.G,n.bits(time));v.entry(0x100397a0)
  assert v.events==[('base_ignore',)]
  expected=base|(0x300 if activity==0x1e and deadline>=time else 0)
  assert v.r['eax']==expected
  updated=n.bits(n.f32(time+2.)) if activity in [0x1a,0x1b] and time>deadline else n.bits(deadline)
  assert v.get(v.M+0x368)==updated;keep(v)
 v=VM()
 def mutate_base(v,name):
  if name=='base_ignore':v.put(v.M+0x214,0x1e);v.put(v.M+0x368,n.bits(5.));v.put(v.G,n.bits(5.))
 v.hook=mutate_base;v.entry(0x100397a0);assert v.r['eax']==v.base_result|0x300;keep(v)
 seq=sum([TABLES[t] for t in [0x10212264,0x10212270,0x10212248,0x10212250,0x1021225c]],[])
 for model in [0,0x10,0xfffffff0]:
  v=VM();v.put(v.V+0xb8,model);v.entry(0x100399f0)
  assert v.events==[('precache_model',(v.S+model)&n.MASK if model else 0x101ae5d0)]+[('precache_sound',x) for x in seq];keep(v)
 v=VM()
 def mutate_sound(v,name):
  if name=='precache_model':v.put(0x1021225c,0x12345678)
 v.hook=mutate_sound;v.entry(0x100399f0);assert v.events[-2]==('precache_sound',0x12345678);keep(v)
 for cvar in [-math.inf,-2147483649.,-2147483648.,-16777217.,-120.75,-.75,-0.,0.,.75,120.75,16777217.,2147483647.,math.inf,math.nan]:
  v=VM();v.cvar=cvar;v.entry(0x10039ac0);x=n.f32(cvar)
  out=-2147483648 if not math.isfinite(x) or x>=2147483648 or x< -2147483648 else int(x)
  assert v.events==[('cvar',0x101aaf1c)] and v.st0 is None and v.get(v.V+0xb0)==n.bits(float(out));keep(v)
 v=VM()
 def fresh_yaw(v,name):
  if name=='cvar':v.put(v.M+4,0x60000)
 v.hook=fresh_yaw;v.entry(0x10039ac0);assert v.get(0x600b0)==n.bits(120.);keep(v)
 assert coverage==set(n.ins),[hex(x) for x in set(n.ins)-coverage]
 return dict(result='PASS',cases=cases,steps=steps,bodies=len(ENTRIES),bytes=640,covered_instructions=len(coverage),total_instructions=len(n.ins),target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
