"""PASS253 static native-subset verification. Does NOT load or execute target DLL.
Standalone: python analysis/local/p253_clip_verify.py
Portable: place alongside 100579c0.asm/10058d20.asm/evidence.json, plus known
10094770.asm support or retain its prior analysis/client-particle-update capture.
Only original security-cookie helper is mocked (asserts incoming cookie, EAX intact).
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
ranges=[(0x100579c0,0x10057cb9),(0x10058d20,0x10058df4),(0x10094770,0x100947b9)]
ins={};rows=0;paths=[]
for lo,hi in ranges:
 choices=[args.asm_dir/(f'{lo:08x}.asm')]+([args.asm_dir/'known-vector-ma.asm'] if lo==0x10094770 else [])+[R/'analysis/client-particle-update'/f'{lo:08x}.asm',R/'analysis/local/client-native236.asm']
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
   if op==0xe8:assert dst in(0x10058d20,0x10094770,0x100b42c0)
   else:assert lo<=dst<hi and dst in ins;branches+=1
MASK=0xffffffff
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
  self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.events=[];self.put(0x8000,0xdeadbeef);self.put(0x10190600,0x13572468)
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
  else:self.r[x]=v&MASK
 def flag(self,x,y,width,test=False):
  mask=(1<<width)-1;result=(x&y)if test else(x-y)&mask
  self.z=result==0;self.p=(result&255).bit_count()%2==0;self.c=False if test else x<y
  self.s=bool(result&(1<<(width-1)));self.o=False if test else bool(((x^y)&(x^result))&(1<<(width-1)))
 def invoke(self,start,ends):
  oldesp=self.r['esp'];self.r['esp']-=4;self.put(self.r['esp'],0xdeadbeef)
  self.run(start,ends);assert self.r['esp']==oldesp-4,(hex(start),hex(self.r['esp']),hex(oldesp))
  op=ins[self.pc].split();self.r['esp']+=4+(int(op[1],0)if len(op)>1 else 0)
 def call(self,target):
  if target==0x100b42c0:
   assert self.r['ecx']==self.get(0x10190600),'cookie mismatch';self.calls.append(('cookie',[]));return
  ends={0x10058d20:{0x10058dd8,0x10058df3},0x10094770:{0x100947b8}}
  assert target in ends,hex(target)
  arity=5 if target==0x10058d20 else 4
  args=[self.get(self.r['esp']+4*i) for i in range(arity)];self.calls.append((hex(target),args))
  self.invoke(target,ends[target])
 def run(self,pc,stop):
  while pc not in (stop if isinstance(stop,set)else{stop}):
   assert self.steps<200000,(hex(pc),self.calls)
   t=ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=nextpc[pc];self.steps+=1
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
   elif op=='fld':self.st0=self.rd(tail)
   elif op=='fldz':self.st0=0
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
 return (math.isnan(x) and math.isnan(y)) or (x==y) or (math.isfinite(x)and math.isfinite(y)and abs(x-y)<=tol*(1+max(abs(x),abs(y))))
def same_vector(a,b,tol=0.):return len(a)==len(b) and all(same_float(x,y,tol)for x,y in zip(a,b))
def vecput(v,a,p):
 for i,x in enumerate(p):v.put(a+4*i,bits(x))
def vecget(v,a):return tuple(value(v.get(a+4*i))for i in range(3))
def abi_snapshot(v):return {r:v.r[r]for r in('esp','ebp','ebx','esi','edi')}
def clip_fixture(points,normal=(1.,0.,0.),origin=(0.,0.,0.),count=None):
 v=VM();before=abi_snapshot(v);n=len(points)if count is None else count;inp=0x20000;out=0x30000
 for i,p in enumerate(points):vecput(v,inp+12*i,p)
 for i in range(3*(len(points)+2)):v.put(out+4*i,0xfacebeef)
 args=[inp,n&MASK]+list(map(bits,normal))+list(map(bits,origin))+[out]
 for i,x in enumerate(args):v.put(0x8004+4*i,x)
 v.run(0x100579c0,{0x10057ca5,0x10057cb8});actual=v.r['eax']
 assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef
 assert [v.get(0x8004+4*i)for i in range(9)]==args
 assert 0<=actual<=max(n+1,0)
 assert all(v.get(out+12*actual+4*i)==0xfacebeef for i in range(3)),('output overrun',actual)
 assert sum(name=='cookie' for name,_ in v.calls)==1
 assert all(v.get(inp+12*i+4*j)==bits(p[j])for i,p in enumerate(points)for j in range(3))
 return v,[vecget(v,out+12*i)for i in range(actual)]
def helper_fixture(a,b,normal,origin):
 v=VM();before=abi_snapshot(v);addresses=[0x20000,0x20100,0x20200,0x20300,0x20400]
 for ptr,p in zip(addresses,[a,b,normal,origin,(11.,22.,33.)]):vecput(v,ptr,p)
 for i,x in enumerate(addresses):v.put(0x8004+4*i,x)
 v.run(0x10058d20,{0x10058dd8,0x10058df3})
 assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef
 assert [v.get(0x8004+4*i)for i in range(5)]==addresses
 assert v.r['eax']==addresses[-1],('helper output pointer return',hex(v.r['eax']))
 return v,vecget(v,addresses[-1])

def convex_oracle(points,n,origin):
 # Independent standard geometric edge clipping, intentionally NOT native pivot/
 # prefix/one-outside-run algorithm. Only convex finite non-boundary cases use it.
 out=[]
 def dot(p):return sum(n[i]*(p[i]-origin[i])for i in range(3))
 for a,b in zip(points,points[1:]+points[:1]):
  da,db=dot(a),dot(b)
  if da>0:out.append(tuple(a))
  if (da>0)!=(db>0):
   t=da/(da-db);out.append(tuple(a[i]+t*(b[i]-a[i])for i in range(3)))
 return out

def cyclic_equal(actual,wanted,tol=2e-5):
 if len(actual)!=len(wanted):return False
 if not actual:return True
 return any(all(same_vector(actual[i],wanted[(i+j)%len(wanted)],tol)for i in range(len(actual)))for j in range(len(wanted)))

def run_clip_tests():
 steps=0;named_cases=0;convex_cases=0;sign_cases=0;helper_cases=0
 # Manually derived topology fixtures, including behavior DIFFERENT from general
 # clipping and degenerate cases. Index-as-Y keeps vertices identifiable.
 def pt(x,i):return(float(x),float(i),float(2*i))
 cases=[
  ([],[]),([pt(1,0)],[pt(1,0)]),
  ([pt(1,i)for i in range(3)],[pt(1,2),pt(1,0),pt(1,1)]),
  ([pt(0,i)for i in range(3)],[]),([pt(-1,0),pt(0,1),pt(-1,2)],[]),
  ([pt(float('nan'),0),pt(0,1),pt(-1,2)],[]),
  ([pt(1,0),pt(0,1)],[pt(1,0),pt(0,1)]),
  ([pt(1,0),pt(-1,1)],[pt(1,0),pt(0,.5),pt(0,.5)]),
  ([pt(1,0),pt(-1,1),pt(0,2),pt(-1,3),pt(1,4)],[pt(1,4),pt(1,0),pt(0,.5),pt(0,2),pt(-1,3)]),
  ([pt(1,0),pt(float('nan'),1),pt(-1,2)],[pt(1,0),pt(float('nan'),1),pt(0,1)]),
  ([pt(1,0),pt(-1,1),pt(1,2),pt(-1,3),pt(1,4)],[pt(1,4),pt(1,0),pt(0,.5),pt(0,1.5),pt(1,2),pt(-1,3)]),
 ]
 for points,expected in cases:
  v,out=clip_fixture(points);assert len(out)==len(expected) and all(same_vector(a,b)for a,b in zip(out,expected)),(points,out,expected)
  steps+=v.steps;named_cases+=1
 # Negative counts short-circuit without dereferencing any input vertices.
 for count in [-1,-2147483648,0]:
  v,out=clip_fixture([],count=count);assert out==[] and len(v.calls)==1;steps+=v.steps;named_cases+=1
 # Explicit signed zero classification and bit-preserving direct copies.
 for zero in [0.,-0.]:
  v,out=clip_fixture([(zero,1.,2.)]);assert out==[];steps+=v.steps;named_cases+=1
  v,out=clip_fixture([(1.,0.,0.),(zero,1.,2.)]);assert len(out)==2 and bits(out[1][0])==bits(zero);steps+=v.steps;named_cases+=1
 # Full64 scratch fits; all-positive return64 and one excluded vertex can return65.
 points=[(1.,float(i),0.)for i in range(64)]
 v,out=clip_fixture(points);assert out==[points[-1]]+points[:-1];steps+=v.steps;named_cases+=1
 points[23]=(-1.,23.,0.);v,out=clip_fixture(points);assert len(out)==65;steps+=v.steps;named_cases+=1
 # Regular convex polygons, plane choices both clip/allinside/alloutside; compare
 # independent edge oracle up to cyclic start and scalar-float rounding error.
 for n,shift,theta in itertools.product(range(3,13),[-2.,-.37,.19,2.],[.13,.41,1.2]):
  points=[tuple(map(f32,(math.cos(.23+2*math.pi*i/n),math.sin(.23+2*math.pi*i/n),.7)))for i in range(n)]
  normal=tuple(map(f32,(math.cos(theta),math.sin(theta),0.)));origin=(f32(shift*normal[0]),f32(shift*normal[1]),0.)
  v,out=clip_fixture(points,normal,origin);expected=convex_oracle(points,normal,origin)
  assert cyclic_equal(out,expected),(n,shift,theta,out,expected)
  assert sum(name=='0x10058d20'for name,_ in v.calls)<=2
  steps+=v.steps;convex_cases+=1
 # Exhaustive short sign topologies exercise actual branch instructions incl NaN.
 # This suite checks independent bounds/pivot/nonnegative-all/no-all-nonpositive
 # invariants, NOT a duplicated implementation pretending to be an oracle.
 for n in range(1,6):
  for signs in itertools.product([-1.,0.,1.,float('nan')],repeat=n):
   points=[pt(x,i)for i,x in enumerate(signs)];v,out=clip_fixture(points)
   positives=[i for i,x in enumerate(signs)if x>0]
   if not positives:assert out==[]
   else:assert same_vector(out[0],points[positives[-1]])
   if all(x>0 for x in signs):assert out==[points[-1]]+points[:-1]
   assert sum(name=='0x10058d20'for name,_ in v.calls)<=2
   steps+=v.steps;sign_cases+=1
 # Helper tests independently derive intersections using exact finite geometry.
 # Native helper uses actual MA instructions; no numerical dependency mock.
 for a,b,n,o in [
  ((1.,2.,3.),(-1.,4.,5.),(1.,0.,0.),(0.,0.,0.)),
  ((-8.,3.,1.),(4.,-1.,9.),(1.,0.,0.),(2.,0.,0.)),
  ((1.,2.,3.),(2.,4.,6.),(0.,1.,0.),(0.,5.,0.)), # unclamped t=1.5
  ((1.,2.,3.),(2.,4.,6.),(1.,2.,3.),(.5,.2,.3)),
  ((1.,2.,3.),(2.,4.,6.),(-1.,-2.,-3.),(.5,.2,.3)),
 ]:
  delta=[b[i]-a[i]for i in range(3)];denom=sum(delta[i]*n[i]for i in range(3));t=sum((o[i]-a[i])*n[i]for i in range(3))/denom
  expected=tuple(a[i]+t*delta[i]for i in range(3));v,out=helper_fixture(a,b,n,o)
  assert same_vector(out,expected,2e-6),(out,expected)
  assert len(v.calls)==1 and v.calls[0][0]=='0x10094770'
  steps+=v.steps;helper_cases+=1
 for n in [(0.,0.,0.),(1.,0.,0.)]:
  v,out=helper_fixture((2.,1.,3.),(2.,4.,5.),n,(5.,6.,7.));assert all(bits(x)==0 for x in out)and not v.calls;steps+=v.steps;helper_cases+=1
 v,out=helper_fixture((1.,2.,3.),(2.,4.,6.),(float('nan'),0.,0.),(0.,0.,0.))
 assert all(math.isnan(x)for x in out)and len(v.calls)==1;steps+=v.steps;helper_cases+=1
 return dict(result='PASS',target_executed=False,verified_byte_rows=rows,verified_bytes=sum(hi-lo for lo,hi in ranges),branches=branches,named_clip_cases=named_cases,convex_oracle_cases=convex_cases,exhaustive_sign_cases=sign_cases,helper_cases=helper_cases,native_subset_steps=steps,checks=['rawPE/SHA/branches pin instruction stream','actual clipper/intersection/knownVectorMA instructions','cdecl EAX return and caller stack/nonvolatile preservation','independent conventional convex-edge oracle','explicit zero/NaN/one-outside-run counterexamples','64distance boundary and65output;no unsafe65inputexecution'],limits=['default rounding/masked FP model;NaN payload preservation not claimed','cookie callee mocked with expectedECX/EAX preservation','no targetexecution/no runtimepixel/gameproof','aliasing and invalid memory intentionally not generalized'])

if __name__=='__main__':print(json.dumps(run_clip_tests()))
