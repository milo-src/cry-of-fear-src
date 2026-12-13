"""PASS276 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('variant276_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10039eb0:0x10039f02,0x10039f10:0x10039f62,0x10039f70:0x10039f75,0x10039f80:0x10039f85,0x10039f90:0x10039fa1,0x1003a210:0x1003a2f6,0x1003a310:0x1003a372,0x1003a620:0x1003a683,0x1003a690:0x1003a783,0x1003a790:0x1003a7c4}
TABLES={0x10212278:[0x101ae2b0,0x101ae2d0],0x10212280:[0x101ae2f0,0x101ae310,0x101ae330],0x1021228c:[0x101ae350,0x101ae36c],0x10212294:[0x101ae22c,0x101ae248,0x101ae264],0x102122a0:[0x101ae280,0x101ae298],0x1003a2f8:[0x1003a230,0x1003a25f,0x1003a28b,0x1003a2b7]}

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
 M,V,V2,G,G2,S=0x30000,0x40000,0x41000,0x50000,0x51000,0x60000
 def __init__(self,rng=(),mutation='',mask=0,activity=0,now=0,deadline=0,cvar=0):
  super().__init__();self.rng=list(rng);self.mutation=mutation;self.mask=mask;self.activity=activity;self.now=now;self.deadline=deadline;self.cvar=cvar;self.rngcount=0
  for a,n in [(self.M,0x400),(self.V,0x300),(self.V2,0x300)]:
   for i in range(n):self.put(a+i,0xa5,1)
  self.put(self.M+4,self.V);self.put(self.V+0x20c,0x70000);self.put(self.V2+0x20c,0x71000);self.put(self.V+0xb8,0);self.put(self.V2+0xb8,0x100)
  self.put(0x10223188,self.G);self.put(self.G+0x98,self.S);self.put(self.G2+0x98,self.S+0x1000);self.put(self.G,now);self.put(self.G2,now)
  self.put(self.M+0x214,activity);self.put(self.M+0x368,deadline);self.put(0x101a1380,vm.bits(2))
  self.put(0x102230b0,0x7700b0);self.put(0x1022302c,0x77002c)
  for a,items in TABLES.items():
   for i,x in enumerate(items):self.put(a+4*i,x)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)|set(vm.nextpc.values())
  while pc not in stops:
   # Historical VM lacks JB only; this local branch keeps its original CF semantics.
   if vm.ins[pc].startswith('jb '):
    self.steps+=1;self.trace.append(pc);pc=int(vm.ins[pc].split()[1],16)if self.c else vm.nextpc[pc]
   else:
    super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0x12345678
  if target==0x7700b0:
   assert self.rng;self.events.append(('rng',arg(0),arg(1)));result=self.rng.pop(0)&0xffffffff;self.rngcount+=1
   if self.mutation=='rng':self.put(self.M+4,self.V2)
   if self.mutation=='table' and self.rngcount==2:
    for a in [0x10212278,0x10212280,0x1021228c]:self.put(a+4*result,0x76543210)
  elif target==0x100fc9f0:self.events.append(('sound',*[arg(i)for i in range(7)]))
  elif target==0x10116990:
   self.events.append(('model',arg(0)))
   if self.mutation=='model':
    for a in [0x10212278,0x10212280,0x1021228c,0x10212294,0x102122a0]:self.put(a,0x76543210)
  elif target==0x10116a30:
   self.events.append(('soundprecache',arg(0)))
   if self.mutation=='precache' and len(self.events)==2:self.put(0x10212294+4,0x76543210)
  elif target==0x100bf880:
   assert self.r['ecx']==self.M;self.events.append(('baseignore',));result=self.mask
   if self.mutation=='base':
    self.put(self.M+0x214,self.activity);self.put(self.M+0x368,self.deadline);self.put(0x10223188,self.G2);self.put(self.G2,self.now)
  elif target==0x77002c:
   assert arg(0)==0x101aaf1c;self.events.append(('cvar',arg(0)));self.st0=vm.value(self.cvar)
   if self.mutation=='cvar':self.put(self.M+4,self.V2)
  else:raise AssertionError(('unmodeled external',hex(target)))
  self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(entry,v,args=()):
  nonlocal cases,steps
  v.r['ecx']=v.M;before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']}
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  sentinel=0x8004+4*len(args);v.put(sentinel,0xfedcba98)
  ret={pc for pc in vm.ins if entry<=pc<BOUNDS[entry]and vm.ins[pc].startswith('ret')};v.run(entry,ret)
  assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(sentinel)==0xfedcba98
  imm=int(vm.ins[v.pc].split()[1],0)if len(vm.ins[v.pc].split())>1 else 0;assert imm==len(args)*4
  assert [v.get(0x8004+i*4)for i in range(len(args))]==list(args);v.return_ip=v.get(v.r['esp']);v.r['esp']+=4+imm;assert v.return_ip==0xdeadbeef and v.r['esp']==sentinel
  assert not v.rng;cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 for entry in [0x10039f70,0x10039f80]:
  for args in itertools.product([0,1,0x80000000,0x7fc02345,0xffffffff],repeat=2):
   v=VM();before=dict(v.mem);v=go(entry,v,args);assert v.r['eax']==0 and not v.events
   assert all(v.get(v.M+i,1)==x for i,x in enumerate([0xa5]*0x400)if i not in range(4,8)and i not in range(0x214,0x218)and i not in range(0x368,0x36c))
 for value in [0,1,7,8,0x80000000,0xffffffff,0x7fffffff]:
  v=VM();v.put(v.M+0x350,value);go(0x10039f90,v);assert v.r['eax']==(value if value else 7)
 for entry,pitches,count,base,table in [(0x10039eb0,[0,4,9],3,95,0x10212280),(0x10039f10,[-5,0,5],2,100,0x10212278)]:
  for pitch,index,mutation in itertools.product(pitches,range(count),['','rng','table']):
   v=go(entry,VM(rng=[pitch,index],mutation=mutation));assert v.events==[('rng',0 if base==95 else 0xfffffffb,9 if base==95 else 5),('rng',0,count-1),('sound',0x71000 if mutation=='rng'else 0x70000,2,0x76543210 if mutation=='table'else TABLES[table][index],vm.bits(1),vm.bits(.8),0,(pitch+base)&0xffffffff)]
 for selector,pitch,mutation in itertools.product([0,1,2,3,4,0xffffffff],[0,5,10],['','rng']):
  valid=selector<=3;v=go(0x1003a210,VM(rng=[selector,pitch]if valid else[selector],mutation=mutation));expected=[('rng',0,3)]
  if valid:expected += [('rng',0,10),('sound',0x71000 if mutation=='rng'else 0x70000,3,[0x101ae840,0x101ae85c,0x101ae878,0x101ae894][selector],vm.bits(1),vm.bits(.8),0,pitch+95)]
  assert v.events==expected
 for pitch,gate,index,mutation in itertools.product([0,9],[-1,0,1,2,5],[0,1],['','rng']):
  valid=gate<2;v=go(0x1003a620,VM(rng=[pitch,gate,index]if valid else[pitch,gate],mutation=mutation));expected=[('rng',0,9),('rng',0,5)]
  if valid:expected += [('rng',0,1),('sound',0x71000 if mutation=='rng'else 0x70000,2,TABLES[0x1021228c][index],vm.bits(1),vm.bits(.8),0,pitch+95)]
  assert v.events==expected
 import math
 floats=[0,0x80000000,vm.bits(-1),vm.bits(1),vm.bits(2),vm.bits(100),0x7f800000,0xff800000,0x7fc02345]
 for activity,now,deadline,mask,mutation in itertools.product([0,0x1a,0x1b,0x1e,0xffffffff],floats,floats,[0,0x40,0x80000000],['','base']):
  v=VM(mask=mask,activity=activity,now=now,deadline=deadline,mutation=mutation)
  if mutation=='base':v.put(v.M+0x214,0x999);v.put(v.M+0x368,0);v.put(v.G,vm.bits(-9))
  go(0x1003a310,v);n,d=vm.value(now),vm.value(deadline);ordered=not math.isnan(n)and not math.isnan(d)
  expectedmask=mask|0x300 if activity==0x1e and ordered and d>=n else mask;assert v.r['eax']==expectedmask
  expecteddeadline=vm.bits(n+2)if activity in[0x1a,0x1b]and ordered and n>d else deadline;assert v.get(v.M+0x368)==expecteddeadline and v.events==[('baseignore',)]
 for model,mutation in itertools.product([0,0x100,0xffffffff],['','model','precache']):
  v=VM(mutation=mutation);v.put(v.V+0xb8,model);go(0x1003a690,v);expected=[('model',(v.S+model)&0xffffffff if model else 0x101ae82c)]
  for table in [0x10212294,0x102122a0,0x10212278,0x10212280,0x1021228c]:
   for i,sound in enumerate(TABLES[table]):expected.append(('soundprecache',0x76543210 if mutation=='model'and i==0 or mutation=='precache'and table==0x10212294 and i==1 else sound))
  expected += [('soundprecache',x)for x in [0x101ae840,0x101ae85c,0x101ae878,0x101ae894]];assert v.events==expected
 for cvar,mutation in itertools.product(floats+[vm.bits(1.9),vm.bits(-1.9),0x4effffff,0x4f000000,0xcf000000,0xcf000001],['','cvar']):
  v=go(0x1003a790,VM(cvar=cvar,mutation=mutation));f=vm.value(cvar);i=-2147483648 if not math.isfinite(f)or f>=2147483648 or f< -2147483648 else int(f);dest=v.V2 if mutation=='cvar'else v.V
  assert v.get(dest+0xb0)==vm.bits(float(i)) and v.get((v.V if dest==v.V2 else v.V2)+0xb0)==0xa5a5a5a5 and v.events==[('cvar',0x101aaf1c)]
 gaps=sorted(set(vm.ins)-covered);assert not gaps,[hex(a)for a in gaps]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),primary_bodies=len(BOUNDS),primary_bytes=sum(e-a for a,e in BOUNDS.items()),body_sha256=hashes,limits='Ten complete small native bodies. Explicit RNG, sound/precache, baseignore and cvar mocks. Masked FP, float32 inputs, no audio/model/AI/engine/lifetime execution. Large HandleAnimEvent/Killed/Spawn/TakeDamage/TraceAttack have full static audit only. No target execution.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
