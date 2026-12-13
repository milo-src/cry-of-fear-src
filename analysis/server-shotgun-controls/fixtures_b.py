"""PASS283 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('shotgun_283_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1006cc00:0x1006ccbc,0x1006d3e0:0x1006dc82,0x1006eb70:0x1006ec2b,0x1006ec30:0x1006ecef}
TABLES={0x101a1370:[0],0x101a1390:[0x3f800000],0x101b9400:list(struct.unpack("<II",struct.pack("<d",.6))),0x101a1e48:[0,0x3fe00000],0x101a1dd8:[0x3f000000],0x101a9900:list(struct.unpack("<II",struct.pack("<d",.33))),0x101a1e28:list(struct.unpack("<II",struct.pack("<d",.35)))}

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
  super().__init__();self.jump=0;self.duration=2.;self.line=vm.bits(1);self.hull=vm.bits(1);self.hit=0;self.offset=0;self.private=0;self.hooks={};self.rng=[];self.cvar=1.
  for a,n in[(self.W,0x300),(self.V,0x300),(self.P,0x400),(self.PV,0x300),(self.P2,0x400),(self.PV2,0x300)]:
   for i in range(n):self.put(a+i,0,1)
  for a,b in[(self.W,self.VT),(self.W+4,self.V),(self.W+0x160,self.P),(self.P,self.PVT),(self.P+4,self.PV),(self.P2,self.PVT),(self.P2+4,self.PV2),(self.V+0x20c,0x80000),(self.PV+0x20c,0x81000),(self.PV2+0x20c,0x82000),(self.PV+0x21c,42),(self.PV2+0x21c,77),(0x10223188,self.G),(self.G,vm.bits(10)),(self.G+0x98,self.S),(self.G+0x28,vm.bits(1)),(self.G+0x2c,vm.bits(-.5)),(self.G+0x30,vm.bits(.25)),(self.W+0x1cc,vm.bits(9)),(self.W+0x1d0,vm.bits(9)),(self.W+0x1d8,vm.bits(9)),(self.W+0x12c,vm.bits(9))]:self.put(a,b)
  for cell,target in [(self.VT+0x198,0x771198),(self.VT+0x30,0x771030),(self.PVT+8,0x772008),(self.PVT+0x228,0x772228),(0x10223070,0x773070),(0x1022305c,0x77305c),(0x10222f50,0x772f50)]:self.put(cell,target)
  for a,items in TABLES.items():
   for i,x in enumerate(items):self.put(a+4*i,x)
  for owner in[self.P,self.P2]:
   self.put(owner+0x1ee8,0,1);self.put(owner+0x1ee4,vm.bits(9));self.put(owner+0x22b0,0)
  self.put(self.W+0x1d4,vm.bits(9))
  for off in[0x12c,0x130,0x178,0x17c,0x1c0]:self.put(self.VT+off,0x780000+off)
  self.put(0x1022302c,0x77302c);self.put(0x102230b0,0x7730b0)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)|set(vm.nextpc.values())
  while pc not in stops:
   assert self.steps<20000
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in('jb','mulsd','addsd','cvtpd2ps','fadd','ucomisd','sqrtsd','sete','movsd'):
    self.steps+=1;self.trace.append(pc)
    if op=='jb':nxt=int(tail,16)if self.c else nxt
    elif op=='movsd':self.wr(ps[0],self.rd(ps[1]))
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
   assert self.r['ecx']==self.get(self.W+0x160);name='jump';result=self.jump;self.events.append((name,self.r['ecx']))
  elif target==0x771198:
   assert self.r['ecx']==self.W and(arg(1),arg(2))==(1,0);name='anim';self.events.append((name,arg(0),self.get(self.W+0x128)));pop=12
  elif target==0x773070:
   name='model';self.events.append((name,arg(0),arg(1)));assert arg(0)==self.get(self.get(self.W+4)+0x20c);result=0x83000
  elif target==0x1000f390:
   name='duration';assert arg(0)==0x83000;self.events.append((name,arg(0),arg(1)));assert self.fpu_depth==0;self.st0=vm.value(vm.bits(self.duration));self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x100dfea0:
   name='forward';assert self.r['ecx']==self.get(self.W+0x160)and arg(1)==0x3db27eb6;self.events.append((name,self.r['ecx'],arg(0),arg(1)));result=arg(0);pop=8
   for i in range(3):self.put(arg(0)+4*i,self.get(self.G+0x28+4*i))
  elif target==0x100ea240:
   name='named';assert arg(1)==0;self.events.append((name,self.r['ecx'],arg(0),self.get(self.W+0x1cc)));pop=8
  elif target==0x1011d560:
   name='baseframe';assert self.r['ecx']==self.W;self.events.append((name,));result=0xfed98765
  elif target in[0x78012c,0x780130,0x780178,0x78017c,0x7801c0]:
   assert self.r['ecx']==self.W;name={0x78012c:'ironon',0x780130:'ironoff',0x780178:'begin',0x78017c:'finish',0x7801c0:'reload'}[target];self.events.append((name,self.get(self.W+0x178,1),self.get(self.W+0x1a4,1),self.get(self.W+0x140)))
  elif target==0x77302c:
   assert arg(0)==0x101aec8c;name='cvar';self.events.append((name,));self.st0=self.cvar;self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x10119c00:
   name='fade';assert arg(0)==self.get(self.W+0x160)and[arg(i)for i in[2,3,4,5]]==[0x3f000000,0x3f000000,0x80,0];assert[self.get(arg(1)+4*i)for i in range(3)]==[0,0,0];self.events.append((name,arg(0)))
  elif target==0x7730b0:
   name='rng';self.events.append((name,arg(0),arg(1)));assert self.rng;result=self.rng.pop(0)&0xffffffff
  elif target==0x10119de0:
   name='shake';assert arg(0)==self.get(self.get(self.W+0x160)+4)+8;assert[arg(3),arg(4)]==[0x3e19999a,0x40000000];self.events.append((name,*[arg(i)for i in range(5)]))
  elif target==0x100fc9f0:
   name='sound';assert[arg(i)for i in range(6)]==[self.get(self.get(self.get(self.W+0x160)+4)+0x20c),0,0x101a8b30,0x3f800000,0x3f4ccccd,0];self.events.append((name,*[arg(i)for i in range(7)]))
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
 names=lambda v:[x[0]for x in v.events]
 durations=lambda v:[x[2]for x in v.events if x[0]=='duration']

 # Motion matrix: no reset of state2; only primary and motion deadlines written by these branches.
 for state,jump,iron,tertiary,speed,flag in itertools.product([0,1,2,5,7],[0,1],[0,1],[9.,10.,float('nan')],[0.,3.,float('nan')],[0,0x40000]):
  v=VM();v.jump=jump;v.put(v.W+0x128,state);v.put(v.W+0x178,iron,1);v.put(v.W+0x1d4,vm.bits(tertiary));v.put(v.PV+0x20,vm.bits(speed));v.put(v.PV+0x1a8,flag);v=go(0x1006d3e0,v)
  expected=[];outstate=state;canjump=jump and not iron and tertiary<10;started=stopped=False
  if state!=2:
   if canjump and outstate==0:expected=[8];outstate=5
   elif not canjump and outstate==5:expected=[10];outstate=0
   if speed>0 and flag and outstate not in(1,5):expected.append(8);outstate=1;started=True
   elif speed>0 and flag and outstate==1:expected.append(9)
   if outstate==1 and(not flag or speed<=0):expected.append(10);outstate=0;stopped=True
  assert anims(v)==expected,(state,jump,iron,tertiary,speed,flag,anims(v),expected)
  assert v.get(v.W+0x128)==outstate and v.events[-1]==('baseframe',)and v.r['eax']==0xfed98765
  assert v.get(v.W+0x1d0)==vm.bits(9)
  if started:assert[v.get(v.W+o)for o in[0x1cc,0x12c]]==[vm.bits(11),vm.bits(12)]
  if stopped:assert v.get(v.W+0x1cc)==vm.bits(12)
 for off in[0x1f8,0x140,0x128,0x1cc]:
  v=VM();v.put(v.W+off,vm.bits(10)if off==0x1cc else 2 if off==0x128 else 7);v=go(0x1006d3e0,v);assert v.events==[('baseframe',)]
 # Fresh velocity recomputation on loop; original saved speed still controls stop gate.
 for replacement,expected in[(0.,[]),(float('nan'),[9]),(4.,[9])]:
  v=VM();v.put(v.W+0x128,1);v.put(v.PV+0x20,vm.bits(3));v.put(v.PV+0x1a8,0x40000);v.hooks['jump']=lambda s,x=replacement:s.put(s.PV+0x20,vm.bits(x));v=go(0x1006d3e0,v);assert anims(v)==expected
 v=VM();v.jump=1;v.hooks['anim']=lambda s:s.put(s.W+0x160,s.P2);v.hooks['model']=lambda s:s.put(s.PV2+0x21c,99);v=go(0x1006d3e0,v);assert durations(v)==[77]
 for duration in[-1.,0.,float('nan'),float('inf')]:
  v=VM();v.duration=duration;v.put(v.PV+0x20,vm.bits(3));v.put(v.PV+0x1a8,0x40000);v=go(0x1006d3e0,v);assert anims(v)==([8,9]if duration<0 else[8])
 # Request reload: no generic reload state2 reset; iron exit retains request.
 for state,iron,phone,deadline in itertools.product([0,1,2],[0,1],[0,1],[9.,10.,11.,float('nan')]):
  v=VM();v.put(v.W+0x1a4,1,1);v.put(v.W+0x128,state);v.put(v.W+0x178,iron,1);v.put(v.P+0x1ee8,phone,1);v.put(v.P+0x1ee4,vm.bits(deadline));v=go(0x1006d3e0,v);allowed=state==0 and not phone and not deadline>10
  assert[x for x in names(v)if x in('reload','ironoff')]==(['ironoff'if iron else'reload']if allowed else[])
  assert v.get(v.W+0x1a4,1)==(0 if allowed and not iron else 1);assert v.get(v.W+0x178,1)==(0 if allowed else iron)
 for off in[0x1cc,0x1d0,0x1d4]:
  for deadline in[10.,11.,float('nan')]:
   v=VM();v.put(v.W+0x1a4,1,1);v.put(v.W+off,vm.bits(deadline));v=go(0x1006d3e0,v);assert('reload'in names(v))==(not deadline>10)
 # Reload cancellation is set only for signed clip>=1, even if subsequently no deadline passes.
 for reload,pressed,cancel,clip in itertools.product([0,1,2],[0,1,2,0x101],[0,1,7],[-2147483648,-1,0,1,5,6]):
  v=VM();v.put(v.W+0x1c8,reload);v.put(v.P+0x22b0,pressed);v.put(v.V+0x24c,cancel);v.put(v.W+0x1e4,clip&0xffffffff);v.put(v.W+0x1d8,vm.bits(10));v=go(0x1006d3e0,v)
  assert v.get(v.V+0x24c)==(1 if reload and pressed&1 and cancel==0 and clip>=1 else cancel)
 # Exact clip==5 (not >=), reserve !=0 (negative included), strict expiry, and all four reload-end orders.
 for cancel,empty,clip,reserve,deadline in itertools.product([0,1],[0,1],[4,5,6],[0,1,0xffffffff],[9.,10.,float('nan')]):
  v=VM();v.put(v.W+0x1c8,1);v.put(v.V+0x24c,cancel);v.put(v.V+0x248,empty);v.put(v.W+0x1e4,clip);v.put(v.P+0x2540,reserve);v.put(v.W+0x1d8,vm.bits(deadline));v=go(0x1006d3e0,v)
  end=deadline<10 and(cancel or clip==5 or reserve==0)
  if end:
   assert anims(v)==[5 if empty else 4]
   nn=[x for x in v.events if x[0]=='named'];label=0x101b9268 if empty else 0x101b9294 if cancel else 0x101b9280
   assert len(nn)==1 and nn[0][1:3]==(v.P,label)
   assert nn[0][3]==vm.bits(9 if not cancel and not empty else 10+(.6 if empty else .5))
   assert[v.get(v.W+0x128),v.get(v.V+0x248),v.get(v.W+0x1c8),v.get(v.V+0x24c)]==[0,0,0,0]
   assert v.get(v.W+0x1cc)==vm.bits(10+(.6 if empty else .5))and v.get(v.W+0x1d8)==vm.bits(11)
  else:
   assert not anims(v)and('reload'in names(v))==bool(deadline<10)
   assert v.get(v.W+0x1c8)==1
 # Named callback uses fresh owner on three paths, cached-before-any-call owner in normal nonempty path.
 for cancel,empty in itertools.product([0,1],[0,1]):
  v=VM();v.put(v.W+0x1c8,1);v.put(v.V+0x24c,cancel);v.put(v.V+0x248,empty);v.put(v.P+0x2540,0)
  v.hooks['anim']=lambda s:(s.put(s.W+0x160,s.P2),s.put(s.G,vm.bits(20)));v=go(0x1006d3e0,v)
  assert next(x for x in v.events if x[0]=='named')[1]==(v.P if not cancel and not empty else v.P2)
  assert v.get(v.W+0x1cc)==vm.bits(20+(.6 if empty else .5))and v.get(v.W+0x1d8)==vm.bits(21)
 # Dynamic reload callback can publish a reload state for the later block of this same frame.
 v=VM();v.put(v.W+0x1a4,1,1);v.put(v.P+0x2540,0);v.hooks['reload']=lambda s:s.put(s.W+0x1c8,1);v=go(0x1006d3e0,v);assert names(v)[:3]==['reload','named','anim']
 # suicide2 fade and signed threshold, including increment wrap, two RNG float args and staged cleanup.
 for count,threshold,inputbits,sounddraw in itertools.product([0,1,0x7fffffff,0xffffffff],[0,2,0x80000000],[0,1,0x800,0x801],[0,2]):
  v=VM();v.put(v.W+0x140,2);v.put(v.W+0x148,count);v.put(v.W+0x144,threshold);v.put(v.P+0x22b0,inputbits)
  if inputbits:v.rng=[5,9,sounddraw]+([15]if sounddraw==2 else[])
  v=go(0x1006d3e0,v);new=(count+bool(inputbits))&0xffffffff
  assert v.get(v.W+0x148)==new and v.events[0]==('fade',v.P)
  assert any(x[0]=='finish'for x in v.events)==(vm.signed(new)>=vm.signed(threshold))
  assert any(x[0]=='sound'for x in v.events)==bool(inputbits and sounddraw==2)
  if inputbits:assert next(x for x in v.events if x[0]=='shake')==('shake',v.PV+8,vm.bits(9),vm.bits(5),0x3e19999a,0x40000000)
 # Fade callback can change player before pressed test; Finish callback can enable later suicide1 block in same entry.
 v=VM();v.put(v.W+0x140,2);v.put(v.W+0x144,0);v.hooks['fade']=lambda s:s.put(s.W+0x160,s.P2);v.hooks['finish']=lambda s:s.put(s.W+0x140,1);v=go(0x1006d3e0,v);assert[x[0]for x in v.events]==['fade','finish','begin','baseframe']
 # Suicide1 transitions use strict deadline and double literal adds before callback.
 for state,deadline in itertools.product([0,1,2,5],[9.,10.,11.,float('nan')]):
  v=VM();v.put(v.W+0x140,1);v.put(v.W+0x128,state);v.put(v.W+0x12c,vm.bits(deadline));v=go(0x1006d3e0,v)
  assert anims(v)==([10]if state and deadline<10 else[])
  assert any(x[0]=='begin'for x in v.events)==bool(not state and deadline<10)
  if state and deadline<10:assert[v.get(v.W+o)for o in[0x1cc,0x1d8,0x12c]]==[vm.bits(10+.33),vm.bits(10+.35),vm.bits(10+.33)]and v.get(v.W+0x128)==0 and v.get(v.W+0x140)==1
  elif not state and deadline<10:assert v.get(v.W+0x140)==2
 # Secondary snapshots deadline gates, then reads iron byte fresh after cvar callback.
 for iron,cvar,button in itertools.product([0,1,255],[0.,-0.,1.,-1.,float('nan'),float('inf')],[0,0x40,0x140]):
  v=VM();v.put(v.W+0x178,0xaabbcc00|iron);v.cvar=cvar;v.put(v.P+0x22b0,button);v=go(0x1006eb70,v);allowed=bool(button&0x40)and(cvar!=0 or iron==0)
  assert[x[0]for x in v.events]==(['cvar','ironon'if iron==0 else'ironoff']if allowed else['cvar']if button&0x40 else[])
  assert v.get(v.W+0x178)==(0xaabbcc00|(int(not iron)if allowed else iron))
 for off in[0x1cc,0x1d0,0x1d4,0x128,0x140]:
  for x in[10.,11.,float('nan')]if off<0x128 or off>=0x1cc else[1]:
   v=VM();v.put(v.P+0x22b0,0x40);v.put(v.W+off,vm.bits(x)if off>=0x1cc else x);v=go(0x1006eb70,v);assert bool(v.events)==(not x>10 if off>=0x1cc else False)
 v=VM();v.put(v.P+0x22b0,0x40);v.hooks['cvar']=lambda s:s.put(s.W+0x178,1,1);v=go(0x1006eb70,v);assert v.events[-1][0]=='ironoff'and v.get(v.W+0x178,1)==0

 # Fidget future-only gates, no own deadline update, strict RNG50 then three cases.
 for primary,secondary,idle,state,suicide in itertools.product([9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[0,1],[0,1]):
  v=VM();v.put(v.W+0x1cc,vm.bits(primary));v.put(v.W+0x1d0,vm.bits(secondary));v.put(v.W+0x1d8,vm.bits(idle));v.put(v.W+0x128,state);v.put(v.W+0x140,suicide);allowed=not(primary>10 or secondary>10 or idle>10 or state or suicide)
  if allowed:v.rng=[0]
  v=go(0x1006cc00,v);assert v.events==([('rng',0,599)]if allowed else[])
 for first,iron,second in itertools.product([0,49,50,51,599],[0,1],[0,1,2,3,-1]):
  v=VM();v.put(v.W+0x178,iron,1);v.rng=[first]+([second]if first==50 and not iron else[]);v=go(0x1006cc00,v)
  assert anims(v)==([11+second]if first==50 and not iron and second in[0,1,2]else[])
  assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d8]]==[vm.bits(9)]*3
 v=VM();v.rng=[50];v.hooks['rng']=lambda s:s.put(s.W+0x178,1,1);v=go(0x1006cc00,v);assert anims(v)==[]
 # Idle always calls vector copy first. Time/state are then fresh; duration uses post-animation player weaponanim snapshot.
 for idle,primary,secondary,state,suicide,iron in itertools.product([9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[9.,10.,11.,float('nan')],[0,1],[0,1],[0,1]):
  v=VM();v.put(v.W+0x1d8,vm.bits(idle));v.put(v.W+0x1cc,vm.bits(primary));v.put(v.W+0x1d0,vm.bits(secondary));v.put(v.W+0x128,state);v.put(v.W+0x140,suicide);v.put(v.W+0x178,iron,1);v=go(0x1006ec30,v);allowed=not(idle>10 or primary>10 or secondary>10 or state or suicide)
  assert names(v)[0]=='forward'and anims(v)==([15 if iron else 0]if allowed else[])
  assert durations(v)==([42]if allowed else[])
  if allowed:assert v.get(v.W+0x1d8)==vm.bits(12)
  assert v.get(v.W+0x1cc)==vm.bits(primary)and v.get(v.W+0x1d0)==vm.bits(secondary)
 v=VM();v.hooks['forward']=lambda s:s.put(s.W+0x128,1);v=go(0x1006ec30,v);assert names(v)==['forward']
 v=VM();v.hooks['anim']=lambda s:s.put(s.W+0x160,s.P2);v.hooks['model']=lambda s:s.put(s.PV2+0x21c,99);v.hooks['duration']=lambda s:s.put(s.G,vm.bits(20));v=go(0x1006ec30,v);assert durations(v)==[77]and v.get(v.W+0x1d8)==vm.bits(22)
 uncovered=set(vm.ins)-covered
 assert uncovered=={0x1006d888,0x1006db67},[hex(x)for x in sorted(uncovered)]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),per_body_cases=counts,uncovered=[hex(x)for x in sorted(uncovered)],primary_bodies=4,primary_bytes=2776,native_sha256=hashes,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
