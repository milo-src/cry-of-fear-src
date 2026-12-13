"""PASS266 native-byte control fixtures. No original DLL execution."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2]
SPEC=importlib.util.spec_from_file_location('onsight_control_vm',ROOT/'analysis/server-customdecal-senders/native_vm.py')
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1010b600:0x1010b624,0x101129a0:0x10112a94}
RETURNS={0x1010b61c,0x1010b623,0x10112a2a,0x10112a93}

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
 def __init__(self,flags,result,mutation):
  super().__init__();self.obj=0x30000;self.pevs=[0x20000,0x21000,0x22000,0x23000];self.gs=[0x50000,0x51000,0x52000,0x53000];self.pools=[0x60000,0xfffffff0,0x62000,0x63000];self.result=result;self.mutation=mutation;self.firecount=0
  self.put(self.obj,0x31000);self.put(0x31008,0x1000e1f0);self.put(self.obj+4,self.pevs[0]);self.put(0x10223188,self.gs[0]);self.r['ecx']=self.obj
  for i,(pev,g,pool) in enumerate(zip(self.pevs,self.gs,self.pools)):
   self.put(g+0x98,pool);self.put(pev+0x1a4,flags if i==0 else (flags^0x8000)|(i<<20))
   for off,value in [(0x1cc,0x123),(0x1ec,0x456),(0x1f0,0x789)]:self.put(pev+off,value+i*0x10)
  self.put(0x8004,0x76543210)
 def switch(self,i):self.put(self.obj+4,self.pevs[i]);self.put(0x10223188,self.gs[i])
 def call(self,target):
  sp=self.r['esp'];cx=self.r['ecx'];pev=self.get(self.obj+4)
  if target==0x1000e1f0:
   self.events.append(('schedule',cx,self.get(sp)));self.r['esp']+=4
   if self.mutation=='schedule':self.switch(1)
  elif target==0x10115b30:
   self.events.append(('selector',cx))
   if self.mutation=='selector':self.switch(1)
  elif target==0x10101ff0:
   self.events.append(('fire',*[self.get(sp+4*i)for i in range(5)],pev,self.get(pev+0x1a4)))
   self.firecount+=1
   if self.mutation=='fire1' and self.firecount==1:self.switch(2)
   if self.mutation=='fire2' and self.firecount==2:self.switch(3)
  else:raise AssertionError(('unmodeled call',hex(target)))
  self.r.update(eax=self.result,ecx=0xcccccccc,edx=0xdddddddd);self.c=False
 def run(self,pc,stop):
  # Old shared VM's NEG omits flags. Handle actual NEG here without editing it;
  # CF=(old != 0) is essential for the following SBB EAX,EAX normalization.
  stops=stop if isinstance(stop,set)else{stop}
  allpcs=set(vm.ins)
  while pc not in stops:
   if vm.ins[pc]=='neg eax':
    old=self.r['eax'];self.r['eax']=(-old)&0xffffffff;self.flag(0,old,32);self.c=old!=0
    self.trace.append(pc);self.steps+=1;pc=vm.nextpc[pc]
   else:
    super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self

def check_return(v,before):
 assert vm.ins[v.pc]=='ret' and all(v.r[r]==x for r,x in before.items())
 assert v.get(v.r['esp'])==0xdeadbeef and v.get(0x8004)==0x76543210
 v.r['esp']+=4

def run():
 hashes=prepare();cases=steps=0;covered=set()
 flags_set=[0,0x8000,0x10000,0x18000,0x80000000,0xffffffff]
 results=[0,1,0x100,0x80000000,0xffffffff]
 for flags,result,mutation in itertools.product(flags_set,results,['none','selector']):
  v=VM(flags,result,mutation);before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1010b600,RETURNS)
  assert v.r['eax']==(2 if (result if flags&0x10000 else flags&0x8000) else 0)
  assert v.events==([('selector',v.obj)]if flags&0x10000 else [])
  check_return(v,before);cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc])
 for flags,result,mutation in itertools.product(flags_set,results,['none','schedule','selector','fire1','fire2']):
  v=VM(flags,result,mutation);before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']}
  post_index=1 if mutation in ('schedule','selector')else 0
  post_flags=flags if post_index==0 else (flags^0x8000)|(1<<20)
  edge=bool(result)!=bool(post_flags&0x8000)
  v.run(0x101129a0,RETURNS)
  expected=[('schedule',v.obj,0x3dcccccd),('selector',v.obj)]
  if edge:
   off=0x1cc if result else 0x1ec
   i=post_index;name=(v.pools[i]+v.get(v.pevs[i]+off))&0xffffffff
   expected.append(('fire',name,v.obj,v.obj,3,0,v.pevs[i],post_flags))
   i=2 if mutation=='fire1'else post_index
   name=(v.pools[i]+v.get(v.pevs[i]+0x1f0))&0xffffffff
   before_latch=(flags^0x8000)|(i<<20) if i else flags
   expected.append(('fire',name,v.obj,v.obj,1 if result else 0,0,v.pevs[i],before_latch))
   final_i=3 if mutation=='fire2'else i
   original=(flags^0x8000)|(final_i<<20) if final_i else flags
   assert v.get(v.pevs[final_i]+0x1a4)==((original|0x8000)if result else(original&0xffff7fff))
   # No latch written to any earlier pev when callbacks replace the pointer.
   for j in range(4):
    if j!=final_i:assert v.get(v.pevs[j]+0x1a4)==(flags if not j else(flags^0x8000)|(j<<20))
  else:assert v.get(v.pevs[post_index]+0x1a4)==post_flags
  assert v.events==expected
  check_return(v,before);cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc])
 assert covered==set(vm.ins),(sorted(set(vm.ins)-covered))
 return dict(result='PASS',cases=cases,native_subset_steps=steps,instructions=len(covered),body_sha256=hashes,limits='Original instructions plus explicit RET effect; shared VM NEG flags corrected locally. Scheduler, selector and FireTargets are explicit mocks. No engine timing, selector correctness, dispatch recipients, lifetime safety or real reentrant recursive execution proved.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
