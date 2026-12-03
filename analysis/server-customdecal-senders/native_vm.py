"""Bounded x86 instruction interpreter reused from PASS254; no target execution. External calls explicitly mocked; only instructions exercised by sender fixtures are supported."""
import re,struct,math
ins={};nextpc={}
MASK=0xffffffff
doublevalue=lambda x:struct.unpack('<d',struct.pack('<Q',x&((1<<64)-1)))[0]
doublebits=lambda f:struct.unpack('<Q',struct.pack('<d',f))[0]
value=lambda x:struct.unpack('<f',struct.pack('<I',x&MASK))[0]
def bits(f):
 try:return struct.unpack('<I',struct.pack('<f',f))[0]
 except OverflowError:return 0xff800000 if f<0 else 0x7f800000
f32=lambda x:value(bits(x))
signed=lambda n:n-0x100000000 if n&0x80000000 else n
word_alias={'ax':'eax','bx':'ebx','cx':'ecx','dx':'edx','di':'edi','si':'esi'}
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
 def width(self,x):return 16 if x in word_alias or x.startswith('WORD PTR') else 8 if x in alias or x.startswith('BYTE PTR') else 64 if x.startswith('QWORD PTR') else 32
 def rd(self,x):
  if '['in x or'ds:'in x:return self.get(self.address(x),self.width(x)//8)
  if x in word_alias:return self.r[word_alias[x]]&65535
  if x in alias:r,shift=alias[x];return(self.r[r]>>shift)&255
  return self.r[x]if x in self.r else int(x,0)&MASK
 def wr(self,x,v):
  if '['in x or'ds:'in x:self.put(self.address(x),v,self.width(x)//8)
  elif x in word_alias:self.r[word_alias[x]]=(self.r[word_alias[x]]&0xffff0000)|(v&65535)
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
   elif op=='shr':self.wr(ps[0],self.rd(ps[0])>>self.rd(ps[1]))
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






