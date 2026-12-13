"""Bounded CSlowerstuck decoded instruction fixtures. Stdout only; never execute DLL."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py';H=lambda q:hashlib.sha256(q).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('sewer_combat_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
OWN={0x10072920,0x10072bc0,0x10072c30,0x10073040}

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
 return support,ends

class CPU(vm.VM):
 M,V,V2,VT,G,G2,T,TV,TV2,TT,EV,I,TR,S=range(0x20000,0x2e000,0x1000)
 def __init__(self,data):
  super().__init__();self.hooks={};self.seen={};self.rng=[];self.hit=self.T;self.classes=[7,7];self.mask=0x40;self.alive=1;self.force=20.;self.cvar=16.75;self.result=0x98765432;self.fallback=[];self.isplayer=1
  for a,n in[(self.M,0x400),(self.V,0x300),(self.V2,0x300),(self.VT,0x300),(self.G,0x100),(self.G2,0x100),(self.T,0x700),(self.TV,0x300),(self.TV2,0x300),(self.TT,0x300),(self.EV,8),(self.I,0x300),(self.TR,0x40)]:
   for i in range(n):self.put(a+i,0,1)
  for r in data['raw']:
   for i,b in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,b,1)
  self.r['ecx']=self.M;self.put(self.M,self.VT);self.put(self.M+4,self.V);self.put(self.T,self.TT);self.put(self.T+4,self.TV)
  for off in[0xbc,0x238,0x144]:self.put(self.VT+off,0x780000+off)
  self.put(self.TT+0x50,0x780050);self.put(self.TT+0xd0,0x7800d0);self.put(self.TT+0x54,0x780054)
  for a in[0x102230b0,0x1022305c]:self.put(a,a-0x10000000)
  self.put(0x10223188,self.G);self.put(0x10222e4d,0,1)
  for g,n in[(self.G,10),(self.G2,100)]:
   self.put(g,vm.bits(n));self.put(g+0x98,self.S);self.vec(g+0x28,[1,2,3]);self.vec(g+0x40,[4,5,6])
  self.put(self.I+0x20c,self.TR);self.put(self.TR+0x7c,self.T);self.put(self.V+0x19c,self.TR);self.put(self.V2+0x19c,self.TR);self.put(self.V,0x80);self.put(self.V2,0x90);self.put(self.M+0x7c,0x11223344)
  for v in[self.V,self.V2]:self.put(v+0x20c,v+0x800);self.put(v+0x164,vm.bits(100));self.vec(v+0x20,[1,2,3])
  self.vec(self.TV+0x20,[10,20,30]);self.put(self.TV+0x68,vm.bits(7));self.put(self.TV+0x70,vm.bits(9));self.put(self.TV+0x1a8,0x28)
  self.put(0x102267b0,vm.bits(150));self.put(0x102267b4,vm.bits(12.75));self.put(0x102267b8,vm.bits(23.75));self.put(self.M+0x368,vm.bits(9));self.put(self.M+0x21c,0x1234)
 def width(self,x):return 128 if x.startswith('XMMWORD PTR') else super().width(x)
 def wr(self,x,v):
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def vec(self,a,v):
  for i,x in enumerate(v):self.put(a+4*i,vm.bits(x))
 def vector(self,a):return tuple(self.get(a+4*i)for i in range(3))
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];pop=0;res=self.result
  if t==0x2230b0:name='rng';res=self.rng.pop(0)&0xffffffff;ev=(name,arg(0),arg(1),res)
  elif t==0x10087950:name='melee';res=self.hit;pop=20;ev=(name,cx,*[arg(i)for i in range(5)])
  elif t==0x780050:name='classify';res=self.classes.pop(0);ev=(name,cx,res)
  elif t==0x100fc9f0:name='sound';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif t==0x10072880:name='attack_voice';ev=(name,cx)
  elif t==0x100bf310:name='base_event';pop=4;ev=(name,cx,arg(0))
  elif t==0x100bf880:name='base_mask';res=self.mask;ev=(name,cx)
  elif t==0x7800bc:name='alive';res=self.alive;ev=(name,cx)
  elif t==0x780238:name='pain';ev=(name,cx)
  elif t==0x1008bc50:name='base_damage';pop=16;ev=(name,cx,*[arg(i)for i in range(4)])
  elif t==0x22305c:name='fallback_edict';res=self.fallback.pop(0);ev=(name,arg(0),res)
  elif t==0x7800d0:name='is_player';res=self.isplayer;ev=(name,cx)
  elif t==0x780054:name='owner_killed';pop=4;ev=(name,cx,arg(0))
  elif t==0x780144:name='become_dead';ev=(name,cx)
  elif t==0x100befc0:name='credit';pop=8;ev=(name,cx,arg(0),arg(1))
  elif t==0x1008ac70:
   assert bytes(self.get(t+i,1)for i in range(5))==bytes.fromhex('33c0c20400')
   self.events.append(('should_gib',cx,arg(0)));self.seen['should_gib']=self.seen.get('should_gib',0)+1;self.r['eax']=0;self.r['esp']+=4;return
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res&0xffffffff,ecx=0xcccccccc,edx=0xdddddddd);self.r['esp']+=pop
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234
 def run(self,pc,stops):
  while pc not in stops:
   op,_,tail=vm.ins[pc].partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['mulsd','cvtpd2ps','movq','unpcklps','fstp','jb','ucomisd','sqrtsd']:
    self.trace.append(pc);self.steps+=1
    if op=='mulsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))*vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='movq':self.wr(ps[0],self.rd(ps[1])&0xffffffffffffffff)
    elif op=='unpcklps':self.wr(ps[0],(self.rd(ps[0])&0xffffffff)|((self.rd(ps[1])&0xffffffff)<<32))
    elif op=='jb':
     if self.c:nxt=int(tail,16)
    elif op=='ucomisd':
     x,y=vm.doublevalue(self.rd(ps[0])),vm.doublevalue(self.rd(ps[1]));nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    else:assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth=0;self.fp_pops+=1
   else:
    choices={nxt}
    if op.startswith('j'):choices.add(int(tail,16))
    super().run(pc,choices);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data,ends=prepare();coverage=set();cases=steps=0;groups={}
 def go(v,a,args=()):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  v.put(0x8004+4*len(args),0xa55ac33c);saved={r:v.r[r]for r in['ebp','ebx','esi','edi']};v.run(a,ends[a]);v.trace.append(v.pc);v.steps+=1
  op=vm.ins[v.pc].split();cleanup=int(op[1],0)if len(op)>1 else 0;assert cleanup==len(args)*4 and v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.get(0x8004+len(args)*4)==0xa55ac33c and saved=={r:v.r[r]for r in saved};assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  coverage.update(v.trace);steps+=v.steps;cases+=1;groups[hex(a)]=groups.get(hex(a),0)+1
 def eqbits(a,b):assert a==b or(math.isnan(vm.value(a))and math.isnan(vm.value(b))),(hex(a),hex(b))
 def eq(a,f):eqbits(a,vm.bits(f))
 def trunc(x):
  x=vm.f32(x);return (0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))&0xffffffff
 # Event IDs 1/2/3: bounds, skill conversion, target flags, both classification calls and RNG table bounds.
 for event,hit,flags,classes,voice,index in itertools.product([1,2,3],[0,CPU.T],[0,8,32,40,0x100],[(0,7),(7,1),(7,7)],[0,1],[0,1,2]):
  if not hit and index==2:continue
  v=CPU(data);v.put(v.EV,event);v.hit=hit;v.put(v.TV+0x1a8,flags);v.classes=list(classes);v.rng=[-5,index,voice];go(v,0x10072920,[v.EV])
  assert v.events[0]==('melee',v.M,vm.bits(55),23 if event==3 else 12,4,0,0)
  if hit and flags&0x28:
   direction=[1,2,3]if event==3 else[4,5,6];sgn=1 if event==2 else-1
   assert v.vector(v.TV+0x20)==tuple(vm.bits(vm.f32(n+sgn*vm.f32(d*100)))for n,d in zip([10,20,30],direction));assert v.get(v.TV+0x68)==vm.bits(5)
   assert v.get(v.TV+0x70)==vm.bits(-18 if event==1 else 18 if event==2 else 9)
  else:assert v.vector(v.TV+0x20)==tuple(map(vm.bits,[10,20,30]))and v.get(v.TV+0x68)==vm.bits(7)
  table=0x10212d34 if not hit else 0x10212d3c if classes[0]==0 or classes[1]==1 else 0x10212d28
  sound=[e for e in v.events if e[0]=='sound'];assert sound==[('sound',v.V+0x800,1,v.string(v.get(table+index*4)),vm.bits(1),vm.bits(.8),0,95)]
  assert v.seen.get('classify',0)==(0 if not hit else 1 if classes[0]==0 else 2);assert v.seen.get('attack_voice',0)==voice and not v.rng
  assert [e[1:3]for e in v.events if e[0]=='rng']==[(0xfffffffb,5),(0,1 if not hit else 2),(0,1)]
 for event in[0,4,1000,0xffffffff,0x80000000]:
  v=CPU(data);v.put(v.EV,event);go(v,0x10072920,[v.EV]);assert v.events==[('base_event',v.M,v.EV)]
 for skill in[-math.inf,-2147483904.,-2147483648.,-10.9,-0.,16.75,2147483520.,2147483648.,math.inf,math.nan]:
  for event in[1,3]:
   v=CPU(data);v.hit=0;v.rng=[5,0,0];v.put(v.EV,event);v.put(0x102267b8 if event==3 else 0x102267b4,vm.bits(skill));go(v,0x10072920,[v.EV]);assert v.events[0][3]==trunc(skill)
 # Fresh target/global following melee; hit classification affects sound but not earlier impulse.
 v=CPU(data);v.rng=[0,0,0];v.put(v.EV,1);v.vec(v.TV2+0x20,[100,200,300]);v.put(v.TV2+0x1a8,8);v.hooks['melee']=lambda s,n:(s.put(s.T+4,s.TV2),s.put(0x10223188,s.G2));go(v,0x10072920,[v.EV]);assert v.vector(v.TV2+0x20)==tuple(map(vm.bits,[-300,-300,-300]))
 for activity,deadline,now,mask in itertools.product([0,26,27,30,31],[9.,10.,11.,math.nan],[10.,math.nan],[0,0x40,0x80000000]):
  v=CPU(data);v.put(v.M+0x214,activity);v.put(v.M+0x368,vm.bits(deadline));v.put(v.G,vm.bits(now));v.mask=mask;go(v,0x10072bc0)
  assert v.r['eax']==(mask|0x300 if activity==30 and deadline>=now else mask);eq(v.get(v.M+0x368),vm.f32(now+2)if activity in[26,27]and now>deadline else deadline)
 v=CPU(data);v.hooks['base_mask']=lambda s,n:(s.put(s.M+0x214,30),s.put(s.M+0x368,vm.bits(101)),s.put(0x10223188,s.G2));go(v,0x10072bc0);assert v.r['eax']==0x340
 # TakeDamage is four DWORDs / RET16, not the inherited TraceAttack.
 for kind,damage,alive,gate in itertools.product([0,2,3,6,0x80000002],[0.,-0.,3.,7.,100.9,-3.5,math.nan,math.inf,-math.inf],[0,1,0x100],[0,1,0x100]):
  v=CPU(data);v.alive=alive;v.put(v.M+0x1fc,gate);go(v,0x10073040,[v.I,0x1234,vm.bits(damage),kind])
  expected=vm.bits(float(vm.f32(damage))*.3)if kind==2 else vm.bits(damage)
  assert v.events[-1][:4]==('base_damage',v.M,v.I,0x1234)and v.events[-1][5]==kind;eqbits(v.events[-1][4],expected);assert v.r['eax']==v.result
  assert v.seen.get('pain',0)==int(bool(alive)and(gate&255)==0)and v.vector(v.V+0x20)==tuple(map(vm.bits,[1,2,3]))and v.get(v.M+0x21c)==0x1234
 for name in ['alive','pain']:
  v=CPU(data);v.hooks[name]=lambda s,n:(s.put(0x8004,s.I+4),s.put(0x8008,0x8765),s.put(0x800c,vm.bits(99)),s.put(0x8010,6));go(v,0x10073040,[v.I,0,vm.bits(10),2]);assert v.events[-1]==('base_damage',v.M,v.I+4,0x8765,vm.bits(99),6)
 v=CPU(data);v.hooks['alive']=lambda s,n:s.put(s.M+0x1fc,1,1);go(v,0x10073040,[v.I,0,vm.bits(10),2]);assert 'pain'not in v.seen and v.events[-1][4]==vm.bits(3)
 # Killed: exact constant-false ShouldGib; no fictitious true branch credited.
 for already,health,flags,damagebit,policy in itertools.product([0,0x80,0x100,0x80000080],[-100.,-99.,-98.,-math.inf,math.inf,math.nan],[0,32,8,0x100],[0,0x4000000],[0,1,2,0xffffffff]):
  v=CPU(data);v.put(v.M+0x2ec,already);v.put(v.M+0x200,damagebit);v.put(v.V+0x164,vm.bits(health));v.put(v.V+0x1a8,flags);v.put(v.M+0x180,0x11);v.put(v.M+0x228,4);go(v,0x10072c30,[v.I,policy])
  assert v.events[-1]==('should_gib',v.M,policy)if already&0x80 else ('should_gib',v.M,policy)in v.events
  if already&0x80:
   assert len(v.events)==1 and v.get(v.M+0x2ec)==already and v.get(v.M+0x180)==0x11 and v.get(v.M+0x228)==4 and v.get(v.M+0x7c)==0x11223344;eq(v.get(v.V+0x164),health)
  else:
   assert v.get(v.M+0x2ec)==already|0x80 and v.get(v.M+0x180)==0x111 and v.get(v.M+0x228)==8
   assert v.get(v.T+(0x670 if damagebit else 0x674))==1 and v.get(v.T+(0x674 if damagebit else 0x670))==0
   assert v.events[0]==('is_player',v.T)and v.events[1]==('credit',v.M,v.S+0x80,v.T)
   assert ('sound',v.V+0x800,1,'common/null.wav',vm.bits(1),vm.bits(.8),0,100)in v.events and ('owner_killed',v.T,v.V)in v.events
   assert v.seen.get('become_dead',0)==int(bool(flags&32))and v.get(v.M+0x7c)==(0 if flags&32 else 0x11223344);eq(v.get(v.V+0x164),0. if health< -99 else health)
 # Both independent edict resolution chains: NULL -> engine PEntityOfEntOffset(0), private NULL allowed.
 for attacker,owner,player in itertools.product(['direct','fallback','null','private_null'],['direct','fallback','null','private_null'],[0,1,0x100]):
  v=CPU(data);v.isplayer=player;owner_ed=0x2f000;v.put(owner_ed+0x7c,v.T)
  if attacker=='direct':pass
  elif attacker=='private_null':v.put(v.TR+0x7c,0)
  else:v.put(v.I+0x20c,0);v.fallback.append(v.TR if attacker=='fallback'else 0)
  if owner=='direct':v.put(v.V+0x19c,owner_ed)
  elif owner=='private_null':v.put(v.V+0x19c,owner_ed);v.put(owner_ed+0x7c,0)
  else:v.put(v.V+0x19c,0);v.fallback.append(owner_ed if owner=='fallback'else 0)
  go(v,0x10072c30,[v.I,2]);credited=attacker in ['direct','fallback']and bool(player);assert v.seen.get('credit',0)==int(credited)and v.get(v.T+0x674)==int(credited)
  assert v.seen.get('owner_killed',0)==int(owner in ['direct','fallback'])and not v.fallback
  assert all(e[1]==0 for e in v.events if e[0]=='fallback_edict')
 # Full EAX player gate, current damage flag, modulo counter, and fresh entity/global after callback.
 v=CPU(data);v.isplayer=0x100;v.put(v.T+0x670,0xffffffff);v.hooks['is_player']=lambda s,n:(s.put(s.M+0x200,0x4000000),s.put(s.M+4,s.V2),s.put(0x10223188,s.G2));go(v,0x10072c30,[v.I,1]);assert v.get(v.T+0x670)==0 and v.get(v.T+0x674)==0 and ('credit',v.M,v.S+0x90,v.T)in v.events
 # Owner receives fresh pev after sound; policy reloaded after owner callback; BecomeDead result drives health clamp.
 v=CPU(data);v.hooks['sound']=lambda s,n:s.put(s.M+4,s.V2);v.hooks['owner_killed']=lambda s,n:(s.put(0x8008,0x778899),s.put(s.V2+0x1a8,32));v.hooks['become_dead']=lambda s,n:(s.put(s.M+4,s.V),s.put(s.V+0x164,vm.bits(-100)),s.put(s.M+0x228,3));go(v,0x10072c30,[v.I,0]);assert ('owner_killed',v.T,v.V2)in v.events and ('should_gib',v.M,0x778899)in v.events and v.get(v.V+0x164)==0 and v.get(v.M+0x228)==8
 # Repeated entry does not dereference invalid attacker because memory gate is first.
 v=CPU(data);v.put(v.M+0x2ec,0x80);go(v,0x10072c30,[0,0xffffffff]);assert v.events==[('should_gib',v.M,0xffffffff)]
 missing=sorted(set(vm.ins)-coverage);assert missing==[0x10072c4f,0x10072c51,0x10072c56,0x10072c57,0x10072c58],[(hex(x),vm.ins[x])for x in missing]
 return dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),groups=groups,missing=[dict(address=hex(x),instruction=vm.ins[x])for x in missing],target_executed=False,limits=['External calls are explicit mocks; no original DLL or engine execution.','ShouldGib exact pinned XOR EAX EAX RET4 is applied; five dependent gib-path instructions remain static-only, not forced reachable.','Finite instruction/oracle coverage does not establish arbitrary floating-point environment or full inherited runtime behavior.'])
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
