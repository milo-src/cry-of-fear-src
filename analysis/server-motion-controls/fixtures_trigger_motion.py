"""PASS270 TriggerMotion instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('trigger_motion_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10114a20:0x1011546e}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 vm.ins.clear();vm.nextpc.clear();hashes={}
 for a,end in BOUNDS.items():
  hashes[f'{a:08x}']=hashlib.sha256(raw(a,end-a)).hexdigest()
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==end
  order=sorted(pc for pc in vm.ins if a<=pc<end);vm.nextpc.update(dict(zip(order,order[1:]+[end])))

 global SUPPORT
 SUPPORT={0x10115470:raw(0x10115470,16),0x101a13e0:raw(0x101a13e0,16)}
 assert SUPPORT[0x10115470].hex()=='e34e11106a4f1110145011104b511110'
 assert SUPPORT[0x101a13e0].hex()=='00000080000000800000008000000080'
 return hashes

class VM(vm.VM):
 M,T,V,N,G,S,C=0x30000,0x31000,0x40000,0x41000,0x50000,0x60000,0x70000
 IDS={0xdc:0x10,0xe4:0x20,0xec:0x30,0xf4:0x40}
 Q={0x10:(2.,4.,6.),0x20:(3.,6.,9.),0x30:(5.,10.,15.),0:(11.,12.,13.)}
 def __init__(self,modes=(2,3,4,2),debug=False,context=True,target=True,mutation=''):
  super().__init__();self.mutation=mutation;self.target=target
  self.r['ecx']=self.M;self.put(self.M+4,0x42000);self.put(0x42000+0x1a4,int(debug));self.put(0x42000+0x1cc,0x80)
  self.put(self.T+4,self.V);self.put(0x10223188,self.G);self.put(self.G+0x98,self.S);self.put(0x1022303c,0x770061)
  for field,off in self.IDS.items():self.put(self.M+field,off)
  for field,mode in zip([0xe0,0xe8,0xf0,0xf8],modes):self.put(self.M+field,mode)
  for pev in [self.V,self.N]:
   self.put(pev,0x100);self.put(pev+0x1d0,0x200);self.put(pev+0x1a8,0x3ff)
   for off,vec in [(8,(10.,20.,30.)),(0x50,(40.,50.,60.)),(0x20,(3.,4.,0.)),(0x5c,(70.,80.,90.))]:self.vector(pev+off,vec)
  for i,val in enumerate([self.C if context else 0,0xaaaaaaaa,0xbbbbbbbb,0x7fc00000,0x12345678]):self.put(0x8004+4*i,val)
  for addr,data in SUPPORT.items():
   for i,x in enumerate(data):self.put(addr+i,x,1)
 def vector(self,a,x):
  for i,v in enumerate(x):self.put(a+i*4,vm.bits(v))
 def vec(self,a):return tuple(vm.value(self.get(a+4*i))for i in range(3))
 def wr(self,x,v):
  if x.startswith('xmm'):self.r[x]=v&((1<<128)-1)
  else:super().wr(x,v)
 def width(self,x):return 128 if x.startswith('XMMWORD PTR')else super().width(x)
 def run(self,pc,stop):
  allpcs=set(vm.ins)
  while pc!=stop:
   t=vm.ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',')
   if op=='ucomisd':
    self.trace.append(pc);self.steps+=1;x,y=[vm.doublevalue(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y)
    self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False;pc=vm.nextpc[pc]
   elif op=='sqrtsd':
    self.trace.append(pc);self.steps+=1;x=vm.doublevalue(self.rd(ps[1]));assert x>=0 or math.isnan(x)
    self.wr(ps[0],vm.doublebits(math.sqrt(x)));pc=vm.nextpc[pc]
   elif op in('movq','movsd','unpcklps'):
    self.trace.append(pc);self.steps+=1
    if op=='unpcklps':
     x,y=self.rd(ps[0]),self.rd(ps[1]);value=(x&0xffffffff)|((y&0xffffffff)<<32)|(((x>>32)&0xffffffff)<<64)|(((y>>32)&0xffffffff)<<96)
    else:value=self.rd(ps[1])&((1<<64)-1)
    self.wr(ps[0],value);pc=vm.nextpc[pc]
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x10118500:
   self.events.append(('lookup',arg(0),arg(1),arg(2)));self.r['eax']=self.T if self.target else 0
   if self.mutation=='lookup_context_zero':self.put(0x8004,0)
  elif target in(0x100b8110,0x100b8240):
   out,owner,context,name=[arg(i)for i in range(4)];assert owner==self.M and context==self.get(0x8004)
   label='P'if target==0x100b8110 else'Q';self.events.append((label,name-self.S))
   vec=tuple(x*10 for x in self.Q[name-self.S])if label=='P'else self.Q[name-self.S]
   self.vector(out,vec);self.r['eax']=out
   if self.mutation=='resolver_pev':self.put(self.T+4,self.N);self.vector(self.N+8,(100.,200.,300.))
  elif target==0x1011a590:
   out,name=arg(0),arg(1);self.events.append(('parse',name-self.S));self.vector(out,(7.,8.,9.));self.r['eax']=0xcccc
  elif target==0x1011a8d0:
   out,source=arg(0),arg(1);v=self.vec(source);self.events.append(('angles',v))
   self.vector(out,tuple(a+b for a,b in zip(v,(1.,2.,3.))));self.r['eax']=out
  elif target==0x10119320:
   v=self.vec(arg(0));self.events.append(('make',v));self.vector(self.G+0x28,(0.25,0.5,-0.75));self.r['eax']=0xdddd
  elif target==0x770061:
   assert arg(0)==1;fmt=arg(1)
   if fmt==0x101e3798:self.events.append(('alert',fmt,arg(2),arg(3)))
   else:
    vals=tuple(vm.doublevalue(self.get(self.r['esp']+8+8*i,8))for i in range(3));self.events.append(('alert',fmt,vals))
   if self.mutation=='rotate_debug'and fmt==0x101e3860:
    self.vector(self.V+0x20,(6.,8.,0.));self.vector(self.G+0x28,(-1.,2.,-3.))
   if self.mutation=='origin_before'and fmt==0x101e37c0:self.put(self.M+0xdc,0);self.put(self.T+4,self.N)
   if self.mutation=='origin_after'and fmt==0x101e37e4:
    self.put(self.T+4,self.N);self.put(self.N+0x1a8,0xabcdefef)
   self.r['eax']=0xeeee
  elif target==0x1016be90:raise AssertionError('Exceptional negative-sum CRT path deliberately not simulated')
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(v):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x10114a20,0x1011546b)
  assert before=={r:v.r[r]for r in before}and vm.ins[v.pc]=='ret 0x10'
  v.return_ip=v.get(v.r['esp']);v.r['esp']+=20
  assert v.return_ip==0xdeadbeef and v.r['esp']==0x8014 and v.get(v.r['esp'])==0x12345678
  covered.update(v.trace+[v.pc]);cases+=1;steps+=v.steps+1;return v
 for pm,am,vmode,wm,debug in itertools.product(range(3),range(4),range(5),range(3),[False,True]):
  v=go(VM((pm,am,vmode,wm),debug));events=[e for e in v.events if e[0]!='alert']
  assert events[0]==('lookup',0,v.S+0x80,v.C)
  expected=[events[0]]
  if pm<2:expected.append(('P'if pm==0 else'Q',0x10))
  if am==0:expected.extend([('Q',0x20),('angles',(3.,6.,9.))])
  elif am==1:expected.extend([('Q',0x30),('angles',(5.,10.,15.))])
  elif am==2:expected.append(('parse',0x20))
  if vmode<2:expected.append(('Q',0x30))
  elif vmode==2:expected.extend([('Q',0x30),('angles',(3.,4.,0.)),('angles',(5.,10.,15.)),('make',(10.,18.,21.))])
  elif vmode==3:expected.extend([('parse',0x30),('angles',(3.,4.,0.)),('make',(11.,14.,12.))])
  if wm<2:expected.append(('parse',0x40))
  assert events==expected,(pm,am,vmode,wm,events,expected)
  assert v.vec(v.V+8)==[(20.,40.,60.),(12.,24.,36.),(10.,20.,30.)][pm]
  assert v.vec(v.V+0x50)==[(4.,8.,12.),(46.,62.,78.),(47.,58.,69.),(40.,50.,60.)][am]
  assert v.vec(v.V+0x20)==[(5.,10.,15.),(8.,14.,15.),(1.25,2.5,3.75),(1.25,2.5,3.75),(3.,4.,0.)][vmode]
  assert v.vec(v.V+0x5c)==[(7.,8.,9.),(77.,88.,99.),(70.,80.,90.)][wm]
  assert v.get(v.V+0x1a8)==(0x1ff if pm<2 else 0x3ff)
  assert sum(e[0]=='alert'for e in v.events)==(1+2*sum([pm<2,am<3,vmode<4,wm<2])if debug else 0)
 for context,target,mutation in [(False,True,''),(True,False,''),(False,False,''),(True,True,'lookup_context_zero')]:
  v=go(VM((0,0,0,0),True,context,target,mutation));assert len(v.events)==1 and v.events[0][0]=='lookup'
 # Handles gate first three stages, but f4=0 does not gate angular velocity.
 v=VM((0,0,0,0));[v.put(v.M+off,0)for off in v.IDS];go(v)
 assert [e[0]for e in v.events]==['lookup','parse']and v.events[-1]==('parse',0)and v.vec(v.V+0x5c)==(7.,8.,9.)
 for bad in [0x80000000,0xffffffff,0x7fffffff]:
  v=go(VM((bad,bad,bad,bad),True));assert len(v.events)==2 and v.events[1][0]=='alert'
 # Fresh pev after resolver; fresh name after before-origin diagnostic; fresh flags after after-origin diagnostic.
 v=go(VM((1,3,4,2),mutation='resolver_pev'));assert v.vec(v.N+8)==(102.,204.,306.)and v.vec(v.V+8)==(10.,20.,30.)
 v=go(VM((0,3,4,2),True,mutation='origin_before'));assert ('P',0)in v.events and v.vec(v.N+8)==(110.,120.,130.)
 v=go(VM((0,3,4,2),True,mutation='origin_after'));assert v.get(v.N+0x1a8)==(0xabcdefef&~0x200)and v.get(v.V+0x1a8)==0x3ff
 for mode in [2,3]:
  v=go(VM((2,3,mode,2),True,mutation='rotate_debug'));assert v.vec(v.V+0x20)==(-10.,20.,30.)
 # Native NaN/Inf/zero magnitude paths execute SQRTSD branch, not synthetic guarded early-return.
 for mode,vec in itertools.product([2,3],[(0.,0.,0.),(float('nan'),1.,2.),(float('inf'),0.,0.)]):
  v=VM((2,3,mode,2));v.vector(v.V+0x20,vec);go(v);result=v.vec(v.V+0x20)
  if math.isnan(vec[0]):assert all(math.isnan(x)for x in result)
  elif math.isinf(vec[0]):assert result==(float('inf'),float('inf'),float('inf'))
  else:assert result==(0.,0.,0.)
 gaps=sorted(set(vm.ins)-covered);assert gaps==[0x1011512d,0x1011523e],list(map(hex,gaps))
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),gaps=[hex(x)for x in gaps],body_sha256=hashes,limits='Original instructions interpreted with explicit lookup/calculation/ParseVector/VectorAngles/MakeVectors/Alert mocks. Two exceptional negative-square-sum CRT CALL instructions statically audited but not naturally exercised. No actual engine trig/parser/CRT or DLL execution; no gameplay equivalence claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

