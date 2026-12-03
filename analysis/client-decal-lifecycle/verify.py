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
primary='10057890 10057920 10058680 100586a0 10058fc0'.split()
ends=[0x100578f4,0x10057949,0x1005869f,0x100586bf,0x1005910d]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==5 and len(e['ranges'])==8
meta=json.loads((R/'decompiled/client/captures/decal-lifecycle-native/capture.json').read_text());assert len(meta['functions'])==5 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',10),('rea-info',5)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=(prefix=='rea-info'),target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==5;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/decal-lifecycle-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra'and q['provider']['version']=='12.1.4'
 info=next(x['normalized_result']for x in all_records if x['operation']=='procedure_info'and x['parameters']['procedure']==f['procedure'])
 expected=[dict(start=hex(start),end=hex(end-1))]
 assert info['entrypoint']==hex(start)and info['body']['ranges']==expected and info['body']['total_bytes']==sum(int(q['end'],16)-int(q['start'],16)+1 for q in expected)
for i in range(5,10):
 tool=json.loads((P/f'failed-{i:03d}-procedure_info.json').read_text());error=json.loads(tool['content'][0]['text'])['error']
 assert error['code']=='invalid_request' and error['retryable']is False
 assert error['details']['operation']=='procedure_info' and error['details']['issues']==[dict(path=['detail'],reason='unknown_argument')]
# Initial info requests had an unsupported detail argument. Keep the failed
# envelopes unchanged; corrected info-only batch is separate, not a clean rewrite.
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
    assert start<=dst<end and dst in ins;branches+=1
