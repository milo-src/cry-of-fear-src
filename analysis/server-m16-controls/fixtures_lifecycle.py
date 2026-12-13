"""PASS279 static M16 lifecycle instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('m16_lifecycle_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')

ENTRIES=[0x10050c20,0x10050d10,0x10050e40,0x10050ec0,0x10050f80,0x10051250,0x10051c70,0x100527e0]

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
 W,VT,V,G,P,P2,OUT,R,RVT=0x30000,0x32000,0x34000,0x36000,0x38000,0x3c000,0x40000,0x41000,0x42000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.rng=[50,0];self.mutation=0;self.helper_result=0xfedcba98;self.rules=1;self.duration=2.;self.model=0x456789;self.configmask=15;self.lookups={};self.packet=0;self.coords=0;self.zoom=65;self.fvalues=[1.25,-2.5,3.75]
  self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.W+0x160,self.P);self.put(self.V+0x20c,0xabcdef00);self.put(self.V,0x456);self.put(self.V+0x168,vm.bits(0))
  self.put(self.VT+0x30,0x770030);self.put(self.VT+0x198,0x770198);self.put(0x10222f50,0x770050);self.put(0x10223070,0x770070);self.put(0x102230b0,0x770100);self.put(0x10223188,self.G);self.put(self.G,vm.bits(10));self.put(self.G+0x98,0x87650000)
  self.put(0x10222ee4,self.R);self.put(self.R,self.RVT);self.put(self.RVT+0x20,0x770020)
  for off in [0,4,8,0x1c]:self.put(0x10223000+off,0x780000+off)
  self.put(0x10226668,201);self.put(0x102265cc,202)
  self.put(0x101a1370,0);self.put(0x101a1f60,vm.bits(-2));self.put(0x101a1e48,vm.doublebits(.5),8);self.put(0x101a1378,vm.doublebits(.3),8)
  for f in [0x128,0x140,0x148,0x178,0x17c,0x180,0x184,0x188,0x1cc,0x1d0,0x1d4,0x1d8,0x1e4,0x1f4,0x1f8,0x1fc,0x200,0x16c,0x170,0x78,0x168,0x110,0x10c,0x158,0x15c,0x174,0x13c,0x198]:self.put(self.W+f,0)
  for owner in [self.P,self.P2]:
   self.put(owner+4,owner+0x2200);self.put(owner+0x2200+0x21c,5 if owner==self.P else 6);self.put(owner+0x2200+0x20c,owner+0x5000);self.put(owner+0x2200+0x274,vm.bits(90));self.put(owner+0x308,0)
  self.put(0x8004,self.OUT);self.put(0x8008,0x12345678)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  result=self.helper_result
  if target==0x1011c1a0:self.events.append(('deploy',self.r['ecx'],*[arg(i)for i in range(6)]));self.r['esp']+=24
  elif target==0x100f3d90:
   self.events.append(('hint',self.r['ecx'],arg(0),arg(1)));self.r['esp']+=8
   if self.mutation&1:self.put(0x10222ee4,0)
  elif target==0x770020:
   self.events.append(('rules',self.r['ecx']));result=self.rules
   if self.mutation&2:self.put(self.W+0x200,1,1)
  elif target==0x770100:
   self.events.append(('rng',arg(0),arg(1)));result=self.rng.pop(0)
   if self.mutation&1:self.put(self.W+0x178,1,1)
   if self.mutation&2:self.put(self.W+0x200,1,1)
  elif target==0x770198:
   self.events.append(('anim',*[arg(i)for i in range(3)]));self.r['esp']+=12
   if self.mutation&4:self.put(self.W+0x160,self.P2);self.put(self.G,vm.bits(20))
  elif target==0x10119c00:
   ptr=arg(1);self.events.append(('fade',arg(0),tuple(self.get(ptr+4*i)for i in range(3)),*[arg(i)for i in range(2,6)],self.get(self.W+0x78),self.get(self.W+0x148),self.get(self.W+0x140)))
   if self.mutation&2:self.put(self.W+0x200,1,1)
  elif target in [0x10116990,0x10116a30]:
   self.events.append(('model'if target==0x10116990 else'sound',arg(0)))
   if self.mutation&8:self.put(self.W+0x16c,0x123);self.put(self.W+0x170,0x456)
   if arg(0)==0x101b24c4:result=0xabcdef01
  elif target==0x10116940:
   off=arg(0);self.events.append(('custom',off));self.put(self.r['esp'],(off+self.get(self.G+0x98))&0xffffffff)
   if self.mutation&16:self.put(self.W+0x170,0x789)
  elif target==0x770030:
   self.events.append(('precache_dispatch',self.get(self.V)))
   if self.mutation&1:self.put(self.W+0x170,0x777);self.put(self.W+4,self.V+0x1000);self.put(self.V+0x1000+0x20c,0xbbbb);self.put(self.G+0x98,0x87651000)
  elif target==0x770050:
   self.events.append(('setmodel',arg(0),arg(1)))
   if self.mutation&2:self.put(self.W+4,self.V+0x2000);self.put(self.G+0x98,0x87652000)
   self.put(self.get(self.W+4)+0x168,vm.bits(self.frags))
  elif target==0x1011d150:self.events.append(('fallinit',self.r['ecx']))
  elif target==0x770070:
   self.events.append(('modelptr',arg(0),arg(1)));result=self.model
   if self.mutation&8:self.put(self.P2+0x2200+0x21c,999)
  elif target==0x1000f390:
   self.events.append(('duration',arg(0),arg(1)));self.st0=vm.f32(self.duration);self.fpu_depth=1;self.fp_pushes+=1
   if self.mutation&16:self.put(self.G,vm.bits(30))
  elif target==0x100dff70:
   key=arg(0);index=[0x101aec48,0x101aec5c,0x101aec6c,0x101aec7c].index(key);count=self.lookups.get(index,0);self.lookups[index]=count+1
   self.events.append(('lookup',index,count,self.r['ecx'],arg(1)));self.r['esp']+=8;result=0x50000+index*0x100+count*0x10
   self.text(result,('a'if count==0 else'b')if self.configmask&(1<<index)else'')
   if self.mutation&1:self.put(self.W+0x160,self.P2);self.put(self.W+0x110,0x100+index);self.put(self.G+0x98,0x90000000)
  elif target==0x1016f5ec:
   ptr=arg(0);index=(ptr-0x50000)//0x100;self.events.append(('atof',index,ptr));self.st0=self.fvalues[index];self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x1016b55e:self.events.append(('atoi',arg(0)));result=self.zoom&0xffffffff
  elif target==0x780000:
   self.packet+=1;self.coords=0;self.events.append(('begin',*[arg(i)for i in range(4)]))
   if self.mutation&2:self.put(self.W+0x17c,vm.bits(11));self.put(self.W+0x180,vm.bits(12));self.put(self.W+0x184,vm.bits(13));self.put(self.W+0x188,99)
  elif target==0x78001c:
   self.coords+=1;self.events.append(('coord',arg(0)))
   if self.mutation&2 and self.packet==1:
    if self.coords==1:self.put(self.W+0x180,vm.bits(22))
    if self.coords==2:self.put(self.W+0x184,vm.bits(33))
    if self.coords==3:self.put(self.W+0x188,123)
  elif target==0x780008:self.events.append(('byte',arg(0)))
  elif target==0x780004:
   self.events.append(('end',))
   if self.mutation&2:self.put(self.W+0x160,self.P2);self.put(0x102265cc,203)
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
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
   v.run(start,{0x100528b0});v.run(0x100528b0,{0x100528c6});assert v.z and v.get(v.W+0x110)==0
   assert vm.ins[v.pc]=='je 0x100528b0';v.trace.append(v.pc);v.steps+=1;covered.update(v.trace);steps+=v.steps;cases+=1;return v
  v.run(start,ends);assert before=={r:v.r[r]for r in before}
  if v.pc==0x1011d150:assert v.trace[-1]==0x10052902;v.call(v.pc)
  else:
   r=vm.ins[v.pc].split();assert (int(r[1],0)if len(r)>1 else 0)==cleanup;covered.add(v.pc);v.steps+=1
  v.return_ip=v.get(v.r['esp']);assert v.return_ip==0xdeadbeef;v.r['esp']+=4+cleanup
  assert v.r['esp']==0x8004+cleanup and v.get(0x8008)==canary
  covered.update(v.trace);steps+=v.steps;cases+=1;return v
 for clip,state,mode,rules,mut,result in itertools.product([0,5,0xfffffd66],[0,666,0xffffffff],[0,1],[None,0,1,0x100],[0,1,2],[0,0xfedcba98]):
  v=VM();v.put(v.W+0x1e4,clip);v.put(v.W+0x140,state);v.put(v.W+0x200,mode,1);v.rules=rules;v.mutation=mut;v.helper_result=result
  if rules is None:v.put(0x10222ee4,0)
  go(v,0x10050c20);actualrules=None if mut&1 else rules;actualmode=1 if mut&2 and actualrules is not None else mode
  expected=[('hint',v.P,(0x101b2570-0x87650000)&0xffffffff,0)]
  if actualrules is not None:expected.append(('rules',v.R))
  expected.append(('deploy',v.W,0x101b24a4,0x101b252c if actualrules else 0x101a9af4,7 if actualmode else 0,0x101af530,0,0))
  assert v.events==expected and v.r['eax']==result and v.get(v.W+0x140)==int(state==666)and v.get(v.W+0x1f8)==0 and v.get(v.W+0x128)==0 and v.get(v.W+0x1e4)==(0 if clip==0xfffffd66 else clip)
 values=[-float('inf'),0.,10.,11.,float('inf'),float('nan')]
 for deadline,gate,iron,mode,r0,r1,mut in itertools.product(values,range(5),[0,1],[0,1],[49,50],[0,1,2,3,0xffffffff],[0,1,2]):
  v=VM();v.put(v.W+[0x1cc,0x1d0,0x1d8,0x128,0x140][gate],vm.bits(deadline)if gate<3 else int(deadline!=0));v.put(v.W+0x178,iron,1);v.put(v.W+0x200,mode,1);v.rng=[r0,r1];v.mutation=mut;go(v,0x10050d10)
  eligible=(not deadline>10 if gate<3 else deadline==0);expected=[]
  if eligible:expected=[('rng',0,599)]
  if eligible and r0==50 and not(iron or mut&1):
   expected.append(('rng',0,2))
   if r1 in [0,1,2]:expected.append(('anim',(29 if mode or mut&2 else 26)+r1,1,0))
  assert v.events==expected
 for classname,pool in itertools.product([0,1,0xffffffff],[0,0x87650000,0xffffffff]):
  v=VM();v.put(v.V,classname);v.put(v.G+0x98,pool);go(v,0x10050e40,4)
  assert [v.get(v.OUT+4*i)for i in range(11)]==[4,0,0x101b256c,200,0,0xffffffff,(classname+pool)&0xffffffff,20,9,0,5]and v.r['eax']==1 and v.get(v.W+0x168)==9
 for state,mode,now,mut in itertools.product([0,1,666],[0,1],values,[0,2,4,6]):
  v=VM();v.put(v.W+0x140,state);v.put(v.W+0x200,mode,1);v.put(v.W+0x78,123);v.put(v.W+0x148,456);v.put(v.G,vm.bits(now));v.mutation=mut;go(v,0x10050ec0)
  expected=[]
  if state:expected=[('fade',v.P,(0x43000000,)*3,0x3f000000,0,255,0,0,0,0)]
  expected.append(('anim',12 if mode or(state and mut&2)else 5,1,0));assert v.events==expected
  owner=v.P2 if mut&4 else v.P;clock=20. if mut&4 else now;actual=vm.value(v.get(owner+0x308));wanted=vm.f32(clock+.5);assert(math.isnan(actual)and math.isnan(wanted))or actual==wanted
  assert v.get(v.W+0x78)==(0 if state else 123)and v.get(v.W+0x148)==(0 if state else 456)
 for h1,h2,rules,mut in itertools.product([0,1,0xffffffff],[0,7],[None,0,1],[0,8,16]):
  v=VM();v.put(v.W+0x16c,h1);v.put(v.W+0x170,h2);v.rules=rules;v.mutation=mut
  if rules is None:v.put(0x10222ee4,0)
  go(v,0x10051c70);first=0x123 if mut&8 else h1;second=0x789 if mut&16 and first else 0x456 if mut&8 else h2
  expected=[('model',p)for p in [0x101b24a4,0x101b245c,0x101a9af4]]
  if first:expected.append(('custom',first))
  if second:expected.append(('custom',second))
  expected +=[('model',0x101b24c4),('model',0x101aec10)]+[('sound',p)for p in [0x101ab53c,0x101b24d8,0x101b24f4,0x101b2510]]
  if rules is not None:expected.append(('rules',v.R))
  if rules:expected.append(('model',0x101b252c))
  expected.append(('sound',0x101b2550));assert v.events==expected and v.get(v.W+0x1fc)==0xabcdef01
 for frags,world,script,override,mut in itertools.product([-2.,-1.,0.,.5,3.9,float('nan'),float('inf'),2147483648.],[0,0xffffffff],[0,4],[0,5],range(4)):
  v=VM();v.frags=frags;v.put(v.W+0x170,world);v.put(v.W+0x110,script);v.put(v.W+0x174,override);v.put(v.W+0x1e4,777);v.put(v.W+0x200,0xaabbcc00);v.put(v.W+0x13c,0x11223300);v.mutation=mut;go(v,0x100527e0)
  model=0x87651777 if mut&1 else (0x87650000+world)&0xffffffff if world else 0x101b245c;edict=0xbbbb if mut&1 else 0xabcdef00
  assert v.events==[('precache_dispatch',(0x101a96d4-0x87650000)&0xffffffff),('setmodel',edict,model),('fallinit',v.W)]
  pool=0x87652000 if mut&2 else 0x87651000 if mut&1 else 0x87650000;assert v.get(v.W+0x110)==(override or script or (0x101b247c-pool)&0xffffffff)
  f=vm.f32(frags);ammo=(0x80000000 if not math.isfinite(f)or f>=2147483648 else int(f))if f>0 else 20
  assert v.get(v.W+0x1f4)==ammo and v.get(v.W+0x1e4)==(0xfffffd66 if f==-2 else 777)
  assert v.get(v.W+0x200)==0xaabbcc01 and v.get(v.W+0x13c)==0x11223301 and v.get(v.W+0x198)==vm.bits(.75)
  pev=v.V+0x2000 if mut&2 else v.V+0x1000 if mut&1 else v.V;assert v.get(pev+0x160)==99
 v=VM();v.frags=0.;v.put(v.G+0x98,0x101b247c);v.put(v.W+0x174,123);go(v,0x100527e0,loop=True)
 for entry,mask,mut,zoom in itertools.product([0x10050f80,0x10051250],range(16),[0,1,2,4,8,16,31],[65,-1,0x7fffffff]):
  v=VM();v.configmask=mask;v.mutation=mut;v.zoom=zoom;v.put(v.W+0x17c,vm.bits(-10));v.put(v.W+0x180,vm.bits(-20));v.put(v.W+0x184,vm.bits(-30));v.put(v.W+0x188,55);go(v,entry)
  enter=entry==0x10051250
  assert v.lookups=={i:2 if mask&(1<<i)else 1 for i in range(4)}
  look=[e for e in v.events if e[0]=='lookup'];assert look[0]==('lookup',0,0,v.P,0x87650000)
  for i in range(4):
   conversions=[e for e in v.events if e[0]=='atof'and e[1]==i]if i<3 else [e for e in v.events if e[0]=='atoi']
   assert len(conversions)==int(bool(mask&(1<<i)))
   if i<3 and conversions:assert conversions[0][2]==0x50000+i*0x100+0x10
  packet=[e for e in v.events if e[0]in ['begin','coord','byte','end']];firstowner=v.P2 if mut&1 else v.P
  z=zoom&0xffffffff if mask&8 else 55;coords=[vm.bits(v.fvalues[i])if mask&(1<<i)else vm.bits(-10.*(i+1))for i in range(3)]
  if mut&2:coords=[vm.bits(11),vm.bits(22),vm.bits(33)];z=123
  expected=[('begin',1,201,0,firstowner+0x5000)]+[('coord',c if enter else 0)for c in coords]+[('byte',z if enter else 0),('byte',int(enter)),('end',),('begin',1,203 if mut&2 else 202,0,(v.P2 if mut&3 else v.P)+0x5000),('coord',0x43af0000),('byte',0),('byte',0),('end',)]
  assert packet==expected
  # Second Begin mutation resets current zoom99; value for vuser2.x is read after that message.
  finalzoom=99 if mut&2 else z;owner=v.P2 if mut&3 else v.P
  assert v.get(owner+0x2200+0x274)==(vm.bits(float(vm.signed(finalzoom)))if enter else vm.bits(90))
  assert v.get(v.W+0x178,1)==int(enter)
  clock=20. if mut&4 else 10.;deadline=vm.bits(clock+.3)
  assert all(v.get(v.W+o)==deadline for o in [0x1cc,0x1d0,0x1d4])
  assert v.get(v.W+0x1d8)==vm.bits((30. if mut&16 else clock)+2.)and v.fp_pushes==v.fp_pops and v.fpu_depth==0
  seq=6 if mut&7 else 5;assert ('duration',v.model,seq)in v.events
 assert covered==set(vm.ins)
 return dict(cases=cases,steps=steps,bodies=8,bytes=2769,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[hex(x)for x in sorted(set(vm.ins)-covered)],target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
