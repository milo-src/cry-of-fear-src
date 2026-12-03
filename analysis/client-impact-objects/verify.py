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
primary='10012340 10093e20 10094000 10057da0'.split()
ends=[0x10012399,0x10093fd3,0x1009401c,0x100584e2]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==4 and len(e['ranges'])==4
meta=json.loads((R/'decompiled/client/captures/impact-objects-native/capture.json').read_text());assert len(meta['functions'])==4 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',8)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/impact-objects-native'/f['file'];assert sha(p)==f['sha256']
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
   else:assert start<=dst<end and dst in ins;branches+=1
assert {d for a,d in direct_calls}=={0x1010ba73,0x100943d0,0x10094770,0x10059110,0x1007d400,0x100b42c0,0x10058cc0,0x10058e10,0x10058e40,0x100f84f0,0x10094730,0x100579c0,0x10057990,0x10057950}




# Native constants and exact RTTI; only one vtable slot is claimed here.
assert [(q['size'],q['value'])for q in e['constants']]==[(4,-1.),(8,.7),(4,0.)]
for q in e['constants']:assert struct.unpack('<d'if q['size']==8 else'<f',raw(int(q['address'],16),q['size']))[0]==q['value']
assert raw(0x1013e430,16)==struct.pack('<4I',*[0x80000000]*4)
assert struct.unpack('<2I',raw(0x10151c48,8))==(0x1016fedc,0x10094120)
assert struct.unpack('<5I',raw(0x1016fedc,20))[:4]==(0,0,0,0x10192544)
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert [q['value']for q in e['literals']]==['Too many decals in cache!\n','Warning: too many static decals on level!\n','.?AVCSmokePuff@@']
h=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();h=h[h.index('typedef struct cl_enginefuncs_s'):h.index('} cl_enginefunc_t')];api=[]
for line in h.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)or re.search(r'\*\s*(p\w+)\s*;',line)
 if m:api.append(m[1])