assert {d for a,d in direct_calls}=={0x100b42b2,0x100d31f0,0x100b42bb,0x10057920,0x100b42a4,0x1007d400,0x100b42c0,0x1000c900,0x10069630}
assert raw(0x100b42b2,9)==bytes.fromhex('558bec5de910020000')
rel(0x100b42b6,0x100b44cb,0xe9);rel(0x100b42bb,0x100b5745,0xe9)
assert [q['value']for q in e['literals']]==['Too many entries in decal info file (%d max)\n','gfx/decals/%s.tga','Missing decal texture %s!\n']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
points={0x100578b9:'mul edx',0x100578bb:'seto cl',0x100578c0:'or ecx,eax',0x100578cb:'shl esi,0x4',0x100578d2:'mov DWORD PTR [edi+0x14],eax',0x100578d6:'call 0x100d31f0',0x100578e3:'mov DWORD PTR [edi+0x10],eax',0x100578e8:'mov DWORD PTR ds:0x101be940,edi',0x100578f1:'ret 0xc',0x10057923:'push DWORD PTR [esi+0x14]',0x1005792b:'mov esi,DWORD PTR [esi+0x10]',0x10057937:'call 0x10057920',0x1005793f:'call 0x100b42a4',0x1005868d:'call 0x10057920',0x10058695:'call 0x100b42a4',0x100586a0:'mov DWORD PTR ds:0x101bf348,0x0',0x100586aa:'mov DWORD PTR ds:0x101bf350,0x0',0x100586b4:'mov DWORD PTR ds:0x101bf34c,0x0',0x10059023:'add ebx,0x14',0x1005902a:'cmp eax,0x80',0x1005902f:'jl 0x10059071',0x10059059:'mov eax,DWORD PTR [eax*4+0x101be958]',0x1005908e:'call 0x10069630',0x1005909a:'jne 0x100590c3',0x100590ee:'mov DWORD PTR [ebx+0x101be958],edi',0x100590f4:'mov DWORD PTR ds:0x101be944,ecx'}
for a,t in points.items():at(a,t)
MASK=0xffffffff
value=lambda x:struct.unpack('<f',struct.pack('<I',x&MASK))[0]
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
bits=lambda f:struct.unpack('<I',struct.pack('<f',f))[0]
signed=lambda n:n-0x100000000 if n&0x80000000 else n
ordered=sorted(ins);nextpc={a:b for a,b in zip(ordered,ordered[1:])}
alias={'al':('eax',0),'ah':('eax',8),'bl':('ebx',0),'dl':('edx',0),'cl':('ecx',0)}
class VM:
 def __init__(self):
  self.r={r:0 for r in ['eax','ebx','ecx','edx','esi','edi','ebp','esp']+[f'xmm{i}'for i in range(8)]};self.r.update(ebp=0x9000,esp=0x8000,ecx=0xb000)
  self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.events=[]
  self.alloc_null=False;self.texture_id=77;self.memcpy_skip=False;self.poison_next=None
  self.put(0x101be940,0);self.put(0x101be944,0);self.put(0x10190600,0x11223344)
  self.put(0x8000,0xdeadbeef)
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
  if target==0x10057920:
   self.calls.append(('RecursiveCleanup',[],self.r['ecx']));self.invoke(target,{0x10057948});return
  name={0x100b42b2:'AllocateArray',0x100d31f0:'Copy',0x100b42bb:'ReleaseArray',0x100b42a4:'ReleaseObject',0x1000c900:'Format',0x10069630:'LoadTexture',0x1007d400:'Log',0x100b42c0:'Cookie'}.get(target);assert name is not None,hex(target)
  if name=='Cookie':self.calls.append((name,[],self.r['ecx']));return # not a cookie-check equivalence claim
  arity={'AllocateArray':1,'Copy':3,'ReleaseArray':1,'ReleaseObject':2,'Format':3,'LoadTexture':3,'Log':2}[name]
  args=[self.get(self.r['esp']+4*i)for i in range(arity)];self.calls.append((name,args,self.r['ecx']))
  if name=='AllocateArray':self.r['eax']=0 if self.alloc_null else 0xd000
  elif name=='Copy':
   dest,src,n=args;self.events.append(('copy',dest,src,n))
   if not self.memcpy_skip:
    assert n<=2048 and (dest!=0 or n==0)
    payload=[self.get(src+i,1)for i in range(n)]
    for i,b in enumerate(payload):self.put(dest+i,b,1)
   self.r['eax']=dest
   if hasattr(self,'copy_head_override'):self.put(0x101be940,self.copy_head_override)
  elif name=='ReleaseArray':
   self.events.append(('array',args[0]))
   if self.poison_next is not None:self.put(0xb010,self.poison_next)
  elif name=='ReleaseObject':
   assert args[1]==28;self.events.append(('object',args[0]))
  elif name=='Format':
   dst,fmt,nameptr=args;assert fmt==0x1014c2f4
   out='gfx/decals/'+self.string(nameptr)+'.tga';self.text(dst,out);self.r['eax']=len(out)
  elif name=='LoadTexture':
   assert args[1:]==[1,0];self.events.append(('texture',self.string(args[0])))
   self.r['eax']=self.texture_id
   if hasattr(self,'load_count_override'):self.put(0x101be944,self.load_count_override)
  elif name=='Log':self.r['eax']=0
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
   elif op in('je','jne','jl','jg','ja','jnp','js','jns','jle','jp','jbe'):
    take={'je':self.z,'jne':not self.z,'jl':self.s!=self.o,'jg':not self.z and self.s==self.o,'ja':not self.c and not self.z,'jnp':not self.p,'js':self.s,'jns':not self.s,'jle':self.z or self.s!=self.o,'jp':self.p,'jbe':self.c or self.z}[op]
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
steps=0;constructor_cases=0;cleanup_cases=0;reset_cases=0;cache_cases=0

def ctor(name,count,head=0):
 v=VM();v.text(0xa000,name);v.put(0x8004,0xa000);v.put(0x8008,count);v.put(0x800c,0xe000);v.put(0x101be940,head)
 if count<=64:
  for i in range(count*16):v.put(0xe000+i,(i*17+3)&255,1)
 return v
