"""PASS286 static rifle reload instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('rifle_reload_vm',VM_PATH)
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
 W,V,VT,G,G2,P,P2,P3,P4=0x30000,0x31000,0x32000,0x33000,0x34000,0x40000,0x44000,0x48000,0x4c000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.result=0xabc123ef;self.duration=2.25;self.model=0x65000;self.message_index=0
  for off in [0x78,0x128,0x138,0x140,0x1cc,0x1d0,0x1d4,0x1d8,0x1dc,0x1e4,0x200,0x204]:self.put(self.W+off,0)
  self.put(self.W+0x104,0xa500bbaa);self.put(self.W+0x208,0xccbbaa01);self.put(self.W+0x78,0x11223344);self.put(self.W+0x138,0x99887766);self.put(self.W+0x200,99);self.put(self.W+0x204,vm.bits(99))
  self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.W+0x160,self.P);self.put(self.V+0x20c,0x39100)
  self.put(self.VT+8,0x770008);self.put(self.VT+0x198,0x770198);self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(50))
  for cell,target in [(0x10223000,0x770100),(0x10223004,0x770104),(0x10223008,0x770108),(0x1022301c,0x77011c),(0x10223070,0x770170)]:self.put(cell,target)
  self.put(0x102266c4,81);self.put(0x102265cc,82)
  for p in [self.P,self.P2,self.P3,self.P4]:
   self.put(p+4,p+0x1000);self.put(p+0x3bc,0);self.put(p+0x2540,8);self.put(p+0x4f4,vm.bits(123));self.put(p+0x1000+0x20c,p+0x1800);self.put(p+0x1000+0x21c,17);self.put(p+0x1000+0x274,vm.bits(30))
  self.put(0x101a1390,vm.bits(1));self.put(0x101a1e30,vm.doublebits(.4),8);self.put(0x101a1e88,vm.doublebits(1.5),8);self.put(0x8004,0x12345678)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=self.result
  if target==0x770198:
   name='anim';self.events.append((name,cx,arg(0),arg(1),arg(2),self.get(self.W+0x106,1),self.get(self.W+0x104,1),self.get(self.W+0x128),self.get(self.W+0x138)));self.r['esp']+=12
  elif target==0x10066f60:name='postzoom';self.events.append((name,cx,self.get(self.W+0x106,1)))
  elif target==0x770100:
   name='begin';self.message_index+=1;self.events.append((name,*[arg(i)for i in range(4)],self.message_index))
  elif target==0x770108:name='byte';self.events.append((name,arg(0)))
  elif target==0x77011c:name='coord';self.events.append((name,arg(0)))
  elif target==0x770104:name='end';self.events.append((name,self.message_index))
  elif target==0x100fc9f0:name='sound';self.events.append((name,*[arg(i)for i in range(7)]))
  elif target==0x770170:name='model';self.events.append((name,arg(0),arg(1),self.get(self.W+0x208,1)));result=self.model
  elif target==0x1000f390:
   name='duration';self.events.append((name,arg(0),arg(1)));self.st0=vm.f32(self.duration);self.fpu_depth+=1;self.fp_pushes+=1
  elif target==0x100ea240:name='named';self.events.append((name,cx,arg(0),arg(1)));self.r['esp']+=8
  elif target==0x770008:
   name='schedule';self.events.append((name,cx,arg(0),self.get(self.W+0x78)));self.r['esp']+=4
  else:raise AssertionError(('unmodeled',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['cvtpd2ps','addsd','shufps','movups','fadd','fstp']:
    self.trace.append(pc);self.steps+=1
    if op=='shufps':
     assert tail=='xmm0,xmm0,0x0';low=self.r['xmm0']&0xffffffff;self.r['xmm0']=sum(low<<(32*i)for i in range(4))
    elif op=='movups':self.put(self.address(ps[0]),self.r[ps[1]],16)
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='fadd':assert self.fpu_depth==1;self.st0+=vm.value(self.rd(tail))
    else:
     assert self.fpu_depth==1;self.wr(tail,vm.bits(self.st0));self.st0=None;self.fpu_depth-=1;self.fp_pops+=1
   else:
    candidates={nxt}
    if op.startswith('j') and tail.startswith('0x'):candidates.add(int(tail,16))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t=='ret'};groups={}
 def go(v,group):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x100678b0,ends)
  assert before=={r:v.r[r]for r in before};retpc=v.pc;assert vm.ins[retpc]=='ret';v.pc=v.get(v.r['esp']);v.r['esp']+=4
  assert v.pc==0xdeadbeef and v.r['esp']==0x8004 and v.get(0x8004)==0x12345678 and v.fpu_depth==0 and v.fp_pushes==v.fp_pops
  cases+=1;steps+=v.steps+1;covered.update(v.trace);covered.add(retpc);groups[group]=groups.get(group,0)+1
 def fcheck(actual,expect):assert actual==vm.bits(expect)or(math.isnan(vm.value(actual))and math.isnan(expect)),(hex(actual),expect)
 # Entry guards do not use secondary/tertiary/idle deadlines, health or reload bytes.
 for reserve,deadline,state,raised in itertools.product([0,1,0xffffffff,0x80000000,0x7fffffff],[0.,10.,11.,float('nan')],['none','128','140'],[0,1]):
  v=VM();v.put(v.P+0x2540,reserve);v.put(v.W+0x1cc,vm.bits(deadline));v.put(v.W+0x106,raised,1)
  if state!='none':v.put(v.W+int(state,16),1)
  for off in [0x1d0,0x1d4,0x1d8]:v.put(v.W+off,vm.bits(1e10))
  before=dict(v.mem);go(v,'entry gates');accepted=vm.signed(reserve)>0 and not deadline>10 and state=='none'
  if not accepted:
   assert not v.events
   for addr,b in before.items():
    if addr>=0x30000:assert v.mem[addr]==b
  else:assert bool(v.events) and v.get(v.P+0x2540)==reserve
 # With positive reserve the signed/wrap capacity condition rejects exactly clip==5.
 for clip,reserve,wait,stop,index in itertools.product([0,1,4,5,6,0xffffffff,0x80000000,0x7fffffff],[1,8,0x7fffffff],[0,255],[0,255],[0,0xffffffff,0x40000000]):
  v=VM();v.put(v.W+0x1e4,clip);v.put(v.W+0x1dc,index);loc=(v.P+0x2540+4*index)&0xffffffff;v.put(loc,reserve);v.put(v.W+0x208,wait,1);v.put(v.W+0x105,stop,1);go(v,'capacity and widths')
  assert v.get(v.W+0x1e4)==clip and v.get(loc)==reserve
  if clip==5:assert not v.events and v.get(v.W+0x208,1)==wait and v.get(v.W+0x78)==0x11223344
  else:
   assert [e[0]for e in v.events]==['anim','named','schedule'];assert v.events[0][1:]==(v.W,4,1,0,0,1,2,0)
   assert v.events[1]==('named',v.P,0x101b7840,0) and v.events[2]==('schedule',v.W,0x3f28f5c3,0x11223344)
   assert v.get(v.W+0x78)==0x10065fe0 and v.get(v.W+0x208)==0xccbbaa00 and v.get(v.W+0x104)==(0xa5000001|(stop<<8))
   assert v.get(v.W+0x200)==(2 if clip else 99);fcheck(v.get(v.W+0x204),10+.4 if clip else 99)
   for off in [0x1cc,0x1d0,0x1d4,0x1d8]:assert v.get(v.W+off)==vm.bits(11)
   assert v.get(v.P+0x4f4)==vm.bits(11.5) and v.r['eax']==v.result
 # Scoped path does not check capacity; own waiting byte precedes model duration query.
 for clip,breath,raised,duration,now in itertools.product([0,5,6,0xffffffff],[0,1],[1,255],[0.,2.25,-3.,float('inf'),float('nan')],[10.,16777216.,float('nan')]):
  v=VM();v.duration=duration;v.put(v.G,vm.bits(now));v.put(v.W+0x1cc,vm.bits(now));v.put(v.W+0x106,raised,1);v.put(v.W+0x1e4,clip);v.put(v.P+0x3bc,0xaabbcc00|breath)
  go(v,'scoped duration');names=[e[0]for e in v.events];expected=['anim','postzoom']+(['begin','byte','end','sound']if breath else[])+['begin','coord','byte','byte','end','model','duration'];assert names==expected
  assert v.events[0][1:]==(v.W,8,1,0,0,0xaa,0,0x99887766) and v.events[1]==('postzoom',v.W,0)
  begins=[e for e in v.events if e[0]=='begin'];assert begins[-1][1:5]==(1,82,0,v.P+0x1800)
  if breath:
   assert begins[0][1:5]==(8,81,0,v.P+0x1800);assert next(e for e in v.events if e[0]=='sound')==('sound',v.P+0x1800,2,0x101b7714,vm.bits(1),vm.bits(.8),0,100)
  assert v.get(v.P+0x3bc)==0xaabbcc00 and ('coord',0x44268000)in v.events
  assert v.events[-2]==('model',0x39100,17,1) and v.events[-1]==('duration',v.model,17)
  assert v.get(v.W+0x208)==0xccbbaa01 and v.get(v.P+0x1000+0x274)==vm.bits(90) and v.get(v.W+0x78)==0x11223344
  assert v.get(v.W+0x1e4)==clip and v.get(v.W+0x128)==0 and v.get(v.W+0x104)==0xa500bbaa and v.get(v.W+0x200)==99
  for off in [0x1cc,0x1d0,0x1d4,0x1d8]:fcheck(v.get(v.W+off),vm.f32(vm.f32(duration)+vm.f32(now)))
  assert v.r['eax']==v.G
 # Callback changes do not rerun guards; later owner/time/table reads remain fresh.
 v=VM();v.put(v.W+0x1e4,1)
 v.hooks['anim']=lambda q:(q.put(0x10223188,q.G2),q.put(q.W+0x160,q.P2),q.put(q.W+0x1e4,5),q.put(q.P2+0x2540,0))
 v.hooks['named']=lambda q:(q.put(q.G2,vm.bits(60)),q.put(q.W+0x160,q.P3))
 v.hooks['schedule']=lambda q:q.put(q.W+0x78,0x9999)
 go(v,'callback mutation');assert v.get(v.W+0x204)==vm.bits(10+.4) and v.get(v.W+0x1cc)==vm.bits(51) and v.get(v.P3+0x4f4)==vm.bits(61.5) and v.get(v.W+0x78)==0x10065fe0 and v.events[1][1]==v.P2
 v=VM();v.put(v.W+0x106,1,1);v.put(v.P2+0x3bc,1)
 # Real PostZoom is separately audited; its boundary mock observes raised restored by animation.
 v.hooks['anim']=lambda q:q.put(q.W+0x106,1,1)
 v.hooks['postzoom']=lambda q:q.put(q.W+0x160,q.P2)
 def endhook(q):
  if q.message_index==1:q.put(q.W+0x160,q.P3)
  else:q.put(q.W+0x160,q.P4)
 v.hooks['end']=endhook
 v.hooks['sound']=lambda q:q.put(q.W+0x160,q.P2)
 v.hooks['model']=lambda q:(q.put(q.P4+0x1000+0x21c,99),q.put(q.W+0x208,0,1))
 v.hooks['duration']=lambda q:q.put(0x10223188,q.G2)
 go(v,'callback mutation');assert v.events[1]==('postzoom',v.W,1)
 begins=[e for e in v.events if e[0]=='begin'];assert begins[0][4]==v.P2+0x1800 and begins[1][4]==v.P2+0x1800
 assert next(e for e in v.events if e[0]=='sound')[1]==v.P3+0x1800 and v.get(v.P2+0x3bc,1)==0
 assert v.get(v.P4+0x1000+0x274)==vm.bits(90) and v.events[-1]==('duration',v.model,17) and v.get(v.W+0x208,1)==0 and v.get(v.W+0x1cc)==vm.bits(52.25)
 # Arithmetic contrast: shell and body use double increments; deadlines use ADDSS1.
 for now in [16777216.,-1.,float('inf'),float('nan')]:
  v=VM();v.put(v.G,vm.bits(now));v.put(v.W+0x1cc,vm.bits(now));v.put(v.W+0x1e4,1);go(v,'floating times')
  fcheck(v.get(v.W+0x204),vm.f32(now)+.4);fcheck(v.get(v.P+0x4f4),vm.f32(now)+1.5)
  for off in [0x1cc,0x1d0,0x1d4,0x1d8]:fcheck(v.get(v.W+off),vm.f32(now)+1.)
 return dict(cases=cases,steps=steps,primary_bodies=1,primary_bytes=721,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[hex(x)for x in sorted(set(vm.ins)-covered)],groups=groups,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))

