"""Bounded instruction fixtures; original DLL never loaded/executed."""
from pathlib import Path
import itertools,json,re
import importlib.util
_spec=importlib.util.spec_from_file_location('crab_lifecycle_vm',Path(__file__).resolve().parents[1]/'server-staticdecal-lifecycle/native_vm.py')
vm=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(vm)
P=Path(__file__).resolve().parent
SOUND_TABLES=[(0x102120b8,[0x101ac2dc,0x101ac2f8,0x101ac314]),(0x102120c4,[0x101ac330,0x101ac350,0x101ac370]),(0x102120d0,[0x101ac390,0x101ac3a8]),(0x1021209c,[0x101ac3c0,0x101ac3dc]),(0x102120a4,[0x101ac3f8,0x101ac414,0x101ac430]),(0x102120b0,[0x101ac44c,0x101ac464])]
SOUNDS=[x for _,xs in SOUND_TABLES for x in xs]
for name in ['1002a880','1002b720','1002b0e0','1002afa0','1002b0a0','1002aa00','1002aa10','1002aa20','1002af10']:
 for line in (P/(name+'.asm')).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
order=sorted(vm.ins);vm.nextpc.update(dict(zip(order,order[1:])));vm.nextpc[order[-1]]=order[-1]+5
class VM(vm.VM):
 def __init__(self):
  super().__init__();self.created=0x20000;self.pev=self.created+0x80;self.existing=0;self.allocated=0x30000;self.hook=None
  self.put(0x10222f9c,0x700000);self.put(0x10223044,0x700004)
  self.put(self.pev+0x20c,self.created);self.put(self.created+0x7c,0)
  for i in range(0,0x36c,4):self.put(self.allocated+i,0xa5a50000+i)
  self.events=[]
 def call(self,target):
  if target==0x700000:self.events.append(('create',));self.r['eax']=self.created
  elif target==0x700004:
   self.events.append(('alloc',self.get(self.r['esp']),self.get(self.r['esp']+4)));self.r['eax']=self.allocated
  else:raise AssertionError(('unmodeled call',hex(target)))
  if self.hook:self.hook(self,target)
 def factory(self,entry,supplied):
  self.put(0x8004,supplied);before={r:self.r[r]for r in ['esp','ebp','ebx','esi','edi']}
  self.run(entry,{0x1002a8d3,0x1002a8db,0x1002a8d6,0x1002a8a1})
  # 1002a8a1 is an intermediate boundary: either valid pev or the NULL read fault.
  if self.pc==0x1002a8a1:
   if self.r['esi']==0:
    assert vm.ins[self.pc]=='mov ecx,DWORD PTR [esi+0x20c]';return ('invalid-read',0x20c)
   self.run(self.pc,{0x1002a8d3,0x1002a8db,0x1002a8d6})
  if self.pc==0x1002a8d6:
   assert self.r['eax']==0 and vm.ins[self.pc]=='mov DWORD PTR [eax+0x4],esi';return ('invalid-write',4,self.r['esi'])
  assert {r:self.r[r]for r in before}==before and self.get(0x8000)==0xdeadbeef and vm.ins[self.pc]=='ret'
  return ('return',self.r['eax'])
def run_tests():
 cases=steps=0
 for entry,supplied,has_edict,private,allocate in itertools.product([0x1002a880,0x1002b720],[False,True],[False,True],[0,0x40000],[0,0x30000]):
  v=VM();v.put(v.pev+0x20c,v.created if has_edict else 0);v.put(v.created+0x7c,private);v.allocated=allocate
  before=dict(v.mem);result=v.factory(entry,v.pev if supplied else 0)
  reuse=has_edict and private!=0
  expected_events=([]if supplied else[('create',)])+([]if reuse else[('alloc',v.created if has_edict else 0,0x36c)])
  assert v.events==expected_events
  if reuse:
   assert result==('return',private) and v.get(0x8004)==v.pev
   assert all(v.mem[a]==b for a,b in before.items()if a>=0x20000)
  elif allocate:
   assert result==('return',allocate) and v.get(0x8004)==allocate
   assert v.get(allocate)==0x101ac5a0 and v.get(allocate+4)==v.pev
   assert all(v.get(allocate+i)==0xa5a50000+i for i in range(8,0x36c,4))
  else:assert result==('invalid-write',4,v.pev) and v.get(0x8004)==0
  cases+=1;steps+=v.steps
 for entry in [0x1002a880,0x1002b720]:
  v=VM();v.created=0;assert v.factory(entry,0)==('invalid-read',0x20c) and v.events==[('create',)];cases+=1;steps+=v.steps
 # Engine callback mutates caller argument: factory keeps the original pev in preserved ESI.
 v=VM();v.hook=lambda v,t:v.put(0x8004,0x55550000)
 assert v.factory(0x1002a880,v.pev)==('return',v.allocated) and v.get(v.allocated+4)==v.pev and v.get(0x8004)==v.allocated
 cases+=1;steps+=v.steps
 return dict(cases=cases,native_subset_steps=steps)

