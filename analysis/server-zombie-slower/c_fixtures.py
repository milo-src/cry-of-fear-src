"""PASS290 omitted helper: bounded decoded x86, explicit external mocks, stdout only."""
from pathlib import Path
import json,hashlib,struct,subprocess,re,importlib.util,sys,itertools,math
sys.dont_write_bytecode=True
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
H=lambda b:hashlib.sha256(b).hexdigest()
vp=R/'analysis/server-customdecal-senders/native_vm.py'
assert H(vp.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
sp=importlib.util.spec_from_file_location('zombie_c_vm',vp);vm=importlib.util.module_from_spec(sp);sp.loader.exec_module(vm)
def prepare():
 d=json.loads((P/'c_support.json').read_text('utf8'));b=Path(d['binary']).read_bytes();assert H(b)==d['binary_sha256'];base=int(d['pe_mapping']['image_base'],16)
 def raw(a,n):
  for s in d['pe_mapping']['sections']:
   k=a-base-int(s['rva'],16)
   if 0<=k and k+n<=s['raw_size']:return b[s['raw_pointer']+k:s['raw_pointer']+k+n]
  raise AssertionError(hex(a))
 for x in d['raw']:q=raw(int(x['address'],16),x['size']);assert q.hex()==x['bytes_hex']and H(q)==x['sha256']
 prior=(P/'c_prior_reviews.txt').read_text('utf8')
 for x in d['dependencies']:assert H((R/x['source']).read_bytes())==x['source_sha256']and x['review']in prior
 r=d['omitted_helper'];a=int(r['entry'],16);e=int(r['end_exclusive'],16);q=raw(a,e-a);assert q.hex()==r['native_hex']and H(q)==r['native_sha256']and r['source']is None and r['new_review_credit']==0
 asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={e}',d['binary']],text=True);pc=a;order=[]
 for line in asm.splitlines():
  m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
  if m:
   at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
 assert pc==e and [dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[e])))
 return d
