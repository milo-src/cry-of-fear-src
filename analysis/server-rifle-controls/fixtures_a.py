"""PASS285 A: bounded actual native instruction fixtures; no target execution."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('p285_a_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
def prepare():
 e=json.loads((P/'audit-a.json').read_text('utf8'));b=Path(e['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==e['binary_sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0';o=nt+24;assert struct.unpack_from('<H',b,o)[0]==0x10b
 n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,o+28)[0];secs=[struct.unpack_from('<8sIIII',b,o+sz+i*40)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in secs:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 vm.ins.clear();vm.nextpc.clear()
 for r in e['ranges']:
  a=int(r['entry'],16);end=int(r['end_exclusive'],16);data=raw(a,end-a);assert data.hex()==r['native_hex'] and hashlib.sha256(data).hexdigest()==r['native_sha256']
  assert hashlib.sha256((ROOT/r['source']).read_bytes()).hexdigest()==r['source_sha256']
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',e['binary']],text=True);actual=[];pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):actual.append({'address':hex(int(fs[0][:-1],16)),'instruction':' '.join(fs[2].split())})
  assert pos==end and actual==r['instructions'];order=[]
  for x in actual:at=int(x['address'],16);vm.ins[at]=x['instruction'];order.append(at)
  vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 for x in e['raw']:
  data=bytes.fromhex(x['bytes_hex']);assert raw(int(x['address'],16),len(data))==data and hashlib.sha256(data).hexdigest()==x['sha256']
 return e

class VM(vm.VM):
 W,V,V2,P,P2,PV,PV2,G,G2,S,VT,R,RVT=0x20000,0x21000,0x22000,0x30000,0x31000,0x32000,0x33000,0x40000,0x41000,0x50000,0x60000,0x70000,0x71000
 def __init__(self):
  super().__init__();self.hooks={};self.modelresult=0x12345678;self.rulesresult=1;self.deployresult=0x87654321;self.soundresult=0x19283746;self.animresult=0xabcdef01;self.fallresult=0x89abcdef;self.rng=[]
  for a,n in[(self.W,0x220),(self.V,0x300),(self.V2,0x300),(self.P,0x600),(self.P2,0x600),(self.PV,0x300),(self.PV2,0x300)]:
   for i in range(n):self.put(a+i,0,1)
  for a,v in[(self.W,self.VT),(self.W+4,self.V),(self.W+0x160,self.P),(self.W+0x110,0x123),(self.V,0x123),(self.V+0x20c,0x91000),(self.V2+0x20c,0x92000),(self.P+4,self.PV),(self.P2+4,self.PV2),(self.PV+0x20c,0x93000),(self.PV2+0x20c,0x94000),(self.G,vm.bits(10)),(self.G2,vm.bits(20)),(self.G+0x98,self.S),(self.G2+0x98,0xfffffff0),(0x10223188,self.G),(0x10222ee4,self.R),(self.W+0x168,11),(self.R,self.RVT),(self.RVT+0x20,0x770020),(self.VT+0x198,0x770198),(self.VT+0x30,0x770030),(0x10222f50,0x772f50),(0x102230b0,0x7730b0),(0x10223000,0x773000),(0x1022301c,0x77301c),(0x10223008,0x773008),(0x10223004,0x773004),(0x102265cc,182),(0x102266c4,183),(0x101a1370,0),(0x101a1f60,0xc0000000),(0x101a1ee0,vm.bits(10))]:self.put(a,v)
  self.put(0x101a1e48,vm.doublebits(.5),8)
  for off in[0x1cc,0x1d0,0x1d4,0x1d8]:self.put(self.W+off,vm.bits(9))
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)|set(vm.nextpc.values())|{0x1011d150}
  while pc not in stops:
   assert self.steps<6000;t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['addsd','cvtpd2ps','sete']:
    self.steps+=1;self.trace.append(pc)
    if op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    else:self.wr(tail,int(self.z))
    pc=nxt
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0x4abcde01;pop=0
  if target==0x100f3d90:
   name='hint';self.events.append((name,self.r['ecx'],arg(0),arg(1)));assert self.r['ecx']==self.get(self.W+0x160)and arg(1)==0;assert arg(0)==(0x101b7804-self.get(self.get(0x10223188)+0x98))&0xffffffff;pop=8
  elif target==0x770020:
   name='rules';assert self.r['ecx']==self.R;self.events.append((name,));result=self.rulesresult
  elif target==0x1011c1a0:
   name='deploy';assert self.r['ecx']==self.W;self.events.append((name,*[arg(i)for i in range(6)]));pop=24;result=self.deployresult
  elif target==0x770198:
   name='anim';assert self.r['ecx']==self.W and(arg(1),arg(2))==(1,0);self.events.append((name,arg(0),arg(1),arg(2)));pop=12;result=self.animresult
  elif target==0x7730b0:
   name='rng';self.events.append((name,arg(0),arg(1)));assert self.rng;result=self.rng.pop(0)&0xffffffff
  elif target==0x10119c00:
   name='fade';col=arg(1);self.events.append((name,arg(0),*[self.get(col+4*i)for i in range(3)],*[arg(i)for i in range(2,6)]));assert[self.get(col+4*i)for i in range(3)]==[vm.bits(128)]*3;assert[arg(i)for i in range(2,6)]==[vm.bits(.5),0,255,0];assert[self.get(self.W+o)for o in[0x78,0x148,0x140]]==[0,0,0]
  elif target==0x10066f60:
   name='postzoom';assert self.r['ecx']==self.W and self.get(self.W+0x106,1)==0;self.events.append((name,))
  elif target==0x773000:name='begin';self.events.append((name,*[arg(i)for i in range(4)]));assert arg(0)in[1,8]and arg(2)==0
  elif target==0x77301c:name='coord';self.events.append((name,arg(0)))
  elif target==0x773008:name='byte';self.events.append((name,arg(0)))
  elif target==0x773004:name='end';self.events.append((name,))
  elif target==0x100fc9f0:
   name='emit';self.events.append((name,*[arg(i)for i in range(7)]));assert[arg(i)for i in range(1,7)]==[2,0x101b7714,vm.bits(1),vm.bits(.8),0,100]
  elif target in[0x10116990,0x10116a30,0x10116940]:
   name={0x10116990:'model',0x10116a30:'sound',0x10116940:'pooled'}[target];self.events.append((name,arg(0)));result=self.soundresult if name=='sound'else self.modelresult
   if name=='pooled':self.put(self.r['esp'],(arg(0)+self.get(self.get(0x10223188)+0x98))&0xffffffff)
  elif target==0x770030:
   name='precache';assert self.r['ecx']==self.W;self.events.append((name,self.get(self.get(self.W+4))))
  elif target==0x772f50:
   name='setmodel';self.events.append((name,arg(0),arg(1),self.get(self.W+0x168)));assert arg(0)==self.get(self.get(self.W+4)+0x20c)
  elif target==0x1011d150:
   name='fall';assert self.r['ecx']==self.W and self.r['esp']==0x8000;self.events.append((name,));result=self.fallresult
  else:raise AssertionError(('unmocked',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=pop;self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 e=prepare();bounds={int(r['entry'],16):int(r['end_exclusive'],16)for r in e['ranges']};covered=set();cases=steps=partial=0;counts={hex(a):0 for a in bounds}
 def go(a,v,bounded=False):
  nonlocal cases,steps,partial
  v.r['ecx']=v.W;before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.put(0x8004,0xfedcba98)
  ends={pc for pc in vm.ins if a<=pc<bounds[a]and vm.ins[pc].startswith('ret')}|({0x1011d150}if a==0x10067e50 else set())
  if bounded:
   v.run(a,{0x10067f20});v.run(v.pc,set(vm.ins)-{v.pc});v.run(v.pc,{0x10067f20}|ends);assert v.pc==0x10067f20 and v.get(v.W+0x110)==0;partial+=1
  else:
   v.run(a,ends);assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004)==0xfedcba98
   if v.pc==0x1011d150:v.call(v.pc)
   else:assert vm.ins[v.pc]=='ret';covered.add(v.pc)
   assert v.get(v.r['esp'])==0xdeadbeef;v.return_ip=v.get(v.r['esp']);v.r['esp']+=4;assert v.r['esp']==0x8004 and v.return_ip==0xdeadbeef and v.fpu_depth==0 and not v.rng
  cases+=1;steps+=v.steps+(not bounded and a!=0x10067e50);counts[hex(a)]+=1;covered.update(v.trace);return v
 # Deploy: every path emits hint before fresh rules gate; police bypasses indexed first-deploy latch.
 for clip,state,latch,present,rule,result in itertools.product([0,5,0xfffffd66,0xffffffff],[0,1,666],[0,1,255],[0,1],[0,1,0x80000000],[0,0xabcdef01]):
  v=VM();v.put(v.W+0x1e4,clip);v.put(v.W+0x140,state);v.put(v.W+0x128,7);v.put(v.W+0x208,0xaabbccdd);v.put(v.W+0x104,0x11223344);v.put(v.P+0x3f4+11,latch,1);v.put(0x10222ee4,v.R if present else 0);v.rulesresult=rule;v.deployresult=result;go(0x10065ef0,v)
  police=present and rule
  assert v.get(v.W+0x1e4)==(0 if clip==0xfffffd66 else clip)and v.get(v.W+0x140)==int(state==666)and v.get(v.W+0x128)==0
  assert v.get(v.W+0x208)==0xaabbcc00 and v.get(v.W+0x104)==0x11220044 and v.get(v.P+0x3f4+11,1)==(latch if police else latch or 1)
  assert v.events==[('hint',v.P,0x101b7804-v.S,0)]+([('rules',)]if present else[])+[('deploy',0x101b76c8,0x101b7740 if police else 0x101a9af4,1 if police or latch else 19,0x101b7820,0,0)]and v.r['eax']==result
 for idx in[0,32,33,0xffffffff,0xfffffc0c]:
  v=VM();v.rulesresult=0;v.put(v.W+0x168,idx);a=(v.P+0x3f4+idx)&0xffffffff;v.put(a,0,1);go(0x10065ef0,v);assert v.get(a,1)==1 and v.events[-1][3]==19
 v=VM();v.rulesresult=0
 def hint(s):s.put(s.W+0x160,s.P2);s.put(s.W+0x168,17);s.put(s.W+0x128,9);s.put(s.W+0x105,3,1);s.put(s.W+0x208,2,1);s.put(s.W+0x140,999)
 v.hooks['hint']=hint;go(0x10065ef0,v);assert v.get(v.P2+0x3f4+17,1)==1 and v.get(v.W+0x128)==9 and v.get(v.W+0x140)==999 and v.get(v.W+0x105,1)==3 and v.get(v.W+0x208,1)==2
 v=VM();v.put(0x10222ee4,0);v.hooks['hint']=lambda s:s.put(0x10222ee4,s.R);go(0x10065ef0,v);assert v.events[1]==('rules',)and v.events[-1][2]==0x101b7740
 # Fidget future-only gates; exactly first RNG50 and fresh iron/raised bytes permit second draw.
 for off,deadline,now in itertools.product([0x1cc,0x1d0,0x1d8],[9.,10.,11.,float('nan'),float('inf')],[10.,float('nan')]):
  v=VM();v.put(v.W+off,vm.bits(deadline));v.put(v.G,vm.bits(now));allowed=not deadline>now;v.rng=[0]if allowed else[];go(0x10066190,v);assert v.events==([('rng',0,599)]if allowed else[])
 for state,suicide,iron,raised,first,second in itertools.product([0,1],[0,1],[0,1,255],[0,1,255],[49,50,599],[0,1,2,3,0xffffffff]):
  v=VM();v.put(v.W+0x128,state);v.put(v.W+0x140,suicide);v.put(v.W+0x178,iron,1);v.put(v.W+0x106,raised,1);allowed=not state and not suicide;take=allowed and first==50 and not iron and not raised;v.rng=([first]+([second]if take else[]))if allowed else[];go(0x10066190,v)
  expected=([('rng',0,599)]+([('rng',0,2)]+([('anim',14+second,1,0)]if second in[0,1,2]else[])if take else[]))if allowed else[];assert v.events==expected
  assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d8]]==[vm.bits(9)]*3
 v=VM();v.rng=[50];v.hooks['rng']=lambda s:s.put(s.W+0x106,1,1);go(0x10066190,v);assert v.events==[('rng',0,599)]
 v=VM();v.rng=[50,2]
 def rng(s):
  if len(s.events)==1:s.put(s.W+0x128,7);s.put(s.W+0x140,9);s.put(s.W+0x1d8,vm.bits(100))
 v.hooks['rng']=rng;go(0x10066190,v);assert v.events[-1]==('anim',16,1,0)
 v=VM();v.put(v.W+0x1d4,vm.bits(float('inf')));v.rng=[50,0];go(0x10066190,v);assert v.events[-1]==('anim',14,1,0)
 # Holster: Think/counter clear is conditional; raised zoom cleanup independent, messages with exact666float.
 for state,raised,breath,fuser,now in itertools.product([0,1,0xffffffff],[0,1,255],[0,1,255],[0.,10.,float('nan')],[10.,2**24,float('nan')]):
  v=VM();v.put(v.W+0x140,state);v.put(v.W+0x104,0xaabbccdd);v.put(v.W+0x106,raised,1);v.put(v.W+0x208,0x11223344);v.put(v.W+0x78,0x12345678);v.put(v.W+0x148,17);v.put(v.P+0x3bc,0x55667700|breath);v.put(v.PV+0x260,vm.bits(fuser));v.put(v.PV+0x274,vm.bits(60));v.put(v.G,vm.bits(now));go(0x100662e0,v)
  assert v.get(v.W+0x208)==0x11223300;assert[v.get(v.W+o)for o in[0x78,0x148,0x140]]==([0,0,0]if state else[0x12345678,17,0])
  assert v.get(v.W+0x104)==0xaa00ccdd # only raised byte is zero; surrounding bytes unchanged
  assert v.get(v.PV+0x260)==(0 if state and fuser==10 else vm.bits(fuser))
  out=v.get(v.P+0x308);want=vm.bits(vm.value(vm.bits(now))+.5);assert math.isnan(vm.value(out))if math.isnan(now)else out==want
  assert v.get(v.PV+0x274)==vm.bits(90 if raised else 60)and v.get(v.P+0x3bc)==(0x55667700 if raised else 0x55667700|breath)
  names=[x[0]for x in v.events];expected=['anim']+(['fade']if state else[])+(['postzoom','begin','coord','byte','byte','end']+(['begin','byte','end','emit']if breath else[])if raised else[]);assert names==expected
  if raised:
   msgs=[x for x in v.events if x[0]in['begin','coord','byte','end']];assert msgs==[('begin',1,182,0,0x93000),('coord',0x44268000),('byte',0),('byte',0),('end',)]+([('begin',8,183,0,0x93000),('byte',0),('end',)]if breath else[])
 # Actual callback boundaries: animation can select a new owner/time/state/raised value; no repeated reset.
 v=VM()
 def anim(s):s.put(s.W+0x160,s.P2);s.put(0x10223188,s.G2);s.put(s.W+0x140,1);s.put(s.W+0x106,1,1);s.put(s.W+0x208,1,1)
 def post(s):s.put(s.W+0x160,s.P);s.put(s.W+0x106,2,1)
 def end(s):
  if sum(x[0]=='end'for x in s.events)==1:s.put(s.W+0x160,s.P2);s.put(s.P2+0x3bc,1,1)
 def emit(s):s.put(s.W+0x160,s.P)
 v.hooks.update(anim=anim,postzoom=post,end=end,emit=emit);go(0x100662e0,v)
 assert v.get(v.P2+0x308)==vm.bits(20.5)and v.get(v.W+0x208,1)==1 and v.get(v.W+0x106,1)==2 and v.get(v.P2+0x3bc,1)==0
 assert ('begin',1,182,0,0x93000)in v.events and('begin',8,183,0,0x94000)in v.events and v.get(v.PV+0x274)==vm.bits(90)and v.get(v.PV2+0x274)==0
 v=VM();v.put(v.W+0x140,1);v.hooks['fade']=lambda s:(s.put(s.W+0x160,s.P2),s.put(s.PV2+0x260,vm.bits(10)));go(0x100662e0,v);assert v.get(v.PV2+0x260)==0
 # Precache fixed order, optional pooled models, full shellEAX, restoreESI before rules.
 for view,world,present,rr,res in itertools.product([0,0x123],[0,0x234],[0,1],[0,1,0x80000000],[0,0x89abcdef]):
  v=VM();v.put(v.W+0x16c,view);v.put(v.W+0x170,world);v.put(0x10222ee4,v.R if present else 0);v.rulesresult=rr;v.modelresult=res
  v.hooks['rules']=lambda s:(_ for _ in()).throw(AssertionError('ESI not restored'))if s.r['esi']!=0x33334444 else None
  go(0x10067160,v)
  expected=[('model',0x101b76c8),('model',0x101b767c),('model',0x101a9af4)]+([('pooled',view)]if view else[])+([('pooled',world)]if world else[])+[('model',0x101b24c4),('model',0x101aec10),('sound',0x101ab53c),('sound',0x101b76ec),('sound',0x101b7714)]+([('rules',)]if present else[])+([('model',0x101b7740)]if present and rr else[])+[('model',0x101b7768),('sound',0x101b7790),('sound',0x101b77b4),('sound',0x101b0808),('sound',0x101b77dc)]
  assert v.events==expected and v.get(v.W+0x20c)==res and v.r['eax']==v.soundresult
 v=VM();v.put(v.W+0x16c,1);v.hooks['pooled']=lambda s:s.put(s.W+0x170,2)
 def model(s):
  if s.events[-1][1]==0x101aec10:assert s.get(s.W+0x20c)==s.modelresult
 v.hooks['model']=model;v.hooks['sound']=lambda s:s.put(0x10222ee4,0)if s.events[-1][1]==0x101b7714 else None;go(0x10067160,v);assert('pooled',2)in v.events and('rules',)not in v.events
 # Spawn: cached pev after SetModel, no body-copy; BYTE13c, exact -2 sentinel and no-progress loop.
 for frags,custom,existing,override in itertools.product([-float('inf'),-2.,-0.,.25,1.9,2147483648.,float('inf'),float('nan')],[0,0x123],[0,0x888],[0,0x999]):
  v=VM();v.put(v.V+0x168,vm.bits(frags));v.put(v.W+0x170,custom);v.put(v.W+0x110,existing);v.put(v.W+0x174,override);v.put(v.W+0x1e4,77);v.put(v.W+0x13c,0xaabbcc00);v.put(v.W+0x104,0x11223344);v.put(v.W+0x168,999);v.put(v.V+0x114,0x12345678);go(0x10067e50,v)
  ammo=5 if not frags>0 else 0x80000000 if not math.isfinite(frags)or frags>=2147483648 else int(frags)
  assert v.get(v.W+0x1f4)==ammo and v.get(v.W+0x1e4)==(0xfffffd66 if frags==-2 else 77)
  assert v.get(v.W+0x13c)==0xaabbcc01 and v.get(v.W+0x104)==0x11223344 and v.get(v.V+0x114)==0x12345678
  assert[v.get(v.W+o)for o in[0x168,0x158,0x15c,0x198]]==[11,1,2,vm.bits(5)]
  assert v.get(v.W+0x110)==(override or existing or 0x101b76a0-v.S)and v.get(v.W+0x10c)==0x101b767c-v.S and v.get(v.V+0x160)==99
  assert v.events==[('precache',0x101b766c-v.S),('setmodel',0x91000,v.S+custom if custom else 0x101b767c,999),('fall',)]and v.r['eax']==v.fallresult
 v=VM();v.put(v.W+0x168,999)
 def precache(s):s.put(s.W+0x170,0x123);s.put(0x10223188,s.G2)
 def setmodel(s):s.put(s.W+4,s.V2);s.put(s.V2+0x168,vm.bits(2.9));s.put(s.W+0x174,0x888)
 v.hooks.update(precache=precache,setmodel=setmodel);go(0x10067e50,v);assert v.events[1]==('setmodel',0x91000,0x113,999)and v.get(v.V2+0x160)==99 and v.get(v.V+0x160)==0 and v.get(v.W+0x1f4)==2 and v.get(v.W+0x110)==0x888
 v=VM();v.put(v.W+0x110,0);v.put(v.W+0x174,0x999);v.put(v.G+0x98,0x101b76a0);go(0x10067e50,v,True);assert v.get(v.W+0x110)==0
 assert covered==set(vm.ins),(len(covered),len(vm.ins),[hex(x)for x in set(vm.ins)-covered])
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),per_body_cases=counts,bounded_no_progress_cases=partial,primary_bodies=5,primary_bytes=1396,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
