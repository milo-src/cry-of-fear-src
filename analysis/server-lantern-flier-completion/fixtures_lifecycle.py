"""PASS278 static lantern lifecycle instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('lantern_lifecycle_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')

ENTRIES=[0x100500b0,0x100500e0,0x100501a0,0x10050220,0x100506a0,0x10050950,0x10050a40]

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 p=Path(__file__).with_name('audit-lifecycle.json')
 if not p.exists():p=Path(__file__).with_name('audit-lifecycle.json')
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
 W,VT,V,G,P,P2,OUT=0x30000,0x32000,0x34000,0x36000,0x38000,0x3c000,0x40000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.rng=[50,0];self.mutation=0;self.duration=2.;self.model=0x456789;self.helper_result=0xfedcba98
  self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.W+0x160,self.P);self.put(self.V+0x20c,0xabcdef00);self.put(self.V,0x456)
  self.put(self.VT+0x30,0x770030);self.put(0x10222f50,0x770050);self.put(0x10223070,0x770070);self.put(self.VT+8,0x770008);self.put(self.VT+0x198,0x770198);self.put(0x102230b0,0x770100);self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G+0x98,0x87650000)
  self.put(0x101a1390,vm.bits(1));self.put(0x101a1e48,vm.doublebits(.5),8)
  for f in [0x128,0x140,0x1cc,0x1d0,0x1d8,0x16c,0x170,0x78,0x168,0x110,0x10c,0x158,0x15c,0x174]:self.put(self.W+f,0)
  for owner in [self.P,self.P2]:
   self.put(owner+4,owner+0x2200);self.put(owner+0x2200+0x21c,5 if owner==self.P else 6)
   for f in [0x1ea8,0x5d0,0x308]:self.put(owner+f,0)
  self.put(0x8004,self.OUT);self.put(0x8008,0x12345678)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x770008:
   self.events.append(('schedule',arg(0),self.get(self.W+0x78),self.get(self.W+0x128),self.get(self.W+0x140)))
   self.r['esp']+=4
   if self.mutation&1:self.put(self.W+0x78,0xaaaa);self.put(self.W+0x128,77)
  elif target==0x1011c1a0:
   self.events.append(('deploy',self.r['ecx'],*[arg(i)for i in range(6)]));self.r['esp']+=24
  elif target==0x770100:
   self.events.append(('rng',arg(0),arg(1)));self.r['eax']=self.rng.pop(0)
   if self.mutation&1:self.put(self.W+0x128,1);self.put(self.W+0x1cc,vm.bits(1000))
   self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd;return
  elif target==0x770198:
   self.events.append(('anim',*[arg(i)for i in range(3)]));self.r['esp']+=12
   if self.mutation&2:
    self.put(self.W+0x160,self.P2);self.put(self.G,vm.bits(20))
  elif target==0x100fc9f0:
   self.events.append(('sound',*[arg(i)for i in range(7)]))
   if self.mutation&4:self.put(self.W+0x160,self.P2);self.put(self.G,vm.bits(30))
  elif target==0x10116a30:
   self.events.append(('soundprecache',arg(0)))
   if self.mutation&8:self.put(self.W+0x16c,0x123);self.put(self.W+0x170,0x456)
  elif target==0x10116990:
   self.events.append(('model',arg(0)))
   if self.mutation&8:self.put(self.W+0x16c,0x123);self.put(self.W+0x170,0x456)
  elif target==0x10116940:
   offset=arg(0);self.events.append(('custom',offset));self.put(self.r['esp'],(offset+self.get(self.G+0x98))&0xffffffff)
   if self.mutation&16:self.put(self.W+0x170,0x789)
  elif target==0x770030:
   self.events.append(('precache_dispatch',self.get(self.V)))
   if self.mutation&1:
    self.put(self.W+0x170,0x777);self.put(self.W+4,self.V+0x1000);self.put(self.V+0x1000+0x20c,0xbbbb);self.put(self.G+0x98,0x87651000)
  elif target==0x770050:
   self.events.append(('setmodel',arg(0),arg(1)))
   if self.mutation&2:
    self.put(self.W+4,self.V+0x2000);self.put(self.G+0x98,0x87652000)
  elif target==0x1011d150:
   self.events.append(('fallinit',self.r['ecx']))
  elif target==0x770070:
   self.events.append(('modelptr',arg(0),arg(1)));self.r.update(eax=self.model,ecx=0xcccccccc,edx=0xdddddddd)
   if self.mutation&4:self.put(self.P2+0x2200+0x21c,999)
   return
  elif target==0x1000f390:
   self.events.append(('duration',arg(0),arg(1)));self.st0=vm.f32(self.duration);self.fpu_depth=1;self.fp_pushes+=1
   if self.mutation&8:self.put(self.G,vm.bits(30))
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r.update(eax=self.helper_result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['sete','cvtpd2ps','addsd','fadd','fstp']:
    self.trace.append(pc);self.steps+=1
    if op=='fadd':assert self.fpu_depth==1;self.st0+=vm.value(self.rd(tail))
    elif op=='fstp':assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth=0;self.fp_pops+=1
    elif op=='sete':self.wr(tail,int(self.z))
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    else:self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
   else:
    # Execute one original instruction, including conditional/noncontiguous jumps.
    candidates={nxt}
    if op.startswith('j')and tail.startswith('0x'):candidates.add(int(tail,16))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self


def run():
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t.startswith('ret')}|{0x1011d150}
 def go(v,start,cleanup=0,loop=False):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};canary=v.get(0x8008)
  if loop:
   v.run(start,{0x100509e0});v.run(0x100509e0,{0x100509f6});assert v.z and v.get(v.W+0x110)==0
   # Explicitly apply conditional branch to show non-progress; do not pretend RET.
   assert vm.ins[v.pc]=='je 0x100509e0';v.trace.append(v.pc);v.steps+=1;v.pc=0x100509e0
   covered.update(v.trace);steps+=v.steps;cases+=1;return v
  v.run(start,ends);assert before=={r:v.r[r]for r in before}
  if v.pc==0x1011d150:
   assert v.trace[-1]==0x10050a2e;v.call(v.pc)
  else:
   r=vm.ins[v.pc].split();assert (int(r[1],0)if len(r)>1 else 0)==cleanup
   covered.add(v.pc);v.steps+=1
  v.return_ip=v.get(v.r['esp']);assert v.return_ip==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup and v.get(0x8008)==canary
  covered.update(v.trace);steps+=v.steps;cases+=1;return v
 for state,result in itertools.product([0,1,666,0xffffffff],[0,1,0x100,0x80000000,0xffffffff]):
  v=VM();v.helper_result=result;v.put(v.W+0x128,123);v.put(v.W+0x140,state);v.put(v.W+0x78,0x11223344);go(v,0x100500b0)
  assert v.events==[('deploy',v.W,0x101ade28,0x101a9af4,0,0x101a9b48,0,0)]and v.r['eax']==result
  assert v.get(v.W+0x128)==0 and v.get(v.W+0x140)==state and v.get(v.W+0x78)==0x11223344
 values=[-float('inf'),0.,10.,11.,float('inf'),float('nan')]
 for now,deadlines,state,rng0,rng1,mut in itertools.product([10.,float('nan')],[(x,0.,0.)for x in values]+[(0.,x,0.)for x in values]+[(0.,0.,x)for x in values],[(0,0),(1,0),(0,0x100)],[49,50],[0,1,2,3,0xffffffff],[0,1]):
  v=VM();v.put(v.G,vm.bits(now));v.rng=[rng0,rng1];v.mutation=mut
  for f,x in zip([0x1cc,0x1d0,0x1d8],deadlines):v.put(v.W+f,vm.bits(x))
  for f,x in zip([0x128,0x140],state):v.put(v.W+f,x)
  go(v,0x100500e0);eligible=not any(x>now for x in deadlines)and not any(state);expected=[]
  if eligible:expected=[('rng',0,599)]
  if eligible and rng0==50:expected.append(('rng',0,2))
  if eligible and rng0==50 and rng1 in [0,1,2]:expected.append(('anim',8+rng1,1,0))
  assert v.events==expected
 for classname,pool in itertools.product([0,1,0x7fffffff,0xffffffff],[0,0x87650000,0xffffffff]):
  v=VM();v.put(v.V,classname);v.put(v.G+0x98,pool);go(v,0x100501a0,4)
  assert [v.get(v.OUT+4*i)for i in range(11)]==[4,0,0,0xffffffff,0,0xffffffff,(classname+pool)&0xffffffff,0xffffffff,10,0x80,5]
  assert v.get(v.W+0x168)==10 and v.r['eax']==1
 for offset,changed in [(0x168,0),(0x160,2)]:
  v=VM();v.put(0x8004,v.W+offset);go(v,0x100501a0,4)
  expected=[4,0,0,0xffffffff,0,0xffffffff,0x87650456,0xffffffff,10,0x80,5];expected[changed]=10
  assert [v.get(v.W+offset+4*i)for i in range(11)]==expected
 for now,mut in itertools.product(values,[0,2]):
  v=VM();v.put(v.G,vm.bits(now));v.mutation=mut;v.put(v.W+0x78,0x12345678);go(v,0x10050220)
  owner=v.P2 if mut&2 else v.P;effective=20. if mut&2 else now;actual=vm.value(v.get(owner+0x308));expected=vm.f32(effective+1.)
  assert (math.isnan(actual)and math.isnan(expected))or actual==expected
  assert v.events==[('anim',4,1,0)]and v.get(v.W+0x78)==0x12345678 and v.r['eax']==owner
 for h1,h2,mut in itertools.product([0,1,0xffffffff],[0,7,0xffffffff],[0,8,16,24]):
  v=VM();v.put(v.W+0x16c,h1);v.put(v.W+0x170,h2);v.mutation=mut;go(v,0x100506a0)
  first=0x123 if mut&8 else h1;second=(0x789 if mut&16 and first else 0x456 if mut&8 else h2)
  expected=[('model',p)for p in [0x101ade28,0x101b220c,0x101a9af4]]+[('soundprecache',0x101ab53c)]
  if first:expected.append(('custom',first))
  if second:expected.append(('custom',second))
  assert v.events==expected and v.r['eax']==(v.helper_result if second else 0)
  if second:assert v.r['ecx']==(second+0x87650000)&0xffffffff
 for world,script,override,mut in itertools.product([0,0x123,0xffffffff],[0,0x234],[0,0x345,0xffffffff],range(4)):
  v=VM();v.put(v.W+0x170,world);v.put(v.W+0x110,script);v.put(v.W+0x174,override);v.mutation=mut;go(v,0x10050950)
  model=(0x87651777 if mut&1 else (0x87650000+world)&0xffffffff if world else 0x101b220c);edict=0xbbbb if mut&1 else 0xabcdef00
  assert v.events==[('precache_dispatch',(0x101b21fc-0x87650000)&0xffffffff),('setmodel',edict,model),('fallinit',v.W)]
  pool=0x87652000 if mut&2 else 0x87651000 if mut&1 else 0x87650000
  assert v.get(v.W+0x110)==(override or script or (0x101b2234-pool)&0xffffffff)
  assert v.get(v.W+0x10c)==(0x101b220c-pool)&0xffffffff and v.get(v.W+0x168)==10
  assert v.get(v.W+0x158)==666 and v.get(v.W+0x15c)==666
  pev=v.V+0x2000 if mut&2 else v.V+0x1000 if mut&1 else v.V
  assert v.get(pev+0x1a8)==128 and v.get(pev+0x160)==245 and v.r['eax']==v.helper_result
 # Native default-descriptor loop never reaches custom override when subtraction is zero.
 v=VM();v.put(v.G+0x98,0x101b2234);v.put(v.W+0x174,123);go(v,0x10050950,loop=True);assert not any(e[0]=='fallinit'for e in v.events)
 for now,d1,didle,sprint,duration,mut in itertools.product([10.,float('nan')],values,[0.,11.,float('nan')],[0,1],[0.,2.,-3.,float('nan'),float('inf')],[0,2,6,10]):
  v=VM();v.put(v.G,vm.bits(now));v.put(v.W+0x1cc,vm.bits(d1));v.put(v.W+0x1d8,vm.bits(didle));v.put(v.W+0x128,sprint)
  v.put(v.W+0x1d0,vm.bits(10000));v.put(v.W+0x140,999);v.duration=duration;v.mutation=mut;go(v,0x10050a40)
  eligible=not(d1>now or didle>now)and sprint==0
  if not eligible:assert not v.events and v.fp_pushes==0;continue
  sequence=6 if mut&2 else 5
  assert v.events==[('anim',2,1,0),('modelptr',0xabcdef00,sequence),('duration',v.model,sequence)]
  clock=30. if mut&8 else 20. if mut&2 else now;expected=vm.f32(vm.f32(duration)+clock);actual=vm.value(v.get(v.W+0x1d8))
  assert (math.isnan(actual)and math.isnan(expected))or actual==expected
  assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops==1
 return dict(cases=cases,steps=steps,bodies=7,ranges=7,bytes=808,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[hex(x)for x in sorted(set(vm.ins)-covered)],target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
