"""PASS284 static revolver controls instruction fixtures; target is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('revolver_controls_vm',VM_PATH)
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
 W,V,VT,G,G2,P,P2,P3,P4=0x30000,0x31000,0x32000,0x33000,0x34000,0x40000,0x44000,0x48000,0x4c000
 def __init__(self):
  super().__init__();self.r['ecx']=self.W;self.hooks={};self.rng=[12,0];self.vector=(7.,8.,9.);self.result=0xabc123ef
  for off in [0x78,0x128,0x140,0x144,0x148,0x178,0x1b0,0x1c8,0x1cc,0x1d0,0x1d4,0x1d8,0x1dc,0x1e4,0x1f8,0x1fc,0x200]:self.put(self.W+off,0)
  self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.W+0x160,self.P);self.put(self.VT+8,0x770008);self.put(self.VT+0x198,0x770198);self.put(self.VT+0x190,0x770190);self.put(self.VT+0x17c,0x10065a90);self.put(0x10223188,self.G);self.put(0x102230b0,0x7700b0)
  self.put(self.G,vm.bits(10));self.put(self.G2,vm.bits(50));self.put(self.G+0x98,0x50000);self.put(self.G2+0x98,0xfffffff0)
  for i,x in enumerate([1.,2.,3.,4.,5.,6.,7.,8.,9.]):self.put(self.G+0x28+4*i,vm.bits(x))
  for p in [self.P,self.P2,self.P3,self.P4]:
   self.put(p,p+0x800);self.put(p+4,p+0x1000);self.put(p+0x800+8,0x770008);self.put(p+0x800+0x6c,0x77006c);self.put(p+0x800+0x104,0x770104);self.put(p+0x78,0x11223344);self.put(p+0x308,0);self.put(p+0x21f0,vm.bits(10));self.put(p+0x1000+0x164,vm.bits(100));self.put(p+0x1000+0x260,vm.bits(10));self.put(p+0x1000+0x20c,p+0x1800)
  for off,x in [(8,10),(12,20),(16,30),(0x178,1),(0x17c,2),(0x180,3),(0x54,45)]:self.put(self.V+off,vm.bits(x))
  for a,x in [(0x101a1f00,60),(0x101a1f28,200),(0x101ab670,40),(0x101a22b8,45),(0x101a1ef4,30),(0x101a1390,1),(0x101a1ee0,10)]:self.put(a,vm.bits(x))
  self.put(0x101a1e18,vm.doublebits(.25),8);self.put(0x101a1e48,vm.doublebits(.5),8);self.put(0x101ae0b0,vm.doublebits(.83),8);self.put(self.V+0x114,99);
  for i,t in enumerate([0x10065500,0x10065515,0x1006552a,0x1006553f,0x10065554]):self.put(0x10065640+4*i,t)
  for p in [self.P,self.P2,self.P3,self.P4]:self.put(p+0x21ea,0,1);self.put(p+0x1000+0x294,vm.bits(99));self.put(p+0x4f4,0)
  self.put(0x8004,0x12345678)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);cx=self.r['ecx'];result=self.result
  if target==0x770008:
   name='schedule';self.events.append((name,cx,arg(0),self.get(cx+0x78)));self.r['esp']+=4
  elif target==0x770198:
   name='anim';self.events.append((name,cx,arg(0),arg(1),arg(2),self.get(self.W+0x78)));self.r['esp']+=12
  elif target==0x100ea240:
   name='named';self.events.append((name,cx,arg(0),arg(1)));self.r['esp']+=8
  elif target==0x7700b0:
   name='random';self.events.append((name,arg(0),arg(1),self.get(self.W+0x148)));result=self.rng.pop(0)
  elif target==0x10119de0:
   name='shake';self.events.append((name,*[arg(i)for i in range(5)]))
  elif target==0x10119c00:
   name='fade';self.events.append((name,arg(0),tuple(self.get(arg(1)+4*i)for i in range(3)),*[arg(i)for i in range(2,6)],self.get(self.W+0x78),self.get(self.W+0x148),self.get(self.W+0x140)))
  elif target==0x100f3d90:
   name='hint';self.events.append((name,cx,arg(0),arg(1)));self.r['esp']+=8
  elif target==0x100fc9f0:
   name='sound';self.events.append((name,*[arg(i)for i in range(7)]))
  elif target==0x77006c:
   name='killed';self.events.append((name,cx,arg(0),arg(1),self.get(self.get(cx+4)+0x164)));self.r['esp']+=8
  elif target==0x770104:
   name='position';self.events.append((name,cx,arg(1),arg(2),arg(3),arg(4),arg(5)))
   # One hidden result pointer belongs to this call; five following DWORD are staged PlaySFX arguments.
   assert arg(0)==self.r['esp']+4
   for i,x in enumerate(self.vector):self.put(arg(0)+4*i,vm.bits(x))
   self.r['esp']+=4
  elif target==0x10116a40:
   name='playsfx';self.events.append((name,*[arg(i)for i in range(8)]))
  elif target==0x770190:name='empty';self.events.append((name,cx));result=0
  else:raise AssertionError(('unmodeled',hex(target)))
  if name in self.hooks:self.hooks[name](self)
  self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=vm.nextpc[pc]
   if op in ['cvtpd2ps','addsd','jae','shufps','movups']:
    self.trace.append(pc);self.steps+=1
    if op=='shufps':
     assert tail=='xmm0,xmm0,0x0';low=self.r['xmm0']&0xffffffff;self.r['xmm0']=sum(low<<(32*i)for i in range(4))
    elif op=='movups':
     assert ps[0].startswith('XMMWORD PTR');self.put(self.address(ps[0]),self.r[ps[1]],16)
    elif op=='jae':nxt=int(tail,16)if not self.c else nxt
    elif op=='addsd':self.wr(ps[0],vm.doublebits(vm.doublevalue(self.rd(ps[0]))+vm.doublevalue(self.rd(ps[1]))))
    else:self.wr(ps[0],vm.bits(vm.doublevalue(self.rd(ps[1]))))
   else:
    candidates={nxt}
    if op.startswith('j'):
     if tail.startswith('0x'):candidates.add(int(tail,16))
     elif op=='jmp':candidates.add(self.rd(tail))
    super().run(pc,candidates);nxt=self.pc
   pc=nxt
  self.pc=pc;return self

def run():
 data=prepare();cases=steps=0;covered=set();ends={pc for pc,t in vm.ins.items()if t=='ret'};per={}
 def go(v,start):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(start,ends)
  assert before=={r:v.r[r]for r in before};retpc=v.pc;assert vm.ins[retpc]=='ret';v.pc=v.get(v.r['esp']);v.r['esp']+=4;assert v.pc==0xdeadbeef and v.r['esp']==0x8004 and v.get(0x8004)==0x12345678
  cases+=1;steps+=v.steps+1;covered.update(v.trace);covered.add(retpc);per[hex(start)]=per.get(hex(start),0)+1
 def fcheck(actual,expect):assert actual==vm.bits(expect)or(math.isnan(vm.value(actual))and math.isnan(expect)),(hex(actual),expect)
 f=vm.f32;mul=lambda a,b:f(f(a)*f(b));add=lambda a,b:f(f(a)+f(b))
 # Every signed reserve/clip edge, unsigned switch default and exact mixed-width flag stores.
 for clip,reserve,want,now in itertools.product([0,1,2,3,4,5,6,0xffffffff,0x80000000,0x7fffffff],[0,1,0xffffffff,0x80000000],[0,1],[10.,16777216.,float('nan')]):
  v=VM();v.put(v.W+0x1e4,clip);v.put(v.W+0x1dc,2);v.put(v.P+0x2548,reserve);v.put(v.W+0x1fc,0x66770001|(want<<8));v.put(v.W+0x128,55);v.put(v.W+0x78,0x10065430);v.put(v.G,vm.bits(now));v.put(v.W+0x200,vm.bits(-99));go(v,0x10065430)
  signedclip=vm.signed(clip);early=vm.signed(reserve)<=0 or (want!=0 and signedclip>0)
  if early:
   assert [e[0]for e in v.events]==['anim','named','schedule'];assert v.events[0][2:5]==(10,1,0);assert v.events[1]==('named',v.P,0x101b72fc,0);assert v.events[2]==('schedule',v.W,0x3e99999a,0x10065760)
   assert v.get(v.W+0x1fc)==0x66770000 and v.get(v.W+0x128)==0 and v.get(v.W+0x78)==0x10065760;deadline=add(now,1);assert v.r['eax']==v.G
  else:
   expected=(['anim']if 0<=signedclip<=4 else[])+['named']+(['schedule']if signedclip<5 else['anim','named']);assert [e[0]for e in v.events]==expected
   if 0<=signedclip<=4:assert v.events[0][2:5]==(clip+5,1,0)and v.get(v.V+0x114)==clip+1
   else:assert v.get(v.V+0x114)==99
   named=[e for e in v.events if e[0]=='named'];assert named[0]==('named',v.P,0x101b7310,0)
   fcheck(v.get(v.P+0x4f4),add(now,1));deadline=vm.f32(vm.value(vm.bits(now))+.83)
   if signedclip<5:
    assert v.get(v.W+0x1fe,1)==1 and v.get(v.W+0x1fc,2)==1|(want<<8);fcheck(v.get(v.W+0x200),vm.f32(vm.value(vm.bits(now))+.5));assert v.get(v.W+0x128)==55 and v.events[-1]==('schedule',v.W,0x3f547ae1,0x10065430)and v.r['eax']==v.result
   else:
    assert v.get(v.W+0x1fc)==0x66770000 and v.get(v.W+0x200)==vm.bits(-99);assert v.events[-2][2:5]==(10,1,0)and named[-1]==('named',v.P,0x101b72fc,0);assert v.get(v.W+0x78)==v.get(v.W+0x128)==0 and v.r['eax']==v.G
  for off in [0x1cc,0x1d0,0x1d4,0x1d8]:fcheck(v.get(v.W+off),deadline)
  assert v.get(v.P+0x2548)==reserve and v.get(v.W+0x1e4)==clip
 # A callback changes the late clip decision, owner and time: initial cylinder animation remains cached.
 for initial,late in [(0,5),(5,0),(0,0xffffffff)]:
  v=VM();v.put(v.W+0x1dc,0);v.put(v.P+0x2540,1);v.put(v.W+0x1e4,initial);v.put(v.W+0x78,0x10065430)
  def named(q):
   if q.events[-1][2]==0x101b7310:q.put(q.W+0x1e4,late);q.put(q.W+0x160,q.P2);q.put(0x10223188,q.G2)
  v.hooks['named']=named;go(v,0x10065430);assert v.get(v.P2+0x4f4)==vm.bits(51)and v.get(v.P+0x4f4)==0
  assert [e[0]for e in v.events]==(['anim']if initial==0 else[])+['named']+(['schedule']if vm.signed(late)<5 else['anim','named'])
  assert v.get(v.W+0x200)==(vm.bits(10.5)if initial==0 else 0);assert v.get(v.W+0x1cc)==vm.bits(50+.83)
 # Early stop sets Think before scheduling; scheduler mutation is retained and timers use fresh global.
 v=VM();v.put(v.W+0x1dc,0);v.put(v.P+0x2540,0);v.hooks['schedule']=lambda q:(q.put(q.W+0x78,0xdead1234),q.put(0x10223188,q.G2));go(v,0x10065430);assert v.events[-1][-1]==0x10065760 and v.get(v.W+0x78)==0xdead1234 and v.get(v.W+0x1cc)==vm.bits(51)
 for infinite in [0,1,128,255]:
  v=VM();v.put(v.P+0x21ea,infinite,1);v.put(v.W+0x1f8,123);v.put(v.W+0x78,55);go(v,0x10065660)
  assert v.get(v.W+0x1f8)==(123 if infinite else 0)and v.get(v.P+0x1000+0x294)==(vm.bits(99)if infinite else 0);assert v.events==[('schedule',v.W,0x3fa66666,0x10065430)]and v.r['eax']==v.result
 # Byte guard: adjacent high byte does not enable InfiniteAmmo; no scheduler on SetCylinder.
 for clip,infinite in itertools.product([0,1,4,5,6,0xffffffff,0x80000000,0x7fffffff,0x10000001],[0,1,128,255]):
  v=VM();v.put(v.W+0x1e4,clip);v.put(v.W+0x1f8,123);v.put(v.P+0x21ea,infinite|(0xff<<8),2);v.r['eax']=0xaabbccdd;go(v,0x10065760)
  rotated=(clip*72)&0xffffffff;assert not v.events
  if infinite:assert v.get(v.W+0x1f8)==123 and v.get(v.P+0x1000+0x294)==vm.bits(99)and v.r['eax']==0xaabbccdd
  else:assert v.get(v.W+0x1f8)==rotated and v.get(v.P+0x1000+0x294)==vm.bits(float(vm.signed(rotated)))and v.r['eax']==v.P+0x1000
 # Revolver melee deliberately has NO stamina gate and requests named animation before weapon sequence20.
 for primary,secondary,stamina,block in itertools.product([0.,10.,11.,float('nan')],[0.,10.,11.,float('nan')],[-1.,0.,float('nan')],['none','sprint','state','byte','highbyte']):
  v=VM();v.put(v.W+0x1cc,vm.bits(primary));v.put(v.W+0x1d0,vm.bits(secondary));v.put(v.P+0x21f0,vm.bits(stamina))
  if block=='sprint':v.put(v.W+0x128,0x100)
  if block=='state':v.put(v.W+0x140,0x100)
  if block=='byte':v.put(v.W+0x178,1)
  if block=='highbyte':v.put(v.W+0x178,0x100)
  go(v,0x100656a0);accepted=not(primary>10 or secondary>10 or block in['sprint','state','byte'])
  if not accepted:assert not v.events and v.get(v.P+0x78)==0x11223344
  else:
   assert [e[0]for e in v.events]==['schedule','named','anim'];assert v.events[0]==('schedule',v.P,0x3e99999a,0x11223344);assert v.get(v.P+0x78)==0x100f9790
   assert v.events[1]==('named',v.P,0x101af184,0)and v.events[2][2:5]==(20,1,0);assert all(v.get(v.W+off)==vm.bits(11)for off in [0x1cc,0x1d0,0x1d8]);assert v.get(v.P+0x21f0)==vm.bits(stamina)
 v=VM();v.hooks['schedule']=lambda q:q.put(q.W+0x160,q.P2);v.hooks['named']=lambda q:q.put(q.W+0x160,q.P3);v.hooks['anim']=lambda q:q.put(0x10223188,q.G2);go(v,0x100656a0);assert v.get(v.P2+0x78)==0x100f9790 and v.get(v.P+0x78)==0x11223344 and v.events[1][1]==v.P2 and v.get(v.W+0x1cc)==vm.bits(51)
 for need,soundchoice,mut in itertools.product([0,10,15,0xffffffff],[-1,0,1,2,3],[False,True]):
  v=VM();v.rng=[need,soundchoice];v.put(v.W+0x78,0x9999);v.put(v.W+0x148,0x8888);v.put(v.W+0x140,0x7777)
  if mut:
   v.hooks['anim']=lambda q:q.put(q.W+0x160,q.P2)
   v.hooks['shake']=lambda q:q.put(q.W+0x160,q.P3)
   v.hooks['fade']=lambda q:(q.put(q.W+0x160,q.P4),q.put(0x10223188,q.G2))
  go(v,0x10065910);assert [e[0]for e in v.events]==['schedule','anim','random','shake','fade','hint','random']+(['sound']if soundchoice in[0,1,2]else[])
  assert v.events[0]==('schedule',v.W,vm.bits(4),0x9999);assert v.events[1][2:]==(21,1,0,0x10065b80);assert v.events[2]==('random',10,15,0)
  assert v.events[3]==('shake',(v.P2 if mut else v.P)+0x1008,vm.bits(12),vm.bits(100),vm.bits(2),vm.bits(1000))
  fade=v.events[4];assert fade[1:7]==(v.P3 if mut else v.P,(vm.bits(255),0,0),vm.bits(2),0,125,0)
  assert v.events[5]==('hint',v.P4 if mut else v.P,(0x101aeab4-(0xfffffff0 if mut else 0x50000))&0xffffffff,0)
  assert v.get(v.W+0x144)==need and v.get(v.W+0x148)==0 and v.get(v.W+0x140)==0x7777;assert v.get((v.P4 if mut else v.P)+0x1000+0x260)==vm.bits(10)
  if soundchoice in[0,1,2]:assert v.events[-1]==('sound',(v.P4 if mut else v.P)+0x1800,2,[0x101aeabc,0x101aeae4,0x101aeb0c][soundchoice],vm.bits(1),vm.bits(.8),0,100)and v.r['eax']==v.result
  else:assert v.r['eax']==(soundchoice-2)&0xffffffff
 for value,now,mut in itertools.product([0.,10.,9.999,float('nan'),float('inf')],[-1.,10.,16777216.,float('nan'),float('inf')],[False,True]):
  v=VM();v.put(v.W+0x78,99);v.put(v.W+0x148,33);v.put(v.W+0x140,44);v.put(v.G,vm.bits(now));v.put(v.G2,vm.bits(now));v.put(v.P+0x1000+0x260,vm.bits(value));v.put(v.P2+0x1000+0x260,vm.bits(value))
  if mut:v.hooks['fade']=lambda q:q.put(q.W+0x160,q.P2);v.hooks['anim']=lambda q:(q.put(q.W+0x160,q.P3),q.put(0x10223188,q.G2))
  go(v,0x10065a90);assert [e[0]for e in v.events]==['fade','anim'];assert v.events[0][1:]==(v.P,(vm.bits(128),)*3,vm.bits(.5),0,255,0,0,0,0)
  owner=v.P2 if mut else v.P;assert v.get(owner+0x1000+0x260)==(0 if value==10 else vm.bits(value));assert v.events[1][2:5]==(1,1,0)
  for off in [0x1cc,0x1d0,0x1d8]:fcheck(v.get(v.W+off),add(now,1))
  fcheck(v.get((v.P3 if mut else v.P)+0x308),add(now,1));assert v.get(v.W+0x78)==v.get(v.W+0x140)==v.get(v.W+0x148)==0
 for clip,mut in itertools.product([0,1,0xffffffff,0x80000000],[False,True]):
  v=VM();v.put(v.W+0x1e4,clip)
  if clip:
   # Stack locals intentionally get concrete poison to verify only the hidden-output pointer is consumed.
   for a in range(0x7fd0,0x8000,4):v.put(a,0xcccccccc)
   if mut:v.hooks['killed']=lambda q:q.put(q.W+0x160,q.P2);v.hooks['position']=lambda q:q.put(q.W+0x160,q.P3)
   go(v,0x10065b80);assert v.events[0]==('killed',v.P,v.P+0x1000,1,0);assert v.events[1][1]==(v.P2 if mut else v.P)
   source=v.P2 if mut else v.P;assert v.events[-1]==('playsfx',0x101adeac,0,1,*[vm.bits(x)for x in v.vector],source,1);assert v.get(v.W+0x1e4)==clip and v.r['eax']==v.result
  else:
   if mut:v.hooks['empty']=lambda q:q.put(0x10223188,q.G2)
   go(v,0x10065b80);assert [e[0]for e in v.events]==['empty','fade','anim'];assert 0x10065c04 in v.trace and 0x10065a90 in v.trace;assert v.get(v.W+0x1b0)==vm.bits((50 if mut else 10)+.25)
 return dict(cases=cases,steps=steps,primary_bodies=7,primary_bytes=1567,covered_instructions=len(covered),total_instructions=len(vm.ins),uncovered=[hex(x)for x in sorted(set(vm.ins)-covered)],per_body_cases=per,target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))

