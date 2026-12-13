"""PASS280 B native-instruction fixtures; all external serializer calls mocked."""
from pathlib import Path
import hashlib,importlib.util,json,itertools
P=Path(__file__).resolve().parent;ROOT=P.parents[1]
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('persist280b_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
JP=P/('audit-b.json'if(P/'audit-b.json').exists()else'audit-b.json');J=json.loads(JP.read_text('utf8'))
for body in J['ranges']:
 ins={int(x['address'],16):x['instruction']for x in body['instructions']};order=sorted(ins);n.ins.update(ins);n.nextpc.update(zip(order,order[1:]+[int(body['end_exclusive'],16)]))
BOUNDS={int(x['entry'],16):int(x['end_exclusive'],16)for x in J['ranges']}
class VM(n.VM):
 W,V,V2,G,G2,S,C,C2=0x20000,0x21000,0x22000,0x30000,0x31000,0x40000,0x50000,0x51000
 def __init__(self):
  super().__init__();self.base_result=1;self.field_result=1;self.base_hook=None;self.fields_hook=None
  self.put(self.W+4,self.V);self.put(self.V,0x34);self.put(self.V+0x1d0,0x56);self.put(self.V2,0x78);self.put(self.V2+0x1d0,0x9a);self.put(0x10223188,self.G);self.put(self.G+0x98,self.S);self.put(self.G2+0x98,0xfffffff0)
  self.put(0x8004,self.C);self.put(0x8008,0xfedcba98)
  for off in range(0x1f8,0x208):self.put(self.W+off,(off*19)&255,1)
 def call(self,target):
  esp=self.r['esp'];arg=lambda i:self.get(esp+4*i);ecx=self.r['ecx']
  if target in[0x1011e7a0,0x1011ede0]:
   assert ecx==self.W;self.events.append(('base',target,ecx,arg(0)));result=self.base_result;pop=4
   if self.base_hook:self.base_hook(self)
  elif target in[0x10117010,0x1011adc0]:
   count=4 if target==0x10117010 else 5;self.events.append(('fields',target,ecx,*[arg(i)for i in range(count)]));result=self.field_result;pop=4*count
   if self.fields_hook:self.fields_hook(self)
  else:raise AssertionError(('unmocked',hex(target)))
  self.r['esp']+=pop;self.r['eax']=result&0xffffffff;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 covered=set();cases=steps=0;counts={hex(a):0 for a in BOUNDS}
 def go(entry,v,expect):
  nonlocal cases,steps
  v.r['ecx']=v.W;before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};ends={a for a,t in n.ins.items()if entry<=a<BOUNDS[entry]and t=='ret 0x4'}
  v.run(entry,ends);assert before=={r:v.r[r]for r in before};assert v.get(v.r['esp'])==0xdeadbeef and v.get(0x8008)==0xfedcba98;assert v.r['eax']==expect and v.fpu_depth==0
  caller=v.get(v.r['esp']);v.r['esp']+=8;assert caller==0xdeadbeef and v.r['esp']==before['esp']+8 and v.get(v.r['esp'])==0xfedcba98
  cases+=1;steps+=v.steps+1;counts[hex(entry)]+=1;covered.update(v.trace+[v.pc]);return v
 for p in J['pairs']:
  rest,save,tab,ct,label=[int(p[k],16)if k!='descriptor_count'else p[k]for k in['restore','save','descriptor_table','descriptor_count','section_literal']]
  # Every body independently executes base-failure and all full-EAX forwarding branches.
  for entry in[rest,save]:
   isrestore=entry==rest;base=0x1011e7a0 if isrestore else 0x1011ede0;callee=0x10117010 if isrestore else 0x1011adc0
   for baseres,result,offset in itertools.product([0,1,0x80000000,0xffffffff],[0,1,0x12345678,0xffffffff],[0,0x56,0xffffffff,0x80000000]):
    v=VM();v.base_result=baseres;v.field_result=result;v.put(v.V+0x1d0,offset);before=[v.get(v.W+x,1)for x in range(0x1f8,0x208)];go(entry,v,0 if not baseres else result)
    expected=[('base',base,v.W,v.C)]
    if baseres:
     args=(label,v.W,tab,ct)if isrestore else((v.S+(offset if offset else 0x34))&0xffffffff,label,v.W,tab,ct)
     expected.append(('fields',callee,v.C,*args))
    assert v.events==expected and before==[v.get(v.W+x,1)for x in range(0x1f8,0x208)]
   # Parent failure returns without touching pev/global label state; changes are not rolled back.
   v=VM();v.base_result=0
   def fail(q):
    q.put(q.W+0x1f8,0x88776655);q.put(q.W+4,0);q.put(0x10223188,0);q.put(0x8004,q.C2)
   v.base_hook=fail;go(entry,v,0);assert len(v.events)==1 and v.get(v.W+0x1f8)==0x88776655 and v.get(0x8004)==v.C2
   # Reader slot is fresh, writer cached. Object and global stringbase refresh after parent.
   for target in[0,0x9a,0x80000000]:
    v=VM();v.put(v.V2+0x1d0,target)
    def mutate(q):q.put(0x8004,q.C2);q.put(q.W+4,q.V2);q.put(0x10223188,q.G2);q.put(q.W+0x1f8,0xaabbccdd)
    v.base_hook=mutate;v.field_result=0x89abcdef;go(entry,v,0x89abcdef)
    ctx=v.C2 if isrestore else v.C;args=(label,v.W,tab,ct)if isrestore else((0xfffffff0+(target if target else 0x78))&0xffffffff,label,v.W,tab,ct)
    assert v.events==[('base',base,v.W,v.C),('fields',callee,ctx,*args)]and v.get(v.W+0x1f8)==0xaabbccdd
   # No wrapper-level NULL context guard; explicit mocks permit observing the pass-through.
   v=VM();v.put(0x8004,0);go(entry,v,1);assert v.events[0][3]==0 and v.events[1][2]==0
   # Generic failure does not roll back prior/base or generic mutations.
   v=VM();v.field_result=0
   v.base_hook=lambda q:q.put(q.W+0x1f8,0x11223344)
   v.fields_hook=lambda q:q.put(q.W+0x204,0x55667788)
   go(entry,v,0);assert v.get(v.W+0x1f8)==0x11223344 and v.get(v.W+0x204)==0x55667788
 assert covered==set(n.ins),[hex(a)for a in set(n.ins)-covered]
 return {'result':'PASS','cases':cases,'steps':steps,'bodies':10,'bytes':720,'covered_instructions':len(covered),'total_instructions':len(n.ins),'per_body_cases':counts,'target_executed':False}
if __name__=='__main__':print(json.dumps(run(),indent=2))
