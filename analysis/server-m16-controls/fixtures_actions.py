"""PASS279 actual decoded native actions; engine boundaries are explicit mocks."""
from pathlib import Path
import hashlib,importlib.util,itertools,json,math
P=Path(__file__).resolve().parent;VP=P.parent/'server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('m16279_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
J=json.loads((P/('audit-actions.json'if(P/'audit-actions.json').exists()else'audit-actions.json')).read_text(encoding='utf8'))
for b in J['ranges']:
 ins={int(i['address'],16):i['instruction']for i in b['instructions']};order=sorted(ins);n.ins.update(ins);n.nextpc.update(zip(order,order[1:]+[int(b['end_exclusive'],16)]))
BOUNDS={int(b['entry'],16):int(b['end_exclusive'],16)for b in J['ranges']}
class VM(n.VM):
 W,V,P,PV,P2,PV2,G,S,VT,PVT=0x20000,0x21000,0x30000,0x34000,0x40000,0x44000,0x50000,0x60000,0x70000,0x71000
 def __init__(self):
  super().__init__();self.hooks={};self.rng=[0];self.vector_calls=0
  for a,length in[(self.W,0x300),(self.V,0x300),(self.P,0x3000),(self.PV,0x300),(self.P2,0x3000),(self.PV2,0x300),(self.G,0x100)]:
   for off in range(length):self.put(a+off,0,1)
  for r in J['raw']:
   for i,x in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,x,1)
  for a,x in[(self.W,self.VT),(self.W+4,self.V),(self.W+0x160,self.P),(self.P,self.PVT),(self.P+4,self.PV),(self.P2,self.PVT),(self.P2+4,self.PV2),(self.V+0x20c,0x80000),(self.PV+0x20c,0x81000),(self.PV2+0x20c,0x82000),(0x10223188,self.G),(self.G,n.bits(10)),(self.G+0x98,self.S),(self.W+0x1e4,5),(self.W+0x1fc,42),(self.W+0x168,9),(self.P+0x21f0,n.bits(20)),(self.P2+0x21f0,n.bits(30)),(self.P+0x2288,123),(self.P2+0x2288,456),(0x10226490,19),(0x10231f50,0x55),(0x10226854,n.bits(12.75))]:self.put(a,x)
  for off in[8,0x190,0x198,0x1c0,0x17c]:self.put(self.VT+off,0x770000+off)
  for off in[8,0x6c,0x104,0x228]:self.put(self.PVT+off,0x780000+off)
  for cell in[0x10223000,0x10223004,0x10223008,0x10223010,0x10223020,0x10223064,0x102230b0,0x10223134]:self.put(cell,cell)
  for off,x in[(0x1cc,9),(0x1d0,9),(0x1d8,9),(0x1b0,9),(0x198,.25),(0x19c,.5),(0x18c,.1),(0x190,.2),(0x194,.3)]:self.put(self.W+off,n.bits(x))
  for off,vec in[(0x28,[1,0,0]),(0x34,[0,0,1]),(0x40,[0,1,0])]:
   for i,x in enumerate(vec):self.put(self.G+off+4*i,n.bits(x))
  for base in[self.V,self.PV,self.PV2]:
   for off,vec in[(8,[10,20,30]),(0x178,[1,2,3]),(0x50,[4,5,6]),(0x68,[1,2,3]),(0x74,[4,5,6])]:
    for i,x in enumerate(vec):self.put(base+off+4*i,n.bits(x))
 def run(self,pc,stop):
  allpcs=set(n.ins)|set(n.nextpc.values())
  while pc not in stop:
   op,_,tail=n.ins[pc].partition(' ');ps=tail.split(',');nxt=n.nextpc[pc]
   if op in('jae','addsd','cvtpd2ps'):
    self.trace.append(pc);self.steps+=1
    if op=='jae':nxt=int(tail,16)if not self.c else nxt
    elif op=='addsd':self.wr(ps[0],n.doublebits(n.doublevalue(self.rd(ps[0]))+n.doublevalue(self.rd(ps[1]))))
    else:self.wr(ps[0],n.bits(n.doublevalue(self.rd(ps[1]))))
    pc=nxt
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0x89abcdef;pop=0;ecx=self.r['ecx'];name='';data=()
  if target in[0x770008,0x780008]:name='scheduleW'if target==0x770008 else'scheduleP';assert ecx==(self.W if target==0x770008 else self.get(self.W+0x160));data=(ecx,arg(0));pop=4
  elif target==0x770198:name='anim';assert ecx==self.W and(arg(1),arg(2))==(1,0);data=(arg(0),);pop=12
  elif target in[0x770190,0x7701c0]:name='empty'if target==0x770190 else'swapreload';assert ecx==self.W
  elif target==0x100ea240:name='playeranim';assert ecx==self.get(self.W+0x160)and arg(1)==0;data=(ecx,self.string(arg(0)));pop=8
  elif target==0x102230b0:name='rng';data=(arg(0),arg(1));result=self.rng.pop(0)
  elif target==0x10119de0:name='shake';data=(arg(0),*[arg(i)for i in range(1,5)])
  elif target==0x10119c00:name='fade';data=(arg(0),*[self.get(arg(1)+4*i)for i in range(3)],*[arg(i)for i in range(2,6)])
  elif target==0x100f3d90:name='hint';assert ecx==self.get(self.W+0x160)and arg(1)==0;data=(ecx,arg(0));pop=8
  elif target==0x100fc9f0:name='sound';data=tuple(arg(i)for i in range(7))
  elif target==0x78006c:name='killed';assert ecx==self.get(self.W+0x160)and(arg(0),arg(1))==(self.get(ecx+4),1);assert self.get(arg(0)+0x164)==0;data=(ecx,*[arg(i)for i in range(2)]);pop=8
  elif target in[0x780104,0x780228]:
   name='eye'if target==0x780104 else'origin';assert ecx==self.get(self.W+0x160);data=(ecx,arg(0));pop=4
   for i,x in enumerate([11,22,33]if name=='origin'else[21,32,43]):self.put(arg(0)+4*i,n.bits(x))
   result=arg(0)
  elif target==0x10116a40:name='playsfx';data=(self.string(arg(0)),*[arg(i)for i in range(1,8)]);assert data[1:3]==(0,1)and data[-1]==1
  elif target==0x1011cf70:name='shell';data=tuple([self.get(arg(0)+4*i)for i in range(3)]+[self.get(arg(1)+4*i)for i in range(3)]+[arg(i)for i in range(2,5)])
  elif target==0x10223000:name='begin';data=tuple(arg(i)for i in range(4))
  elif target==0x10223004:name='end'
  elif target==0x10223064:name='index';data=(arg(0),);result=87
  elif target in[0x10223008,0x10223010,0x10223020]:name={0x10223008:'byte',0x10223010:'short',0x10223020:'string'}[target];data=(self.string(arg(0))if name=='string'else arg(0),)
  elif target==0x10119320:name='vectors';data=tuple(self.get(arg(0)+4*i)for i in range(3));self.vector_calls+=1
  elif target==0x10223134:name='event';data=tuple(arg(i)for i in range(12));self.eventvector=[self.get(arg(5)+4*i)for i in range(3)]
  elif target==0x100f91b0:name='impulse';assert ecx==self.get(self.W+0x160);data=tuple(arg(i)for i in range(3));pop=12
  elif target==0x100f2a50:name='playerselect';assert ecx==self.get(self.W+0x160)and arg(0)==5;pop=4
  elif target==0x100dfea0:
   name='forward';assert arg(1)==0x3e31d0d4;data=(ecx,arg(0),arg(1));pop=8
   for i in range(3):self.put(arg(0)+4*i,self.get(self.get(0x10223188)+0x28+4*i))
   result=arg(0)
  elif target==0x10088ca0:
   name='bullets';assert ecx==self.get(self.W+0x160);data=(ecx,*[arg(i)for i in range(17)]);pop=68
   for i in range(3):self.put(arg(0)+4*i,n.bits(99+i))
   result=arg(0)
  elif target==0x100f9100:name='knock';assert ecx==self.get(self.W+0x160)and arg(0)==0x40400000;data=(ecx,arg(0));pop=4
  else:raise AssertionError(('unmocked',hex(target)))
  self.events.append((name,*data))
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=pop;self.r['eax']=result&0xffffffff;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 cases=steps=0;covered=set();counts={hex(a):0 for a in BOUNDS}
 def go(entry,v):
  nonlocal cases,steps
  v.r['ecx']=v.W;v.put(0x8004,0xfedcba98);before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};ends={a for a,t in n.ins.items()if entry<=a<BOUNDS[entry]and t.startswith('ret')}
  if entry==0x10052bc0:ends.add(0x10052c44)
  v.run(entry,ends);assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004)==0xfedcba98 and v.fpu_depth==0
  if v.pc==0x10052c44:assert v.r['ecx']==v.W and v.get(v.r['eax']+0x17c)==0x77017c;v.events.append(('cancel-tail',))
  else:assert n.ins[v.pc]=='ret';v.r['esp']+=4
  cases+=1;steps+=v.steps+1;counts[hex(entry)]+=1;covered.update(v.trace+[v.pc]);return v
 get=lambda v,name:[e for e in v.events if e[0]==name]
 for deadline,stamina,state,iron in itertools.product([9.,10.,11.,math.nan],[-1.,0.,1.,math.nan],[0,1],[0,1]):
  v=VM();v.put(v.W+0x1cc,n.bits(deadline));v.put(v.P+0x21f0,n.bits(stamina));v.put(v.W+0x128,state);v.put(v.W+0x178,iron,1);go(0x10052050,v)
  allowed=not(deadline>10 or state or iron or stamina<=0)
  assert bool(v.events)==allowed
  if allowed:assert[e[0]for e in v.events]==['scheduleP','anim','playeranim'];assert get(v,'anim')[0][1]==22 and v.get(v.P+0x78)==0x100e8b40;assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d8]]==[n.bits(11)]*3
 for off in[0x140,0x1d0]:
  v=VM();v.put(v.W+off,1 if off==0x140 else n.bits(11));go(0x10052050,v);assert not v.events
 v=VM();v.hooks['scheduleP']=lambda q:q.put(q.W+0x160,q.P2);v.hooks['playeranim']=lambda q:q.put(q.G,n.bits(20));go(0x10052050,v);assert v.get(v.P+0x78)==0 and v.get(v.P2+0x78)==0x100e8b40 and v.get(v.W+0x1cc)==n.bits(21)
 for r,panic in itertools.product([10,15,0xffffffff],[0,1,2,3,0xffffffff]):
  v=VM();v.rng=[r,panic];go(0x10052940,v);assert v.get(v.W+0x78)==0x10052bc0 and v.get(v.W+0x148)==0 and v.get(v.W+0x144)==r
  assert get(v,'scheduleW')==[('scheduleW',v.W,0x40800000)]and get(v,'anim')==[('anim',17)]
  assert get(v,'shake')==[('shake',v.PV+8,0x41400000,0x42c80000,0x40000000,0x447a0000)]
  assert get(v,'fade')==[('fade',v.P,0x437f0000,0,0,0x40000000,0,125,0)]and v.get(v.PV+0x260)==n.bits(10)
  assert get(v,'hint')==[('hint',v.P,(0x101aeab4-v.S)&0xffffffff)]
  if panic<3:assert get(v,'sound')==[('sound',0x81000,2,[0x101aeabc,0x101aeae4,0x101aeb0c][panic],0x3f800000,0x3f4ccccd,0,100)]
  else:assert not get(v,'sound')
 for mode,value in itertools.product([0,1,255],[0.,9.,10.,11.,math.nan,math.inf]):
  v=VM();v.put(v.W+0x200,mode,1);v.put(v.PV+0x260,n.bits(value));v.put(v.W+0x78,0x11111111);v.put(v.W+0x140,7);v.put(v.W+0x148,3);v.put(v.W+0x144,12);go(0x10052ac0,v)
  assert get(v,'anim')==[('anim',7 if mode else 0)];assert v.get(v.PV+0x260)==(0 if value==10 else n.bits(value));assert all(v.get(v.W+o)==0 for o in[0x78,0x140,0x148])and v.get(v.W+0x144)==12;assert v.get(v.P+0x308)==n.bits(11)
 for clip in[0,1,0xffffffff]:
  v=VM();v.put(v.W+0x1e4,clip);go(0x10052bc0,v);assert v.get(v.W+0x1e4)==clip
  if clip:assert[e[0]for e in v.events]==['killed','eye','playsfx'];assert get(v,'playsfx')[0]==('playsfx','weapons_new/m16/m16_fire.wav',0,1,*[n.bits(x)for x in[21,32,43]],v.P,1)
  else:assert v.events==[('empty',),('cancel-tail',)]and v.get(v.W+0x1b0)==n.bits(10.25)
 # Shoot dry/reload and guarded paths.
 for water,clip,reload,deadline,iron,burst in itertools.product([0,3],[0,0xffffffff],[0,1],[9.,10.,math.nan],[0,1],[0,1]):
  v=VM();v.put(v.PV+0x1c4,water);v.put(v.W+0x1e4,clip);v.put(v.W+0x1b8,reload);v.put(v.W+0x1b0,n.bits(deadline));v.put(v.W+0x178,iron,1);v.put(v.W+0x200,burst,1);go(0x10052120,v)
  if water!=3 and not reload:assert v.events==[('swapreload',)]
  elif deadline<10:assert v.events==[('anim',25 if iron else 24 if burst else 23),('empty',)]and v.get(v.W+0x1b0)==n.bits(10.25)
  else:assert not v.events
 for off in[0x128,0x140]:
  v=VM();v.put(v.W+off,1);go(0x10052120,v);assert not v.events
 # Full loaded path: branch matrix, all exact wire/ballistic arguments, feedback, signed burst increment.
 for iron,burst,count,infinite,view,rng,crouch,damage in itertools.product([0,1],[0,1],[0,2,0x7fffffff],[0,1],[1,2],[0,1,2,3],[0,0x4000],[12.75,math.nan]):
  v=VM();v.rng=[rng]
  for a,x in[(v.W+0x178,iron),(v.W+0x200,burst),(v.W+0x1f8,count),(v.P+0x21ea,infinite),(v.P+0x2814,view),(v.PV+0x1a8,crouch),(0x10226854,n.bits(damage))]:v.put(a,x)
  go(0x10052120,v)
  assert get(v,'shell')==[('shell',*[n.bits(x)for x in[91,42,33,40,220,200]],n.bits(5),42,1)]
  assert get(v,'begin')==[('begin',1,19,0,0x81000)]and get(v,'index')==[('index',0x80000)]and get(v,'short')==[('short',87),('short',0)]
  assert get(v,'string')==[('string','aurora/gunsmoke.aur'),('string','models/weapons/m16/v_m16.mdl')]and get(v,'byte')==[('byte',1)]
  ev=get(v,'event')[0];assert ev[1:6]==(int(view!=1),0x81000,0x55,0,v.PV+8)and ev[7:]==(0,0,9,0,0,0);assert v.eventvector==[n.bits(x)for x in[11,54,33]]
  assert get(v,'anim')==[('anim',21 if iron else 9 if burst else 2)]
  expected_imp=[]if rng==3 else[('impulse',*[n.bits(x)for x in[(1,1,1),(-1,1,1),(1,1,-1)][rng]])];assert get(v,'impulse')==expected_imp
  assert get(v,'shake')==[('shake',v.PV+8,*[n.bits(x)for x in((2,.1,.1,2)if crouch else(5,.25,.15,2))])]
  bullets=get(v,'bullets')[0];assert bullets[1]==v.P;args=bullets[2:];assert args[1:]==(1,*[n.bits(x)for x in[11,22,33,1,0,0,.1,.2,.3,8192]],3,2,0x80000000 if math.isnan(damage)else 12,v.PV,123)
  assert get(v,'playsfx')[0]==('playsfx','weapons_new/m16/m16_fire.wav',0,1,*[n.bits(x)for x in[21,32,43]],v.P,1)
  assert v.get(v.W+0x1e4)==(5 if infinite else 4)and v.get(v.W+0x19c)==n.bits(.75)and v.get(v.W+0x1a0)==n.bits(10.35)
  assert v.get(v.P+0x2298)==1 and v.get(v.P+0x22a0)==n.bits(10.2)and v.get(v.PV+0x118)&2
  new=(count+1)&0xffffffff if burst else count;assert v.get(v.W+0x1f8)==new
  sched=burst and n.signed(new)<3;assert get(v,'scheduleW')==([('scheduleW',v.W,0x3d4ccccd)]if sched else[]);assert v.get(v.W+0x78)==(0x10052120 if sched else 0)
  assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d8]]==[n.bits(9)]*3
 # Focused callback probes distinguish snapshots from subsequent owner/basis/time reads.
 v=VM();v.put(v.P2+0x21ea,1,1);v.put(v.P2+0x2814,1);v.hooks['end']=lambda q:q.put(q.W+0x160,q.P2);go(0x10052120,v)
 assert v.get(v.W+0x1e4)==5 and get(v,'event')[0][1:3]==(0,0x82000)and get(v,'bullets')[0][1]==v.P2
 v=VM();v.put(v.P+0x2814,1)
 def change_basis(q):
  if q.vector_calls==1:q.put(q.P+0x2814,2);q.put(q.G+0x44,n.bits(2))
 v.hooks['vectors']=change_basis;go(0x10052120,v);assert get(v,'event')[0][1]==0 and v.eventvector==[n.bits(x)for x in[11,86,33]]
 v=VM();v.hooks['bullets']=lambda q:(q.put(q.W+0x160,q.P2),q.put(q.G,n.bits(20)));go(0x10052120,v)
 assert get(v,'knock')[0][1]==v.P2 and get(v,'playsfx')[0][-2]==v.P2 and v.get(v.P2+0x22a0)==n.bits(20.2)and v.get(v.P+0x2298)==0
 v=VM();v.put(v.W+0x200,1,1);v.hooks['scheduleW']=lambda q:q.put(q.W+0x78,0x1234);go(0x10052120,v);assert v.get(v.W+0x78)==0x10052120
 v=VM();v.hooks['killed']=lambda q:q.put(q.W+0x160,q.P2);v.hooks['eye']=lambda q:q.put(q.W+0x160,q.P);go(0x10052bc0,v)
 assert get(v,'eye')[0][1]==v.P2 and get(v,'playsfx')[0][-2]==v.P2 and v.get(v.PV+0x164)==0
 v=VM();v.put(v.PV2+0x260,n.bits(10));v.hooks['anim']=lambda q:(q.put(q.W+0x160,q.P2),q.put(q.G,n.bits(20)));go(0x10052ac0,v)
 assert v.get(v.PV2+0x260)==0 and v.get(v.P2+0x308)==n.bits(21)and v.get(v.P+0x308)==0
 v=VM();v.rng=[12,1];v.hooks['fade']=lambda q:q.put(q.W+0x160,q.P2);go(0x10052940,v)
 assert v.get(v.PV2+0x260)==n.bits(10)and get(v,'hint')[0][1]==v.P2 and get(v,'sound')[0][1]==0x82000
 assert covered==set(n.ins),[hex(x)for x in set(n.ins)-covered]
 return dict(cases=cases,steps=steps,bodies=5,bytes=2683,covered_instructions=len(covered),total_instructions=len(n.ins),per_body_cases=counts,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
