"""Bounded instruction tests, not target execution. Engine/GL/loader mocks."""
from pathlib import Path
import re,itertools,json
import native_vm as vm
P=Path(__file__).resolve().parent
for name in ['100692d0','1006a1f0']:
 for line in (P/(name+'.asm')).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
order=sorted(vm.ins);vm.nextpc.update(dict(zip(order,order[1:])))
def abi(v):return {r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']}
class VM(vm.VM):
 def __init__(self):
  super().__init__();self.ready=1;self.file=0x20000;self.file_length=18;self.maxsize=1024;self.result=0x12345678;self.events=[];self.gl_mutation=None;self.loader_mutation=None
  for cell,fn in [(0x101b2744,0x700000),(0x101b274c,0x700004),(0x101be6b8,0x700008),(0x101be738,0x70000c)]:self.put(cell,fn)
  self.put(0x104e8154,0);self.put(0x104ec558,0);self.text(0x30000,'gfx/a.tga')
  self.put(self.file+2,2,1);self.put(self.file+16,24,1);self.put(self.file+12,16,2);self.put(self.file+14,16,2)
 def call(self,target):
  a=lambda i:self.get(self.r['esp']+4*i)
  if target==0x10053c70:
   assert self.r['ecx']==0x101be5f8;self.events.append(('ready',));self.r['eax']=self.ready;return
  if target==0x700000:
   assert a(0)==0x30000 and a(1)==5 and self.get(a(2))==0;self.put(a(2),self.file_length);self.events.append(('loadfile',));self.r['eax']=self.file;return
  if target==0x700004:self.events.append(('free',a(0)));self.r['eax']=0xbad;return
  if target==0x700008:
   assert a(0)==0xd33;self.put(a(1),self.maxsize);self.events.append(('GLmax',));self.r['esp']+=8;return
  if target==0x10069630:
   self.events.append(('texture',self.string(a(0)),a(1),a(2)));assert a(2)==0
   if self.loader_mutation:self.loader_mutation(self)
   self.r['eax']=self.result;return
  if target==0x1007d400:
   assert a(0)==0x1014e318;self.events.append(('warning',));self.r['eax']=0xabc;return
  if target==0x70000c:
   args=tuple(a(i)for i in range(3));assert args in [(0xde1,0x2802,0x2900),(0xde1,0x2803,0x2900)];self.events.append(('clamp',*args))
   if self.gl_mutation:self.gl_mutation(self)
   self.r['esp']+=12;return
  raise AssertionError(('unmodeled call',hex(target)))
 def invoke_cdecl(self,entry,stops,args):
  for i,x in enumerate(args):self.put(0x8004+4*i,x)
  before=abi(self);self.run(entry,stops);assert abi(self)==before and self.get(0x8000)==0xdeadbeef
  assert [self.get(0x8004+4*i)for i in range(len(args))]==args;return self.r['eax']
 def probe(self):return self.invoke_cdecl(0x100692d0,{0x100693b3,0x100693c6,0x100693cd},[0x30000])
 def cache(self,name='gfx/a.tga',mode=1,clamp=0):
  self.text(0x30000,name);return self.invoke_cdecl(0x1006a1f0,{0x1006a277,0x1006a28a,0x1006a2b9,0x1006a30b},[0x30000,mode,clamp])
 def entries(self,n):
  self.put(0x104e8154,n)
  for i in range(n):self.text(0x104e8158+68*i,'key'+str(i));self.put(0x104e8198+68*i,500+i)
def run_tests():
 probe_cases=cache_cases=steps=0
 allowed={16,32,64,128,256,512,1024}
 for w,h,mx in itertools.product([0,8,15,16,32,64,128,256,512,1024,2048,65535],[0,16,32,128,512,1024,65535],[-1,0,15,16,64,512,1024,4096]):
  v=VM();v.put(v.file+12,w,2);v.put(v.file+14,h,2);v.maxsize=mx
  ok=w in allowed and h in allowed and w<=mx and h<=mx;assert v.probe()==int(ok)
  assert v.events==[('ready',),('loadfile',),('GLmax',)]+([]if ok else[('free',v.file)])
  probe_cases+=1;steps+=v.steps
 for ready,file,typ,depth in itertools.product([0,1],[0,0x20000],[1,2,10],[0,24,32]):
  v=VM();v.ready=ready;v.file=file
  if file:v.put(file+2,typ,1);v.put(file+16,depth,1)
  ok=ready and file and typ==2 and depth==24;assert v.probe()==int(bool(ok))
  assert len([e for e in v.events if e[0]=='free'])==int(bool(ready and file and not ok))
  if not ready:assert v.events==[('ready',)]
  probe_cases+=1;steps+=v.steps
 # File length output is written by engine but ignored; header-only valid probe succeeds without freeing.
 for length in [0,1,17,18,0xffffffff]:
  v=VM();v.file_length=length;assert v.probe()==1 and not any(e[0]=='free'for e in v.events);probe_cases+=1;steps+=v.steps
 # New cache entries use mode but key contains only the exact path; later flags do nothing on hit.
 for mode,clamp in itertools.product([0,1,2,0xffffffff],[0,1,0xffffffff]):
  v=VM();assert v.cache(mode=mode,clamp=clamp)==v.result;old=list(v.events);assert v.get(0x104e8154)==1
  assert old==[('texture','gfx/a.tga',mode,0)]+([('clamp',0xde1,0x2802,0x2900),('clamp',0xde1,0x2803,0x2900)]if clamp else[])
  v.result=555;assert v.cache(mode=77,clamp=1)==0x12345678 and v.events==old;cache_cases+=2;steps+=v.steps
 # Failure writes ID0 but does not publish/increment; next request retries.
 v=VM();v.result=0;assert v.cache()==0 and v.get(0x104e8154)==0 and v.get(0x104e8198)==0;v.result=91;assert v.cache()==91 and v.get(0x104e8154)==1;assert len(v.events)==2;cache_cases+=2;steps+=v.steps
 # First duplicate, case and full-cache hits.
 for n,query in [(2,'key0'),(2,'key1'),(256,'key255'),(256,'key0')]:
  v=VM();v.entries(n);assert v.cache(query)==500+int(query[3:]) and not v.events;cache_cases+=1;steps+=v.steps
 v=VM();v.entries(2);v.text(0x104e8158+68,'key0');assert v.cache('key0')==500;cache_cases+=1;steps+=v.steps
 v=VM();v.entries(1);v.put(0x104e8198,0);assert v.cache('key0')==0 and not v.events;cache_cases+=1;steps+=v.steps
 v=VM();v.entries(1);assert v.cache('KEY0')==v.result and v.get(0x104e8154)==2;cache_cases+=1;steps+=v.steps
 # Capacity guard is ==256 after search, not >=; warning is one-time across repeated misses.
 v=VM();v.entries(256);assert v.cache('missing')==0 and v.events==[('warning',)] and v.get(0x104ec558)==1;assert v.cache('other')==0 and v.events==[('warning',)];cache_cases+=2;steps+=v.steps
 v=VM();v.entries(257);assert v.cache('missing')==v.result and v.get(0x104e8154)==258;cache_cases+=1;steps+=v.steps
 # Abnormal negative count bypasses search and uses slot0 but increments original count.
 v=VM();v.put(0x104e8154,0xffffffff);assert v.cache()==v.result and v.get(0x104e8154)==0;cache_cases+=1;steps+=v.steps
 # ID is stored before unbounded name copy; a 64-byte path corrupts its low byte.
 for n,expected in [(63,0x12345678),(64,0x12345600),(65,0x12340058),(68,0x58585858)]:
  v=VM();assert v.cache('X'*n)==expected and v.get(0x104e8154)==1;cache_cases+=1;steps+=v.steps
 # New count is published before GL parameters; final return rereads stored ID after GL callbacks.
 v=VM()
 def mutate(v):
  assert v.get(0x104e8154)==1;v.put(0x104e8198,777)
 v.gl_mutation=mutate;assert v.cache(clamp=1)==777;cache_cases+=1;steps+=v.steps
 # Loader may change count: cached slot uses prior search index, increment reads current global.
 v=VM();v.loader_mutation=lambda v:v.put(0x104e8154,5);assert v.cache()==v.result and v.get(0x104e8154)==6;cache_cases+=1;steps+=v.steps
 return dict(result='PASS',probe_cases=probe_cases,cache_cases=cache_cases,native_subset_steps=steps,limits='Actual new body instructions; GL/engine/known loader mocks. No DLL execution, physical allocation/GL/runtime proof, or reachability assertion for corrupted state/oversized names.')
if __name__=='__main__':print(json.dumps(run_tests(),indent=2))