class Actor(vm.VM):
 def __init__(self):
  super().__init__();self.obj=0x30000;self.pev=0x20000;self.globalvars=0x50000;self.strbase=0x60000;self.cvar=16.0;self.hook=None;self.init_result=1
  for a in range(self.obj,self.obj+0x36c,4):self.put(a,0x13572468)
  for a in range(self.pev,self.pev+0x2a0,4):self.put(a,0xabcdef01)
  self.put(self.obj,0x101ac5a0);self.put(self.obj+4,self.pev);self.put(0x101ac5a0+0x30,0x710000);self.put(0x101ac5a0+0x13c,0x710004)
  self.put(0x10222f50,0x710008);self.put(0x1022302c,0x71000c);self.put(0x10223188,self.globalvars);self.put(self.globalvars+0x98,self.strbase)
  self.put(0x10226818,vm.bits(75.))
  for table,values in SOUND_TABLES:
   for i,x in enumerate(values):self.put(table+4*i,x)
  self.put(self.pev+0xb8,0);self.put(self.pev+0x20c,0x22000);self.put(self.pev+0x164,0);self.r['ecx']=self.obj
 def width(self,x):return 128 if x.startswith('XMMWORD PTR') else super().width(x)
 def wr(self,x,v):
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set) else {stop}
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op=='jb':
    self.steps+=1;self.trace.append(pc);pc=int(tail,16)if self.c else nxt
   elif op in ('movq','unpcklps','cvtdq2ps'):
    self.steps+=1;self.trace.append(pc)
    if op=='movq':self.wr(ps[0],self.rd(ps[1])&0xffffffffffffffff)
    elif op=='unpcklps':
     x,y=self.rd(ps[0]),self.rd(ps[1]);self.wr(ps[0],(x&0xffffffff)|((y&0xffffffff)<<32)|(((x>>32)&0xffffffff)<<64)|(((y>>32)&0xffffffff)<<96))
    else:
     x=self.rd(ps[1]);self.wr(ps[0],sum(vm.bits(float(vm.signed((x>>(32*i))&0xffffffff)))<<(32*i)for i in range(4)))
    pc=nxt
   else:
    # Execute one inherited instruction. Every successor here has its own saved PC.
    super().run(pc,set(vm.ins)-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  sp=self.r['esp'];cx=self.r['ecx']
  if target==0x710000:self.events.append(('precache',cx));self.r['eax']=0
  elif target==0x710008:
   self.events.append(('setmodel',self.get(sp),self.get(sp+4)));self.r['eax']=0
  elif target==0x71000c:
   self.events.append(('cvar',self.get(sp)));self.st0=self.cvar
  elif target==0x710010:
   self.events.append(('parentcaps',cx));self.r['eax']=0x12345678;self.put(cx+0x100,0x88776655)
  elif target==0x10116a30:
   self.events.append(('soundhelper',self.get(sp)));self.r['eax']=0
  elif target==0x10116990:
   self.events.append(('modelhelper',self.get(sp)));self.r['eax']=0x87654321
  elif target==0x1011a030:
   v,mins,maxs=(self.get(sp+4*i)for i in range(3));self.events.append(('bounds',v,tuple(self.get(mins+4*i)for i in range(3)),tuple(self.get(maxs+4*i)for i in range(3))))
  elif target==0x1000eb40:
   self.events.append(('bodygroup',cx,self.get(sp),self.get(sp+4)));self.r['esp']+=8;self.r['eax']=0
  elif target==0x710004:
   v=self.get(self.obj+4);self.events.append(('init',cx,self.get(v+0x164),tuple(self.get(v+x)for x in [0x178,0x17c,0x180]),tuple(self.get(self.obj+x)for x in [0x208,0x224,0x304,0x31c])))
   self.r['eax']=self.init_result
  else:raise AssertionError(('unmodeled call',hex(target)))
  if self.hook:self.hook(self,target)
  self.r['ecx']=0xabcd0000;self.r['edx']=0xdcba0000

# Expected conversion is derived from the instruction contract, not model code branches.
def convert(x):
 import math,struct
 f=struct.unpack('<f',struct.pack('<I',vm.bits(x)))[0]
 k=0x80000000 if not math.isfinite(f)or f>=2147483648 or f< -2147483648 else int(f)&0xffffffff
 return k,vm.bits(float(vm.signed(k)))

def check_regs(v,before):
 assert {r:v.r[r]for r in before}==before and v.get(0x8000)==0xdeadbeef
 assert vm.ins[v.pc].startswith('ret')

def run():
 result=run_tests();cases=result['cases'];steps=result['native_subset_steps']
 # Two false predicates ignore both arguments but own exactly eight stack bytes.
 for entry,a,b in itertools.product([0x1002aa00,0x1002aa10],[0,0xffffffff,0x7fc00000],[0,0x12345678,0xff800000]):
  v=Actor();v.put(0x8004,a);v.put(0x8008,b);before=dict(v.r);v.run(entry,{entry+2})
  assert v.r['eax']==0 and vm.ins[v.pc]=='ret 0x8' and not v.events and v.r['esp']==before['esp'];cases+=1;steps+=v.steps
 for override in [0,1,7,99,0x7fffffff,0x80000000,0xffffffff]:
  v=Actor();v.put(v.obj+0x350,override);before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1002aa20,{0x1002aa30});check_regs(v,before)
  assert v.r['eax']==(override or 7)and not v.events;cases+=1;steps+=v.steps
 # CGib ObjectCaps is a separate class body: parent's side effects retained, mask discarded.
 for parent in [0,0x40000]:
  v=Actor();v.put(v.obj+0x14,parent);v.put(0x40000,0x41000);v.put(0x41000+0x40,0x710010)
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1002af10,{0x1002af21});check_regs(v,before)
  assert v.r['eax']==0x80000000 and v.events==([('parentcaps',parent)]if parent else [])
  if parent:assert v.get(parent+0x100)==0x88776655
  cases+=1;steps+=v.steps
 for model in [0,0x100,0x80000000,0xffffffff]:
  v=Actor();v.put(v.pev+0xb8,model);before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1002afa0,{0x1002b09e});check_regs(v,before)
  expected=[('modelhelper',(v.strbase+model)&0xffffffff if model else 0x101ac7e4)]+[('soundhelper',x)for x in SOUNDS]+[('modelhelper',0x101ac7f8),('modelhelper',0x101ac814)]
  assert v.events==expected and v.r['eax']==0x87654321;cases+=1;steps+=v.steps
 # The next sound pointer is not captured before the preceding callback.
 for table,values in SOUND_TABLES:
  v=Actor()
  def hook(v,t):
   if t==0x10116a30 and v.events[-1]==('soundhelper',values[0]):v.put(table+4,0x12345678)
  v.hook=hook;v.run(0x1002afa0,{0x1002b09e})
  expected=list(SOUNDS);expected[expected.index(values[1])]=0x12345678
  assert [x[1]for x in v.events if x[0]=='soundhelper']==expected
  cases+=1;steps+=v.steps
 scales=[0.,-0.,16.999999,16.9,-16.9,1e-40,16777217.,2147483520.,2147483648.,-2147483648.,-2147483904.,float('inf'),float('-inf'),float('nan')]
 for value in scales:
  v=Actor();v.cvar=value;before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1002b0a0,{0x1002b0d3});check_regs(v,before)
  assert v.events==[('cvar',0x101aaf1c)] and v.get(v.pev+0xb0)==convert(value)[1];cases+=1;steps+=v.steps
 for model,value,health,skill in itertools.product([0,0x100],scales,[0,0x80000000,vm.bits(1.),vm.bits(-1.),0x7f800000,0xff800000,0x7fc12345],[0,vm.bits(75.),vm.bits(-1.),0x7fc54321]):
  v=Actor();v.cvar=value;v.put(0x10226818,skill);v.put(v.pev+0xb8,model);v.put(v.pev+0x164,health)
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1002b0e0,{0x1002b22a});check_regs(v,before)
  k,pos=convert(value);neg=vm.bits(float(vm.signed((-k)&0xffffffff)))
  expected=[('precache',v.obj),('setmodel',0x22000,v.strbase+model if model else 0x101ac7e4),('cvar',0x101aaf80),('bounds',v.pev,(neg,neg,0),(pos,pos,vm.bits(36.))),('init',v.obj,skill if health in [0,0x80000000]else health,(0,0,vm.bits(28.)),(vm.bits(.5),0,0x340,247))]
  assert v.events==expected,(value,hex(health),v.events,expected)
  assert v.get(v.pev+0x10c)==3 and v.get(v.pev+0x108)==4 and v.get(v.obj+0x350)==0x13572468
  cases+=1;steps+=v.steps
 # Virtual Precache may change the model and CVar callback may replace pev.
 v=Actor();newpev=0x24000
 for off in range(0,0x2a0,4):v.put(newpev+off,0)
 v.put(newpev+0x164,vm.bits(75.));v.put(newpev+0x20c,0x27000)
 def hook(v,t):
  if t==0x710000:v.put(v.pev+0xb8,0x777)
  elif t==0x71000c:v.put(v.obj+4,newpev)
 v.hook=hook;v.run(0x1002b0e0,{0x1002b22a})
 assert v.events[1]==('setmodel',0x22000,v.strbase+0x777) and v.events[3][1]==newpev and v.events[4][2]==vm.bits(75.)
 cases+=1;steps+=v.steps
 return dict(result='PASS',cases=cases,native_subset_steps=steps,limits='Nine saved native bodies (eight CCrab and separate CGib ObjectCaps) interpreted with explicit engine, resource, bounds, parent caps and MonsterInit mocks. Factory faults stop before invalid access. SSE nearest rounding and masked invalid conversions only; no unmasked exceptions, arbitrary MXCSR modes, original allocator/helper implementation equivalence, resource loading, monster AI or DLL execution.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
