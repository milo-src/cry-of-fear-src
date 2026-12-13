"""PASS293 C: three complete decoded native bodies, explicit callbacks, stdout only."""
from pathlib import Path
import json,hashlib,struct,subprocess,re,importlib.util,sys,itertools,math
sys.dont_write_bytecode=True
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
H=lambda b:hashlib.sha256(b).hexdigest();VP=R/'analysis/server-customdecal-senders/native_vm.py'
assert H(VP.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
sp=importlib.util.spec_from_file_location('stranger_c_vm',VP);vm=importlib.util.module_from_spec(sp);sp.loader.exec_module(vm)
ENTRIES={0x10076310,0x10076360,0x100763a0}
def prepare():
 d=json.loads((P/'native.json').read_text('utf8'));s=json.loads((P/'c_support.json').read_text('utf8'));b=Path(d['binary']).read_bytes();assert H(b)==s['binary_sha256']==d['binary_sha256'];nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];off=nt+24+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,off+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError(hex(a))
 rows=[r for r in d['ranges']if int(r['entry'],16)in ENTRIES];assert len(rows)==3
 for r in rows:
  a=int(r['entry'],16);e=int(r['end_exclusive'],16);q=raw(a,e-a);assert q.hex()==r['native_hex']and H(q)==r['native_sha256']and e-a==r['bytes'];assert H((R/r['source']).read_bytes())==r['source_sha256'];pc=a;order=[]
  asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={e}',d['binary']],text=True)
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==e and [dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[e])))
 for x in s['raw']:q=raw(int(x['address'],16),x['size']);assert q.hex()==x['bytes_hex']and H(q)==x['sha256']
 prior=(P/'c_prior_reviews.txt').read_text('utf8')
 for x in s['dependencies']:
  assert H((R/x['source']).read_bytes())==x['source_sha256']
  if 'review'in x:assert x['review']in prior
 return s,rows
