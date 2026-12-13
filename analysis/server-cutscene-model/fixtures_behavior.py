"""PASS274 cutscene model bounded instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('cutscene_behavior_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1002beb0:0x1002bed5,0x1002bfb0:0x1002c029,0x1002c100:0x1002c22d}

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
 M,V,N,G,S,VT=0x30000,0x40000,0x41000,0x50000,0x60000,0x70000
 def __init__(self,result=1,sequence=0,loops=0,mutation='',duration=1.,index=1,limit=2,pending=0,name='idle'):
  super().__init__();self.result=result;self.mutation=mutation;self.duration=duration
  self.r.update(ecx=self.M,eax=0xaabbccdd)
  for i in range(0x200):self.put(self.M+i,0,1)
  self.put(self.M,self.VT);self.put(self.VT+8,0x770000);self.put(self.M+4,self.V);self.put(self.M+0xfc,loops)
  self.put(self.M+0x100,pending);self.put(self.M+0x188,limit);self.put(self.M+0x18c,index)
  self.put(self.M+0x104+4*(index&0xffffffff),0x100)
  self.put(0x10223188,self.G);self.put(self.G+0x98,self.S)
  self.put(0x10223070,0x770004);self.put(0x1022303c,0x770008);self.put(0x101a1370,0)
  for pev in [self.V,self.N]:
   self.put(pev,0x20);self.put(pev+0x10,vm.bits(10.5));self.put(pev+0x12c,sequence);self.put(pev+0x134,vm.bits(7.5));self.put(pev+0x20c,pev+0x3000)
  self.text(0x101aca20,'climb_up_loop');self.text(self.S+0x100,name);self.text(self.S+0x200,'replacement');self.text(self.S,'')
  for i,x in enumerate([0x90000,0x11111111,0x22222222,0x33333333,0x44444444]):self.put(0x8004+4*i,x)
 def change_selection(self):
  self.put(self.M+4,self.N);self.put(self.M+0x18c,2);self.put(self.M+0x188,4);self.put(self.M+0x10c,0x200)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x1002bfb0:
   oldesp=self.r['esp'];saved={r:self.r[r]for r in ['ebp','ebx','esi','edi']}
   self.invoke(target,{0x1002bff3,0x1002c026});self.trace.append(self.pc);self.steps+=1
   assert self.r['esp']==oldesp+4 and self.get(oldesp-4)==0xdeadbeef
   assert saved=={r:self.r[r]for r in saved}
   return
  if target==0x1000e9b0:
   self.events.append(('lookup',self.r['ecx'],arg(0)));self.r['esp']+=4;self.r['eax']=self.result&0xffffffff
   if self.mutation=='lookup':self.change_selection()
   if self.mutation=='lookup_name':self.put(self.r['ebp']+8,0x91000);self.put(self.M+4,self.N)
  elif target==0x1000e9e0:
   self.events.append(('reset',self.r['ecx'],self.get(self.get(self.M+4)+0x12c),self.get(self.get(self.M+4)+0x134)))
   if self.mutation=='reset':self.change_selection()
   self.r['eax']=0xface1234
  elif target==0x770000:
   self.events.append(('schedule',self.r['ecx'],arg(0),self.get(self.M+0x78),self.get(self.M+0x18c)))
   self.r['esp']+=4;self.r['eax']=0xfedcba98
   if self.mutation=='schedule':self.put(self.M+0x78,0x12345678);self.put(self.M+0x18c,0xffffffff)
  elif target==0x770004:
   self.events.append(('model',arg(0),arg(1))) # arg1 is staged label, NOT a GetModelPtr argument.
   self.r['eax']=0x88000
   if self.mutation=='model':self.change_selection()
  elif target==0x1000f3e0:
   self.events.append(('duration',arg(0),arg(1)));self.st0=self.duration;self.fpu_depth=1;self.fp_pushes+=1
   if self.mutation=='duration':self.put(self.M+0x18c,0x7fffffff)
   self.r['eax']=0xfeed1234
  elif target==0x770008:
   n=4 if arg(0)==2 else 2;self.events.append(('alert',*[arg(i)for i in range(n)]));self.r['eax']=0xface5678
   if self.mutation=='alert_sequence'and n==4:self.change_selection()
   if self.mutation=='alert_delay'and n==2:self.put(self.M+0x18c,0xffffffff)
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd
 def run(self,pc,stop):
  allpcs=set(vm.ins)
  while pc not in stop:
   super().run(pc,allpcs-{pc})
   if vm.ins[pc].startswith('fstp '):self.fpu_depth-=1;self.fp_pops+=1;assert self.fpu_depth==0
   pc=self.pc
  self.pc=pc;return self

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(v,start,cleanup=0):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};caller=v.get(0x8014)
  ends={0x1002bed2,0x1002bff3,0x1002c026,0x1002c211,0x1002c22c}
  v.run(start,ends);assert before=={r:v.r[r]for r in before}
  parts=vm.ins[v.pc].split();assert parts[0]=='ret'and(int(parts[1],0)if len(parts)>1 else 0)==cleanup
  assert v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup and v.get(0x8014)==caller
  assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  covered.update(v.trace+[v.pc]);cases+=1;steps+=v.steps+1;return v
 for activator,mutation in itertools.product([0,1,0xffffffff],['','schedule']):
  v=VM(mutation=mutation);v.put(0x8004,activator);v.put(v.M+0x78,0xabcd1234);go(v,0x1002beb0,16)
  if activator:
   assert v.events==[('schedule',v.M,0x3d4ccccd,0xabcd1234,1)]and v.get(v.M+0x78)==0x1002c100
  else:assert not v.events and v.get(v.M+0x78)==0xabcd1234
 for result,sequence,loops,mutation in itertools.product([-2,-1,0,1,7],[0,1,7],[0,1],['','lookup','reset','alert_sequence','lookup_name']):
  v=go(VM(result,sequence,loops,mutation),0x1002bfb0,4)
  assert v.events[0]==('lookup',v.M,0x90000)
  if result<0:
   assert v.events[1]==('alert',2,0x101a988c,v.S+0x20,0x91000 if mutation=='lookup_name'else 0x90000)
   dest=v.N if mutation in ['lookup','alert_sequence','lookup_name']else v.V
   assert v.get(dest+0x12c)==0 and v.get(dest+0x134)==vm.bits(7.5)
  else:
   frame=0 if sequence!=result or loops==0 else vm.bits(7.5)
   assert v.events[1]==('reset',v.M,result,frame)
   dest=v.N if mutation in ['lookup','lookup_name']else v.V
   assert v.get(dest+0x12c)==result and v.get(dest+0x134)==frame
 durations=[0.,-0.,1e-50,.25,-2.,float('inf'),float('-inf'),float('nan')]
 for pending,name,duration,inrange in itertools.product([-1,0,1,48,0x7fffffff],['idle','climb_up_loop','climb_up_Loop','','climb_up_loopX'],durations,[False,True]):
  v=VM(pending=pending,name=name,duration=duration,limit=2 if inrange else 1);go(v,0x1002c100)
  expected_z=vm.bits(vm.f32(float(pending))+10.5)if pending>0 else vm.bits(10.5)
  assert v.get(v.V+0x10)==expected_z
  assert v.get(v.M+0x100)==(48 if name=='climb_up_loop'else 0 if pending>0 else pending&0xffffffff)
  assert v.get(v.M+0x18c)==2 and v.events[:2]==[('lookup',v.M,v.S+0x100),('reset',v.M,1,0)]
  if not inrange:assert len(v.events)==2
  else:
   assert v.events[2:4]==[('model',v.V+0x3000,v.S+0x100),('duration',0x88000,v.S+0x100)]
   if vm.f32(duration)==0:assert v.events[4:]==[('alert',1,0x101aa120)]
   else:
    assert len(v.events)==5 and v.events[4][0:2]==('schedule',v.M)
    actual=vm.value(v.events[4][2]);assert math.isnan(actual)if math.isnan(duration)else actual==duration
 for index,limit in itertools.product([-33,0,1,30,31,32,33,-2147483648],[0,1,2,2147483647,-2147483648]):
  v=VM(index=index,limit=limit);actual_limit=vm.signed(v.get(v.M+0x188));go(v,0x1002c100)
  assert v.events[0]==('lookup',v.M,v.S+0x100)and v.get(v.M+0x18c)==((index+1)&0xffffffff)
  assert any(e[0]=='duration'for e in v.events)==(index<actual_limit) # index33 aliases count storage.
 for mutation in ['lookup','reset','alert_sequence','model','duration','schedule','alert_delay']:
  v=VM(result=-1 if mutation=='alert_sequence'else 1,mutation=mutation,duration=0 if mutation=='alert_delay'else 1.)
  go(v,0x1002c100)
  if mutation in ['lookup','reset','alert_sequence']:
   assert ('model',v.N+0x3000,v.S+0x200)in v.events and ('duration',0x88000,v.S+0x200)in v.events
   assert v.get(v.M+0x18c)==3
  elif mutation=='model':
   assert ('duration',0x88000,v.S+0x100)in v.events and v.get(v.M+0x18c)==3
  else:assert v.get(v.M+0x18c)==(0x80000000 if mutation=='duration'else 0)
 # Selection failure does not prevent duration; pending48 remains when no next call is planned.
 for duration in [0.,1.]:
  v=go(VM(result=-1,duration=duration,name='climb_up_loop'),0x1002c100)
  assert v.get(v.V+0x12c)==0 and v.get(v.V+0x134)==vm.bits(7.5)
  assert any(e[0]=='duration'for e in v.events)and v.get(v.M+0x100)==48
 v=VM();v.put(v.M+0x108,0);go(v,0x1002c100)
 assert v.events[0]==('lookup',v.M,v.S)and ('duration',0x88000,v.S)in v.events
 # Extreme positive index wraps its address to M100: pending256 is applied and cleared before this label load.
 v=go(VM(index=0x7fffffff),0x1002c100)
 assert v.events[0]==('lookup',v.M,v.S)and not any(e[0]=='duration'for e in v.events)
 assert v.get(v.M+0x18c)==0x80000000 and v.get(v.V+0x10)==vm.bits(266.5)
 # Same object second invocation applies the pending lift; reset caller ABI only.
 v=VM(name='climb_up_loop',limit=1);go(v,0x1002c100);v.steps=0;v.trace=[];v.events=[]
 v.r.update(esp=0x8000,ecx=v.M);v.put(v.M+0x10c,0x200);go(v,0x1002c100)
 assert v.get(v.V+0x10)==vm.bits(58.5)and v.get(v.M+0x100)==0 and v.get(v.M+0x18c)==3
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),body_sha256=hashes,limits='Three complete native bodies459B, including nested SelectAnimation. Lookup/reset/model/duration/alert/scheduler mocked explicitly. Signed/out-of-range indices use provisioned synthetic memory, not proof of safe arrays. No native execution, engine timing, callback lifetime or FP exception proof.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

