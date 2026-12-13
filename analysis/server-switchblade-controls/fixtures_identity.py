"""Bounded instruction checks of factory, return-one hook and export thunk.
CreateEntity/PvAllocEntPrivateData are explicit external mocks, not real engine calls.
"""
from pathlib import Path
import hashlib,importlib.util,json,itertools
P=Path(__file__).resolve().parent;V=P.parent/'server-customdecal-senders/native_vm.py'
assert hashlib.sha256(V.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
sp=importlib.util.spec_from_file_location('switchblade_identity_vm',V);n=importlib.util.module_from_spec(sp);sp.loader.exec_module(n)
j=json.loads((P/'identity.json').read_text(encoding='utf8'))
for q in j['ranges']:
 if q['entry'] not in ['0x10079270','0x100792d0','0x10079910','0x1007a350','0x1007a4c0','0x1007a4d0']:continue
 ins={int(x['address'],16):x['instruction']for x in q['instructions']};order=sorted(ins)
 n.ins.update(ins);n.nextpc.update(zip(order,order[1:]+[int(q['end_exclusive'],16)]))
ENDS={a for a,t in n.ins.items()if t.startswith('ret')}
class VM(n.VM):
 def call(self,target):
  if target==1:self.calls.append(['CreateEntity']);self.r['eax']=self.created
  elif target==2:
   args=[self.get(self.r['esp']),self.get(self.r['esp']+4)]
   assert args==[self.edict,0x208];self.calls.append(['PvAllocEntPrivateData',*args]);self.r['eax']=self.allocated
  else:raise AssertionError(target)
def run():
 covered=set();cases=steps=0;faults=0
 for entry,present,created,edict,existing,allocated in itertools.product([0x10079270,0x1007a4c0,0x1007a4d0],[False,True],[0,0x20000],[0,0x30000],[0,0x40000],[0,0x50000]):
  v=VM();v.created=created;v.allocated=allocated;v.edict=edict
  arg=0x10000 if present else 0;pev=arg if arg else created+0x80 if created else 0
  v.put(0x8004,arg);v.put(0x8008,0xfacefeed);v.put(0x10222f9c,1);v.put(0x10223044,2)
  if pev:v.put(pev+0x20c,edict)
  if edict:v.put(edict+0x7c,existing)
  regs=dict(v.r);failed=False
  try:v.run(entry,ENDS)
  except KeyError:
   assert pev==0;failed=True;faults+=1
  if not failed:
   expected=existing if edict and existing else allocated
   assert v.r['eax']==expected
   assert v.get(0x8004)==(pev if edict and existing else allocated)
   assert v.get(0x8008)==0xfacefeed
   if edict and existing:assert not any(c[0]=='PvAllocEntPrivateData'for c in v.calls)
   else:
    assert v.get(allocated+4)==pev
    if allocated:assert v.get(allocated)==0x101bb808
    else:assert v.get(4)==pev # Records the actual unsafe write, not a safe NULL return.
   assert v.get(v.r['esp'])==0xdeadbeef and v.r['esp']==0x8000
   assert all(v.r[k]==regs[k]for k in ['ebp','esi','edi','ebx'])
   assert n.ins[v.pc]=='ret';v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4
   assert v.r['esp']==0x8004
  assert sum(c[0]=='CreateEntity'for c in v.calls)==(not present)
  cases+=1;steps+=v.steps;covered.update(v.trace)
 for eax,ecx in itertools.product([0,1,0x80000000,0xffffffff],[0,0x10000,0xffffffff]):
  v=VM();v.r.update(eax=eax,ecx=ecx);v.put(0x8004,0xcafefeed);before=dict(v.mem);flags=(v.z,v.p,v.c,v.s,v.o)
  v.run(0x1007a350,ENDS);assert v.r['eax']==1 and v.mem==before and not v.calls
  assert (v.z,v.p,v.c,v.s,v.o)==flags and v.r['ecx']==ecx
  assert n.ins[v.pc]=='ret' and v.get(v.r['esp'])==0xdeadbeef and v.r['esp']==0x8000
  v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4
  assert v.r['esp']==0x8004 and v.get(0x8004)==0xcafefeed
  cases+=1;steps+=v.steps;covered.update(v.trace)
 for entry in [0x100792d0,0x10079910]:
  for eax,ecx in itertools.product([0,1,0x80000000,0xffffffff],[0,0x10000,0xffffffff]):
   v=VM();v.r.update(eax=eax,ecx=ecx);v.put(0x101a9720,0x3f400000)
   before=dict(v.mem);regs=dict(v.r);flags=(v.z,v.p,v.c,v.s,v.o)
   v.run(entry,ENDS)
   assert v.r==regs and v.mem==before and not v.calls and (v.z,v.p,v.c,v.s,v.o)==flags
   if entry==0x10079910: assert v.st0==0.75 and v.fpu_depth==1 and v.fp_pushes==1
   else: assert v.st0 is None and v.fpu_depth==0
   assert n.ins[v.pc] in ['ret','ret 0x0'];v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4
   assert v.r['esp']==0x8004;cases+=1;steps+=v.steps;covered.update(v.trace)
 assert covered==set(n.ins)
 return dict(cases=cases,steps=steps,null_pev_fault_cases=faults,bodies=6,bytes=118,covered_instructions=len(covered),total_instructions=len(n.ins),target_executed=False,limits='Two external engine mocks; float getter tested with initially empty x87 stack; sparse-memory missing reads fault; stores to address4 recorded symbolically. No real DLL or engine execution.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
