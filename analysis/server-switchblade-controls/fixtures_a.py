"""PASS282 A: bounded actual native instruction fixtures; no target execution."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('p282_a_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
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
 W,V,V2,P,P2,PV,PV2,G,G2,S,VT,R,RVT,OUT=0x20000,0x21000,0x22000,0x30000,0x34000,0x38000,0x39000,0x40000,0x41000,0x50000,0x60000,0x70000,0x71000,0x80000
 def __init__(self):
  super().__init__();self.hooks={};self.modelresult=0x12345678;self.rulesresult=1;self.deployresult=0x87654321;self.soundresult=0x19283746;self.animresult=0xabcdef01
  for a,n in[(self.W,0x220),(self.V,0x220),(self.V2,0x220),(self.P,0x2200),(self.P2,0x2200),(self.OUT,0x40)]:
   for i in range(n):self.put(a+i,0xa5 if a==self.OUT else 0,1)
  for a,v in[(self.W,self.VT),(self.W+4,self.V),(self.W+0x160,self.P),(self.W+0x168,6),(self.V,0x123),(self.V+0x20c,0x90000),(self.V2+0x20c,0x91000),(self.P+4,self.PV),(self.P2+4,self.PV2),(self.PV+0x20c,0x92000),(self.PV2+0x20c,0x93000),(self.G,vm.bits(10)),(self.G2,vm.bits(20)),(self.G+0x98,self.S),(self.G2+0x98,0xfffffff0),(0x10223188,self.G),(0x10222ee4,self.R),(self.R,self.RVT),(self.RVT+0x20,0x770020),(self.VT+0x198,0x770198),(self.VT+0x19c,0x77019c),(self.VT+0x30,0x770030),(0x10222f50,0x772f50),(0x101a1390,0x3f800000),(0x101a1e48,0),(0x101a1e4c,0x3fe00000)]:self.put(a,v)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)|set(vm.nextpc.values())
  while pc not in stops:
   assert self.steps<3000;t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in['addsd','cvtpd2ps']:
    self.steps+=1;self.trace.append(pc)
    if op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    else:self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
    pc=nxt
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0x4abcde01;pop=0
  if target==0x77019c:
   name='body';assert self.r['ecx']==self.W;self.events.append((name,arg(0),arg(1)));assert self.get(self.get(self.W+4)+0x114)==arg(1);pop=8
  elif target==0x770020:name='rules';assert self.r['ecx']==self.R;self.events.append((name,));result=self.rulesresult
  elif target==0x1011c1a0:
   name='deploy';assert self.r['ecx']==self.W;self.events.append((name,*[arg(i)for i in range(6)]));pop=24;result=self.deployresult
  elif target==0x100fc9f0:
   name='emit';self.events.append((name,*[arg(i)for i in range(7)]));assert [arg(i)for i in [1,3,4,5,6]]==[1,0x3f800000,0x3f4ccccd,0,100];result=self.soundresult
  elif target==0x770198:
   name='anim';assert self.r['ecx']==self.W;self.events.append((name,*[arg(i)for i in range(3)],self.get(self.get(self.W+0x160)+0x1f08)));pop=12;result=self.animresult
  elif target in[0x10116990,0x10116a30,0x10116940]:
   name={0x10116990:'model',0x10116a30:'sound',0x10116940:'pooled'}[target];self.events.append((name,arg(0),self.r['esi']));result=self.soundresult if name=='sound'else self.modelresult
   if name=='pooled':self.put(self.r['esp'],(arg(0)+self.get(self.get(0x10223188)+0x98))&0xffffffff)
  elif target==0x770030:
   name='precache';assert self.r['ecx']==self.W;self.events.append((name,self.get(self.get(self.W+4))))
  elif target==0x772f50:
   name='setmodel';self.events.append((name,arg(0),arg(1),self.get(self.W+0x168)));assert arg(0)==self.get(self.get(self.W+4)+0x20c)
  elif target==0x1011d150:
   name='fall';assert self.r['ecx']==self.W;self.events.append((name,self.get(self.W+0x1e4)))
  else:raise AssertionError(('unmocked',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r['esp']+=pop;self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 e=prepare();bounds={int(r['entry'],16):int(r['end_exclusive'],16)for r in e['ranges']};covered=set();cases=steps=0;counts={hex(a):0 for a in bounds};partial=0
 def go(a,v,args=(),bounded=False):
  nonlocal cases,steps,partial
  v.r['ecx']=v.W;before={r:v.r[r]for r in['esp','ebp','ebx','esi','edi']};v.put(0x8004+4*len(args),0xfedcba98)
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  ends={pc for pc in vm.ins if a<=pc<bounds[a]and vm.ins[pc].startswith('ret')}
  if bounded:
   v.run(a,{0x1007a3f0});v.run(v.pc,set(vm.ins)-{v.pc});v.run(v.pc,{0x1007a3f0}|ends);assert v.pc==0x1007a3f0 and v.get(v.W+0x110)==0;partial+=1
  else:
   v.run(a,ends);assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004+4*len(args))==0xfedcba98
   ret=vm.ins[v.pc];assert ret==('ret 0x4'if args else'ret');v.r['esp']+=4+4*len(args);assert v.r['esp']==0x8004+4*len(args);covered.add(v.pc)
  cases+=1;steps+=v.steps+(not bounded);counts[hex(a)]+=1;covered.update(v.trace);return v
 # Signed band boundaries and independent old cached/model body values; four sound/model paths.
 for count,old,body,flip,rules,mh in itertools.product([-2147483648,-1,0,1,2,5,6,8,9,2147483647],[0,1,2,3,0xffffffff],[0,1,2,3,0xffffffff],[0,1],[0,1],[1.,float('nan')]):
  v=VM();v.put(v.P+0x1f08,count);v.put(v.W+0x1f8,old);v.put(v.V+0x114,body);v.put(v.W+0x204,flip,1);v.rulesresult=rules;v.put(v.V+0x1b4,vm.bits(mh));go(0x100792e0,v)
  band=0 if count<2 else 1 if count<=5 else 2 if count<=8 else 3
  assert v.get(v.W+0x128)==0 and v.get(v.W+0x1f8)==band and v.get(v.V+0x114)==band
  assert [x[0]for x in v.events]==(['body']if body!=band else[])+['rules']+(['emit']if math.isnan(mh)else[])+['deploy']
  assert v.events[-1]==('deploy',0x101adcf0,0x101bbb0c if rules else 0x101a9af4,6 if flip else 1,0x101a9b48,0,0)and v.r['eax']==v.deployresult
  if math.isnan(mh):assert v.events[-2][1:]==(0x92000,1,0x101bbae0 if flip else 0x101bbab4,0x3f800000,0x3f4ccccd,0,100)
 for word,mh,rr,dr in itertools.product([0x100,0x80000000,0xff],[0.,-1.,float('inf'),-float('inf')],[0,0x80000000,0xffffffff],[0,1,0xfedcba98]):
  v=VM();v.put(v.W+0x204,word);v.put(v.V+0x1b4,vm.bits(mh));v.rulesresult=rr;v.deployresult=dr;go(0x100792e0,v);assert v.events[-1][3]==(6 if word&255 else 1)and v.events[-1][2]==(0x101bbb0c if rr else 0x101a9af4)and v.r['eax']==dr;assert any(x[0]=='emit'for x in v.events)
 v=VM();v.put(0x10222ee4,0);go(0x100792e0,v);assert [x[0]for x in v.events]==['emit','deploy']and v.events[-1][2]==0x101a9af4
 v=VM();v.put(v.V+0x114,3)
 def bodyhook(q):q.put(0x10222ee4,0);q.put(q.W+0x160,q.P2);q.put(q.W+4,q.V2);q.put(q.V2+0x1b4,vm.bits(1));q.put(q.W+0x204,0xff,1)
 v.hooks['body']=bodyhook;go(0x100792e0,v);assert v.events==[('body',v.P,0),('deploy',0x101adcf0,0x101a9af4,6,0x101a9b48,0,0)]and v.get(v.V+0x114)==0
 v=VM();v.hooks['rules']=lambda q:(q.put(q.W+0x204,1,1),q.put(q.W+0x160,q.P2));v.hooks['emit']=lambda q:q.put(q.W+0x204,0,1);go(0x100792e0,v);assert v.events[-2][1]==0x93000 and v.events[-2][3]==0x101bbae0 and v.events[-1][3]==6
 # Caller flags left untouched, including output aliasing the receiver.
 for handle,pool,alias,flags in itertools.product([0,0x123,0xffffffff,0x80000000],[0,0x50000,0xfffffff0],[False,True],[0,0xffffffff,0x12345678]):
  v=VM();v.put(v.V,handle);v.put(v.G+0x98,pool);out=v.W if alias else v.OUT;v.put(out+0x24,flags);go(0x100798b0,v,[out]);assert[v.get(out+4*i)for i in range(11)]==[0,0,0,0xffffffff,0,0xffffffff,(handle+pool)&0xffffffff,0xffffffff,6,flags,1];assert v.r['eax']==1 and not v.events
  if not alias:assert v.get(out+44)==0xa5a5a5a5
 for count,flip,now in itertools.product([0,1,2,0xffffffff,0x80000000,0x80000001,0x7fffffff],[0,1,0x100,0xff],[0.,-1.,10.,2**24,float('nan'),float('inf'),-float('inf')]):
  v=VM();v.put(v.P+0x1f08,count);v.put(v.W+0x204,flip);v.put(v.G,vm.bits(now));v.put(v.W+0x78,0x12345678);go(0x10079920,v);decr=(count-1)&0xffffffff;expect=0 if decr&0x80000000 else decr
  assert v.get(v.P+0x1f08)==expect and v.events==[('anim',7 if flip&255 else 2,1,0,expect)]and v.r['eax']==v.P and v.get(v.W+0x78)==0x12345678
  value=v.get(v.P+0x308);expected=vm.bits(float(vm.value(vm.bits(now)))+.5);assert math.isnan(vm.value(value))if math.isnan(now)else value==expected
 v=VM();v.hooks['anim']=lambda q:(q.put(q.W+0x160,q.P2),q.put(0x10223188,q.G2));go(0x10079920,v);assert v.get(v.P+0x308)==0 and v.get(v.P2+0x308)==vm.bits(20.5)and v.r['eax']==v.P2
 first=[('model',0x101adcf0),('model',0x101bb9f4),('model',0x101a9af4)]+[('sound',a)for a in[0x101aed08,0x101aed38,0x101bba54,0x101bba84,0x101ade60,0x101bbab4,0x101bbae0]]
 for view,world,rulepresent,ruleres in itertools.product([0,0x123,0xffffffff],[0,0x234,0x80000000],[0,1],[0,1,0x80000000]):
  v=VM();v.put(v.W+0x16c,view);v.put(v.W+0x170,world);v.put(0x10222ee4,v.R if rulepresent else 0);v.rulesresult=ruleres;go(0x10079ea0,v)
  expect=first+([('pooled',view)]if view else[])+([('pooled',world)]if world else[])+([('rules',)]if rulepresent else[])+([('model',0x101bbb0c)]if rulepresent and ruleres else[])
  actual=[x if x[0]=='rules'else x[:2]for x in v.events];assert actual==expect
  for x in v.events:
   if x[0]=='pooled'and x[1]==world and world:assert x[2]==0x33334444
  expected=v.modelresult if rulepresent and ruleres else 0 if rulepresent or not world else v.modelresult;assert v.r['eax']==expected
 v=VM();v.put(v.W+0x16c,1);v.hooks['pooled']=lambda q:(q.put(q.W+0x170,2),q.put(0x10222ee4,0));go(0x10079ea0,v);assert [x[1]for x in v.events if x[0]=='pooled']==[1,2]
 v=VM();v.hooks['sound']=lambda q:q.put(q.W+0x16c,3);go(0x10079ea0,v);assert ('pooled',3,v.W)in v.events
 for custom,existing,override,pool in itertools.product([0,0x123,0xffffffff],[0,0x888],[0,0x999],[0,0x50000,0xfffffff0]):
  v=VM();v.put(v.W+0x170,custom);v.put(v.W+0x110,existing);v.put(v.W+0x174,override);v.put(v.G+0x98,pool);v.put(v.W+0x1f4,0x11223344);go(0x1007a360,v)
  assert v.events==[('precache',(0x101bb9e0-pool)&0xffffffff),('setmodel',0x90000,(pool+custom)&0xffffffff if custom else 0x101bb9f4,6),('fall',0xffffffff)]
  assert v.get(v.W+0x110)==(override or existing or ((0x101bba24-pool)&0xffffffff));assert v.get(v.W+0x10c)==(0x101bb9f4-pool)&0xffffffff and v.get(v.V+0x160)==99
  assert[v.get(v.W+o)for o in[0x168,0x1e4,0x1f4,0x158,0x15c]]==[6,0xffffffff,0x11223344,11,14]and v.r['eax']==v.G
 v=VM()
 def prec(q):q.put(q.W+0x170,0x234);q.put(q.W+4,q.V2)
 def fall(q):q.put(q.W+0x110,0x1234);q.put(q.W+0x174,0x5678);q.put(0x10223188,q.G2)
 v.hooks.update(precache=prec,fall=fall);go(0x1007a360,v);assert v.events[1:]==[('setmodel',0x91000,v.S+0x234,6),('fall',0xffffffff)];assert v.get(v.W+0x110)==0x5678 and v.get(v.W+0x10c)==(0x101bb9f4-0xfffffff0)&0xffffffff and v.get(v.V2+0x160)==99 and v.get(v.V+0x160)==0
 v=VM();v.put(v.G+0x98,0x101bba24);v.put(v.W+0x174,123);go(0x1007a360,v,bounded=True)
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),per_body_cases=counts,bounded_loop_cases=partial,primary_bodies=5,primary_bytes=1231,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
