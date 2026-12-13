"""PASS271 WatcherCount instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('watcher_count_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10111240:0x1011125b,0x1010ea90:0x1010ea9f,0x1010b630:0x1010b640,0x10112dd0:0x10112f55}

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
 M,V,N,G,S,L=0x30000,0x40000,0x41000,0x50000,0x60000,0x70000
 def __init__(self,count=0,flags=0,old=0.,threshold=1,linked=False,mut=''):
  super().__init__();self.count=count;self.enumerated=0;self.mut=mut
  self.r['ecx']=self.M;self.put(self.M,0x31000);self.put(0x31008,0x770008)
  self.put(self.M+4,self.V);self.put(self.M+0x14,self.L if linked else 0)
  self.put(self.L,0x71000);self.put(0x71040,0x770040);self.put(0x10223188,self.G);self.put(self.G+0x98,self.S)
  for pev,delta in [(self.V,0),(self.N,0x100)]:
   self.put(pev+0x10c,99);self.put(pev+0x1a4,flags);self.put(pev+0x168,vm.bits(old));self.put(pev+0x188,threshold)
   for off,value in [(0x1ec,0x10),(0x1d4,0x20),(0x1d8,0x30),(0x1f0,0x40),(0x1f4,0x50)]:self.put(pev+off,value+delta)
  self.put(0x8004,0x12345678)
 def run(self,pc,stop):
  allpcs=set(vm.ins)
  while pc not in stop:
   if vm.ins[pc].startswith('jb '):
    self.trace.append(pc);self.steps+=1;pc=int(vm.ins[pc].split()[1],16)if self.c else vm.nextpc[pc]
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x770008:
   self.events.append(('schedule',self.r['ecx'],arg(0),self.get(self.get(self.M+4)+0x10c)));self.r['esp']+=4
   if self.mut=='schedule':self.put(self.M+4,self.N)
   self.r['eax']=0xabc
  elif target==0x770040:
   self.events.append(('caps',self.r['ecx']));self.r['eax']=0xffffffff
  elif target==0x10118590:
   self.events.append(('find',arg(0),arg(1)))
   expected=0 if self.enumerated==0 else 0x80000+4*(self.enumerated-1)
   assert arg(0)==expected
   self.r['eax']=0x80000+4*self.enumerated if self.enumerated<self.count else 0
   self.enumerated+=1
   if self.mut=='find':self.put(self.M+4,self.N)
  elif target==0x10101ff0:
   self.events.append(('fire',*[arg(i)for i in range(5)],self.get(self.get(self.M+4)+0x1a4),self.get(self.get(self.M+4)+0x168)))
   if self.mut=='fire':self.put(self.M+4,self.N);self.put(self.N+0x1a4,0);self.put(self.N+0x168,vm.bits(99.))
   self.r['eax']=0xdef
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set();ends={0x1011125a,0x1010ea9e,0x1010b63f,0x10112f54}
 def go(v,start=0x10112dd0):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(start,ends)
  assert before=={r:v.r[r]for r in before}and vm.ins[v.pc]=='ret'
  ip=v.get(v.r['esp']);v.r['esp']+=4;assert ip==0xdeadbeef and v.r['esp']==0x8004 and v.get(v.r['esp'])==0x12345678
  covered.update(v.trace+[v.pc]);cases+=1;steps+=v.steps+1;return v
 for linked in [False,True]:
  v=go(VM(linked=linked),0x1010ea90);assert v.r['eax']==0 and v.events==([('caps',v.L)]if linked else[])
 for flags in [0,1,0x100,0x200,0x8000,0x8200,0x80000000,0xffffffff]:
  v=go(VM(flags=flags),0x1010b630);assert v.r['eax']==(flags>>8)&2 and not v.events
 for mut in ['', 'schedule']:
  v=go(VM(flags=0x12345678,old=19.,mut=mut),0x10111240)
  assert v.events==[('schedule',v.M,0x3f000000,0)]and v.get(v.V+0x10c)==0
  assert v.get(v.V+0x1a4)==0x12345678 and v.get(v.V+0x168)==vm.bits(19.)
 for count,flags,old,threshold in itertools.product(range(5),[0,1,0x8000,0x8001,0x8200,0xffffffff],[-float('inf'),-1.,-0.,1.,1.5,2.,4.,float('inf'),float('nan')],[-0x80000000,-1,0,1,2,0x7fffffff]):
  v=go(VM(count,flags,old,threshold));finds=[e for e in v.events if e[0]=='find'];fires=[e for e in v.events if e[0]=='fire']
  assert v.events[0]==('schedule',v.M,0x3dcccccd,99)and len(finds)==count+1
  assert all(e[2]==v.S+0x10 for e in finds)
  first=not(flags&0x8000)
  key=(0x20 if count<threshold else 0x30)if first and flags&1 else None
  if not first:
   key=0x40 if count>old else 0x50 if count<old else None
  assert len(fires)==int(key is not None)
  if key is not None:
   assert fires[0][1:6]==(v.S+key,v.M,v.M,3,0)
   assert fires[0][6]==flags|0x8000 and fires[0][7]==vm.bits(old)
  assert v.get(v.V+0x1a4)==flags|0x8000 and v.get(v.V+0x168)==vm.bits(float(count))
 # Fresh pev/name after scheduling or lookup; late count store after FireTargets with no latch reassertion.
 for mutation in ['schedule','find','fire']:
  v=go(VM(2,1,-1.,1,mut=mutation));finds=[e for e in v.events if e[0]=='find'];fires=[e for e in v.events if e[0]=='fire']
  if mutation=='schedule':assert all(e[2]==v.S+0x110 for e in finds)
  elif mutation=='find':assert finds[0][2]==v.S+0x10 and all(e[2]==v.S+0x110 for e in finds[1:])
  assert fires[0][1]==v.S+(0x30 if mutation=='fire'else 0x130)
  assert v.get(v.N+0x168)==vm.bits(2.)
  if mutation=='fire':assert v.get(v.N+0x1a4)==0 and v.get(v.V+0x168)==vm.bits(-1.)
 gaps=sorted(set(vm.ins)-covered)
 # Some contradictory-path guard instructions are reachable; only threshold-event interiors remain unexercised.
 assert gaps==[0x10112e6a,0x10112e6b,0x10112e71,0x10112e76,0x10112e7d,0x10112e7f,0x10112e80,0x10112e86,0x10112e87,0x10112e88,0x10112e8d,0x10112e90,0x10112ec0,0x10112ec1,0x10112ec7,0x10112ecc,0x10112ed3,0x10112ed5,0x10112ed6,0x10112edc,0x10112edd,0x10112ede,0x10112ee3,0x10112ee6],list(map(hex,gaps))
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),gaps=[hex(x)for x in gaps],body_sha256=hashes,limits='Four complete native bodies captured/interpreted with external scheduler/find/caps/FireTargets mocks. Contradictory threshold-crossing event branches statically audited, not forced; no count-wrap billions-loop or real engine enumeration execution. No DLL/gameplay equivalence claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

