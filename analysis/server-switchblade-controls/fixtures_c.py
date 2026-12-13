"""PASS282 static switchblade controls instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('switchblade_controls_vm',VM_PATH)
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
 W,VT,G,G2,P,P2,P3,P4,T,T2=0x30000,0x31000,0x32000,0x33000,0x40000,0x43000,0x46000,0x49000,0x4c000,0x4f000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.random=0;self.valid=0;self.resolves=[self.T,self.T2];self.alive=1;self.lines=[];self.line_inputs=[];self.line_outputs=[]
  self.put(self.W,self.VT);self.put(self.W+0x160,self.P);self.put(self.W+0x204,0xaabbcc00);self.put(self.VT+0x198,0x770198);self.put(0x10223188,self.G);self.put(0x102230b0,0x7700b0)
  for g,time in [(self.G,10),(self.G2,50)]:self.put(g,vm.bits(time))
  for off in [0x128,0x1cc,0x1d0,0x1d8,0x14c]:self.put(self.W+off,0)
  for p in [self.P,self.P2,self.P3,self.P4,self.T,self.T2]:
   self.put(p,p+0x800);self.put(p+4,p+0x1000);self.put(p+0x800+8,0x770008);self.put(p+0x800+0xbc,0x7700bc);self.put(p+0x78,0x11223344);self.put(p+0x1000+0x54,vm.bits(30));self.put(p+0x1000+0xa0,0);self.put(p+0x1000+0x20c,p+0x1800)
  for a,f in [(0x101bbb68,1000000),(0x101a1390,1),(0x101a13c4,180)]:self.put(a,vm.bits(f))
  for a,f in [(0x101a1e70,.9),(0x101a1e48,.5),(0x101ae0c0,1.2),(0x101a1e88,1.5)]:self.put(a,vm.doublebits(f),8)
  self.put(0x8004,0x12345678)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=0xabcdef01
  if target==0x7700b0:
   self.events.append(('random',arg(0),arg(1)));result=self.random;name='random'
  elif target==0x100fc9f0:
   self.events.append(('sound',*[arg(i)for i in range(7)]));name='sound'
  elif target==0x770198:
   self.events.append(('anim',cx,arg(0),arg(1),arg(2),self.get(self.W+0x204,1)));self.r['esp']+=12;name='anim'
  elif target==0x770008:
   self.events.append(('schedule',cx,arg(0),self.get(cx+0x78)));self.r['esp']+=4;name='schedule'
  elif target==0x100ea240:
   self.events.append(('named',cx,arg(0),arg(1),self.get(self.W+0x1cc)));self.r['esp']+=8;name='named'
  elif target==0x10017780:self.events.append(('valid',cx));result=self.valid;name='valid'
  elif target==0x100177a0:self.events.append(('resolve',cx));result=self.resolves.pop(0);name='resolve'
  elif target==0x7700bc:self.events.append(('alive',cx));result=self.alive;name='alive'
  elif target==0x1011a800:
   start,end,mode,skip,out=[arg(i)for i in range(5)];v=lambda p:tuple(self.get(p+4*i)for i in range(3));self.line_inputs.append((v(start),v(end),mode,skip));index=len(self.line_inputs)-1;fraction,pos=self.lines[index]
   values=[0x55440000+index*256+i for i in range(14)];values[4]=vm.bits(fraction);values[5:8]=[vm.bits(x)for x in pos]
   for i,x in enumerate(values):self.put(out+4*i,x)
   self.line_outputs.append(values);name='trace'
  else:raise AssertionError(('unmodeled call',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['cvtpd2ps','addsd','movsd','movups','movq','ucomisd','sqrtsd']:
    self.trace.append(pc);self.steps+=1
    if op=='ucomisd':
     x,y=[vm.doublevalue(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
    elif op=='sqrtsd':self.wr(ps[0],vm.doublebits(math.sqrt(vm.doublevalue(self.rd(ps[1])))))
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='movsd':self.wr(ps[0],self.rd(ps[1]))
    else:
     width=16 if op=='movups'else 8
     src=self.get(self.address(ps[1]),width)if '['in ps[1]else self.r[ps[1]]
     if '['in ps[0]:self.put(self.address(ps[0]),src,width)
     else:self.r[ps[0]]=src&((1<<(width*8))-1)
   else:
    candidates={nxt}
    if op.startswith('j')and tail.startswith('0x'):candidates.add(int(tail,16))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t=='ret'};per={}
 def go(v,start,nargs=0):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};caller=[v.get(0x8004+4*i)for i in range(nargs+1)]
  v.run(start,ends);assert before=={r:v.r[r]for r in before};assert vm.ins[v.pc]=='ret'and v.get(v.r['esp'])==0xdeadbeef;v.r['esp']+=4
  assert v.r['esp']==0x8004 and caller==[v.get(0x8004+4*i)for i in range(nargs+1)]
  cases+=1;steps+=v.steps+1;covered.update(v.trace);covered.add(v.pc);per[hex(start)]=per.get(hex(start),0)+1
 def checkfloat(v,off,want):
  actual=vm.value(v.get(v.W+off));assert actual==vm.f32(want)or(math.isnan(actual)and math.isnan(want)),(hex(off),actual,want)
 # Primary gates, selector results including invalid out-of-contract RNG values.
 for timer,sprint,mode,rng in itertools.product([-float('inf'),0.,10.,11.,float('inf'),float('nan')],[0,1,0x100],[0,1,255],[-1,0,1,2,3,0x80000000]):
  v=VM();v.put(v.W+0x1cc,vm.bits(timer));v.put(v.W+0x128,sprint);v.put(v.W+0x204,mode,1);v.random=rng;go(v,0x10079f50)
  if timer>10 or sprint:assert not v.events and v.get(v.W+0x1d0)==0
  else:
   assert ('random',0,2)in v.events;animations=[e for e in v.events if e[0]=='anim'];anim=(8 if mode else 3)if rng==0 else (18 if mode else 16)if rng in[1,2]else None
   assert len(animations)==int(anim is not None)
   if anim is not None:assert animations[0][1:5]==(v.W,anim,1,0)
   assert [e[0]for e in v.events]==(['sound']if not mode else[])+['random']+(['anim']if anim is not None else[])+['schedule','named']
   if not mode:assert v.events[0][1:]==(v.P+0x1800,1,0x101ade60,0x3f800000,0x3f4ccccd,0,100)
   assert next(e for e in v.events if e[0]=='schedule')[1:]==(v.P,0x3e23d70a,0x11223344)
   assert v.get(v.P+0x78)==(0x100e80b0 if mode else 0x100e87d0)
   checkfloat(v,0x1cc,10+(.9 if mode else .5));checkfloat(v,0x1d0,10+(1.2 if mode else 1));checkfloat(v,0x1d8,10+(1.2 if mode else 1));assert v.r['eax']==v.G
 # Sound mode changes determine selected attack; RNG/animation changes do not reselect it.
 for initial,after_sound,after_random,after_named in itertools.product([0,1],[0,255],[0,255],[0,255]):
  v=VM();v.put(v.W+0x204,initial,1)
  v.hooks['sound']=lambda w:w.put(w.W+0x204,after_sound,1)
  v.hooks['random']=lambda w:w.put(w.W+0x204,after_random,1)
  v.hooks['anim']=lambda w:(w.put(w.W+0x160,w.P2),w.put(w.G,vm.bits(20)))
  v.hooks['schedule']=lambda w:(w.put(w.W+0x160,w.P3),w.put(w.G,vm.bits(30)))
  v.hooks['named']=lambda w:(w.put(w.W+0x204,after_named,1),w.put(0x10223188,w.G2))
  go(v,0x10079f50);selected=initial or after_sound
  assert v.get(v.P2+0x78)==0x11223344 and v.get(v.P3+0x78)==(0x100e80b0 if selected else 0x100e87d0)
  assert next(e for e in v.events if e[0]=='schedule')[1]==v.P2;assert next(e for e in v.events if e[0]=='named')[1]==v.P3
  checkfloat(v,0x1cc,30+(.9 if selected else .5));checkfloat(v,0x1d0,50+(1.2 if after_named else 1));checkfloat(v,0x1d8,50+(1.2 if after_named else 1))
 # Rage: independently resolved target, exact integer wrap and both pre-pushed RNG arguments.
 for valid,alive,mode,rng,yaw in itertools.product([0,1],[0,1],[0,1,255],[-1,0,1,2,3],[-1000.,-180.5,179.75,180.,540.,900.,float('nan'),float('inf'),2147483648.]):
  v=VM();v.valid=valid;v.alive=alive;v.put(v.W+0x204,mode,1);v.random=rng;v.put(v.T2+0x1000+0x54,vm.bits(yaw));v.put(v.W+0x128,123);v.put(v.W+0x1cc,vm.bits(float('inf')));go(v,0x1007a110)
  assert [e[0]for e in v.events].count('resolve')==(2 if valid and alive else 1 if valid else 0)
  if valid and alive:
   f=vm.f32(vm.f32(yaw)+180);i= -2147483648 if not math.isfinite(f)or f>=2147483648 or f< -2147483648 else int(f);j=i-360 if i>360 else i;j=0 if j==360 else j
   assert v.get(v.P+0x1000+0x54)==vm.bits(float(j)) and v.get(v.P+0x1000+0xa0)==1
  else:assert v.get(v.P+0x1000+0x54)==vm.bits(30)and v.get(v.P+0x1000+0xa0)==0
  animations=[e for e in v.events if e[0]=='anim'];expected=([8,18,19]if mode else[3,16,16])[rng]if rng in[0,1,2]else None
  assert len(animations)==int(expected is not None)
  if expected is not None:assert animations[0][2:5]==(expected,1,0)
  assert ('random',0,2)in v.events and v.get(v.P+0x78)==0x100e8440;checkfloat(v,0x1cc,10+(.9 if mode else .5));assert v.get(v.W+0x1d0)==0 and v.get(v.W+0x1d8)==0
 # Validity bool does not guarantee a private object. These invalid-pointer paths must fault, not quietly succeed.
 fault_probes=0
 for null_index in [0,1]:
  v=VM();v.valid=1;v.resolves[null_index]=0
  try:v.run(0x1007a110,ends);raise AssertionError('missing NULL fault')
  except KeyError:pass
  assert not any(e[0]=='random'for e in v.events);fault_probes+=1
 # Hooks can change owner/handle between validity and each resolution, and during scheduler.
 for mode in [0,1]:
  v=VM();v.valid=1;v.put(v.W+0x204,mode,1);v.hooks['valid']=lambda w:w.put(w.W+0x160,w.P2);v.hooks['alive']=lambda w:w.put(w.W+0x160,w.P3);v.hooks['schedule']=lambda w:(w.put(w.W+0x160,w.P4),w.put(w.G,vm.bits(60)))
  go(v,0x1007a110);assert [e[1]for e in v.events if e[0]=='resolve']==[v.P2+0x1f0c,v.P3+0x1f0c];assert v.get(v.P3+0x1000+0x54)==vm.bits(210);assert v.get(v.P4+0x78)==0x100e8440;checkfloat(v,0x1cc,60+(.9 if mode else .5))
 for value in [0,4,5,7,8,0x80000000,0xffffffff]:
  v=VM();v.random=value;go(v,0x1007a2b0);assert v.events==[('random',4,7)]and v.get(v.W+0x14c)==value and v.r['eax']==value
 for mode,time,mut in itertools.product([0,1,2,255],[-float('inf'),-1.,10.,16777216.,float('inf'),float('nan')],[False,True]):
  v=VM();v.put(v.W+0x204,mode,1);v.put(v.G,vm.bits(time));v.put(v.G2,vm.bits(time))
  if mut:v.hooks['anim']=lambda w:(w.put(w.W+0x204,37,1),w.put(0x10223188,w.G2))
  go(v,0x1007a2d0);assert v.events==[('anim',v.W,9 if mode else 4,1,0,0 if mode else 1)];assert v.get(v.W+0x204)==(0xaabbcc00|(37 if mut else 0 if mode else 1));assert v.r['eax']==(v.G2 if mut else v.G)
  for off in [0x1cc,0x1d0,0x1d8]:checkfloat(v,off,vm.f32(time)+1.5)
 # Trace refinement: independent supplied hit results, 14-DWORD copy incl trailing hitgroup.
 def tracecase(lines,start=(1.,2.,3.),originalend=(4.,6.,8.)):
  v=VM();S,O,LO,HI=0x60000,0x61000,0x62000,0x63000;v.lines=lines
  for p,values in [(S,start),(LO,(-1.,-2.,-3.)),(HI,(1.,2.,3.))]:
   for i,x in enumerate(values):v.put(p+i*4,vm.bits(x))
  initial=[0x66770000+i for i in range(14)];initial[5:8]=[vm.bits(x)for x in originalend]
  for i,x in enumerate(initial):v.put(O+4*i,x)
  for i,x in enumerate([S,O,LO,HI,0x76543210,0x12345678]):v.put(0x8004+4*i,x)
  go(v,0x10079690,5);expected=None;best=1000000.
  if lines[0][0]<1:expected=0
  else:
   for i,(fraction,point)in enumerate(lines[1:],1):
    if fraction<1:
     d=[vm.f32(vm.f32(point[k])-vm.f32(start[k]))for k in range(3)];s=vm.f32(vm.f32(vm.f32(d[1]*d[1])+vm.f32(d[0]*d[0]))+vm.f32(d[2]*d[2]));dist=vm.f32(math.sqrt(s))
     if dist<best:expected=i;best=dist
  assert [v.get(O+i*4)for i in range(14)]==(initial if expected is None else v.line_outputs[expected])
  extended=tuple(vm.bits(vm.f32(vm.f32(vm.f32(originalend[k])-vm.f32(start[k]))*2)+vm.f32(start[k]))for k in range(3))
  assert v.line_inputs[0]==(tuple(vm.bits(x)for x in start),extended,0,0x76543210)
  if lines[0][0]<1:assert len(v.line_inputs)==1 and v.r['eax']==0xabcdef01
  else:
   assert len(v.line_inputs)==9 and v.r['eax']==2
   corners=list(itertools.product([-1.,1.],[-2.,2.],[-3.,3.]))
   for inp,corner in zip(v.line_inputs[1:],corners):assert inp[1]==tuple(vm.bits(vm.f32(vm.value(extended[k])+corner[k]))for k in range(3))and inp[2:]==(0,0x76543210)
 for frac in [-float('inf'),-1.,0.,.999,1.,2.,float('inf'),float('nan')]:tracecase([(frac,(4,5,6))]+[(1.,(0,0,0))]*8)
 for chosen,frac,dist in itertools.product(range(8),[0.,.5,1.,float('nan')],[0.,3.,1000000.,2000000.,float('inf'),float('nan')]):
  lines=[(1.,(0,0,0))]+[(1.,(0,0,0))]*8;lines[chosen+1]=(frac,(dist,0,0));tracecase(lines,start=(0.,0.,0.))
 tracecase([(float('nan'),(0,0,0))]+[(.5,(x,0,0))for x in [9.,8.,8.,7.,6.,5.,4.,3.]],start=(0.,0.,0.))
 tracecase([(1.,(0,0,0))]+[(.5,(2.,0,0))]*8,start=(0.,0.,0.))
 return dict(cases=cases,steps=steps,primary_bodies=5,primary_bytes=1520,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[hex(x)for x in sorted(set(vm.ins)-covered)],per_body_cases=per,null_fault_probes=fault_probes,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))

