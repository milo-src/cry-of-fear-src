"""PASS269 InOut control instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('inout_control_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10110e70:0x10110ece,0x1010d190:0x1010d24b,0x1010b5e0:0x1010b5f4,0x10112930:0x10112966,0x10113290:0x101132df}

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
 M,R,N,V,G,S,T,K=0x30000,0x40000,0x41000,0x42000,0x50000,0x60000,0x70000,0x71000
 def __init__(self,next=0,gate=1,deadline=0.,mut='',key='unknown',alloc=0x1234):
  super().__init__();self.mut=mut;self.gate=gate;self.alloc=alloc
  self.r['ecx']=self.M;self.put(self.M,0x31000);self.put(0x31008,0x770008)
  self.put(self.M+0x188,self.R);self.put(self.R+0xe0,next);self.put(self.N+0xe0,next)
  self.put(self.R+4,self.V);self.put(self.N+4,self.V+0x400)
  self.put(self.R+0xdc,0);self.put(self.N+0xdc,0);self.put(self.R+0xe4,0xaaaa);self.put(self.R+0xe8,0xbbbb)
  self.put(self.M+0x58,vm.bits(deadline));self.put(self.M+0x180,0x1111);self.put(self.M+0x184,0x2222)
  self.put(self.T+4,0x72000);self.put(0x8004,self.T);self.put(0x8008,0x12345678)
  self.put(0x10223188,self.G);self.put(self.G+0x98,self.S);self.put(0x10223054,0x770067)
  self.text(0x101e0058,'m_iszAltTarget');self.text(0x101dfda0,'m_iszBothTarget')
  self.put(self.K+4,0x73000);self.put(self.K+8,0x74000);self.put(self.K+0xc,0xa5)
  self.text(0x73000,key);self.text(0x74000,'value')
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)
  while pc not in stops:
   t=vm.ins[pc]
   if t.startswith('jb '):
    self.trace.append(pc);self.steps+=1;pc=int(t.split()[1],16)if self.c else vm.nextpc[pc]
   elif t.startswith('neg '):
    self.trace.append(pc);self.steps+=1;x=self.rd(t[4:]);self.wr(t[4:],-x);self.flag(0,x,32);pc=vm.nextpc[pc]
   else:super().run(pc,allpcs-{pc}|stops);pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);stage=''
  if target==0x1010ba80:
   stage='init';self.events.append((stage,self.r['ecx']));self.r['eax']=0x5555
  elif target==0x10107a70:
   stage='factory';self.events.append((stage,arg(0)));self.r['eax']=self.R
  elif target==0x10017740:
   stage='handle';self.events.append((stage,self.r['ecx'],arg(0)))
   assert arg(0)==0;self.put(self.r['ecx'],0);self.put(self.r['ecx']+4,0);self.r['esp']+=4
  elif target==0x770067:
   stage='alloc';self.events.append((stage,arg(0)));self.r['eax']=self.alloc
  elif target==0x10102480:
   stage='basekv';self.events.append((stage,self.r['ecx'],arg(0)));self.r['esp']+=4;self.r['eax']=0xabcd
  elif target==0x10109c40:
   stage='gate';self.events.append((stage,self.r['ecx'],arg(0)));self.r['esp']+=4;self.r['eax']=self.gate
  elif target==0x10108d80:
   stage='insert';self.events.append((stage,self.r['ecx'],arg(0)));self.r['esp']+=4;self.r['eax']=self.N
  elif target==0x1010f070:
   stage='prune';self.events.append((stage,self.r['ecx']));self.r['eax']=self.N
  elif target==0x770008:
   stage='schedule';self.events.append((stage,self.r['ecx'],arg(0)));self.r['esp']+=4;self.r['eax']=0xfedcba98
  else:raise AssertionError(('unmodeled',hex(target)))
  if self.mut==stage:
   self.put(self.M+0x188,self.N if stage in('handle','gate')else self.R)
   if stage=='alloc':self.put(self.K+8,0xdead);self.put(self.K+4,0xbeef)
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set()
 ends={0x10110ecd,0x1010d1eb,0x1010d239,0x1010d248,0x1010b5f3,0x10112965,0x10017ad0,0x101132dc}
 def go(v,start):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(start,ends)
  assert before=={r:v.r[r]for r in before}and v.get(0x8000)==0xdeadbeef and v.get(0x8008)==0x12345678
  if v.pc==0x10017ad0:
   assert v.r['ecx']==v.M;v.events.append(('cancel_tail',v.M));extra=0
  else:
   cleanup=4 if start in(0x1010d190,0x10113290)else 0
   assert vm.ins[v.pc]==('ret 0x4'if cleanup else'ret')
   # Execute this captured RET's bounded semantics: pop caller IP, then immediate cleanup.
   caller_words=[v.get(before['esp']+4),v.get(before['esp']+8)]
   v.return_ip=v.get(v.r['esp']);v.r['esp']+=4+cleanup
   assert v.return_ip==0xdeadbeef and v.r['esp']==before['esp']+4+cleanup
   assert [v.get(before['esp']+4),v.get(before['esp']+8)]==caller_words
   assert v.get(v.r['esp'])==(0x12345678 if cleanup else caller_words[0])
   extra=1
  cases+=1;steps+=v.steps+extra;covered.update(v.trace+([v.pc]if extra else[]));return v
 for n in [0,1,2,0x80000000,0xffffffff]:
  v=go(VM(next=n),0x1010b5e0);assert v.r['eax']==(2 if n else 0)and not v.events
 for mutation in ['', 'handle']:
  v=go(VM(mut=mutation),0x10110e70);r=v.N if mutation else v.R
  assert v.events==[('init',v.M),('factory',0),('handle',v.R+0xe4,0)]
  assert v.get(v.R+0xe4)==v.get(v.R+0xe8)==0
  assert v.get(r+0xe0)==0 and v.get(r+0xdc)==v.M and v.get(v.get(r+4))==(0x101e2254-v.S)&0xffffffff
 for key in ['m_iszAltTarget','m_iszBothTarget','m_iszAltTarge','m_iszAltTargetX','M_iszAltTarget','','x','\xff']:
  for result in [0,1,0x80000000,0xffffffff]:
   v=VM(key=key,alloc=result,mut='alloc');v.put(0x8004,v.K);go(v,0x1010d190)
   if key in ['m_iszAltTarget','m_iszBothTarget']:
    offset=0x180 if key=='m_iszAltTarget'else 0x184
    assert v.events==[('alloc',0x74000)]and v.get(v.M+offset)==result and v.get(v.K+0xc)==1 and v.r['eax']==result
   else:assert v.events==[('basekv',v.M,v.K)]and v.get(v.K+0xc)==0xa5
 for n,mutation in itertools.product([0,1,0xffffffff],['','prune']):
  v=go(VM(next=n,mut=mutation),0x10112930)
  assert v.get(v.M+0x188)==v.N
  assert v.events==[('prune',v.R)]+([('schedule',v.M,0x3dcccccd)]if n else[('cancel_tail',v.M)])
 for gate,n,deadline,mutation in itertools.product([0,1,4,0x80000000],[0,1],[-float('inf'),-1.,-0.,0.,1.,float('inf'),float('nan')],['','gate','insert']):
  v=go(VM(next=n,gate=gate,deadline=deadline,mut=mutation),0x10113290)
  if not gate:assert v.events==[('gate',v.M,0x72000)]
  else:
   assert v.get(v.M+0x188)==v.N
   expected=[('gate',v.M,0x72000),('insert',v.N if mutation=='gate'else v.R,v.T)]
   if n and not math.isnan(deadline)and deadline<=0:expected.append(('schedule',v.M,0x3dcccccd))
   assert v.events==expected
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),body_sha256=hashes,limits='Five native control bodies interpreted; InitTrigger/factory/EHANDLE/AllocString/base KV/filter/register recursion/scheduler explicitly mocked. CancelThink tail ABI checked at external entry, not executed. No DLL execution or gameplay equivalence claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

