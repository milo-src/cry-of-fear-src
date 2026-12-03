from pathlib import Path
import hashlib,json,re,struct
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def module(doc,digest):
 b=Path(doc['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==doc['sha256']==digest
 nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in doc.get('source_c',[])+doc.get('sources',[])+doc.get('support_documents',[]):assert sha(R/q['path'])==q['sha256'],q['path']
 ins={};rows=0
 for q in doc['ranges']:
  p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
  assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
  for line in p.read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    a=int(m[1],16);bs=bytes.fromhex(m[2]);assert a==pos and raw(a,len(bs))==bs;pos+=len(bs);rows+=1
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==hi
 for q in doc['raw']:
  bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs
 return raw,ins,rows

raw,ins,rows=module(e,'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
primary='10057950 10057990 10057cc0 100586c0 1005fec0'.split()
ends=[0x10057988,0x100579b3,0x10057d38,0x100587cd,0x1005fecf]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==5 and len(e['ranges'])==7
meta=json.loads((R/'decompiled/client/captures/decal-pools-draw-native/capture.json').read_text());assert len(meta['functions'])==5 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',10)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==10;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/decal-pools-draw-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra'and q['provider']['version']=='12.1.4'
 info=next(x['normalized_result']for x in all_records if x['operation']=='procedure_info'and x['parameters']['procedure']==f['procedure'])
 expected=[dict(start=hex(start),end=hex(end-1))]
 assert info['entrypoint']==hex(start)and info['body']['ranges']==expected and info['body']['total_bytes']==sum(int(q['end'],16)-int(q['start'],16)+1 for q in expected)
# Independently decode all direct transfers and ensure branches remain in their exact primary body.
branches=0;direct_calls=[]
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if not start<=a<end:continue
  op=raw(a,1)[0];dst=None
  if op in (0xe8,0xe9):dst=a+5+struct.unpack('<i',raw(a+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:dst=a+2+struct.unpack('<b',raw(a+1,1))[0]
  elif op==0x0f and 0x80<=raw(a+1,1)[0]<=0x8f:dst=a+6+struct.unpack('<i',raw(a+2,4))[0]
  if dst is not None:
   assert t.endswith(' '+hex(dst)),(hex(a),t,dst)
   if op==0xe8:direct_calls.append((a,dst))
   else:
    assert (start<=dst<end and dst in ins)or(a==0x1005feca and dst==0x10061e10);branches+=1
assert {d for a,d in direct_calls}=={0x10057da0,0x10057cc0,0x10062f10,0x100587d0,0x10069eb0,0x10058680}
assert raw(0x1013ccec,4)==struct.pack('<f',0.)
dispatch=json.loads((R/'analysis/graphics/native-gl-dispatch-map.json').read_text());assert dispatch['binary_sha256']==e['sha256']
gl={q['global_if_manager_101be5f8']:q['api']for q in dispatch['entries']}
for a,n in {0x101be698:'glEnable',0x101be650:'glBlendFunc',0x101be67c:'glDepthMask',0x101be6ec:'glPolygonOffset',0x101be688:'glDisable'}.items():assert gl[hex(a)]==n
h=(R/'external/xash3d-fwgs/ref/gl/gl_export.h').read_text()
for name,num in [('GL_BLEND',0xbe2),('GL_DST_COLOR',0x306),('GL_SRC_COLOR',0x300),('GL_POLYGON_OFFSET_FILL',0x8037)]:
 assert int(re.search(r'#define\s+'+name+r'\s+(0x[0-9a-fA-F]+)',h)[1],16)==num
h=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();h=h[h.index('typedef struct cl_enginefuncs_s'):h.index('} cl_enginefunc_t')]
api=[]
for line in h.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)or re.search(r'\*\s*(p\w+)\s*;',line)
 if m:api.append(m[1])
assert api[(0x101b26dc-0x101b2608)//4]=='GetEntityByIndex'
points={0x1005795e:'shl eax,0x5',0x10057966:'cmp edx,0x400',0x1005796c:'jge 0x10057975',0x10057978:'cmp ecx,0x400',0x1005797e:'cmove ecx,edx',0x10057996:'cmp ecx,0x100',0x1005799c:'jge 0x100579b0',0x100579a0:'shl eax,0x5',0x10057ccd:'cmp DWORD PTR [eax+0xb94],0x0',0x10057d17:'call 0x10057da0',0x10057d20:'add esp,0x20',0x10057d23:'cmp edi,DWORD PTR ds:0x101bf354',0x10057d2b:'mov DWORD PTR ds:0x101bf354,0x0',0x100586d4:'call 0x10057cc0',0x10058704:'jnp 0x100587cc',0x1005875a:'call 0x10062f10',0x1005877e:'inc DWORD PTR ds:0x101bf358',0x10058785:'add edi,0x20',0x100587ad:'inc DWORD PTR ds:0x101bf35c',0x100587b4:'add edi,0x20',0x1005fec0:'call 0x10069eb0',0x1005fec5:'call 0x10058680',0x1005feca:'jmp 0x10061e10'}
for a,t in points.items():at(a,t)
MASK=0xffffffff
value=lambda x:struct.unpack('<f',struct.pack('<I',x&MASK))[0]
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
bits=lambda f:struct.unpack('<I',struct.pack('<f',f))[0]
signed=lambda n:n-0x100000000 if n&0x80000000 else n
ordered=sorted(ins);nextpc={a:b for a,b in zip(ordered,ordered[1:])};nextpc[0x1005feca]=0x1005fecf # last instruction is independently decoded external tail JMP
alias={'al':('eax',0),'ah':('eax',8),'bl':('ebx',0),'dl':('edx',0),'cl':('ecx',0)}
class VM:
 def __init__(self):
  self.r={r:0 for r in ['eax','ebx','ecx','edx','esi','edi','ebp','esp']+[f'xmm{i}'for i in range(8)]};self.r.update(ebp=0x9000,esp=0x8000,ecx=0xb000)
  self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.events=[]
  self.draw_results={};self.draw_mutations={};self.replay_mutations={};self.create_dynamic=False
  self.put(0x8000,0xdeadbeef)
  for a in [0x101bf348,0x101bf350,0x101bf34c,0x101bf354,0x101bf358,0x101bf35c,0x101be940]:self.put(a,0)
  self.put(0x101bf360,0xa000);self.put(0xa00c,bits(1.));self.put(0xb000+0xb94,0xc000)
  self.callbacks={0x600000:'Entity',0x600004:'Enable',0x600008:'BlendFunc',0x60000c:'DepthMask',0x600010:'PolygonOffset',0x600014:'Disable'}
  for a,t in [(0x101b26dc,0x600000),(0x101be698,0x600004),(0x101be650,0x600008),(0x101be67c,0x60000c),(0x101be6ec,0x600010),(0x101be688,0x600014)]:self.put(a,t)
  for q in e['raw']:
   for i,x in enumerate(bytes.fromhex(q['bytes_hex'])):self.mem[int(q['address'],16)+i]=x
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
  native={0x10057cc0:('Replay',0x10057d37),0x10058680:('HeadRelease',0x1005869e),0x10057920:('ChainRelease',0x10057948)}
  if target in native:
   name,end=native[target];self.calls.append((name,[],self.r['ecx']));self.invoke(target,{end});return
  name=self.callbacks.get(target,{0x10057da0:'CreateDecal',0x10062f10:'Stages',0x100587d0:'DrawRecord',0x10069eb0:'UnknownTeardown',0x100b42bb:'FreeArray',0x100b42a4:'FreeObject'}.get(target));assert name is not None,hex(target)
  arity={'Entity':1,'Enable':1,'BlendFunc':2,'DepthMask':1,'PolygonOffset':2,'Disable':1,'CreateDecal':8,'Stages':4,'DrawRecord':1,'UnknownTeardown':0,'FreeArray':1,'FreeObject':2}[name]
  args=[self.get(self.r['esp']+4*i)for i in range(arity)];self.calls.append((name,args,self.r['ecx']))
  self.r['eax']=0
  if name=='Entity':assert args==[0];self.r['eax']=0xb000
  elif name=='CreateDecal':
   ix=len([1 for n,a,c in self.calls if n=='CreateDecal'])-1
   if ix in self.replay_mutations:self.put(0x101bf354,self.replay_mutations[ix])
   if self.create_dynamic and value(self.get(0xa00c))!=0:self.put(0x101bf348,self.get(0x101bf348)+1)
  elif name=='DrawRecord':
   ptr=args[0];self.r['eax']=self.draw_results.get(ptr,1)
   if ptr in self.draw_mutations:
    a,v=self.draw_mutations[ptr];self.put(a,v)
  elif name in ['Enable','BlendFunc','DepthMask','PolygonOffset','Disable']:
   self.events.append((name,args));self.r['esp']+=arity*4 # original Windows GL dispatch callee cleanup
  elif name=='Stages':assert args==[1,0,0,0]
  elif name=='UnknownTeardown':self.events.append((name,args))
  elif name=='FreeArray':self.events.append((name,args))
  elif name=='FreeObject':assert args[1]==28;self.events.append((name,args))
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
   elif op=='cmove':
    if self.z:self.wr(ps[0],self.rd(ps[1]))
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
   elif op=='inc':self.wr(tail,self.rd(tail)+1)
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




def named(v,n):return [a for k,a,c in v.calls if k==n]
steps=0;dynamic_cases=0;static_cases=0;replay_cases=0;draw_cases=0;teardown_cases=0
# Ring pool: exact equality wrap, saturated count only for normal range.
for count in [0,1,1023,1024,1025,MASK,0x80000000]:
 for cursor in [0,1,1023,1024,MASK]:
  v=VM();v.put(0x101bf348,count);v.put(0x101bf350,cursor)
  address=(0x101c1368+(cursor<<5))&MASK;v.put(address,0xfacebeef)
  v.run(0x10057950,0x10057987)
  assert v.r['eax']==address and v.get(address)==0xfacebeef
  assert v.get(0x101bf348)==((count+1)&MASK if signed(count)<1024 else count)
  increment=(cursor+1)&MASK;assert v.get(0x101bf350)==(0 if increment==1024 else increment)
  assert not v.calls and v.r['esp']==0x8000;steps+=v.steps;dynamic_cases+=1
v=VM()
for i in range(2051):
 v.run(0x10057950,0x10057987);assert v.r['eax']==0x101c1368+32*(i%1024)
 assert v.get(0x101bf348)==min(i+1,1024)and v.get(0x101bf350)==(i+1)%1024
steps+=v.steps;dynamic_cases+=1
for count in [0,1,255,256,257,MASK,0x80000000,0x7fffffff]:
 v=VM();v.put(0x101bf34c,count);v.run(0x10057990,{0x100579af,0x100579b2})
 ok=signed(count)<256;assert v.r['eax']==((0x101bf368+(count<<5))&MASK if ok else 0)
 assert v.get(0x101bf34c)==((count+1)&MASK if ok else count);assert not v.calls;steps+=v.steps;static_cases+=1

def pending(v,n,count=None):
 v.put(0x101bf354,n if count is None else count)
 for i in range(n):
  base=0x101c9368+44*i
  for j in range(6):v.put(base+4*j,0x11000000+i*256+j)
  v.text(base+24,'name'+str(i));v.put(base+40,0x70000000+i)

def check_replayed(v,n):
 calls=named(v,'CreateDecal');assert len(calls)==n
 for i,args in enumerate(calls):assert args==[0x11000000+i*256+j for j in range(6)]+[0x101c9368+44*i+24,0x70000000+i]
 assert named(v,'Entity')==[[0]] and v.r['esp']==0x8000
for available in [False,True]:
 for count in [0,1,3,256,MASK]:
  v=VM();pending(v,count if count<257 else 0,count);v.put(0xb000+0xb94,0xc000 if available else 0)
  v.run(0x10057cc0,0x10057d37);n=count if available and count<257 else 0;check_replayed(v,n)
  assert v.get(0x101bf354)==(0 if available else count);steps+=v.steps;replay_cases+=1
for start,changed,n in [(3,1,1),(2,3,3)]:
 v=VM();pending(v,3,start);v.replay_mutations={0:changed};v.run(0x10057cc0,0x10057d37)
 check_replayed(v,n);assert v.get(0x101bf354)==0;steps+=v.steps;replay_cases+=1

# Driver interprets actual replay, GL calls mocked with correct stdcall stack.
import itertools,math
for dyn,sta,cvar in itertools.product(range(4),range(3),[0.,1.,-1.,float('nan')]):
 v=VM();v.put(0x101bf348,dyn);v.put(0x101bf34c,sta);v.put(0xa00c,bits(cvar));v.put(0x101bf358,123);v.put(0x101bf35c,456)
 for i in range(dyn):v.draw_results[0x101c1368+32*i]=0 if i%2 else 7
 for i in range(sta):v.draw_results[0x101bf368+32*i]=0 if i%2==0 else MASK
 v.run(0x100586c0,0x100587cc)
 active=(dyn!=0 or sta!=0)and cvar!=0
 expected=[[0x101c1368+32*i]for i in range(dyn)]+[[0x101bf368+32*i]for i in range(sta)] if active else []
 assert named(v,'DrawRecord')==expected
 assert v.get(0x101bf358)==((dyn+1)//2 if active else 0)and v.get(0x101bf35c)==(sta//2 if active else 0)
 setup=[('Enable',[0xbe2]),('BlendFunc',[0x306,0x300]),('DepthMask',[0]),('PolygonOffset',[bits(-1.),bits(-1.)]),('Enable',[0x8037]),('Disable',[0x8037])]
 assert v.events==(setup if active else[]) and named(v,'Stages')==([[1,0,0,0]]if active else[])
 assert v.r['esp']==0x8000 and named(v,'Replay')==[[]];steps+=v.steps;draw_cases+=1
# Empty pools return without dereferencing cvar, after replay.
v=VM();v.put(0x101bf360,0);v.run(0x100586c0,0x100587cc);assert not v.events;steps+=v.steps;draw_cases+=1
# Replay runs even while disabled: consumer-noop drops cached requests if model ready.
for available,cvar in [(True,0.),(False,0.),(True,1.)]:
 v=VM();pending(v,2);v.create_dynamic=True;v.put(0xb000+0xb94,0xc000 if available else 0);v.put(0xa00c,bits(cvar))
 v.run(0x100586c0,0x100587cc)
 assert len(named(v,'CreateDecal'))==(2 if available else 0)
 assert v.get(0x101bf354)==(0 if available else 2)
 assert len(named(v,'DrawRecord'))==(2 if available and cvar else 0)
 steps+=v.steps;draw_cases+=1
# Physical ring slots always start at0, not cursor; traversal count is reread.
v=VM();v.put(0x101bf348,3);v.put(0x101bf350,2);v.draw_mutations[0x101c1368]=(0x101bf348,1)
v.run(0x100586c0,0x100587cc);assert named(v,'DrawRecord')==[[0x101c1368]] and v.get(0x101bf358)==1;steps+=v.steps;draw_cases+=1
v=VM();v.put(0x101bf348,1);v.draw_mutations[0x101c1368]=(0x101bf348,2);v.run(0x100586c0,0x100587cc)
assert named(v,'DrawRecord')==[[0x101c1368],[0x101c1388]];steps+=v.steps;draw_cases+=1
# Negative pool count is nonzero for setup but fails signed loop-positive gate.
v=VM();v.put(0x101bf348,MASK);v.run(0x100586c0,0x100587cc);assert len(v.events)==6 and not named(v,'DrawRecord');steps+=v.steps;draw_cases+=1
# Outer teardown: actual known nested group release then tail destination; no
# extra call frame is introduced for10061e10. Its known implementation is not run.
for n in range(4):
 v=VM();v.put(0x101be940,0xb000 if n else 0)
 for i in range(n):v.put(0xb014+0x100*i,0xd000+0x100*i);v.put(0xb010+0x100*i,0xb000+0x100*(i+1)if i+1<n else 0)
 v.run(0x1005fec0,0x10061e10)
 assert v.events==[('UnknownTeardown',[])]+[('FreeArray',[0xd000+0x100*i])for i in range(n)]+[('FreeObject',[0xb000+0x100*i,28])for i in reversed(range(n))]
 assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef and v.pc==0x10061e10
 assert v.get(0x101be940)==(0xb000 if n else 0);steps+=v.steps;teardown_cases+=1
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=5,source_c=5,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),dynamic_cases=dynamic_cases,static_cases=static_cases,replay_cases=replay_cases,draw_cases=draw_cases,teardown_cases=teardown_cases,native_subset_steps=steps,checks=['independent PE/SHA/REA boundaries/direct transfers and known support ranges','SDKengine API and pinned named native GL dispatch/enums','2051 sequential ring allocations plus signed/equality boundaries','44byte replay records/8DWORD byvalue ABI and dynamic count rereads','nested actual replay and release instructions; explicit creation/draw/GL/unknown teardown mocks','physical pool draw order,success counters,GL state/callee cleanup and tail frame'],unresolved=['100587d0 per-record visibility/projection/draw and clipper dependencies','10069eb0 first teardown callee and outer call lifecycle','texture-stage helper actual driver side effects','real engine/GL behavior,FP exceptions and corrupt memory states outside fixtures'])))
