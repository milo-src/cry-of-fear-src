"""PASS287 static roofboss instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('roofboss_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')


def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 p=Path(__file__).with_name('p287_a.json')
 if not p.exists():p=Path(__file__).with_name('audit-a.json')
 data=json.loads(p.read_text(encoding='utf8'));vm.ins.clear();vm.nextpc.clear()
 for r in data['ranges']:
  a,end=int(r['start'],16),int(r['end_exclusive'],16);q=raw(a,end-a);assert q.hex()==r['native_hex'] and hashlib.sha256(q).hexdigest()==r['native_sha256']
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a}',f'--stop-address={end}',str(BINARY)],text=True);pos=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
    pc=int(parts[0][:-1],16);order.append(pc);vm.ins[pc]=' '.join(parts[2].split())
  assert pos==end;assert [dict(address=hex(pc),instruction=vm.ins[pc])for pc in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 for r in data['raw']:
  q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex'] and hashlib.sha256(q).hexdigest()==r['sha256']
 for r in data['ranges']+data['dependencies']:
  assert hashlib.sha256((ROOT/r['source']).read_bytes()).hexdigest()==r['source_sha256']
 return data

class VM(vm.VM):
 W,V,VT,G,P,PV,PVT,A,AV,ED,EDVT,OUT,CENTER,STR = 0x30000,0x31000,0x32000,0x33000,0x40000,0x41000,0x42000,0x44000,0x45000,0x50000,0x51000,0x60000,0x61000,0x62000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.result=0xaabbccdd;self.rng=[];self.alive=[1];self.player=self.P;self.visible=1;self.spheres=[];self.collect=[self.P,self.P];self.created=self.P;self.monster=self.P;self.firstedict=self.ED;self.offsetentity=0;self.isplayer=1
  for start,length in [(self.W,0x400),(self.V,0x300),(self.P,0x700),(self.PV,0x300),(self.A,0x700),(self.AV,0x300),(self.G,0xa0)]:
   for i in range(length):self.put(start+i,0,1)
  for obj,v,vt in [(self.W,self.V,self.VT),(self.P,self.PV,self.PVT),(self.A,self.AV,self.EDVT)]:
   self.put(obj,vt);self.put(obj+4,v);self.put(v+0x20c,v+0x800);self.put(v+0x800+0x7c,obj);self.put(v+0x800+0x80,0)
   for off in [0xbc,0xd0,0x54,0x78,0x114,0x130,0x144,0x1c0]:self.put(vt+off,0x770000+off)
  self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G+0x98,self.STR);self.text(self.STR,'monster_roofboss');self.put(0x1021baf4,0x17263849)
  for a in range(0x10222f34,0x10222f40,4):self.put(a,0)
  self.put(0x102267a0,vm.bits(20));self.put(self.W+0x384,vm.bits(100));self.put(self.W+0x388,vm.bits(100));self.put(self.W+0x370,vm.bits(100));self.put(self.W+0x374,vm.bits(100));self.put(self.W+0x37c,vm.bits(100));self.put(self.W+0x39c,vm.bits(100))
  self.put(self.V+0xb0,vm.bits(90));self.put(self.W+0x7c,0x778899aa)
  self.put(self.G+0x28,vm.bits(1));self.put(self.G+0x2c,vm.bits(.5));self.put(self.G+0x30,vm.bits(-1))
  for r in DATA['raw']:
   for i,x in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,x,1)
  for a in [0x1022305c,0x10223068,0x102230b0]:self.put(a,0x780000+(a&255))
  self.put(0x8004,0x12345678)
 def args(self,*xs):
  for i,x in enumerate(xs):self.put(0x8004+4*i,x)
 def call(self,target):
  a=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=self.result;cleanup=0
  if target==0x7800b0:name='rng';e=(name,vm.signed(a(0)),vm.signed(a(1)));assert self.rng,e;result=self.rng.pop(0)
  elif target==0x780068:name='indexent';e=(name,a(0));result=self.firstedict
  elif target==0x78005c:name='offsetent';e=(name,a(0));result=self.offsetentity
  elif target==0x7700bc:name='alive';e=(name,cx);result=self.alive.pop(0)if len(self.alive)>1 else self.alive[0]
  elif target==0x7700d0:name='isplayer';e=(name,cx);result=self.isplayer
  elif target==0x770114:name='visible';e=(name,cx,a(0));result=self.visible;cleanup=4
  elif target==0x7701c0:name='yaw-speed';e=(name,cx);self.put(self.get(cx+4)+0xb0,vm.bits(90))
  elif target==0x770130:name='turn';e=(name,cx,vm.signed(a(0)));cleanup=4;self.st0=.25;self.fpu_depth+=1;self.fp_pushes+=1
  elif target==0x770144:name='death-virtual144';e=(name,cx,self.get(cx+0x7c))
  elif target==0x770054:name='owner-death';e=(name,cx,a(0));cleanup=4
  elif target==0x770078:name='monster-pointer';e=(name,cx);result=self.monster
  elif target==0x100bf7f0:name='relationship';e=(name,cx,a(0));cleanup=4
  elif target==0x1008bc50:name='damage';e=(name,cx,*[a(i)for i in range(4)]);cleanup=16
  elif target==0x1008ac70:name='gib-decision';e=(name,cx,a(0));cleanup=4;result=0 # original body XOR EAX,EAX;RET4
  elif target==0x10087940:raise AssertionError('original alwaysfalse helper makes gib action unreachable')
  elif target==0x100befc0:name='award';e=(name,cx,a(0),a(1));cleanup=8
  elif target==0x100fc9f0:name='sound';e=(name,*[a(i)for i in range(7)])
  elif target==0x10118460:name='find-player';e=(name,a(0),self.string(a(1)));result=self.player
  elif target==0x101186b0:name='sphere';e=(name,a(0),tuple(self.get(a(1)+4*i)for i in range(3)),a(2));result=self.spheres.pop(0)if self.spheres else 0
  elif target==0x10119420:name='move';e=(name,a(0),tuple(self.get(a(1)+4*i)for i in range(3)),a(2),a(3))
  elif target==0x100c00f0:name='ideal-yaw';e=(name,cx,*[a(i)for i in range(3)]);cleanup=12
  elif target==0x100c20c0:name='sequence';e=(name,cx,self.string(a(0)));cleanup=4
  elif target==0x1006a0c0:
   name='collector';e=(name,a(0),a(1),a(2),a(3));result=len(self.collect)
   for i,x in enumerate(self.collect):self.put(a(0)+4*i,x)
  elif target==0x1000e7c0:
   name='attachment';e=(name,cx,a(0),a(1),a(2));cleanup=12
   for i in range(3):self.put(a(1)+4*i,vm.bits(i+1));self.put(a(2)+4*i,vm.bits(i+4))
  elif target==0x1011a8d0:
   name='vectorangles';initialized=all(a(1)+i in self.mem for i in range(12));e=(name,a(0),a(1),initialized);result=a(0)
   # Explicit opaque engine output, not a reconstruction of indeterminate input.
   for i in range(3):self.put(a(0)+4*i,vm.bits(i+7))
  elif target==0x10017950:name='create';e=(name,self.string(a(0)),tuple(self.get(a(1)+4*i)for i in range(3)),tuple(self.get(a(2)+4*i)for i in range(3)),a(3));result=self.created
  elif target==0x10119320:name='makevectors';e=(name,a(0)) # synthetic G.forward already supplied
  elif target==0x10017740:name='assign-handle';e=(name,cx,a(0));cleanup=4
  elif target==0x100c0430:name='common-think';e=(name,cx)
  elif target==0x1013dbb3:name='cookie';e=(name,cx);assert cx==self.get(0x1021baf4),('stack cookie mismatch',hex(cx))
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(e)
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=cleanup;self.r.update(eax=result&0xffffffff,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   assert self.steps<30000,('bound',hex(pc));t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['cvtpd2ps','movsd','movq','unpcklps','addsd','mulsd','subsd','neg']:
    self.trace.append(pc);self.steps+=1
    if op in ['movq','movsd']:self.wr(ps[0],self.rd(ps[1]))
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='neg':x=self.rd(tail);self.flag(0,x,self.width(tail));self.wr(tail,-x)
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    else:
     x,y=vm.doublevalue(self.rd(ps[0])),vm.doublevalue(self.rd(ps[1]));self.wr(ps[0],vm.doublebits(x+y if op=='addsd'else x*y if op=='mulsd'else x-y))
   else:
    candidates={nxt}
    if op.startswith('j')and tail.startswith('0x'):candidates.add(int(tail,16))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 global DATA
 DATA=prepare();cases=steps=0;covered=set();groups={};failures=[];nan=float('nan');f=vm.f32
 def go(v,entry,group,expected_fault=None):
  nonlocal cases,steps
  old={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};ends={int(i['address'],16)for r in DATA['ranges']if int(r['entry'],16)==entry for i in r['instructions']if i['instruction'].startswith('ret')}
  if entry==0x10068960:ends.add(0x100bf310)
  try:v.run(entry,ends)
  except (KeyError,AssertionError)as ex:
   if expected_fault is None:raise
   assert expected_fault(v,ex),(group,hex(v.trace[-1]),ex);failures.append(dict(group=group,pc=hex(v.trace[-1]),fault=str(ex)))
  else:
   assert expected_fault is None,('expected fault absent',group)
   assert old=={r:v.r[r]for r in old},(group,old,v.r)
   if v.pc==0x100bf310:assert v.r['ecx']==v.W;v.events.append(('animation-tail',v.W,v.get(0x8004)));clean=4
   else:
    covered.add(v.pc);steps+=1;t=vm.ins[v.pc].split();clean=int(t[1],0)if len(t)>1 else 0
   assert v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4+clean;assert v.r['esp']==old['esp']+4+clean
   assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  cases+=1;steps+=v.steps;covered.update(v.trace);groups[group]=groups.get(group,0)+1
 def names(v):return[e[0]for e in v.events]
 def eq(v,off,x):
  y=vm.value(v.get(v.W+off));assert y==x or(math.isnan(y)and math.isnan(x)),(hex(off),y,x)
 # Own event only recognizes exact DWORD50 and writes single BYTE, with f32 addition.
 for event,now in itertools.product([0,49,50,51,0xffffffff],[0.,10.,nan,float('inf')]):
  v=VM();v.args(v.OUT);v.put(v.OUT,event);v.put(v.G,vm.bits(now));v.put(v.W+0x36c,0xaabbcc00);go(v,0x10068960,'animation-event')
  assert v.get(v.W+0x36c)==(0xaabbcc01 if event==50 else 0xaabbcc00)
  if event==50:eq(v,0x370,f(now+20));assert not v.events
  else:assert names(v)==['animation-tail']
 for own,other in itertools.product([0,1,0xffffffff],[0,1,0xffffffff]):
  v=VM();v.args(v.P);v.put(v.V+0xb4,own);v.put(v.PV+0xb4,other);go(v,0x100689a0,'head-relationship');assert v.r['eax']==(0 if own==other else v.result);assert names(v)==([]if own==other else['relationship'])
 v=VM();go(v,0x100689d0,'boss-zero-slot');assert v.r['eax']==0
 for flags,damage in itertools.product([0,0x1000,0x2000,0x3000,0xffffffff],[0,0x3f800000,0x7fc12345,0x80000000]):
  v=VM();v.args(v.AV,v.PV,damage,flags);go(v,0x10069b30,'head-damage');assert v.events==[('damage',v.W,v.AV,v.PV,damage,flags&0xffffdfff|0x1000)]and v.r['eax']==v.result
 # Boss killed: latch BYTE read, DWORD OR; original gibdecision alwaysfalse.
 for latched,health,flag in itertools.product([0,0x80,0x100],[0.,-99.,-100.,nan],[0,0x20,0x2000]):
  v=VM();v.args(v.AV,2);v.put(v.W+0x2ec,latched);v.put(v.V+0x164,vm.bits(health));v.put(v.V+0x1a8,flag);v.put(v.AV+0x20c,0);go(v,0x100689e0,'boss-death')
  if latched&0x80:assert names(v)==['gib-decision']and v.get(v.W+0x2ec)==latched
  else:
   assert v.get(v.W+0x2ec)==latched|0x80 and v.get(v.W+0x180)==0x100 and v.get(v.W+0x228)==8
   assert ('death-virtual144'in names(v))==bool(flag&0x20);assert v.get(v.W+0x7c)==(0 if flag&0x20 else 0x778899aa)
   assert v.get(v.V+0x164)==(0 if health< -99 else vm.bits(health));assert names(v)[:2]==['offsetent','sound']
 for valid,isplayer,special in itertools.product([0,1],[0,1],[0,0x4000000]):
  v=VM();v.args(v.AV,1);v.put(v.AV+0x800+0x7c,v.A if valid else 0);v.isplayer=isplayer;v.put(v.W+0x200,special);v.put(v.A+0x670,0xffffffff);v.put(v.A+0x674,9);v.put(v.V+0x19c,v.PV+0x800);go(v,0x100689e0,'boss-death-actors')
  eligible=valid and isplayer;assert ('award'in names(v))==bool(eligible);assert 'owner-death'in names(v)
  assert v.get(v.A+0x670)==(0 if eligible and special else 0xffffffff);assert v.get(v.A+0x674)==(10 if eligible and not special else 9)
 # Collector executes original instruction body with synthetic edict memory, no DLL code.
 def edicts(v,rows):
  v.put(v.G+0x94,len(rows)+1)
  for i,row in enumerate(rows):
   ed=v.ED+0x32c*i;ev=ed+0x80;v.put(ed,row.get('free',0));v.put(ed+0x7c,row.get('private',v.P+i*16));v.put(ev+0x170,vm.bits(row.get('take',50)))
   v.put(ev,0x100+i*64);v.text(v.STR+0x100+i*64,row.get('class','info_roofboss_target'))
   for off,key in [(8,'x'),(12,'y'),(0xcc,'minz'),(0xd8,'maxz')]:v.put(ev+off,vm.bits(row.get(key,0)))
  for i in range(3):v.put(v.CENTER+4*i,0)
 for capacity,radius,row in itertools.product([0,1,2,-1],[0.,1.,-1.,nan,float('inf')],[{},dict(free=1),dict(take=49),dict(take=nan),dict(private=0),dict(classname='x'),dict(x=2),dict(y=2),dict(minz=4,maxz=4),dict(x=nan),dict(y=nan),dict(minz=nan)]):
  row=dict(row)
  if 'classname'in row:row['class']=row.pop('classname')
  v=VM();edicts(v,[row,{}]);v.args(v.OUT,capacity&0xffffffff,v.CENTER,vm.bits(radius));go(v,0x1006a0c0,'collector-gates')
  ok=not row.get('free',0)and row.get('take',50)==50 and row.get('private',v.P)!=0 and row.get('class','info_roofboss_target')=='info_roofboss_target'
  rr=f(radius*radius);dx=f(row.get('x',0));dy=f(row.get('y',0));zz=f(f(row.get('minz',0)+row.get('maxz',0))*.5);d1=f(dx*dx);d2=f(d1+f(dy*dy));d3=f(d2+f(zz*zz));ok=ok and not(d1>rr or d2>rr or d3>rr)
  expected=1 if capacity<=1 else 1+int(ok);assert v.r['eax']==expected,(capacity,radius,row,v.r['eax'],expected)
  assert v.get(v.OUT)==(v.P if ok else v.P+16)
 for first,maxentities in itertools.product([0,1],[0,1,0x80000000]):
  v=VM();v.firstedict=v.ED if first else 0;v.put(v.G+0x94,maxentities);v.args(v.OUT,96,v.CENTER,vm.bits(1));go(v,0x1006a0c0,'collector-empty');assert v.r['eax']==0;assert v.get(0x8010)==(1 if first else vm.bits(1))
 # Think guard and signed integer Z conversion; second virtual result is fresh.
 for alive,z,target in itertools.product([0,1],[0.,nan,4.],[0,4,0xffffffff,0x7fffffff]):
  v=VM();v.alive=[alive];v.put(v.V+0x10,vm.bits(z));v.put(v.W+0x368,target);go(v,0x10068cd0,'think-z')
  want=f(float(vm.signed(target)))if alive else z;assert v.get(v.V+0x10)==vm.bits(want)
  assert names(v)[-1]=='cookie';assert ('common-think'in names(v))==bool(alive)
 for deadline,luck in itertools.product([9.,10.,11.,nan],[0,1,2]):
  v=VM();v.put(v.W+0x384,vm.bits(deadline));v.rng=[luck];go(v,0x10068cd0,'think-idle')
  hit=10>deadline and luck in[0,1];assert ('sound'in names(v))==hit
  eq(v,0x384,f(10+(7.49 if luck==0 else 9.43))if hit else deadline)
 for visible,player in itertools.product([0,1],[0,1]):
  v=VM();v.player=v.P if player else 0;v.visible=visible;go(v,0x10068cd0,'think-tracking');assert ('turn'in names(v))==bool(visible and player)
 # Attack selection, gates and callback ordering.
 for deadline,opened,blocked,visible,player in itertools.product([9.,10.,11.,nan],[0,1],[0,1],[0,1],[0,1]):
  v=VM();v.put(v.W+0x388,vm.bits(deadline));v.put(v.W+0x380,opened,1);v.put(v.W+0x378,blocked,1);v.player=v.P if player else 0;v.visible=visible;v.rng=[1,3];go(v,0x10068cd0,'think-open')
  eligible=not(deadline>10);attack=eligible and not blocked and visible and player;assert ('sequence'in names(v))==bool(attack)
  if attack:assert v.get(v.W+0x36c,1)==1 and v.get(v.W+0x378,1)==1 and v.get(v.W+0x380,1)==1;eq(v,0x370,30)
  if eligible:assert next(e for e in v.events if e[0]=='rng')==('rng',0,7 if opened else 2)
 for count in[0,1,2,3]:
  v=VM();v.put(v.W+0x388,0);v.rng=[0,1];v.collect=[v.P]*count
  go(v,0x10068cd0,'think-collector-uninitialized'if count<2 else'think-select-target',expected_fault=(lambda v,e:isinstance(e,KeyError)and v.trace[-1]==0x100691e2)if count<2 else None)
  if count>=2:assert v.get(v.W+0x398,1)==1;eq(v,0x39c,20);assert next(e for e in v.events if e[0]=='collector')[2:]==(96,v.V+8,vm.bits(4096))
 # Travel expiration, exact zero/NaN comparisons and finite sphere iteration.
 for deadline,goal,match in itertools.product([9.,10.,11.,nan],[(0.,0.,0.),(1.,2.,3.),(nan,0.,0.)],[0,1]):
  v=VM();v.put(v.W+0x398,1,1);v.put(v.W+0x39c,vm.bits(deadline));v.rng=[4]
  for i,x in enumerate(goal):v.put(v.W+0x38c+4*i,vm.bits(x))
  if match:v.spheres=[v.A,0]
  go(v,0x10068cd0,'think-travel');travel=not(10>deadline)and any(x!=0 for x in goal);assert ('move'in names(v))==travel
  if travel and match:eq(v,0x388,14);assert v.get(v.W+0x398,1)==0;assert [e for e in v.events if e[0]=='sphere'][-1][2]==(0,0,0)
 # Closure exact boundaries; firing cadence; opaque VectorAngles call sees untouched input local.
 for deadline,tick,sounddeadline,luck in itertools.product([9.,10.,11.,nan],[9.,10.,11.,nan],[9.,10.,nan],[0,1]):
  v=VM();v.put(v.W+0x36c,1,1);v.put(v.W+0x378,1,1);v.put(v.W+0x370,vm.bits(deadline));v.put(v.W+0x374,vm.bits(tick));v.put(v.W+0x37c,vm.bits(sounddeadline));v.rng=[0]if 10>deadline else[1,luck];go(v,0x10068cd0,'think-fire')
  shoot=deadline>10 and 10>tick;assert ('attachment'in names(v))==shoot
  if 10>deadline:assert v.get(v.W+0x36c,1)==0 and v.get(v.W+0x378,1)==0
  if shoot:
   eq(v,0x374,11);assert next(e for e in v.events if e[0]=='vectorangles')[3]is False
   assert v.get(v.PV+0x20)==vm.bits(300)and v.get(v.PV+0x24)==vm.bits(150)and v.get(v.PV+0x28)==vm.bits(-300)
   assert next(e for e in v.events if e[0]=='assign-handle')==('assign-handle',v.P+0x184,v.P)
   if 10>sounddeadline:eq(v,0x37c,f(10+(1.66 if luck==0 else 2.93)))
 # Additional branch/order fixtures retain explicit external callback mutations.
 for spelling in ['other','monXter_roofboss','monster_roofbossX','']:
  v=VM();v.put(v.W+0x398,1,1);v.put(v.W+0x38c,vm.bits(1));v.spheres=[v.A,0];v.put(v.AV+0x800+0x80,0x100);v.text(v.STR+0x100,spelling);go(v,0x10068cd0,'think-sphere-mismatch');assert 'rng'not in names(v)and v.get(v.W+0x398,1)==1
 v=VM();v.alive=[1,0];v.put(v.V+0x10,vm.bits(5));go(v,0x10068cd0,'think-second-alive');assert v.get(v.V+0x10)==vm.bits(5)and names(v).count('alive')==2
 for value in [0x80000000,0x7f800000,0x7fc12345]:
  v=VM();v.put(v.PV+8,value);go(v,0x10068cd0,'think-vector-bits');assert next(e for e in v.events if e[0]=='ideal-yaw')[2]==value
 v=VM();v.put(v.W+0x384,0);v.rng=[0];v.hooks['sound']=lambda v:v.put(v.G,vm.bits(20));go(v,0x10068cd0,'think-fresh-idle-time');eq(v,0x384,f(20+7.49))
 v=VM();v.args(v.AV,7);v.put(v.PV+0x19c,v.PV+0x800)
 v.hooks['award']=lambda v:v.put(v.W+4,v.PV)
 v.hooks['sound']=lambda v:(v.put(v.W+4,v.AV),v.put(v.AV+0x19c,v.PV+0x800))
 go(v,0x100689e0,'death-fresh-entvars');assert next(e for e in v.events if e[0]=='sound')[1]==v.PV+0x800;assert next(e for e in v.events if e[0]=='owner-death')[2]==v.AV
 v=VM();v.args(v.AV,3);v.put(v.AV+0x20c,0);v.offsetentity=v.PV+0x800;go(v,0x100689e0,'death-offset-fallback');assert 'award'in names(v)and 'owner-death'in names(v)
 v=VM();v.put(v.W+0x36c,1,1);v.put(v.W+0x378,1,1);v.put(v.W+0x370,vm.bits(9));v.put(v.W+0x374,0);v.rng=[0]
 def reopen(v):
  assert v.get(v.W+0x36c,1)==0 and v.get(v.W+0x378,1)==0
  v.put(v.W+0x36c,1,1);v.put(v.W+0x370,vm.bits(12))
 v.hooks['sequence']=reopen;go(v,0x10068cd0,'think-close-callback-rearm');assert 'attachment'in names(v)
 for monster,player in [(0,1),(1,0)]:
  v=VM();v.put(v.W+0x36c,1,1);v.put(v.W+0x374,0);v.monster=v.P if monster else 0;v.player=v.P if player else 0;go(v,0x10068cd0,'think-head-enemy-gates');assert 'assign-handle'not in names(v)
 v=VM();v.put(v.W+0x36c,1,1);v.put(v.W+0x374,0);v.created=0
 go(v,0x10068cd0,'think-create-null',expected_fault=lambda v,e:isinstance(e,KeyError)and e.args[0]==4)
 # Actual collector has no 32-entry limit; its 33rd write overwrites an adjacent sentinel.
 v=VM();edicts(v,[{}]*33);v.args(v.OUT,96,v.CENTER,vm.bits(1));v.put(v.OUT+128,0xdeadca11);go(v,0x1006a0c0,'collector-33rd-write');assert v.r['eax']==33 and v.get(v.OUT+128)==v.P+32*16
 # Think's 32-entry local array has its security cookie immediately after it.
 v=VM();v.put(v.W+0x388,0);v.rng=[0,1];v.collect=[v.P]*33
 go(v,0x10068cd0,'think-collector-cookie-overwrite',expected_fault=lambda v,e:isinstance(e,AssertionError)and 'stack cookie mismatch'in str(e))
 for spelling in ['', 'inX', 'info_roofboss_targetX']:
  v=VM();edicts(v,[{'class':spelling}]);v.args(v.OUT,96,v.CENTER,vm.bits(1));go(v,0x1006a0c0,'collector-class-mismatch');assert v.r['eax']==0
 allpcs={int(i['address'],16)for r in DATA['ranges']for i in r['instructions']};uncovered=sorted(allpcs-covered)
 report=dict(cases=cases,completed_cases=cases-len(failures),expected_fault_cases=len(failures),coverage_metric="instruction addresses reached; includes four expected faulting instructions",decoded_instruction_steps=steps,covered_instructions=len(covered),total_instructions=len(allpcs),uncovered=[dict(address=hex(a),instruction=vm.ins[a])for a in uncovered],groups=groups,expected_native_hazards=failures,vm_sha256=hashlib.sha256(VM_PATH.read_bytes()).hexdigest(),script_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),target_executed=False)
 print(json.dumps(report,indent=2));Path(__file__).with_suffix('.md').write_text('# PASS287 A bounded native instruction fixture report\n\n```json\n'+json.dumps(report,indent=2)+'\n```\n\nExternal engine/helper bodies are explicit mocks. This is static instruction interpretation, not native execution or gameplay verification. Uninitialized stack reads are exposed as expected faults; undefined VectorAngles input is recorded and opaque output supplied explicitly.\n',encoding='utf8')
if __name__=='__main__':run()
