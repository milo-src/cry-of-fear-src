"""PASS282 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('switchblade_282_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10079560:0x1007968a,0x10079990:0x10079e9e,0x1007a440:0x1007a4bc}
TABLES={0x101a1e48:[0,0x3fe00000],0x101a9724:[0x40a00000]}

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


class VM(vm.VM):
 W,V,P,PV,P2,PV2,G,S,VT,PVT=0x30000,0x40000,0x50000,0x60000,0x51000,0x61000,0x70000,0x90000,0xa0000,0xb0000
 def __init__(self):
  super().__init__();self.jump=0;self.duration=2.;self.hooks={};self.rng=[];self.durations={}
  for a,n in[(self.W,0x300),(self.V,0x300),(self.P,0x400),(self.PV,0x300),(self.P2,0x400),(self.PV2,0x300)]:
   for i in range(n):self.put(a+i,0,1)
  for a,b in[(self.W,self.VT),(self.W+4,self.V),(self.W+0x160,self.P),(self.P,self.PVT),(self.P+4,self.PV),(self.P2,self.PVT),(self.P2+4,self.PV2),(self.V+0x20c,0x80000),(self.PV+0x21c,42),(self.PV2+0x21c,77),(0x10223188,self.G),(self.G,vm.bits(10)),(self.W+0x1cc,vm.bits(9)),(self.W+0x1d0,vm.bits(9)),(self.W+0x1d8,vm.bits(9)),(self.W+0x12c,vm.bits(9)),(self.VT+0x198,0x771198),(self.VT+0x19c,0x77119c),(0x10223070,0x773070),(0x102230b0,0x7730b0),(self.P+0x1f08,0),(self.P2+0x1f08,0)]:self.put(a,b)
  for a,items in TABLES.items():
   for i,x in enumerate(items):self.put(a+4*i,x)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)|set(vm.nextpc.values())
  while pc not in stops:
   assert self.steps<20000
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in('jb','mulsd','addsd','cvtpd2ps','fadd','ucomisd','sqrtsd','sete'):
    self.steps+=1;self.trace.append(pc)
    if op=='jb':nxt=int(tail,16)if self.c else nxt
    elif op=='sete':self.wr(tail,int(self.z))
    elif op in('mulsd','addsd'):
     x,y=vm.doublevalue(self.rd(ps[0])),vm.doublevalue(self.rd(ps[1]));self.wr(ps[0],vm.doublebits(x*y if op=='mulsd'else x+y))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='fadd':assert self.fpu_depth==1;self.st0+=vm.value(self.rd(tail))
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    elif op=='ucomisd':
     x,y=[vm.doublevalue(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    pc=nxt
   else:
    super().run(pc,allpcs-{pc})
    if op=='fstp':assert self.fpu_depth==1;self.fpu_depth=0;self.fp_pops+=1
    pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0x12345678;pop=0;name=''
  if target==0x100f5da0:
   name='jump';result=self.jump;self.events.append((name,self.r['ecx']))
  elif target==0x771198:
   assert self.r['ecx']==self.W and(arg(1),arg(2))==(1,0);name='anim';self.events.append((name,arg(0),self.get(self.W+0x128)));pop=12
  elif target==0x773070:
   name='model';self.events.append((name,arg(0)));assert arg(0)==self.get(self.get(self.W+4)+0x20c);result=0x83000
  elif target==0x1000f390:
   name='duration';assert arg(0)==0x83000;self.events.append((name,arg(0),arg(1)));assert self.fpu_depth==0;self.st0=vm.value(vm.bits(self.durations.get(arg(1),self.duration)));self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x77119c:
   assert self.r['ecx']==self.W;name='body';self.events.append((name,arg(0),arg(1),self.get(self.V+0x114)));assert arg(0)==self.get(self.W+0x160)and arg(1)==self.get(self.V+0x114);pop=8
  elif target==0x7730b0:
   name='rng';self.events.append((name,arg(0),arg(1)));assert arg(0)==0 and arg(1)in(599,2);assert self.rng;result=self.rng.pop(0)&0xffffffff
  elif target==0x1011ab20:
   name='clock';self.events.append((name,));assert self.fpu_depth==0;self.st0=vm.value(self.get(self.get(0x10223188)));self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x1011d560:
   name='baseframe';assert self.r['ecx']==self.W;self.events.append((name,));result=0xfed98765
  else:raise AssertionError(('unmodeled external',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=pop;self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd


def run():
 hashes=prepare();cases=steps=0;covered=set();counts={hex(a):0 for a in BOUNDS}
 def go(entry,v):
  nonlocal cases,steps
  v.r['ecx']=v.W;before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.put(0x8004,0xfedcba98)
  ret={pc for pc in vm.ins if entry<=pc<BOUNDS[entry]and vm.ins[pc].startswith('ret')};v.run(entry,ret)
  assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004)==0xfedcba98
  assert vm.ins[v.pc]=='ret';v.return_ip=v.get(v.r['esp']);v.r['esp']+=4;assert v.return_ip==0xdeadbeef and v.r['esp']==0x8004
  assert v.fpu_depth==0 and not v.rng;counts[hex(entry)]+=1;cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 anims=lambda v:[x[1]for x in v.events if x[0]=='anim']
 durations=lambda v:[x[2]for x in v.events if x[0]=='duration']
 # Full independent bucket edges, current tracker and actual body combinations.
 for blood,tracker,body in itertools.product([-2147483648,-1,0,1,2,5,6,8,9,2147483647],[0,1,2,3,7],[0,1,2,3,7]):
  v=VM();v.put(v.P+0x1f08,blood&0xffffffff);v.put(v.W+0x1f8,tracker);v.put(v.V+0x114,body);v.put(v.W+0x1f0,1);v=go(0x10079990,v);bucket=0 if blood<2 else 1 if blood<=5 else 2 if blood<=8 else 3
  assert v.get(v.W+0x1f8)==bucket and v.get(v.V+0x114)==bucket
  assert[x for x in v.events if x[0]=='body']==([('body',v.P,bucket,bucket)]if bucket!=body else[])
 # States, gates, mode and velocity: no substitution by another weapon's frame.
 for state,jump,speed,flag,mode,deadline,reload in itertools.product([0,1,2,5,7],[0,1],[0.,3.,float('nan')],[0,0x40000],[0,1],[9.,10.,float('nan')],[0,1]):
  v=VM();v.jump=jump;v.put(v.W+0x128,state);v.put(v.W+0x1f0,reload);v.put(v.W+0x204,mode,1);v.put(v.W+0x1cc,vm.bits(deadline));v.put(v.PV+0x20,vm.bits(speed));v.put(v.PV+0x1a8,flag);v=go(0x10079990,v)
  expected=[];ds=[];outstate=0 if state==2 and not reload else state;started=stopped=False
  if not reload and outstate!=2 and deadline<10:
   if jump and outstate==0:
    if not mode:expected.append(10)
    ds.append(13 if mode else 10);outstate=5
   elif not jump and outstate==5:expected.append(15 if mode else 12);ds.append(15 if mode else 12);outstate=0
   if speed>0 and flag and outstate not in(1,5):expected.append(13 if mode else 10);ds.append(13 if mode else 10);outstate=1;started=True
   elif speed>0 and flag and outstate==1:expected.append(14 if mode else 11);ds.append(14 if mode else 11)
   if outstate==1 and(not flag or speed<=0):expected.append(15 if mode else 12);ds.append(11);outstate=0;stopped=True
  assert anims(v)==expected and durations(v)==ds,(state,jump,speed,flag,mode,deadline,reload,anims(v),durations(v),expected,ds)
  assert v.get(v.W+0x128)==outstate and v.events[-1]==('baseframe',)and v.r['eax']==0xfed98765
  assert v.get(v.W+0x1d0)==vm.bits(9)
  if started:assert[v.get(v.W+o)for o in[0x1cc,0x12c]]==[vm.bits(11),vm.bits(12)]
  if stopped:assert[v.get(v.W+o)for o in[0x1cc,0x1d8,0x12c]]==[vm.bits(12),vm.bits(12),vm.bits(9)]
 # body callback is earlier than speed/jump gates and can swap owner/state/reload/time.
 v=VM();v.put(v.P+0x1f08,9);v.jump=1;v.hooks['body']=lambda s:s.put(s.W+0x160,s.P2);v=go(0x10079990,v);assert ('jump',v.P2)in v.events and durations(v)==[10]
 v=VM();v.put(v.P+0x1f08,9);v.hooks['body']=lambda s:s.put(s.W+0x1f0,1);v=go(0x10079990,v);assert[x[0]for x in v.events]==['body','baseframe']
 # No loop velocity recompute; changed player velocity after jump getter leaves initial speed active.
 for replacement in[0.,float('nan'),4.]:
  v=VM();v.put(v.W+0x128,1);v.put(v.PV+0x20,vm.bits(3));v.put(v.PV+0x1a8,0x40000);v.hooks['jump']=lambda s,x=replacement:s.put(s.PV+0x20,vm.bits(x));v=go(0x10079990,v);assert anims(v)==[11]
 # Mode selected per block, remains fixed through callbacks inside that block.
 for initial in[0,1]:
  for state,jump,speed,flag,expectedanim,expectedduration in[(0,1,0.,0,[]if initial else[10],[13 if initial else 10]),(5,0,0.,0,[15 if initial else 12],[15 if initial else 12]),(0,0,3.,0x40000,[13 if initial else 10],[13 if initial else 10]),(1,0,3.,0x40000,[14 if initial else 11],[14 if initial else 11]),(1,0,0.,0,[15 if initial else 12],[11])]:
   v=VM();v.jump=jump;v.put(v.W+0x128,state);v.put(v.W+0x204,initial,1);v.put(v.PV+0x20,vm.bits(speed));v.put(v.PV+0x1a8,flag)
   v.hooks['anim']=lambda s:s.put(s.W+0x204,1-s.get(s.W+0x204,1),1);v.hooks['model']=lambda s:(s.put(s.W+0x204,1-initial,1),s.put(s.PV+0x21c,99));v=go(0x10079990,v);assert anims(v)==expectedanim and durations(v)==expectedduration
 # Stop always duration11, despite mode-dependent visual clip.
 for mode in[0,1]:
  v=VM();v.put(v.W+0x128,1);v.put(v.W+0x204,mode,1);v.durations={11:3.,12:100.,15:200.};v=go(0x10079990,v);assert v.get(v.W+0x1cc)==vm.bits(13)and v.get(v.W+0x1d8)==vm.bits(13)
 # Mode changes affect later block in same invocation; negative duration permits loop.
 v=VM();v.put(v.W+0x128,5);v.put(v.PV+0x20,vm.bits(3));v.put(v.PV+0x1a8,0x40000);v.hooks['duration']=lambda s:s.put(s.W+0x204,1,1);v=go(0x10079990,v);assert anims(v)==[12,13]and durations(v)==[12,13]
 for duration in[-1.,0.,float('nan'),float('inf')]:
  v=VM();v.duration=duration;v.put(v.PV+0x20,vm.bits(3));v.put(v.PV+0x1a8,0x40000);v=go(0x10079990,v);assert anims(v)==([10,11]if duration<0 else[10])
 # Deadline guard and no own suicide/iron gate in frame.
 for deadline in[9.,10.,11.,float('nan')]:
  v=VM();v.put(v.W+0x128,1);v.put(v.W+0x12c,vm.bits(deadline));v=go(0x10079990,v);assert anims(v)==([12]if deadline<10 else[])
 for off in[0x140,0x178,0x1d4]:
  v=VM();v.jump=1;v.put(v.W+off,0x7f800000);v=go(0x10079990,v);assert anims(v)==[10]
 # Fidget timer/state gates: RNG never happens until all gate checks pass.
 for primary,secondary,idle,state,suicide in itertools.product([9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[0,1],[0,1]):
  v=VM();v.put(v.W+0x1cc,vm.bits(primary));v.put(v.W+0x1d0,vm.bits(secondary));v.put(v.W+0x1d8,vm.bits(idle));v.put(v.W+0x128,state);v.put(v.W+0x140,suicide);allowed=not(primary>10 or secondary>10 or idle>10 or state or suicide)
  if allowed:v.rng=[0]
  v=go(0x10079560,v);assert v.events==([('rng',0,599)]if allowed else[])
 for first,iron,mode,second in itertools.product([0,49,50,51,599],[0,1],[0,1],[0,1,2,3,-1]):
  v=VM();v.put(v.W+0x178,iron,1);v.put(v.W+0x204,mode,1);v.rng=[first]+([second]if first==50 and not iron else[]);v=go(0x10079560,v)
  expected=[(23 if mode else 20)+second]if first==50 and not iron and second in[0,1,2]else[];assert anims(v)==expected
  assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d8]]==[vm.bits(9)]*3
 # RNG callback changes are read only at actual native stages.
 v=VM();v.rng=[50];v.hooks['rng']=lambda s:s.put(s.W+0x178,1,1);v=go(0x10079560,v);assert anims(v)==[]
 for mode in[0,1]:
  v=VM();v.put(v.W+0x204,mode,1);v.rng=[50,2]
  def change(s):
   if len(s.rng)==0:s.put(s.W+0x204,1-mode,1)
  v.hooks['rng']=change;v=go(0x10079560,v);assert anims(v)==[25 if mode else 22]
 # Idle constant5, no duration call, two clocks, future-only gates.
 for idle,primary,secondary,state,mode in itertools.product([9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[0,1,2],[0,1]):
  v=VM();v.put(v.W+0x1d8,vm.bits(idle));v.put(v.W+0x1cc,vm.bits(primary));v.put(v.W+0x1d0,vm.bits(secondary));v.put(v.W+0x128,state);v.put(v.W+0x204,mode,1);v=go(0x1007a440,v);allowed=not(idle>10 or primary>10 or secondary>10 or state)
  assert anims(v)==([5 if mode else 0]if allowed else[])and durations(v)==[]
  if allowed:assert v.get(v.W+0x1d8)==vm.bits(15)
  assert v.get(v.W+0x1cc)==vm.bits(primary)and v.get(v.W+0x1d0)==vm.bits(secondary)
 for off in[0x1f0,0x140,0x178,0x1d4]:
  v=VM();v.put(v.W+off,0x7f800000);v=go(0x1007a440,v);assert anims(v)==[0]
 v=VM();v.hooks['anim']=lambda s:s.put(s.G,vm.bits(20));v=go(0x1007a440,v);assert v.get(v.W+0x1d8)==vm.bits(25)
 v=VM();v.hooks['clock']=lambda s:s.put(s.W+0x1d8,vm.bits(11));v=go(0x1007a440,v);assert anims(v)==[]
 uncovered=set(vm.ins)-covered
 assert uncovered=={0x10079a95},[hex(x)for x in sorted(uncovered)]
 return {'result':'PASS','target_executed':False,'cases':cases,'steps':steps,'covered_instructions':len(covered),'total_instructions':len(vm.ins),'uncovered':[hex(x)for x in sorted(uncovered)],'cases_per_body':counts,'native_sha256':hashes,'scope':'Bounded decoded original native instruction model, explicit external mocks; ordered-negative CRTsqrt call static-only; no runtime parity'}
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False))
