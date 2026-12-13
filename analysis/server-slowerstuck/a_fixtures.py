"""PASS291 A: bounded decoded instructions; stdout-only, original DLL never loaded."""
from pathlib import Path
import hashlib,json,struct,re,subprocess,importlib.util,itertools,math,sys
sys.dont_write_bytecode=True
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=R/'analysis/server-customdecal-senders/native_vm.py';H=lambda b:hashlib.sha256(b).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('slowerstuck_a_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
ENTRIES={0x100727c0,0x10072820,0x10072880,0x100728e0,0x100728f0,0x10072900,0x10072da0,0x100730b0}
def prepare():
 data=json.loads((P/'native.json').read_text('utf8'));support=json.loads((P/'a_support.json').read_text('utf8'));b=Path(data['binary']).read_bytes();assert H(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];ss=nt+24+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 rows=[r for r in data['ranges']if int(r['entry'],16)in ENTRIES];assert len(rows)==8;vm.ins.clear();vm.nextpc.clear()
 for r in rows:
  a=int(r['entry'],16);n=r['bytes'];q=raw(a,n);assert q.hex()==r['native_hex']and H(q)==r['native_sha256']and a+n==int(r['end_exclusive'],16);assert H((R/r['source']).read_bytes())==r['source_sha256']
  asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',data['binary']],text=True);pc=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==a+n and [dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[a+n])))
 for r in support['raw']:q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex']and H(q)==r['sha256']
 prior=(P/'a_prior_reviews.txt').read_text('utf8')
 for d in support['dependencies']:
  assert H((R/d['source']).read_bytes())==d['source_sha256']
  if 'review'in d:assert d['review']in prior
 return support,rows
class NullWrite(Exception):pass
class CPU(vm.VM):
 W,V,V2,VT,G,ED,NEW=0x20000,0x21000,0x22000,0x23000,0x24000,0x25000,0x26000
 def wr(self,x,v):
  if ('['in x or'ds:'in x)and self.address(x)<4096:raise NullWrite(self.address(x))
  super().wr(x,v)
 def __init__(self,support):
  super().__init__();self.hooks={};self.seen={};self.random=[];self.result=0xaabbccdd;self.allocated=self.NEW;self.created=self.ED
  for a,n in[(self.W,0x36c),(self.V,0x300),(self.V2,0x300),(self.VT,0x244),(self.G,0x100),(self.ED,0x400),(self.NEW,0x36c)]:
   for i in range(n):self.put(a+i,0xa5 if a==self.NEW else 0,1)
  self.r['ecx']=self.W;self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(0x10223188,self.G);self.put(self.ED+0x80+0x20c,self.ED);self.put(self.ED+0x7c,0)
  for v in[self.V,self.V2]:self.put(v+0x20c,self.ED)
  for r in support['raw']:
   for i,x in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,x,1)
  for a in[0x10222f9c,0x10223044,0x102230b0]:self.put(a,a-0x10000000)
 def objectbytes(self):return bytes(self.mem[self.W+i]for i in range(0x36c))
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);res=self.result
  if t==0x222f9c:name='create';ev=(name,);res=self.created
  elif t==0x223044:name='allocate';ev=(name,arg(0),arg(1));res=self.allocated
  elif t==0x2230b0:name='random';ev=(name,vm.signed(arg(0)),vm.signed(arg(1)));res=self.random.pop(0)&0xffffffff
  elif t==0x100fc9f0:name='sound';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234

