"""PASS277 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('flashlight277_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1003f850:0x1003fc5b,0x1003fd30:0x1003ff0d,0x1003ff10:0x10040006,0x10040210:0x100402a0}
TABLES={0x101a1370:[0],0x101a1390:[0x3f800000],0x101a9728:[0x42000000],0x101a1e48:[0,0x3fe00000]}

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
  super().__init__();self.jump=0;self.duration=2.;self.line=vm.bits(1);self.hull=vm.bits(1);self.hit=0;self.offset=0;self.private=0;self.hooks={}
  for a,n in[(self.W,0x300),(self.V,0x300),(self.P,0x400),(self.PV,0x300),(self.P2,0x400),(self.PV2,0x300)]:
   for i in range(n):self.put(a+i,0,1)
  for a,b in[(self.W,self.VT),(self.W+4,self.V),(self.W+0x160,self.P),(self.P,self.PVT),(self.P+4,self.PV),(self.P2,self.PVT),(self.P2+4,self.PV2),(self.V+0x20c,0x80000),(self.PV+0x20c,0x81000),(self.PV2+0x20c,0x82000),(self.PV+0x21c,42),(self.PV2+0x21c,77),(0x10223188,self.G),(self.G,vm.bits(10)),(self.G+0x98,self.S),(self.G+0x28,vm.bits(1)),(self.G+0x2c,vm.bits(-.5)),(self.G+0x30,vm.bits(.25)),(self.W+0x1cc,vm.bits(9)),(self.W+0x1d0,vm.bits(9)),(self.W+0x1d8,vm.bits(9)),(self.W+0x12c,vm.bits(9))]:self.put(a,b)
  for cell,target in [(self.VT+0x198,0x771198),(self.VT+0x30,0x771030),(self.PVT+8,0x772008),(self.PVT+0x228,0x772228),(0x10223070,0x773070),(0x1022305c,0x77305c),(0x10222f50,0x772f50)]:self.put(cell,target)
  for a,items in TABLES.items():
   for i,x in enumerate(items):self.put(a+4*i,x)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)|set(vm.nextpc.values())
  while pc not in stops:
   assert self.steps<20000
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in('jb','mulsd','addsd','cvtpd2ps','fadd','ucomisd','sqrtsd'):
    self.steps+=1;self.trace.append(pc)
    if op=='jb':nxt=int(tail,16)if self.c else nxt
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
   assert self.r['ecx']==self.P;name='jump';result=self.jump;self.events.append((name,self.r['ecx']))
  elif target==0x771198:
   assert self.r['ecx']==self.W and(arg(1),arg(2))==(1,0);name='anim';self.events.append((name,arg(0),self.get(self.W+0x128)));pop=12
  elif target==0x773070:
   name='model';self.events.append((name,arg(0),arg(1)));assert arg(0)==self.get(self.get(self.W+4)+0x20c);result=0x83000
  elif target==0x1000f390:
   name='duration';assert arg(0)==0x83000;self.events.append((name,arg(0),arg(1)));assert self.fpu_depth==0;self.st0=self.duration;self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x1011d560:
   name='baseframe';assert self.r['ecx']==self.W;self.events.append((name,));result=0xfed98765
  elif target==0x772008:
   name='schedule';assert self.r['ecx']==self.get(self.W+0x160)and arg(0)==0x3e99999a;self.events.append((name,self.r['ecx'],arg(0)));pop=4
  elif target==0x100ea240:
   name='playeranim';assert self.r['ecx']==self.get(self.W+0x160)and(arg(0),arg(1))==(0x101af184,0);assert self.get(self.r['ecx']+0x78)==0x100f9790;self.events.append((name,self.r['ecx']));pop=8
  elif target==0x10119320:
   name='vectors';assert arg(0)==self.get(self.get(self.W+0x160)+4)+0x74;self.events.append((name,arg(0)))
  elif target==0x772228:
   name='origin';assert self.r['ecx']==self.get(self.W+0x160);self.events.append((name,self.r['ecx']));self.start=arg(0)
   for i,x in enumerate([2.,-3.,4.]):self.put(arg(0)+4*i,vm.bits(x))
   pop=4
  elif target in(0x1011a800,0x1011a7e0):
   hull=target==0x1011a7e0;name='hull'if hull else'line';assert arg(0)==self.start and arg(2)==0
   if hull:assert arg(3)==3
   assert arg(4 if hull else 3)==self.get(self.get(self.get(self.W+0x160)+4)+0x20c)
   start=[vm.value(self.get(arg(0)+i*4))for i in range(3)];end=[vm.value(self.get(arg(1)+i*4))for i in range(3)]
   assert start==[2.,-3.,4.]and end==[34.,-19.,12.];self.events.append((name,*start,*end))
   tr=arg(5 if hull else 4);self.put(tr+0x10,self.hull if hull else self.line);self.put(tr+0x30,self.hit)
  elif target==0x77305c:
   name='offset';assert arg(0)==0;self.events.append((name,0));result=self.offset
  elif target==0x771030:
   name='precache';assert self.r['ecx']==self.W;assert self.get(self.get(self.W+4))==(0x101af494-self.get(self.G+0x98))&0xffffffff;self.events.append((name,))
  elif target==0x772f50:
   name='setmodel';self.events.append((name,arg(0),arg(1)));assert arg(0)==self.get(self.get(self.W+4)+0x20c)
  elif target==0x100dfea0:
   name='forward';assert self.r['ecx']==self.get(self.W+0x160)and arg(1)==0x3db27eb6;self.events.append((name,self.r['ecx']))
   for i in range(3):self.put(arg(0)+4*i,self.get(self.G+0x28+4*i))
   pop=8
  else:raise AssertionError(('unmodeled external',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=pop;self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 import math
 hashes=prepare();cases=steps=0;covered=set();counts={hex(a):0 for a in BOUNDS}
 def go(entry,v):
  nonlocal cases,steps
  v.r['ecx']=v.W;before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.put(0x8004,0xfedcba98)
  ret={pc for pc in vm.ins if entry<=pc<BOUNDS[entry]and vm.ins[pc].startswith('ret')}
  if entry==0x1003ff10:ret={0x10040001}
  v.run(entry,ret);assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004)==0xfedcba98
  if entry==0x1003ff10:assert v.r['ecx']==v.W and vm.ins[v.pc]=='jmp 0x1011d150';v.events.append(('fallinit-tail',))
  else:assert vm.ins[v.pc]=='ret';v.return_ip=v.get(v.r['esp']);v.r['esp']+=4;assert v.return_ip==0xdeadbeef and v.r['esp']==0x8004
  assert v.fpu_depth==0;counts[hex(entry)]+=1;cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 anims=lambda v:[x[1]for x in v.events if x[0]=='anim']
 # Full frame paths: immutable external responses isolate native state transitions.
 for state,jump,speed,flag,deadline in itertools.product([0,1,2,5,7],[0,1],[0.,3.,float('nan')],[0,0x40000],[9.,10.,11.,float('nan')]):
  v=VM();v.jump=jump;v.put(v.W+0x128,state);v.put(v.PV+0x20,vm.bits(speed));v.put(v.PV+0x1a8,flag);v.put(v.W+0x1cc,vm.bits(deadline));v=go(0x1003f850,v)
  expected=[];outstate=state
  if state!=2 and deadline<10:
   if jump and state==0:expected=[12];outstate=5
   elif not jump and state==5:expected=[13];outstate=0
   if speed>0 and flag and outstate not in(1,5):expected.append(4);outstate=1
   elif speed>0 and flag and outstate==1:expected.append(5)
   if outstate==1 and(not flag or speed<=0):expected.append(6);outstate=0
  assert anims(v)==expected,(state,jump,speed,flag,deadline,anims(v),expected)
  assert v.get(v.W+0x128)==outstate and v.events[-1]==('baseframe',)and v.r['eax']==0xfed98765
  if expected:
   for event in v.events:
    if event[0]=='duration':assert event[2]==42
   if expected[-1]in(4,5,12):assert v.get(v.W+0x12c)==vm.bits(12)
   if expected[-1]in(6,13):assert v.get(v.W+0x1d8)==vm.bits(12)
   if expected[-1]!=5:assert v.get(v.W+0x1cc)==vm.bits(11 if expected[-1]==12 else 12)
 for off in[0x1f0,0x140]:
  for value in[1,0xffffffff]:
   v=VM();v.put(v.W+off,value);v=go(0x1003f850,v);assert v.events==[('baseframe',)]
 # Fresh speed only loop: JustJumped changes velocity but entry speed remains3.
 for replacement,expected in[(0.,[]),(float('nan'),[5]),(4.,[5])]:
  v=VM();v.put(v.W+0x128,1);v.put(v.PV+0x20,vm.bits(3));v.put(v.PV+0x1a8,0x40000);v.hooks['jump']=lambda s,x=replacement:s.put(s.PV+0x20,vm.bits(x));v=go(0x1003f850,v);assert anims(v)==expected
 # After animation duration uses changed player's sequence, then keeps it over GetModelPtr mutation.
 v=VM();v.jump=1;v.hooks['anim']=lambda s:s.put(s.W+0x160,s.P2);v.hooks['model']=lambda s:s.put(s.PV2+0x21c,99);v=go(0x1003f850,v);assert[next(x for x in v.events if x[0]=='duration')[2]]==[77]
 # Melee line/hull asymmetry, NULL/offset/private choices, NaN and boundary fractions.
 for line,hull,hitkind,private in itertools.product([-.5,.5,1.,2.,float('nan')],[.5,1.,float('nan')],[0,1,2],[0,1]):
  v=VM();v.line=vm.bits(line);v.hull=vm.bits(hull);v.hit=0x84000 if hitkind==1 else 0;v.offset=0x85000 if hitkind==2 else 0
  v.put(0x84000+0x7c,private);v.put(0x85000+0x7c,private);v=go(0x1003fd30,v)
  hullused=line>=1;orderedhit=line<1 or(hullused and hull<1);wanted=10 if(hullused and hull<1)or(orderedhit and hitkind and private)else 11
  assert anims(v)==[wanted]and any(x[0]=='hull'for x in v.events)==hullused
  assert any(x[0]=='offset'for x in v.events)==bool(orderedhit and hitkind!=1)
  assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d8]]==[vm.bits(11)]*3
 for off in[0x1cc,0x1d0,0x128,0x140]:
  v=VM();v.put(v.W+off,vm.bits(11)if off in(0x1cc,0x1d0)else 1);v=go(0x1003fd30,v);assert not v.events
 for off in[0x1cc,0x1d0]:
  for val in[10.,float('nan')]:
   v=VM();v.put(v.W+off,vm.bits(val));v=go(0x1003fd30,v);assert anims(v)==[11]
 v=VM();v.hooks['schedule']=lambda s:s.put(s.W+0x160,s.P2);v.hooks['anim']=lambda s:s.put(s.G,vm.bits(20));v=go(0x1003fd30,v);assert v.get(v.P+0x78)==0 and v.get(v.P2+0x78)==0x100f9790;assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d8]]==[vm.bits(21)]*3
 # Spawn: model/script choices, integer truncation/invalid/default semantics, tailABI.
 for custom,script,override,amount in itertools.product([0,17],[0,23],[0,29],[-1.,-0.,.5,1.,17.9,1000.,float('nan'),float('inf'),2147483648.]):
  v=VM();v.put(v.W+0x170,custom);v.put(v.W+0x110,script);v.put(v.W+0x174,override);v.put(v.V+0x168,vm.bits(amount));v=go(0x1003ff10,v)
  x=vm.value(vm.bits(amount));wanted=100 if not x>0 else 0x80000000 if not math.isfinite(x)or x>=2147483648 else int(x)
  assert v.get(v.W+0x1f4)==wanted and v.get(v.W+0x168)==1 and v.get(v.W+0x158)==5 and v.get(v.W+0x15c)==0x29a
  assert v.get(v.W+0x110)==(override or script or 0x101af4d4-v.S);assert v.get(v.W+0x10c)==0x101af4a8-v.S and v.get(v.V+0x160)==99
  assert v.events==[('precache',),('setmodel',0x80000,custom+v.S if custom else 0x101af4a8),('fallinit-tail',)]
 # Loop with literal==base is demonstrated bounded, not run to artificial successful return.
 v=VM();v.put(v.G+0x98,0x101af4d4);v.r['ecx']=v.W;v.run(0x1003ff10,0x1003ff90);v.run(0x1003ff90,0x1003ffa6);assert v.z and v.get(v.W+0x110)==0
 v.run(0x1003ffa6,0x1003ff90);assert v.pc==0x1003ff90;covered.update(v.trace);steps+=v.steps;cases+=1
 # Idle: guard responses and caller rounding after external duration, finite model only for x87 precision.
 for deadline,state,suicide,duration in itertools.product([9.,10.,11.,float('nan')],[0,1,5],[0,1],[0.,2.,-2.,.125]):
  v=VM();v.duration=duration;v.put(v.W+0x1d8,vm.bits(deadline));v.put(v.W+0x128,state);v.put(v.W+0x140,suicide);v=go(0x10040210,v);allowed=not deadline>10 and state==0 and suicide==0
  assert v.events[0][0]=='forward'and anims(v)==([0]if allowed else[])
  assert v.get(v.W+0x1d8)==(vm.bits(duration+10)if allowed else vm.bits(deadline))
  assert v.get(v.W+0x1cc)==vm.bits(9)and v.get(v.W+0x1d0)==vm.bits(9)
 v=VM();v.hooks['anim']=lambda s:s.put(s.W+0x160,s.P2);v.hooks['model']=lambda s:s.put(s.PV2+0x21c,99);v.hooks['duration']=lambda s:s.put(s.G,vm.bits(20));v=go(0x10040210,v);assert next(x for x in v.events if x[0]=='duration')[2]==77 and v.get(v.W+0x1d8)==vm.bits(22)
 return {'result':'PASS','cases':cases,'steps':steps,'covered_instructions':len(covered),'total_instructions':len(vm.ins),'per_body_cases':counts,'uncovered':[hex(x)for x in sorted(set(vm.ins)-covered)],'primary_bodies':4,'primary_bytes':1902,'native_sha256':hashes,'target_executed':False,'limits':'External callbacks explicit mocks; finite dyadic x87 duration/add model, not hardware extended precision or exception equivalence. Exceptional negative sqrt CRT path not exercised. One Spawn zero-string loop case stops after demonstrated backedge; FallInit tail checked, callee not interpreted.'}
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
