"""PASS255 static instruction-subset tests, never execute/load original DLL.
Standalone local-cache or --asm-dir analysis/client-decal-input-detail-cache.
Exports VM/ins/nextpc/e and run_input_tests(); fixtures only execute under main.
Message readers, engine/event APIs and already-reviewed consumers are explicit
contract mocks; trace wrapper itself is interpreted recursively from raw bytes.
This does not revalidate malformed-wire/engine behavior independently.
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
assert raw(0x1014c530,4)==struct.pack('<f',1024.)
assert raw(0x1014c478,len(b'usage: pastedecal <decal name>\n\0'))==b'usage: pastedecal <decal name>\n\0'
ranges=[(0x10059450,0x100594f5),(0x10059500,0x100595ea),(0x100584f0,0x10058532)]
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
   if op==0xe8:assert dst in(0x10080850,0x10080910,0x100808b0,0x10080a60,0x10057da0,0x100584f0,0x10057d40)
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
  self.fpu_depth=0;self.fp_pushes=0;self.fp_pops=0;self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.events=[];self.put(0x8000,0xdeadbeef);self.put(0x10190600,0x13572468);self.configure()
 def configure(self):
  self.callbacks={0x600000:'Argc',0x600004:'Argv',0x600008:'Print',0x60000c:'Angles',0x600010:'Hull',0x600014:'Trace',0x600018:'TraceAlternate'}
  for cell,target in [(0x101b26a0,0x600000),(0x101b26a4,0x600004),(0x101b26a8,0x600008),(0x101b2668,0x60000c),(0x101b2758,0x900000),(0x900038,0x600010),(0x90003c,0x600014),(0x90103c,0x600018)]:self.put(cell,target)
  self.argc=2;self.argv_pointer=0x50000;self.text(self.argv_pointer,'decal_test');self.forward=(1.,0.,0.);self.argv_origin=None;self.swap_event_table=False;self.hull=7;self.callstack=[];self.trace_inputs=[];self.trace_consumed=[];self.printed=[];self.angle_calls=[];self.created=[];self.created_names=[];self.scripted_coords=None;self.scripted_flag=None;self.consumer_return=0xcafebabe;self.print_return=0x10101010
  self.trace_words=[0,0,1,0,bits(.5),bits(1.),bits(2.),bits(3.),bits(0.),bits(0.),bits(1.),bits(3.),0,0,0,0,0]
  self.put(0x1014c530,bits(1024.));self.text(0x1014c478,'usage: pastedecal <decal name>\n')
  for i,x in enumerate((10.,20.,30.)):self.put(0x105595cc+i*4,bits(x))
  for i,x in enumerate((2.,4.,6.)):self.put(0x105595f0+i*4,bits(x))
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
  if target==0x100584f0:
   args=[self.get(self.r['esp']+4*i)for i in range(8)];self.calls.append(('TraceWrapper',args));self.invoke(target,{0x10058531});return
  direct={0x10080850:'BeginRead',0x10080910:'ReadCoord',0x100808b0:'ReadByte',0x10080a60:'ReadString',0x10057da0:'CreateDecal',0x10057d40:'TraceConsumer'}
  name=direct.get(target,self.callbacks.get(target));assert name is not None,hex(target)
  arity={'BeginRead':2,'ReadCoord':0,'ReadByte':0,'ReadString':0,'CreateDecal':8,'TraceConsumer':3,'Argc':0,'Argv':1,'Print':1,'Angles':4,'Hull':1,'Trace':5,'TraceAlternate':5}[name]
  args=[self.get(self.r['esp']+4*i)for i in range(arity)];self.calls.append((name,args));self.callstack.append((name,self.r['esp']));self.r['eax']=0
  if name=='BeginRead':self.reader_buffer,self.reader_size=args;self.cursor=0;self.bad=False
  elif name=='ReadCoord':
   assert self.st0 is None and self.fpu_depth==0
   if self.scripted_coords is not None:self.st0=self.scripted_coords.pop(0)
   elif self.cursor+2>signed(self.reader_size):self.bad=True;self.st0=-.125
   else:
    x=self.get(self.reader_buffer+self.cursor,2);self.cursor+=2;self.st0=(x-65536 if x&32768 else x)*.125
   self.fpu_depth+=1;self.fp_pushes+=1
  elif name=='ReadByte':
   if self.scripted_flag is not None:self.r['eax']=self.scripted_flag&MASK
   elif self.cursor+1>signed(self.reader_size):self.bad=True;self.r['eax']=MASK
   else:self.r['eax']=self.get(self.reader_buffer+self.cursor,1);self.cursor+=1
  elif name=='ReadString':
   out=[]
   while self.cursor<signed(self.reader_size) and len(out)<2047:
    x=self.get(self.reader_buffer+self.cursor,1);self.cursor+=1
    if x in(0,255):break
    out.append(x)
   for i,x in enumerate(bytes(out)+b'\0'):self.put(0x105440c8+i,x,1)
   self.r['eax']=0x105440c8
  elif name=='CreateDecal':self.created.append(args);self.created_names.append(self.string(args[6]));self.r['eax']=self.consumer_return
  elif name=='Argc':self.r['eax']=self.argc&MASK
  elif name=='Print':assert args==[0x1014c478];self.printed.append(self.string(args[0]));self.r['eax']=self.print_return
  elif name=='Angles':
   assert args==[0x105595f0,args[1],0,0];self.angle_calls.append(tuple(value(self.get(args[0]+4*i))for i in range(3)))
   for i,x in enumerate(self.forward):self.put(args[1]+4*i,bits(x))
  elif name=='Argv':
   assert args==[1];self.r['eax']=self.argv_pointer
   if self.argv_origin is not None:
    for i,x in enumerate(self.argv_origin):self.put(0x105595cc+4*i,bits(x))
  elif name=='Hull':
   assert args==[2];self.hull=2
   if self.swap_event_table:self.put(0x101b2758,0x901000)
  elif name in('Trace','TraceAlternate'):
   start,end,flags,ignore,tr=args;assert flags==0 and ignore==MASK
   self.trace_inputs.append((tuple(value(self.get(start+4*i))for i in range(3)),tuple(value(self.get(end+4*i))for i in range(3)),flags,ignore,tr,name))
   for i,x in enumerate(self.trace_words):self.put(tr+4*i,x)
   self.r['eax']=0x91abcd
  elif name=='TraceConsumer':
   tr,tex,flags=args;self.trace_consumed.append((list(self.get(tr+4*i)for i in range(17)),tex,flags));self.r['eax']=self.consumer_return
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
    assert self.st0 is not None and self.fpu_depth==1;self.wr(tail,struct.unpack('<Q',struct.pack('<d',self.st0))[0]if self.width(tail)==64 else bits(self.st0));self.st0=None;self.fpu_depth-=1;self.fp_pops+=1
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






# SDK names/offsets are evidence, not assumed API labels.
def sdk_checks():
 h=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();h=h[h.index('typedef struct cl_enginefuncs_s'):h.index('} cl_enginefunc_t')];names=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)or re.search(r'\*\s*(p\w+)\s*;',line)
  if m:names.append(m[1])
 for a,name in {0x101b26a0:'Cmd_Argc',0x101b26a4:'Cmd_Argv',0x101b26a8:'Con_Printf',0x101b2668:'pfnAngleVectors',0x101b2758:'pEventAPI'}.items():assert names[(a-0x101b2608)//4]==name
 h=(R/'external/hlsdk-portable/common/event_api.h').read_text();h=h[h.index('typedef struct event_api_s'):h.index('} event_api_t')];names=['version']
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if m:names.append(m[1])
 assert names[0x38//4]=='EV_SetTraceHull'and names[0x3c//4]=='EV_PlayerTrace'
 h=(R/'external/hlsdk-portable/common/pmtrace.h').read_text();assert 'qboolean\tallsolid' in h and 'vec3_t\tendpos' in h and 'pmplane_t\tplane' in h
 # Fixed32 SDK pmtrace:4 bools,1fraction,3endpos,4plane,1ent,3deltav,1hitgroup.
 assert (4+1+3+4+1+3+1)*4==68

def same_float(x,y):return x==y or(math.isnan(x)and math.isnan(y))
def same_vector(a,b):return all(same_float(x,y)for x,y in zip(a,b))
def abi_snapshot(v):return {r:v.r[r]for r in('esp','ebp','ebx','esi','edi')}
def message_fixture(payload,consumer_return=0xcafebabe,scripted=None,flag=None,declared_size=None):
 v=VM();before=abi_snapshot(v);ptr=0x20000;v.consumer_return=consumer_return;v.scripted_coords=None if scripted is None else list(scripted);v.scripted_flag=flag
 for i,x in enumerate(payload):v.put(ptr+i,x,1)
 args=[0x12345678,len(payload)if declared_size is None else declared_size&MASK,ptr]
 for i,x in enumerate(args):v.put(0x8004+4*i,x)
 v.run(0x10059450,{0x100594f4})
 assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef and v.r['eax']==1
 assert [v.get(0x8004+4*i)for i in range(3)]==args
 assert [name for name,_ in v.calls]==['BeginRead']+['ReadCoord']*6+['ReadByte','ReadString','CreateDecal']
 assert v.calls[0][1]==[ptr,args[1]]and len(v.created)==1
 assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops==6 and v.st0 is None
 assert v.created[0][6]==0x105440c8
 # Byte result remains one DWORD on stack while no-argument ReadString runs.
 stack=dict(v.callstack);assert stack['ReadString']+4==stack['ReadByte']
 assert stack['ReadString']-stack['CreateDecal']==28
 return v

def trace_fixture(start,end,name,flags,swap=False):
 v=VM();before=abi_snapshot(v);v.swap_event_table=swap
 args=list(map(bits,start))+list(map(bits,end))+[name,flags&MASK]
 for i,x in enumerate(args):v.put(0x8004+4*i,x)
 v.run(0x100584f0,{0x10058531})
 assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef
 assert [v.get(0x8004+4*i)for i in range(8)]==args and v.r['eax']==v.consumer_return
 assert [n for n,_ in v.calls]==['Hull','TraceAlternate'if swap else'Trace','TraceConsumer']
 assert v.hull==2 and len(v.trace_inputs)==len(v.trace_consumed)==1
 a,b,_,_,tr,_=v.trace_inputs[0];assert same_vector(a,start)and same_vector(b,end)
 assert v.trace_consumed==[(v.trace_words,name,flags&MASK)]
 stack=dict(v.callstack);trace_name='TraceAlternate'if swap else'Trace'
 assert stack['Hull']-stack[trace_name]==20 and stack[trace_name]-stack['TraceConsumer']==12
 return v

def run_input_tests():
 sdk_checks();steps=0;message_cases=0;command_cases=0;trace_cases=0
 # Valid wire fixture: six COORD signedshort/8, BYTE flags, STRING. Distinct axes
 # detect reordering despite descending stack local addresses.
 shorts=[-32768,-9,17,32767,8,-8];coords=[x*.125 for x in shorts]
 for flag in [0,1,127,128,255]:
  for name in [b'',b'concrete',b'Case_NAME',b'\x80\xfe',b'ab\xffignored']:
   payload=struct.pack('<6hB',*shorts,flag)+name+b'\0';v=message_fixture(payload,consumer_return=0)
   expectedname=name.split(b'\xff')[0].decode('latin1');assert v.created_names==[expectedname]
   assert v.created[0]==list(map(bits,coords))+[0x105440c8,flag];steps+=v.steps;message_cases+=1
 payload=struct.pack('<6hB',*shorts,13)+b'abc\0'
 # Deliberately truncated/synthetic callback bytes passed only to explicit reader
 # contract model. These cases prove handler lacks guards, not engine reachability.
 for size in range(len(payload)+1):
  v=message_fixture(payload[:size]);assert len(v.created)==1 and v.r['eax']==1
  nshort=min(size//2,6);expected=coords[:nshort]+[-.125]*(6-nshort)
  cursor=2*nshort;flag=payload[cursor]if cursor<size else MASK
  assert v.created[0][:6]==list(map(bits,expected))and v.created[0][7]==flag
  steps+=v.steps;message_cases+=1
 # Reader size error propagates sentinels; wrapper does not convert -1 to255.
 v=message_fixture(b'',declared_size=-1);assert v.created[0]==[bits(-.125)]*6+[0x105440c8,MASK]and v.bad;steps+=v.steps;message_cases+=1
 for n in [2047,2048]:
  payload=struct.pack('<6hB',*shorts,7)+b'a'*n+b'\0';v=message_fixture(payload);assert len(v.created_names[0])==2047 and v.cursor==13+2047;steps+=v.steps;message_cases+=1
 # Scripted reader return doubles prove x87->float32 stores and all axes survive;
 # arbitrary NaN/Inf are mock outcomes, not valid ReadCoord wire encodings.
 values=[.1,-.2,1.00000006,float('nan'),float('inf'),-0.]
 v=message_fixture(b'\0',scripted=values,flag=-1)
 assert v.created[0][:6]==list(map(bits,values))and v.created[0][7]==MASK;steps+=v.steps;message_cases+=1
 for argc in [-2147483648,-1,0,1,2,3,2147483647]:
  v=VM();v.argc=argc;before=abi_snapshot(v);v.run(0x10059500,{0x10059522,0x100595e9})
  assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef
  if argc<=1:
   assert [n for n,_ in v.calls]==['Argc','Print']and v.printed==['usage: pastedecal <decal name>\n']and v.hull==7
  else:
   assert [n for n,_ in v.calls]==['Argc','Angles','Argv','TraceWrapper','Hull','Trace','TraceConsumer']
   assert v.angle_calls==[(2.,4.,6.)]
   assert v.trace_inputs[0][:2]==((10.,20.,30.),(1034.,20.,30.))
   assert v.trace_consumed==[(v.trace_words,v.argv_pointer,0)]and v.r['eax']==v.consumer_return
   wrapped=next(a for n,a in v.calls if n=='TraceWrapper');assert wrapped==list(map(bits,(10.,20.,30.,1034.,20.,30.)))+[v.argv_pointer,0]
  steps+=v.steps;command_cases+=1
 # AngleVectors is explicit engine mock; caller does not normalize or validate it.
 for forward in [(0.,1.,0.),(.25,-.5,2.),(0.,0.,0.),(float('nan'),1.,0.),(float('inf'),0.,1.)]:
  v=VM();v.forward=forward;v.argv_origin=(-3.,5.,7.);before=abi_snapshot(v);v.run(0x10059500,{0x100595e9})
  origin=v.argv_origin;end=tuple(f32(f32(x*1024.)+y)for x,y in zip(forward,origin))
  assert same_vector(v.trace_inputs[0][0],origin)and same_vector(v.trace_inputs[0][1],end)
  assert abi_snapshot(v)==before;steps+=v.steps;command_cases+=1
 # Direct trace wrapper always delegates result; hit filtering belongs to known
 # consumer10057d40, which is intentionally mocked rather than silently copied.
 for swap in [False,True]:
  for flags in [0,1,255,MASK,0x80000000]:
   v=trace_fixture((1.,2.,3.),(9.,8.,7.),0x12345678,flags,swap);steps+=v.steps;trace_cases+=1
 for allsolid,fraction in [(1,0.),(0,1.),(1,1.),(0,float('nan'))]:
  v=VM();v.trace_words[0]=allsolid;v.trace_words[4]=bits(fraction)
  args=list(map(bits,(1.,2.,3.,4.,5.,6.)))+[0x22222222,4]
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  v.run(0x100584f0,{0x10058531});assert v.trace_consumed==[(v.trace_words,0x22222222,4)];steps+=v.steps;trace_cases+=1
 return dict(result='PASS',target_executed=False,verified_bytes=sum(hi-lo for lo,hi in ranges),verified_byte_rows=rows,branches=branches,message_cases=message_cases,command_cases=command_cases,trace_cases=trace_cases,native_subset_steps=steps,checks=['PE/SHA/continuousnativebytes/directbranches','SDKclient/eventslotidentities and68bytepmtrace','actualmessage/command/tracewrapperinstructions','6COORD x87stores+BYTEheldacrossReadString+8DWORDconsumer','always1return/nohandlerbadreadguardwithcontractreadermocks','signedargcgate,Anglesmock,1024floatmath,originreadAFTERArgv','eventtablerereadafterHull;shared36bytecdeclcleanup;noHullrestore'],limits=['readers are prior-contract mocks;malformedtransportnotexecuted','engineAngleVectors/trace/consumerbehaviornotreverified','no real trace/game/graphics/resourcechanges','NaN/Infscriptedreadcoordfixtures arenotvalidwirecoordinates'])

if __name__=='__main__':print(json.dumps(run_input_tests()))
