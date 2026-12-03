"""PASS262: bounded original-byte x86 interpretation; never executes a DLL.
Only the five named bodies and their seven-DWORD switch table are admitted.
The two resource helpers are explicit cdecl mocks, including real stack returns.
"""
from pathlib import Path
import hashlib,struct,itertools,json
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
RANGES={0x101168b0:0x101168ec,0x10116940:0x1011695a,0x10116960:0x10116982,0x101169e0:0x101169fa,0x10116a00:0x10116a22}
MASK=0xffffffff
STOP=0xdeadbeef

def source():
 data=BINARY.read_bytes();assert hashlib.sha256(data).hexdigest()==SHA
 nt=struct.unpack_from('<I',data,60)[0];assert data[nt:nt+4]==b'PE\0\0'
 count=struct.unpack_from('<H',data,nt+6)[0];optn=struct.unpack_from('<H',data,nt+20)[0];base=struct.unpack_from('<I',data,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',data,nt+24+optn+40*i)for i in range(count)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return data[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped original bytes',hex(a),n))
 image={a+i:x for a,end in RANGES.items()for i,x in enumerate(raw(a,end-a))}
 image.update({0x101168ec+i:x for i,x in enumerate(raw(0x101168ec,28))})
 strings={}
 for a in [0x101e5864,0x101e586c,0x101e5874,0x101e5880,0x101e588c,0x101e5894]:
  buf=bytearray()
  while raw(a+len(buf),1)!=b'\0':buf.extend(raw(a+len(buf),1))
  strings[a]=buf.decode('ascii')
 return image,strings

class VM:
 def __init__(self,image):
  self.code=image;self.mem={};self.r=dict(eax=0x11111111,ebp=0x9000,esp=0x8000,ecx=0x12345678,edx=0x87654321,ebx=0x22222222,esi=0x33333333,edi=0x44444444)
  self.z=self.c=False;self.steps=0;self.trace=[];self.events=[];self.result=0;self.mutate=False;self.put(0x8000,STOP)
 def put(self,a,x):
  for i in range(4):self.mem[(a+i)&MASK]=(x>>(8*i))&255
 def get(self,a):return sum(self.mem[(a+i)&MASK]<<(8*i)for i in range(4))
 def byte(self,a):return self.code[a]
 def u32(self,a):return sum(self.code[a+i]<<(8*i)for i in range(4))
 def push(self,x):self.r['esp']=(self.r['esp']-4)&MASK;self.put(self.r['esp'],x)
 def pop(self):
  x=self.get(self.r['esp']);self.r['esp']=(self.r['esp']+4)&MASK;return x
 def rel(self,pc,size):
  n=self.u32(pc+1);n=n-(1<<32)if n&(1<<31)else n
  return (pc+size+n)&MASK
 def run(self,pc):
  while pc!=STOP:
   assert self.steps<300;self.steps+=1;self.trace.append(pc)
   if pc in (0x10116990,0x10116a30):
    sp=self.r['esp'];self.events.append((pc,sp,self.get(sp),self.get(sp+4),self.r['ebp']))
    if self.mutate:self.put(sp+4,0xded00001)
    self.r['eax']=self.result;self.r['ecx']=0xabcd0123;self.r['edx']=0xdcba3210;pc=self.pop();continue
   assert any(a<=pc<end for a,end in RANGES.items()),('outside admitted code',hex(pc))
   x=self.byte(pc)
   if x==0x55:self.push(self.r['ebp']);pc+=1
   elif x==0x5d:self.r['ebp']=self.pop();pc+=1
   elif x==0x50:self.push(self.r['eax']);pc+=1
   elif x==0xc3:pc=self.pop()
   elif x==0xb8:self.r['eax']=self.u32(pc+1);pc+=5
   elif x==0xa1:self.r['eax']=self.get(self.u32(pc+1));pc+=5
   elif x in (0xe8,0xe9):
    target=self.rel(pc,5)
    if x==0xe8:self.push(pc+5)
    pc=target
   elif x==0x8b and self.byte(pc+1)==0xec:self.r['ebp']=self.r['esp'];pc+=2
   elif x==0x8b and self.byte(pc+1)==0x45:
    self.r['eax']=self.get((self.r['ebp']+self.byte(pc+2))&MASK);pc+=3
   elif x==0x8b and self.byte(pc+1)==0x80:
    self.r['eax']=self.get((self.r['eax']+self.u32(pc+2))&MASK);pc+=6
   elif x==0x89 and self.byte(pc+1)==0x45:
    self.put((self.r['ebp']+self.byte(pc+2))&MASK,self.r['eax']);pc+=3
   elif x==0x03 and self.byte(pc+1)==0x45:
    self.r['eax']=(self.r['eax']+self.get((self.r['ebp']+self.byte(pc+2))&MASK))&MASK;pc+=3
   elif x==0x83 and self.byte(pc+1)==0xc4:self.r['esp']=(self.r['esp']+self.byte(pc+2))&MASK;pc+=3
   elif x==0x83 and self.byte(pc+1)==0xf8:
    y=self.byte(pc+2);self.z=self.r['eax']==y;self.c=self.r['eax']<y;pc+=3
   elif x==0x85 and self.byte(pc+1)==0xc0:self.z=self.r['eax']==0;self.c=False;pc+=2
   elif x in (0x77,0x75):
    take=(not self.c and not self.z)if x==0x77 else not self.z;off=self.byte(pc+1);off=off-256 if off&128 else off;pc=pc+2+(off if take else 0)
   elif x==0xff and self.byte(pc+1)==0x75:self.push(self.get((self.r['ebp']+self.byte(pc+2))&MASK));pc+=3
   elif x==0xff and self.byte(pc+1)==0x24 and self.byte(pc+2)==0x85:
    pc=self.u32((self.u32(pc+3)+4*self.r['eax'])&MASK)
   else:raise AssertionError(('unsupported actual instruction',hex(pc),hex(x)))
  return self

