"""PASS276 Faster bounded subset bounded instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('faster_subset_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={268683872: 268683954, 268683968: 268684050, 268684064: 268684069, 268684080: 268684085, 268684096: 268684113, 268684128: 268684210, 268684896: 268685126, 268685152: 268685163, 268685568: 268685667, 268685680: 268685948, 268685952: 268686004, 268686848: 268686984}
PINS={}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 vm.ins.clear();vm.nextpc.clear();hashes={}
 for a,end in BOUNDS.items():
  hashes[f'{a:08x}']=hashlib.sha256(raw(a,end-a)).hexdigest()
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==end
  order=sorted(pc for pc in vm.ins if a<=pc<end);vm.nextpc.update(dict(zip(order,order[1:]+[end])))

 PINS.clear()
 for a,n in [(0x102122a8,48),(0x1003cf48,16)]:
  for i,byte in enumerate(raw(a,n)):PINS[a+i]=byte
 return hashes

class VM(vm.VM):
 M,V,N,G,S,T=0x30000,0x40000,0x41000,0x50000,0x60000,0x70000
 def __init__(self,rng=(),result=0xfeed1234,cvar=1.,mutate=False):
  super().__init__();self.mem.update(PINS);self.r.update(ecx=self.M,eax=0xaabbccdd)
  self.rng=list(rng);self.result=result;self.cvar=cvar;self.mutate=mutate;self.rng_count=0;self.spark_count=0
  self.put(self.M+4,self.V);self.put(self.M+0x350,0);self.put(0x10223188,self.G);self.put(self.G+0x98,self.S)
  for v in [self.V,self.N]:self.put(v+0x20c,v+0x3000);self.put(v+0xb8,0);self.put(v+0xb0,0x12345678)
  self.put(0x102230b0,0x770000);self.put(0x1022302c,0x770004);self.put(self.T+0x34,0)
  for i,x in enumerate([0x91000,vm.bits(12.5),vm.bits(1.),vm.bits(2.),vm.bits(3.),self.T,0x12345678,0xabcdefab]):self.put(0x8004+4*i,x)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x1003ce60:
   oldesp=self.r['esp'];saved={r:self.r[r]for r in ['ebp','ebx','esi','edi']}
   self.invoke(target,{0x1003cf45});self.trace.append(self.pc);self.steps+=1
   assert self.r['esp']==oldesp and self.get(oldesp-4)==0xdeadbeef and saved=={r:self.r[r]for r in saved};return
  if target==0x770000:
   self.events.append(('rng',arg(0),arg(1)));assert self.rng;self.r['eax']=self.rng.pop(0)&0xffffffff;self.rng_count+=1
   if self.mutate:self.put(self.M+4,self.N)
  elif target==0x100fc9f0:self.events.append(('emit',*[arg(i)for i in range(7)]));self.r['eax']=self.result
  elif target==0x100bf880:self.events.append(('ignore',self.r['ecx']));self.r['eax']=self.result
  elif target in [0x10116990,0x10116a30]:
   self.events.append(('model'if target==0x10116990 else'sound',arg(0)));self.r['eax']=self.result
  elif target==0x770004:
   self.events.append(('cvar',arg(0)));self.st0=self.cvar;self.fpu_depth=1;self.fp_pushes+=1
   if self.mutate:self.put(self.M+4,self.N)
  elif target==0x1011a290:
   self.spark_count+=1;self.events.append(('sparks',arg(0),self.get(0x8008)))
   if self.mutate:
    self.put(self.T+0x34,7);self.put(0x8008,vm.bits(99.));self.put(0x8018,0xdead1234);self.put(0x8010,vm.bits(22.))
   self.r['eax']=self.result
  elif target==0x1008c4d0:
   self.events.append(('base_trace',self.r['ecx'],*[arg(i)for i in range(7)]));self.r['esp']+=28;self.r['eax']=self.result
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd
 def run(self,pc,stop):
  allpcs=set(vm.ins)
  while pc not in stop:
   if vm.ins[pc].startswith('jb '):
    self.trace.append(pc);self.steps+=1;self.pc=int(vm.ins[pc].split()[1],16)if self.c else vm.nextpc[pc]
   else:
    super().run(pc,allpcs-{pc})
    if vm.ins[pc].startswith('fstp '):self.fpu_depth-=1;self.fp_pops+=1;assert self.fpu_depth==0
   pc=self.pc
  self.pc=pc;return self

def run():
 hashes=prepare();cases=steps=0;covered=set()
 ends={pc for pc,ins in vm.ins.items()if ins.startswith('ret')}
 def go(v,start,cleanup=0):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};caller=v.get(0x8020)
  v.run(start,ends);assert before=={r:v.r[r]for r in before}
  parts=vm.ins[v.pc].split();assert parts[0]=='ret'and(int(parts[1],0)if len(parts)>1 else 0)==cleanup
  assert v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup and v.get(0x8020)==caller and not v.rng
  assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  covered.update(v.trace+[v.pc]);cases+=1;steps+=v.steps+1;return v
 for a in [0x1003cb20,0x1003cb30]:
  for x in [0,1,0x80000000,0xffffffff]:
   v=VM();v.put(0x8004,x);v.put(0x8008,x^0xffffffff);v.r['ecx']=0xdeadc0de;go(v,a,8);assert v.r['eax']==0 and not v.events
 for x in [0,1,7,0x100,0x80000000,0xffffffff]:
  v=VM();v.put(v.M+0x350,x);go(v,0x1003cb40);assert v.r['eax']==(x if x else 7)
  v=go(VM(result=x),0x1003cf60);assert v.r['eax']==x|0x300 and v.events==[('ignore',v.M)]
 for a,low,high,add,base,n in [(0x1003ca60,0,9,95,0x102122ac,2),(0x1003cac0,-5,5,100,0x102122a8,1),(0x1003cb60,0,9,95,0x102122b4,1)]:
  for pitch,index,mut in itertools.product([low,0,high],range(n),[False,True]):
   v=go(VM([pitch,index],mutate=mut),a);pev=v.N if mut else v.V
   assert v.events==[('rng',low&0xffffffff,high),('rng',0,n-1),('emit',pev+0x3000,2,v.get(base+4*index),vm.bits(1.),vm.bits(.8),0,(pitch+add)&0xffffffff)]
 for choice,pitch,mut in itertools.product([0,1,2,3,4,0xffffffff],[0,10],[False,True]):
  v=go(VM([choice,pitch]if choice<4 else[choice],mutate=mut),0x1003ce60)
  expected=[('rng',0,3)]
  if choice<4:expected += [('rng',0,10),('emit',(v.N if mut else v.V)+0x3000,3,[0x101ae840,0x101ae85c,0x101ae878,0x101ae894][choice],vm.bits(1.),vm.bits(.8),0,pitch+95)]
  assert v.events==expected
 for pitch,gate,mut in itertools.product([0,9],[-1,0,1,2,5],[False,True]):
  v=go(VM([pitch,gate,0]if gate<2 else[pitch,gate],mutate=mut),0x1003d100)
  expected=[('rng',0,9),('rng',0,5)]
  if gate<2:expected += [('rng',0,0),('emit',(v.N if mut else v.V)+0x3000,2,v.get(0x102122b8),vm.bits(1.),vm.bits(.8),0,pitch+95)]
  assert v.events==expected
 for value,mut in itertools.product([0.,-0.,1.99,-1.99,2147483647.,-2147483648.,float('inf'),float('nan')],[False,True]):
  v=go(VM(cvar=value,mutate=mut),0x1003d280);f=vm.f32(value);k=-2147483648 if not math.isfinite(f)or f>=2147483648 or f< -2147483648 else int(f)
  assert v.events==[('cvar',0x101aaf1c)]and v.get((v.N if mut else v.V)+0xb0)==vm.bits(float(k))
 for handle,result in itertools.product([0,1,0xffffffff],[0,0xfeed1234]):
  v=VM(result=result);v.put(v.V+0xb8,handle);go(v,0x1003d170)
  order=[5,6,7,8,9,0,3,1,2,3,4,10,11]
  sounds=[v.get(0x102122a8+4*i)for i in order]+[0x101ae840,0x101ae85c,0x101ae878,0x101ae894,0x101af060,0x101af07c,0x101af094,0x101af0b0]
  assert len(sounds)==21 and v.events==[('model',(v.S+handle)&0xffffffff if handle else 0x101af04c)]+[('sound',x)for x in sounds]
 for group,mut,result in itertools.product([0,1,2,8,9,0xffffffff],[False,True],[0,0xfeed1234]):
  count=2 if group==1 else 1 if group==8 else 0
  v=VM(rng=[x for _ in range(count)for x in [0,0]],mutate=mut,result=result);v.put(v.T+0x34,group);go(v,0x1003d600,28)
  assert len([e for e in v.events if e[0]=='sparks'])==count and len([e for e in v.events if e[0]=='emit'])==count
  damage=vm.bits(99.)if mut and count else 0 if count else vm.bits(12.5)
  assert v.events[-1]==('base_trace',v.M,0x91000,damage,vm.bits(1.),vm.bits(22.)if mut and count else vm.bits(2.),vm.bits(3.),v.T,0x12345678)
  assert v.r['eax']==result
  sparks=[e for e in v.events if e[0]=='sparks']
  if group==1:assert sparks[0]==('sparks',v.T+0x14,vm.bits(12.5))and sparks[1]==('sparks',v.T+0x14,0)
  elif group==8:assert sparks==[('sparks',v.T+0x14,0)]
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),body_sha256=hashes,limits='Twelve complete primary bodies1069B; remaining four bodies1837B statically audited only. Actual nested HeadHitSound plus explicit RNG/emit/model/cvar/sparks/base-trace mocks. No native execution, engine equivalence, FP environment, lifetime, or full attack/damage/death gameplay proof.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

