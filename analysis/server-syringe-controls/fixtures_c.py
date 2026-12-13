"""PASS281 static syringe controls instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('syringe_controls_vm',VM_PATH)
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
  a,end=int(r['start'],16),int(r['end_exclusive'],16);assert raw(a,end-a).hex()==r['native_hex']
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a}',f'--stop-address={end}',str(BINARY)],text=True);pos=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
    pc=int(parts[0][:-1],16);order.append(pc);vm.ins[pc]=' '.join(parts[2].split())
  assert pos==end;vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 return data

class VM(vm.VM):
 W,VT,G,R,RVT,P,P2,T,D,C,ED=0x30000,0x31000,0x32000,0x33000,0x34000,0x40000,0x43000,0x46000,0x49000,0x4c000,0x50000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.rules=[1,1];self.players=[];self.spheres=[];self.hits=[];self.hit=self.ED;self.world=0;self.fraction=.5;self.convert={};self.alive={};self.isplayer={};self.mut=False;self.clock=10.;self.end=None
  self.put(self.W,self.VT);self.put(self.W+0x160,self.P);self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G+0x90,0);self.put(0x10222ee4,self.R);self.put(self.R,self.RVT);self.put(self.RVT+0x20,0x770020);self.put(self.VT+0x198,0x770198);self.put(self.VT+8,0x770008);self.put(0x1022305c,0x77005c)
  for off in [0x128,0x1cc,0x1d0,0x1d8,0x78]:self.put(self.W+off,0)
  self.put(self.W+0x1f8,0x99887766);self.put(0x8004,0x12345678)
  for o in [self.P,self.P2,self.T,self.D,self.C]:
   self.put(o,o+0x800);self.put(o+4,o+0x1000);self.put(o+0x800+0xbc,0x7700bc);self.put(o+0x800+0xd0,0x7700d0);self.put(o+0x501,0,1);self.alive[o]=1;self.isplayer[o]=1;self.convert[o+0x1000]=o
   for off,f in [(8,1),(12,2),(16,3),(0x178,4),(0x17c,5),(0x180,6),(0x164,50),(0x260,0)]:self.put(o+0x1000+off,vm.bits(f))
   self.put(o+0x1000+0x20c,o+0x1800)
  self.put(self.ED+0x7c,self.T)
  for o,f in [(0x28,1.),(0x2c,0.),(0x30,0.)]:self.put(self.G+o,vm.bits(f))
  for a,f in [(0x101a9724,5),(0x101afebc,48),(0x101a1390,1),(0x101a1f1c,100),(0x101a1ed8,8)]:self.put(a,vm.bits(f))
  self.put(0x101a1e88,vm.doublebits(1.5),8);self.put(0x101bbec8,vm.doublebits(2.8),8)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=0xabcdef01
  if target==0x770020:self.events.append(('rules',));result=self.rules.pop(0)
  elif target==0x770198:
   self.events.append(('anim',arg(0),arg(1),arg(2),self.get(self.W+0x1f8)));self.r['esp']+=12
   if self.mut:self.put(self.W+0x160,self.P2);self.put(self.G,vm.bits(20))
  elif target==0x770008:
   self.events.append(('schedule',arg(0),self.get(self.W+0x78),self.get(self.W+0x1f8)));self.r['esp']+=4
   if self.mut:self.put(self.G,vm.bits(30))
  elif target==0x100ea240:
   self.events.append(('named',cx,arg(0),arg(1)));self.r['esp']+=8
   if self.mut:self.put(self.G,vm.bits(25))
  elif target==0x10119320:
   self.events.append(('vectors',arg(0)))
   for off in [0x28,0x2c,0x30]:self.put(self.G+off,vm.bits(99))
  elif target==0x1011a800:
   start,end,mode,skip,out=[arg(i)for i in range(5)];v=lambda p:tuple(self.get(p+4*i)for i in range(3));self.events.append(('line',v(start),v(end),mode,skip));self.end=(start,end)
   for off in range(0,56,4):self.put(out+off,0)
   self.put(out+0x10,vm.bits(self.fraction));self.put(out+0x30,self.hit)
   for i,x in enumerate([8.,9.,10.]):self.put(out+0x14+4*i,vm.bits(x))
  elif target==0x10119680:self.events.append(('player',arg(0)));result=self.players[arg(0)-1]
  elif target==0x7700bc:self.events.append(('alive',cx));result=self.alive[cx]
  elif target==0x7700d0:self.events.append(('isplayer',cx));result=self.isplayer[cx]
  elif target==0x1011a860:
   assert tuple(arg(i)for i in range(2))==self.end and arg(2)==3;self.events.append(('model',arg(3)));self.put(arg(4)+0x30,self.hits.pop(0))
  elif target==0x77005c:assert arg(0)==0;self.events.append(('world',));result=self.world
  elif target==0x101186b0:
   center=tuple(self.get(arg(1)+4*i)for i in range(3));assert center==tuple(vm.bits(f)for f in [8.,9.,10.])and arg(2)==vm.bits(64);self.events.append(('sphere',arg(0)));result=self.spheres.pop(0)if self.spheres else 0
  elif target==0x100125e0:self.events.append(('convert',arg(0)));result=self.convert[arg(0)]
  elif target==0x100f9140:self.events.append(('lock',cx,arg(0),arg(1),self.get(cx+0x1000+0x260)));self.r['esp']+=8
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['cvtpd2ps','addsd']:
    self.trace.append(pc);self.steps+=1
    if op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    else:self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
   else:
    candidates={nxt}
    if op.startswith('j')and tail.startswith('0x'):candidates.add(int(tail,16))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t=='ret'}
 def go(v,start):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(start,ends);assert before=={r:v.r[r]for r in before};assert vm.ins[v.pc]=='ret'and v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4;assert v.r['esp']==0x8004 and v.get(0x8004)==0x12345678
  cases+=1;steps+=v.steps+1;covered.update(v.trace);covered.add(v.pc)
 def deadline(v,offset,wanted):
  actual=vm.value(v.get(v.W+offset));assert actual==vm.f32(wanted)or(math.isnan(actual)and math.isnan(wanted))
 for timer,sprint,mut in itertools.product([-float('inf'),0.,10.,11.,float('inf'),float('nan')],[0,1,0x100],[False,True]):
  v=VM();v.put(v.W+0x1cc,vm.bits(timer));v.put(v.W+0x128,sprint);v.mut=mut;go(v,0x1007b040)
  if timer>10 or sprint:assert not v.events and v.get(v.W+0x1f8)==0x99887766
  else:
   assert v.events==[('anim',3,1,0,0),('named',v.P2 if mut else v.P,0x101bbebc,0),('schedule',vm.bits(2),0,0)];assert v.get(v.W+0x78)==0x1007aab0;deadline(v,0x1cc,35 if mut else 15);deadline(v,0x1d0,35 if mut else 15)
 # Gates, no-target fallback and ordered/unordered trace fraction. No sprint gate in Secondary.
 for timer,rules,frac,hit,world in itertools.product([0.,10.,11.,float('nan')],[None,0,1],[1.,.5,float('nan')],[False,True],[False,True]):
  v=VM();v.put(v.W+0x128,777);v.put(v.W+0x1d0,vm.bits(timer));v.fraction=frac;v.hit=v.ED if hit else 0;v.world=v.ED if world else 0;v.rules=[rules,rules]
  if rules is None:v.put(0x10222ee4,0)
  v.isplayer[v.T]=0;go(v,0x1007b110)
  gated=timer>10 or rules==0
  if gated:assert v.get(v.W+0x1f8)==0x99887766 and not any(e[0]=='anim'for e in v.events)
  else:
   assert ('anim',5,1,0,0)in v.events;deadline(v,0x1cc,11);deadline(v,0x1d0,11);deadline(v,0x1d8,11.5)
   line=next(e for e in v.events if e[0]=='line');assert line[1:3]==(tuple(vm.bits(f)for f in [5,7,9]),tuple(vm.bits(f)for f in [53,7,9]));assert v.get(v.W+0x78)==0
 # Living direct target: successful, full-health/NaN, failed conversion and dead target differ from miss.
 for health,convert,alive,mut in itertools.product([-1.,99.,100.,float('inf'),float('nan')],[False,True],[0,1],[False,True]):
  v=VM();v.put(v.T+0x1000+0x164,vm.bits(health));v.convert[v.T+0x1000]=v.T if convert else 0;v.alive[v.T]=alive;v.mut=mut;go(v,0x1007b110)
  success=convert and alive and health<100
  if not success:assert not any(e[0]in ['anim','lock','named','schedule']for e in v.events);assert v.get(v.W+0x1f8)==0 and v.get(v.W+0x78)==0
  else:
   filtered=[e[0]for e in v.events if e[0]in ['lock','anim','named','schedule']];assert filtered==['lock','anim','named','lock','schedule'];assert v.get(v.W+0x1f8)==v.T and v.get(v.W+0x78)==0x1007a540;assert next(e for e in v.events if e[0]=='schedule')[1]==vm.bits(1.5)
   deadline(v,0x1cc,28 if mut else 18);deadline(v,0x1d8,22.8 if mut else 12.8)
 # Sphere revival: first IsPlayer false target; reject candidates by each independent gate, then optional match.
 for rejection,found,mut in itertools.product(['d0','alive','null','blocked','none'],[False,True],[False,True]):
  v=VM();v.isplayer[v.T]=0;v.spheres=[v.C,v.D,0]if found else[v.C,0];v.alive[v.C]=v.alive[v.D]=0;v.mut=mut
  if rejection=='d0':v.isplayer[v.C]=0
  elif rejection=='alive':v.alive[v.C]=1
  elif rejection=='null':v.convert[v.C+0x1000]=0
  elif rejection=='blocked':v.put(v.C+0x501,1,1)
  go(v,0x1007b110);target=v.C if rejection=='none'else v.D if found else 0
  if target:
   assert v.get(v.W+0x1f8)==target and v.get(v.W+0x78)==0x1007a540;assert [e[0]for e in v.events if e[0]in ['anim','lock','named','schedule']]==['anim','lock','named','schedule'];assert next(e for e in v.events if e[0]=='schedule')[1]==0x400a3d71
  else:assert ('anim',5,1,0,0)in v.events
 # Coop TraceModel pHit only gates ORIGINAL line pHit; it must never select the candidate/temporary pHit.
 for r2,maxclients,players,modelhit,hit,world,frac in itertools.product([0,1],[-1,0,2],[0,1,2],[0,1],[0,1],[0,1],[1.,.5]):
  v=VM();v.rules=[1,r2];v.put(v.G+0x90,maxclients);v.players=[0 if players==0 else v.C,v.D];v.alive[v.C]=int(players==2);v.alive[v.D]=1;v.hits=[v.D if modelhit else 0]*2;v.hit=v.ED if hit else 0;v.world=v.ED if world else 0;v.fraction=frac;go(v,0x1007b110)
  chosen=bool(r2 and maxclients>=1 and modelhit and(hit or world))
  success=chosen or(frac!=1 and(hit or world))
  assert v.get(v.W+0x1f8)==(v.T if success else 0)
  assert not any(e[0]=='convert'and e[1]in [v.C+0x1000,v.D+0x1000]for e in v.events)
 return dict(cases=cases,steps=steps,bodies=2,bytes=1365,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[hex(x)for x in sorted(set(vm.ins)-covered)],target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))