def stable(v,before):
 assert v.r['esp']==before['esp']+4 and v.r['ebp']==before['ebp']
 assert all(v.r[r]==before[r]for r in ['ebx','esi','edi'])
 assert v.get(0x8000)==STOP

def run():
 image,strings=source();cases=steps=0
 # Literal mapping expected from USE enum meaning; lookup returns pointers, not copies.
 mapping={0:'USE_OFF',1:'USE_ON',3:'USE_TOGGLE',4:'USE_KILL',6:'USE_NOT'}
 for enum in list(range(32))+[0x7fffffff,0x80000000,0xfffffffe,0xffffffff]:
  v=VM(image);v.put(0x8004,enum);v.put(0x8008,0x76543210);before=dict(v.r);v.run(0x101168b0);stable(v,before)
  assert strings[v.r['eax']]==mapping.get(enum,'USE_UNKNOWN!?')and not v.events and v.get(0x8004)==enum and v.get(0x8008)==0x76543210
  if enum>6:assert 0x101168bb not in v.trace
  cases+=1;steps+=v.steps
 # Pool wrappers always add S, including offset0; they rewrite their caller's own argument.
 bases=[0,1,0x10000000,0x80000000,0xfffffff0,0xffffffff]
 offsets=[0,1,15,16,0x7fffffff,0x80000000,0xfffffff0,0xffffffff]
 returns=[0,1,0x7fffffff,0x80000000,0xffffffff]
 for entry,base,offset,result,mutate in itertools.product([0x10116940,0x101169e0],bases,offsets,returns,[False,True]):
  v=VM(image);v.put(0x10223188,0x50000);v.put(0x50098,base);v.put(0x8004,offset);v.put(0x8008,0x13572468);v.result=result;v.mutate=mutate;before=dict(v.r);v.run(entry);stable(v,before)
  target=0x10116990 if entry==0x10116940 else 0x10116a30
  assert v.events==[(target,0x8000,STOP,(base+offset)&MASK,0x9000)]
  assert v.r['eax']==result and v.get(0x8004)==(0xded00001 if mutate else (base+offset)&MASK) and v.get(0x8008)==0x13572468
  assert (0x10116955 if entry==0x10116940 else 0x101169f5)in v.trace
  cases+=1;steps+=v.steps
 # Selector calls create a private temporary argument; original two caller args survive.
 for entry,base,offset,default,result,mutate in itertools.product([0x10116960,0x10116a00],bases,offsets,[0,0x12340000,0xffffffff],returns,[False,True]):
  v=VM(image);v.put(0x10223188,0x50000);v.put(0x50098,base);v.put(0x8004,offset);v.put(0x8008,default);v.result=result;v.mutate=mutate;before=dict(v.r);v.run(entry);stable(v,before)
  model=entry==0x10116960;target=0x10116990 if model else 0x10116a30
  helper_arg=(base+offset)&MASK if offset else default
  returnpc=(0x1011697d if offset else 0x10116972)if model else (0x10116a1d if offset else 0x10116a12)
  assert v.events==[(target,0x7ff4,returnpc,helper_arg,0x7ffc)]
  assert v.r['eax']==result and v.get(0x8004)==offset and v.get(0x8008)==default
  assert v.get(0x7ff8)==(0xded00001 if mutate else helper_arg)
  wrapper=0x10116940 if model else 0x101169e0
  assert (wrapper in v.trace)==bool(offset)
  cases+=1;steps+=v.steps
 return dict(result='PASS',cases=cases,native_subset_steps=steps,limits='Five original byte bodies plus switch table interpreted. Resource helpers10116990/10116a30 are explicit cdecl mocks preserving EBP and callee-saved registers. Helpers can mutate argument slot and return arbitrary EAX. No resource implementation, engine execution, string dereference validity, concurrency, or DLL execution claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
