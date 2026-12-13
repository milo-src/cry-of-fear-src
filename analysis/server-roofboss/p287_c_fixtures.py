"""Bounded decoded lifecycle instructions; explicit external mocks, no DLL execution."""
from pathlib import Path
import json,struct,hashlib,subprocess,re,shutil,importlib.util,itertools,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('roof_lifecycle_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
def prepare():
 d=json.loads((P/'p287_c.json').read_text('utf8'));b=Path(d['binary']).read_bytes();H=lambda q:hashlib.sha256(q).hexdigest();assert H(b)==d['binary_sha256'];pe=int.from_bytes(b[60:64],'little');o=pe+24;ss=o+int.from_bytes(b[pe+20:pe+22],'little');base=int.from_bytes(b[o+28:o+32],'little');secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[pe+6:pe+8],'little'))]
 def raw(a,n):
  for _,_,v,s,p in secs:
   k=a-base-v
   if 0<=k and k+n<=s:return b[p+k:p+k+n]
  raise AssertionError((a,n))
 for r in d['raw']:assert raw(int(r['address'],16),r['bytes']).hex()==r['bytes_hex']and H(raw(int(r['address'],16),r['bytes']))==r['sha256']
 for r in d['ranges']+d['dependencies']:assert H((ROOT/r.get('source',r.get('path'))).read_bytes())==r.get('source_sha256',r.get('sha256'))
 cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
 for r in d['dependencies']:
  if 'catalog_review'in r:assert r['catalog_review']in cat
 vm.ins.clear();vm.nextpc.clear();ends={}
 for r in d['ranges']:
  a,z=int(r['entry'],16),int(r['end_exclusive'],16);assert raw(a,z-a).hex()==r['native_hex']and H(raw(a,z-a))==r['native_sha256'];s=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',d['binary']],text=True);pc=a;order=[]
  for l in s.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',l)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==z and [dict(address=hex(a),instruction=vm.ins[a])for a in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[z])));ends[a]={x for x in order if vm.ins[x]=='ret'}
 for r in d['points']:assert vm.ins[int(r['address'],16)]==r['instruction']
 return d,ends
