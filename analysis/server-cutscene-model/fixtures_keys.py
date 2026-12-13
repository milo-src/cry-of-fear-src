"""PASS274 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('cutscene_keys274_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1002b7a0:0x1002bea6}
TABLES={}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0]
 sections=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 vm.ins.clear();vm.nextpc.clear();hashes={}
 for a,end in BOUNDS.items():
  hashes[f'{a:08x}']=hashlib.sha256(raw(a,end-a)).hexdigest()
  file=P/f'{a:08x}.asm';asm=file.read_text('utf8')if file.exists()else subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):vm.ins[int(fs[0][:-1],16)]=' '.join(fs[2].split())
  assert pos==end
  order=sorted(pc for pc in vm.ins if a<=pc<end);vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 for a,items in TABLES.items():assert raw(a,4*len(items))==struct.pack('<'+'I'*len(items),*items)
 return hashes


LITERALS=[0x101aa048+12*i for i in range(16)]+[0x101ac968+12*i for i in range(14)]
class VM(vm.VM):
 M,K0,KEY,VALUE=0x30000,0x40000,0x50000,0x51000
 def __init__(self,key='animation1',counter=0,allocated=0x12345678,mutation='',keydata=None):
  super().__init__();self.K=self.K0;self.allocated=allocated;self.mutation=mutation;self.match_result=1;self.base_result=0xaabbccdd
  for i in range(0x200):self.put(self.M+i,0xa5,1)
  for i in range(30):self.put(self.M+0x108+4*i,0x70000000+i)
  for i,a in enumerate(LITERALS,1):self.text(a,f'animation{i}')
  self.put(0x10223054,0x770054);self.put(self.M+0x188,counter);self.setkey(key,keydata);self.text(self.VALUE,'sequence_name');self.put(0x8008,0xabcdef98)
 def setkey(self,key,keydata=None):
  self.text(self.KEY,key if keydata is None else keydata);self.put(self.K+4,self.KEY);self.put(self.K+8,self.VALUE);self.put(self.K+12,0x98765432);self.put(0x8004,self.K)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x1000aba0:
   assert arg(0)==self.KEY;self.events.append(('equal',self.string(arg(0)),self.string(arg(1))));result=self.match_result if self.string(arg(0))==self.string(arg(1))else 0
   if self.mutation=='key_pointer':self.put(self.K+4,0x99990000)
  elif target in [0x770054,0x770154]:
   self.events.append(('allocate',target,arg(0),self.get(self.M+0x188),self.get(self.K+12)))
   if self.mutation=='allocator_counter':self.put(self.M+0x188,0xffffffff)
   if self.mutation=='allocator_slot':
    n=int(self.string(self.KEY)[9:]);self.put(self.M+0x104+4*n,0xabcdef42)
   if self.mutation=='allocator_kv':self.put(self.K+8,0);self.put(self.K+12,0x44332211)
   result=self.allocated
  elif target==0x1000dba0:
   assert self.r['ecx']==self.M and arg(0)==self.K;self.events.append(('base',self.M,self.K,self.get(self.K+12)));self.put(self.K+12,0x2468ace0);result=self.base_result;self.r['esp']+=4
  else:raise AssertionError(('unmodeled external',hex(target)))
  self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set();returns={a for a,t in vm.ins.items()if t=='ret 0x4'}
 def go(v):
  nonlocal cases,steps
  v.r['esp']=0x8000;v.r['ecx']=v.M;v.put(0x8000,0xdeadbeef);v.put(0x8004,v.K);before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};oldsteps=v.steps;oldtrace=len(v.trace);v.run(0x1002b7a0,returns)
  assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8008)==0xabcdef98
  v.return_ip=v.get(v.r['esp']);v.r['esp']+=8;assert v.return_ip==0xdeadbeef and v.r['esp']==0x8008 and v.get(v.r['esp'])==0xabcdef98
  cases+=1;steps+=v.steps-oldsteps+1;covered.update(v.trace[oldtrace:]+[v.pc]);return v
 for n,counter,allocation in itertools.product(range(1,31),[0,1,29,30,0x7fffffff,0x80000000,0xffffffff],[0,0x12345678,0xffffffff]):
  v=VM(f'animation{n}',counter,allocation);slots=[v.get(v.M+0x108+4*i)for i in range(30)];go(v);slots[n-1]=allocation
  assert [v.get(v.M+0x108+4*i)for i in range(30)]==slots
  assert v.get(v.M+0x188)==((counter+(n!=13))&0xffffffff) and v.get(v.K+12)==1 and v.r['eax']==allocation
  assert [e[0]for e in v.events]==['equal']*max(0,n-3)+['allocate'];assert v.events[-1]==('allocate',0x770054,v.VALUE,counter,0x98765432)
 for key in ['','a','an','ani','anim','anima','animat','animati','animatio','animation','animation0','animation31','animation01','animation001','animation1x','animation13x','animation30 ','Animation1','ANIMATION1','b','`','z','movewith','skill','style']:
  v=VM(key,counter=77);before=[v.get(v.M+0x108+4*i)for i in range(30)];go(v)
  assert [v.get(v.M+0x108+4*i)for i in range(30)]==before and v.get(v.M+0x188)==77 and v.get(v.K+12)==0x2468ace0 and v.r['eax']==v.base_result
  assert [e[0]for e in v.events]==['equal']*27+['base']
 # Native counter tracks key assignments except13, not unique slots or maximum suffix.
 for sequence in [[30],[13],[13,13,13],[1,1,1],[1,30],[30,1],list(range(1,31)),list(range(30,0,-1)),[30]*35]:
  v=VM();expected_count=0;expected_slots=[v.get(v.M+0x108+4*i)for i in range(30)]
  for index,n in enumerate(sequence):
   v.setkey(f'animation{n}');v.allocated=0x55550000+index;go(v);expected_slots[n-1]=v.allocated;expected_count+=n!=13
   assert v.get(v.M+0x188)==expected_count and [v.get(v.M+0x108+4*i)for i in range(30)]==expected_slots
 for n,mutation in itertools.product([1,3,4,13,30],['allocator_counter','allocator_slot','allocator_kv','key_pointer']):
  v=go(VM(f'animation{n}',counter=5,mutation=mutation));assert v.get(v.M+0x104+4*n)==v.allocated and v.get(v.K+12)==1
  assert v.get(v.M+0x188)==((0xffffffff if mutation=='allocator_counter' else 5)+(n!=13))&0xffffffff
 for n,result in itertools.product([4,13,30],[1,2,0x80000000,0xffffffff]):
  v=VM(f'animation{n}');v.match_result=result;go(v);assert v.get(v.M+0x104+4*n)==v.allocated
 for n in [1,13,30]:
  v=VM(f'animation{n}');v.K=v.M+0x17c;v.setkey(f'animation{n}');go(v);assert v.get(v.M+0x188)==(1 if n==13 else 2)
  v=VM(f'animation{n}');v.K=v.M+0x104+4*n-12;v.setkey(f'animation{n}');go(v);assert v.get(v.M+0x104+4*n)==1
 # Value pointer is passed unvalidated; a mocked allocation result remains accepted.
 v=VM('animation13');v.put(v.K+8,0);go(v);assert v.events[-1][2]==0 and v.get(v.M+0x138)==v.allocated
 v=VM('animation1',keydata='animation1\0trailing');go(v);assert v.get(v.M+0x108)==v.allocated
 gaps=sorted(set(vm.ins)-covered);assert not gaps,[hex(a)for a in gaps]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),primary_bodies=1,primary_bytes=1798,body_sha256=hashes,limits='Original instructions interpreted with explicit StringEqualsBytes, AllocString and inherited KeyValue mocks. All30 slots,13 counter omission, repeated/out-of-order/sparse keys, wrap, write order, callback mutation, ABI and aliasing exercised. No target execution, actual allocator/parser failure semantics, runtime equivalence or downstream animation playback tested.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
