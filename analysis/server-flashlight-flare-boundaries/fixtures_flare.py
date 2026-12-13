"""Full original flare sender, with explicit network API mocks; no target execution."""
from pathlib import Path
import hashlib,importlib.util,itertools,json
P=Path(__file__).resolve().parent
VMP=P.parent/'server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VMP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('flare_sender_vm',VMP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
D=json.loads((P/('audit-flare.json'if(P/'audit-flare.json').exists()else'p277_flare.json')).read_text())
body=D['bodies'][0];assert body['entry']=='0x1003e780'and body['size']==451
n.ins={int(q['address'],16):q['instruction']for q in body['instructions']}
order=sorted(n.ins);n.nextpc=dict(zip(order,order[1:]+[0x1003e943]))
EFFECTS=[0x101aaf98,0x101aafac,0x101aafc4,0x101aafdc,0x101ae008]
class VM(n.VM):
 def __init__(self,state,msg,index,mutation):
  super().__init__();self.M=0x20000;self.V=0x21000;self.msg=msg;self.index=index&n.MASK;self.mutation=mutation;self.packet=0;self.events=[];self.r['ecx']=self.M
  for a,v in [(self.M+4,self.V),(self.V+0x248,state),(self.V+0x20c,0x30000),(0x10226490,msg)]:self.put(a,v)
  for offset in [0,4,8,0x10,0x20,0x64]:self.put(0x10223000+offset,0x700000+offset)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  result=0x87654321
  if target==0x700000:
   self.packet+=1;self.events.append(('begin',*[arg(i)for i in range(4)]))
   if self.mutation=='begin':
    self.V=0x21000+self.packet*0x1000;self.put(self.M+4,self.V);self.put(self.V+0x248,0);self.put(self.V+0x20c,0x30000+self.packet);self.put(0x10226490,(self.msg+self.packet)&n.MASK)
  elif target==0x700064:self.events.append(('index',arg(0)));result=self.index
  elif target==0x700010:self.events.append(('short',arg(0)))
  elif target==0x700008:self.events.append(('byte',arg(0)))
  elif target==0x700020:self.events.append(('string',arg(0)))
  elif target in[0x700004,0x700104]:
   self.events.append(('end',target));result=0x1234abcd if target==0x700004 else 0xfedcba98
   if self.mutation=='end':
    self.V=0x21000+self.packet*0x1000;self.put(self.M+4,self.V);self.put(self.V+0x248,2);self.put(self.V+0x20c,0x30000+self.packet);self.put(0x10226490,(self.msg+self.packet)&n.MASK)
   if self.mutation=='tail'and self.packet==4:self.put(0x10223004,0x700104)
  else:raise AssertionError(hex(target))
  self.r.update(eax=result,ecx=0xaabbccdd,edx=0x11223344)
 def entry(self):
  saved={k:self.r[k]for k in ['ebx','esi','edi','ebp','esp']}
  self.run(0x1003e780,{0x1003e942,0x700004,0x700104})
  assert all(self.r[k]==v for k,v in saved.items())and self.get(self.r['esp'])==0xdeadbeef
  if self.pc==0x1003e942:
   assert n.ins[self.pc]=='ret';self.trace.append(self.pc);self.steps+=1
  else:
   assert self.trace[-1]==0x1003e93b and n.ins[self.trace[-1]]=='jmp DWORD PTR ds:0x10223004'
   self.call(self.pc)
  self.pc=self.get(self.r['esp']);self.r['esp']+=4
  assert self.pc==0xdeadbeef and self.r['esp']==saved['esp']+4
  return self
def run():
 cases=steps=0;coverage=set()
 for state,msg,index,mutation in itertools.product([0,1,2,0xffffffff,0x10001],[0,211,0xffff1234],[-1,0,32768,0x12345678],['','begin','end','tail']):
  v=VM(state,msg,index,mutation).entry();cases+=1;steps+=v.steps;coverage.update(v.trace)
  if state!=1:assert v.events==[]and v.r['eax']==0x21000;continue
  expected=[]
  for i,effect in enumerate(EFFECTS):
   shift=i if mutation in['begin','end']else 0
   edict=0x30000+(i+1 if mutation=='begin'else i if mutation=='end'else 0)
   end=0x700104 if mutation=='tail'and i==4 else 0x700004
   expected +=[('begin',2,(msg+shift)&n.MASK,0,0),('index',edict),('short',index&n.MASK),('string',effect),('byte',0),('string',0x101af0cc),('short',0),('end',end)]
  assert v.events==expected,(state,msg,index,mutation,v.events)
  assert v.r['eax']==(0xfedcba98 if mutation=='tail'else 0x1234abcd)
 assert coverage==set(n.ins),[hex(a)for a in set(n.ins)-coverage]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(coverage),total_instructions=len(n.ins),primary_bodies=1,primary_bytes=451,body_sha256=body['native_sha256'],target_executed=False,limits='Entire original sender interpreted; engine network APIs mocked. Exact DWORD state gate, five packet order, fresh ID/pev/edict reads and final tailcall ABI. No network/client effects or actual caller reachability proof.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