for name in ['', 'bullet','x'*15,'x'*16]:
 for count in [0,1,2,64]:
  v=ctor(name,count,0xc001);v.run(0x10057890,0x100578f1)
  assert v.r['eax']==0xb000 and v.r['esp']==0x8000 and v.r['ebp']==0x9000
  assert named(v,'AllocateArray')==[[count*16]] and named(v,'Copy')==[[0xd000,0xe000,count*16]]
  assert v.get(0xb018)==count and v.get(0xb014)==0xd000 and v.get(0xb010)==0xc001 and v.get(0x101be940)==0xb000
  assert all(v.get(0xb000+i,1)==ord(c)for i,c in enumerate(name))
  assert all(v.get(0xd000+i,1)==v.get(0xe000+i,1)for i in range(count*16))
  if len(name)<16:assert v.get(0xb000+len(name),1)==0
  else:assert v.get(0xb010,1)==1 # NUL overwritten by next low byte
  steps+=v.steps;constructor_cases+=1
# Overflow only observes the caller's exact arguments; allocation/copy are mocks.
for count in [0xfffffff,0x10000000,0x10000001,0xffffffff]:
 v=ctor('a',count);v.memcpy_skip=True;v.run(0x10057890,0x100578f1)
 assert named(v,'AllocateArray')==[[count*16 if count<=0xfffffff else MASK]]
 assert named(v,'Copy')==[[0xd000,0xe000,(count<<4)&MASK]]
 steps+=v.steps;constructor_cases+=1
v=ctor('a',1);v.alloc_null=True;v.run(0x10057890,0x100578d6)
assert [v.get(v.r['esp']+4*i)for i in range(3)]==[0,0xe000,16] and v.get(0x101be940)==0
steps+=v.steps;constructor_cases+=1 # stop BEFORE copy(NULL,...), no fictional successful allocation
v=ctor('a',1,0xc001);v.copy_head_override=0xc101;v.run(0x10057890,0x100578f1)
assert v.get(0xb010)==0xc101;steps+=v.steps;constructor_cases+=1

# Actual nested native recursion, deterministic observation of memory-release calls.
for entry in [0x10057920,0x10058680]:
 for n in range(1,7):
  v=VM();v.put(0x101be940,0xb000);v.put(0x101cbf68,7);v.put(0x101be944,9)
  for i in range(n):v.put(0xb010+0x100*i,0xb000+0x100*(i+1)if i+1<n else 0);v.put(0xb014+0x100*i,0xd000+0x100*i)
  v.run(entry,0x10057948 if entry==0x10057920 else 0x1005869e)
  expected=[('array',0xd000+0x100*i)for i in range(n)]+[('object',0xb000+0x100*i)for i in reversed(range(0 if entry==0x10058680 else 1,n))]
  assert v.events==expected and v.get(0x101be940)==0xb000 and v.get(0x101cbf68)==7 and v.get(0x101be944)==9
  assert v.r['esp']==0x8000;steps+=v.steps;cleanup_cases+=1
v=VM();v.run(0x10058680,0x1005869e);assert not v.calls and v.r['esp']==0x8000;steps+=v.steps;cleanup_cases+=1
# The destructor reads next AFTER releasing array, not before.
v=VM();v.put(0xb014,0xd000);v.put(0xb010,0xb100);v.poison_next=0;v.run(0x10057920,0x10057948)
assert v.events==[('array',0xd000)];steps+=v.steps;cleanup_cases+=1
# Reset only three counters; neither group-list head, loaded latch nor texture cache.
for original in [0,1,MASK]:
 v=VM();targets=[0x101bf348,0x101bf350,0x101bf34c];guards=[0x101be940,0x101be944,0x101cbf68]
 for a in targets+guards:v.put(a,original)
 before=dict(v.mem);v.run(0x100586a0,0x100586be)
 assert all(v.get(a)==0 for a in targets)and all(v.get(a)==original for a in guards)
 assert all(v.mem[a]==b for a,b in before.items()if not any(t<=a<t+4 for t in targets))
 assert not v.calls;steps+=v.steps;reset_cases+=1

RETURNS={0x10059055,0x10059070,0x100590c2,0x1005910c}
def texture(v,name):
 v.text(0xa000,name);v.put(0x8004,0xa000);v.r.update(esp=0x8000,ebp=0x9000)
 v.run(0x10058fc0,RETURNS);assert v.r['esp']==0x8000 and v.r['ebp']==0x9000
 return v.r['eax']
