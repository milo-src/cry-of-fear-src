"""PASS285 static rifle zoom controls instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('rifle_zoom_controls_vm',VM_PATH)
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
 p=Path(__file__).with_name('audit-b.json')
 if not p.exists():p=Path(__file__).with_name('audit-b.json')
 data=json.loads(p.read_text(encoding='utf8'));vm.ins.clear();vm.nextpc.clear()
 for r in data['ranges']:
  a,end=int(r['entry'],16),int(r['end_exclusive'],16);q=raw(a,end-a);assert q.hex()==r['native_hex'] and hashlib.sha256(q).hexdigest()==r['native_sha256']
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
  q=raw(int(r['address'],16),r['bytes']);assert q.hex()==r['bytes_hex'] and hashlib.sha256(q).hexdigest()==r['sha256']
 for r in data['ranges']+data['dependencies']:
  assert hashlib.sha256((ROOT/r.get('source',r.get('path'))).read_bytes()).hexdigest()==r.get('source_sha256',r.get('sha256'))
 return data
class VM(vm.VM):
 W,V,VT,G,G2,P,P2,P3,P4=0x30000,0x31000,0x32000,0x33000,0x34000,0x40000,0x44000,0x48000,0x4c000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.seen={};self.duration=2.;self.result=0xabc123ef
  for a,n in[(self.W,0x220),(self.V,0x300),(self.G,0xa0),(self.G2,0xa0)]+[(p,0x1500)for p in[self.P,self.P2,self.P3,self.P4]]:
   for i in range(n):self.put(a+i,0,1)
  self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.W+0x160,self.P);self.put(self.VT+8,0x770008);self.put(self.VT+0x198,0x770198);self.put(0x10223188,self.G)
  self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(50));self.put(self.G+0x98,0x50000);self.put(self.G2+0x98,0xfffffff0)
  for i,x in enumerate([1.,2.,3.]):self.put(self.G+0x28+4*i,vm.bits(x))
  for p in[self.P,self.P2,self.P3,self.P4]:
   self.put(p+4,p+0x1000);self.put(p+0x1000+0x20c,p+0x1800);self.put(p+0x1000+0x274,vm.bits(123));self.put(p+0x1000+0xbc,0x77777777);self.put(p+0x1000+0x21c,42+(p-self.P)//0x4000)
  for c in[0x10223000,0x10223004,0x10223008,0x1022301c,0x10223070]:self.put(c,c-0x10000000)
  for c,n in[(0x102265cc,51),(0x10226668,52),(0x102266c4,53)]:self.put(c,n)
  self.put(self.V+0x20c,0x80000);self.put(0x101a1e18,vm.doublebits(.25),8);self.put(0x8004,0x12345678)
 def call(self,target):
  if target==0x10066f60:
   # True nested native call, including callee RET. No replacement PostZoom algorithm.
   old=self.r['esp'];ret=vm.nextpc[self.trace[-1]];self.r['esp']-=4;self.put(self.r['esp'],ret)
   self.run(target,{0x10067093,0x10067152});pc=self.pc;self.trace.append(pc);self.steps+=1
   assert vm.ins[pc]=='ret'and self.get(self.r['esp'])==ret;self.r['esp']+=4;assert self.r['esp']==old;return
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=self.result;pop=0
  if target in[0x223000,0x223004,0x223008,0x22301c]:
   name={0x223000:'begin',0x223004:'end',0x223008:'byte',0x22301c:'coord'}[target];n={0x223000:4,0x223004:0,0x223008:1,0x22301c:1}[target];self.events.append((name,*[arg(i)for i in range(n)]))
  elif target==0x770008:
   name='schedule';assert cx==self.W;self.events.append((name,cx,arg(0),self.get(self.W+0x78)));pop=4
  elif target==0x770198:
   name='anim';assert cx==self.W;self.events.append((name,arg(0),arg(1),arg(2),self.get(self.W+0x106,1)));pop=12
  elif target==0x10119c00:
   name='fade';self.events.append((name,arg(0),tuple(self.get(arg(1)+4*i)for i in range(3)),*[arg(i)for i in range(2,6)],self.get(self.W+0x78)))
  elif target==0x100fc9f0:
   name='sound';self.events.append((name,*[arg(i)for i in range(7)]))
  elif target==0x100dfea0:
   name='forward';assert cx==self.get(self.W+0x160)and arg(1)==0x3db27eb6;self.events.append((name,cx,arg(0),arg(1)));result=arg(0);pop=8
   for i in range(3):self.put(arg(0)+4*i,self.get(self.get(0x10223188)+0x28+4*i))
  elif target==0x223070:
   name='model';assert arg(0)==self.get(self.get(self.W+4)+0x20c);self.events.append((name,arg(0),arg(1)));result=0x83000
  elif target==0x1000f390:
   name='duration';assert arg(0)==0x83000;self.events.append((name,arg(0),arg(1)));assert self.fpu_depth==0;self.st0=vm.f32(self.duration);self.fpu_depth=1;self.fp_pushes+=1
  else:raise AssertionError(('unmodeled external',hex(target)))
  self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r['esp']+=pop;self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   assert self.steps<20000
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['cvtpd2ps','addsd','shufps','movups','fadd']:
    self.trace.append(pc);self.steps+=1
    if op=='shufps':
     assert tail=='xmm0,xmm0,0x0';low=self.r['xmm0']&0xffffffff;self.r['xmm0']=sum(low<<(32*i)for i in range(4))
    elif op=='movups':assert ps[0].startswith('XMMWORD PTR');self.put(self.address(ps[0]),self.r[ps[1]],16)
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='fadd':assert self.fpu_depth==1;self.st0+=vm.value(self.rd(tail))
    else:self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
   else:
    candidates={nxt}
    if op.startswith('j'):
     if tail.startswith('0x'):candidates.add(int(tail,16))
     elif op=='jmp':candidates.add(self.rd(tail))
    super().run(pc,candidates);nxt=self.pc
    if op=='fstp':assert self.fpu_depth==1;self.fpu_depth=0;self.fp_pops+=1
   pc=nxt
  self.pc=pc;return self

def run():
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t=='ret'};per={}
 def go(v,start):
  nonlocal cases,steps
  before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.run(start,ends)
  assert before=={r:v.r[r]for r in before};retpc=v.pc;assert vm.ins[retpc]=='ret';v.pc=v.get(v.r['esp']);v.r['esp']+=4;assert v.pc==0xdeadbeef and v.r['esp']==0x8004 and v.get(0x8004)==0x12345678;assert v.fpu_depth==0
  cases+=1;steps+=v.steps+1;covered.update(v.trace);covered.add(retpc);per[hex(start)]=per.get(hex(start),0)+1
 def eq(actual,expected):assert actual==vm.bits(expected)or(math.isnan(vm.value(actual))and math.isnan(expected))
 def msg(typ,p,fields,mode=1):return [('begin',mode,typ,0,p+0x1800)]+fields+[('end',)]
 zoom=lambda rate,a,b:[('coord',vm.bits(rate)),('byte',a),('byte',b)]
 iron=lambda active:[('coord',0)]*3+[('byte',30),('byte',active)]
 # Entry branch snapshots raised BYTE; all high bits are independent of this branch.
 for raised,override in itertools.product([0,1,2,128,255,0x100,0x10001],[0,1,0xffffffff,0x12345678]):
  v=VM();v.put(v.W+0x106,raised);v.put(v.W+0x16c,override);v.put(v.W+0x78,0x76543210);go(v,0x10066f60);on=bool(raised&255)
  packets=msg(51,v.P,zoom(666,1,1))+msg(52,v.P,iron(1))if on else msg(52,v.P,iron(0))
  assert v.events[:-1]==packets and v.events[-1]==('fade',v.P,(0,0,0),vm.bits(.2),0,255,0,0x76543210)
  assert v.get(v.P+0x1000+0xbc)==((0x101b7768-0x50000)&0xffffffff if on else override or(0x101b76c8-0x50000)&0xffffffff)
  assert v.get(v.P+0x1000+0x274)==vm.bits(30 if on else 123);assert v.r['eax']==(v.result if on else v.P+0x1000)
  assert v.get(v.W+0x106)==raised and v.get(v.W+0x78)==0x76543210
 # Raised branch remains selected when first message callback clears raised. Every later recipient is fresh.
 v=VM();v.put(v.W+0x106,1,1)
 def endhook(q,n):
  q.put(q.W+0x160,q.P2 if n==1 else q.P3);q.put(q.W+0x106,0,1)
 v.hooks['end']=endhook;go(v,0x10066f60)
 assert v.events[:5]==msg(51,v.P,zoom(666,1,1))and v.events[5:12]==msg(52,v.P2,iron(1));assert v.events[-1][1]==v.P3
 assert v.get(v.P3+0x1000+0x274)==vm.bits(30)and v.get(v.P+0x1000+0x274)==vm.bits(123)
 # Enter stores happen before Fade; subsequent Fade mutation is retained.
 v=VM();v.put(v.W+0x106,1,1)
 def fadeenter(q,n):
  assert q.get(q.P+0x1000+0x274)==vm.bits(30)and q.get(q.P+0x1000+0xbc)==0x101b7768-0x50000
  q.put(q.P+0x1000+0xbc,0xdeadbeef);q.put(q.W+0x160,q.P2)
 v.hooks['fade']=fadeenter;go(v,0x10066f60);assert v.get(v.P+0x1000+0xbc)==0xdeadbeef and v.get(v.P2+0x1000+0xbc)==0x77777777
 # Exit reads override and stringbase only AFTER Fade and writes latest owner, including wrapped string offsets.
 for override in[0,0x80000000,17]:
  v=VM()
  def fadexit(q,n):q.put(q.W+0x16c,override);q.put(q.W+0x160,q.P2);q.put(0x10223188,q.G2)
  v.hooks['fade']=fadexit;go(v,0x10066f60);assert v.get(v.P2+0x1000+0xbc)==(override or(0x101b76c8-0xfffffff0)&0xffffffff);assert v.get(v.P+0x1000+0xbc)==0x77777777
 # Toggle gates use only one now snapshot and future-only JA. No button, cvar, ammo or reload guard.
 times=[float('-inf'),9.,10.,11.,float('nan'),float('inf')]
 for p,s,t,state,suicide,raised in itertools.product(times,times,times,[0,1],[0,1],[0,1]):
  v=VM();v.put(v.W+0x1cc,vm.bits(p));v.put(v.W+0x1d0,vm.bits(s));v.put(v.W+0x1d4,vm.bits(t));v.put(v.W+0x128,state);v.put(v.W+0x140,suicide);v.put(v.W+0x106,raised,1);go(v,0x100682a0)
  allowed=not(p>10 or s>10 or t>10 or state or suicide)
  if not allowed:assert not v.events and v.get(v.W+0x106,1)==raised
  elif not raised:
   assert v.events==[('anim',7,1,0,1),('schedule',v.W,vm.bits(.1),0),('fade',v.P,(0,0,0),vm.bits(.1),vm.bits(1),255,5,0x10068520)]
   assert v.get(v.W+0x78)==0x10068520 and v.get(v.W+0x106,1)==1 and v.get(v.P+0x1000+0x274)==vm.bits(123)
  else:
   assert v.events==[('anim',8,1,0,0)]+msg(52,v.P,iron(0))+[('fade',v.P,(0,0,0),vm.bits(.2),0,255,0,0)]+msg(51,v.P,zoom(666,0,0))
   assert v.get(v.W+0x106,1)==0 and v.get(v.P+0x1000+0x274)==vm.bits(90)
  if allowed:assert all(v.get(v.W+o)==vm.bits(10.25)for o in[0x1cc,0x1d0,0x1d4,0x1d8])and v.r['eax']==v.G
 # Any nonzero low raised byte exits, high adjacent bytes alone do not. Timers propagate NaN/Inf.
 for raised,now in itertools.product([1,128,255,0x100,0x10001],[float('nan'),float('inf'),16777216.,-1.]):
  v=VM();v.put(v.W+0x106,raised);v.put(v.G,vm.bits(now));[v.put(v.W+o,vm.bits(float('-inf')))for o in[0x1cc,0x1d0,0x1d4]];go(v,0x100682a0)
  assert v.events[0][1]==(8 if raised&255 else 7);assert v.get(v.W+0x106,1)==(0 if raised&255 else 1);assert v.get(v.W+0x107,3)==raised>>8
  for o in[0x1cc,0x1d0,0x1d4,0x1d8]:eq(v.get(v.W+o),vm.f32(vm.f32(now)+.25))
 # Scheduler's write is overwritten by assignment of Zoom; Fade can replace it again.
 v=VM();v.hooks['schedule']=lambda q,n:(q.put(q.W+0x78,0x11111111),q.put(q.W+0x160,q.P2));v.hooks['fade']=lambda q,n:(q.put(q.W+0x78,0x22222222),q.put(0x10223188,q.G2));go(v,0x100682a0)
 assert v.events[-1][1]==v.P2 and v.events[-1][-1]==0x10068520 and v.get(v.W+0x78)==0x22222222 and v.get(v.W+0x1cc)==vm.bits(50.25)
 # Animation callback can re-raise BYTE before actual nested PostZoom, producing raised message path inside exit toggle.
 v=VM();v.put(v.W+0x106,1,1);v.hooks['anim']=lambda q,n:q.put(q.W+0x106,1,1);go(v,0x100682a0)
 assert v.events[1:6]==msg(51,v.P,zoom(666,1,1))and v.events[6:13]==msg(52,v.P,iron(1))and v.get(v.W+0x106,1)==1 and v.get(v.P+0x1000+0x274)==vm.bits(90)
 # HoldBreath release requires only a nonzero BYTE after PostZoom, with explicit MSG_ONE_UNRELIABLE and seven sound args.
 for breath in[0,1,128,255,0x100]:
  v=VM();v.put(v.W+0x106,1,1);v.put(v.P+0x3bc,breath);go(v,0x100682a0)
  if breath&255:
   k=1+len(msg(52,v.P,iron(0)))+1;assert v.events[k:k+3]==msg(53,v.P,[('byte',0)],8)
   assert v.events[k+3]==('sound',v.P+0x1800,2,0x101b7714,vm.bits(1),vm.bits(.8),0,100);assert v.get(v.P+0x3bc)==breath&0xffffff00
  else:assert not any(e[0]=='sound'for e in v.events)
 # Fresh owners after PostZoom/Fade, HoldBreath End and sound; ID/pointer reads are dynamic.
 v=VM();v.put(v.W+0x106,1,1);v.put(v.P2+0x3bc,1,1)
 v.hooks['fade']=lambda q,n:q.put(q.W+0x160,q.P2)
 def endexit(q,n):
  if n==2:q.put(q.W+0x160,q.P3)
 v.hooks['end']=endexit;v.hooks['sound']=lambda q,n:(q.put(q.W+0x160,q.P4),q.put(0x102265cc,71));go(v,0x100682a0)
 assert ('begin',8,53,0,v.P2+0x1800)in v.events and ('sound',v.P3+0x1800,2,0x101b7714,vm.bits(1),vm.bits(.8),0,100)in v.events
 assert ('begin',1,71,0,v.P4+0x1800)in v.events and v.get(v.P4+0x1000+0x274)==vm.bits(90)
 # Zoom itself does not test raised or deadlines. It overwrites Think AFTER scheduling and returns full scheduler EAX.
 for raised,state,deadline in itertools.product([0,1,255],[0,1,5],[0.,11.,float('nan')]):
  v=VM();v.put(v.W+0x106,raised,1);v.put(v.W+0x128,state);v.put(v.W+0x1cc,vm.bits(deadline));v.put(v.W+0x78,0x77777777);go(v,0x10068520)
  assert v.events==msg(51,v.P,zoom(400,1,1))+[('schedule',v.W,vm.bits(.15),0x77777777)]
  assert v.get(v.P+0x1000+0x274)==vm.bits(85)and v.get(v.W+0x78)==0x10066f60 and v.r['eax']==v.result and v.get(v.W+0x1cc)==vm.bits(deadline)
 v=VM();v.hooks['end']=lambda q,n:q.put(q.W+0x160,q.P2)
 def schzoom(q,n):assert q.get(q.P2+0x1000+0x274)==vm.bits(85);q.put(q.W+0x78,0x11111111);q.put(q.W+0x160,q.P3)
 v.hooks['schedule']=schzoom;go(v,0x10068520);assert v.get(v.P+0x1000+0x274)==vm.bits(123)and v.get(v.P3+0x1000+0x274)==vm.bits(123)and v.get(v.W+0x78)==0x10066f60
 # Idle has no raised/iron/attack timer gate, always calls vectorcopy first and requests sequence0.
 for deadline,state,suicide,raised,attack in itertools.product(times,[0,1],[0,1],[0,1],[9.,11.]):
  v=VM();v.put(v.W+0x1d8,vm.bits(deadline));v.put(v.W+0x128,state);v.put(v.W+0x140,suicide);v.put(v.W+0x106,raised,1);v.put(v.W+0x178,1,1);v.put(v.W+0x1cc,vm.bits(attack));go(v,0x10068490)
  allowed=not(deadline>10 or state or suicide);assert v.events[0][0]=='forward';assert[e[0]for e in v.events]==(['forward','anim','model','duration']if allowed else['forward'])
  if allowed:assert v.events[1][1:4]==(0,1,0)and v.events[-1]==('duration',0x83000,42)and v.get(v.W+0x1d8)==vm.bits(12)
  assert v.get(v.W+0x1cc)==vm.bits(attack)
 for duration,now in itertools.product([-2.,0.,.1,float('nan'),float('inf')],[10.,16777216.]):
  v=VM();v.duration=duration;v.hooks['duration']=lambda q,n,x=now:q.put(q.G,vm.bits(x));go(v,0x10068490);eq(v.get(v.W+0x1d8),vm.f32(vm.f32(duration)+vm.f32(now)))
 v=VM();v.hooks['forward']=lambda q,n:q.put(q.W+0x128,1);go(v,0x10068490);assert[e[0]for e in v.events]==['forward']
 v=VM();v.hooks['anim']=lambda q,n:q.put(q.W+0x160,q.P2);v.hooks['model']=lambda q,n:q.put(q.P2+0x1000+0x21c,99);go(v,0x10068490);assert v.events[-1]==('duration',0x83000,43)
 assert set(vm.ins)==covered,(set(vm.ins)-covered)
 return dict(result='PASS',cases=cases,steps=steps,primary_bodies=4,primary_bytes=1251,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[],per_body_cases=per,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
