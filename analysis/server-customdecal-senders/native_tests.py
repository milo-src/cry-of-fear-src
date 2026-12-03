"""Interpret saved x86 bodies with explicit engine/TraceLine mocks; never execute DLL."""
from pathlib import Path
import itertools,json,re
import native_vm as vm
P=Path(__file__).resolve().parent
for name in ['10098980','1009bc60','10117fe0']:
 for line in (P/(name+'.asm')).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
order=sorted(vm.ins);vm.nextpc.update(dict(zip(order,order[1:])))
stops={0x10098980:{0x10098af0,0x10098af9},0x1009bc60:{0x1009bc8f,0x1009bca0,0x1009bd63,0x1009be17},0x10117fe0:{0x101180aa,0x700004}}
class VM(vm.VM):
 def __init__(self):
  super().__init__();self.trace_results=[];self.index=0;self.events=[];self.hook=None
  self.obj=0x20000;self.pev=0x21000;self.player=0x22000;self.pv=0x23000;self.tr=0x24000
  self.r['ecx']=self.obj;self.put(self.obj+4,self.pev);self.put(self.player+4,self.pv)
  self.put(self.pev+0x20c,0x888);self.put(self.pv+0x20c,0x999);self.put(self.pev+0x110,0)
  self.put(0x10223188,0x25000);self.put(0x25098,0x30000);self.put(self.pev+0x1d4,0x100)
  self.text(0x30100,'decals/test');self.text(0x30200,'decals/changed');self.put(0x10226558,77)
  self.put(0x101a1390,vm.bits(1.));self.origin=[vm.bits(x)for x in [10.25,-20.5,30.75]]
  for i,x in enumerate(self.origin):self.put(self.pev+8+4*i,x)
  for off in [0,4,8,12,16,20,24,28,32,36,40,44,48,52]:self.put(self.tr+off,0)
  self.put_trace(self.tr,(vm.bits(.5),0,0,0))
  for off in [0,4,8,0x1c,0x20,0x3c,0x64]:self.put(0x10223000+off,0x700000+off)
 def put_trace(self,p,item):
  fraction,hit,solid,startsolid=item
  for off,x in [(0,solid),(4,startsolid),(16,fraction),(48,hit)]:self.put(p+off,x)
  for i,off in enumerate([20,24,28,36,40,44]):self.put(p+off,vm.bits([1.25,-2.5,3.75,.3,-.6,.9][i]))
 def call(self,target):
  a=lambda i:self.get(self.r['esp']+4*i)
  if target==0x10098980:
   self.events.append(('direction',a(0),a(1)));self.invoke(target,stops[target]);return
  if target==0x1011a800:
   start=[self.get(a(0)+4*i)for i in range(3)];end=[self.get(a(1)+4*i)for i in range(3)]
   self.events.append(('trace',start,end,a(2),a(3)))
   assert self.trace_results,'Unexpected extra trace'
   self.put_trace(a(4),self.trace_results.pop(0));self.r['eax']=0xabc
  elif target==0x700064:self.events.append(('index',a(0)));self.r['eax']=self.index
  elif target==0x700000:self.events.append(('begin',*(a(i)for i in range(4))))
  elif target==0x70001c:self.events.append(('coord',a(0)))
  elif target==0x700008:self.events.append(('byte',a(0)))
  elif target==0x700020:self.events.append(('string',self.string(a(0))))
  elif target==0x700004:self.events.append(('end',))
  elif target==0x70003c:self.events.append(('alert',a(0),a(1)))
  else:raise AssertionError(('unmodeled',hex(target)))
  if self.hook:self.hook(self,target)
 def invoke_entry(self,entry,args):
  before={r:self.r[r]for r in ['esp','ebp','ebx','esi','edi']}
  for i,x in enumerate(args):self.put(0x8004+4*i,x)
  self.run(entry,stops[entry])
  assert {r:self.r[r]for r in before}==before
  assert self.get(0x8000)==0xdeadbeef
  if self.pc==0x700004:self.events.append(('end',)) # observed tail jump; callee mocked
  else:
   cleanup=8 if entry==0x10098980 else 4 if entry==0x1009bc60 else 0
   assert vm.ins[self.pc]==('ret' if cleanup==0 else f'ret 0x{cleanup:x}')
  return self.r['eax']
def sent(v):return [e for e in v.events if e[0]in ['begin','coord','byte','string','end']]
def expected(dest,flags=1,name='decals/test'):
 return [('begin',dest,77,0,0x999 if dest==1 else 0)]+[('coord',vm.bits(x))for x in [1.25,-2.5,3.75,.3,-.6,.9]]+[('byte',flags),('string',name),('end',)]