class CPU(vm.VM):
 S,SV,SV2,VT,G=0x20000,0x21000,0x22000,0x23000,0x24000
 def width(self,x):return 128 if x.startswith('XMMWORD PTR')or x.startswith('xmm')else super().width(x)
 def wr(self,x,v):
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def __init__(self,d,remaining,random,now,frames,seed,mutate=False):
  super().__init__();self.remaining=vm.f32(remaining);self.random=vm.f32(random);self.now=vm.f32(now);self.frames=vm.f32(frames);self.mutate=mutate;self.gibs=[];self.velocities=[];self.origin=None;self.null_sprite=False;self.null_gib=False;self.rcount=0
  for a,n in[(0x7000,0x1000),(self.S,0x100),(self.SV,0x300),(self.SV2,0x300),(self.VT,16),(self.G,256)]:
   for i in range(n):self.put(a+i,seed if a==0x7000 else 0,1)
  for x in d['raw']:
   for i,v in enumerate(bytes.fromhex(x['bytes_hex'])):self.put(int(x['address'],16)+i,v,1)
  self.put(self.S,self.VT);self.put(self.S+4,self.SV);self.put(self.S+0xe0,vm.bits(frames));self.put(self.VT+8,0x900008);self.put(0x10223188,self.G);self.put(self.G,vm.bits(now));self.put(0x102230b4,0x9000b4)
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0;res=0xaabbccdd
  if t==0x1009f400:
   assert self.string(arg(0))=='sprites/head_burst.spr'and arg(2)==1;self.origin=tuple(self.get(arg(1)+4*i)for i in range(3));self.events.append(('sprite',self.origin));res=0 if self.null_sprite else self.S
  elif t==0x900008:
   delay=arg(0);pop=4
   if cx==self.S:
    self.events.append(('sprite-schedule',delay,self.get(self.S+0x78),self.get(self.SV+0x1e8),self.get(self.SV+0x148),self.get(self.SV+0x13c)))
    if self.mutate:self.put(self.S+4,self.SV2)
   else:
    self.events.append(('gib-schedule',len(self.gibs)-1,delay,self.get(cx+0xe8)))
    self.put(cx+0xe8,0x12345678) # Original caller must clear this after callback.
  elif t==0x1002a8e0:
   assert arg(0)==0;idx=len(self.gibs);w=0x30000+idx*0x2000;v=w+0x1000;v2=v+0x400
   for a,n in[(w,0x100),(v,0x300),(v2,0x300)]:
    for i in range(n):self.put(a+i,0,1)
   self.put(w,self.VT);self.put(w+4,v);self.put(v+0x64,0x12345678);self.put(v2+0x64,0x12345678);self.gibs.append((w,v,v2));self.events.append(('gib',idx));res=0 if self.null_gib else w
  elif t==0x1008ac80:
   idx=len(self.gibs)-1;w,v,v2=self.gibs[-1];assert cx==w and self.string(arg(0))=='models/slower_headgibs.mdl';pop=4
   assert tuple(self.get(v+8+4*i)for i in range(3))==self.origin
   self.velocities.append(tuple(self.get(v+0x20+4*i)for i in range(3)));self.put(w+0x58,vm.bits(vm.f32(vm.value(self.get(self.G))+self.remaining)));self.put(w+0xe8,vm.bits(25))
   if self.mutate:self.put(w+4,v2)
   self.events.append(('spawn-model',idx))
  elif t==0x9000b4:
   phase=self.rcount%3;idx=len(self.gibs)-1;self.rcount+=1
   expect=[(vm.bits(.95),vm.bits(1.05)),(vm.bits(100),vm.bits(200)),(vm.bits(100),vm.bits(300))][phase];assert (arg(0),arg(1))==expect
   self.events.append(('random',idx,phase,*expect));assert self.fpu_depth==0;self.st0=[self.random,123.25,234.5][phase];self.fpu_depth=1;self.fp_pushes+=1
   if self.mutate and phase==0:self.put(self.G,vm.bits(vm.value(self.get(self.G))+100))
  else:raise AssertionError(('unmodeled call',hex(t)))
  self.r['esp']+=pop;self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234
 def run(self,pc,stop):
  while pc!=stop:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in('movq','unpcklps','fmul','fstp','movss','comiss'):
    self.steps+=1;self.trace.append(pc)
    if op=='movq':self.wr(ps[0],self.rd(ps[1])&((1<<64)-1))
    elif op=='unpcklps':
     a,b=self.rd(ps[0]),self.rd(ps[1]);self.wr(ps[0],(a&0xffffffff)|((b&0xffffffff)<<32)|(((a>>32)&0xffffffff)<<64)|(((b>>32)&0xffffffff)<<96))
    elif op=='movss':
     v=self.rd(ps[1])&0xffffffff
     if ps[0].startswith('xmm')and ps[1].startswith('xmm'):v|=self.rd(ps[0])&~0xffffffff
     self.wr(ps[0],v)
    elif op=='comiss':
     a,b=[vm.value(self.rd(p)&0xffffffff)for p in ps];nan=math.isnan(a)or math.isnan(b);self.z=nan or a==b;self.c=nan or a<b;self.p=nan;self.s=self.o=False
    elif op=='fmul':assert self.fpu_depth==1;self.st0*=vm.value(self.rd(tail))
    else:assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth=0;self.fp_pops+=1
    pc=nxt
   elif op=='jmp':self.steps+=1;self.trace.append(pc);pc=self.rd(tail)
   else:
    ends={nxt}
    if op.startswith('j'):ends.add(int(tail,16))
    super().run(pc,ends);pc=self.pc
  self.pc=pc;return self
