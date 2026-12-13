"""PASS284 A: bounded actual native instruction fixtures; no target execution."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('p284_a_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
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
 W,V,V2,P,P2,PV,PV2,G,G2,S,VT,R,RVT,STR=0x20000,0x21000,0x22000,0x30000,0x31000,0x32000,0x33000,0x40000,0x41000,0x50000,0x60000,0x70000,0x71000,0x90000
 KEYS=[0x101aec48,0x101aec5c,0x101aec6c,0x101aec7c]
 def __init__(self):
  super().__init__();self.hooks={};self.modelresult=0x12345678;self.rulesresult=1;self.deployresult=0x87654321;self.soundresult=0x19283746;self.animresult=0xabcdef01;self.fallresult=0x89abcdef;self.lookups={};self.lookuptexts={};self.floatvalues={k:float(i+1)for i,k in enumerate(self.KEYS[:3])};self.zoom=65;self.lastkey=None
  for a,n in[(self.W,0x220),(self.V,0x300),(self.V2,0x300),(self.P,0x600),(self.P2,0x600),(self.PV,0x300),(self.PV2,0x300)]:
   for i in range(n):self.put(a+i,0,1)
  for a,v in[(self.W,self.VT),(self.W+4,self.V),(self.W+0x160,self.P),(self.W+0x110,0x123),(self.V,0x123),(self.V+0x20c,0x91000),(self.V2+0x20c,0x92000),(self.P+4,self.PV),(self.P2+4,self.PV2),(self.PV+0x20c,0x93000),(self.PV2+0x20c,0x94000),(self.PV+0x21c,42),(self.PV2+0x21c,43),(self.G,vm.bits(10)),(self.G2,vm.bits(20)),(self.G+0x98,self.S),(self.G2+0x98,0xfffffff0),(0x10223188,self.G),(0x10222ee4,self.R),(0x10222f10,0),(self.W+0x168,21),(self.R,self.RVT),(self.RVT+0x20,0x770020),(self.VT+0x198,0x770198),(self.VT+0x30,0x770030),(0x10222f50,0x772f50),(0x10223070,0x773070),(0x10223000,0x773000),(0x1022301c,0x77301c),(0x10223008,0x773008),(0x10223004,0x773004),(0x10226668,181),(0x102265cc,182),(0x101a1370,0),(0x101a1f60,0xc0000000),(0x101a1ee0,vm.bits(10)),(self.W+0x178,0xaabbcc00)]:self.put(a,v)
  self.put(0x101a1e48,vm.doublebits(.5),8);self.put(0x101a1378,vm.doublebits(.3),8)
  for i in range(3):self.put(self.W+0x17c+4*i,vm.bits(-11-i))
  self.put(self.W+0x188,0xffffff9c)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)|set(vm.nextpc.values())|{0x1011d150}
  while pc not in stops:
   assert self.steps<6000;t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['addsd','cvtpd2ps','sete','shufps','movups']:
    self.steps+=1;self.trace.append(pc)
    if op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    elif op=='cvtpd2ps':self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    elif op=='sete':self.wr(tail,int(self.z))
    elif op=='shufps':
     assert ps[0]==ps[1]and ps[2]=='0x0';low=self.rd(ps[0])&0xffffffff;self.r[ps[0]]=sum(low<<(32*i)for i in range(4))
    elif op=='movups':
     assert ps[0].startswith('XMMWORD PTR');self.put(self.address(ps[0]),self.r[ps[1]],16)
    pc=nxt
   else:
    super().run(pc,allpcs-{pc});pc=self.pc
    if op=='fstp':assert self.fpu_depth==1;self.fpu_depth=0;self.fp_pops+=1
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0x4abcde01;pop=0
  if target==0x100dff70:
   name='lookup';key=arg(0);assert key in self.KEYS;count=self.lookups.get(key,0);self.lookups[key]=count+1;self.lastkey=key
   text=self.lookuptexts.get(key,['3.125','7.25'])[min(count,1)];result=self.STR+self.KEYS.index(key)*0x100;self.text(result,text);self.events.append((name,self.r['ecx'],key,arg(1),text));pop=8
  elif target==0x1016f5ec:
   name='atof';self.events.append((name,arg(0),self.string(arg(0))));assert self.fpu_depth==0;self.st0=self.floatvalues[self.lastkey];self.fpu_depth=1;self.fp_pushes+=1
  elif target==0x1016b55e:name='atoi';self.events.append((name,arg(0),self.string(arg(0))));result=self.zoom&0xffffffff
  elif target==0x773000:name='begin';self.events.append((name,*[arg(i)for i in range(4)]));assert arg(0)==1 and arg(2)==0
  elif target==0x77301c:name='coord';self.events.append((name,arg(0)))
  elif target==0x773008:name='byte';self.events.append((name,arg(0)))
  elif target==0x773004:name='end';self.events.append((name,))
  elif target==0x10119c00:
   name='fade';col=arg(1);self.events.append((name,arg(0),*[self.get(col+4*i)for i in range(3)],*[arg(i)for i in range(2,6)]));assert[self.get(col+4*i)for i in range(3)]==[vm.bits(128)]*3;assert[arg(i)for i in range(2,6)]==[vm.bits(.5),0,255,0];assert[self.get(self.W+o)for o in[0x78,0x148,0x140]]==[0,0,0]
  elif target==0x770020:name='rules';assert self.r['ecx']==self.R;self.events.append((name,));result=self.rulesresult
  elif target==0x1011c1a0:
   name='deploy';assert self.r['ecx']==self.W;self.events.append((name,*[arg(i)for i in range(6)]));pop=24;result=self.deployresult
  elif target==0x770198:
   name='anim';assert self.r['ecx']==self.W;self.events.append((name,*[arg(i)for i in range(3)],self.get(self.W+0x178),self.get(self.get(self.get(self.W+0x160)+4)+0x274)));pop=12;result=self.animresult
  elif target in[0x10116990,0x10116a30,0x10116940]:
   name={0x10116990:'model',0x10116a30:'sound',0x10116940:'pooled'}[target];self.events.append((name,arg(0)));result=self.soundresult if name=='sound'else self.modelresult
   if name=='pooled':self.put(self.r['esp'],(arg(0)+self.get(self.get(0x10223188)+0x98))&0xffffffff)
  elif target==0x770030:
   name='precache';assert self.r['ecx']==self.W;self.events.append((name,self.get(self.get(self.W+4))))
  elif target==0x772f50:
   name='setmodel';self.events.append((name,arg(0),arg(1),self.get(self.W+0x168)));assert arg(0)==self.get(self.get(self.W+4)+0x20c)
  elif target==0x1011d150:
   name='fall';assert self.r['ecx']==self.W and self.r['esp']==0x8000;self.events.append((name,self.get(self.W+0x1f4),self.get(self.W+0x1e4),self.get(self.W+0x110),self.get(self.get(self.W+4)+0x160)));result=self.fallresult
  else:raise AssertionError(('unmocked',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=pop;self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 e=prepare();bounds={int(r['entry'],16):int(r['end_exclusive'],16)for r in e['ranges']};covered=set();cases=steps=partial=0;counts={hex(a):0 for a in bounds}
 def go(a,v,bounded=False):
  nonlocal cases,steps,partial
  v.r['ecx']=v.W;before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.put(0x8004,0xfedcba98)
  ends={pc for pc in vm.ins if a<=pc<bounds[a]and vm.ins[pc].startswith('ret')}|({0x1011d150}if a==0x100657a0 else set())
  if bounded:
   v.run(a,{0x10065880});v.run(v.pc,set(vm.ins)-{v.pc});v.run(v.pc,{0x10065880}|ends);assert v.pc==0x10065880 and v.get(v.W+0x110)==0;partial+=1
  else:
   v.run(a,ends);assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004)==0xfedcba98
   if v.pc==0x1011d150:v.call(v.pc) # Explicit external return after real tail-JMP, no invented primary RET.
   else:assert vm.ins[v.pc]=='ret';covered.add(v.pc)
   v.r['esp']+=4;assert v.r['esp']==0x8004 and v.fpu_depth==0
  cases+=1;steps+=v.steps+(not bounded and a!=0x100657a0);counts[hex(a)]+=1;covered.update(v.trace);return v
 # Deploy exact normalization, two-byte clear, first-deploy indexed BYTE, model precedence and full EAX.
 for clip,state,latch,present,rule,doctor,result in itertools.product([0,5,0xfffffd66,0xffffffff],[0,1,666],[0,1,255],[0,1],[0,1,0x80000000],[0,1],[0,0xabcdef01]):
  v=VM();v.put(v.W+0x1e4,clip);v.put(v.W+0x140,state);v.put(v.W+0x128,7);v.put(v.W+0x1fc,0xaabbccdd);v.put(v.P+0x3f4+21,latch,1);v.put(v.V+0x114,0x77777777);v.put(0x10222ee4,v.R if present else 0);v.put(0x10222f10,doctor);v.rulesresult=rule;v.deployresult=result;go(0x10063bc0,v)
  nc=0 if clip==0xfffffd66 else clip
  assert v.get(v.W+0x1e4)==nc and v.get(v.W+0x140)==int(state==666)and v.get(v.W+0x128)==0 and v.get(v.W+0x1fc)==0xaabb0000
  assert v.get(v.P+0x3f4+21,1)==(latch or 1)and v.get(v.V+0x114)==(0x77777777 if latch else nc)
  police=present and rule;view=0x101add64 if police or not doctor else 0x101b7278;player=0x101b72a8 if police else 0x101a9af4
  assert v.events==([('rules',)]if present else[])+[('deploy',view,player,1,0x101ab5d8,0,0)]and v.r['eax']==result
 # Indexed address wraps naturally; no id bounds or fixed21 replacement in this body.
 for index in[0,32,33,0xffffffff,0xfffffc0c]:
  v=VM();v.put(v.W+0x168,index);address=(v.P+0x3f4+index)&0xffffffff;v.put(address,0,1);v.put(v.W+0x1e4,0xfffffffd);go(0x10063bc0,v);assert v.get(address,1)==1 and v.get(v.V+0x114)==0xfffffffd
 v=VM();v.rulesresult=0
 def rules(q):q.put(0x10222f10,1);q.put(q.W+0x140,999);q.put(q.W+0x128,8);q.put(q.W+0x1fc,0x44332211)
 v.hooks['rules']=rules;go(0x10063bc0,v);assert v.events[-1][1]==0x101b7278 and v.get(v.W+0x140)==999 and v.get(v.W+0x128)==8 and v.get(v.W+0x1fc)==0x44332211
 # Holster always clears Think, including zero-state; CMP flags survive intervening MOV.
 for state,fuser,now in itertools.product([0,1,666,0xffffffff],[0.,10.,10.00001,float('nan'),float('inf')],[0.,10.,2**24,float('nan'),float('inf')]):
  v=VM();v.put(v.W+0x140,state);v.put(v.W+0x78,0x11223344);v.put(v.W+0x148,0x55667788);v.put(v.PV+0x260,vm.bits(fuser));v.put(v.G,vm.bits(now));go(0x10063d10,v)
  assert v.events[0][:4]==('anim',2,1,0);assert len(v.events)==(2 if state else 1);assert v.get(v.PV+0x260)==(0 if state and fuser==10 else vm.bits(fuser))
  assert[v.get(v.W+o)for o in[0x78,0x148,0x140]]==([0,0,0]if state else[0,0x55667788,0]);out=v.get(v.P+0x308);want=vm.bits(vm.value(vm.bits(now))+.5);assert math.isnan(vm.value(out))if math.isnan(now)else out==want
 v=VM();v.hooks['anim']=lambda q:(q.put(q.W+0x140,1),q.put(q.W+0x160,q.P2),q.put(0x10223188,q.G2));v.hooks['fade']=lambda q:(q.put(q.W+0x160,q.P),q.put(q.PV+0x260,vm.bits(10)));go(0x10063d10,v);assert v.events[1][1]==v.P2 and v.get(v.P2+0x308)==vm.bits(20.5)and v.get(v.P+0x308)==0 and v.get(v.PV+0x260)==0
 # Both complete aim bodies: independent masks/conversions and exact 16-byte SIMD timer broadcast.
 for entry,mask,number,zoom in itertools.product([0x10063de0,0x10064070],range(16),[0.,-3.125,float('nan'),float('inf')],[65,-1,16777217]):
  v=VM();v.zoom=zoom
  for i,key in enumerate(v.KEYS):v.lookuptexts[key]=['first'if mask&(1<<i)else'','second'];v.floatvalues[key]=number
  v.put(v.W+0x1c8,0x11223344);v.put(v.W+0x1dc,0x55667788);go(entry,v);mode=entry==0x10064070
  for i,key in enumerate(v.KEYS):assert v.lookups[key]==(2 if mask&(1<<i)else 1)
  fs=[vm.bits(number)if mask&(1<<i)else vm.bits(-11-i)for i in range(3)];zi=zoom&0xffffffff if mask&8 else 0xffffff9c
  assert[v.get(v.W+o)for o in[0x17c,0x180,0x184,0x188]]==fs+[zi]
  wire=[x for x in v.events if x[0]in['begin','coord','byte','end']]
  assert wire==[('begin',1,181,0,0x93000)]+[('coord',x if mode else 0)for x in fs]+[('byte',zi if mode else 0),('byte',int(mode)),('end',),('begin',1,182,0,0x93000),('coord',vm.bits(350)),('byte',0),('byte',0),('end',)]
  assert[x for x in v.events if x[0]=='anim']==[('anim',15 if mode else 17,1,0,0xaabbcc00,vm.bits(float(vm.signed(zi)))if mode else vm.bits(90))]
  assert v.get(v.W+0x178)==0xaabbcc00+mode and[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d4,0x1d8]]==[vm.bits(10+.3)]*4 and v.r['eax']==v.G
  assert v.get(v.W+0x1c8)==0x11223344 and v.get(v.W+0x1dc)==0x55667788
  assert not any(x[0]in['duration','modelptr']for x in v.events)
 # Changed/empty second token must still be converted using newly read owner/pool/script.
 for entry in[0x10063de0,0x10064070]:
  v=VM();v.lookuptexts[v.KEYS[0]]=['abc',''];v.floatvalues[v.KEYS[0]]=99.
  def lk(q):
   if q.events[-1][2]==q.KEYS[0]and q.lookups[q.KEYS[0]]==1:q.put(q.W+0x160,q.P2);q.put(q.W+0x110,0x456);q.put(0x10223188,q.G2)
  v.hooks['lookup']=lk;go(entry,v);ls=[x for x in v.events if x[0]=='lookup'];assert ls[1][1:]==(v.P2,v.KEYS[0],(0xfffffff0+0x456)&0xffffffff,'')and v.get(v.W+0x17c)==vm.bits(99)
  assert[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d4,0x1d8]]==[vm.bits(20+.3)]*4
 # Wire fields/recipients/server zoom fresh; post-animation timer is one SIMD store with freshly read clock.
 v=VM()
 def begin(q):
  if sum(x[0]=='begin'for x in q.events)==1:q.put(q.W+0x17c,vm.bits(41));q.put(q.W+0x160,q.P2)
 def coord(q):
  n=sum(x[0]=='coord'for x in q.events)
  if n==1:q.put(q.W+0x180,vm.bits(42))
  if n==2:q.put(q.W+0x184,vm.bits(43))
  if n==3:q.put(q.W+0x188,513)
 def end(q):
  if sum(x[0]=='end'for x in q.events)==2:q.put(q.W+0x188,16777217)
 def anim(q):q.put(q.W+0x178,0x123456ff);q.put(0x10223188,q.G2)
 v.hooks.update(begin=begin,coord=coord,end=end,anim=anim);go(0x10064070,v);wire=[x for x in v.events if x[0]in['begin','coord','byte','end']];assert wire[:7]==[('begin',1,181,0,0x93000),('coord',vm.bits(41)),('coord',vm.bits(42)),('coord',vm.bits(43)),('byte',513),('byte',1),('end',)]and wire[7]==('begin',1,182,0,0x94000)
 assert v.get(v.PV2+0x274)==vm.bits(float(16777217))and v.get(v.W+0x178)==0x12345601 and[v.get(v.W+o)for o in[0x1cc,0x1d0,0x1d4,0x1d8]]==[vm.bits(20+.3)]*4
 for entry,now in itertools.product([0x10063de0,0x10064070],[2**24,float('nan'),float('inf'),-float('inf'),-0.3]):
  v=VM();v.put(v.G,vm.bits(now));go(entry,v);want=vm.bits(float(vm.value(vm.bits(now)))+.3)
  for off in[0x1cc,0x1d0,0x1d4,0x1d8]:
   got=v.get(v.W+off);assert math.isnan(vm.value(got))if math.isnan(now)else got==want
 # Resource order: doctor selects initial view independently of rules; shell result stored before clip-model call.
 for view,world,present,rr,res,doctor in itertools.product([0,0x123],[0,0x234],[0,1],[0,1,0x80000000],[0,0x89abcdef],[0,1]):
  v=VM();v.put(v.W+0x16c,view);v.put(v.W+0x170,world);v.put(0x10222ee4,v.R if present else 0);v.put(0x10222f10,doctor);v.rulesresult=rr;v.modelresult=res;go(0x10064b90,v)
  expect=[('model',0x101b7278 if doctor else 0x101add64)]+([('pooled',view)]if view else[])+([('pooled',world)]if world else[])+([('rules',)]if present else[])+([('model',0x101b72a8)]if present and rr else[])+[('model',0x101b7224),('model',0x101a9af4),('model',0x101ab528),('model',0x101aec10),('sound',0x101ab53c),('sound',0x101ad0d4)]
  assert v.events==expect and v.get(v.W+0x204)==res and v.r['eax']==v.soundresult
 v=VM();v.put(v.W+0x16c,1);v.hooks['pooled']=lambda q:q.put(q.W+0x170,2)
 def model(q):
  if q.events[-1][1]==0x101aec10:assert q.get(q.W+0x204)==q.modelresult;q.modelresult=0
 v.hooks['model']=model;go(0x10064b90,v);assert ('pooled',2)in v.events and v.get(v.W+0x204)==0x12345678
 # Spawn: SetModel precedes weapon id; ammo conversion and exact sentinel, body copy, BYTE107 and tail boundary.
 for frags,custom,existing,override in itertools.product([-float('inf'),-2.,-0.,.25,1.9,2147483648.,float('inf'),float('nan')],[0,0x123],[0,0x888],[0,0x999]):
  v=VM();v.put(v.V+0x168,vm.bits(frags));v.put(v.W+0x170,custom);v.put(v.W+0x110,existing);v.put(v.W+0x174,override);v.put(v.W+0x1e4,77);v.put(v.W+0x13c,0xaabbcc00);v.put(v.W+0x104,0x11223344);v.put(v.W+0x168,999);go(0x100657a0,v)
  f=vm.value(vm.bits(frags));ammo=5 if not f>0 else 0x80000000 if not math.isfinite(f)or f>=2147483648 else int(f);clip=0xfffffd66 if f==-2 else 77;script=override or existing or((0x101b724c-v.S)&0xffffffff)
  assert v.events==[('precache',(0x101b7214-v.S)&0xffffffff),('setmodel',0x91000,v.S+custom if custom else 0x101b7224,999),('fall',ammo,clip,script,99)]and v.r['eax']==v.fallresult
  assert v.get(v.W+0x13c)==0xaabbcc01 and v.get(v.W+0x104)==0x01223344 and v.get(v.V+0x114)==clip
  assert[v.get(v.W+o)for o in[0x158,0x15c,0x168,0x198,0x10c]]==[0,0,21,0x4049999a,(0x101b7224-v.S)&0xffffffff]
 v=VM();v.hooks['precache']=lambda q:q.put(q.W+0x170,0x234)
 def setm(q):q.put(q.W+4,q.V2);q.put(q.V2+0x168,vm.bits(-2));q.put(q.W+0x174,0x5678);q.put(0x10223188,q.G2)
 v.hooks['setmodel']=setm;go(0x100657a0,v);assert v.get(v.V2+0x160)==99 and v.get(v.V+0x160)==0 and v.get(v.V2+0x114)==0xfffffd66 and v.get(v.W+0x110)==0x5678 and v.events[-1][1:3]==(5,0xfffffd66)
 v=VM();v.put(v.G+0x98,0x101b724c);v.put(v.W+0x110,0);v.put(v.W+0x174,123);go(0x100657a0,v,bounded=True);assert not any(x[0]=='fall'for x in v.events)
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),per_body_cases=counts,bounded_loop_cases=partial,primary_bodies=6,primary_bytes=2211,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
