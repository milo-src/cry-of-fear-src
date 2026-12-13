"""PASS288 static CRCrazy instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('rcrazy_vm',VM_PATH)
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
 p=Path(__file__).with_name('p288_a.json')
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
 W,V,VT,G,P,PV,PVT,A,AV,ED,STR=0x30000,0x31000,0x32000,0x33000,0x40000,0x41000,0x42000,0x44000,0x45000,0x50000,0x62000
 def put(self,a,v,n=4):
  if a<4096:raise KeyError(('invalid-write',a,n))
  return super().put(a,v,n)
 def width(self,x):return 128 if x.startswith('XMMWORD PTR')else super().width(x)
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.result=0xaabbccdd;self.rng=[];self.alive=1;self.hit=self.P;self.classes=[7,7];self.base_mask=0x40;self.cvar=16.9;self.force=20.;self.created=self.ED;self.allocated=self.P;self.offsetentity=0;self.isplayer=1
  for start,length in [(self.W,0x400),(self.V,0x300),(self.P,0x700),(self.PV,0x300),(self.A,0x700),(self.AV,0x300),(self.G,0xa0)]:
   for i in range(length):self.put(start+i,0,1)
  for obj,v,vt in [(self.W,self.V,self.VT),(self.P,self.PV,self.PVT),(self.A,self.AV,self.PVT)]:
   self.put(obj,vt);self.put(obj+4,v);self.put(v+0x20c,v+0x800);self.put(v+0x800+0x7c,obj)
   for off in [0x30,0x50,0x54,0xbc,0xd0,0x13c,0x144,0x238]:self.put(vt+off,0x770000+off)
  self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G+0x98,self.STR);self.text(self.STR,'monster_rcrazy');self.text(self.STR+0x100,'custom.mdl')
  self.put(self.W+0x7c,0x778899aa);self.put(0x102267dc,vm.bits(100));self.put(0x102267e0,vm.bits(10.9));self.put(0x102267e4,vm.bits(20.9));self.put(self.ED+0x80+0x20c,self.ED);self.put(self.ED+0x7c,0)
  for off,x in [(0x28,1.),(0x2c,.5),(0x30,-1.),(0x40,.25),(0x44,-.5),(0x48,1.)]:self.put(self.G+off,vm.bits(x))
  for r in DATA['raw']:
   for i,x in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,x,1)
  for a in [0x10222f9c,0x10223044,0x10222f50,0x1022302c,0x1022305c,0x102230b0]:self.put(a,0x780000+(a&0xfff))
 def args(self,*xs):
  for i,x in enumerate(xs):self.put(0x8004+4*i,x)
 def call(self,target):
  a=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=self.result;cleanup=0
  if target==0x7800b0:name='rng';e=(name,vm.signed(a(0)),vm.signed(a(1)));assert self.rng,e;result=self.rng.pop(0)
  elif target==0x780f9c:name='create-edict';e=(name,);result=self.created
  elif target==0x780044:name='allocate';e=(name,a(0),a(1));result=self.allocated
  elif target==0x780f50:name='setmodel';e=(name,a(0),a(1))
  elif target==0x78002c:name='cvar';e=(name,self.string(a(0)));self.st0=self.cvar;self.fpu_depth+=1;self.fp_pushes+=1
  elif target==0x78005c:name='offsetent';e=(name,a(0));result=self.offsetentity
  elif target==0x7700bc:name='alive';e=(name,cx);result=self.alive
  elif target==0x7700d0:name='isplayer';e=(name,cx);result=self.isplayer
  elif target==0x770050:name='classify';e=(name,cx);result=self.classes.pop(0)
  elif target==0x770030:name='precache-virtual';e=(name,cx)
  elif target==0x77013c:name='monster-init';e=(name,cx)
  elif target==0x770238:name='hook238';e=(name,cx);result=self.r['eax']
  elif target==0x770144:name='death-virtual144';e=(name,cx,self.get(cx+0x7c))
  elif target==0x770054:name='owner-death';e=(name,cx,a(0));cleanup=4
  elif target==0x10087950:name='melee';e=(name,cx,*[a(i)for i in range(5)]);cleanup=20;result=self.hit
  elif target==0x100bf310:name='base-event';e=(name,cx,a(0));cleanup=4
  elif target==0x100bf880:name='base-mask';e=(name,cx);result=self.base_mask
  elif target==0x10087da0:name='force';e=(name,cx,a(0));cleanup=4;self.st0=self.force;self.fpu_depth+=1;self.fp_pushes+=1
  elif target==0x1008bc50:name='damage';e=(name,cx,*[a(i)for i in range(4)]);cleanup=16
  elif target==0x1008ac70:name='gib-decision';e=(name,cx,a(0));cleanup=4;result=0
  elif target==0x10087940:raise AssertionError('original alwaysfalse gibdecision')
  elif target==0x100befc0:name='award';e=(name,cx,a(0),a(1));cleanup=8
  elif target==0x100fc9f0:name='sound';e=(name,*[a(i)for i in range(7)])
  elif target==0x10116990:name='precache-model';e=(name,a(0))
  elif target==0x10116a30:name='precache-sound';e=(name,a(0))
  elif target==0x1011a030:name='bounds';e=(name,a(0),tuple(self.get(a(1)+i*4)for i in range(3)),tuple(self.get(a(2)+i*4)for i in range(3)))
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(e)
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=cleanup;self.r.update(eax=result&0xffffffff,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(6):self.r['xmm'+str(i)]=0x7fc01234
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   assert self.steps<30000;t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['cvtpd2ps','movsd','movq','unpcklps','addsd','mulsd','subsd','neg','jb','ucomisd','sqrtsd','fstp']:
    self.trace.append(pc);self.steps+=1
    if op in ['movq','movsd']:self.wr(ps[0],self.rd(ps[1]))
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='neg':x=self.rd(tail);self.flag(0,x,self.width(tail));self.wr(tail,-x)
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='jb':nxt=int(tail,16)if self.c else nxt
    elif op=='ucomisd':
     x,y=[vm.doublevalue(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    elif op=='fstp':
     assert self.fpu_depth==1
     if tail!='st(0)':self.wr(tail,vm.bits(self.st0))
     self.fpu_depth-=1;self.fp_pops+=1;self.st0=None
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
 DATA=prepare();cases=steps=0;covered=set();groups={};faults=[];nan=float('nan');f=vm.f32
 def go(v,entry,group,fault=None):
  nonlocal cases,steps
  old={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};body=0x1006a2c0 if entry==0x1006ac00 else entry
  ends={int(i['address'],16)for r in DATA['ranges']if int(r['entry'],16)==body for i in r['instructions']if i['instruction'].startswith('ret')}
  try:v.run(entry,ends)
  except (KeyError,AssertionError)as ex:
   if fault is None:raise
   assert fault(v,ex),(group,hex(v.trace[-1]),ex);faults.append(dict(group=group,pc=hex(v.trace[-1]),fault=str(ex)))
  else:
   assert fault is None;assert old=={r:v.r[r]for r in old},(group,old,v.r)
   covered.add(v.pc);steps+=1;t=vm.ins[v.pc].split();clean=int(t[1],0)if len(t)>1 else 0
   assert v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4+clean;assert v.r['esp']==old['esp']+4+clean
   assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  cases+=1;steps+=v.steps;covered.update(v.trace);groups[group]=groups.get(group,0)+1
 def names(v):return[e[0]for e in v.events]
 def equal(a,b):assert a==b or(math.isnan(vm.value(a))and math.isnan(vm.value(b))),(hex(a),hex(b))
 def cvt(x):return 0x80000000 if not math.isfinite(f(x))or f(x)>=2147483648 or f(x)<-2147483648 else int(f(x))&0xffffffff
 for entry,provided,edict,existing in itertools.product([0x1006a2c0,0x1006ac00],[0,1],[0,1],[0,1]):
  v=VM();v.args(v.V if provided else 0);v.put(v.V+0x20c,v.ED if edict else 0);v.put(v.ED+0x7c,v.A if existing else 0);v.put(v.P+8,0x1234);go(v,entry,'factory')
  reuse=existing and(edict or not provided);assert v.r['eax']==(v.A if reuse else v.P)
  if not reuse:assert v.get(v.P)==0x101b831c and v.get(v.P+4)==(v.V if provided else v.ED+0x80)and v.get(v.P+8)==0x1234
 for entry,mode in itertools.product([0x1006a2c0,0x1006ac00],['create','allocate']):
  v=VM();v.args(0 if mode=='create'else v.V);v.created=0;v.allocated=0;v.put(v.V+0x20c,0)
  go(v,entry,'factory-'+mode+'-null',fault=lambda v,e:isinstance(e,KeyError))
 for pitch,index in itertools.product([0,9],[0,1,2]):
  v=VM();v.rng=[pitch,index];go(v,0x1006a320,'alert');assert v.events==[('rng',0,9),('rng',0,2),('sound',v.V+0x800,2,v.get(0x10212bf0+index*4),vm.bits(1),vm.bits(.8),0,pitch+95)]
 for entry in [0x1006a380,0x1006a390]:
  v=VM();v.args(0x12345678,0x87654321);go(v,entry,'zero-overrides');assert v.r['eax']==0
 for custom in [0,1,7,0x80000000,0xffffffff]:
  v=VM();v.put(v.W+0x350,custom);go(v,0x1006a3a0,'classify');assert v.r['eax']==(custom or 7)
 for event,hit,flags,classes,damage in itertools.product([0,1,2,3,4],[0,1],[0,8,32,0x800],[ [0],[1,1],[1,0],[2,0],[7,7] ],[10.9,nan]):
  v=VM();v.args(v.STR+0x200);v.put(v.STR+0x200,event);v.hit=v.P if hit else 0;v.classes=list(classes);v.rng=[-3,0];v.put(v.PV+0x1a8,flags);v.put(0x102267e0,vm.bits(damage));v.put(0x102267e4,vm.bits(damage+10))
  go(v,0x1006a3c0,'animation-events')
  if event not in[1,2,3]:assert names(v)==['base-event'];continue
  e=v.events[0];assert e==('melee',v.W,vm.bits(55),cvt(damage+10 if event==3 else damage),4,0,0)
  if hit and flags&0x28:
   basis=[1.,.5,-1.]if event==3 else[.25,-.5,1.];sign=1 if event==2 else-1
   for i,b in enumerate(basis):equal(v.get(v.PV+0x20+4*i),vm.bits(f(sign*f(b*100))))
   assert v.get(v.PV+0x68)==vm.bits(5)and v.get(v.PV+0x70)==vm.bits(-18 if event==1 else 18 if event==2 else 0)
  sounded=not hit or(classes[0]!=0 and classes[1]!=1);assert ('sound'in names(v))==sounded
  if sounded:assert v.events[-1]==('sound',v.V+0x800,1,v.get(0x10212bfc if hit else 0x10212c00),vm.bits(1),vm.bits(.8),0,97)
 for activity,deadline,now in itertools.product([0,0x1a,0x1b,0x1e,0xffffffff],[9.,10.,11.,nan],[10.,nan]):
  v=VM();v.put(v.W+0x214,activity);v.put(v.W+0x368,vm.bits(deadline));v.put(v.G,vm.bits(now));go(v,0x1006a640,'ignore-conditions');assert v.r['eax']==(v.base_mask|0x300 if activity==0x1e and deadline>=now else v.base_mask)
  equal(v.get(v.W+0x368),vm.bits(f(now+2)if activity in[0x1a,0x1b]and now>deadline else deadline))
 for latched,health,flag in itertools.product([0,0x80,0x100],[0.,-99.,-100.,nan],[0,0x20,0x2000]):
  v=VM();v.args(v.AV,2);v.put(v.W+0x2ec,latched);v.put(v.V+0x164,vm.bits(health));v.put(v.V+0x1a8,flag);v.put(v.AV+0x20c,0);go(v,0x1006a6b0,'rcrazy-death')
  if latched&0x80:assert names(v)==['gib-decision']and v.get(v.W+0x2ec)==latched
  else:
   assert v.get(v.W+0x2ec)==latched|0x80 and v.get(v.W+0x180)==0x100 and v.get(v.W+0x228)==8
   assert ('death-virtual144'in names(v))==bool(flag&0x20);assert v.get(v.W+0x7c)==(0 if flag&0x20 else 0x778899aa)
   assert v.get(v.V+0x164)==(0 if health< -99 else vm.bits(health));assert names(v)[:2]==['offsetent','sound']
 for valid,isplayer,special in itertools.product([0,1],[0,1],[0,0x4000000]):
  v=VM();v.args(v.AV,1);v.put(v.AV+0x800+0x7c,v.A if valid else 0);v.isplayer=isplayer;v.put(v.W+0x200,special);v.put(v.A+0x670,0xffffffff);v.put(v.A+0x674,9);v.put(v.V+0x19c,v.PV+0x800);go(v,0x1006a6b0,'rcrazy-death-actors')
  eligible=valid and isplayer;assert ('award'in names(v))==bool(eligible);assert 'owner-death'in names(v)
  assert v.get(v.A+0x670)==(0 if eligible and special else 0xffffffff);assert v.get(v.A+0x674)==(10 if eligible and not special else 9)
 for model in [0,0x100]:
  v=VM();v.put(v.V+0xb8,model);go(v,0x1006a820,'precache');assert v.events==[('precache-model',v.STR+model if model else 0x101b8560)]+[('precache-sound',v.get(a))for a in [0x10212bfc,0x10212c00,0x10212bf0,0x10212bf4,0x10212bf8]]
 for x in [0.,1.9,-1.9,nan,float('inf'),2147483648.,-2147483648.,90.99]:
  v=VM();v.cvar=x;go(v,0x1006a880,'yaw-cvar');equal(v.get(v.V+0xb0),vm.bits(float(vm.signed(cvt(x)))));assert v.events==[('cvar','cof_monsterhumanyawspeed')]
 for scale,health,model in itertools.product([0.,16.9,-16.9,nan,2147483648.],[0.,-0.,1.,nan],[0,0x100]):
  v=VM();v.cvar=scale;v.put(v.V+0x164,vm.bits(health));v.put(v.V+0xb8,model);go(v,0x1006a8c0,'spawn')
  k=cvt(scale);positive=vm.bits(float(vm.signed(k)));negative=vm.bits(float(vm.signed((-k)&0xffffffff)))
  assert names(v)==['precache-virtual','setmodel','cvar','bounds','monster-init'];assert v.events[3]==('bounds',v.V,(negative,negative,0),(positive,positive,vm.bits(72)))
  equal(v.get(v.V+0x164),vm.bits(100 if health==0 else health));assert v.get(v.V+0x108)==4 and v.get(v.V+0x10c)==3 and v.get(v.W+0x31c)==247
  assert [v.get(v.V+o)for o in[0x178,0x17c,0x180]]==[0,0,vm.bits(28)]and v.get(v.W+0x208)==vm.bits(.5)and v.get(v.W+0x224)==0 and v.get(v.W+0x304)==0x340
 for bits,damage,alive,blocked,delta in itertools.product([0,2,3,0x2002],[0.,10.,nan],[0,1],[0,1],[(0.,0.,0.),(3.,4.,0.),(nan,0.,0.)]):
  v=VM();v.args(v.AV,v.PV,vm.bits(damage),bits);v.alive=alive;v.put(v.W+0x1fc,blocked,1)
  for i,x in enumerate(delta):v.put(v.V+8+4*i,vm.bits(x))
  go(v,0x1006aa10,'damage')
  assert ('force'in names(v))==(bits==2);assert ('hook238'in names(v))==bool(alive and not blocked);e=v.events[-1];assert e[:4]==('damage',v.W,v.AV,v.PV)and e[-1]==bits
  equal(e[4],vm.bits(f(damage*.3)if bits==2 else damage));assert v.r['eax']==v.result
  if bits==2:
   x,y,z=delta;length=f(math.sqrt(f(f(f(y*y)+f(x*x))+f(z*z))));unit=(0.,0.,1.)if length==0 else tuple(f(q*f(1/length))for q in delta)
   for i,q in enumerate(unit):equal(v.get(v.V+0x20+4*i),vm.bits(f(q*f(v.force))))
 # Callback mutation tests: original instructions must reload only the fields they actually reread.
 for event in [1,2,3]:
  v=VM();v.args(v.STR+0x200);v.put(v.STR+0x200,event);v.rng=[0,0]
  def change_basis(q):
   q.put(q.P+4,q.AV);q.put(q.AV+0x1a8,8)
   for off in [0x28,0x2c,0x30,0x40,0x44,0x48]:q.put(q.G+off,vm.bits(2))
  v.hooks['melee']=change_basis;go(v,0x1006a3c0,'event-callback-reloads')
  assert all(v.get(v.AV+0x20+i*4)==vm.bits(200 if event==2 else-200)for i in range(3))
 v=VM();v.base_mask=0x80000001
 def mask_change(q):q.put(q.W+0x214,0x1e);q.put(q.W+0x368,vm.bits(20))
 v.hooks['base-mask']=mask_change;go(v,0x1006a640,'mask-callback-reloads');assert v.r['eax']==0x80000301
 v=VM();v.cvar=90.99;v.hooks['cvar']=lambda q:q.put(q.W+4,q.PV);go(v,0x1006a880,'yaw-callback-reloads');assert v.get(v.PV+0xb0)==vm.bits(90)and v.get(v.V+0xb0)==0
 v=VM();v.hooks['precache-virtual']=lambda q:q.put(q.W+4,q.PV);v.hooks['setmodel']=lambda q:q.put(q.W+4,q.AV);v.hooks['bounds']=lambda q:q.put(q.W+4,q.V)
 go(v,0x1006a8c0,'spawn-callback-reloads');assert v.events[1][1]==v.PV+0x800 and v.events[3][1]==v.AV and v.get(v.V+0x10c)==3 and v.get(v.AV+0x10c)==0
 v=VM();v.args(v.AV,v.PV,vm.bits(10),2);v.put(v.V+8,vm.bits(3));v.put(v.V+12,vm.bits(4))
 def force_change(q):
  q.put(q.W+4,q.PV)
  for i in range(3):q.put(q.PV+0x20+i*4,vm.bits(5));q.put(q.V+8+i*4,vm.bits(100))
 v.hooks['force']=force_change;v.hooks['alive']=lambda q:q.put(q.W+0x1fc,1,1);go(v,0x1006aa10,'damage-callback-reloads')
 for i,x in enumerate([.6,.8,0.]):equal(v.get(v.PV+0x20+4*i),vm.bits(f(5+f(f(x)*20))))
 assert 'hook238'not in names(v)and v.events[-1][4]==vm.bits(3)
 allpcs={int(i['address'],16)for r in DATA['ranges']for i in r['instructions']};uncovered=sorted(allpcs-covered)
 report=dict(cases=cases,completed_cases=cases-len(faults),expected_fault_cases=len(faults),decoded_instruction_steps=steps,covered_instructions=len(covered),total_instructions=len(allpcs),uncovered=[dict(address=hex(a),instruction=vm.ins[a])for a in uncovered],groups=groups,expected_native_hazards=faults,vm_sha256=hashlib.sha256(VM_PATH.read_bytes()).hexdigest(),script_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),target_executed=False)
 print(json.dumps(report,indent=2));Path(__file__).with_suffix('.md').write_text('# PASS288 A bounded decoded-instruction fixture report\n\n```json\n'+json.dumps(report,indent=2)+'\n```\n\nOriginal DLL not executed; external helpers/engine are explicit mocks. Coverage counts reached addresses, including four expected faulting accesses. Five gib-action instructions and one CRT sqrt fallback remain static-only.\n',encoding='utf8')
if __name__=='__main__':run()
