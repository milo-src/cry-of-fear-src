"""Bounded CSewerboss combat/state decoded instruction fixtures. Stdout only; never execute DLL."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py';H=lambda q:hashlib.sha256(q).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('sewer_combat_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
OWN={0x1006c180,0x1006c190,0x1006c1a0,0x1006c1c0,0x1006c380,0x1006c3f0,0x1006c560,0x1006c940}
def prepare():
 data=json.loads((P/'native.json').read_text('utf8'));support=json.loads((P/'b_support.json').read_text('utf8'));b=Path(data['binary']).read_bytes();assert H(b)==data['binary_sha256']==support['binary_sha256'];nt=int.from_bytes(b[60:64],'little');o=nt+24;ss=o+int.from_bytes(b[nt+20:nt+22],'little');base=int.from_bytes(b[o+28:o+32],'little');sec=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[nt+6:nt+8],'little'))]
 def raw(a,n):
  for _,_,v,s,p in sec:
   k=a-base-v
   if 0<=k and k+n<=s:return b[p+k:p+k+n]
  raise AssertionError((a,n))
 cat=(P/'b_prior_reviews.txt').read_text('utf8')
 for r in support['raw']:
  q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex']and H(q)==r['sha256']
 for r in support['dependencies']:assert H((ROOT/r['source']).read_bytes())==r['source_sha256']and r.get('review','')in cat
 vm.ins.clear();vm.nextpc.clear();ends={}
 for r in data['ranges']:
  a,z=int(r['entry'],16),int(r['end_exclusive'],16)
  if a not in OWN:continue
  q=raw(a,z-a);assert q.hex()==r['native_hex']and H(q)==r['native_sha256'];src=(ROOT/r['source']).read_bytes();assert H(src)==r['source_sha256'];m=re.search(rb'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',src);assert int(m[1],16)==a and int(m[2],16)+1==z
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',data['binary']],text=True);pc=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==z and[dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[z])));ends[a]={x for x in order if vm.ins[x].startswith('ret')}
 assert set(ends)==OWN
 ends[0x1006c560]={0x100c0430}
 return support,ends
class CPU(vm.VM):
 M,V,V2,VT,G,T,TV,TV2,TT,EV,I,A,AT,O,OT,ED,OE,SB=0x30000,0x31000,0x32000,0x33000,0x34000,0x35000,0x36000,0x37000,0x38000,0x39000,0x3a000,0x3b000,0x3c000,0x3d000,0x3e000,0x40000,0x41000,0x42000
 def __init__(self,support):
  super().__init__();self.r['ecx']=self.M;self.rng=[];self.hit=self.T;self.player=1;self.playerptr=self.T;self.classes=[7,7];self.mask=0x4000;self.alive=1;self.fallback=0;self.result=0x87654321;self.events=[];self.hooks={}
  for a,n in[(self.M,0x370),(self.V,0x300),(self.V2,0x300),(self.VT,0x244),(self.G,0xa0),(self.T,0x100),(self.TV,0x300),(self.TV2,0x300),(self.TT,0x100),(self.EV,4),(self.I,0x300),(self.A,0x700),(self.AT,0x100),(self.O,0x100),(self.OT,0x100),(self.ED,0x400),(self.OE,0x400),(self.SB,0x100)]:
   for i in range(n):self.put(a+i,0,1)
  for row in support['raw']:
   for i,x in enumerate(bytes.fromhex(row['bytes_hex'])):self.put(int(row['address'],16)+i,x,1)
  self.put(0x102230b0,0x7700b0);self.put(0x1022305c,0x77005c);self.put(self.M,self.VT);self.put(self.M+4,self.V);self.put(self.T,self.TT);self.put(self.T+4,self.TV);self.put(self.G,vm.bits(10));self.put(0x10223188,self.G);self.put(self.G+0x98,self.SB);self.text(self.SB+0x40,'monster_sewerboss')
  for v in[self.V,self.V2]:self.put(v+0x20c,v+0x800);self.put(v,0x40);self.put(v+0x1a8,0x20);self.put(v+0x164,vm.bits(100));self.put(v+0x19c,self.OE)
  for off in[0xbc,0x238,0x144,0x16c,0x1b0]:self.put(self.VT+off,0x780000+off)
  self.put(self.TT+0xd0,0x7800d0);self.put(self.TT+0x50,0x780050);self.put(self.I+0x20c,self.ED);self.put(self.ED+0x7c,self.A);self.put(self.A,self.AT);self.put(self.AT+0xd0,0x7800d0);self.put(self.OE+0x7c,self.O);self.put(self.O,self.OT);self.put(self.OT+0x54,0x780054)
  self.vec(self.G+0x28,[1,2,3]);self.vec(self.TV+0x20,[10,20,30]);self.put(self.TV+0x1a8,0x28);self.put(0x10226790,vm.bits(12.75));self.put(self.M+0x368,vm.bits(9));self.put(self.M+0x36c,vm.bits(9));self.put(self.M+0x7c,0x1234)
 def vec(self,a,v):
  for i,x in enumerate(v):self.put(a+4*i,vm.bits(x))
 def vector(self,a):return tuple(self.get(a+4*i)for i in range(3))
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0;result=self.result
  if target==0x7700b0:name='rng';assert self.rng;result=self.rng.pop(0)&0xffffffff;ev=(name,arg(0),arg(1),result)
  elif target==0x10087950:name='melee';pop=20;result=self.hit;ev=(name,cx,*[arg(i)for i in range(5)])
  elif target==0x100125e0:name='player_private';result=self.playerptr;ev=(name,arg(0))
  elif target==0x100f91b0:name='view_impulse';pop=12;ev=(name,cx,arg(0),arg(1),arg(2))
  elif target==0x7800d0:name='isplayer';result=self.player;ev=(name,cx)
  elif target==0x780050:name='classify';result=self.classes.pop(0);ev=(name,cx,result)
  elif target==0x100fc9f0:name='sound';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif target==0x1006c120:name='attack_voice';ev=(name,cx)
  elif target==0x100bf310:name='base_event';pop=4;ev=(name,cx,arg(0))
  elif target==0x100bf880:name='base_mask';result=self.mask;ev=(name,cx)
  elif target==0x1008ac70:name='shouldgib';pop=4;result=0;ev=(name,cx,arg(0))
  elif target==0x10087940:raise AssertionError('original false ShouldGib excludes gib action')
  elif target==0x100befc0:name='award';pop=8;ev=(name,cx,arg(0),arg(1))
  elif target==0x77005c:name='fallback';result=self.fallback;ev=(name,arg(0))
  elif target==0x780054:name='owner';pop=4;ev=(name,cx,arg(0))
  elif target==0x780144:name='death_activity';ev=(name,cx)
  elif target==0x7800bc:name='alive';result=self.alive;ev=(name,cx)
  elif target==0x780238:name='pain';ev=(name,cx)
  elif target==0x78016c:name='ideal_activity';ev=(name,cx)
  elif target==0x100c1a70:name='clear_route';ev=(name,cx)
  elif target==0x7801b0:name='activity';pop=4;ev=(name,cx,arg(0))
  elif target==0x1008bc50:name='base_damage';pop=16;ev=(name,cx,*[arg(i)for i in range(4)])
  elif target==0x100c0430:name='base_think_tail';ev=(name,cx,self.get(self.get(cx+4)+0x110),self.get(self.get(cx+4)+0xb0))
  else:raise AssertionError(('unmodeled',hex(target)))
  self.events.append(ev)
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=pop;self.r.update(eax=result&0xffffffff,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['movq','unpcklps','addsd','cvtpd2ps','jb']:
    self.trace.append(pc);self.steps+=1
    if op=='movq':self.wr(ps[0],self.rd(ps[1]))
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif self.c:nxt=int(tail,16)
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 support,ends=prepare();cases=steps=0;coverage=set();counts={}
 def go(v,a,args=()):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  old={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.run(a,ends[a]);assert old=={r:v.r[r]for r in old};assert v.get(v.r['esp'])==0xdeadbeef and v.fpu_depth==0
  if a==0x1006c560:v.call(0x100c0430)
  else:
   coverage.add(v.pc);v.steps+=1;ret=vm.ins[v.pc].split();clean=int(ret[1],0)if len(ret)>1 else 0;assert clean=={0x1006c180:8,0x1006c190:8,0x1006c1c0:4,0x1006c3f0:8,0x1006c940:16}.get(a,0)
  coverage.update(v.trace);steps+=v.steps;cases+=1;counts[hex(a)]=counts.get(hex(a),0)+1
 def names(v):return[e[0]for e in v.events]
 def eq(a,b):assert a==vm.bits(b)or(math.isnan(vm.value(a))and math.isnan(b)),(hex(a),b)
 def cv(x):
  x=vm.f32(x);return(0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))&0xffffffff
 for a in[0x1006c180,0x1006c190]:
  for args in[(0,0),(0xffffffff,0x7fc00000),(0x7f800000,0x12345678)]:
   v=CPU(support);go(v,a,args);assert v.r['eax']==0 and not v.events
 for x in[0,1,7,0xffffffff,0x80000000]:
  v=CPU(support);v.put(v.M+0x350,x);go(v,0x1006c1a0);assert v.r['eax']==(x or 7)
 for event in[0,2,3,0xffffffff]:
  v=CPU(support);v.put(v.EV,event);go(v,0x1006c1c0,[v.EV]);assert v.events==[('base_event',v.M,v.EV)]
 for hit,flags,player,private,classes,voice in itertools.product([0,1],[0,8,32,0x100],[0,0x100],[0,1],[[0],[1,1],[1,0],[7,7]],[0,1]):
  v=CPU(support);v.put(v.EV,1);v.hit=v.T if hit else 0;v.put(v.TV+0x1a8,flags);v.player=player;v.playerptr=v.T if private else 0;v.classes=list(classes);v.rng=[-3,0,voice];go(v,0x1006c1c0,[v.EV]);assert v.events[0]==('melee',v.M,vm.bits(70),12,0x1080,0,0)
  pushed=bool(hit and flags&0x28);assert ('view_impulse'in names(v))==bool(pushed and player and private)
  if 'view_impulse'in names(v):assert next(e for e in v.events if e[0]=='view_impulse')==('view_impulse',v.T,vm.bits(-15),vm.bits(60),vm.bits(60))
  assert v.vector(v.TV+0x20)==tuple(map(vm.bits,[-90,-180,-270]if pushed else[10,20,30]));name='mace_swing.wav'if not hit else'mace_hitwall.wav'if classes[0]==0 or classes[1]==1 else'mace_hitflesh.wav';assert next(e for e in v.events if e[0]=='sound')==('sound',v.V+0x800,1,'boss/sewer/'+name,vm.bits(1),vm.bits(.8),0,97);assert ('attack_voice'in names(v))==bool(voice)
 for x in[-5.7,0.,math.nan,math.inf,2147483648.]:
  v=CPU(support);v.put(v.EV,1);v.put(0x10226790,vm.bits(x));v.hit=0;v.rng=[0,0,0];go(v,0x1006c1c0,[v.EV]);assert v.events[0][3]==cv(x)
 for activity,deadline,now,mask in itertools.product([0,0x1a,0x1b,0x1e],[9.,10.,11.,math.nan],[10.,math.nan],[0,0x80000001]):
  v=CPU(support);v.put(v.M+0x214,activity);v.put(v.M+0x368,vm.bits(deadline));v.put(v.G,vm.bits(now));v.mask=mask;go(v,0x1006c380);assert v.r['eax']==(mask|0x300 if activity==0x1e and deadline>=now else mask);eq(v.get(v.M+0x368),vm.f32(now+2)if activity in[0x1a,0x1b]and now>deadline else deadline)
 for latched,attacker,owner,flags,health,counter in itertools.product([0,1],[0,1,2],[0,1],[0,32],[-100.,-99.,math.nan],[0,1]):
  v=CPU(support);v.put(v.M+0x2ec,0x80 if latched else 0);v.put(v.M+0x200,0x4000000 if counter else 0);v.put(v.I+0x20c,v.ED if attacker else 0);v.put(v.ED+0x7c,v.A if attacker==2 else 0);v.put(v.OE+0x7c,v.O if owner else 0);v.put(v.V+0x1a8,flags);v.put(v.V+0x164,vm.bits(health));v.put(v.A+0x670,0xffffffff);v.put(v.A+0x674,0xffffffff);go(v,0x1006c3f0,[v.I,7]);assert names(v).count('shouldgib')==1
  if latched:assert names(v)==['shouldgib'];continue
  assert v.get(v.M+0x2ec)&128 and v.get(v.M+0x180)&256 and v.get(v.M+0x228)==8;assert v.get(v.M+0x7c)==(0 if flags&32 else 0x1234);eq(v.get(v.V+0x164),0 if health< -99 else health);assert names(v).count('award')==int(attacker==2);assert names(v).count('owner')==owner
  assert [e for e in v.events if e[0]=='sound']==[('sound',v.V+0x800,1,'common/null.wav',vm.bits(1),vm.bits(.8),0,100)]
  if attacker==2:assert v.get(v.A+(0x670 if counter else 0x674))==0
 for now,deadline,skin,yaw in itertools.product([9.,10.,11.,math.nan],[10.,math.nan],[0,1,2,0xffffffff],[0.,-0.,120.,55.,math.nan]):
  v=CPU(support);v.put(v.G,vm.bits(now));v.put(v.M+0x36c,vm.bits(deadline));v.put(v.V+0x110,skin);v.put(v.V+0xb0,vm.bits(yaw));go(v,0x1006c560);s=0 if now>deadline else skin;y=0. if s==1 and yaw!=0 else 120. if s==0 and yaw!=120 else yaw;assert v.get(v.V+0x110)==s;eq(v.get(v.V+0xb0),y);assert v.events==[('base_think_tail',v.M,s,v.get(v.V+0xb0))]
 for bits,alive,waiting,now,damage in itertools.product([0,0x100,0x101,0x1100],[0,1,0x100],[0,1,0x100],[0.,10.,math.nan],[10.,-5.,math.nan]):
  v=CPU(support);v.alive=alive;v.put(v.M+0x1fc,waiting);v.put(v.G,vm.bits(now));go(v,0x1006c940,[0x1234,0x5678,vm.bits(damage),bits])
  if bits!=0x100:assert v.r['eax']==0 and not v.events and v.get(v.V+0x110)==0;continue
  assert names(v)==['alive']+(['pain']if alive and not(waiting&255)else[])+['ideal_activity','clear_route','activity','base_damage'];eq(v.get(v.M+0x36c),vm.f32(float(vm.f32(now))+2.5));assert v.get(v.V+0x110)==1 and v.events[-2]==('activity',v.M,0x18);assert v.events[-1]==('base_damage',v.M,0x1234,0x5678,vm.bits(damage),0x100)and v.r['eax']==v.result
 for fallback in[0,CPU.OE]:
  v=CPU(support);v.put(v.V+0x19c,0);v.fallback=fallback;go(v,0x1006c3f0,[v.I,0]);assert ('owner'in names(v))==bool(fallback)
 for player in[0,0x100]:
  v=CPU(support);v.player=player;go(v,0x1006c3f0,[v.I,0]);assert ('award'in names(v))==bool(player)
 # Callback re-read/order probes, independent of mocked internals.
 v=CPU(support);seen=[];v.hooks['sound']=lambda q:seen.append(q.get(q.M+0x2ec));go(v,0x1006c3f0,[v.I,0]);assert seen==[128]
 v=CPU(support);v.hooks['base_mask']=lambda q:q.put(q.M+0x214,0x1e);v.put(v.M+0x368,vm.bits(11));go(v,0x1006c380);assert v.r['eax']==v.mask|0x300
 v=CPU(support);v.put(v.EV,1);v.rng=[0,0,0]
 def mutate(q):q.put(q.T+4,q.TV2);q.vec(q.G+0x28,[2,4,6]);q.vec(q.TV2+0x20,[1,2,3])
 v.hooks['view_impulse']=mutate;go(v,0x1006c1c0,[v.EV]);assert v.vector(v.TV+0x20)==tuple(map(vm.bits,[10,20,30]));assert v.vector(v.TV2+0x20)==tuple(map(vm.bits,[-199,-398,-597]))
 v=CPU(support);v.hooks['alive']=lambda q:q.put(q.M+0x1fc,1,1);v.hooks['ideal_activity']=lambda q:q.put(q.M+4,q.V2);go(v,0x1006c940,[1,2,vm.bits(3),0x100]);assert 'pain'not in names(v)and v.get(v.V+0x110)==1 and v.get(v.V2+0x110)==0
 v=CPU(support)
 def pain_mutate(q):q.put(q.G,vm.bits(99));q.put(q.M+4,q.V2)
 v.hooks['pain']=pain_mutate;seen=[];v.hooks['ideal_activity']=lambda q:seen.append((q.get(q.M+0x36c),q.get(q.V2+0x110)));go(v,0x1006c940,[1,2,vm.bits(3),0x100]);assert seen==[(vm.bits(101.5),1)]and v.get(v.V+0x110)==0
 # Callee-visible caller stack mutations remain visible to the native post-callback argument loads.
 v=CPU(support)
 def args_mutate(q):q.put(0x8004,0xaabb);q.put(0x8008,0xccdd);q.put(0x800c,vm.bits(-9));q.put(0x8010,2)
 v.hooks['activity']=args_mutate;go(v,0x1006c940,[1,2,vm.bits(3),0x100]);assert v.events[-1]==('base_damage',v.M,0xaabb,0xccdd,vm.bits(-9),0x100)
 missing=sorted(set(vm.ins)-coverage);assert missing==[0x1006c40f,0x1006c411,0x1006c416,0x1006c417,0x1006c418],[hex(a)for a in missing]
 return dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[hex(a)for a in missing],cases_by_entry=counts,static_only='Five gib-action instructions excluded by pinned original exact-zero ShouldGib.',target_executed=False,script_sha256=H(Path(__file__).read_bytes()),vm_sha256=H(VM_PATH.read_bytes()))
if __name__=='__main__':print(json.dumps(run(),sort_keys=True,indent=2))