def run():
 support,rows=prepare();cases=steps=0;coverage=set();groups={};faults=[]
 retpcs={a for a,t in vm.ins.items()if t.startswith('ret')}
 def go(v,start,args=(),group=None,fault=None):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  v.put(0x8004+4*len(args),0xa55ac33c);regs={r:v.r[r]for r in['ebp','ebx','esi','edi']};v.r['ecx']=v.W
  try:
   v.run(start,retpcs);assert fault is None;assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef;assert all(v.r[r]==x for r,x in regs.items());assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
   ret=vm.ins[v.pc].split();clean=int(ret[1],0)if len(ret)>1 else 0;assert clean==(8 if start in[0x100728e0,0x100728f0]else 0);v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4+clean;assert v.get(0x8004+4*len(args))==0xa55ac33c
  except(NullWrite,KeyError)as ex:
   assert fault is not None and ex.args[0]==fault,(ex.args,fault);faults.append(dict(entry=hex(start),pc=hex(v.trace[-1]),address=hex(fault)))
  cases+=1;steps+=v.steps;coverage.update(v.trace);key=group or hex(start);groups[key]=groups.get(key,0)+1
 for start,provided,edict,existing in itertools.product([0x100727c0,0x100730b0],[0,1],[0,1],[0,1]):
  v=CPU(support);v.put(v.V+0x20c,v.ED if edict else 0);v.put(v.ED+0x7c,0x12345000 if existing else 0);before=bytes(v.mem[v.NEW+i]for i in range(0x36c));go(v,start,[v.V if provided else 0],'factory')
  reused=existing and(edict or not provided);assert v.r['eax']==(0x12345000 if reused else v.NEW)
  expected=([('create',)]if not provided else[])+([]if reused else[('allocate',v.ED if(edict or not provided)else 0,0x36c)]);assert v.events==expected
  assert v.get(0x8004)==((v.V if provided else v.ED+0x80)if reused else v.NEW)
  if not reused:assert v.get(v.NEW)==0x101b9dd8 and v.get(v.NEW+4)==(v.V if provided else v.ED+0x80)and bytes(v.mem[v.NEW+i]for i in range(8,0x36c))==before[8:];assert v.events[-1][2]==0x36c
  else:assert bytes(v.mem[v.NEW+i]for i in range(0x36c))==before
 for start,mode in itertools.product([0x100727c0,0x100730b0],['create','allocate']):
  v=CPU(support);v.created=0;v.allocated=0;v.put(v.V+0x20c,0);go(v,start,[0 if mode=='create'else v.V],'factory-null-'+mode,0x20c if mode=='create'else 4)
 for start,table,pitchlo,pitchhi,indexhi,add in[(0x10072820,0x10212d14,0,9,2,95),(0x10072880,0x10212d0c,-5,5,1,100)]:
  for pitch,index in itertools.product([pitchlo,pitchhi,0x7fffffff,0xffffffff],range(indexhi+1)):
   v=CPU(support);v.random=[pitch,index];before=v.objectbytes();go(v,start,group='alert-attack');assert v.events==[('random',pitchlo,pitchhi),('random',0,indexhi),('sound',v.ED,2,v.string(v.get(table+index*4)),vm.bits(1),vm.bits(.8),0,(pitch+add)&0xffffffff)]and v.objectbytes()==before
 for pitch,gate,index in itertools.product([0,9,0x7fffffff],[0,1,2,5,0xffffffff,0x80000000,0x7fffffff],[0,1]):
  v=CPU(support);v.random=[pitch,gate,index];before=v.objectbytes();go(v,0x10072da0,group='pain');yes=vm.signed(gate)<2;assert ('sound'in v.seen)==yes;assert v.events[:2]==[('random',0,9),('random',0,5)]and v.objectbytes()==before
  if yes:assert v.events[2:]==[('random',0,1),('sound',v.ED,2,v.string(v.get(0x10212d20+index*4)),vm.bits(1),vm.bits(.8),0,(pitch+95)&0xffffffff)]
 for start,random in[(0x10072820,[9,2]),(0x10072880,[-5,1]),(0x10072da0,[9,1,1])]:
  v=CPU(support);v.random=random;v.put(v.V2+0x20c,0x12345678);v.hooks['random']=lambda s,n:s.put(s.W+4,s.V2);go(v,start,group='sound-fresh-pev');assert v.events[-1][1]==0x12345678
 for a in[0x100728e0,0x100728f0]:
  for args in[(0,0),(0xffffffff,0x7fc00000),(0x7f800000,0x12345678)]:
   v=CPU(support);before=v.objectbytes();go(v,a,args);assert v.r['eax']==0 and not v.events and v.objectbytes()==before
 for x in[0,1,7,0xffffffff,0x80000000]:
  v=CPU(support);v.put(v.W+0x350,x);before=v.objectbytes();go(v,0x10072900);assert v.r['eax']==(x or 7)and v.objectbytes()==before
 missing=sorted(set(vm.ins)-coverage);assert not missing,missing
 return dict(result='PASS',target_executed=False,primary_bodies=8,primary_bytes=sum(r['bytes']for r in rows),cases=cases,completed_cases=cases-len(faults),symbolic_faults=faults,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[],groups=groups,vm_sha256=H(VM_PATH.read_bytes()),script_sha256=H(Path(__file__).read_bytes()),limits=['Instruction-address coverage is not exhaustive state/path equivalence.','External allocator/engine/RNG/audio calls are explicit mocks; no target DLL execution.','No invented zero sound gate: original bodies call RNG directly.','No arbitrary invalid table-index or object lifetime model.'])
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