for a,n in {0x101b26dc:'GetEntityByIndex',0x101b26e0:'GetClientTime',0x101b2714:'pfnRandomFloat',0x101b26a8:'Con_Printf'}.items():assert api[(a-0x101b2608)//4]==n
points={
0x10012346:'mov edi,DWORD PTR ds:0x101ada80',0x1001234e:'sub edi,0x1',0x10012353:'lea eax,[edi+ebx*1]',0x10012356:'cdq',0x10012357:'sub eax,edx',0x1001235b:'sar esi,1',0x1001235d:'imul eax,esi,0xd',0x10012360:'push 0xc',0x10012362:'add eax,0x101ada88',0x10012389:'mov al,0x43',0x1001238e:'mov al,BYTE PTR [esi+0x101af488]',
0x10093e4e:'mov DWORD PTR [esi],0x10151c4c',0x10093eb5:'mov esi,0x5',0x10093ebf:'xorps xmm0,XMMWORD PTR ds:0x1013e430',0x10093fbc:'add edi,0x1c',0x10093fd0:'ret 0x40',0x10094019:'ret 0x4',
0x10057dba:'mov eax,ds:0x101bf360',0x10057dc4:'movss xmm0,DWORD PTR [eax+0xc]',0x10057dc9:'ucomiss xmm0,DWORD PTR ds:0x1013ccec',0x10057dd2:'test ah,0x44',0x10057dd5:'jnp 0x10058354',0x10057de0:'push 0x0',0x10057deb:'mov ebx,DWORD PTR [eax+0xb94]',0x10057df5:'test ebx,ebx',0x10057df7:'jne 0x10057e95',0x10057dfd:'mov edi,DWORD PTR ds:0x101bf354',0x10057e03:'cmp edi,0x100',0x10057e09:'jl 0x10057e2d',0x10057e2d:'imul edx,edi,0x2c',0x10057e34:'mov al,BYTE PTR [esi]',0x10057e39:'mov BYTE PTR [ecx+esi*1+0x101c937f],al',0x10057e42:'jne 0x10057e34',0x10057e4d:'movq QWORD PTR [edx+0x101c9374],xmm0',0x10057e63:'movq QWORD PTR [edx+0x101c9368],xmm0',0x10057e74:'mov DWORD PTR [edx+0x101c9390],eax',0x10057e7a:'mov DWORD PTR ds:0x101bf354,edi',
0x10057ea6:'mov ecx,eax',0x10057eb7:'mov eax,DWORD PTR [edi+0x8]',0x10057ebf:'mov esi,DWORD PTR [edi+0x4]',0x10057efc:'imul ecx,ecx',0x10057f02:'imul eax,esi',0x10057f08:'add ecx,eax',0x10057f0e:'cvtdq2ps xmm0,xmm0',0x10057f11:'cvtps2pd xmm0,xmm0',0x10057f14:'ucomisd xmm1,xmm0',0x10057f1a:'sqrtsd xmm0,xmm0',0x10057f50:'imul ebx,DWORD PTR [ebx+0x70],0x5c',0x10057f54:'cvtsd2ss xmm7,xmm0',0x10057f9b:'cmp DWORD PTR [eax+0x74],ecx',0x10057fa4:'add ebx,DWORD PTR [eax+0xb4]',
0x10057fae:'test BYTE PTR [ebx],0x2',0x10057fb1:'mov eax,DWORD PTR [ebx-0x4]',0x10058020:'mulss xmm6,xmm3',0x10058047:'movsd xmm1,QWORD PTR ds:0x1013eea0',0x1005804f:'comisd xmm1,xmm0',0x10058053:'ja 0x100584be',0x10058073:'subss xmm2,xmm6',0x10058077:'comiss xmm0,xmm2',0x1005807a:'jbe 0x10058080',0x1005807c:'mulss xmm2,xmm3',0x10058080:'comiss xmm2,xmm7',0x10058083:'ja 0x100584be',0x10058089:'test BYTE PTR [ebx],0x14',0x10058092:'cmp DWORD PTR [ebx+0x4c],0x0',0x1005809c:'mov eax,DWORD PTR [ebx+0x1c]',0x100580b5:'lea edx,[edx+0x1c]',0x100580c7:'add ecx,0xc',
0x10058329:'test eax,eax',0x1005832b:'je 0x100584ba',0x10058331:'cmp DWORD PTR [ebp+0x24],0x0',0x10058335:'je 0x10058369',0x1005833e:'test ecx,ecx',0x10058340:'jne 0x10058476',0x10058346:'push 0x1014c44c',0x1005836b:'cmp DWORD PTR ds:0x101bf348,ecx',0x10058393:'cmp DWORD PTR [edx-0x1c],eax',0x100583a1:'cmp DWORD PTR [eax+0x4],ebx',0x100583ad:'cmp DWORD PTR [eax+0x8],esi',0x10058425:'movss xmm1,DWORD PTR [edi+0xc]',0x10058435:'comiss xmm0,xmm4',0x10058438:'jbe 0x1005844a',0x10058445:'comiss xmm0,xmm3',0x10058448:'ja 0x10058460',0x1005844f:'add edx,0x20',0x10058463:'add ecx,0x101c1368',0x10058479:'mov DWORD PTR [ecx],eax',0x100584b7:'mov DWORD PTR [ecx+0x1c],edi',0x100584c3:'add ebx,0x5c',0x100584ce:'cmp ecx,DWORD PTR [eax+0x74]',0x100584dd:'jmp 0x10057fae'}
for a,t in points.items():at(a,t)
# The following interpreter follows only the selected native ranges; mocked
# callees establish stack forwarding, never their actual arithmetic/engine behavior.
MASK=0xffffffff
value=lambda x:struct.unpack('<f',struct.pack('<I',x&MASK))[0]
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
bits=lambda f:struct.unpack('<I',struct.pack('<f',f))[0]
signed=lambda n:n-0x100000000 if n&0x80000000 else n
ordered=sorted(ins);nextpc={a:b for a,b in zip(ordered,ordered[1:])}
alias={'al':('eax',0),'ah':('eax',8),'bl':('ebx',0)}
class VM:
 def __init__(self):
  self.r={r:0 for r in ['eax','ebx','ecx','edx','esi','edi','ebp','esp']+[f'xmm{i}'for i in range(8)]};self.r.update(ebp=0x9000,esp=0x8000,ecx=0xd000)
  self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.mode='construct';self.rng=0;self.clips=0
  self.callbacks={0x600000:'RandomFloat',0x600004:'GetClientTime'}
  self.put(0x101b2714,0x600000);self.put(0x101b26e0,0x600004)
  for q in e['raw']:
   for i,b in enumerate(bytes.fromhex(q['bytes_hex'])):self.mem[int(q['address'],16)+i]=b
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
 def width(self,x):return 8 if x in alias or x.startswith('BYTE PTR') else 32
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
 def call(self,target):
  name=self.callbacks.get(target,{0x1010ba73:'Compare12',0x100943d0:'Basis',0x10094770:'VectorHelper',0x100579c0:'Clip'}.get(target));assert name is not None,hex(target)
  arity={'RandomFloat':2,'GetClientTime':0,'Compare12':3,'Basis':3,'VectorHelper':4,'Clip':9}[name]
  args=[self.get(self.r['esp']+4*i)for i in range(arity)];self.calls.append((name,args,self.r['ecx']))
  if name=='RandomFloat':self.rng+=1;self.st0=bits(float(self.rng));self.r['eax']=0
  elif name=='GetClientTime':
   assert self.get(0xb000)==0xd000 and self.get(0xd008)==0xf000 and self.get(0xd004)==0xdeadbeef
   self.st0=bits(123.25);self.r['eax']=0
  elif name=='Compare12':
   # ASCII test oracle only; original CRT locale behavior remains unresolved.
   def string(a):
    out=[]
    for i in range(args[2]):
     ch=self.get(a+i,1)
     if not ch:break
     out.append(ch)
    return bytes(out).lower()
   x,y=string(args[0]),string(args[1]);self.r['eax']=((x>y)-(x<y))&MASK
  elif name=='Basis':
   assert args==[0x9014,0x8fe4,0x8ff0]
   for a,vec in [(args[1],(1.,0.,0.)),(args[2],(0.,1.,0.))]:
    for i,x in enumerate(vec):self.put(a+4*i,bits(x))
  elif name=='VectorHelper':
   # Mock arithmetic allows checking native forwarding/alias/order, not helper equivalence.
   x,scale,y,out=args
   for i in range(3):self.put(out+4*i,bits(f32(value(self.get(x+4*i))+f32(value(scale)*value(self.get(y+4*i))))))
  elif name=='Clip':
   self.r['eax']=[0,5,MASK,3][self.clips];self.clips+=1
 def run(self,pc,stop):
  while pc not in (stop if isinstance(stop,set)else{stop}):
   assert self.steps<3000,(hex(pc),self.calls)
   t=ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=nextpc[pc];self.steps+=1
   if op in('mov','movss','movaps','movd'):self.wr(ps[0],self.rd(ps[1]))
   elif op in('movsx','movzx'):
    v=self.rd(ps[1]);w=self.width(ps[1]);self.wr(ps[0],v-(1<<w)if op=='movsx'and v&(1<<(w-1))else v)
   elif op=='lea':self.wr(ps[0],self.address(ps[1]))
   elif op in('add','sub','xor'):
    x,y=self.rd(ps[0]),self.rd(ps[1]);v=x+y if op=='add'else x-y if op=='sub'else x^y;self.wr(ps[0],v)
    if op=='sub':self.flag(x,y,self.width(ps[0]))
    elif op=='xor':self.flag(v,v,self.width(ps[0]),True)
   elif op=='pop':self.wr(tail,self.get(self.r['esp']));self.r['esp']+=4
   elif op=='cdq':self.r['edx']=MASK if self.r['eax']&0x80000000 else 0
   elif op=='sar':self.wr(ps[0],signed(self.rd(ps[0]))>>self.rd(ps[1]))
   elif op=='imul':self.wr(ps[0],self.rd(ps[1])*self.rd(ps[2])if len(ps)==3 else self.rd(ps[0])*self.rd(ps[1]))
   elif op=='neg':self.wr(tail,-self.rd(tail))
   elif op=='xorps':self.wr(ps[0],self.rd(ps[0])^self.rd(ps[1]))
   elif op=='cvtdq2ps':self.wr(ps[0],bits(float(signed(self.rd(ps[1])))))
   elif op in('mulss','addss','subss'):
    x,y=value(self.rd(ps[0])),value(self.rd(ps[1]));self.wr(ps[0],bits(x*y if op=='mulss'else x+y if op=='addss'else x-y))
   elif op=='fstp':assert self.st0 is not None;self.wr(tail,self.st0);self.st0=None
   elif op=='inc':self.wr(tail,self.rd(tail)+1)
   elif op in('cmp','test'):self.flag(self.rd(ps[0]),self.rd(ps[1]),self.width(ps[0]),op=='test')
   elif op=='push':v=self.rd(tail);self.r['esp']-=4;self.put(self.r['esp'],v)
   elif op=='call':self.call(self.rd(tail))
   elif op=='jmp':nxt=self.rd(tail)
   elif op in('je','jne','jl','jg','ja','jnp','js','jns','jle'):
    take={'je':self.z,'jne':not self.z,'jl':self.s!=self.o,'jg':not self.z and self.s==self.o,'ja':not self.c and not self.z,'jnp':not self.p,'js':self.s,'jns':not self.s,'jle':self.z or self.s!=self.o}[op]
    if take:nxt=int(tail,16)
   elif op=='fld':self.st0=self.rd(tail)
   elif op=='fldz':self.st0=0
   elif op=='ucomiss':
    x,y=(struct.unpack('<f',struct.pack('<I',self.rd(p)))[0]for p in ps)
    import math
    nan=math.isnan(x)or math.isnan(y);self.z=nan or x==y;self.p=nan;self.c=nan or x<y;self.s=self.o=False
   elif op=='lahf':self.wr('ah',(int(self.s)<<7)|(int(self.z)<<6)|(int(self.p)<<2)|2|int(self.c))
   elif op!='nop':raise AssertionError((hex(pc),t))
   pc=nxt
  return self

def named(v,n):return [a for k,a,c in v.calls if k==n]
steps=0;constructor_cases=0
for c in (7.,10.,15.,0.,-0.):
 v=VM();v.r.update(esp=0x9000,ecx=0xd000)
 inputs=[10.,20.,30.,0.,0.,1.,.8,.1,20.,50.,10.,20.,c,.4,.27,.14]
 for i,x in enumerate(inputs):v.put(0x9008+4*i,bits(x))
 for off in range(0,0xac,4):v.put(0xd000+off,0xdeadbeef)
 v.run(0x10093e23,0x10093fc8)
 assert v.get(0xd000)==0x10151c4c and v.get(0xd004)==v.get(0xd008)==0xdeadbeef
 assert [v.get(0xd098+i*4)for i in range(5)]==[bits(x)for x in [.1,.8,.4,.27,.14]]
 assert v.rng==20 and len(named(v,'Basis'))==1 and len(named(v,'VectorHelper'))==15
 assert v.r['esp']==0x8fdc # locals1c plus saved ESI/EDI8, all pending calls balanced
 rng_expected=[];helper_expected=[]
 for i in range(5):
  base=0xd00c+i*0x1c;vec=base+12
  assert [v.get(base+j*4)for j in range(3)]==[bits(x)for x in inputs[:3]]
  assert v.get(base+24)==bits(float(1+4*i))
  assert [v.get(vec+j*4)for j in range(3)]==[bits(float(4+4*i)),bits(float(3+4*i)),bits(float(2+4*i))]
  rng_expected += [[bits(10.),bits(20.)],[bits(20.),bits(50.)]]+[[bits(c)^0x80000000,bits(c)]]*2
  helper_expected += [[vec,bits(float(2+4*i)),0x9014,vec],[vec,bits(float(3+4*i)),0x8ff0,vec],[vec,bits(float(4+4*i)),0x8fe4,vec]]
 assert named(v,'RandomFloat')==rng_expected and named(v,'VectorHelper')==helper_expected
 steps+=v.steps;constructor_cases+=1
# Manager publication order and timestamp store; callback observes old timestamp.
v=VM();v.r['ecx']=0xb000;v.put(0xb000,0xf000);v.put(0x9008,0xd000);v.put(0xd004,0xdeadbeef)
v.run(0x10094003,0x10094017);assert v.get(0xb000)==0xd000 and v.get(0xd008)==0xf000 and v.get(0xd004)==bits(123.25)
assert named(v,'GetClientTime')==[[]];steps+=v.steps
# With NULL node, the first native write goes to address8, before publishing head
# or requesting time. The memory model records it; it does not emulate OS faults.
v=VM();v.r['ecx']=0xb000;v.put(0xb000,0xf000);v.put(0x9008,0)
v.run(0x10094003,0x1009400c);assert v.get(8)==0xf000 and v.get(0xb000)==0xf000 and not v.calls;steps+=v.steps
# Native binary-search paths with an explicit ASCII-only comparison stub.
lookup_cases=0
for n in range(18):
 table=[f'NAME{i:08d}'.encode()for i in range(n)]
 for name in table+[b'AAA',b'ZZZ',b'name00000000',b'NAME00000000trailing']:
  v=VM();v.put(0x101ada80,n);v.put(0x9008,0xe000);v.put(0x8000,0xdeadbeef)
  for i,t in enumerate(table):
   for j,b in enumerate(t+b'\0'):v.put(0x101ada88+i*13+j,b,1)
   v.put(0x101af488+i,ord('D')+i,1)
  for j,b in enumerate(name+b'\0'):v.put(0xe000+j,b,1)
  v.run(0x10012343,{0x1001238d,0x10012398})
  matches=[i for i,t in enumerate(table)if t[:12].lower()==name[:12].lower()]
  assert v.r['eax']&255==(ord('D')+matches[0]if matches else ord('C'))
  assert all(a[2]==12 and (a[1]-0x101ada88)%13==0 for a in named(v,'Compare12'))
  steps+=v.steps;lookup_cases+=1
# Four consecutive clipping calls including an early0 and a negative interim
# count. All arguments are recovered from native stack instructions.
v=VM();v.mode='clip';v.r['ebx']=0xb008
for i,x in enumerate([10.,20.,30.]):v.put(0x9008+4*i,bits(x))
for base,vec in [(0x8024,(1.,0.,0.)),(0x8030,(0.,1.,0.))]:
 for i,x in enumerate(vec):v.put(base+4*i,bits(x))
for a,x in {0x8020:0xe000,0xe008:4,0x803c:3,0x8040:2}.items():v.put(a,x)
v.run(0x100580d3,0x10058329)
expected_helpers=[[0x9008,bits(-2.),0x8024,0x8010],[0x9008,bits(2.),0x8024,0x8010],[0x9008,bits(-3.),0x8030,0x8010],[0x9008,bits(3.),0x8030,0x8010]]
assert named(v,'VectorHelper')==expected_helpers
expected_clips=[]
for inp,count,norm,point,out in [(0x8060,4,(1.,0.,0.),(8.,20.,30.),0x8360),(0x8360,0,(-1.,-0.,-0.),(12.,20.,30.),0x8060),(0x8060,5,(0.,1.,0.),(10.,17.,30.),0x8360),(0x8360,MASK,(-0.,-1.,-0.),(10.,23.,30.),0x8060)]:
 expected_clips.append([inp,count]+[bits(x)for x in norm+point]+[out])
assert named(v,'Clip')==expected_clips,(named(v,'Clip'),expected_clips)
assert v.r['esp']==0x8000 and v.r['eax']==3;steps+=v.steps
# Final record is raw bit copy, not the float-to-int conversions suggested by C.
v=VM();v.r.update(ecx=0xb000,ebx=0xc008,edi=0xe000)
pose=[0x7fc12345,0x80000000,1,0x7f800000,0xbf800000,0x3f123456]
for i,x in enumerate(pose):v.put(0x9008+4*i,x)
v.run(0x10058476,0x100584ba)
assert [v.get(0xb000+i*4)for i in range(8)]==[0xc000]+pose+[0xe000];steps+=v.steps
# Local NaN/ordered-gate and radius models correspond to the checked instructions.
# They are not engine/clipper tests; full function emulation is not claimed.
import math
radius_cases=0
for w,h in [(0,0),(3,4),(4097,4096),(46340,46340),(65536,1),(-2147483648,1)]:
 sum32=signed((w*w+h*h)&MASK);rounded=f32(float(sum32));rad=f32(math.sqrt(rounded))if rounded>=0 else None
 if (w,h)==(3,4):assert rad==5.
 if (w,h)==(65536,1):assert rad==1.
 if (w,h)==(46340,46340):assert rad is None # native library negative-sqrt path
 radius_cases+=1
# COMIS{S,D} JA is ordered greater; JBE includes unordered. Keep equality tests.
above=lambda x,y:not(math.isnan(x)or math.isnan(y))and x>y
gate_cases=0
for dot in [float('nan'),.69,.7,.71]:
 for distance in [float('nan'),-1.,0.,1.,2.]:
  accepted=not above(.7,dot)and not above(abs(distance),1.)
  if math.isnan(dot)and math.isnan(distance):assert accepted
  if dot==.7 and distance==1.:assert accepted
  gate_cases+=1
for delta in [float('nan'),0.,1.,2.]:
 assert above(1.,delta)==(not math.isnan(delta)and delta<1.)
 gate_cases+=1
report=dict(result='PASS',target_executed=False,primary_bodies=4,source_c=4,assembly_ranges=4,verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=len(e['constants']),rtti_type='CSmokePuff',constructor_cases=constructor_cases,lookup_cases=lookup_cases,manager_cases=2,clipping_stages=4,record_bit_copy_words=8,native_subset_steps=steps,radius_models=radius_cases,gate_models=gate_cases,checks=['independent PE/SHA/REA full boundaries','original RTTI and native constants','SDK32 engine API slots','all direct transfers and selected local control/field checkpoints','native constructor stack/loop through explicit mocked helpers','native binary search with ASCII-only comparison stub','native four-stage clipping argument/order forwarding, early0 still forwarded','manager head publication before timestamp and absence of NULL guard','record raw bit-copy and float/int boundary models'],unresolved=['CRT comparator locale, material table writers','basis/vector helper implementations, real engine PRNG','particle virtual consumer/update/destruction','custom decal lookup/cache replay/pools/clipper/renderer','runtime equivalence and platform FP exception policy'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(report,ensure_ascii=False))
