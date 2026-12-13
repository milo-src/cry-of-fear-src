"""PASS273 coop door bounded instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('coop_callbacks_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1004aca0:0x1004acc1,0x1004ace0:0x1004ad0b,0x1004acd0:0x1004ace0,0x1004b0e0:0x1004b0ec,0x1004b7d0:0x1004b849}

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
 M,V,N,G,S,P,PV=0x30000,0x40000,0x41000,0x50000,0x60000,0x70000,0x71000
 def __init__(self,result=0,sequence=0,loops=0,mutation=''):
  super().__init__();self.result=result;self.mutation=mutation
  self.r.update(ecx=self.M,eax=0xaabbccdd);self.put(self.M+4,self.V);self.put(self.M+0xfc,loops);self.put(self.M+0x100,0x12345678);self.put(self.M+0x114,0)
  self.put(0x10223188,self.G);self.put(self.G+0x98,self.S)
  for pev in [self.V,self.N]:self.put(pev,0x20);self.put(pev+0x12c,sequence);self.put(pev+0x134,vm.bits(7.5));self.put(pev+0x1d8,0x30)
  self.put(self.P+4,self.PV);self.put(self.PV+0x20c,0x72000)
  for slot,target in [(0x10222f60,0x770000),(0x10222fec,0x770004),(0x1022303c,0x770008)]:self.put(slot,target)
  self.put(0x8004,0x90000);self.put(0x8008,0x12345678)
 def run(self,pc,stop):
  allpcs=set(vm.ins)
  while pc not in stop:
   if vm.ins[pc].startswith('setne '):self.trace.append(pc);self.steps+=1;self.wr(vm.ins[pc].split()[1],int(not self.z));pc=vm.nextpc[pc]
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x770000:self.events.append(('change',arg(0),arg(1)));self.r['eax']=self.result
  elif target==0x10118460:
   self.events.append(('find',arg(0),arg(1)));self.r['eax']=self.P if self.result else 0
   if self.mutation=='find':self.put(self.PV+0x20c,0);self.put(0x10222fec,0x77000c)
  elif target in [0x770004,0x77000c]:self.events.append(('command',target,arg(0),arg(1)));self.r['eax']=0xfeedface
  elif target==0x1000e9b0:
   self.events.append(('lookup',self.r['ecx'],arg(0)));self.r['esp']+=4;self.r['eax']=self.result&0xffffffff
   if self.mutation=='lookup':self.put(self.M+4,self.N);self.put(0x8004,0x91000)
  elif target==0x1000e9e0:
   self.events.append(('reset',self.r['ecx'],self.get(self.get(self.M+4)+0x12c),self.get(self.get(self.M+4)+0x134)))
   self.r['eax']=0xface1234
   if self.mutation=='reset':self.put(self.get(self.M+4)+0x12c,99)
  elif target==0x770008:
   self.events.append(('alert',*[arg(i)for i in range(4)]));self.r['eax']=0xface5678
   if self.mutation=='alert':self.put(self.M+4,self.N);self.put(self.N+0x12c,99)
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(v,start,cleanup=0):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};ends={0x1004acc0,0x1004ad0a,0x1004acdd,0x1004b0eb,0x1004b813,0x1004b846}
  v.run(start,ends);assert before=={r:v.r[r]for r in before}
  parts=vm.ins[v.pc].split();assert parts[0]=='ret'and(int(parts[1],0)if len(parts)>1 else 0)==cleanup
  assert v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup and v.get(0x8008)==0x12345678
  covered.update(v.trace+[v.pc]);cases+=1;steps+=v.steps+1;return v
 for x in [0,1,0x7f,0xff,0x100,0x80000000,0xffffffff]:
  v=VM();v.put(0x8004,x);go(v,0x1004acd0,4);assert v.get(v.M+0x100)==0x12345600|(x&255)and v.r['eax']==0xaabbcc00|(x&255)
  v=VM();v.put(v.M+0x114,x);go(v,0x1004b0e0);assert v.r['eax']==int(x!=0)and not v.events
 for handle,pool in itertools.product([0,1,0x80000000,0xffffffff],[0,0x60000,0xfffffff0]):
  v=VM(result=0xdead1234);v.put(v.V+0x1d8,handle);v.put(v.G+0x98,pool);go(v,0x1004aca0)
  assert v.events==[('change',(handle+pool)&0xffffffff,0)]and v.r['eax']==0xdead1234
 for found,mutation in itertools.product([False,True],['','find']):
  v=go(VM(result=int(found),mutation=mutation),0x1004ace0);assert v.events[0]==('find',0,0x101a2130)
  assert v.events[1:]==([('command',0x77000c if mutation else 0x770004,0 if mutation else 0x72000,0x101b0cb8)]if found else[])
  assert v.r['eax']==(0xfeedface if found else 0)
 for result,sequence,loops,mutation in itertools.product([-2,-1,0,1,7],[0,1,7],[0,1],['','lookup','alert','reset']):
  v=go(VM(result,sequence,loops,mutation),0x1004b7d0,4);assert v.events[0]==('lookup',v.M,0x90000)
  dest=v.N if mutation=='lookup'or(mutation=='alert'and result<0)else v.V
  if result<0:
   assert v.events[1]==('alert',2,0x101a988c,v.S+0x20,0x91000 if mutation=='lookup'else 0x90000)
   assert v.get(dest+0x12c)==0 and v.get(dest+0x134)==vm.bits(7.5)
  else:
   frame=0 if sequence!=result or loops==0 else vm.bits(7.5)
   assert v.events[1]==('reset',v.M,result,frame)
   assert v.get(dest+0x12c)==(99 if mutation=='reset'else result)and v.get(dest+0x134)==frame
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),body_sha256=hashes,limits='Five complete small native bodies225B interpreted with engine/find/sequence/alert mocks. Four larger behavior bodies1797B remain static audit only. No target execution, engine equivalence or lifetime proof.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

