"""Native instruction fixtures for exact lookup and detail texture cache.
No DLL execution. CRT formatting, allocator, texture loader, logger and cookie
check are explicit mocks. The known cache constructor is interpreted, not mocked.
"""
from pathlib import Path
import json,re,itertools
import native_vm as vm
P=Path(__file__).resolve().parent
def load():
 for name in ['10069ef0','1006a030','known-cache-constructor']:
  for line in (P/(name+'.asm')).read_text().splitlines():
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
 order=sorted(vm.ins);vm.nextpc.update(dict(zip(order,order[1:])))
load()
def abi(v):return {r:v.r[r] for r in ['esp','ebp','ebx','esi','edi']}
class CacheVM(vm.VM):
 def __init__(self):
  super().__init__();self.log=[];self.loaded=73;self.allocation=0x50000;self.allocate_mutation=None
  self.put(0x104e1148,0);self.put(0x104e114c,0);self.put(0x104e8150,0)
  for a,t in [(0x1014e1ec,'gfx/%s.tga'),(0x1014e1f8,'Detail texture %s not found!\n'),(0x1014e218,'Loaded detail texture %s\n')]:self.text(a,t)
 def call(self,target):
  arg=lambda n:self.get(self.r['esp']+4*n)
  if target==0x100b42c0:
   assert self.r['ecx']==self.get(0x10190600);return
  if target==0x1000c900:
   assert self.string(arg(1))=='gfx/%s.tga';self.text(arg(0),'gfx/'+self.string(arg(2))+'.tga');self.r['eax']=len(self.string(arg(0)));return
  if target==0x10069630:
   assert (arg(1),arg(2))==(1,0);self.log.append(('load',self.string(arg(0))));self.r['eax']=self.loaded;return
  if target==0x100b44cb:
   assert arg(0)==0x28;self.log.append(('alloc',arg(0)))
   if self.allocate_mutation:self.allocate_mutation(self)
   self.r['eax']=self.allocation;return
  if target==0x10069210:
   self.log.append(('construct',self.r['ecx'],self.string(arg(0)),arg(1)));self.invoke(target,0x10069242);return
  if target in (0x1007d400,0x1007d4d0):
   self.log.append(('error' if target==0x1007d400 else 'success',self.string(arg(0)),self.string(arg(1))));self.r['eax']=0xbad;return
  raise AssertionError(('unmodeled call',hex(target)))
 def table(self,entries):
  self.put(0x104e8150,len(entries))
  for i,(name,actual,meta30,meta34) in enumerate(entries):
   a=0x104e1150+56*i
   for off in range(56):self.put(a+off,0,1)
   self.text(a,name);self.text(a+16,actual);self.put(a+48,meta30);self.put(a+52,meta34)
 def nodes(self,names,kind=1,values=None):
  ptrs=[0x30000+128*i for i in range(len(names))]
  for i,(p,name) in enumerate(zip(ptrs,names)):
   self.text(p,name);self.put(p+32,(values or [101+i for i in range(len(names))])[i]);self.put(p+(36 if kind==1 else 40),ptrs[i+1] if i+1<len(ptrs) else 0)
  self.put(0x104e1148 if kind==1 else 0x104e114c,ptrs[0] if ptrs else 0);return ptrs
 def lookup(self,name):
  self.text(0x21000,name);self.put(0x8004,0x21000);before=abi(self);self.run(0x10069ef0,{0x10069f3b,0x10069f41});assert abi(self)==before;return self.r['eax']
 def detail(self,name,outputs=(0x22000,0x22004,0x22008)):
  self.text(0x21000,name)
  for a in set(outputs):self.put(a,0xabababab)
  args=[0x21000,*outputs]
  for i,x in enumerate(args):self.put(0x8004+4*i,x)
  before=abi(self);self.run(0x1006a030,{0x1006a0c3,0x1006a18b,0x1006a1ac,0x1006a1ee});assert abi(self)==before and [self.get(0x8004+4*i)for i in range(4)]==args
  return self.r['eax'],tuple(self.get(p)for p in outputs)
