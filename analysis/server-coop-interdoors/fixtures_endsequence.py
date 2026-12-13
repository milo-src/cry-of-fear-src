"""PASS273 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('door_end273_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1004ad10:0x1004b0db}
TABLES={}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0]
 sections=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 vm.ins.clear();vm.nextpc.clear();hashes={}
 for a,end in BOUNDS.items():
  hashes[f'{a:08x}']=hashlib.sha256(raw(a,end-a)).hexdigest()
  file=P/f'{a:08x}.asm';asm=file.read_text('utf8')if file.exists()else subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):vm.ins[int(fs[0][:-1],16)]=' '.join(fs[2].split())
  assert pos==end
  order=sorted(pc for pc in vm.ins if a<=pc<end);vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 for a,items in TABLES.items():assert raw(a,4*len(items))==struct.pack('<'+'I'*len(items),*items)
 return hashes


class VM(vm.VM):
 M,V,V2,P,PV,PV2,T,TV,TV2,O,U,MT,PT,G,S=0x30000,0x31000,0x32000,0x40000,0x44000,0x45000,0x50000,0x51000,0x52000,0x60000,0x61000,0x71000,0x72000,0x73000,0x74000
 def __init__(self,path='dest',failure='',temporary=True,gates=(1,1),sound=True,output=True,music=True,loop=0,fade=0xbf800000,mutation=''):
  super().__init__();self.path=path;self.failure=failure;self.gates=list(gates);self.mutation=mutation;self.predicates=0
  for a,n in [(self.M,0x200),(self.V,0x300),(self.V2,0x300),(self.P,0x2600),(self.PV,0x300),(self.PV2,0x300),(self.T,0x100),(self.TV,0x300),(self.TV2,0x300),(self.O,0x100),(self.U,8)]:
   for i in range(n):self.put(a+i,0,1)
  self.r['ecx']=self.M;self.put(self.M,self.MT);self.put(self.MT+8,0x770008);self.put(self.P,self.PT);self.put(self.PT+0xd0,0x7700d0)
  self.put(self.M+4,self.V);self.put(self.P+4,self.PV);self.put(self.T+4,self.TV);self.put(self.O+0x7c,self.U if failure!='user'else 0);self.put(self.U+4,self.PV)
  self.put(self.M+0x10c,0x66000 if temporary else 0);self.put(self.M+0x110,0x300 if music else 0);self.put(self.M+0x120,0x400 if output else 0);self.put(self.M+0x130,fade)
  for v in [self.V,self.V2]:
   self.put(v+0x19c,self.O if failure!='owner'else 0);self.put(v+0x1cc,0x100 if path else 0);self.put(v+0x1f0,0x200 if sound else 0);self.put(v+0x1a4,loop)
  self.put(0x10223188,self.G);self.put(self.G+0x98,self.S);self.put(0x1022303c,0x77003c);self.put(0x101a1390,vm.bits(1));self.put(0x101a13d0,vm.bits(-1))
  for offset,t in [(0,'default'),(0x100,path),(0x200,'door.wav'),(0x300,'door.mp3'),(0x400,'exit')]:self.text(self.S+offset,t)
  for addr,t in [(0x101b0ccc,'No PLAYER!\n'),(0x101b0cd8,'closegame1'),(0x101b0ce4,'End of apartment demo chapter!'),(0x101b0d04,'closegame2'),(0x101b0d10,'End of city demo chapter!'),(0x101b0d2c,'closegame3'),(0x101b0d38,'End of subway demo chapter!'),(0x101b0d54,'closegame4'),(0x101b0d60,'End of forest demo chapter!'),(0x101b0dd8,'No TARGET!\n'),(0x101b0de4,'No USER!\n')]:self.text(addr,t)
  for j,x in enumerate([10.,20.,30.]):self.put(self.TV+8+4*j,vm.bits(x));self.put(self.TV2+8+4*j,vm.bits(x+100));self.put(self.TV+0x50+4*j,vm.bits(x+1));self.put(self.TV2+0x50+4*j,vm.bits(x+101));self.put(0x10222f34+4*j,vm.bits(x-3))
  for pv in [self.PV,self.PV2]:self.put(pv+0xe4,vm.bits(-36));self.put(pv+0x1a8,0xffffffff);self.put(pv+0x20c,0x88000)
  self.put(self.P+0x1ea4,1,1);self.put(self.P+0x2500,0xffffffff);self.put(0x8004,0xabcdef98)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop}
  while pc not in stops:
   text=vm.ins[pc];op,_,tail=text.partition(' ')
   if op=='movq':
    self.steps+=1;self.trace.append(pc);a,b=tail.split(',');self.wr(a,self.rd(b));pc=vm.nextpc[pc]
   else:super().run(pc,(set(vm.ins)-{pc})|stops);pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  result=0x11223344;clean=0
  if target==0x10119900:
   self.events.append(('remove',arg(0)));assert arg(0)==0x66000
   if self.mutation=='remove':self.put(self.M+0x10c,0x66004)
  elif target==0x100125e0:
   assert arg(0)==self.PV;self.events.append(('factory',arg(0)));result=0 if self.failure=='player'else self.P
  elif target==0x77003c:
   assert arg(0)==1;self.events.append(('alert',self.string(arg(1))))
   if self.mutation=='alert':self.put(self.M+4,self.V2)
  elif target==0x1000aba0:
   self.events.append(('equals',arg(0),self.string(arg(1))));result=int(self.string(arg(0))==self.string(arg(1)))
   if self.mutation=='comparison':self.put(self.V+0x1cc,0)
  elif target==0x10119810:
   assert [arg(0),arg(2),arg(3)]==[self.P,2,0];self.events.append(('profont',self.string(arg(1))))
  elif target==0x770008:
   assert self.r['ecx']==self.M and arg(0)==vm.bits(2);self.events.append(('schedule',arg(0)));clean=4
   if self.mutation=='schedule':self.put(self.M+0x78,0x1234)
  elif target==0x100ea600:
   assert self.r['ecx']==self.P and arg(0)==vm.bits(1) and self.get(self.M+0x78)==0x1004ace0;self.events.append(('stopmusic',arg(0)));clean=4
  elif target==0x10118590:
   assert arg(0)==0 and arg(1)==self.S+(0x100 if self.path else 0);self.events.append(('lookup',arg(0),arg(1)));result=0 if self.failure=='target'else self.T
  elif target==0x7700d0:
   assert self.r['ecx']==self.P;self.predicates+=1;result=self.gates[self.predicates-1];self.events.append(('isplayer',result))
   if self.mutation=='first'and self.predicates==1:self.put(self.TV+0x10,vm.bits(900));self.put(self.P+4,self.PV2);self.put(self.PV2+0xe4,vm.bits(-18))
   if self.mutation=='second'and self.predicates==2:self.put(self.T+4,self.TV2);self.put(self.P+4,self.PV2)
  elif target==0x10119fe0:
   assert arg(0)==self.P;vec=tuple(self.get(arg(1)+4*j)for j in range(3));self.events.append(('origin',vec))
   if self.mutation=='origin':self.put(self.T+4,self.TV2);self.put(self.P+4,self.PV2)
  elif target==0x100fc9f0:
   args=tuple(arg(i)for i in range(7));assert args==(0x88000,0,self.S+0x200,vm.bits(1),vm.bits(.8),0,100);self.events.append(('sound',args))
  elif target==0x10119c00:
   assert [arg(i)for i in [0,2,3,4,5]]==[self.P,vm.bits(.5),0,255,0];assert tuple(self.get(arg(1)+4*j)for j in range(3))==(0,0,0);self.events.append(('fade',))
  elif target==0x100deff0:
   assert self.r['ecx']==self.P and arg(0)==1;self.events.append(('control',));clean=4
  elif target==0x10101ff0:
   assert tuple(arg(i)for i in range(5))==(self.S+0x400,self.M,self.M,3,0);self.events.append(('fire',))
   if self.mutation=='fire':self.put(self.M+0x110,0x301);self.put(self.M+0x130,vm.bits(9));self.put(self.M+4,self.V2);self.put(self.V2+0x1a4,2)
  elif target==0x100ea5c0:
   assert self.r['ecx']==self.P;self.events.append(('music',tuple(arg(i)for i in range(3))));clean=12
   if self.mutation=='music':self.put(self.M+4,self.V2)
  else:raise AssertionError(('unmodeled external',hex(target)))
  self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd;self.r['esp']+=clean

def run():
 hashes=prepare();cases=steps=0;covered=set()
 returns={a for a,t in vm.ins.items()if t=='ret'}
 def go(v):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1004ad10,returns)
  assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004)==0xabcdef98
  v.return_ip=v.get(v.r['esp']);v.r['esp']+=4;assert v.return_ip==0xdeadbeef and v.r['esp']==0x8004 and v.get(v.r['esp'])==0xabcdef98
  assert v.get(v.M+0x10c)==0;cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 for failure,temp,mutation in itertools.product(['owner','user','player','target'],[False,True],['','alert','remove']):
  v=go(VM(failure=failure,temporary=temp,mutation=mutation));assert ('alert',{'user':'No USER!\n','player':'No PLAYER!\n','target':'No TARGET!\n'}.get(failure))in v.events if failure!='owner'else not any(e[0]=='alert'for e in v.events)
  assert v.get(v.get(v.M+4)+0x19c)==(0 if failure in ['owner','user']else v.O)
 for chapter,temp,mutation in itertools.product(range(1,5),[False,True],['','schedule','comparison']):
  v=go(VM(path=f'closegame{chapter}',temporary=temp,mutation=mutation));assert sum(e[0]=='equals'for e in v.events)==chapter;assert v.events[-3:]==[('profont',f"End of {['apartment','city','subway','forest'][chapter-1]} demo chapter!"),('schedule',vm.bits(2)),('stopmusic',vm.bits(1))];assert v.get(v.V+0x19c)==v.O
 for first,second,loop,fade in itertools.product([0,1,0x80000000],[0,2], [0,1,2,3,0x80000000], [0xbf800000,0xbf800001,0xbf7fffff,0,0x80000000,0x3f800000,0x7f800000,0xff800000,0x7fc01234,0x7f801234]):
  v=go(VM(gates=(first,second),loop=loop,fade=fade));expected=vm.bits(67 if first else 31)
  assert [e[0]for e in v.events]==['remove','factory','equals','equals','equals','equals','lookup','isplayer','origin','isplayer','sound','fade','control','fire','music']
  assert tuple(v.get(v.P+0x618+4*j)for j in range(3))==(vm.bits(10),vm.bits(20),expected)
  assert tuple(v.get(v.PV+0x20+4*j)for j in range(3))==tuple(vm.bits(x)for x in [7,17,27])
  assert tuple(v.get(v.PV+0x74+4*j)for j in range(3))==(tuple(vm.bits(x)for x in [11,21,31])if second else(0,0,0))
  assert v.get(v.PV+0xa0)==1 and v.get(v.PV+0x1a8)==0xfffffd7f and v.get(v.P+0x2500)==0xfffffff6 and v.get(v.P+0x1ea4,1)==0
  assert v.events[-1]==('music',(0x300,int(bool(loop&2)),0 if fade==0xbf800000 else fade));assert v.get(v.V+0x19c)==0
 for path,sound,output,music in itertools.product(['','Closegame1','closegame1x'],[False,True],[False,True],[False,True]):
  v=go(VM(path=path,sound=sound,output=output,music=music));assert any(e[0]=='sound'for e in v.events)==sound;assert any(e[0]=='fire'for e in v.events)==output;assert any(e[0]=='music'for e in v.events)==music;assert v.get(v.V+0x19c)==0
 for mutation in ['first','second','origin','fire','music','comparison','remove']:
  v=go(VM(mutation=mutation));assert v.get(v.get(v.M+4)+0x19c)==0
  if mutation=='first':assert v.get(v.P+0x620)==vm.bits(49)
  if mutation in ['second','origin']:assert tuple(v.get(v.PV2+0x74+4*j)for j in range(3))==tuple(vm.bits(x)for x in [111,121,131])
  if mutation=='fire':assert v.events[-1]==('music',(0x301,1,vm.bits(9))) and v.get(v.V+0x19c)==v.O
  if mutation=='music':assert v.get(v.V+0x19c)==v.O
 gaps=sorted(set(vm.ins)-covered);assert not gaps,[hex(a)for a in gaps]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),primary_bodies=1,primary_bytes=971,body_sha256=hashes,limits='Bounded original instructions; external removal, player factory, string comparator, lookup, scheduler, predicates, SetOrigin, sound, fade, control, FireTargets and music queues mocked. FP default rounding with masked NaN modeled; no actual engine/network/lifetime effects, MXCSR exception mode or whole-game equivalence. DLL never loaded/executed.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