def run():
 d=prepare();cases=steps=0;coverage=set();faults=[];groups={};deadline_schedules=0
 def eq(a,b):assert a==b or(math.isnan(vm.value(a))and math.isnan(vm.value(b))),(hex(a),hex(b))
 def go(v,args,group,fault=None):
  nonlocal cases,steps,deadline_schedules
  regs={r:v.r[r]for r in['ebp','ebx','esi','edi']}
  for i,a in enumerate(args):v.put(0x8004+4*i,a)
  try:
   v.run(0x100722b0,0x1007252a);assert fault is None;assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef and all(v.r[r]==x for r,x in regs.items());assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops==15
   assert vm.ins[v.pc]=='ret 0xc';v.trace.append(v.pc);v.steps+=1;v.r['esp']+=16;assert v.r['esp']==0x8010
   assert v.origin==tuple(args)and len(v.gibs)==5 and v.rcount==15
   assert v.velocities==[tuple(vm.bits(x)for x in xyz)for xyz in[(50,0,50),(-50,0,50),(0,50,50),(0,-50,50),(0,-50,50)]]
   ev=v.events[1];assert ev[:3]==('sprite-schedule',0,0x10092660);eq(ev[3],vm.bits(vm.f32(vm.f32(v.frames/20)+v.now)));assert ev[4:]==(vm.bits(1),vm.bits(20))
   sv=v.SV2 if v.mutate else v.SV
   for off,x in[(0x14c,4),(0x154,vm.bits(32)),(0x158,0),(0x15c,0),(0x150,vm.bits(255)),(0x160,14)]:assert v.get(sv+off)==x
   maximum=vm.bits(v.random*2);schedules=[e for e in v.events if e[0]=='gib-schedule'];deadline_schedules+=len(schedules)
   # Each sampled remaining interval is captured before RandomFloat can mutate time.
   for idx,(w,old,new)in enumerate(v.gibs):
    pev=new if v.mutate else old;assert v.get(w+0xdc)==247 and v.get(pev+0x114)==idx
    assert v.get(pev+0x5c)==vm.bits(123.25)and v.get(pev+0x60)==vm.bits(234.5)and v.get(pev+0x64)==0x12345678
    before=vm.f32(v.now+(100*idx if v.mutate else 0));remaining=vm.f32(vm.f32(before+v.remaining)-before)
    take=remaining>vm.value(maximum);se=[e for e in schedules if e[1]==idx];assert bool(se)==take
    if take:assert len(se)==1;eq(se[0][2],maximum);eq(se[0][3],maximum);assert v.get(w+0xe8)==0
    else:eq(v.get(w+0xe8),maximum)
  except KeyError as ex:
   assert fault is not None and ex.args[0]==fault,(ex,fault);faults.append(dict(pc=hex(v.trace[-1]),address=hex(fault)))
  cases+=1;steps+=v.steps;coverage.update(v.trace);groups[group]=groups.get(group,0)+1
 for remaining,random,now,mutate in itertools.product([-1,0,1.9,2,2.1,4,float('nan')],[.95,1,1.05,float('nan')],[0,17.5],[False,True]):
  v=CPU(d,remaining,random,now,30,0x5a,mutate);go(v,[vm.bits(12),vm.bits(-3.5),0x80000000],'delay-branches-and-callbacks')
 for frames,seed in itertools.product([0,1,20,255,float('nan')],[0,0xa5]):
  v=CPU(d,4,1,10,frames,seed);go(v,[0x7fc01234,0xff800000,0x7f800000],'frame-origin-and-dead-scratch')
 for which in['sprite','gib']:
  v=CPU(d,4,1,10,20,0);setattr(v,'null_'+which,True);go(v,[0,0,0],'null-unchecked',4)
 assert len(coverage)==len(vm.ins)==150 and groups['null-unchecked']==2
 return dict(result='PASS',target_executed=False,new_review_credit=0,canonical_c_files=0,manual_native_helpers=1,manual_native_bytes=637,cases=cases,steps=steps,reached_instructions=len(coverage),total_instructions=len(vm.ins),groups=groups,deadline_schedule_calls=deadline_schedules,null_dereferences=faults,static_only_instructions=[],limits=['Not an indexed C function or restored compilable source.','External sprite/gib construction, scheduler and random calls are explicit mocks.','Finite decoded-instruction inputs, binary64 host models x87 for selected exactly representable random values; no full x87 exception/precision/runtime proof.','No original DLL or game execution.'])
if __name__=='__main__':print(json.dumps(run(),indent=2))
