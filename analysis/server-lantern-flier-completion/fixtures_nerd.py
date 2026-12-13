"""PASS278 original decoded instruction fixtures. PE never loaded/executed."""
from pathlib import Path
import hashlib,importlib.util,itertools,json,math,struct
P=Path(__file__).resolve().parent
VP=P.parent/'server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('flier278_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
J=json.loads((P/('audit-nerd.json'if(P/'audit-nerd.json').exists()else'audit-nerd.json')).read_text(encoding='utf8'))
for b in J['ranges']:
 ins={int(i['address'],16):i['instruction']for i in b['instructions']};order=sorted(ins);n.ins.update(ins);n.nextpc.update(zip(order,order[1:]+[int(b['end_exclusive'],16)]))
BOUNDS={int(b['entry'],16):int(b['end_exclusive'],16)for b in J['ranges']}
class VM(n.VM):
 M,V,V2,G,G2,D=0x20000,0x30000,0x31000,0x40000,0x41000,0x50000
 def __init__(self):
  super().__init__();self.r['ecx']=self.M;self.rng=[];self.hooks={};self.lookup=0xffffffff
  for raw in J['raw']:
   a=int(raw['address'],16)
   for i,x in enumerate(bytes.fromhex(raw['bytes_hex'])):self.put(a+i,x,1)
  for a,v in[(self.M+4,self.V),(self.V+0x20c,0x60000),(self.V2+0x20c,0x61000),(self.V+0x174,0),(self.V2+0x174,0),(0x10223188,self.G),(0x102230b0,0x700000)]:self.put(a,v)
  for off,vec in [(0x28,[1,0,0]),(0x40,[0,1,0]),(0x34,[0,0,1])]:
   for i,x in enumerate(vec):self.put(self.G+off+i*4,n.bits(x))
  for i in range(3):self.put(self.M+0x3ac+i*4,0)
 def run(self,pc,stop):
  allpcs=set(n.ins)|set(n.nextpc.values())
  while pc not in stop:
   op,_,tail=n.ins[pc].partition(' ');ps=tail.split(',');nxt=n.nextpc[pc]
   if op in('jb','andps','fmul','fsubr','fldz'):
    self.trace.append(pc);self.steps+=1
    if op=='jb':nxt=int(tail,16)if self.c else nxt
    elif op=='andps':self.wr(ps[0],self.rd(ps[0])&self.rd(ps[1]))
    elif op=='fmul':assert tail.startswith('DWORD PTR');self.st0*=n.value(self.rd(tail))
    elif op=='fsubr':assert tail.startswith('DWORD PTR');self.st0=n.value(self.rd(tail))-self.st0
    elif op=='fldz':assert self.fpu_depth==0;self.st0=0.;self.fpu_depth=1;self.fp_pushes+=1
    pc=nxt
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0x89abcdef;pop=0
  if target==0x700000:
   event=('rng',arg(0),arg(1));self.events.append(event);result=self.rng.pop(0)
   hook=self.hooks.get('rng'+str(sum(e[0]=='rng'for e in self.events)))
   if hook:hook(self)
  elif target==0x100fc9f0:self.events.append(('sound',*[arg(i)for i in range(7)]))
  elif target==0x10119240:
   assert arg(0)==self.get(self.M+4)+0x50;self.events.append(('vectors',arg(0)))
   if 'vectors'in self.hooks:self.hooks['vectors'](self)
  elif target==0x1000e9b0:
   assert self.r['ecx']==self.M;self.events.append(('lookup',self.string(arg(0))));result=self.lookup;pop=4
  else:raise AssertionError(hex(target))
  self.r['eax']=result&0xffffffff;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd;self.r['esp']+=pop

