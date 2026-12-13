"""PASS289 A: bounded decoded instructions; stdout-only, original DLL never loaded."""
from pathlib import Path
import hashlib,json,struct,re,subprocess,importlib.util,itertools,math,sys
sys.dont_write_bytecode=True
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=R/'analysis/server-customdecal-senders/native_vm.py';H=lambda b:hashlib.sha256(b).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('sewer_a_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
ENTRIES={0x1006c060,0x1006c0c0,0x1006c120,0x1006c5f0,0x1006c660,0x1006c7b0,0x1006c7f0,0x1006c9f0}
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
 W,V,V2,V3,VT,G,ED,NEW,STR=0x20000,0x21000,0x22000,0x23000,0x24000,0x25000,0x26000,0x27000,0x28000
 def width(self,x):return 128 if x.startswith('XMMWORD PTR')else super().width(x)
 def wr(self,x,v):
  if ('['in x or'ds:'in x)and self.address(x)<4096:raise NullWrite(self.address(x))
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def __init__(self,support):
  super().__init__();self.hooks={};self.seen={};self.random=[];self.cvar=16.9;self.result=0xaabbccdd;self.allocated=self.NEW;self.created=self.ED;self.snapshot=None
  for start,n in [(self.W,0x400),(self.V,0x300),(self.V2,0x300),(self.V3,0x300),(self.G,0x100),(self.ED,0x300),(self.NEW,0x400)]:
   for i in range(n):self.put(start+i,0xa5,1)
  self.r['ecx']=self.W;self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.VT+0x30,0x900030);self.put(self.VT+0x13c,0x90013c);self.put(0x10223188,self.G);self.put(self.G+0x98,self.STR);self.put(self.ED+0x80+0x20c,self.ED);self.put(self.ED+0x7c,0);self.put(0x1022678c,vm.bits(250))
  self.text(self.STR+0x100,'models/custom_sewer.mdl')
  for v in[self.V,self.V2,self.V3]:self.put(v+0xb8,0);self.put(v+0x164,0);self.put(v+0x20c,self.ED);self.put(v+0xb0,0)
  for r in support['raw']:
   for i,x in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,x,1)
  for a in[0x10222f9c,0x10223044,0x10222f50,0x1022302c,0x102230b0]:self.put(a,a-0x10000000)
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);res=self.result;cx=self.r['ecx']
  if t==0x222f9c:name='create';ev=(name,);res=self.created
  elif t==0x223044:name='allocate';ev=(name,arg(0),arg(1));res=self.allocated
  elif t==0x2230b0:name='random';ev=(name,vm.signed(arg(0)),vm.signed(arg(1)));res=self.random.pop(0)&0xffffffff
  elif t==0x100fc9f0:name='emit';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif t==0x22302c:name='cvar';ev=(name,self.string(arg(0)));assert self.fpu_depth==0;self.st0=self.cvar;self.fpu_depth+=1;self.fp_pushes+=1
  elif t in[0x10116990,0x10116a30]:name='precache-model'if t==0x10116990 else'sound-precache';ev=(name,self.string(arg(0)))
  elif t==0x222f50:name='setmodel';ev=(name,arg(0),self.string(arg(1)))
  elif t==0x1011a030:name='bounds';ev=(name,arg(0),tuple(self.get(arg(1)+i*4)for i in range(3)),tuple(self.get(arg(2)+i*4)for i in range(3)))
  elif t==0x900030:name='precache-virtual';ev=(name,cx)
  elif t==0x90013c:name='init';ev=(name,cx);self.snapshot={a:self.get(a)for base,n in[(self.W,0x370),(self.get(self.W+4),0x300)]for a in range(base,base+n,4)}
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234
 def run(self,pc,stops):
  while pc not in stops:
   assert self.steps<30000;t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['movq','unpcklps','fstp','neg','jb']:
    self.trace.append(pc);self.steps+=1
    if op=='movq':self.wr(ps[0],self.rd(ps[1])&0xffffffffffffffff)
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='fstp':assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.fpu_depth-=1;self.fp_pops+=1;self.st0=None
    elif op=='neg':x=self.rd(tail);self.flag(0,x,self.width(tail));self.wr(tail,-x)
    elif op=='jb':nxt=int(tail,16)if self.c else nxt
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 support,rows=prepare();cases=steps=0;coverage=set();groups={};faults=[]
 def go(v,start,args=(),group=None,fault=None):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  regs={r:v.r[r]for r in['ebp','ebx','esi','edi']};v.r['ecx']=v.W
  try:
   v.run(start,{a for a,t in vm.ins.items()if t.startswith('ret')});assert fault is None;assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef;assert all(v.r[r]==x for r,x in regs.items());assert vm.ins[v.pc]=='ret';v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4;assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  except(NullWrite,KeyError)as ex:
   assert fault is not None and ex.args[0]==fault,(ex.args,fault);faults.append(dict(entry=hex(start),pc=hex(v.trace[-1]),address=hex(fault)))
  cases+=1;steps+=v.steps;coverage.update(v.trace);key=group or hex(start);groups[key]=groups.get(key,0)+1
 def eq(a,f):assert a==vm.bits(f)or(math.isnan(vm.value(a))and math.isnan(f)),(hex(a),f)
 def trunc(x):
  x=vm.f32(x);return(0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))&0xffffffff
 for start,provided,edict,existing in itertools.product([0x1006c060,0x1006c9f0],[0,1],[0,1],[0,1]):
  v=CPU(support);v.put(v.V+0x20c,v.ED if edict else 0);v.put(v.ED+0x7c,0x12345000 if existing else 0);before=bytes(v.mem[v.NEW+i]for i in range(0x370));go(v,start,[v.V if provided else 0],'factory')
  reused=existing and(edict or not provided);assert v.r['eax']==(0x12345000 if reused else v.NEW)
  if not reused:assert v.get(v.NEW)==0x101b8c28 and v.get(v.NEW+4)==(v.V if provided else v.ED+0x80)and bytes(v.mem[v.NEW+i]for i in range(8,0x370))==before[8:];assert v.events[-1][2]==0x370
 for start,mode in itertools.product([0x1006c060,0x1006c9f0],['create','allocate']):
  v=CPU(support);v.created=0;v.allocated=0;v.put(v.V+0x20c,0);go(v,start,[0 if mode=='create'else v.V],'factory-null-'+mode,0x20c if mode=='create'else 4)
 for start,table,pitchlo,pitchhi,indexhi,add in[(0x1006c0c0,0x10212c40,0,9,2,95),(0x1006c120,0x10212c38,-5,5,1,100)]:
  for pitch,index in itertools.product([pitchlo,pitchhi,0x7fffffff,0xffffffff],range(indexhi+1)):
   v=CPU(support);v.random=[pitch,index];go(v,start,group='alert-attack');assert v.events==[('random',pitchlo,pitchhi),('random',0,indexhi),('emit',v.ED,2,v.string(v.get(table+index*4)),vm.bits(1),vm.bits(.8),0,(pitch+add)&0xffffffff)]
 for pitch,gate,index in itertools.product([0,9,0x7fffffff],[0,1,2,5,0xffffffff,0x80000000,0x7fffffff],[0,1]):
  v=CPU(support);v.random=[pitch,gate,index];go(v,0x1006c5f0,group='pain');yes=vm.signed(gate)<2;assert ('emit'in v.seen)==yes;assert v.events[:2]==[('random',0,9),('random',0,5)]
  if yes:assert v.events[2:]==[('random',0,1),('emit',v.ED,2,v.string(v.get(0x10212c4c+index*4)),vm.bits(1),vm.bits(.8),0,(pitch+95)&0xffffffff)]
 for start,random in[(0x1006c0c0,[9,2]),(0x1006c120,[-5,1]),(0x1006c5f0,[9,1,1])]:
  v=CPU(support);v.random=random;v.put(v.V2+0x20c,0x12345678);v.hooks['random']=lambda s,n:s.put(s.W+4,s.V2);go(v,start,group='sound-fresh-pev');assert v.events[-1][1]==0x12345678
 for model,result in itertools.product([0,0x100],[0,0xaabbccdd]):
  v=CPU(support);v.put(v.V+0xb8,model);v.result=result;go(v,0x1006c660)
  assert v.events==[('precache-model','models/custom_sewer.mdl'if model else'models/sewer_boss.mdl')]+[('sound-precache',v.string(v.get(a)))for a in[0x10212c54,0x10212c58,0x10212c5c,0x10212c38,0x10212c3c,0x10212c40,0x10212c44,0x10212c48,0x10212c4c,0x10212c50]]
 for x in[-math.inf,-2147483648.,-10.9,-0.,0.,16.75,2147483520.,2147483648.,math.inf,math.nan]:
  v=CPU(support);v.cvar=x;go(v,0x1006c7b0);eq(v.get(v.V+0xb0),float(vm.signed(trunc(x))))
 v=CPU(support);v.cvar=90.99;v.hooks['cvar']=lambda s,n:s.put(s.W+4,s.V2);go(v,0x1006c7b0,group='yaw-fresh-pev');assert v.get(v.V2+0xb0)==vm.bits(90)and v.get(v.V+0xb0)==0
 for scale,health,model,skill in itertools.product([-math.inf,-2147483648.,-1073741824.,-16.75,0.,16.75,1073741824.,2147483520.,2147483648.,math.inf,math.nan],[-1.,-0.,0.,90.,math.nan],[0,0x100],[250.,-50.]):
  v=CPU(support);v.cvar=scale;v.put(v.V+0x164,vm.bits(health));v.put(v.V+0xb8,model);v.put(0x1022678c,vm.bits(skill));old368=v.get(v.W+0x368);old36c=v.get(v.W+0x36c);go(v,0x1006c7f0,group='spawn')
  n=(trunc(scale)*2)&0xffffffff;neg=(-n)&0xffffffff;bounds=[e for e in v.events if e[0]=='bounds'];assert bounds==[('bounds',v.V,(vm.bits(float(vm.signed(neg))),)*2+(0,),(vm.bits(float(vm.signed(n))),)*2+(vm.bits(100),))]
  ss=v.snapshot;eq(ss[v.V+0x164],skill if health==0 else health)
  assert [ss[v.V+o]for o in[0x10c,0x108,0x178,0x17c,0x180]]==[3,4,0,0,vm.bits(28)]and [ss[v.W+o]for o in[0x31c,0x208,0x224,0x304]]==[247,vm.bits(.5),0,0x340]
  assert v.get(v.W+0x368)==old368 and v.get(v.W+0x36c)==old36c and [e[0]for e in v.events]==['precache-virtual','setmodel','cvar','bounds','init']
 v=CPU(support);v.hooks['precache-virtual']=lambda s,n:s.put(s.W+4,s.V2);v.hooks['setmodel']=lambda s,n:s.put(s.W+4,s.V3);v.hooks['bounds']=lambda s,n:(s.put(s.W+4,s.V),s.put(0x1022678c,vm.bits(777)));v.hooks['init']=lambda s,n:s.put(s.V+0x164,vm.bits(888));go(v,0x1006c7f0,group='spawn-fresh-boundaries');assert [e for e in v.events if e[0]=='bounds'][0][1]==v.V3;assert v.snapshot[v.V+0x164]==vm.bits(777)and v.get(v.V+0x164)==vm.bits(888)
 for skill in[math.nan,math.inf,-math.inf]:
  v=CPU(support);v.put(0x1022678c,vm.bits(skill));go(v,0x1006c7f0,group='spawn-skill-nonfinite');assert v.get(v.V+0x164)==vm.bits(skill)
 missing=sorted(set(vm.ins)-coverage);assert not missing,missing
 return dict(result='PASS',target_executed=False,primary_bodies=8,primary_bytes=sum(r['bytes']for r in rows),cases=cases,completed_cases=cases-len(faults),symbolic_faults=faults,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=missing,groups=groups,vm_sha256=H(VM_PATH.read_bytes()),script_sha256=H(Path(__file__).read_bytes()),limits=['Decoded instruction-address coverage, not exhaustive state/path equivalence.','All engine/helper/virtual calls are explicit mocks; no target DLL execution.','Masked ordinary FP exceptions assumed; no arbitrary malformed-pointer or lifetime model.'])
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
