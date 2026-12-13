"""PASS267 Touch/Use instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
SPEC=importlib.util.spec_from_file_location('cdaudio_control_vm',ROOT/'analysis/server-customdecal-senders/native_vm.py')
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x101130e0:0x10113101,0x10113b50:0x10113b58,0x10112800:0x101128a3,0x10113b40:0x10113b48}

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

 return hashes

class VM(vm.VM):
 def __init__(self,result=1,helper_result=1,mutation=False,alias=False):
  super().__init__();self.obj=0x30000;self.other=self.obj if alias else 0x40000;self.result=result;self.helper_result=helper_result;self.mutation=mutation
  self.put(self.obj,0x31000);self.put(self.obj+4,0x32000);self.put(self.other,0x41000);self.put(0x410d0,0x7000d0)
  self.r['ecx']=self.obj;self.put(0x8004,self.other);self.put(0x8008,0x76543210);self.badread=None
 def get(self,a,n=4):
  try:return super().get(a,n)
  except KeyError:self.badread=(a,n);raise
 def call(self,target):
  if target==0x7000d0:
   self.events.append(('predicate',self.r['ecx']))
   if self.mutation:self.put(0x8004,0xf00dcafe);self.put(self.obj+4,0x33000);self.put(self.other,0x42000)
   self.r['eax']=self.result
  elif target in (0x1010eb60,0x1010eaa0):
   self.events.append(('helper',target,self.r['ecx'],self.get(self.r['ecx']+4)));self.r['eax']=self.helper_result
  else:raise AssertionError(('unmodeled call',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

class TargetVM(vm.VM):
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)
  while pc not in stops:
   if vm.ins[pc].startswith('jb '):
    self.trace.append(pc);self.steps+=1;pc=int(vm.ins[pc].split()[1],16)if self.c else vm.nextpc[pc]
   elif vm.ins[pc].startswith('ucomisd '):
    args=vm.ins[pc].partition(' ')[2].split(',');x,y=[vm.doublevalue(self.rd(a))for a in args];nan=math.isnan(x)or math.isnan(y)
    self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    self.trace.append(pc);self.steps+=1;pc=vm.nextpc[pc]
   elif vm.ins[pc].startswith('sqrtsd '):
    args=vm.ins[pc].partition(' ')[2].split(',');x=vm.doublevalue(self.rd(args[1]));self.wr(args[0],vm.doublebits(math.sqrt(x)))
    self.trace.append(pc);self.steps+=1;pc=vm.nextpc[pc]
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def __init__(self,pos,radius,mutation,missing=False):
  super().__init__();self.obj=0x30000;self.pev=0x32000;self.newpev=0x33000;self.edict=0x40000;self.mutation=mutation;self.missing=missing;self.pos=pos;self.radius=radius;self.helper_result=0x80000001
  self.put(self.obj,0x31000);self.put(0x31008,0x700008);self.put(self.obj+4,self.pev);self.put(0x10223068,0x700068);self.r['ecx']=self.obj
  for i,x in enumerate(pos):self.put(self.edict+0x88+4*i,vm.bits(x))
  for pev in (self.pev,self.newpev):
   for i in range(3):self.put(pev+8+4*i,vm.bits(0.))
   self.put(pev+0x148,vm.bits(radius))
 def call(self,target):
  if target==0x700068:
   self.events.append(('index',self.get(self.r['esp'])));self.r['eax']=0 if self.missing else self.edict
   if self.mutation=='lookup':self.put(self.obj+4,self.newpev)
  elif target==0x700008:
   self.events.append(('schedule',self.r['ecx'],self.get(self.r['esp'])));self.r['esp']+=4;self.r['eax']=0x12345678
   if self.mutation=='schedule':
    self.put(self.obj+4,self.newpev)
    # Callback moves both objects to coincidence and changes radius to zero.
    for i,x in enumerate([8.,16.,32.]):self.put(self.edict+0x88+4*i,vm.bits(x));self.put(self.newpev+8+4*i,vm.bits(x))
    self.put(self.newpev+0x148,0)
  elif target==0x1010eaa0:self.events.append(('helper',self.r['ecx']));self.r['eax']=self.helper_result
  else:raise AssertionError(('unmodeled exceptional helper',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set();returns={0x101130fe,0x10113b55,0x10113b45,0x101128a2}
 def execute(v,entry,argc):
  nonlocal steps,cases
  saved={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(entry,returns)
  assert saved=={r:v.r[r]for r in saved} and vm.ins[v.pc]==(f'ret {argc*4:#x}'if argc else'ret')
  assert v.get(v.r['esp'])==0xdeadbeef
  v.r['esp']+=4+argc*4;assert v.r['esp']==saved['esp']+4+argc*4
  cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc])
 values=[0,1,0x100,0x80000000,0xffffffff]
 for result,hresult,mutation,alias in itertools.product(values,values,[False,True],[False,True]):
  v=VM(result,hresult,mutation,alias);execute(v,0x101130e0,1)
  expected=[('predicate',v.other)]
  if result:expected.append(('helper',0x1010eb60,v.obj,0x33000 if mutation else 0x32000))
  assert v.events==expected and v.r['eax']==(hresult if result else 0)
  assert v.get(0x8004)==(0xf00dcafe if mutation else v.other) and v.get(0x8008)==0x76543210
 for entry,hresult,args in itertools.product([0x10113b50,0x10113b40],values,[(0,0,0,0),(0xffffffff,0x80000000,1,0x7fc00000),(0x1111,0x2222,3,0x3f800000),(0,0,4,0xbf800000),(0x30000,0x30000,6,0xff800000)]):
  v=VM(helper_result=hresult)
  for i,x in enumerate(args):v.put(0x8004+i*4,x)
  v.put(0x8014,0xaabbccdd);execute(v,entry,4)
  assert v.events==[('helper',0x1010eb60 if entry==0x10113b50 else 0x1010eaa0,v.obj,0x32000)] and v.r['eax']==hresult
  assert [v.get(0x8004+i*4)for i in range(4)]==list(args) and v.get(0x8014)==0xaabbccdd
 # Original missing guards: attempt null other read and null-vtable slot read.
 for mode,address in [('other',0),('vptr',0xd0)]:
  v=VM()
  if mode=='other':v.put(0x8004,0)
  else:v.put(v.other,0)
  try:v.run(0x101130e0,returns);raise AssertionError('missing expected memory fault')
  except KeyError:assert v.badread==(address,4) and not v.events
  cases+=1;steps+=v.steps;covered.update(v.trace)
 positions=[(0.,0.,0.),(3.,4.,0.),(0.,0.,5.),(1.,2.,3.),(1e20,0.,0.),(float('inf'),0.,0.),(float('nan'),0.,0.)]
 radii=[-float('inf'),-1.,-0.,0.,4.999999,5.,float('inf'),float('nan')]
 for pos,radius,mutation in itertools.product(positions,radii,['none','lookup','schedule']):
  v=TargetVM(pos,radius,mutation);execute(v,0x10112800,0)
  if mutation=='schedule':hit=True
  else:
   x,y,z=[vm.f32(x)for x in pos];s=vm.f32(vm.f32(vm.f32(y*y)+vm.f32(x*x))+vm.f32(z*z));distance=vm.f32(math.sqrt(s))
   rr=vm.f32(radius);hit=not math.isnan(rr)and not math.isnan(distance)and rr>=distance
  expected=[('index',1),('schedule',v.obj,0x3f000000)]
  if hit:expected.append(('helper',v.obj));assert v.r['eax']==v.helper_result
  assert v.events==expected
 for mutation in ['none','lookup','schedule']:
  v=TargetVM((0.,0.,0.),1.,mutation,missing=True);execute(v,0x10112800,0)
  assert v.events==[('index',1)] and v.r['eax']==0
 missing=set(vm.ins)-covered
 assert missing=={0x1011287c},sorted(missing)
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered_instructions=[hex(x)for x in sorted(missing)],body_sha256=hashes,limits='212 original native bytes pinned; all four wrappers interpreted except unreachable-by-natural-squares negative-sum libm CALL1011287c (statically read). Predicates, scheduler, engine index lookup and action helpers mocked. Masked quiet-NaN numeric fixtures, not arbitrary MXCSR. RET effects explicit. No audio, helper lifetime, native DLL execution or game-equivalence claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

