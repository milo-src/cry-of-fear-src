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
primary='100944a0 10094470 10093ff0 10059110 10058cc0'.split()
ends=[0x10094505,0x100944a0,0x10093ff5,0x10059441,0x10058d12]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==5 and len(e['ranges'])==8
meta=json.loads((R/'decompiled/client/captures/particle-decal-bootstrap-native/capture.json').read_text());assert len(meta['functions'])==5 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',12)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=False,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==10;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/particle-decal-bootstrap-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra'and q['provider']['version']=='12.1.4'
 info=next(x['normalized_result']for x in all_records if x['operation']=='procedure_info'and x['parameters']['procedure']==f['procedure'])
 expected=[dict(start=hex(start),end=hex(end-1))]
 assert info['entrypoint']==hex(start)and info['body']['ranges']==expected and info['body']['total_bytes']==sum(int(q['end'],16)-int(q['start'],16)+1 for q in expected)
bundle=json.loads((P/'rea-info-envelopes.json').read_text())
for f in meta['functions']:
 info=records[f['procedure_info_evidence_id']]
 assert any(v['result']['structuredContent']==info for v in bundle['records'].values())
 assert f['actual_entry']==info['normalized_result']['entrypoint'] and f['body']==info['normalized_result']['body']
for filename,op in [('failed-003-procedure_pseudo_code.json','procedure_pseudo_code'),('failed-009-procedure_info.json','procedure_info')]:
 tool=json.loads((P/filename).read_text());error=json.loads(tool['content'][0]['text'])['error']
 assert error['code']=='invalid_request' and error['retryable']is False and error['details']['operation']==op
 assert error['details']['issues'][0]['observed']['procedure']=='ram:0x10093fe0'
assert raw(0x10093fe0,3)==bytes.fromhex('8bc1c3') # support only; missing provider procedure not counted
assert raw(0x100578f1,3)==bytes.fromhex('c20c00') # constructor callee pops3 args; full body remains queued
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
    assert (start<=dst<end and dst in ins)or(a==0x10093ff0 and dst==0x10094470);branches+=1
assert {d for a,d in direct_calls}=={0x10091790,0x100b42a4,0x10053c70,0x1007d4d0,0x1007d400,0x10058fc0,0x100f7b50,0x100b44cb,0x10057890,0x100b42c0}
assert [(q['address'],q['size'],q['value'])for q in e['constants']]==[('0x1013c700',8,.5),('0x1013eee0',8,2.),('0x1013ccec',4,0.)]
for q in e['constants']:assert raw(int(q['address'],16),q['size'])==struct.pack('<d'if q['size']==8 else'<f',q['value'])
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
def apis(path,start,end,data=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end)];result=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:result.append(m[1])
 return result
