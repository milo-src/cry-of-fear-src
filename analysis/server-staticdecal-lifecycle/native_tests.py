"""Bounded instruction fixtures; original DLL never loaded/executed."""
from pathlib import Path
import itertools,json,re
import native_vm as vm
P=Path(__file__).resolve().parent
for name in ['1009f1f0','10092260','100aa810']:
 for line in (P/(name+'.asm')).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
order=sorted(vm.ins);vm.nextpc.update(dict(zip(order,order[1:])));vm.nextpc[order[-1]]=order[-1]+5
class VM(vm.VM):
 def __init__(self):
  super().__init__();self.created=0x20000;self.pev=self.created+0x80;self.existing=0;self.allocated=0x30000;self.hook=None
  self.put(0x10222f9c,0x700000);self.put(0x10223044,0x700004)
  self.put(self.pev+0x20c,self.created);self.put(self.created+0x7c,0)
  for i in range(0,0xdc,4):self.put(self.allocated+i,0xa5a50000+i)
  self.events=[]
 def call(self,target):
  if target==0x700000:self.events.append(('create',));self.r['eax']=self.created
  elif target==0x700004:
   self.events.append(('alloc',self.get(self.r['esp']),self.get(self.r['esp']+4)));self.r['eax']=self.allocated
  else:raise AssertionError(('unmodeled call',hex(target)))
  if self.hook:self.hook(self,target)
 def factory(self,entry,supplied):
  self.put(0x8004,supplied);before={r:self.r[r]for r in ['esp','ebp','ebx','esi','edi']}
  self.run(entry,{0x100922b3,0x100922bb,0x100922b6,0x10092281})
  # 10092281 is an intermediate boundary: either valid pev or the NULL read fault.
  if self.pc==0x10092281:
   if self.r['esi']==0:
    assert vm.ins[self.pc]=='mov ecx,DWORD PTR [esi+0x20c]';return ('invalid-read',0x20c)
   self.run(self.pc,{0x100922b3,0x100922bb,0x100922b6})
  if self.pc==0x100922b6:
   assert self.r['eax']==0 and vm.ins[self.pc]=='mov DWORD PTR [eax+0x4],esi';return ('invalid-write',4,self.r['esi'])
  assert {r:self.r[r]for r in before}==before and self.get(0x8000)==0xdeadbeef and vm.ins[self.pc]=='ret'
  return ('return',self.r['eax'])
def run_tests():
 cases=steps=0
 for entry,supplied,has_edict,private,allocate in itertools.product([0x10092260,0x100aa810],[False,True],[False,True],[0,0x40000],[0,0x30000]):
  v=VM();v.put(v.pev+0x20c,v.created if has_edict else 0);v.put(v.created+0x7c,private);v.allocated=allocate
  before=dict(v.mem);result=v.factory(entry,v.pev if supplied else 0)
  reuse=has_edict and private!=0
  expected_events=([]if supplied else[('create',)])+([]if reuse else[('alloc',v.created if has_edict else 0,0xdc)])
  assert v.events==expected_events
  if reuse:
   assert result==('return',private) and v.get(0x8004)==v.pev
   assert all(v.mem[a]==b for a,b in before.items()if a>=0x20000)
  elif allocate:
   assert result==('return',allocate) and v.get(0x8004)==allocate
   assert v.get(allocate)==0x101c2f90 and v.get(allocate+4)==v.pev
   assert all(v.get(allocate+i)==0xa5a50000+i for i in range(8,0xdc,4))
  else:assert result==('invalid-write',4,v.pev) and v.get(0x8004)==0
  cases+=1;steps+=v.steps
 for entry in [0x10092260,0x100aa810]:
  v=VM();v.created=0;assert v.factory(entry,0)==('invalid-read',0x20c) and v.events==[('create',)];cases+=1;steps+=v.steps
 # Engine callback mutates caller argument: factory keeps the original pev in preserved ESI.
 v=VM();v.hook=lambda v,t:v.put(0x8004,0x55550000)
 assert v.factory(0x10092260,v.pev)==('return',v.allocated) and v.get(v.allocated+4)==v.pev and v.get(0x8004)==v.allocated
 cases+=1;steps+=v.steps
 # Spawn changes exactly three fields and preserves preexisting effect bits.
 for solid,movetype,effects in itertools.product([0,1,4,0xffffffff],[0,8,0xffffffff],[0,1,0x80,0x81,0x7fffffff,0xffffffff]):
  v=VM();obj=0x31000;v.put(obj+4,v.pev);v.r['ecx']=obj
  for off in range(0,0x2a0,4):v.put(v.pev+off,0x12340000+off)
  v.put(v.pev+0x10c,solid);v.put(v.pev+0x108,movetype);v.put(v.pev+0x118,effects)
  before=dict(v.mem);regs={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi','ecx']}
  v.run(0x1009f1f0,{0x1009f217})
  assert not v.events and {r:v.r[r]for r in regs}==regs and vm.ins[v.pc]=='ret'
  assert v.get(v.pev+0x10c)==0 and v.get(v.pev+0x108)==0 and v.get(v.pev+0x118)==effects|0x80
  changed={v.pev+off+i for off in [0x10c,0x108,0x118]for i in range(4)}
  assert all(v.mem[a]==b for a,b in before.items()if a not in changed)
  cases+=1;steps+=v.steps
 return dict(result='PASS',cases=cases,native_subset_steps=steps,limits='Actual saved instructions, explicit CreateEntity/private allocator mocks. Fault branches stop at proved invalid access; no fault or DLL is executed. Engine allocation policy/zeroing and gameplay reachability not established.')
if __name__=='__main__':print(json.dumps(run_tests(),indent=2))
