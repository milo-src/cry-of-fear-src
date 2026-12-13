"""Bounded CStranger decoded instruction fixtures. Stdout only; never execute DLL."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py';H=lambda q:hashlib.sha256(q).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('stranger_a_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
OWN={0x10075f30,0x10075f90,0x10075fe0,0x10076000,0x100760d0,0x100766e0}

def prepare():
 data=json.loads((P/'native.json').read_text('utf8'));support=json.loads((P/'a_support.json').read_text('utf8'));b=Path(data['binary']).read_bytes();assert H(b)==data['binary_sha256']==support['binary_sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=int.from_bytes(b[60:64],'little');o=nt+24;ss=o+int.from_bytes(b[nt+20:nt+22],'little');base=int.from_bytes(b[o+28:o+32],'little');sec=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[nt+6:nt+8],'little'))]
 def raw(a,n):
  for _,_,v,s,p in sec:
   k=a-base-v
   if 0<=k and k+n<=s:return b[p+k:p+k+n]
  raise AssertionError((a,n))
 cat=(P/'a_prior_reviews.txt').read_text('utf8')
 for r in support['raw']:
  q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex']and H(q)==r['sha256']
 for r in support['dependencies']:assert H((ROOT/r['source']).read_bytes())==r['source_sha256']and r.get('review','')in cat
 vm.ins.clear();vm.nextpc.clear();ends={}
 for r in data['ranges']:
  a,z=int(r['entry'],16),int(r['end_exclusive'],16)
  if a not in OWN:continue
  q=raw(a,z-a);assert q.hex()==r['native_hex']and H(q)==r['native_sha256'];src=(ROOT/r['source']).read_bytes();assert H(src)==r['source_sha256'];m=re.search(rb'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',src);assert int(m[1],16)==a and int(m[2],16)+1==z
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',data['binary']],text=True);pc=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==z and[dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[z])));ends[a]={x for x in order if vm.ins[x].startswith('ret')}
 assert set(ends)==OWN
 return support,ends

class NullWrite(Exception):pass
class CPU(vm.VM):
 M,V,V2,G,G2,ED,NEW=0x20000,0x21000,0x22000,0x23000,0x24000,0x25000,0x26000
 def wr(self,x,v):
  if ('['in x or'ds:'in x)and self.address(x)<4096:raise NullWrite(self.address(x))
  super().wr(x,v)
 def __init__(self,data):
  super().__init__();self.hooks={};self.seen={};self.rng=[];self.mask=0x40;self.result=0xabcdef98;self.created=self.ED;self.allocated=self.NEW
  for a,n in[(self.M,0x36c),(self.V,0x300),(self.V2,0x300),(self.G,0x100),(self.G2,0x100),(self.ED,0x400),(self.NEW,0x36c)]:
   for i in range(n):self.put(a+i,0xa5 if a==self.NEW else 0,1)
  for r in data['raw']:
   for i,b in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,b,1)
  self.r['ecx']=self.M;self.put(self.M+4,self.V);self.put(self.ED+0x80+0x20c,self.ED);self.put(self.ED+0x7c,0)
  for v in[self.V,self.V2]:self.put(v+0x20c,v+0x800)
  for a in[0x10222f9c,0x10223044,0x102230b0]:self.put(a,a-0x10000000)
  self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(100))
 def objectbytes(self):return bytes(self.mem[self.M+i]for i in range(0x36c))
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);res=self.result
  if t==0x222f9c:name='create';ev=(name,);res=self.created
  elif t==0x223044:name='allocate';ev=(name,arg(0),arg(1));res=self.allocated
  elif t==0x2230b0:name='rng';res=self.rng.pop(0)&0xffffffff;ev=(name,arg(0),arg(1),res)
  elif t==0x100fc9f0:name='sound';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif t==0x100bf880:name='base_mask';res=self.mask;ev=(name,self.r['ecx'])
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');nxt=vm.nextpc[pc]
   if op=='jb':
    self.trace.append(pc);self.steps+=1
    if self.c:nxt=int(tail,16)
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data,ends=prepare();coverage=set();cases=steps=0;groups={};faults=[]
 def go(v,a,args=(),fault=None):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  v.put(0x8004+4*len(args),0xa55ac33c);saved={r:v.r[r]for r in['ebp','ebx','esi','edi']}
  try:
   v.run(a,ends[0x10075f30]if a==0x100766e0 else ends[a]);assert fault is None;v.trace.append(v.pc);v.steps+=1
   op=vm.ins[v.pc].split();cleanup=int(op[1],0)if len(op)>1 else 0;assert cleanup==(0 if a in[0x10075f30,0x100766e0]else len(args)*4)and v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef;v.r['esp']+=4+cleanup
   assert v.get(0x8004+len(args)*4)==0xa55ac33c and saved=={r:v.r[r]for r in saved};assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  except(NullWrite,KeyError)as ex:
   assert fault is not None and ex.args[0]==fault,(ex.args,fault);faults.append(dict(entry=hex(a),pc=hex(v.trace[-1]),address=hex(fault)))
  coverage.update(v.trace);steps+=v.steps;cases+=1;groups[hex(a)]=groups.get(hex(a),0)+1
 def eqbits(a,b):assert a==b or(math.isnan(vm.value(a))and math.isnan(vm.value(b))),(hex(a),hex(b))
 def eq(a,f):eqbits(a,vm.bits(f))
 for start,provided,edict,existing in itertools.product([0x10075f30,0x100766e0],[0,1],[0,1],[0,1]):
  v=CPU(data);v.put(v.V+0x20c,v.ED if edict else 0);v.put(v.ED+0x7c,0x12345000 if existing else 0);before=bytes(v.mem[v.NEW+i]for i in range(0x36c));go(v,start,[v.V if provided else 0])
  reused=existing and(edict or not provided);assert v.r['eax']==(0x12345000 if reused else v.NEW)
  expected=([('create',)]if not provided else[])+([]if reused else[('allocate',v.ED if(edict or not provided)else 0,0x36c)]);assert v.events==expected
  assert v.get(0x8004)==((v.V if provided else v.ED+0x80)if reused else v.NEW)
  if not reused:assert v.get(v.NEW)==0x101bac60 and v.get(v.NEW+4)==(v.V if provided else v.ED+0x80)and bytes(v.mem[v.NEW+i]for i in range(8,0x36c))==before[8:]
  else:assert bytes(v.mem[v.NEW+i]for i in range(0x36c))==before
 for start,mode in itertools.product([0x10075f30,0x100766e0],['create','allocate']):
  v=CPU(data);v.created=0;v.allocated=0;v.put(v.V+0x20c,0);go(v,start,[0 if mode=='create'else v.V],0x20c if mode=='create'else 4)
 # Voice loop has fixed pitch100, channel1, one mandatory RNG(0,0).
 v=CPU(data);v.rng=[0];before=v.objectbytes();go(v,0x10075f90);assert v.events==[('rng',0,0,0),('sound',v.V+0x800,1,v.string(v.get(0x10212df0)),vm.bits(1),vm.bits(.8),0,100)]and v.objectbytes()==before
 for pitch in[-5,0,5,0x7fffffff,0xffffffff]:
  v=CPU(data);v.rng=[pitch,0];before=v.objectbytes();go(v,0x10076000);assert v.events==[('rng',0xfffffffb,5,pitch&0xffffffff),('rng',0,0,0),('sound',v.V+0x800,2,v.string(v.get(0x10212df4)),vm.bits(1),vm.bits(.8),0,(pitch+100)&0xffffffff)]and v.objectbytes()==before
 for start,random in[(0x10075f90,[0]),(0x10076000,[5,0])]:
  v=CPU(data);v.rng=random;v.hooks['rng']=lambda s,n:s.put(s.M+4,s.V2);go(v,start);assert v.events[-1][1]==v.V2+0x800
 for x in[0,1,7,0xffffffff,0x80000000]:
  v=CPU(data);v.put(v.M+0x350,x);before=v.objectbytes();go(v,0x10075fe0);assert v.r['eax']==(x or 7)and v.objectbytes()==before and not v.events
 for activity,deadline,now,mask in itertools.product([0,26,27,30,31],[9.,10.,11.,math.nan,math.inf,-math.inf,-0.],[10.,math.nan,math.inf,-math.inf,0.],[0,0x40,0x80000000]):
  v=CPU(data);v.put(v.M+0x214,activity);v.put(v.M+0x368,vm.bits(deadline));v.put(v.G,vm.bits(now));v.mask=mask;go(v,0x100760d0)
  assert v.r['eax']==(mask|0x300 if activity==30 and deadline>=now else mask);eq(v.get(v.M+0x368),vm.f32(now+2)if activity in[26,27]and now>deadline else deadline)
 v=CPU(data);v.hooks['base_mask']=lambda s,n:(s.put(s.M+0x214,30),s.put(s.M+0x368,vm.bits(101)),s.put(0x10223188,s.G2));go(v,0x100760d0);assert v.r['eax']==0x340
 missing=sorted(set(vm.ins)-coverage);assert not missing,[(hex(x),vm.ins[x])for x in missing]
 return dict(result='PASS',primary_bodies=6,primary_bytes=361,cases=cases,completed_cases=cases-len(faults),symbolic_faults=faults,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),groups=groups,missing=[],target_executed=False,script_sha256=H(Path(__file__).read_bytes()),vm_sha256=H(VM_PATH.read_bytes()),limits=['External engine/allocator/RNG/audio/base-mask calls are explicit mocks; original DLL not executed.','Finite instruction-address coverage does not establish exhaustive state/path equivalence.','Four factory/export NULL accesses are symbolic faults, not real process exceptions.','Invalid sample indices, arbitrary pointer lifetime/reentrancy and unmasked FP/MXCSR exceptions are not modeled.'])
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
