"""PASS275 door-prop view bounded instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('doorview_behavior_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1002f080:0x1002f0b0,0x1002f0b0:0x1002f0b3,0x1002f0c0:0x1002f0cc,0x1002f0d0:0x1002f16c}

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
 M,VT,A,AVT=0x30000,0x31000,0x32000,0x33000
 VS=[0x40000,0x41000,0x42000,0x43000]
 def __init__(self,result=1,helper_result=0xfeed1234,mutation=0,change_arg=False):
  super().__init__();self.result=result;self.helper_result=helper_result;self.mutation=mutation;self.change_arg=change_arg
  self.r.update(ecx=self.M,eax=0xaabbccdd)
  self.put(self.M,self.VT);self.put(self.VT+0x30,0x1002f0c0);self.put(self.M+4,self.VS[0])
  self.put(self.A,self.AVT);self.put(self.AVT+0xd0,0x770000);self.put(0x10222f50,0x770004)
  for v in self.VS:self.put(v+0x20c,v+0x3000);self.put(v+0x108,99);self.put(v+0x10c,99)
  for f in [0x31c,0x224,0x80]:self.put(self.M+f,0x12345678)
  for i,x in enumerate([self.A,0x11111111,0x22222222,0x33333333,0x44444444]):self.put(0x8004+4*i,x)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x1002f0c0:
   self.events.append(('precache_dispatch',self.r['ecx']))
   oldesp=self.r['esp'];saved={r:self.r[r]for r in ['ebp','ebx','esi','edi']}
   self.invoke(target,{0x1002f0cb});self.trace.append(self.pc);self.steps+=1
   assert self.r['esp']==oldesp and self.get(oldesp-4)==0xdeadbeef and saved=={r:self.r[r]for r in saved}
   return
  if target==0x770000:
   self.events.append(('isplayer',self.r['ecx']));self.r['eax']=self.result
   if self.change_arg:self.put(0x8004,0)
  elif target==0x10119810:
   self.events.append(('profont',*[arg(i)for i in range(4)]));self.r['eax']=self.helper_result
  elif target==0x10116990:
   self.events.append(('precache',arg(0)));self.r['eax']=self.helper_result
   if self.mutation&1:self.put(self.M+4,self.VS[1])
  elif target==0x770004:
   self.events.append(('model',arg(0),arg(1)));self.r['eax']=self.helper_result
   if self.mutation&2:self.put(self.M+4,self.VS[2])
  elif target==0x1011a030:
   mins,maxs=arg(1),arg(2)
   self.events.append(('bounds',arg(0),tuple(self.get(mins+4*i)for i in range(3)),tuple(self.get(maxs+4*i)for i in range(3)),arg(3),arg(4)))
   self.r['eax']=self.helper_result
   if self.mutation&4:self.put(self.M+4,self.VS[3])
   for f in [0x31c,0x224,0x80]:self.put(self.M+f,0x87654321)
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(v,start,cleanup=0):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};caller=v.get(0x8014)
  v.run(start,{0x1002f0ad,0x1002f0b2,0x1002f0cb,0x1002f16b});assert before=={r:v.r[r]for r in before}
  parts=vm.ins[v.pc].split();assert parts[0]=='ret'and(int(parts[1],0)if len(parts)>1 else 0)==cleanup
  assert v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup and v.get(0x8014)==caller
  covered.update(v.trace+[v.pc]);cases+=1;steps+=v.steps+1;return v
 for activator,result,helper_result,change_arg in itertools.product([0,VM.A],[0,1,0x100,0x80000000,0xffffffff],[0,0xfeed1234],[False,True]):
  v=VM(result,helper_result,change_arg=change_arg);v.put(0x8004,activator);v.r['ecx']=0xdeadc0de
  original={f:v.get(v.M+f)for f in [4,0x80,0x224,0x31c]};go(v,0x1002f080,16)
  expected=[]if not activator else [('isplayer',v.A)]
  if activator and result:expected.append(('profont',v.A,0x101ad6f0,2,0))
  assert v.events==expected and original=={f:v.get(v.M+f)for f in original}
  assert v.r['eax']==(0xaabbccdd if not activator else helper_result if result else 0)
 for initial in [0,1,0x80000000,0xffffffff]:
  v=VM();v.r.update(eax=initial,ecx=0xdeadc0de);go(v,0x1002f0b0)
  assert v.r['eax']==0 and not v.events
 for helper_result in [0,1,0x100,0x80000000,0xffffffff]:
  v=VM(helper_result=helper_result);v.r['ecx']=0xdeadc0de;go(v,0x1002f0c0)
  assert v.events==[('precache',0x101a9af4)]and v.r['eax']==helper_result and v.r['ecx']==0x101a9af4
 for mutation,helper_result in itertools.product(range(8),[0,1,0x80000000,0xffffffff]):
  v=go(VM(helper_result=helper_result,mutation=mutation),0x1002f0d0)
  modelv=v.VS[1]if mutation&1 else v.VS[0]
  boundv=v.VS[2]if mutation&2 else modelv
  finalv=v.VS[3]if mutation&4 else boundv
  assert v.events==[('precache_dispatch',v.M),('precache',0x101a9af4),('model',modelv+0x3000,0x101a9af4),('bounds',boundv,tuple(map(vm.bits,[-16.,-16.,-36.])),tuple(map(vm.bits,[16.,16.,36.])),modelv+0x3000,0x101a9af4)]
  assert v.get(v.M+4)==finalv and v.get(v.M+0x31c)==0xffffffff and v.get(v.M+0x224)==0 and v.get(v.M+0x80)==0x1002f080
  for pev in v.VS:assert (v.get(pev+0x108),v.get(pev+0x10c))==((8,0)if pev==finalv else(99,99))
  assert v.r['eax']==finalv
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),body_sha256=hashes,limits='Four complete native bodies219B, nested actual Precache; external virtuald0/ProFont/precache-model/SetModel/SetBounds mocks. Tests verify ABI, full EAX, callback ordering/fresh pev and combined stack cleanup. No engine implementation, resources, camera/display or lifetime proof; no native execution.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

