"""Bounded instruction fixtures; original DLL never loaded/executed."""
from pathlib import Path
import itertools,json,re
import importlib.util
_spec=importlib.util.spec_from_file_location('booklaser_lifecycle_vm',Path(__file__).resolve().parents[1]/'server-staticdecal-lifecycle/native_vm.py')
vm=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(vm)
P=Path(__file__).resolve().parent
for name in ['10023610','10024670','10024410','10024450']:
 for line in (P/(name+'.asm')).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
order=sorted(vm.ins);vm.nextpc.update(dict(zip(order,order[1:])));vm.nextpc[order[-1]]=order[-1]+5
class VM(vm.VM):
 def __init__(self):
  super().__init__();self.created=0x20000;self.pev=self.created+0x80;self.existing=0;self.allocated=0x30000;self.hook=None
  self.put(0x10222f9c,0x700000);self.put(0x10223044,0x700004)
  self.put(self.pev+0x20c,self.created);self.put(self.created+0x7c,0)
  for i in range(0,0x1fc,4):self.put(self.allocated+i,0xa5a50000+i)
  self.events=[]
 def call(self,target):
  if target==0x700000:self.events.append(('create',));self.r['eax']=self.created
  elif target==0x700004:
   self.events.append(('alloc',self.get(self.r['esp']),self.get(self.r['esp']+4)));self.r['eax']=self.allocated
  else:raise AssertionError(('unmodeled call',hex(target)))
  if self.hook:self.hook(self,target)
 def factory(self,entry,supplied):
  self.put(0x8004,supplied);before={r:self.r[r]for r in ['esp','ebp','ebx','esi','edi']}
  self.run(entry,{0x10023663,0x1002366b,0x10023666,0x10023631})
  # 10023631 is an intermediate boundary: either valid pev or the NULL read fault.
  if self.pc==0x10023631:
   if self.r['esi']==0:
    assert vm.ins[self.pc]=='mov ecx,DWORD PTR [esi+0x20c]';return ('invalid-read',0x20c)
   self.run(self.pc,{0x10023663,0x1002366b,0x10023666})
  if self.pc==0x10023666:
   assert self.r['eax']==0 and vm.ins[self.pc]=='mov DWORD PTR [eax+0x4],esi';return ('invalid-write',4,self.r['esi'])
  assert {r:self.r[r]for r in before}==before and self.get(0x8000)==0xdeadbeef and vm.ins[self.pc]=='ret'
  return ('return',self.r['eax'])
