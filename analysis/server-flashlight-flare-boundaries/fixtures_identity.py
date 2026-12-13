"""Four original decoded small bodies, 27 bytes. No external calls or DLL execution."""
from pathlib import Path
import hashlib,importlib.util,json,itertools
P=Path(__file__).resolve().parent
V=P.parent/'server-customdecal-senders/native_vm.py'
assert hashlib.sha256(V.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('small_identity_vm277',V);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
j=json.loads((P/('audit-identity.json' if (P/'audit-identity.json').exists() else 'p277_identity.json')).read_text(encoding='utf-8'))
ENTRIES={0x1003f5f0,0x1003fc60,0x1003fd20,0x100402a0}
for b in j['primary']:
 if int(b['entry'],16) not in ENTRIES:continue
 ins={int(i['address'],16):i['instruction']for i in b['instructions']};order=sorted(ins);n.ins.update(ins);n.nextpc.update(zip(order,order[1:]+[int(b['end_exclusive'],16)]))
ENDS={pc for pc,t in n.ins.items()if t.startswith('ret')}
def run():
 cases=steps=0;covered=set()
 def check(entry,eax,ecx,argument=0,caps=None):
  nonlocal cases,steps
  v=n.VM();v.r.update(eax=eax,ecx=ecx)
  if caps is not None:v.put(ecx+0xdc,caps)
  v.put(0x8004,argument);before=dict(v.mem);regs=dict(v.r);flags=(v.z,v.p,v.c,v.s,v.o)
  v.run(entry,ENDS)
  expected=(caps|2) if entry==0x1003fc60 else eax if entry==0x1003fd20 else 1
  assert v.r['eax']==expected and v.mem==before and not v.calls
  assert all(v.r[k]==val for k,val in regs.items()if k!='eax')
  if entry!=0x1003fc60:assert (v.z,v.p,v.c,v.s,v.o)==flags
  op=n.ins[v.pc];cleanup=4 if entry==0x1003f5f0 else 0
  assert op==('ret 0x4' if cleanup else 'ret 0x0' if entry==0x1003fd20 else 'ret')
  assert v.get(v.r['esp'])==0xdeadbeef;v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup
  cases+=1;steps+=v.steps;covered.update(v.trace)
 for entry,eax,ecx,arg in itertools.product([0x1003f5f0,0x1003fd20,0x100402a0],[0,1,0x80000000,0xffffffff],[0,0x20000,0xffffffff],[0,0xdeadbeef]):check(entry,eax,ecx,arg)
 for caps in [0,1,2,3,0xffffffff,0x80000000]+[1<<i for i in range(32)]+[(0xffffffff^(1<<i)) for i in range(32)]:check(0x1003fc60,0xaabbccdd,0x20000,caps=caps)
 assert covered==set(n.ins)
 return dict(cases=cases,steps=steps,bodies=4,bytes=27,covered_instructions=len(covered),total_instructions=len(n.ins),target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