def add_cache(v,names):
 v.put(0x101be944,len(names))
 for i,(name,ident)in enumerate(names):v.text(0x101be948+20*i,name);v.put(0x101be958+20*i,ident)
# Case-sensitive first match and capacity checked only after full miss.
for count in [0,1,3,127,128]:
 for query in ['a','A','missing']:
  v=VM();entries=[('a'if i==0 else 'x'+str(i),200+i)for i in range(count)];add_cache(v,entries);before=dict(v.mem)
  out=texture(v,query)
  hit=count>0 and query=='a';full=count>=128 and not hit
  assert out==(200 if hit else 0 if full else 77)
  assert len(named(v,'LoadTexture'))==int(not hit and not full)
  assert v.get(0x101be944)==count+int(not hit and not full)
  if hit or full:assert all(v.mem[a]==b for a,b in before.items())
  else:assert v.events==[('texture','gfx/decals/'+query+'.tga')]
  if full:assert named(v,'Log')==[[0x1014c2c4,128]]
  steps+=v.steps;cache_cases+=1
# Duplicate returns first entry, no lowercasing.
v=VM();add_cache(v,[('a',101),('a',202)]);assert texture(v,'a')==101 and not named(v,'LoadTexture');steps+=v.steps;cache_cases+=1
# Failure is not cached; the following request retries.
v=VM();v.texture_id=0;assert texture(v,'a')==0 and v.get(0x101be944)==0
assert named(v,'Log')[0][0]==0x1014c308
v.texture_id=99;assert texture(v,'a')==99 and v.get(0x101be944)==1 and len(named(v,'LoadTexture'))==2
steps+=v.steps;cache_cases+=1
# Allowed16-byte name vs actual NUL overwritten by ID. IDs with low-byte0 hit.
for length in [0,1,15,16]:
 for ident in [77,256]:
  v=VM();v.texture_id=ident;name='x'*length;assert texture(v,name)==ident;assert texture(v,name)==ident
  misses=2 if length==16 and ident&255 else 1
  assert len(named(v,'LoadTexture'))==misses and v.get(0x101be944)==misses
  steps+=v.steps;cache_cases+=1
# Constructor's16-byte alias likewise depends on next pointer's lowbyte.
for head in [0,0xc001,0xc100]:
 v=ctor('x'*16,1,head);v.run(0x10057890,0x100578f1)
 if head:v.text(head,'other');v.put(head+0x10,0)
 v.put(0x8004,0xa000);v.r.update(esp=0x8000,ebp=0x9000);v.run(0x10058cc0,{0x10058d0b,0x10058d11})
 assert v.r['eax']==(0xb000 if head&255==0 else 0);steps+=v.steps;constructor_cases+=1
# Callback changes count AFTER capacity check: native re-reads it, no recheck.
v=VM();v.load_count_override=128;assert texture(v,'a')==77 and v.get(0x101be944)==129 and v.get(0x101be958+128*20)==77
steps+=v.steps;cache_cases+=1
# Damaged negative count isn't rejected by signed gates (memory model only).
v=VM();v.put(0x101be944,MASK);assert texture(v,'a')==77 and v.get(0x101be944)==0 and v.string(0x101be948-20)=='a'
assert 0x101be958-20==0x101be944 # index-1 ID overlaps count; final count store overwrites ID
steps+=v.steps;cache_cases+=1
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=5,source_c=5,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constructor_cases=constructor_cases,cleanup_cases=cleanup_cases,reset_cases=reset_cases,cache_cases=cache_cases,native_subset_steps=steps,checks=['independent PE/SHA/REA boundaries; failed schema requests retained plus corrected info batch','all direct transfers and normal call/return ABI','native recursive teardown and exact stale pointer/order behavior','allocation overflow size vs wrapped copy size; stop before NULL copy','16-byte alias/cache termination overwrite with known native group lookup','128 cache limit,existing hit,failure retry and count re-read after external loader'],unresolved=['allocation retry/exceptions and actual memcpy/free implementation','outer teardown/reset safety and all indirect callers','engine GL lifecycle/context loss and renderer behavior','corrupt input behavior outside selected instruction model fixtures'])))