class CPU(vm.VM):
 M,V,V2,VT,G,G2=0x30000,0x31000,0x32000,0x33000,0x34000,0x35000
 def __init__(self,data,ends,kind='boss'):
  super().__init__();self.ends=ends;self.r['ecx']=self.M;self.cvars=[0.,0.,0.];self.rng=0;self.hooks={};self.seen={};self.precache={'boss':0x10069550,'head':0x100695e0,'target':0x10069530}[kind];self.init_snapshot=None;self.model_result=31;self.sound_result=37
  for a,n in[(self.M,0x3a0),(self.V,0x240),(self.V2,0x240),(self.VT,0x240),(self.G,0xa0),(self.G2,0xa0)]:
   for i in range(n):self.put(a+i,0xa5,1)
  for row in data['raw']:
   for i,x in enumerate(bytes.fromhex(row['bytes_hex'])):self.put(int(row['address'],16)+i,x,1)
  self.put(self.M,self.VT);self.put(self.M+4,self.V);self.put(self.VT+0x30,self.precache);self.put(self.VT+0x13c,0x100c0200)
  for v in[self.V,self.V2]:self.put(v+0x20c,v+0x800);self.put(v+0x1a4,0);self.put(v+0x1a8,0x123400);self.put(v+0x10,vm.bits(17.75))
  self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(100));self.put(0x10226794,vm.bits(123.25));self.put(0x10226798,vm.bits(9.5));self.put(0x1022679c,vm.bits(27.75))
  for i in range(3):self.put(0x10222f34+4*i,vm.bits(0))
  for a in[0x10222f50,0x1022302c,0x102230b0]:self.put(a,a-0x10000000)
  self.put(0x8004,0x12345678)
 def vector(self,a):return tuple(self.get(a+4*i)for i in range(3))
 def object_snapshot(self):return {a:self.get(a)for base,n in[(self.M,0x3a0),(self.V,0x240)]for a in range(base,base+n,4)}
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];res=0xaabbccdd
  if target==self.precache:
   assert cx==self.M;self.events.append(('virtual_precache',hex(target)));old=self.r['esp'];self.invoke(target,self.ends[target]);self.trace.append(self.pc);self.steps+=1;assert self.r['esp']==old;return
  if target==0x22302c:
   name='cvar';assert arg(0)==0x101b7d84;resval=self.cvars.pop(0);assert self.fpu_depth==0;self.st0=resval;self.fpu_depth=1;self.fp_pushes+=1;ev=(name,'sv_joebiden',vm.bits(resval))
  elif target==0x2230b0:name='random';ev=(name,arg(0),arg(1));res=self.rng&0xffffffff
  elif target in[0x10116990,0x10116a30,0x10119790]:
   name={0x10116990:'model_precache',0x10116a30:'sound_precache',0x10119790:'precache_other'}[target];ev=(name,self.string(arg(0)));res=self.model_result if target==0x10116990 else self.sound_result
  elif target==0x100fc9f0:name='emit';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif target==0x222f50:name='setmodel';ev=(name,arg(0),self.string(arg(1)))
  elif target==0x1011a030:name='bounds';ev=(name,arg(0),self.vector(arg(1)),self.vector(arg(2)),arg(1)==arg(2))
  elif target==0x100c0200:
   name='init';assert cx==self.M;self.init_snapshot=self.object_snapshot();ev=(name,cx)
  elif target==0x1000e9e0:name='reset_sequence';assert cx==self.M;self.init_snapshot=self.object_snapshot();ev=(name,cx)
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r[f'xmm{i}']=0x7fa5a5a5
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['addsd','cvtpd2ps','movq','unpcklps','cmovp','fstp']:
    self.trace.append(pc);self.steps+=1
    if op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='movq':self.wr(ps[0],self.rd(ps[1]))
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='cmovp':
     if self.p:self.wr(ps[0],self.rd(ps[1]))
    else:assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth=0;self.fp_pops+=1
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self
def run():
 data,ends=prepare();cases=steps=0;coverage=set();kinds={}
 def go(v,a):
  nonlocal cases,steps
  old={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.run(a,ends[a]);assert old=={r:v.r[r]for r in old};assert v.get(v.r['esp'])==0xdeadbeef and v.get(0x8004)==0x12345678;assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops;coverage.update(v.trace);coverage.add(v.pc);cases+=1;steps+=v.steps+1;kinds[hex(a)]=kinds.get(hex(a),0)+1
 def unchanged(v,before,expected):
  now=v.object_snapshot();want=dict(before);want.update(expected);assert now==want,[(hex(k),hex(now[k]),hex(want[k]))for k in now if now[k]!=want[k]]
 def alt(x):return vm.f32(x)!=0
 def trunc(x):
  x=vm.f32(x);return (0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))&0xffffffff
 def eq(a,b):assert a==vm.bits(b)or(math.isnan(vm.value(a))and math.isnan(b))
 bosslist=[('model_precache','models/carcassboss.mdl'),('precache_other','roofboss_head')]+[('sound_precache','roofboss/'+s+'.wav')for s in['rb_attack1','rb_attack2','rb_death','rb_headshoot','rb_hurt1','rb_hurt2','rb_hurt3','rb_mouthidle1','rb_mouthidle2','rb_stomclose','rb_stomopen']]
 for rng in[-2147483648,-1,0,1,2,3,2147483647,0xffffffff]:
  v=CPU(data,ends);v.rng=rng;b=v.object_snapshot();go(v,0x100694a0);expect=[('random',0,2)]
  if rng in[0,1,2]:expect += [('emit',v.V+0x800,4,f'roofboss/rb_hurt{rng+1}.wav',vm.bits(1),0,0,100)]
  assert v.events==expect;unchanged(v,b,{})
 for change in[False,True]:
  v=CPU(data,ends);b=v.object_snapshot()
  if change:v.hooks['emit']=lambda s,n:s.put(s.M+4,s.V2)if n==1 else None
  go(v,0x10068750);assert v.events==[('emit',v.V+0x800,4,'roofboss/rb_death.wav',vm.bits(1),0,0,100),('emit',(v.V2 if change else v.V)+0x800,2,'common/null.wav',vm.bits(1),0,0,100)];unchanged(v,b,{v.M+4:v.V2}if change else{})
 for flag in[0,1,2,3,255,256,257,0x80000000]:
  for a in[0x10069530,0x100697b0]:
   v=CPU(data,ends,'target');v.put(v.V+0x1a4,flag);b=v.object_snapshot();go(v,a);ev=[];changes={}
   if a==0x100697b0:changes={v.V+0x10c:0,v.V+0x170:vm.bits(50)}
   if flag&1:
    ev=[('model_precache','sprites/null.spr')]
    if a==0x100697b0:ev += [('setmodel',v.V+0x800,'sprites/null.spr'),('bounds',v.V,(0,0,0),(0,0,0),True)]
   assert v.events==ev;unchanged(v,b,changes)
 # Mutable shared vector: target forwards its address, does not synthesize zero bounds.
 v=CPU(data,ends,'target');v.put(v.V+0x1a4,1)
 for i,x in enumerate([1.,-2.,3.]):v.put(0x10222f34+4*i,vm.bits(x))
 go(v,0x100697b0);assert v.events[-1]==('bounds',v.V,tuple(map(vm.bits,[1,-2,3])),tuple(map(vm.bits,[1,-2,3])),True)
 for failure in[False,True]:
  v=CPU(data,ends);b=v.object_snapshot();v.model_result=0 if failure else 31;v.sound_result=0 if failure else 37;go(v,0x10069550);assert v.events==bosslist;unchanged(v,b,{})
 cvars=[0.,-0.,1.,-2.,math.nan,math.inf,-math.inf,1e-50]
 for first,second in itertools.product(cvars,repeat=2):
  v=CPU(data,ends,'head');v.cvars=[first,second];b=v.object_snapshot();go(v,0x100695e0)
  assert [e[0]for e in v.events]==['cvar','model_precache','sound_precache','cvar','sound_precache'];assert v.events[1]==('model_precache','models/biden_box.mdl'if alt(first)else'models/hookedhead.mdl');assert v.events[2]==('sound_precache','roofboss/rb_headdeath.wav');assert v.events[4]==('sound_precache','roofboss/milkme.wav'if alt(second)else'roofboss/rb_headhit.wav');unchanged(v,b,{})
 for c,z,flags in itertools.product(cvars,[-17.9,-0.,17.9,2147483520.,2147483648.,-2147483648.,-2147483904.,math.nan,math.inf],[0,0x123400,0xffffffff]):
  v=CPU(data,ends);v.cvars=[c];v.put(v.V+0x10,vm.bits(z));v.put(v.V+0x1a8,flags);b=v.object_snapshot();go(v,0x10069810)
  assert v.events[:14]==[('virtual_precache','0x10069550')]+bosslist;assert v.events[14:16]==[('setmodel',v.V+0x800,'models/carcassboss.mdl'),('bounds',v.V,tuple(map(vm.bits,[-12,-12,0])),tuple(map(vm.bits,[12,12,72])),False)];assert [e[0]for e in v.events[16:]]==['cvar','init']
  changes={v.V+0x10c:3,v.V+0x108:5,v.V+0x1a8:flags|1,v.M+0x31c:247,v.V+0x164:vm.bits(123.25),v.V+0x178:0,v.V+0x17c:0,v.V+0x180:vm.bits(-2),v.M+0x208:0xbf333333,v.M+0x224:0,v.V+0x160:101,v.M+0x368:trunc(z)}
  if alt(c):changes.update({v.V+0x14c:5,v.V+0x150:0})
  unchanged(v,b,changes);assert v.init_snapshot[v.M+0x368]==0xa5a5a5a5
 for first,second,third in itertools.product(cvars,repeat=3):
  v=CPU(data,ends,'head');v.cvars=[first,second,third];b=v.object_snapshot();go(v,0x10069950)
  assert [e[0]for e in v.events]==['virtual_precache','cvar','model_precache','sound_precache','cvar','sound_precache','cvar','setmodel','bounds','reset_sequence'];assert v.events[2][1]==('models/biden_box.mdl'if alt(first)else'models/hookedhead.mdl');assert v.events[5][1]==('roofboss/milkme.wav'if alt(second)else'roofboss/rb_headhit.wav');assert v.events[7]==('setmodel',v.V+0x800,'models/biden_box.mdl'if alt(third)else'models/hookedhead.mdl');assert v.events[8]==('bounds',v.V,(0,0,0),tuple(map(vm.bits,[33,41,13])),False)
  unchanged(v,b,{v.V+0x108:5,v.V+0x10c:2,v.V+0x170:vm.bits(2),v.V+0x1a8:0x123420,v.V+0x164:vm.bits(27.75),v.M+0x208:0x3f666666,v.M+0x36c:vm.bits(400),v.M+0x31c:247,v.M+0x368:vm.bits(15),v.M+0x7c:0x100687c0,v.M+0x78:0x10069af0,v.V+0x160:101,v.V+0x1e4:vm.bits(9.5),v.V+0x104:vm.bits(10.1)})
 # No health/damage finite/clamp filter; clocks use two independent loads and double constants.
 for x in[-math.inf,-100.,-0.,0.,0.1,10.,16777216.,math.inf,math.nan]:
  v=CPU(data,ends,'head');v.put(v.G,vm.bits(x));v.put(0x1022679c,vm.bits(x));v.put(0x10226798,vm.bits(x));v.hooks['bounds']=lambda s,n:s.put(0x10223188,s.G2);go(v,0x10069950);eq(v.get(v.M+0x368),float(vm.f32(x))+5);eq(v.get(v.V+0x164),x);eq(v.get(v.V+0x1e4),x);assert v.get(v.V+0x104)==vm.bits(100.1)
 # Reentrant callback witnesses: fresh pev/origin reads and no post-callback rollback.
 v=CPU(data,ends);v.hooks['init']=lambda s,n:(s.put(s.M+4,s.V2),s.put(s.V2+0x10,vm.bits(-28.9)));go(v,0x10069810);assert v.get(v.M+0x368)==0xffffffe4
 v=CPU(data,ends);v.hooks['setmodel']=lambda s,n:s.put(s.M+4,s.V2);go(v,0x10069810);assert v.events[15][1]==v.V2 and v.get(v.V2+0x164)==vm.bits(123.25)and v.get(v.V+0x164)==0xa5a5a5a5
 v=CPU(data,ends,'head');v.hooks['cvar']=lambda s,n:s.put(s.M+4,s.V2)if n==3 else None;go(v,0x10069950);assert v.events[7][1]==v.V2+0x800 and v.events[8][1]==v.V2 and v.get(v.V2+0x1e4)==vm.bits(9.5)
 v=CPU(data,ends,'head');v.hooks['reset_sequence']=lambda s,n:s.put(s.V+0x104,vm.bits(99));go(v,0x10069950);assert v.get(v.V+0x104)==vm.bits(99)
 # ABI wrappers ignore failure results; own callbacks remain installed.
 v=CPU(data,ends,'head');v.model_result=v.sound_result=0;go(v,0x10069950);assert v.get(v.M+0x78)==0x10069af0
 missing=sorted(set(vm.ins)-coverage);assert not missing,[hex(a)for a in missing]
 return dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[],cases_by_entry=kinds,external_calls='Explicit mocks; only virtual Precache invokes decoded selected body',target_executed=False)
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
