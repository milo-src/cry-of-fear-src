"""PASS256 actual x86 scale-helper subset; explicit OpenGL mocks, no DLL execution."""
from pathlib import Path
import sys,re,itertools,json
P=Path(__file__).resolve().parent
PACKET=P if (P/'native_vm.py').exists() else P.parent/'client-texture-probe-cache'
sys.path.insert(0,str(PACKET))
import native_vm as vm
source=PACKET/'100630e0.asm'
if not source.exists(): source=P/'client-native236.asm'
for line in source.read_text().splitlines():
 parts=line.split('\t')
 if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
  a=int(parts[0][:-1],16)
  if 0x100630e0<=a<0x10063148: vm.ins[a]=' '.join(parts[2].split())
order=sorted(a for a in vm.ins if 0x100630e0<=a<0x10063148)
vm.nextpc.update(dict(zip(order,order[1:])))
assert len(order)==28 and vm.ins[0x10063147]=='ret'

class VM(vm.VM):
 def __init__(self):
  super().__init__();self.active=0x84c3;self.mode=0x1701;self.events=[];self.matrices={};self.identity_hook=None
  for cell,target in [(0x101be764,0x700100),(0x101be6d4,0x700104),(0x101be6cc,0x700108),(0x101be700,0x70010c)]:self.put(cell,target)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x700100:
   self.active=arg(0);self.events.append(('active',self.active));self.r['esp']+=4
  elif target==0x700104:
   self.mode=arg(0);self.events.append(('mode',self.mode));self.r['esp']+=4
  elif target==0x700108:
   assert self.mode==0x1702;self.events.append(('identity',));self.matrices[self.active]=('identity',)
   if self.identity_hook:self.identity_hook(self)
  elif target==0x70010c:
   args=tuple(arg(i) for i in range(3));assert self.mode==0x1702;self.events.append(('scale',*args));self.matrices[self.active]=args;self.r['esp']+=12
  else:raise AssertionError(('unmodeled call',hex(target)))
  self.r['eax']=0xcafe
 def run_scale(self,unit,x,y):
  for i,a in enumerate((unit,x,y)):self.put(0x8004+4*i,a)
  before={r:self.r[r] for r in ['esp','ebp','ebx','esi','edi']}
  self.run(0x100630e0,0x10063147)
  assert all(self.r[r]==val for r,val in before.items()) and self.get(0x8000)==0xdeadbeef
  assert self.r['eax']==0xcafe # Final MatrixMode callback result is not normalized by helper.

def run_scale_tests():
 cases=steps=0
 units=[0,1,3,31,0xffffffff,0xffff7b40,0x7fffffff,0x80000000]
 scales=[0,1,2,0xffffffff,0xfffffffe,0x80000000,0x7fffffff,16777215,16777216,16777217,16777219,0xfeffffff]
 for unit,x,y in itertools.product(units,scales,scales):
  v=VM();v.run_scale(unit,x,y);active=(unit+0x84c0)&0xffffffff
  expected=[('active',active),('mode',0x1702),('identity',)]
  if x and y:expected += [('scale',vm.bits(float(vm.signed(x))),vm.bits(float(vm.signed(y))),0x3f800000)]
  expected += [('mode',0x1700)]
  assert v.events==expected and v.active==active and v.mode==0x1700
  assert v.matrices[active]==(expected[3][1:] if x and y else ('identity',))
  cases+=1;steps+=v.steps
 # Signed integer conversion and nearest-even precision, not reinterpretation as float bits.
 expected_bits={0x80000000:0xcf000000,0x7fffffff:0x4f000000,0xffffffff:0xbf800000,16777217:0x4b800000,16777219:0x4b800002}
 for integer,fbits in expected_bits.items():
  v=VM();v.run_scale(0,integer,1);assert v.events[3]==('scale',fbits,0x3f800000,0x3f800000);cases+=1;steps+=v.steps
 # x==0 branches before reading y. Unmapped third argument is not touched.
 v=VM();v.put(0x8004,0);v.put(0x8008,0);v.run(0x100630e0,0x10063147)
 assert v.events==[('active',0x84c0),('mode',0x1702),('identity',),('mode',0x1700)];cases+=1;steps+=v.steps
 # Scale values are loaded after LoadIdentity, not saved across earlier callbacks.
 v=VM()
 def change(v):v.put(0x8008,3);v.put(0x800c,5)
 v.identity_hook=change;v.run_scale(1,0,0);assert v.events[3]==('scale',vm.bits(3.),vm.bits(5.),vm.bits(1.));cases+=1;steps+=v.steps
 return dict(result='PASS',scale_cases=cases,native_subset_steps=steps,limits='Actual 100630e0 instructions, explicit stdcall GL mocks, default round-nearest float32 model; no target execution, driver validity/error or alternate MXCSR rounding proof.')

if __name__=='__main__':print(json.dumps(run_scale_tests(),indent=2))
