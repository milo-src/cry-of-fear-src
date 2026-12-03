"""PASS254 static native-subset verification. Does NOT load or execute target DLL.
Standalone: python analysis/local/p254_basis_verify.py
Portable: place alongside 10058e40.asm/evidence.json, plus known
100947c0.asm support or retain its prior analysis/client-queue capture.
Basis and known normalization execute interpreted native instructions; SQRTSD uses a bounded Python binary64 sqrt model. The CRT negative-square-root fallback is unreachable for tested sum-of-squares inputs and not modeled.
SSE model assumes default round-to-nearest + masked invalid; no driver/runtime claim.
"""
from pathlib import Path
import argparse,hashlib,json,re,struct,math,itertools
P=Path(__file__).resolve().parent;R=P.parents[1]
ap=argparse.ArgumentParser();ap.add_argument('--asm-dir',type=Path,default=P);ap.add_argument('--binary',type=Path);args=ap.parse_args() if __name__=='__main__' else ap.parse_args([])
SHA='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
e=json.loads((args.asm_dir/'evidence.json').read_text()) if (args.asm_dir/'evidence.json').exists() else {}
binpath=args.binary or Path(e.get('binary','D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll'));binary=binpath.read_bytes();assert hashlib.sha256(binary).hexdigest()==SHA
nt=struct.unpack_from('<I',binary,60)[0];base=struct.unpack_from('<I',binary,nt+52)[0];sh=nt+24+struct.unpack_from('<H',binary,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',binary,sh+i*40)for i in range(struct.unpack_from('<H',binary,nt+6)[0])]
def raw(a,n):
 for s in sections:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return binary[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
assert raw(0x1013ccec,4)==struct.pack('<f',0.) and raw(0x1013ccf0,4)==struct.pack('<f',1.)
ranges=[(0x10058e40,0x10058f46),(0x100947c0,0x1009487c)]
ins={};rows=0;paths=[]
for lo,hi in ranges:
 choices=[args.asm_dir/(f'{lo:08x}.asm')]+([args.asm_dir/'known-normalize.asm'] if lo==0x100947c0 else [])+[R/'analysis/client-queue'/f'{lo:08x}.asm',R/'analysis/local/client-native236.asm']
 path=next(p for p in choices if p.exists());paths.append(str(path));covered=set()
 for line in path.read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if not m:continue
  a=int(m[1],16)
  if not lo<=a<hi:continue
  bs=bytes.fromhex(m[2]);assert a+len(bs)<=hi and raw(a,len(bs))==bs
  covered.update(range(a,a+len(bs)));rows+=1
  parts=line.split('\t')
  if len(parts)>=3 and parts[2].strip():ins[a]=' '.join(parts[2].split())
 assert covered==set(range(lo,hi)),(hex(lo),len(covered),hi-lo)
ordered=sorted(ins);nextpc={a:b for a,b in zip(ordered,ordered[1:])}
branches=0
for lo,hi in ranges:
 for a,t in ins.items():
  if not lo<=a<hi:continue
  op=raw(a,1)[0];dst=None
  if op in(0xe8,0xe9):dst=a+5+struct.unpack('<i',raw(a+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:dst=a+2+struct.unpack('<b',raw(a+1,1))[0]
  elif op==0x0f and 0x80<=raw(a+1,1)[0]<=0x8f:dst=a+6+struct.unpack('<i',raw(a+2,4))[0]
  if dst is not None:
   assert t.endswith(' '+hex(dst)),(hex(a),t,hex(dst))
   if op==0xe8:assert dst in(0x100947c0,0x100f84f0)
   else:assert lo<=dst<hi and dst in ins;branches+=1
MASK=0xffffffff
doublevalue=lambda x:struct.unpack('<d',struct.pack('<Q',x&((1<<64)-1)))[0]
doublebits=lambda f:struct.unpack('<Q',struct.pack('<d',f))[0]
value=lambda x:struct.unpack('<f',struct.pack('<I',x&MASK))[0]
def bits(f):
 try:return struct.unpack('<I',struct.pack('<f',f))[0]
 except OverflowError:return 0xff800000 if f<0 else 0x7f800000
f32=lambda x:value(bits(x))
signed=lambda n:n-0x100000000 if n&0x80000000 else n
alias={'al':('eax',0),'ah':('eax',8),'bl':('ebx',0),'dl':('edx',0),'cl':('ecx',0)}

class VM:
 def __init__(self):
  self.r={r:0 for r in ['eax','ebx','ecx','edx','esi','edi','ebp','esp']+[f'xmm{i}' for i in range(8)]};self.r.update(ebp=0x9000,esp=0x8000,ebx=0x11112222,esi=0x33334444,edi=0x55556666)
  self.trace=[];self.fpu_depth=0;self.fp_pushes=0;self.fp_pops=0;self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.events=[];self.put(0x8000,0xdeadbeef);self.put(0x10190600,0x13572468);self.put(0x1013ccec,0);self.put(0x1013ccf0,bits(1.))
 def string(self,a):
  out=[]
  while self.get(a,1):out.append(self.get(a,1));a+=1;assert len(out)<2048
  return bytes(out).decode('latin1')
 def text(self,a,s):
  for i,b in enumerate(s.encode('latin1')+b'\0'):self.put(a+i,b,1)
 def put(self,a,v,n=4):
  for i in range(n):self.mem[(a+i)&MASK]=(v>>(8*i))&255
 def get(self,a,n=4):return sum(self.mem[(a+i)&MASK]<<(8*i)for i in range(n))
 def address(self,x):
  if 'ds:'in x:return int(x.split('ds:')[1],16)
  expr=re.search(r'\[(.*?)\]',x)[1];total=0
  for term in re.findall(r'[+-]?[^+-]+',expr):
   sign=-1 if term[0]=='-'else 1;term=term.lstrip('+-');parts=term.split('*');v=self.r[parts[0]]if parts[0]in self.r else int(parts[0],0)
   total+=sign*v*(int(parts[1],0)if len(parts)>1 else 1)
  return total&MASK
 def width(self,x):return 8 if x in alias or x.startswith('BYTE PTR') else 64 if x.startswith('QWORD PTR') else 32
 def rd(self,x):
  if '['in x or'ds:'in x:return self.get(self.address(x),self.width(x)//8)
  if x in alias:r,shift=alias[x];return(self.r[r]>>shift)&255
  return self.r[x]if x in self.r else int(x,0)&MASK
 def wr(self,x,v):
  if '['in x or'ds:'in x:self.put(self.address(x),v,self.width(x)//8)
  elif x in alias:
   r,shift=alias[x];self.r[r]=(self.r[r]&~(255<<shift))|((v&255)<<shift)
  else:self.r[x]=v&((1<<64)-1 if x.startswith('xmm') else MASK)
 def flag(self,x,y,width,test=False):
  mask=(1<<width)-1;result=(x&y)if test else(x-y)&mask
  self.z=result==0;self.p=(result&255).bit_count()%2==0;self.c=False if test else x<y
  self.s=bool(result&(1<<(width-1)));self.o=False if test else bool(((x^y)&(x^result))&(1<<(width-1)))
 def invoke(self,start,ends):
  oldesp=self.r['esp'];self.r['esp']-=4;self.put(self.r['esp'],0xdeadbeef)
  self.run(start,ends);assert self.r['esp']==oldesp-4,(hex(start),hex(self.r['esp']),hex(oldesp))
  op=ins[self.pc].split();self.r['esp']+=4+(int(op[1],0)if len(op)>1 else 0)
 def call(self,target):
  assert target==0x100947c0,('unmodeled external call',hex(target))
  args=[self.get(self.r['esp'])];self.calls.append((hex(target),args));self.invoke(target,{0x1009487b})
 def run(self,pc,stop):
  while pc not in (stop if isinstance(stop,set)else{stop}):
   assert self.steps<200000,(hex(pc),self.calls)
   t=ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=nextpc[pc];self.steps+=1;self.trace.append(pc)
   if op in('mov','movss','movaps','movd'):self.wr(ps[0],self.rd(ps[1]))
   elif op in('movsx','movzx'):
    v=self.rd(ps[1]);w=self.width(ps[1]);self.wr(ps[0],v-(1<<w)if op=='movsx'and v&(1<<(w-1))else v)
   elif op=='lea':self.wr(ps[0],self.address(ps[1]))
   elif op in('add','sub','xor'):
    x,y=self.rd(ps[0]),self.rd(ps[1]);v=x+y if op=='add'else x-y if op=='sub'else x^y;self.wr(ps[0],v)
    if op=='sub':self.flag(x,y,self.width(ps[0]))
    elif op=='xor':self.flag(v,v,self.width(ps[0]),True)
   elif op=='mul':
    product=self.r['eax']*self.rd(tail);self.r['eax']=product&MASK;self.r['edx']=(product>>32)&MASK;self.c=self.o=self.r['edx']!=0
   elif op=='seto':self.wr(tail,int(self.o))
   elif op=='and':
    v=self.rd(ps[0])&self.rd(ps[1]);self.wr(ps[0],v);self.flag(v,v,self.width(ps[0]),True)
   elif op=='shl':self.wr(ps[0],self.rd(ps[0])<<self.rd(ps[1]))
   elif op=='xchg':assert tail=='ax,ax'
   elif op in('cmove','cmovne','cmova','cmovle'):
    take={'cmove':self.z,'cmovne':not self.z,'cmova':not self.c and not self.z,'cmovle':self.z or self.s!=self.o}[op]
    if take:self.wr(ps[0],self.rd(ps[1]))
   elif op=='sbb':
    x,y=self.rd(ps[0]),self.rd(ps[1]);carry=int(self.c);self.wr(ps[0],x-y-carry);self.flag(x,y+carry,self.width(ps[0]))
   elif op=='or':
    v=self.rd(ps[0])|self.rd(ps[1]);self.wr(ps[0],v);self.flag(v,v,self.width(ps[0]),True)
   elif op=='pop':self.wr(tail,self.get(self.r['esp']));self.r['esp']+=4
   elif op=='cdq':self.r['edx']=MASK if self.r['eax']&0x80000000 else 0
   elif op=='sar':self.wr(ps[0],signed(self.rd(ps[0]))>>self.rd(ps[1]))
   elif op=='imul':self.wr(ps[0],self.rd(ps[1])*self.rd(ps[2])if len(ps)==3 else self.rd(ps[0])*self.rd(ps[1]))
   elif op=='neg':self.wr(tail,-self.rd(tail))
   elif op=='xorps':self.wr(ps[0],self.rd(ps[0])^self.rd(ps[1]))
   elif op=='cvtdq2ps':self.wr(ps[0],bits(float(signed(self.rd(ps[1])))))
   elif op=='cvttss2si':
    x=value(self.rd(ps[1]));import math
    self.wr(ps[0],0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))
   elif op in('mulss','addss','subss','divss'):
    x,y=value(self.rd(ps[0])),value(self.rd(ps[1]))
    import math
    z=x*y if op=='mulss'else x+y if op=='addss'else x-y if op=='subss'else (x/y if y!=0 else float('nan')if x==0 or math.isnan(x)else math.copysign(float('inf'),x*math.copysign(1.,y)))
    self.wr(ps[0],bits(z))
   elif op=='fmul':self.st0*=struct.unpack('<d',struct.pack('<Q',self.rd(tail)))[0]
   elif op=='fstp' and tail=='st(0)':
    assert self.st0 is not None and self.fpu_depth==1;self.st0=None;self.fpu_depth-=1;self.fp_pops+=1
   elif op=='fstp':
    assert self.st0 is not None;self.wr(tail,struct.unpack('<Q',struct.pack('<d',self.st0))[0]if self.width(tail)==64 else bits(self.st0));self.st0=None
   elif op=='cvttsd2si':
    import math
    x=struct.unpack('<d',struct.pack('<Q',self.rd(ps[1])))[0];self.wr(ps[0],0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))
   elif op in('inc','dec'):
    before=self.rd(tail);delta=1 if op=='inc' else -1;self.wr(tail,before+delta)
    carry=self.c;self.flag(before,(-delta)&MASK,32);self.c=carry
   elif op in('cmp','test'):self.flag(self.rd(ps[0]),self.rd(ps[1]),self.width(ps[0]),op=='test')
   elif op=='push':v=self.rd(tail);self.r['esp']-=4;self.put(self.r['esp'],v)
   elif op=='call':self.call(self.rd(tail))
   elif op=='jmp':nxt=self.rd(tail)
   elif op in('je','jne','jl','jg','ja','jnp','js','jns','jle','jp','jbe','jge'):
    take={'je':self.z,'jne':not self.z,'jl':self.s!=self.o,'jg':not self.z and self.s==self.o,'ja':not self.c and not self.z,'jnp':not self.p,'js':self.s,'jns':not self.s,'jle':self.z or self.s!=self.o,'jp':self.p,'jbe':self.c or self.z,'jge':self.s==self.o}[op]
    if take:nxt=int(tail,16)
   elif op=='fld':
    assert self.fpu_depth==0;self.st0=value(self.rd(tail));self.fpu_depth+=1;self.fp_pushes+=1
   elif op=='fldz':self.st0=0
   elif op=='cvtps2pd':self.wr(ps[0],doublebits(value(self.rd(ps[1]))))
   elif op=='cvtsd2ss':self.wr(ps[0],bits(doublevalue(self.rd(ps[1]))))
   elif op=='sqrtsd':
    x=doublevalue(self.rd(ps[1]));assert x>=0 or math.isnan(x);self.wr(ps[0],doublebits(math.sqrt(x)))
   elif op=='ucomisd':
    x,y=[doublevalue(self.rd(p))for p in ps];nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
   elif op in('ucomiss','comiss'):
    x,y=(struct.unpack('<f',struct.pack('<I',self.rd(p)))[0]for p in ps)
    import math
    nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
   elif op=='lahf':self.wr('ah',(int(self.s)<<7)|(int(self.z)<<6)|(int(self.p)<<2)|2|int(self.c))
   elif op not in('nop','data16'):raise AssertionError((hex(pc),t))
   pc=nxt
  self.pc=pc
  return self






def same_float(x,y,tol=0.):
 return (math.isnan(x)and math.isnan(y))or x==y or(math.isfinite(x)and math.isfinite(y)and abs(x-y)<=tol*(1+max(abs(x),abs(y))))
def same_vector(a,b,tol=0.):return all(same_float(x,y,tol)for x,y in zip(a,b))
def vecput(v,a,p):
 for i,x in enumerate(p):v.put(a+4*i,bits(x))
def vecget(v,a):return tuple(value(v.get(a+4*i))for i in range(3))
def abi_snapshot(v):return {r:v.r[r]for r in('esp','ebp','ebx','esi','edi')}
def basis_fixture(normal,alias=False):
 v=VM();before=abi_snapshot(v);outA=0x20000;outB=outA if alias else 0x21000
 for p in(set([outA,outB])):
  vecput(v,p,(11.,22.,33.));v.put(p-4,0xfacebeef);v.put(p+12,0xfacebeef)
 arguments=list(map(bits,normal))+[outA,outB]
 for i,x in enumerate(arguments):v.put(0x8004+4*i,x)
 v.run(0x10058e40,{0x10058f45})
 assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef
 assert [v.get(0x8004+4*i)for i in range(5)]==arguments
 assert v.calls==[('0x100947c0',[outB]),('0x100947c0',[outA])]
 assert v.fpu_depth==0 and v.st0 is None and v.fp_pushes==v.fp_pops==2
 for p in set([outA,outB]):assert v.get(p-4)==v.get(p+12)==0xfacebeef
 # Direct branch evidence: only ordered zero X/Y choose X seed.
 xseed=normal[0]==0. and normal[1]==0.
 assert (0x10058e7b in v.trace)==xseed
 assert (0x10058e8e in v.trace)==(not xseed)
 return v,vecget(v,outA),vecget(v,outB)
def normalize_fixture(vector):
 v=VM();before=abi_snapshot(v);ptr=0x22000;vecput(v,ptr,vector);v.put(ptr-4,0xfacebeef);v.put(ptr+12,0xfacebeef);v.put(0x8004,ptr)
 v.run(0x100947c0,{0x1009487b})
 assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef and v.get(0x8004)==ptr
 assert v.fpu_depth==1 and v.fp_pushes==1 and v.fp_pops==0 and v.st0 is not None
 assert v.get(ptr-4)==v.get(ptr+12)==0xfacebeef
 return v,vecget(v,ptr),v.st0

def cross(a,b):return(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def unit(a):
 d=math.sqrt(dot(a,a));return tuple(x/d for x in a)if d else tuple(a)
def run_basis_tests():
 steps=0;axis_cases=0;finite_cases=0;edge_cases=0;normalize_cases=0;alias_cases=0
 # Independent explicit axes establish both output order and cross-product signs.
 for n,expectedA,expectedB in [
  ((0.,0.,1.),(-1.,0.,0.),(0.,1.,0.)),
  ((0.,0.,-1.),(-1.,0.,0.),(0.,-1.,0.)),
  ((1.,0.,0.),(0.,0.,-1.),(0.,-1.,0.)),
  ((-1.,0.,0.),(0.,0.,-1.),(0.,1.,0.)),
  ((0.,1.,0.),(0.,0.,-1.),(1.,0.,0.)),
  ((0.,-1.,0.),(0.,0.,-1.),(-1.,0.,0.)),
  ((0.,0.,0.),(0.,0.,0.),(0.,0.,0.)),
 ]:
  v,a,b=basis_fixture(n);assert same_vector(a,expectedA)and same_vector(b,expectedB),(n,a,b);steps+=v.steps;axis_cases+=1
 # B=unit(N cross seed), A=unit(N cross B), verified by independent double
 # vector algebra as well as orthogonality/unit/handedness invariants.
 normals=list(itertools.product([-3.,-1.,0.,1.,3.],repeat=3))
 normals+=[(.13,.41,.83),(-.72,.16,2.1),(1e-4,-2e-4,3e-4),(1e4,-2e4,3e4)]
 for n in normals:
  if not any(n):continue
  n=tuple(map(f32,n));seed=(1.,0.,0.)if n[0]==0 and n[1]==0 else(0.,0.,1.)
  expectedB=unit(cross(n,seed));expectedA=unit(cross(n,expectedB));v,a,b=basis_fixture(n)
  assert same_vector(a,expectedA,3e-6)and same_vector(b,expectedB,3e-6),(n,a,b,expectedA,expectedB)
  assert abs(dot(a,a)-1)<5e-6 and abs(dot(b,b)-1)<5e-6 and abs(dot(a,b))<5e-6
  nn=unit(n);assert abs(dot(a,nn))<5e-6 and abs(dot(b,nn))<5e-6 and dot(cross(a,b),nn)<-.99999
  steps+=v.steps;finite_cases+=1
 # Signed zero seed choice is ordered equality, and both normalization results
 # must be consumed from x87 even for zero vector.
 for n in itertools.product([0.,-0.],repeat=3):
  v,a,b=basis_fixture(n);assert all(x==0 for x in a+b);steps+=v.steps;edge_cases+=1
 for n in [(float('nan'),0.,1.),(0.,float('nan'),1.),(0.,0.,float('nan')),(float('inf'),0.,0.),(0.,0.,float('inf'))]:
  v,a,b=basis_fixture(n);assert all(math.isnan(x)for x in a+b),(n,a,b);steps+=v.steps;edge_cases+=1
 # Finite magnitude extremes are intentionally NOT promised an orthonormal basis.
 v,a,b=basis_fixture((1e30,0.,0.));assert all(x==0 for x in a+b),(a,b);steps+=v.steps;edge_cases+=1
 tiny=f32(1e-30);v,a,b=basis_fixture((tiny,0.,0.));assert all(x==0 for x in a)and b[1]==-tiny and b[0]==b[2]==0;steps+=v.steps;edge_cases+=1
 # Known normalizer's return is float32 length on x87; zero leaves source bytes.
 for vector in [(3.,4.,0.),(1.,1.,1.),(-3.,4.,12.),(0.,0.,0.),(-0.,0.,-0.),(1e-10,2e-10,3e-10),(1e10,2e10,3e10)]:
  vector=tuple(map(f32,vector));v,out,length=normalize_fixture(vector);expectedLength=math.sqrt(dot(vector,vector));expected=unit(vector)
  assert same_float(length,expectedLength,3e-6)and same_vector(out,expected,3e-6),(vector,out,length)
  if expectedLength==0:assert list(map(bits,out))==list(map(bits,vector))
  steps+=v.steps;normalize_cases+=1
 tinyvec=(f32(1e-30),f32(-2e-30),f32(3e-30));v,out,length=normalize_fixture(tinyvec)
 assert bits(length)==0 and list(map(bits,out))==list(map(bits,tinyvec));steps+=v.steps;normalize_cases+=1
 v,out,length=normalize_fixture((1e30,-2e30,3e30));assert math.isinf(length)and all(x==0 for x in out);steps+=v.steps;normalize_cases+=1
 for vector in [(float('nan'),1.,2.),(float('inf'),1.,2.)]:
  v,out,length=normalize_fixture(vector)
  if math.isnan(vector[0]):assert math.isnan(length)and all(math.isnan(x)for x in out)
  else:assert math.isinf(length)and math.isnan(out[0])and out[1]==out[2]==0
  steps+=v.steps;normalize_cases+=1
 # Same output pointer cannot retain both basis vectors; its final contents are A.
 # This fixture records actual writes, without generalizing arbitrary overlap.
 for n in [(1.,2.,3.),(0.,0.,1.),(1.,0.,0.)]:
  _,expectedA,_=basis_fixture(n);v,a,b=basis_fixture(n,alias=True);assert same_vector(a,expectedA)and same_vector(b,expectedA)
  steps+=v.steps;alias_cases+=1
 return dict(result='PASS',target_executed=False,verified_bytes=sum(hi-lo for lo,hi in ranges),verified_byte_rows=rows,branches=branches,axis_cases=axis_cases,finite_basis_cases=finite_cases,edge_basis_cases=edge_cases,normalizer_cases=normalize_cases,exact_output_alias_cases=alias_cases,native_subset_steps=steps,checks=['PE/SHA/continuousnativebytes/directbranches','actualbasisandknownnormalizerinstructions','defaultbinary64SQRTSDmodel;scalarfloat32operations','independentvectoralgebra/unit/orthogonal/handedness','orderedXYzeroaxisbranchandmaskedNaN','cdecl5DWORDstack/nonvolatilereturn;x87FLD/FSTPbalance','finiteunderflow/overflowdoNOTpromiseunitvectors'],limits=['default rounding/no FTZ or DAZ;masked invalid only','negative sqrt CRT fallback not reached and not modeled','no targetexecution/no renderedpixelclaims','known normalization support not a new REVIEW'])

if __name__=='__main__':print(json.dumps(run_basis_tests()))
