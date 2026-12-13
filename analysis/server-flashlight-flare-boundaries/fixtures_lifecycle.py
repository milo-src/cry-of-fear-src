"""PASS277 static flashlight lifecycle instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('flashlight_lifecycle_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')

ENTRIES=[0x1003f670,0x1003f6c0,0x1003f780,0x1003f800,0x1003fc70,0x1003fce0]

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 p=Path(__file__).with_name('p277_lifecycle.json')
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
  super().__init__();self.r['ecx']=self.W;self.rng=[50,0];self.mutation=0;self.helper_result=0xfedcba98
  self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.W+0x160,self.P);self.put(self.V+0x20c,0xabcdef00);self.put(self.V,0x456)
  self.put(self.VT+8,0x770008);self.put(self.VT+0x198,0x770198);self.put(0x102230b0,0x770100);self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G+0x98,0x87650000)
  self.put(0x101a1390,vm.bits(1));self.put(0x101a1e48,vm.doublebits(.5),8)
  for f in [0x128,0x140,0x1cc,0x1d0,0x1d8,0x16c,0x170,0x78,0x168]:self.put(self.W+f,0)
  for owner in [self.P,self.P2]:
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
  elif target==0x10116990:
   self.events.append(('model',arg(0)))
   if self.mutation&8:self.put(self.W+0x16c,0x123);self.put(self.W+0x170,0x456)
  elif target==0x10116940:
   offset=arg(0);self.events.append(('custom',offset));self.put(self.r['esp'],(offset+self.get(self.G+0x98))&0xffffffff)
   if self.mutation&16:self.put(self.W+0x170,0x789)
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r.update(eax=self.helper_result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['sete','cvtpd2ps','addsd']:
    self.trace.append(pc);self.steps+=1
    if op=='sete':self.wr(tail,int(self.z))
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
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t.startswith('ret')}
 def go(v,start,cleanup=0):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};canary=v.get(0x8008)
  v.run(start,ends);assert before=={r:v.r[r]for r in before}
  r=vm.ins[v.pc].split();assert (int(r[1],0)if len(r)>1 else 0)==cleanup
  v.return_ip=v.get(v.r['esp']);assert v.return_ip==0xdeadbeef;v.r['esp']+=4+cleanup;assert v.r['esp']==0x8004+cleanup and v.get(0x8008)==canary
  covered.update(v.trace+[v.pc]);steps+=v.steps+1;cases+=1;return v
 for mutation,result in itertools.product([0,1],[0,1,0x100,0x80000000,0xffffffff]):
  v=VM();v.mutation=mutation;v.helper_result=result;v.put(v.W+0x128,123);v.put(v.W+0x140,456);go(v,0x1003f670)
  assert v.events==[('schedule',0x3ecccccd,0x10040190,0,0),('deploy',v.W,0x101addd8,0x101af504,1,0x101af530,0,0)]and v.r['eax']==result
  assert v.get(v.W+0x78)==(0xaaaa if mutation else 0x10040190)
 # Timer comparisons with explicit independent ordered-greater rejection.
 values=[-float('inf'),0.,10.,11.,float('inf'),float('nan')]
 for now,deadlines,state,rng0,rng1,mut in itertools.product([10.,float('nan')],[(x,0.,0.)for x in values]+[(0.,x,0.)for x in values]+[(0.,0.,x)for x in values],[(0,0),(1,0),(0,0x100)],[49,50],[0,1,2,3,0xffffffff],[0,1]):
  v=VM();v.put(v.G,vm.bits(now));v.rng=[rng0,rng1];v.mutation=mut
  for f,x in zip([0x1cc,0x1d0,0x1d8],deadlines):v.put(v.W+f,vm.bits(x))
  for f,x in zip([0x128,0x140],state):v.put(v.W+f,x)
  go(v,0x1003f6c0);eligible=not any(x>now for x in deadlines)and not any(state)
  expected=[]
  if eligible:expected=[('rng',0,599)]
  if eligible and rng0==50:expected.append(('rng',0,2))
  if eligible and rng0==50 and rng1 in [0,1,2]:expected.append(('anim',7+rng1,1,0))
  assert v.events==expected
 for classname,pool in itertools.product([0,1,0x7fffffff,0xffffffff],[0,0x87650000,0xffffffff]):
  v=VM();v.put(v.V,classname);v.put(v.G+0x98,pool);go(v,0x1003f780,4)
  assert [v.get(v.OUT+4*i)for i in range(11)]==[4,0,0x101a8cb0,200,0,0xffffffff,(classname+pool)&0xffffffff,100,1,0,1]
  assert v.get(v.W+0x168)==1 and v.r['eax']==1
 # Aliased output demonstrates order: W.id write can overwrite an earlier ItemInfo word.
 for offset,changed in [(0x168,0),(0x160,2)]:
  v=VM();v.put(0x8004,v.W+offset);go(v,0x1003f780,4)
  expected=[4,0,0x101a8cb0,200,0,0xffffffff,0x87650456,100,1,0,1];expected[changed]=1
  assert [v.get(v.W+offset+4*i)for i in range(11)]==expected
 for now,mut in itertools.product(values,[0,1,2,3]):
  v=VM();v.put(v.G,vm.bits(now));v.mutation=mut;go(v,0x1003f800)
  owner=v.P2 if mut&2 else v.P;effective=20. if mut&2 else now;actual=vm.value(v.get(owner+0x308));expected=vm.f32(effective+1.)
  assert (math.isnan(actual)and math.isnan(expected))or actual==expected
  assert v.events==[('anim',2,1,0),('schedule',0x3e800000,0x10040110,0,0)]
 for h1,h2,mut in itertools.product([0,1,0xffffffff],[0,7,0xffffffff],[0,8,16,24]):
  v=VM();v.put(v.W+0x16c,h1);v.put(v.W+0x170,h2);v.mutation=mut;go(v,0x1003fc70)
  first=0x123 if mut&8 else h1;second=(0x789 if mut&16 and first else 0x456 if mut&8 else h2)
  expected=[('model',p)for p in [0x101addd8,0x101af4a8,0x101af504]]
  if first:expected.append(('custom',first))
  if second:expected.append(('custom',second))
  assert v.events==expected and v.r['eax']==(v.helper_result if second else 0)
  if second:assert v.r['ecx']==(second+0x87650000)&0xffffffff
 for now,d1,d2,state,toggle,flags,mut in itertools.product([10.,float('nan')],values,[0.,11.,float('nan')],[(0,0),(1,0),(0,0x100)],[0,1,0x100],[0,8,0xffffffff],[0,2,4,6]):
  v=VM();v.put(v.G,vm.bits(now));v.put(v.W+0x1cc,vm.bits(d1));v.put(v.W+0x1d0,vm.bits(d2));v.mutation=mut
  for f,x in zip([0x128,0x140],state):v.put(v.W+f,x)
  for owner in [v.P,v.P2]:v.put(owner+0x1ea8,toggle);v.put(owner+0x5d0,flags)
  go(v,0x1003fce0);eligible=not(d1>now or d2>now)and not any(state)
  if not eligible:assert not v.events;continue
  assert v.events==[('sound',0xabcdef00,1,0x101a8cbc,0x3f800000,0x3f4ccccd,0,100),('anim',3,1,0)]
  toggled=v.P2 if mut&4 else v.P;final=v.P2 if mut&6 else v.P
  newstate=int(toggle==0);assert v.get(toggled+0x1ea8)==newstate
  effective=newstate if final==toggled else toggle
  assert v.get(final+0x5d0)==((flags|8)if effective else flags&0xfffffff7)
  clock=20. if mut&2 else 30. if mut&4 else now;actual=vm.value(v.get(v.W+0x1cc));expected=vm.f32(clock+.5)
  assert (math.isnan(actual)and math.isnan(expected))or actual==expected
  assert v.get(v.W+0x1d0)==vm.bits(d2)
 result=dict(cases=cases,steps=steps,bodies=6,ranges=7,bytes=777,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[hex(x)for x in sorted(set(vm.ins)-covered)],target_executed=False)
 return result
if __name__=='__main__':print(json.dumps(run(),indent=2))