def run_tests():
 cases=steps=0
 # Ordered equality only rejects 1; QNaN continues under ordinary masked exceptions.
 fractions=[vm.bits(x)for x in [0.,1.,.5,-1.,2.,float('inf'),float('-inf')]]+[0x7fc12345]
 for entry,fraction,hit,index,solid,startsolid in itertools.product(stops,fractions,[0,0x555],[0,9],[0,1],[0,1]):
  v=VM();v.index=index;item=(fraction,hit,solid,startsolid)
  accepted=fraction!=vm.bits(1.) and (hit==0 or index==0)
  if entry==0x10117fe0:v.put_trace(v.tr,item);args=[v.tr,0x30100,0x1234]
  elif entry==0x10098980:v.trace_results=[item];args=[0,v.player]
  else:v.trace_results=[item]*6;args=[v.player]
  result=v.invoke_entry(entry,args)
  assert sent(v)==(expected(0,0x1234)if entry==0x10117fe0 else expected(1))if accepted else sent(v)==[]
  if entry==0x10098980:assert result==int(accepted)
  n=sum(e[0]=='trace'for e in v.events)
  assert n==(0 if entry==0x10117fe0 else 1 if entry==0x10098980 or accepted else 6)
  assert sum(e[0]=='index'for e in v.events)==(n or 1)*int(fraction!=vm.bits(1.)and hit!=0)
  cases+=1;steps+=v.steps
 # Each explicit direction and each automatic first-success position; no trace after hit.
 miss=(vm.bits(1.),0,0,0);hit=(vm.bits(.5),0,0,0)
 for d in range(6):
  for explicit in [False,True]:
   v=VM();v.put(v.pev+0x110,d+1 if explicit else 0);v.trace_results=[hit]if explicit else[miss]*d+[hit]
   v.invoke_entry(0x1009bc60,[v.player]);assert sent(v)==expected(1)
   traces=[e for e in v.events if e[0]=='trace'];assert len(traces)==(1 if explicit else d+1)
   for e,i in zip(traces,[d]if explicit else range(d+1)):
    out=list(v.origin);out[i//2]=vm.bits(vm.value(out[i//2])+(10 if i&1 else -10))
    assert e==('trace',v.origin,out,1,0x888)
   cases+=1;steps+=v.steps
 for d in [7,8,0x7fffffff]:
  v=VM();v.put(v.pev+0x110,d);v.invoke_entry(0x1009bc60,[v.player]);assert v.events==[('alert',1,0x101c30ac)];cases+=1;steps+=v.steps
 # Negative direction reaches helper; bounded interception before unsafe indexed store.
 for d in [0xffffffff,0xfffffffe,0x80000000]:
  v=VM();v.put(v.pev+0x110,d);v.put(0x8004,v.player);v.run(0x1009bc60,{0x1009bc97})
  assert v.r['ecx']==v.obj and v.get(v.r['esp'])==(d-1)&vm.MASK and v.get(v.r['esp']+4)==v.player
  cases+=1;steps+=v.steps
 # Direct signed -1 has quotient zero and odd parity: safe +X, unlike unsigned division.
 v=VM();v.trace_results=[hit];assert v.invoke_entry(0x10098980,[0xffffffff,v.player])==1
 out=list(v.origin);out[0]=vm.bits(vm.value(out[0])+10);assert v.events[0]==('trace',v.origin,out,1,0x888);assert sent(v)==expected(1);cases+=1;steps+=v.steps
 # Writers reread fields after callbacks; they do not snapshot payload/name on entry.
 v=VM()
 def hook(v,t):
  if t==0x700000:v.put(v.tr+20,vm.bits(99.))
  if t==0x700008:v.put(0x8008,0x30200)
 v.hook=hook;v.invoke_entry(0x10117fe0,[v.tr,0x30100,0xff]);want=expected(0,0xff,'decals/changed');want[1]=('coord',vm.bits(99.));assert sent(v)==want;cases+=1;steps+=v.steps
 for entry in [0x10098980,0x1009bc60]:
  v=VM();v.trace_results=[hit]
  v.hook=lambda v,t:v.put(v.pev+0x1d4,0x200)if t==0x700008 else None
  v.invoke_entry(entry,[0,v.player]if entry==0x10098980 else[v.player]);assert sent(v)==expected(1,name='decals/changed');cases+=1;steps+=v.steps
 return dict(result='PASS',cases=cases,native_subset_steps=steps,limits='Actual saved body instructions, mocked engine/known trace wrapper; no DLL/game execution, real collision, delivery or malformed-direction reachability proof. QNaN modeled with masked exceptions.')
if __name__=='__main__':print(json.dumps(run_tests(),indent=2))
