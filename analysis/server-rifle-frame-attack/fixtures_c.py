"""PASS286 static rifle frame instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('rifle_controls_vm',VM_PATH)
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
 p=Path(__file__).with_name('audit-c.json')
 if not p.exists():p=Path(__file__).with_name('audit-c.json')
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
 W,V,VT,G,G2,P,P2=0x30000,0x31000,0x32000,0x33000,0x34000,0x40000,0x44000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.result=0xaabbccdd;self.rng=[5,9,0,15];self.duration=.5
  for i in range(0x210):self.put(self.W+i,0,1)
  self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.W+0x160,self.P);self.put(self.W+0x1cc,vm.bits(100));self.put(self.W+0x144,100)
  for off in [0x178,0x17c,0x198,0x1c0]:self.put(self.VT+off,0x770000+off)
  self.put(self.V+0x20c,0x61000)
  for p in [self.P,self.P2]:
   for off in [0x3aa,0x3bc,0x3c0,0x21f0,0x22b0]:self.put(p+off,0)
   self.put(p+4,p+0x1000);self.put(p+0x21f0,vm.bits(100))
   for off in [0x20,0x24,0x184,0x1a8,0x274]:self.put(p+0x1000+off,0)
   self.put(p+0x1000+0x20c,p+0x1800);self.put(p+0x1000+0x21c,77)
  self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(50))
  self.put(0x101a1390,vm.bits(1));self.put(0x101a9900,vm.doublebits(.33),8);self.put(0x101a1e28,vm.doublebits(.35),8)
  self.put(0x10226477,0,1);self.put(0x102266c4,91);self.put(0x102265cc,92)
  for cell in [0x10223000,0x10223004,0x10223008,0x1022301c,0x10223070,0x102230b0]:self.put(cell,0x780000+(cell&0xff))
  self.put(0x8004,0x12345678)
 def call(self,target):
  a=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=self.result
  if target==0x780000:name='begin';e=(name,*[a(i)for i in range(4)])
  elif target==0x780004:name='end';e=(name,)
  elif target==0x780008:name='byte';e=(name,a(0))
  elif target==0x78001c:name='coord';e=(name,a(0))
  elif target==0x100fc9f0:name='sound';e=(name,*[a(i)for i in range(7)])
  elif target==0x100f91b0:name='punch';e=(name,cx,*[a(i)for i in range(3)]);self.r['esp']+=12
  elif target==0x10067b90:name='eject';e=(name,cx,self.get(self.W+0x200),self.get(self.W+0x1e4))
  elif target==0x10119c00:name='fade';e=(name,a(0),tuple(self.get(a(1)+4*i)for i in range(3)),*[a(i)for i in range(2,6)])
  elif target==0x10119de0:name='shake';e=(name,*[a(i)for i in range(5)])
  elif target==0x7800b0:name='rng';e=(name,a(0),a(1));result=self.rng.pop(0)
  elif target in [0x770178,0x77017c]:name='start'if target==0x770178 else'stop';e=(name,cx,self.get(self.W+0x140),self.get(self.W+0x148))
  elif target==0x770198:name='anim';e=(name,cx,a(0),a(1),a(2),self.get(self.W+0x128),self.get(self.W+0x106,1));self.r['esp']+=12
  elif target==0x10066f60:name='postzoom';e=(name,cx,self.get(self.W+0x106,1))
  elif target==0x7701c0:name='reload';e=(name,cx,self.get(self.W+0x208,1))
  elif target==0x100f5da0:name='jumped';e=(name,cx);result=int(self.get(cx+0x3aa,1)!=0)
  elif target==0x780070:name='model';e=(name,a(0));result=0xabcdef
  elif target==0x1000f390:name='duration';e=(name,a(0),a(1));self.st0=self.duration
  elif target==0x1011d560:name='base';e=(name,cx)
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(e)
  if name in self.hooks:self.hooks[name](self)
  self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   assert self.steps<3000
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['cvtpd2ps','addsd','jb','ucomisd','sqrtsd']:
    self.trace.append(pc);self.steps+=1
    if op=='ucomisd':
     x,y=[vm.doublevalue(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    elif op=='jb':nxt=int(tail,16)if self.c else nxt
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    else:self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
   else:
    candidates={nxt}
    if op.startswith('j')and tail.startswith('0x'):candidates.add(int(tail,16))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data=prepare();cases=steps=0;covered=set();groups={};f=vm.f32;nan=float('nan')
 def go(v,group):
  nonlocal cases,steps
  old={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x10066540,{0x10066f50})
  assert old=={r:v.r[r]for r in old};assert v.get(v.r['esp'])==0xdeadbeef and v.get(0x8004)==0x12345678
  assert vm.ins[v.pc]=='ret';v.pc=v.get(v.r['esp']);v.r['esp']+=4;assert v.pc==0xdeadbeef and v.r['esp']==old['esp']+4
  assert v.events[-1]==('base',v.W) and v.r['eax']==v.result
  cases+=1;steps+=v.steps+1;covered.update(v.trace);covered.add(0x10066f50);groups[group]=groups.get(group,0)+1
 def names(v):return[e[0]for e in v.events]
 def anims(v):return[e[2]for e in v.events if e[0]=='anim']
 def eq(a,b):assert a==vm.bits(b)or(math.isnan(vm.value(a))and math.isnan(b)),(hex(a),b)
 # Raised, button, stamina, cooldown: no debit, strict ordered cooldown, mixed BYTE.
 for raised,button,stamina,held,deadline in itertools.product([0,1,255],[0,0x1000],[0.,.999,1.,2.,nan,float('inf')],[0,1],[9.,10.,11.,nan]):
  v=VM();v.put(v.W+0x106,raised,1);v.put(v.P+0x1000+0x184,button);v.put(v.P+0x21f0,vm.bits(stamina));v.put(v.P+0x3bc,0xaabbcc00|held);v.put(v.P+0x3c0,vm.bits(deadline));go(v,'hold-breath')
  allow=raised!=0 and button!=0 and stamina>=1 and held==0 and 10>deadline
  assert names(v)==(['begin','byte','end','sound','base']if allow else['base'])
  assert v.get(v.P+0x3bc)==(0xaabbcc01 if allow else 0xaabbcc00|held);assert v.get(v.P+0x21f0)==vm.bits(stamina)
  if allow:assert v.events[0]==('begin',8,91,0,v.P+0x1800)and v.events[1]==('byte',1);eq(v.get(v.P+0x3c0),11)
 # Cock phase uses signed clear for non-raised, > deadlines, per-callback fresh phase/time.
 for raised,state,deadline in itertools.product([0,1],[0,1,2,3,0xffffffff],[9.,10.,11.,nan]):
  v=VM();v.put(v.W+0x106,raised,1);v.put(v.W+0x1f8,state);v.put(v.W+0x1fc,vm.bits(deadline));go(v,'cock')
  active=raised and state in [1,2]and 10>deadline
  expect=0 if not raised and vm.signed(state)>0 else(2 if state==1 else 0)if active else state
  assert v.get(v.W+0x1f8)==expect
  assert names(v)==(['sound','punch','base']if active else['base'])
  if active:
   assert v.events[0][2:4]==(1,0x101b7790 if state==1 else 0x101b77b4)
   assert v.events[1]==('punch',v.P,0,0,vm.bits(15 if state==1 else -15))
   if state==1:eq(v.get(v.W+0x1fc),f(10+.33))
 # Ejection clears before callback; only mode2 decrements without capacity/finite guard.
 for mode,clip,deadline in itertools.product([0,1,2,3,0xffffffff],[0,1,0x80000000,0xffffffff],[9.,10.,11.,nan]):
  v=VM();v.put(v.W+0x200,mode);v.put(v.W+0x1e4,clip);v.put(v.W+0x204,vm.bits(deadline));go(v,'eject')
  take=mode!=0 and 10>deadline;result=(clip-1)&0xffffffff if take and mode==2 else clip
  assert v.get(v.W+0x200)==(0 if take else mode)and v.get(v.W+0x1e4)==result
  if take:assert v.events[0]==('eject',v.W,0,result)
 # Script active counter branch: button union, signed threshold, wrapped increment.
 for buttons,count,need,luck in itertools.product([0,1,0x800,0x801,2],[0,0x7fffffff,0xffffffff],[0,1,0x80000000],[0,2]):
  v=VM();v.put(v.W+0x140,2);v.put(v.P+0x22b0,buttons);v.put(v.W+0x148,count);v.put(v.W+0x144,need);v.rng=[5,9,luck,15];go(v,'script-active')
  total=(count+int(bool(buttons&0x801)))&0xffffffff;assert v.get(v.W+0x148)==total
  assert ('stop'in names(v))==(vm.signed(total)>=vm.signed(need));assert names(v)[0]=='fade'
  assert v.events[0]==('fade',v.P,(0,0,0),vm.bits(.5),vm.bits(.5),128,0)
  if buttons&0x801:
   assert [e[1:]for e in v.events if e[0]=='rng']==([(5,9),(5,9),(0,2),(0,15)]if luck==2 else[(5,9),(5,9),(0,2)])
   assert next(e for e in v.events if e[0]=='shake')==('shake',v.P+0x1008,vm.bits(9),vm.bits(5),vm.bits(.15),vm.bits(2))
 # Script preparation: no same-frame fallthrough from forced settle to Start.
 for state,deadline in itertools.product([0,1,2,5,0xffffffff],[9.,10.,11.,nan]):
  v=VM();v.put(v.W+0x140,1);v.put(v.W+0x128,state);v.put(v.W+0x12c,vm.bits(deadline));go(v,'script-prepare')
  take=10>deadline
  assert ('start'in names(v))==(take and state==0)
  if take and state!=0:
   assert anims(v)==[11]and v.get(v.W+0x128)==0 and v.get(v.W+0x140)==1
   eq(v.get(v.W+0x1cc),f(10+.33));eq(v.get(v.W+0x1d8),f(10+.35));eq(v.get(v.W+0x12c),f(10+.33))
 # Forced unzoom repeats exact network release ordering; no own Think cancellation.
 for raised,forced,held in itertools.product([0,1,255],[0,1],[0,1,255]):
  v=VM();v.put(v.W+0x106,raised,1);v.put(0x10226477,forced,1);v.put(v.P+0x3bc,0xaabbcc00|held);v.put(v.W+0x78,0x1234);go(v,'forced-unzoom')
  take=raised!=0 and forced!=0
  if take:
   assert names(v)==['anim','postzoom']+(['begin','byte','end','sound']if held else[])+['begin','coord','byte','byte','end','base'];assert anims(v)==[8]
   assert v.events[1]==('postzoom',v.W,0);assert v.get(v.P+0x3bc)==0xaabbcc00;eq(v.get(v.P+0x1000+0x274),90)
   assert v.events[-6:-1]==[('begin',1,92,0,v.P+0x1800),('coord',vm.bits(666)),('byte',0),('byte',0),('end',)]
  else:assert names(v)==['base']
  assert v.get(v.W+0x78)==0x1234
 # Waiting reload precedes loading low BYTE104; attack-cancel is one BYTE and state2 reset follows.
 for waiting,reloading,cancel,button,state in itertools.product([0,1],[0,1,255],[0,1],[0,1,0x100],[0,2]):
  v=VM();v.put(v.W+0x208,waiting,1);v.put(v.W+0x104,0xaabb0000|(cancel<<8)|reloading);v.put(v.P+0x22b0,button);v.put(v.W+0x128,state);go(v,'reload-flags')
  assert names(v)==(['reload','base']if waiting else['base'])
  want=cancel or(reloading!=0 and button&1!=0);assert v.get(v.W+0x104)==0xaabb0000|(int(bool(want))<<8)|reloading
  assert v.get(v.W+0x128)==(0 if state==2 and reloading==0 else state)
 # Movement independent oracle: gates + requested sequence/order; duration uses actual staged weaponanim.
 for jumped,state,velocity,moveflag,block in itertools.product([0,1],[0,1,2,5,7],[0.,3.,nan],[0,0x40000],[0,1]):
  v=VM();v.put(v.W+0x1cc,vm.bits(0));v.put(v.W+0x1d4,vm.bits(0));v.put(v.W+0x128,state);v.put(v.W+0x178,block,1);v.put(v.P+0x3aa,jumped,1);v.put(v.P+0x1000+0x20,vm.bits(velocity));v.put(v.P+0x1000+0x1a8,moveflag);go(v,'movement')
  state=0 if state==2 else state;expected=[]
  if jumped and not block:
   if state==0:expected.append(20);state=5
  elif state==5:expected.append(21);state=0
  if velocity>0 and moveflag and state not in [5,1]:expected.append(9);state=1
  elif velocity>0 and moveflag and state==1:expected.append(10)
  if (not moveflag or velocity<=0)and state==1:expected.append(11);state=0
  assert anims(v)==expected,(jumped,state,velocity,moveflag,block,anims(v),expected)
  assert v.get(v.W+0x128)==state
  assert [e for e in v.events if e[0]=='duration']==[('duration',0xabcdef,77)]*len(expected)
  assert [e for e in v.events if e[0]=='model']==[('model',0x61000)]*len(expected)
 # Deadline/NaN strict gates and no scope gate for movement.
 for now,primary,tertiary,raised in itertools.product([10.,nan],[9.,10.,11.,nan],[9.,10.,11.,nan],[0,1]):
  v=VM();v.put(v.G,vm.bits(now));v.put(v.W+0x1cc,vm.bits(primary));v.put(v.W+0x1d4,vm.bits(tertiary));v.put(v.W+0x106,raised,1);v.put(v.P+0x3aa,1,1);go(v,'movement-deadlines')
  assert anims(v)==([20]if now>primary and now>tertiary else[])
 # Callback mutation probes distinguish cached/fresh owner, globals, state, float speed and model arguments.
 v=VM();v.put(v.W+0x106,1,1);v.put(v.P+0x1000+0x184,0x1000)
 v.hooks['end']=lambda q:(q.put(q.W+0x160,q.P2),q.put(0x10223188,q.G2));go(v,'mutations')
 assert v.get(v.P+0x3bc,1)==0 and v.get(v.P2+0x3bc,1)==1;eq(v.get(v.P2+0x3c0),51);assert v.events[-2][1]==v.P2+0x1800
 v=VM();v.put(v.W+0x106,1,1);v.put(v.W+0x1f8,1)
 def cock_mut(q):q.put(q.G,vm.bits(20));q.put(q.W+0x160,q.P2)
 v.hooks['punch']=cock_mut;go(v,'mutations');assert names(v)==['sound','punch','sound','punch','base'];assert v.get(v.W+0x1f8)==0 and v.events[2][1]==v.P2+0x1800
 v=VM();v.put(v.W+0x200,2);v.hooks['eject']=lambda q:q.put(q.W+0x200,3);go(v,'mutations');assert v.get(v.W+0x200)==3 and v.get(v.W+0x1e4)==0xffffffff
 v=VM();v.put(v.W+0x208,1,1);v.put(v.W+0x128,2);v.hooks['reload']=lambda q:q.put(q.W+0x104,1,1);v.put(v.P+0x22b0,1);go(v,'mutations');assert v.get(v.W+0x105,1)==1 and v.get(v.W+0x128)==2
 v=VM();v.put(v.W+0x1cc,0);v.put(v.P+0x3aa,1,1)
 v.hooks['anim']=lambda q:q.put(q.P+0x1000+0x21c,99)
 v.hooks['model']=lambda q:q.put(q.P+0x1000+0x21c,42)
 v.hooks['duration']=lambda q:q.put(0x10223188,q.G2);go(v,'mutations');assert('duration',0xabcdef,99)in v.events;eq(v.get(v.W+0x1cc),50.5);eq(v.get(v.W+0x12c),50.5)
 # Cached speed>0, fresh speed NaN: UCOMISS/LAHF/TEST44/JNP deliberately allows unordered nonzero.
 v=VM();v.put(v.W+0x1cc,0);v.put(v.W+0x128,1);v.put(v.P+0x1000+0x1a8,0x40000);v.put(v.P+0x1000+0x20,vm.bits(3))
 v.hooks['jumped']=lambda q:q.put(q.P+0x1000+0x20,vm.bits(nan));go(v,'mutations');assert anims(v)==[10]
 # Forced exit does not re-clear Raised after animation; PostZoom observes its own fresh BYTE.
 v=VM();v.put(v.W+0x106,1,1);v.put(0x10226477,1,1)
 v.hooks['anim']=lambda q:q.put(q.W+0x106,1,1);go(v,'mutations');assert('postzoom',v.W,1)in v.events and v.get(v.W+0x106,1)==1;eq(v.get(v.P+0x1000+0x274),90)
 # Jump entry uses cached BL=0, despite callback now setting reload BYTE; later motion sees fresh BYTE.
 v=VM();v.put(v.W+0x1cc,0);v.put(v.P+0x3aa,1,1);v.hooks['jumped']=lambda q:q.put(q.W+0x104,1,1);go(v,'mutations');assert anims(v)==[20]and v.get(v.W+0x104,1)==1
 # Sound may alter owner before view impulse; state is reread after impulse, not after sound alone.
 v=VM();v.put(v.W+0x106,1,1);v.put(v.W+0x1f8,1)
 v.hooks['sound']=lambda q:(q.put(q.W+0x160,q.P2),q.put(q.W+0x1f8,7));go(v,'mutations');assert v.events[1][1]==v.P2 and v.get(v.W+0x1f8)==7
 # Script block retains P across RNGs for shake, reloads P for optional sound.
 v=VM();v.put(v.W+0x140,2);v.put(v.P+0x22b0,1);v.rng=[5,9,2,15]
 v.hooks['rng']=lambda q:q.put(q.W+0x160,q.P2);go(v,'mutations')
 assert next(e for e in v.events if e[0]=='shake')[1]==v.P+0x1008 and next(e for e in v.events if e[0]=='sound')[1]==v.P2+0x1800
 # Callback phase can move state2 -> state1, allowing preparation block in the same frame.
 v=VM();v.put(v.W+0x140,2);v.put(v.W+0x144,0);v.hooks['stop']=lambda q:q.put(q.W+0x140,1);go(v,'mutations');assert names(v)==['fade','stop','start','base']
 # Model durations are unfiltered; negative duration permits initial+loop animations in one frame.
 for dur in [-1.,0.,.5,nan,float('inf')]:
  v=VM();v.duration=dur;v.put(v.W+0x1cc,0);v.put(v.P+0x1000+0x20,vm.bits(3));v.put(v.P+0x1000+0x1a8,0x40000);go(v,'duration-specials')
  assert anims(v)==([9,10]if dur<0 else[9]);eq(v.get(v.W+0x1cc),f(10+dur));eq(v.get(v.W+0x12c),f(10+dur))
 # Delayed reload uses BYTE208 only; untouched neighboring bytes never act as flags.
 v=VM();v.put(v.W+0x208,0xaabbcc00);v.put(v.W+0x104,0xaabb0000);go(v,'byte-widths');assert names(v)==['base']
 # Scope hold-cooldown floating-point add is single precision, unlike cock .33 double addition.
 for now in [16777216.,float('inf'),nan]:
  v=VM();v.put(v.G,vm.bits(now));v.put(v.W+0x106,1,1);v.put(v.P+0x1000+0x184,0x1000);v.put(v.W+0x1cc,vm.bits(float('inf')));go(v,'time-specials')
  if now>0:eq(v.get(v.P+0x3c0),f(f(now)+1));assert('byte',1)in v.events
  else:assert names(v)==['base']
 # Stage frame entry owner NULL is not a full guard: later velocity owner dereference faults.
 v=VM();v.put(v.W+0x160,0)
 try:v.run(0x10066540,{0x10066f50});raise AssertionError('missing NULL fault')
 except KeyError:assert 0x10066b24 in v.trace
 cases+=1;steps+=v.steps;covered.update(v.trace);groups['null-owner-fault']=1
 missing=sorted(set(vm.ins)-covered)
 assert missing==[0x10066b4f,0x10066e0f],list(map(hex,missing))
 result=dict(cases=cases,steps=steps,instructions=len(vm.ins),covered=len(covered),uncovered=[hex(x)for x in missing],groups=groups,target_executed=False)
 print(json.dumps(result,indent=2));return result

if __name__=='__main__':run()