def run_tests():
 cases=steps=0
 for entry,supplied,has_edict,private,allocate in itertools.product([0x10023610,0x10024670],[False,True],[False,True],[0,0x40000],[0,0x30000]):
  v=VM();v.put(v.pev+0x20c,v.created if has_edict else 0);v.put(v.created+0x7c,private);v.allocated=allocate
  before=dict(v.mem);result=v.factory(entry,v.pev if supplied else 0)
  reuse=has_edict and private!=0
  expected_events=([]if supplied else[('create',)])+([]if reuse else[('alloc',v.created if has_edict else 0,0x1fc)])
  assert v.events==expected_events
  if reuse:
   assert result==('return',private) and v.get(0x8004)==v.pev
   assert all(v.mem[a]==b for a,b in before.items()if a>=0x20000)
  elif allocate:
   assert result==('return',allocate) and v.get(0x8004)==allocate
   assert v.get(allocate)==0x101aa990 and v.get(allocate+4)==v.pev
   assert all(v.get(allocate+i)==0xa5a50000+i for i in range(8,0x1fc,4))
  else:assert result==('invalid-write',4,v.pev) and v.get(0x8004)==0
  cases+=1;steps+=v.steps
 for entry in [0x10023610,0x10024670]:
  v=VM();v.created=0;assert v.factory(entry,0)==('invalid-read',0x20c) and v.events==[('create',)];cases+=1;steps+=v.steps
 # Engine callback mutates caller argument: factory keeps the original pev in preserved ESI.
 v=VM();v.hook=lambda v,t:v.put(0x8004,0x55550000)
 assert v.factory(0x10023610,v.pev)==('return',v.allocated) and v.get(v.allocated+4)==v.pev and v.get(0x8004)==v.allocated
 cases+=1;steps+=v.steps
 # Save/Restore model exact parent-first boundary and full EAX forwarding.
 for entry,parent_result,derived_result,owner_name in itertools.product([0x10024410,0x10024450],[0,1,0x80000000,0xffffffff],[0,1,0x80000001,0xffffffff],[0,0x100]):
  v=Persistence();v.parent_result=parent_result;v.derived_result=derived_result;v.put(v.pev+0x1d0,owner_name)
  v.put(0x8004,v.context);v.r['ecx']=v.obj;before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};old=dict(v.mem)
  v.run(entry,{0x10024424,0x1002443e,0x10024467,0x1002449c,0x100244ac})
  assert vm.ins[v.pc]=='ret 0x4' and {r:v.r[r]for r in before}==before
  assert v.r['eax']==(derived_result if parent_result else 0)
  parent=0x1011e7a0 if entry==0x10024410 else 0x1011ede0
  assert v.events[0]==('parent',parent,v.obj,v.context)
  if parent_result:
   if entry==0x10024410:assert v.events[1]==('read',v.context,0x101aab68,v.obj,0x10212000,1)
   else:assert v.events[1]==('write',v.context,v.strbase+(owner_name or 0x200),0x101aab68,v.obj,0x10212000,1)
   assert len(v.events)==2
  else:assert len(v.events)==1
  assert all(v.mem[a]==b for a,b in old.items()if a>=0x20000)
  cases+=1;steps+=v.steps
 # Parent may mutate pev and string base. Derived wrapper must read them afterwards.
 v=Persistence();v.parent_hook=lambda v:(v.put(v.obj+4,0x21000),v.put(0x21000+0x1d0,0x567),v.put(v.globalvars+0x98,0x60000))
 v.put(0x8004,v.context);v.r['ecx']=v.obj;v.run(0x10024450,{0x1002449c})
 assert v.events[1]==('write',v.context,0x60567,0x101aab68,v.obj,0x10212000,1)
 cases+=1;steps+=v.steps
 return dict(result='PASS',cases=cases,native_subset_steps=steps,limits='Actual saved instructions; explicit CreateEntity/private allocator, base Save/Restore and generic serializer mocks. Factory faults stop before invalid access. No original DLL execution or allocator/serialization implementation equivalence. Spawn/Precache verified by bytes and textual analysis only.')

class Persistence(vm.VM):
 def __init__(self):
  super().__init__();self.obj=0x30000;self.pev=0x20000;self.context=0x40000;self.globalvars=0x50000;self.strbase=0x60000
  self.parent_result=1;self.derived_result=1;self.parent_hook=None
  self.put(self.obj+4,self.pev);self.put(self.pev,0x200);self.put(self.pev+0x1d0,0);self.put(0x10223188,self.globalvars);self.put(self.globalvars+0x98,self.strbase)
 def call(self,target):
  sp=self.r['esp'];cx=self.r['ecx']
  if target in (0x1011e7a0,0x1011ede0):
   self.events.append(('parent',target,cx,self.get(sp)));self.r['eax']=self.parent_result;self.r['esp']+=4
   if self.parent_hook:self.parent_hook(self)
  elif target==0x10117010:
   self.events.append(('read',cx,*[self.get(sp+4*i)for i in range(4)]));self.r['eax']=self.derived_result;self.r['esp']+=16
  elif target==0x1011adc0:
   self.events.append(('write',cx,*[self.get(sp+4*i)for i in range(5)]));self.r['eax']=self.derived_result;self.r['esp']+=20
  else:raise AssertionError(('unmodeled call',hex(target)))
  # Allowed volatile clobbers force wrappers to retain this/context correctly.
  self.r['ecx']=0xabcd0000;self.r['edx']=0xdcba0000

def run():return run_tests()
if __name__=='__main__':print(json.dumps(run(),indent=2))