class CPU(vm.VM):
 W,V,V2,V3,VT,G,STR,ED=0x20000,0x21000,0x22000,0x23000,0x24000,0x25000,0x26000,0x27000
 def width(self,x):return 128 if x.startswith('XMMWORD PTR')or x.startswith('xmm')else super().width(x)
 def wr(self,x,v):
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def __init__(self,s):
  super().__init__();self.hooks={};self.seen={};self.result=0xaabbccdd;self.cvar=16.75
  for a,n in[(self.W,0x36c),(self.V,0x300),(self.V2,0x300),(self.V3,0x300),(self.VT,0x244),(self.G,256)]:
   for i in range(n):self.put(a+i,0xa5 if a==self.W else 0,1)
  for x in s['raw']:
   for i,v in enumerate(bytes.fromhex(x['bytes_hex'])):self.put(int(x['address'],16)+i,v,1)
  self.r['ecx']=self.W;self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.VT+0x30,0x900030);self.put(self.VT+0x13c,0x90013c);self.put(0x10223188,self.G);self.put(self.G+0x98,self.STR);self.put(0x10222f50,0x900050);self.put(0x1022682c,vm.bits(55));self.put(0x1022302c,0x90002c)
  for i,v in enumerate([self.V,self.V2,self.V3]):self.put(v+0x20c,self.ED+0x100*i);self.put(v+0xb0,0x12345678)
  self.text(self.STR+0x40,'models/custom_a.mdl');self.text(self.STR+0x80,'models/custom_b.mdl')
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0
  if t==0x10116990:name='precache-model';ev=(name,arg(0),self.string(arg(0)))
  elif t==0x10116a30:name='precache-sound';ev=(name,arg(0),self.string(arg(0)))
  elif t==0x90002c:
   name='cvar';ev=(name,self.string(arg(0)));assert self.fpu_depth==0;self.st0=self.cvar;self.fpu_depth=1;self.fp_pushes+=1
  elif t==0x900030:name='precache-virtual';ev=(name,cx)
  elif t==0x900050:name='setmodel';ev=(name,arg(0),arg(1),self.string(arg(1)))
  elif t==0x1011a030:
   name='bounds';ev=(name,arg(0),tuple(self.get(arg(1)+4*i)for i in range(3)),tuple(self.get(arg(2)+4*i)for i in range(3)))
  elif t in(0x90013c,0x90013d):
   self.last_monsterinit_target=t;name='monsterinit';v=self.get(self.W+4);ev=(name,cx,v,tuple(self.get(v+x)for x in[0x10c,0x108,0x164,0x178,0x17c,0x180]),tuple(self.get(self.W+x)for x in[0x31c,0x208,0x224,0x304]))
  else:raise AssertionError(('unmodeled call',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r['esp']+=pop;self.r.update(eax=self.result,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r['xmm'+str(i)]=(0x7fc01234<<96)|0x7fc01234
 def run(self,pc,stops):
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in('jb','movq','unpcklps','ucomiss','movss','fstp','cvtdq2ps'):
    self.steps+=1;self.trace.append(pc)
    if op=='fstp':
     assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth=0;self.fp_pops+=1
    elif op=='cvtdq2ps':
     a=self.rd(ps[1]);self.wr(ps[0],sum(vm.bits(float(vm.signed((a>>(32*i))&0xffffffff)))<<(32*i)for i in range(4)))
    elif op=='jb':nxt=int(tail,16)if self.c else nxt
    elif op=='movq':self.wr(ps[0],self.rd(ps[1])&((1<<64)-1))
    elif op=='unpcklps':
     a,b=self.rd(ps[0]),self.rd(ps[1]);self.wr(ps[0],(a&0xffffffff)|((b&0xffffffff)<<32)|(((a>>32)&0xffffffff)<<64)|(((b>>32)&0xffffffff)<<96))
    elif op=='movss':
     v=self.rd(ps[1])&0xffffffff
     if ps[0].startswith('xmm')and ps[1].startswith('xmm'):v|=self.rd(ps[0])&~0xffffffff
     self.wr(ps[0],v)
    else:
     a,b=[vm.value(self.rd(p)&0xffffffff)for p in ps];nan=math.isnan(a)or math.isnan(b);self.z=nan or a==b;self.c=nan or a<b;self.p=nan;self.s=self.o=False
    pc=nxt
   else:
    ends={nxt}
    if op.startswith('j'):ends.add(int(tail,16))
    super().run(pc,ends);pc=self.pc
  self.pc=pc;return self
def run():
 s,rows=prepare();cases=steps=0;coverage=set();groups={};retpcs={a for a,t in vm.ins.items()if t=='ret'}
 def go(v,start,group):
  nonlocal cases,steps
  regs={r:v.r[r]for r in['ebp','ebx','esi','edi']};oldesp=v.r['esp'];ret=v.get(oldesp);v.run(start,retpcs);assert v.r['esp']==oldesp and v.get(oldesp)==ret and all(v.r[r]==x for r,x in regs.items());assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops;assert vm.ins[v.pc]=='ret';v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4;assert v.r['esp']==oldesp+4;cases+=1;steps+=v.steps;coverage.update(v.trace);groups[group]=groups.get(group,0)+1
 def eq(a,b):assert a==b or(math.isnan(vm.value(a))and math.isnan(vm.value(b))),(hex(a),hex(b))
 def cint(value):
  f=struct.unpack('<f',struct.pack('<I',vm.bits(value)))[0]
  return -2147483648 if not math.isfinite(f)or f>=2147483648 or f< -2147483648 else math.trunc(f)
 def expected_bounds(scale):
  n=cint(scale);negative=(((-n)&0xffffffff)^0x80000000)-0x80000000
  return tuple(vm.bits(x)for x in[negative,negative,0]),tuple(vm.bits(x)for x in[n,n,72])
 # Resource addressing is 32-bit string_t addition, including signed-looking IDs.
 for custom,result in itertools.product([0,0x40,0xffffffd0],[0,1,0xffffffff]):
  v=CPU(s);v.result=result;v.put(v.V+0xb8,custom)
  if custom==0xffffffd0:v.text((v.STR+custom)&0xffffffff,'models/negative_id.mdl')
  model=0x101baea4 if not custom else(v.STR+custom)&0xffffffff;ptrs=[v.get(a)for a in[0x10212df4,0x10212df0]];go(v,0x10076310,'precache-model-ignored-results');assert v.events==[('precache-model',model,v.string(model))]+[('precache-sound',a,v.string(a))for a in ptrs]
 v=CPU(s);v.put(v.G+0x98,0xffffff00);v.put(v.V+0xb8,0x200);v.text(0x100,'models/wrapped.mdl');go(v,0x10076310,'precache-address-wrap');assert v.events[0][1:]==(0x100,'models/wrapped.mdl')
 for name,table in[('precache-model',0x10212df4),('precache-sound',0x10212df0)]:
  v=CPU(s);v.text(v.STR+0x100,'sound/replaced.wav');v.hooks[name]=lambda q,k,t=table:q.put(t,q.STR+0x100);go(v,0x10076310,'precache-fresh-array');assert any(e[0]=='precache-sound'and e[2]=='sound/replaced.wav'for e in v.events)
 scales=[0.,-0.,.99,-.99,16.75,-16.75,1.999999999,16777217.,2147483520.,2147483647.,-2147483648.,-2147483904.,float('inf'),float('-inf'),float('nan')]
 for value in scales:
  v=CPU(s);v.cvar=value;go(v,0x10076360,'yaw-f32-cvtt');assert v.events==[('cvar','cof_monsterhumanyawspeed')];assert v.get(v.V+0xb0)==vm.bits(float(cint(value)))and v.fp_pushes==1
 # Callback replaces pev: Yaw writes fresh owner, not the pre-call pointer.
 v=CPU(s);v.cvar=-5.99;v.hooks['cvar']=lambda q,k:q.put(q.W+4,q.V2);go(v,0x10076360,'yaw-fresh-pev');assert v.get(v.V2+0xb0)==vm.bits(-5)and v.get(v.V+0xb0)==0x12345678
 for custom,health,skill,scale in itertools.product([0,0x40,0xffffffd0],[0,0x80000000,vm.bits(1),vm.bits(-1),0x7f800000,0xff800000,0x7fc01234],[vm.bits(55),vm.bits(-3),0x7fc03210],scales):
  v=CPU(s);v.cvar=scale;v.put(v.V+0xb8,custom);v.put(v.V+0x164,health);v.put(0x1022682c,skill)
  if custom==0xffffffd0:v.text((v.STR+custom)&0xffffffff,'models/negative_id.mdl')
  go(v,0x100763a0,'spawn-model-health-scale');assert [e[0]for e in v.events]==['precache-virtual','setmodel','cvar','bounds','monsterinit'];model=0x101baea4 if not custom else(v.STR+custom)&0xffffffff;assert v.events[1][1:]==(v.ED,model,v.string(model));assert v.events[2]==('cvar','cof_monsterhumanscale');assert v.events[3][1:]==(v.V,*expected_bounds(scale));expected=skill if vm.value(health)==0 else health;eq(v.get(v.V+0x164),expected);assert v.events[-1][1:3]==(v.W,v.V);assert v.events[-1][3][:2]==(3,4);eq(v.events[-1][3][2],expected);assert v.events[-1][3][3:]==(0,0,vm.bits(28));assert v.events[-1][4]==(247,vm.bits(.5),0,0x340);assert v.get(v.V+0xb0)==0x12345678 and v.fp_pushes==1
 for which in['precache-virtual','setmodel','cvar','bounds']:
  v=CPU(s);v.put(v.V2+0xb8,0x80);v.put(v.V2+0x164,vm.bits(77));v.hooks[which]=lambda q,k:q.put(q.W+4,q.V2);go(v,0x100763a0,'spawn-fresh-pev-'+which)
  if which=='precache-virtual':assert v.events[1][1:]==(v.ED+0x100,v.STR+0x80,'models/custom_b.mdl')
  assert v.events[3][1]==(v.V if which=='bounds'else v.V2);assert v.events[-1][2]==v.V2 and v.events[-1][3][2]==vm.bits(77)and v.get(v.V+0x108)==0
 v=CPU(s);v.hooks['precache-virtual']=lambda q,k:(q.put(q.W+4,q.V2),q.put(q.V2+0xb8,0x40),q.put(q.G+0x98,q.STR+0x40));go(v,0x100763a0,'spawn-fresh-stringbase');assert v.events[1][2:]==(v.STR+0x80,'models/custom_b.mdl')
 v=CPU(s);v.hooks['bounds']=lambda q,k:(q.put(0x1022682c,vm.bits(123)),q.put(q.VT+0x13c,0x90013d));go(v,0x100763a0,'spawn-fresh-health-and-vslot');assert v.get(v.V+0x164)==vm.bits(123)and v.last_monsterinit_target==0x90013d
 v=CPU(s);v.hooks['monsterinit']=lambda q,k:(q.put(q.W+0x224,0x12345678),q.put(q.W+4,q.V3),q.put(q.V3+0x164,vm.bits(-27)));go(v,0x100763a0,'spawn-last-callback');assert v.get(v.W+0x224)==0x12345678 and v.get(v.W+4)==v.V3 and v.get(v.V3+0x164)==vm.bits(-27)
 for sp in[0x8000,0x8004,0x8008,0x800c]:
  v=CPU(s);v.r['esp']=sp;v.put(sp,0x1234abcd);go(v,0x100763a0,'spawn-stack-realignment')
 assert coverage==set(vm.ins)and len(coverage)==118
 return dict(result='PASS',target_executed=False,primary_bodies=3,primary_bytes=sum(r['bytes']for r in rows),cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[],groups=groups,vm_sha256=H(VP.read_bytes()),script_sha256=H(Path(__file__).read_bytes()),limits=['Finite decoded instruction cases, not exhaustive state/path equivalence.','Resource/model engine operations, CVarGetFloat, bounds helper, virtual Precache and MonsterInit are explicit mocks.','Ordinary masked FP round-nearest only; no real DLL execution, resources or gameplay parity.'])
if __name__=='__main__':print(json.dumps(run(),indent=2))
