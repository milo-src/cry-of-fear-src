"""Bounded instruction checks of factory, ItemInfo, index getter and export thunk.
CreateEntity/PvAllocEntPrivateData are explicit external mocks, not real engine calls.
"""
from pathlib import Path
import hashlib,importlib.util,json,itertools
P=Path(__file__).resolve().parent;V=P.parent/'server-customdecal-senders/native_vm.py'
assert hashlib.sha256(V.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
sp=importlib.util.spec_from_file_location('rifle_identity_vm',V);n=importlib.util.module_from_spec(sp);sp.loader.exec_module(n)
j=json.loads((P/'identity.json').read_text(encoding='utf8'))
for q in j['ranges']:
 if q['entry'] not in ['0x10065db0','0x10066260','0x100685a0','0x100685c0']:continue
 ins={int(x['address'],16):x['instruction']for x in q['instructions']};order=sorted(ins)
 n.ins.update(ins);n.nextpc.update(zip(order,order[1:]+[int(q['end_exclusive'],16)]))
ENDS={a for a,t in n.ins.items()if t.startswith('ret')}
class VM(n.VM):
 def put(self,a,v,nbytes=4):
  if hasattr(self,'write_trace') and a in self.watch:self.write_trace.append((a,v&0xffffffff))
  super().put(a,v,nbytes)
 def call(self,target):
  if target==1:self.calls.append(['CreateEntity']);self.r['eax']=self.created
  elif target==2:
   args=[self.get(self.r['esp']),self.get(self.r['esp']+4)]
   assert args==[self.edict,0x210];self.calls.append(['PvAllocEntPrivateData',*args]);self.r['eax']=self.allocated
  else:raise AssertionError(target)
def run():
 covered=set();cases=steps=0;faults=0
 for entry,present,created,edict,existing,allocated in itertools.product([0x10065db0,0x100685c0],[False,True],[0,0x20000],[0,0x30000],[0,0x40000],[0,0x50000]):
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
    if allocated:assert v.get(allocated)==0x101b7470
    else:assert v.get(4)==pev # Records the actual unsafe write, not a safe NULL return.
   assert v.get(v.r['esp'])==0xdeadbeef and v.r['esp']==0x8000
   assert all(v.r[k]==regs[k]for k in ['ebp','esi','edi','ebx'])
   assert n.ins[v.pc]=='ret';v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4
   assert v.r['esp']==0x8004
  assert sum(c[0]=='CreateEntity'for c in v.calls)==(not present)
  cases+=1;steps+=v.steps;covered.update(v.trace)
 for eax,ecx in itertools.product([0,1,0x80000000,0xffffffff],[0,0x10000,0xffffffff]):
  v=VM();v.r.update(eax=eax,ecx=ecx);v.put(0x8004,0xcafefeed);before=dict(v.mem);flags=(v.z,v.p,v.c,v.s,v.o)
  v.run(0x100685a0,ENDS);assert v.r['eax']==1 and v.mem==before and not v.calls
  assert (v.z,v.p,v.c,v.s,v.o)==flags and v.r['ecx']==ecx
  assert n.ins[v.pc]=='ret' and v.get(v.r['esp'])==0xdeadbeef and v.r['esp']==0x8000
  v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4
  assert v.r['esp']==0x8004 and v.get(0x8004)==0xcafefeed
  cases+=1;steps+=v.steps;covered.update(v.trace)
 # ItemInfo writes a descriptor AND weapon id. Verify native store order, including aliasing.
 for out,classname,stringbase in itertools.product([0x60000,0x10140,0x10160,0x10000],[0,17,0xffffffff],[0,0x100000,0xffffffff]):
  v=VM();w=0x10000;pev=0x20000;g=0x30000
  v.r['ecx']=w
  for a in range(w,w+0x210):v.put(a,0xa5,1)
  for a in range(out,out+0x2c):v.put(a,0x5a,1)
  v.put(w+4,pev);v.put(pev,classname);v.put(0x10223188,g);v.put(g+0x98,stringbase)
  v.put(0x8004,out);v.put(0x8008,0xcafefeed)
  before=dict(v.mem);expected=dict(v.mem)
  stores=[(out+0x18,(classname+stringbase)&0xffffffff),(out+8,0x101b77fc),(out+12,50),(out+16,0),(out+20,0xffffffff),(out+28,5),(out,4),(out+4,0),(out+36,0),(w+0x168,11),(out+32,11),(out+40,5)]
  for a,value in stores:
   for off in range(4):expected[(a+off)&0xffffffff]=(value>>(8*off))&255
  v.watch={a for a,_ in stores};v.write_trace=[]
  regs=dict(v.r);v.run(0x10066260,ENDS)
  assert v.write_trace==stores
  # PUSH EBP is the only stack memory write; input/output can alias W without late dereferences.
  for a in range(0x7ffc,0x8000):expected[a]=(regs['ebp']>>(8*(a-0x7ffc)))&255
  assert v.mem==expected and v.r['eax']==1 and not v.calls
  assert all(v.r[k]==regs[k]for k in ['ecx','ebp','ebx','esi','edi'])
  assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef and n.ins[v.pc]=='ret 0x4'
  v.trace.append(v.pc);v.steps+=1;v.r['esp']+=8
  assert v.r['esp']==0x8008 and v.get(0x8008)==0xcafefeed
  if out==w+0x140:assert v.get(w+0x168)==5
  elif out==w+0x160:assert v.get(out+8)==11
  else:assert v.get(w+0x168)==11
  cases+=1;steps+=v.steps;covered.update(v.trace)
 assert covered==set(n.ins)
 return dict(cases=cases,steps=steps,null_pev_fault_cases=faults,bodies=4,bytes=216,primary_bodies=3,primary_bytes=124,support_bodies=1,support_bytes=92,covered_instructions=len(covered),total_instructions=len(n.ins),target_executed=False,limits='Two explicit engine mocks for factory; sparse-memory missing reads fault; address4 stores symbolic. ItemInfo includes aliasing but not arbitrary invalid-pointer enumeration. No real DLL or engine execution.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