def run_cache_tests():
 count=steps=0
 for names,query in itertools.product([[],[''],['a'],['a','b','a'],['prefix','prefixx','PREFIX'],['\xff','\xfe']],['','a','b','A','prefix','prefixx','PREFIX','\xff','\xfe','missing']):
  v=CacheVM();ptrs=v.nodes(names,kind=2);assert v.lookup(query)==(ptrs[names.index(query)] if query in names else 0);count+=1;steps+=v.steps
 # Empty list never dereferences even NULL query.
 v=CacheVM();v.put(0x8004,0);v.run(0x10069ef0,{0x10069f3b,0x10069f41});assert v.r['eax']==0;count+=1;steps+=v.steps
 for n in [0,-1,-2147483648]:
  v=CacheVM();v.put(0x104e8150,n);assert v.detail('x')==(0,(0,0xabababab,0xabababab));assert not v.log;count+=1;steps+=v.steps
 # Mapping miss/first exact match, cached zero ID still successful, opaque metadata bits.
 entries=[('wall','grain',3,5),('brick','stone',0xffffffff,0x80000000),('wall','other',10,20)]
 for name in ['wall','brick','Wall','unknown','']:
  for cached in [[],['irrelevant'],['stone','grain','grain'],['grain']]:
   for payload in [0,91,0x80000000]:
    v=CacheVM();v.table(entries);v.nodes(cached,values=[payload]*len(cached));result,out=v.detail(name)
    if name not in ['wall','brick']:assert (result,out)==(0,(0,0xabababab,0xabababab)) and not v.log
    else:
     chosen=entries[['wall','brick'].index(name)];assert result==1 and out[1:]==chosen[2:]
     if chosen[1] in cached:assert out[0]==payload and not v.log
     else:assert out[0]==73 and v.log[0]==('load','gfx/'+chosen[1]+'.tga') and v.get(0x104e1148)==v.allocation
    count+=1;steps+=v.steps
 # Duplicate resource names: first cache node wins even when payloads differ.
 v=CacheVM();v.table([('wall','grain',7,9)]);v.nodes(['grain','grain'],values=[17,29]);assert v.detail('wall')==(1,(17,7,9)) and not v.log;count+=1;steps+=v.steps
 # Failure preserves mapping metadata; NULL allocation does not turn success into failure.
 for loaded,allocated in itertools.product([0,31,0xffffffff],[0,0x50000]):
  v=CacheVM();v.table([('wall','grain',7,9)]);v.loaded=loaded;v.allocation=allocated;r,out=v.detail('wall');assert (r,out)==(int(loaded!=0),(loaded,7,9))
  if loaded==0:assert [x[0]for x in v.log]==['load','error'] and v.get(0x104e1148)==0
  else:assert [x[0]for x in v.log]==(['load','alloc','construct','success'] if allocated else ['load','alloc','success']) and v.get(0x104e1148)==allocated
  count+=1;steps+=v.steps
 # Two logical names share texture cache ID but keep their separate mapped metadata.
 v=CacheVM();v.table([('wall','grain',7,9),('other','grain',11,13)]);assert v.detail('wall')==(1,(73,7,9));old=list(v.log);v.loaded=999;assert v.detail('other')==(1,(73,11,13));assert v.log==old;count+=1;steps+=v.steps
 # Allocator callback may change output: constructor reads current output after allocation.
 v=CacheVM();v.table([('wall','grain',7,9)]);v.allocate_mutation=lambda v:v.put(0x22000,777);assert v.detail('wall')==(1,(777,7,9));assert v.get(v.allocation+32)==777;count+=1;steps+=v.steps
 # Aliased output pointers: metadata written first, then ID; no independent-value guarantee.
 for outputs,expected in [((0x22000,)*3,(73,73,73)),((0x22000,0x22004,0x22004),(73,9,9)),((0x22000,0x22000,0x22008),(73,73,9))]:
  v=CacheVM();v.table([('wall','grain',7,9)]);assert v.detail('wall',outputs)==(1,expected);count+=1;steps+=v.steps
 return dict(result='PASS',cases=count,native_subset_steps=steps,limits='Bounded x86 interpreter; no target execution. Loader/CRT/allocator/logger/cookie mocks; known constructor actual instructions. No GL/heap/exception/runtime proof.')
if __name__=='__main__':print(json.dumps(run_cache_tests(),indent=2))