def run():
 cases=steps=0;covered=set();counts={hex(a):0 for a in BOUNDS}
 def go(entry,v,args=()):
  nonlocal cases,steps
  v.r['ecx']=v.M
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  sentinel=0x8004+4*len(args);v.put(sentinel,0xfedcba98)
  before={k:v.r[k]for k in('esp','ebp','ebx','esi','edi')};ends={a for a,t in n.ins.items()if entry<=a<BOUNDS[entry]and t.startswith('ret')}
  v.run(entry,ends);assert before=={k:v.r[k]for k in before};assert v.get(0x8000)==0xdeadbeef
  cleanup=12 if entry==0x100407d0 else 8 if entry==0x10040870 else 0
  assert n.ins[v.pc]==('ret '+hex(cleanup)if cleanup else'ret');v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup and v.get(sentinel)==0xfedcba98;assert v.fpu_depth==(1 if cleanup else 0)
  cases+=1;steps+=v.steps+1;counts[hex(entry)]+=1;covered.update(v.trace+[v.pc]);return v
 def same(a,b):return math.isnan(a)and math.isnan(b)or n.bits(a)==n.bits(b)
 # Both RNG call orders, exact seven sound args, and fresh entity after callback.
 for pitch,index,change in itertools.product([95,105,0xffffffff],[0,1,0xffffffff],[False,True]):
  v=VM();v.rng=[pitch,index];sample=0x72000+4*(index&1);v.put((0x102122f4+4*index)&0xffffffff,sample)
  if change:v.hooks['rng2']=lambda q:q.put(q.M+4,q.V2)
  go(0x10040460,v);assert v.events==[('rng',95,105),('rng',0,1),('sound',0x61000 if change else 0x60000,2,sample,0x3f800000,0x3f4ccccd,0,pitch)]
  assert v.r['eax']==0x89abcdef and not v.rng
 for index,pitch,change in itertools.product([0,1,2,3,4,0xffffffff,0x80000000],[0,10,0xffffffff],[False,True]):
  v=VM();v.rng=[index]+([pitch]if index<4 else[])
  if change:v.hooks['rng2']=lambda q:q.put(q.M+4,q.V2)
  go(0x100410a0,v)
  expected=[('rng',0,3)]
  if index<4:expected += [('rng',0,10),('sound',0x61000 if change else 0x60000,3,[0x101ae840,0x101ae85c,0x101ae878,0x101ae894][index],0x3f800000,0x3f4ccccd,0,(pitch+95)&0xffffffff)]
  assert v.events==expected and not v.rng;assert v.r['eax']==(0x89abcdef if index<4 else index)
 # Arithmetic branches, argument overwrites, ignored first argument and non-dereference gates.
 vals=[-math.inf,-300.,-1.,-0.,0.,1.,100.,300.,math.inf,math.nan]
 zs=[-math.inf,-4.,-1.,-0.,0.,.5,2.,4.,math.inf,math.nan]
 for current,desired,z in itertools.product(vals,vals,zs):
  v=VM();v.put(v.M+0xf0,n.bits(current));v.put(v.D+8,n.bits(z));d=n.f32(desired-current)
  ptr=0 if d==0 or math.isnan(d)else v.D
  go(0x100407d0,v,(0xdead1234,n.bits(desired),ptr))
  if d>0:
   cap=n.f32(n.f32(z*(60 if z<0 or math.isnan(z)else 100))+100);expected=d if cap>d else cap
  elif d<0:cap=n.f32(n.f32(z*50)-150);expected=d if d>cap else cap
  else:expected=0.
  assert same(v.st0,expected),(current,desired,z,v.st0,expected)
  assert v.get(0x8004)==0xdead1234 and same(n.value(v.get(0x8008)),d)
  if d==0 or math.isnan(d):assert v.get(0x800c)==ptr and n.bits(v.st0)==0
  else:assert same(n.value(v.get(0x800c)),cap)
 # For finite dyadics here, x87 product/subtraction are exactly representable in binary64.
 for distance,z in itertools.product([-math.inf,-1.,0.,127.,128.,129.,math.inf,math.nan],[-math.inf,-2.,-.5,-0.,0.,.5,1.0000001192092896,8.,math.inf,math.nan]):
  v=VM();v.put(v.D+8,n.bits(z));ptr=0 if distance<128 else v.D;go(0x10040870,v,(n.bits(distance),ptr))
  expected=100. if distance<128 else 400-z*(600 if z<0 or math.isnan(z)else 100)
  assert math.isnan(expected)and math.isnan(v.st0)or v.st0==expected,(distance,z,v.st0,expected)
  assert same(n.value(v.get(0x8004)),distance if distance<128 else z)
 # Dot products follow original MULSS/ADDSS order. Independent branch oracle uses computed scalars.
 def dot(vec,b):return n.f32(n.f32(n.f32(vec[1]*b[1])+n.f32(vec[0]*b[0]))+n.f32(vec[2]*b[2]))
 def expected_sequence(f,r,u,dead):
  if abs(f)>abs(r)and abs(f)>abs(u):return'forward'if f>0 else'backward'
  if abs(r)>abs(u):return'right'if r>0 else'left'
  return'up'if u>0 else'fall'if dead else'down'
 bases=[[(1.,0.,0.),(0.,1.,0.),(0.,0.,1.)],[(.5,1.,-.25),(-1.,.25,.5),(.25,-.5,1.)]]
 for vec,dead,basis in itertools.product(itertools.product([-2.,0.,2.,math.nan],repeat=3),[0,1,0xffffffff],bases):
  v=VM()
  for i,x in enumerate(vec):v.put(v.M+0x3ac+4*i,n.bits(x))
  for off,b in zip([0x28,0x40,0x34],basis):
   for i,x in enumerate(b):v.put(v.G+off+4*i,n.bits(x))
  v.put(v.V+0x174,dead);go(0x10040f50,v);f,r,u=[dot(vec,b)for b in basis]
  assert v.events==[('vectors',v.V+0x50),('lookup',expected_sequence(f,r,u,dead))];assert v.r['eax']==0xffffffff
 # Callbacks replace both basis owner and private vector; subsequent reads must be fresh.
 for result in[0,1,0x80000000,0xffffffff]:
  v=VM();v.lookup=result
  def mutate(q):
   q.put(q.M+4,q.V2);q.put(q.V2+0x174,1);q.put(0x10223188,q.G2)
   for off,b in zip([0x28,0x40,0x34],bases[0]):
    for i,x in enumerate(b):q.put(q.G2+off+4*i,n.bits(x))
   for i,x in enumerate([0,0,-1]):q.put(q.M+0x3ac+4*i,n.bits(x))
  v.hooks['vectors']=mutate;go(0x10040f50,v);assert v.events==[('vectors',v.V+0x50),('lookup','fall')]and v.r['eax']==result
 assert covered==set(n.ins),[hex(x)for x in set(n.ins)-covered]
 return dict(cases=cases,steps=steps,bodies=5,bytes=867,covered_instructions=len(covered),total_instructions=len(n.ins),per_body_cases=counts,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