api=apis('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for a,n in {0x101b2744:'COM_LoadFile',0x101b2748:'COM_ParseFile',0x101b274c:'COM_FreeFile',0x101b2750:'pTriAPI'}.items():assert api[(a-0x101b2608)//4]==n
api=apis('external/hlsdk-portable/common/triangleapi.h','typedef struct triangleapi_s','} triangleapi_t')
assert api[(0x20-4)//4]=='Vertex3f'
points={0x100944cf:'call 0x10091790',0x100944f4:'mov eax,DWORD PTR [eax+0x20]',0x100944fe:'add esp,0xc',0x10094485:'mov esi,DWORD PTR [eax+0x8]',0x10094488:'call 0x100b42a4',0x10094490:'mov DWORD PTR [edi],esi',0x10094497:'mov DWORD PTR [edi+0x4],0x0',0x10059159:'mov ecx,0x101be5f8',0x1005917d:'mov DWORD PTR ds:0x101cbf68,0x1',0x1005923e:'cmp ebx,0x40',0x10059241:'jl 0x1005925b',0x100592c1:'cmp ecx,0x10',0x10059309:'fstp QWORD PTR [ebp-0x5e4]',0x10059331:'fstp QWORD PTR [ebp-0x5e4]',0x1005935e:'fstp DWORD PTR [eax+0x8]',0x100593b6:'push 0x1c',0x100593cf:'je 0x100593e7',0x100593ee:'inc esi',0x10059405:'push DWORD PTR [ebp-0x5e8]',0x10058cff:'mov esi,DWORD PTR [esi+0x10]',0x10093ff0:'jmp 0x10094470'}
for a,t in points.items():at(a,t)
MASK=0xffffffff
value=lambda x:struct.unpack('<f',struct.pack('<I',x&MASK))[0]
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
bits=lambda f:struct.unpack('<I',struct.pack('<f',f))[0]
signed=lambda n:n-0x100000000 if n&0x80000000 else n
ordered=sorted(ins);nextpc={a:b for a,b in zip(ordered,ordered[1:])}
alias={'al':('eax',0),'ah':('eax',8),'bl':('ebx',0),'dl':('edx',0)}
class VM:
 def __init__(self):
  self.r={r:0 for r in ['eax','ebx','ecx','edx','esi','edi','ebp','esp']+[f'xmm{i}'for i in range(8)]};self.r.update(ebp=0x9000,esp=0x8000,ecx=0xb000)
  self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None
  self.tokens=[];self.texture_ids={'tex':77};self.file_ok=True;self.ready=True;self.null_alloc=False;self.constructed=[];self.parsed=[];self.released=[];self.vertices=[]
  self.callbacks={0x600000:'Load',0x600004:'Parse',0x600008:'Free',0x60000c:'Vertex'}
  for a,t in [(0x101b2744,0x600000),(0x101b2748,0x600004),(0x101b274c,0x600008),(0x101b2750,0xc000),(0xc020,0x60000c),(0x101bf360,0xa000),(0xa00c,bits(1.)),(0x101cbf68,0)]:self.put(a,t)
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
  if target==0x10091790:
   self.calls.append(('Transform',[self.get(self.r['esp']+4*i)for i in range(3)],self.r['ecx']))
   self.invoke(target,{0x10091828});return
  name=self.callbacks.get(target,{0x100b42a4:'Release',0x10053c70:'Ready',0x1007d4d0:'Log',0x1007d400:'Log',0x10058fc0:'Texture',0x100f7b50:'Number',0x100b44cb:'Allocate',0x10057890:'Construct'}.get(target));assert name is not None,hex(target)
  arity={'Load':3,'Parse':2,'Free':1,'Vertex':3,'Release':2,'Ready':0,'Log':1,'Texture':1,'Number':1,'Allocate':1,'Construct':3}[name]
  if name=='Log':arity={0x1014c324:1,0x1014c354:1,0x1014c384:3,0x1014c3b8:2,0x1014c3f0:2,0x1014c414:2}[self.get(self.r['esp'])]
  args=[self.get(self.r['esp']+4*i)for i in range(arity)];self.calls.append((name,args,self.r['ecx']));self.r['eax']=0
  if name=='Ready':assert self.r['ecx']==0x101be5f8;self.r['eax']=int(self.ready)
  elif name=='Load':
   assert args==[0x1014c338,5,0] and self.get(0x101cbf68)==1
   self.r['eax']=0x100000 if self.file_ok else 0
  elif name=='Parse':
   cursor,out=args;ix=cursor-0x100000;assert 0<=ix<=len(self.tokens),(hex(cursor),len(self.tokens))
   self.parsed.append((ix,out))
   if ix<len(self.tokens):self.text(out,self.tokens[ix]);self.r['eax']=cursor+1
  elif name=='Texture':self.r['eax']=self.texture_ids.get(self.string(args[0]),0)
  elif name=='Number':
   # Explicit numeric oracle for selected fixtures, NOT CRT parsing equivalence.
   try:self.st0=float(self.string(args[0]))
   except ValueError:self.st0=0.
  elif name=='Allocate':assert args==[0x1c];self.r['eax']=0 if self.null_alloc else 0x200000+0x100*len(self.constructed)
  elif name=='Construct':
   alias,count,src=args;assert self.r['ecx']!=0 and src==0x9000-0x5d0
   self.constructed.append((self.string(alias),[tuple(self.get(src+16*i+4*j)for j in range(4))for i in range(count)],src))
   self.r['esp']+=12 # bounded native constructor RET0xc independently retained
  elif name=='Free':assert args==[0x100000]
  elif name=='Release':
   node,size=args;assert size==12 and self.get(0xb000)==node
   self.released.append(node)
   # Poison next during free: caller must already have saved it.
   self.put(node+8,0xdeadbeef)
  elif name=='Vertex':self.vertices.append(tuple(args))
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
steps=0;corner_cases=0;clear_cases=0;lookup_cases=0;loader_cases=0
# Actual nested native VectorTransform; engine Vertex3f is an observation mock.
for xyz in [(0.,0.,0.),(1.,2.,3.),(-3.,.5,4.)]:
 for matrix in [(1.,0.,0.,10.,0.,1.,0.,20.,0.,0.,1.,30.),(2.,3.,4.,5.,6.,7.,8.,9.,10.,11.,12.,13.)]:
  v=VM();v.put(0x8000,0xdeadbeef)
  for i,x in enumerate(xyz):v.put(0x8004+4*i,bits(x))
  v.put(0x8010,0xd000)
  for i,x in enumerate(matrix):v.put(0xd000+4*i,bits(x))
  v.run(0x100944a0,0x10094504)
  expected=tuple(bits(sum(matrix[4*j+k]*xyz[k]for k in range(3))+matrix[4*j+3])for j in range(3))
  assert v.vertices==[expected]and v.r['esp']==0x8000 and v.r['ebp']==0x9000
  assert [k for k,a,c in v.calls]==['Transform','Vertex'];steps+=v.steps;corner_cases+=1
# Clear retains next before free, including thunk tail jump and empty list.
for entry in [0x10094470,0x10093ff0]:
 for n in range(6):
  v=VM();v.put(0xb000,0xd000 if n else 0);v.put(0xb004,0x7fc00000);v.put(0x10556b98,7)
  for i in range(n):v.put(0xd008+0x100*i,0xd000+0x100*(i+1)if i+1<n else 0)
  v.run(entry,0x1009449f)
  assert v.released==[0xd000+0x100*i for i in range(n)] and v.get(0xb000)==v.get(0xb004)==0
  assert v.get(0x10556b98)==7 and v.r['esp']==0x8000;steps+=v.steps;clear_cases+=1
# Two-byte-unrolled lookup, exact case, unsigned high bytes, duplicate precedence.
for names in [[],[''],['a'],['ab','abc','AB','ab'],['\x80x','\xffx','x'],['1234567890123456']]:
 for query in ['', 'a','ab','abc','AB','Ab','\x80x','\xffx','x','1234567890123456','12345678901234567']:
  v=VM();v.put(0x8000,0xdeadbeef);v.put(0x8004,0xa100);v.text(0xa100,query);v.put(0x101be940,0xd000 if names else 0)
  for i,name in enumerate(names):
   v.text(0xd000+0x100*i,name);v.put(0xd010+0x100*i,0xd000+0x100*(i+1)if i+1<len(names)else 0)
  snapshot=dict(v.mem);v.run(0x10058cc0,{0x10058d0b,0x10058d11})
  expected=0xd000+0x100*names.index(query)if query in names else 0
  assert v.r['eax']==expected and v.r['esp']==0x8000
  assert all(v.mem[a]==b for a,b in snapshot.items());assert not v.calls;steps+=v.steps;lookup_cases+=1
v=VM();v.put(0x8000,0);v.put(0x8004,0);v.put(0x101be940,0);v.run(0x10058cc0,{0x10058d0b,0x10058d11});assert v.r['eax']==0;steps+=v.steps;lookup_cases+=1

def load(tokens,**opts):
 v=VM();v.tokens=tokens
 for k,x in opts.items():
  if k=='cvar':v.put(0xa00c,bits(x))
  elif k=='latch':v.put(0x101cbf68,x)
  else:setattr(v,k,x)
 v.run(0x1005913e,0x10059425);assert v.r['esp']==0x8000
 return v

def accepted(v,attempts,constructs):
 global steps,loader_cases
 assert named(v,'Free')==[[0x100000]]
 assert named(v,'Log')[-1]==[0x1014c414,attempts]
 assert len(v.constructed)==constructs and v.get(0x101cbf68)==1
 steps+=v.steps;loader_cases+=1

# Gate ordered zero, GL manager, existing latch. NaN enters under masked FP.
for options in [dict(cvar=0.),dict(cvar=-0.),dict(ready=False),dict(latch=1),dict(latch=7)]:
 v=load([],**options);assert not named(v,'Load') and not named(v,'Free') and not v.constructed
 steps+=v.steps;loader_cases+=1
for x in [1.,-1.,float('nan')]:v=load([],cvar=x);accepted(v,0,0)
v=load([],file_ok=False);assert v.get(0x101cbf68)==1 and named(v,'Log')[-1]==[0x1014c354] and not named(v,'Free')
prior=len(v.calls);v.file_ok=True;v.run(0x1005913e,0x10059425);assert not any(k=='Load'for k,a,c in v.calls[prior:]);steps+=v.steps;loader_cases+=1
# Alias replay and numerical representation, including negative truncation.
v=load(['bullet','stone','{','tex','7','-9','1.25','}']);accepted(v,2,2)
assert [x[0]for x in v.constructed]==['bullet','stone']
assert all(x[1]==[(77,3,(-4)&MASK,bits(2.5))]for x in v.constructed)
assert v.constructed[0][2]==v.constructed[1][2]
assert [ix for ix,out in v.parsed]==list(range(8))+[0,1,8]
# FSTP double overwrites savedforwardcursor high half; closing token refreshes it.
assert v.get(0x9000-0x5e0)==0x100008
# Empty groups emit one warning per alias; no aliases construct nothing.
v=load(['a','b','{','}']);accepted(v,0,0);assert len([a for a in named(v,'Log')if a[0]==0x1014c3f0])==2
v=load(['{','tex','2','4','1','}']);accepted(v,0,0)
# Exactly16 accepted,17 rejected after all numeric tokens already consumed.
for length,expected in [(0,1),(16,1),(17,0)]:
 name='x'*length;v=load(['a','{',name,'2','4','1','}'],texture_ids={name:88});accepted(v,expected,expected)
 assert len(named(v,'Texture'))==expected
 assert len(named(v,'Number'))==3*expected
# Unknown texture consumes3fields but does not increment variants.
v=load(['a','{','missing','1','2','3','tex','4','6','2','}']);accepted(v,1,1)
assert v.constructed[0][1]==[(77,2,3,bits(4.))]
# NULL allocation skips constructor but increments reported attempts per alias.
v=load(['a','b','{','tex','2','4','1','}'],null_alloc=True);accepted(v,2,0);assert named(v,'Allocate')==[[28],[28]]
# At64 successful variants, overflow item and EACH numeric token are skipped.
v=load(['a','{']+['tex','2','4','1']*64+['overflow','10','20','30','}']);accepted(v,1,1)
assert len(v.constructed[0][1])==64 and len(named(v,'Texture'))==64
assert len([a for a in named(v,'Log')if a[0]==0x1014c384])==4
# All EOF positions discard incomplete group, Free original file exactly once.
row=['a','{','tex','2','4','1','}']
for cut in range(7):v=load(row[:cut]);accepted(v,0,0)
for cut in range(7):v=load(row+row[:cut]);accepted(v,1,1)
# Braces recognized by first byte only in name position. Numeric brace is an
# oracle0 conversion; native caller does not handle it as close-group syntax.
v=load(['a','{suffix','tex','2','4','1','}suffix']);accepted(v,1,1)
v=load(['a','{','tex','}','4','1','}']);accepted(v,1,1);assert v.constructed[0][1]==[(77,0,2,bits(2.))]
# Nonfinite conversions selected with masked SSE exceptions; no CRT claim.
v=load(['a','{','tex','nan','4294967296','0','}']);accepted(v,1,1);assert v.constructed[0][1]==[(77,0x80000000,0x80000000,0)]
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=5,source_c=5,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=len(e['constants']),corner_cases=corner_cases,clear_cases=clear_cases,lookup_cases=lookup_cases,loader_cases=loader_cases,native_subset_steps=steps,checks=['independent PE/SHA/REA body boundaries and retained exact2 provider failures','confirmed thunk entry independent of synthetic C name','SDK32 COM and Triangle API offsets','full selected native normal paths with shared byte stack, nested native VectorTransform','latch/aliases/EOF/64 token skipping/NULL allocation/count/numeric precision storage','exact case lookup and free-before-unlink with poisoned next'],unresolved=['native engine tokenizer and CRT numeric parser semantics','texture loader and full group constructor/ownership/unwind','FP exception policy and runtime rendering equivalence','particle manager initialization and outer frame call order'])))
