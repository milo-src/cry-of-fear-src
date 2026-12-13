"""PASS289 C decoded native wrappers and time-writer support; stdout only."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];HERE=Path(__file__).resolve().parent
SPEC=importlib.util.spec_from_file_location('sewer_save_vm',ROOT/'analysis/server-customdecal-senders/native_vm.py');vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
assert hashlib.sha256((ROOT/'analysis/server-customdecal-senders/native_vm.py').read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
PRIMARY=[0x1006c710,0x1006c750]
def prepare():
 spec=importlib.util.spec_from_file_location('sewer_c_capture',HERE/'c_capture.py');cap=importlib.util.module_from_spec(spec);spec.loader.exec_module(cap)
 saved=json.loads((HERE/'c_support.json').read_text('utf8'));fresh=cap.capture();assert fresh==saved
 vm.ins.clear();vm.nextpc.clear();ends={};primary=set();support=set()
 for r in saved['ranges']:
  a=int(r['entry'],16)
  if a not in PRIMARY+[0x1011b3c0]:continue
  rows=r['instructions'];order=[int(i['address'],16)for i in rows];vm.ins.update({int(i['address'],16):i['instruction']for i in rows});vm.nextpc.update(dict(zip(order,order[1:]+[int(r['end_exclusive'],16)])));ends[a]={i for i in order if vm.ins[i].startswith('ret')}
  (primary if a in PRIMARY else support).update(order)
 return ends,primary,support
class VM(vm.VM):
 def __init__(self):
  super().__init__();self.obj=0x30000;self.pev=0x20000;self.newpev=0x21000;self.context=0x40000;self.newcontext=0x41000;self.g=0x50000;self.newg=0x51000;self.base_result=1;self.derived_result=1;self.reentrant=False;self.name=0
  for off in range(0,0x374,4):self.put(self.obj+off,0xa5a50000+off)
  self.put(self.obj+4,self.pev);self.put(self.pev,0x123);self.put(self.pev+0x1d0,0x111)
  self.put(self.newpev,0x456);self.put(self.newpev+0x1d0,0)
  self.put(0x10223188,self.g);self.put(self.g+0x98,0x60000);self.put(self.newg+0x98,0xfffffff0)
  self.put(0x8004,self.context);self.put(0x8008,0x76543210);self.r['ecx']=self.obj
 def call(self,target):
  sp=self.r['esp'];cx=self.r['ecx']
  if target in (0x100c19a0,0x100c1ec0):
   self.events.append(('base',target,cx,self.get(sp)))
   if self.reentrant:
    self.put(0x8004,self.newcontext);self.put(self.obj+4,self.newpev);self.put(0x10223188,self.newg);self.put(self.newpev+0x1d0,self.name)
   self.r['esp']+=4;self.r['eax']=self.base_result
  elif target==0x10117010:
   self.events.append(('read',cx,*[self.get(sp+4*i)for i in range(4)]));self.r['esp']+=16;self.r['eax']=self.derived_result
  elif target==0x1011adc0:
   self.events.append(('write',cx,*[self.get(sp+4*i)for i in range(5)]));self.r['esp']+=20;self.r['eax']=self.derived_result
  else:raise AssertionError(('unmodeled call',hex(target)))
  self.r['ecx']=0xabcd0000;self.r['edx']=0xdcba0000

def run():
 ends,primary,support=prepare();cases=steps=0;coverage=set();support_cases=support_steps=0;support_coverage=set()
 for entry,base_result,derived_result,name,reentrant in itertools.product(PRIMARY,[0,1,0x80000000,0xffffffff],[0,1,0x80000001,0xffffffff],[0,1,0x80000000,0xffffffff],[False,True]):
  v=VM();v.base_result=base_result;v.derived_result=derived_result;v.reentrant=reentrant;v.name=name;v.put(v.pev+0x1d0,name)
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};oldfields=[v.get(v.obj+o)for o in [0x368,0x36c,0x370]]
  v.run(entry,ends[entry]);coverage.update(v.trace+[v.pc]);steps+=v.steps+1;cases+=1
  assert {r:v.r[r]for r in before}==before and vm.ins[v.pc]=='ret 0x4' and v.get(v.r['esp'])==0xdeadbeef
  v.r['esp']+=8;assert v.r['esp']==before['esp']+8 and v.get(0x8008)==0x76543210
  expected_context=v.newcontext if reentrant else v.context
  assert v.get(0x8004)==expected_context and [v.get(v.obj+o)for o in [0x368,0x36c,0x370]]==oldfields
  parent=0x100c19a0 if entry==0x1006c710 else 0x100c1ec0
  assert v.events[0]==('base',parent,v.obj,v.context);assert v.r['eax']==(derived_result if base_result else 0)
  if not base_result:assert len(v.events)==1
  elif entry==0x1006c710:assert v.events==[('base',parent,v.obj,v.context),('read',expected_context,0x101b8e6c,v.obj,0x10212c28,1)]
  else:
   label=((0xfffffff0 if reentrant else 0x60000)+(name or (0x456 if reentrant else 0x123)))&0xffffffff
   assert v.events==[('base',parent,v.obj,v.context),('write',v.context,label,0x101b8e6c,v.obj,0x10212c28,1)]
 # Existing type15 helper executes its original decoded body. Buffer header/data are mocks.
 for count,present,value,basetime in itertools.product([-1,0,1,2],[False,True],[0.,-0.,102.5,-5.,math.inf,math.nan],[0.,100.,-40.]):
  v=TimeVM();v.put(v.context,v.data if present else 0);v.put(v.data+0x550,vm.bits(basetime));v.put(v.source,vm.bits(value));v.put(v.source+4,vm.bits(value));v.r['ecx']=v.context
  for i,x in enumerate([0x101b8bb8,v.source,count&vm.MASK]):v.put(0x8004+4*i,x)
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};src=[v.get(v.source),v.get(v.source+4)]
  v.run(0x1011b3c0,ends[0x1011b3c0]);support_coverage.update(v.trace+[v.pc]);support_steps+=v.steps+1;support_cases+=1
  assert {r:v.r[r]for r in before}==before and vm.ins[v.pc]=='ret 0xc' and v.get(0x8000)==0xdeadbeef
  v.r['esp']+=16;assert v.r['esp']==0x8010
  assert v.events[0]==('header',v.context,0x101b8bb8,(count*4)&vm.MASK)
  assert len(v.events)==1+max(count,0) and [v.get(v.source),v.get(v.source+4)]==src
  expected=vm.f32(vm.f32(value)-vm.f32(basetime))if present else vm.f32(value)
  for ev in v.events[1:]:
   assert ev[:3]==('data',v.context,4)
   actual=vm.value(ev[3]);assert math.isnan(actual)and math.isnan(expected)or ev[3]==vm.bits(expected)
 assert coverage==primary and support_coverage==support
 return dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(primary),missing=[],support_cases=support_cases,support_steps=support_steps,support_covered_instructions=len(support_coverage),support_total_instructions=len(support),target_executed=False,limits='Two complete wrapper bodies with explicit base/read/write mocks; separate decoded prior-reviewed time-writer body with buffer mocks. Native decoder time-add and zero-field clearing checked statically, not executed. No runtime, game, actual buffer IO or unrestricted FP equivalence.')

class TimeVM(vm.VM):
 def __init__(self):
  super().__init__();self.context=0x40000;self.data=0x50000;self.source=0x60000
 def call(self,target):
  sp=self.r['esp'];cx=self.r['ecx'];args=[self.get(sp+4*i)for i in range(2)]
  if target==0x101161d0:self.events.append(('header',cx,*args))
  elif target==0x10116140:
   assert args[1]==4;self.events.append(('data',cx,args[1],self.get(args[0])))
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r.update(eax=0xabcd0001,ecx=0xabcd0002,edx=0xabcd0003,xmm0=0x7fc00000);self.r['esp']+=8
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
