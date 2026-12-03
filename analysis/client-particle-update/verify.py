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
primary='100943d0 10094120 10094070 10094020'.split()
ends=[0x10094461,0x100943d0,0x1009411d,0x1009406c]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==4 and len(e['ranges'])==6
meta=json.loads((R/'decompiled/client/captures/particle-update-native/capture.json').read_text());assert len(meta['functions'])==4 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',12)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/particle-update-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x10091130,0x10094020,0x10094770,0x100944a0,0x100b42a4,0x10090c30}





assert e['constants']==[dict(address='0x1013ccf0',size=4,value=1.)]
assert raw(0x1013ccf0,4)==struct.pack('<f',1.) and raw(0x1013e430,16)==struct.pack('<4I',*[0x80000000]*4)
assert [q['value']for q in e['literals']]==['sprites/stmbal1.spr','error: cant load sprite sprites/stmbal1.spr\n']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
def apis(path,start,end,data=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end)];result=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:result.append(m[1])
 return result
api=apis('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for a,n in {0x101b2608:'pfnSPR_Load',0x101b2690:'GetViewAngles',0x101b26a8:'Con_Printf',0x101b26e0:'GetClientTime',0x101b2700:'GetSpritePointer',0x101b2750:'pTriAPI'}.items():assert api[(a-0x101b2608)//4]==n
api=apis('external/hlsdk-portable/common/triangleapi.h','typedef struct triangleapi_s','} triangleapi_t')
for off,n in {4:'RenderMode',8:'Begin',12:'End',0x10:'Color4f',0x18:'TexCoord2f',0x28:'CullFace',0x2c:'SpriteTexture'}.items():assert api[(off-4)//4]==n
h=(R/'external/hlsdk-portable/common/triangleapi.h').read_text();assert re.search(r'TRI_NONE\s*=\s*1',h)and re.search(r'#define\s+TRI_QUADS\s+2',h)
h=(R/'external/hlsdk-portable/common/const.h').read_text();mode=re.search(r'kRenderNormal,(.*?)kRenderTransAdd,',h,re.S)[1];assert len(re.findall(r'kRender\w+',mode))==4
h=(R/'external/hlsdk-portable/common/com_model.h').read_text();assert re.search(r'#define\s+MAX_MODEL_NAME\s+64',h)
body=h[h.index('typedef struct model_s'):];body=body[body.index('{')+1:body.index('numframes;')+len('numframes')];body=re.sub(r'/\*.*?\*/|//[^\n]*','',body,flags=re.S)
assert re.sub(r'\s+',' ',body).strip()=='char name[ MAX_MODEL_NAME ]; qboolean needload; modtype_t type; int numframes'
# Explicit checkpoints for return ABI and selected state/order decisions; all
# direct transfers and complete instruction bytes are checked above.
points={0x100943fd:'jp 0x10094440',0x1009440b:'jp 0x10094440',0x10094411:'mov DWORD PTR [eax],0x0',0x10094417:'mov DWORD PTR [eax+0x4],0x3f800000',0x10094428:'mov DWORD PTR [eax],0x3f800000',0x10094459:'add esp,0x18',0x10094026:'cmp DWORD PTR [ebp+0x8],0x0',0x1009402c:'mov DWORD PTR ds:0x10556b98,0x0',0x1009403a:'cmp DWORD PTR ds:0x10556b98,0x0',0x1009405b:'add esp,0xc',0x1009405e:'mov DWORD PTR ds:0x10556b98,0x1',0x10094090:'subss xmm0,DWORD PTR [edi+0x4]',0x10094095:'push 0x1',0x100940cc:'call DWORD PTR [eax]',0x100940ce:'mov edi,DWORD PTR [esi+0x8]',0x100940d5:'push 0xc',0x100940d8:'call 0x100b42a4',0x100940e7:'mov DWORD PTR [ebx+0x8],edi',0x100940ec:'mov DWORD PTR [eax],edi',0x10094102:'movss DWORD PTR [eax+0x4],xmm0',0x10094111:'movss DWORD PTR [edi+0x4],xmm0',0x10094133:'divss xmm0,DWORD PTR [ecx+0x9c]',0x10094147:'jbe 0x10094154',0x10094151:'ret 0x8',0x1009417e:'ret 0x8',0x1009419a:'movd xmm0,DWORD PTR [edi+0x48]',0x100941aa:'cvttss2si esi,xmm0',0x1009421e:'mov edi,0x5',0x10094223:'add esi,0xc',0x10094238:'mulss xmm0,DWORD PTR [ebp+0x8]',0x10094250:'call 0x10094770',0x10094261:'movss DWORD PTR ds:0x10556b6c,xmm0',0x1009426e:'movss DWORD PTR ds:0x10556b7c,xmm0',0x1009427b:'movss DWORD PTR ds:0x10556b8c,xmm0',0x100942e6:'xorps xmm0,XMMWORD PTR ds:0x1013e430',0x100943a2:'add esi,0x1c',0x100943bd:'push edi',0x100943c6:'xor eax,eax',0x100943cd:'ret 0x8'}
for a,t in points.items():at(a,t)
MASK=0xffffffff
value=lambda x:struct.unpack('<f',struct.pack('<I',x&MASK))[0]
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
bits=lambda f:struct.unpack('<I',struct.pack('<f',f))[0]
signed=lambda n:n-0x100000000 if n&0x80000000 else n
ordered=sorted(ins);nextpc={a:b for a,b in zip(ordered,ordered[1:])}
alias={'al':('eax',0),'ah':('eax',8),'bl':('ebx',0)}
class VM:
 def __init__(self):
  self.r={r:0 for r in ['eax','ebx','ecx','edx','esi','edi','ebp','esp']+[f'xmm{i}'for i in range(8)]};self.r.update(ebp=0x9000,esp=0x9000,ecx=0xd000)
  self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.sprite=True;self.now=12.;self.matrix_calls=0;self.outcomes={};self.next_mutation={};self.released=[];self.corners=[]
  names=['SPR_Load','GetViewAngles','Print','GetClientTime','GetSpritePointer','RenderMode','Begin','End','Color4f','TexCoord2f','CullFace','SpriteTexture','Virtual']
  self.callbacks={0x600000+4*i:n for i,n in enumerate(names)};ids={n:a for a,n in self.callbacks.items()}
  for a,n in {0x101b2608:'SPR_Load',0x101b2690:'GetViewAngles',0x101b26a8:'Print',0x101b26e0:'GetClientTime',0x101b2700:'GetSpritePointer'}.items():self.put(a,ids[n])
  self.put(0x101b2750,0xc000)
  for off,n in {4:'RenderMode',8:'Begin',12:'End',0x10:'Color4f',0x18:'TexCoord2f',0x28:'CullFace',0x2c:'SpriteTexture'}.items():self.put(0xc000+off,ids[n])
  self.put(0x9000,0xdeadbeef);self.put(0xf000,ids['Virtual']);self.put(0xe048,8);self.put(0x10556b98,0)
  for q in e['raw']:
   for i,x in enumerate(bytes.fromhex(q['bytes_hex'])):self.mem[int(q['address'],16)+i]=x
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
 def invoke(self,start,ends):
  oldesp=self.r['esp'];self.r['esp']-=4;self.put(self.r['esp'],0xdeadbeef)
  self.run(start,ends);assert self.r['esp']==oldesp-4,(hex(start),hex(self.r['esp']),hex(oldesp))
  op=ins[self.pc].split();self.r['esp']+=4+(int(op[1],0)if len(op)>1 else 0)
 def call(self,target):
  if target in (0x10094770,0x10094020):
   name='VectorMA'if target==0x10094770 else'ViewCache';n=4 if name=='VectorMA'else 1
   args=[self.get(self.r['esp']+4*i)for i in range(n)];self.calls.append((name,args,self.r['ecx']))
   self.invoke(target,{0x100947b8}if name=='VectorMA'else{0x10094039,0x1009406b});return
  name=self.callbacks.get(target,{0x10091130:'Cross',0x10090c30:'Matrix',0x100b42a4:'Release',0x100944a0:'Corner'}.get(target));assert name is not None,hex(target)
  arity={'SPR_Load':1,'GetViewAngles':1,'Print':1,'GetClientTime':0,'GetSpritePointer':1,'RenderMode':1,'Begin':1,'End':0,'Color4f':4,'TexCoord2f':2,'CullFace':1,'SpriteTexture':2,'Cross':3,'Matrix':2,'Release':2,'Corner':4,'Virtual':2}[name]
  args=[self.get(self.r['esp']+4*i)for i in range(arity)];self.calls.append((name,args,self.r['ecx']));self.r['eax']=0
  if name=='SPR_Load':self.r['eax']=77 if self.sprite else 0
  elif name=='GetSpritePointer':assert args==[77];self.r['eax']=0xe000
  elif name=='GetClientTime':self.st0=bits(self.now)
  elif name=='GetViewAngles':
   for i,x in enumerate((10.,20.,30.)):self.put(args[0]+4*i,bits(x))
  elif name=='Matrix':
   assert args[1]==0x10556b60;assert[self.get(args[0]+4*i)for i in range(3)]==[bits(x)for x in (10.,20.,30.)]
   self.matrix_calls+=1
   for i in range(12):self.put(args[1]+4*i,bits(float(i))) # explicit matrix mock, no claim of native trigonometry
  elif name=='Cross':
   a,b,out=args;x=[value(self.get(a+4*i))for i in range(3)];y=[value(self.get(b+4*i))for i in range(3)]
   for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]:self.put(out+4*i,bits(f32(f32(x[j]*y[k])-f32(x[k]*y[j]))))
  elif name=='Virtual':
   node=self.r['ecx'];self.r['eax']=self.outcomes[node]
   if node in self.next_mutation:self.put(node+8,self.next_mutation[node])
   self.r['esp']+=8 # checked native RET8 contract of puff
  elif name=='Release':
   node,size=args;assert size==12;self.released.append(node)
   # Native caller unlinks only AFTER release. Confirm pointer still reachable.
   cur=self.get(0xb000);chain=[]
   while cur:assert cur not in chain;chain.append(cur);cur=self.get(cur+8)
   assert node in chain
  elif name=='Corner':
   assert args[3]==0x10556b60;self.corners.append((args[:3],[self.get(x)for x in (0x10556b6c,0x10556b7c,0x10556b8c)]))
 def run(self,pc,stop):
  while pc not in (stop if isinstance(stop,set)else{stop}):
   assert self.steps<15000,(hex(pc),self.calls)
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
   elif op=='cvttss2si':
    x=value(self.rd(ps[1]));import math
    self.wr(ps[0],0x80000000 if not math.isfinite(x)or x>=2147483648 or x< -2147483648 else int(x))
   elif op in('mulss','addss','subss','divss'):
    x,y=value(self.rd(ps[0])),value(self.rd(ps[1]))
    import math
    z=x*y if op=='mulss'else x+y if op=='addss'else x-y if op=='subss'else (x/y if y!=0 else float('nan')if x==0 or math.isnan(x)else math.copysign(float('inf'),x*math.copysign(1.,y)))
    self.wr(ps[0],bits(z))
   elif op=='fstp':assert self.st0 is not None;self.wr(tail,self.st0);self.st0=None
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
import math,itertools
steps=0;basis_cases=0
for normal in [(0.,0.,1.),(-0.,0.,-1.),(0.,-0.,float('nan')),(0.,0.,0.),(1.,2.,3.),(2.,0.,0.),(float('nan'),0.,1.),(0.,float('nan'),1.)]:
 v=VM()
 for a,x in {0x9008:0xa000,0x900c:0xb000,0x9010:0xb100}.items():v.put(a,x)
 for i,x in enumerate(normal):v.put(0xa000+4*i,bits(x))
 v.run(0x100943d3,{0x1009443f,0x10094460})
 outA=[value(v.get(0xb000+4*i))for i in range(3)];outB=[value(v.get(0xb100+4*i))for i in range(3)]
 fixed=normal[0]==0 and normal[1]==0
 if fixed:assert outA==[1.,0.,0.]and outB==[0.,1.,0.]and not v.calls
 else:
  assert named(v,'Cross')==[[0xa000,0x8ff4,0xb100],[0xb100,0xa000,0xb000]]
  if all(math.isfinite(x)for x in normal):
   x,y,z=normal;assert outA==[-x*z,-y*z,x*x+y*y]and outB==[y,-x,0.]
  else:assert any(math.isnan(x)for x in outA+outB)
 assert v.r['esp']==0x9004;steps+=v.steps;basis_cases+=1
# Vertical case must not load z; both outputs alias and B is written before A.
v=VM()
for a,x in {0x9008:0xa000,0x900c:0xb000,0x9010:0xb000,0xa000:bits(-0.),0xa004:0}.items():v.put(a,x)
v.run(0x100943d3,{0x1009443f,0x10094460});assert[v.get(0xb000+4*i)for i in range(3)]==[bits(1.),0,0];assert 0xa008 not in v.mem;steps+=v.steps;basis_cases+=1
# Cache resets touch only the flag, build lazily once, preserve dirty translation.
cache_cases=0
for reset,flag in [(1,1),(-1,0),(0,0),(0,1),(0,7)]:
 v=VM();v.put(0x9008,reset);v.put(0x10556b98,flag)
 for i in range(12):v.put(0x10556b60+4*i,0xdead0000+i)
 v.run(0x10094023,{0x10094039,0x1009406b})
 build=reset==0 and flag==0;assert v.matrix_calls==int(build)
 assert v.get(0x10556b98)==(0 if reset else 1 if build else flag)
 assert named(v,'GetViewAngles')==([[0x8ff4]]if build else[])and named(v,'Matrix')==([[0x8ff4,0x10556b60]]if build else[])
 if not build:assert[v.get(0x10556b60+4*i)for i in range(12)]==[0xdead0000+i for i in range(12)]
 assert v.r['esp']==0x9004;steps+=v.steps;cache_cases+=1
# Manager combinations include adjacent/head/tail/all removals and empty list.
manager_cases=0
for size in range(5):
 for outcomes in itertools.product((0,1),repeat=size):
  v=VM();v.r['ecx']=0xb000;nodes=[0xd000+0x100*i for i in range(size)];v.put(0xb000,nodes[0]if nodes else 0);v.put(0xb004,bits(10.));v.now=12.
  for i,node in enumerate(nodes):v.put(node,0xf000);v.put(node+8,nodes[i+1]if i+1<size else 0);v.outcomes[node]=outcomes[i]
  v.run(0x10094073,{0x1009410b,0x1009411c})
  kept=[n for n,o in zip(nodes,outcomes)if not o];assert v.released==[n for n,o in zip(nodes,outcomes)if o]
  chain=[];cur=v.get(0xb000)
  while cur:chain.append(cur);cur=v.get(cur+8)
  assert chain==kept and v.get(0xb004)==bits(12.)and v.get(0x10556b98)==0
  assert named(v,'Virtual')==[[bits(12.),bits(2.)]]*size and named(v,'ViewCache')==[[1]]
  assert v.r['esp']==0x9004;steps+=v.steps;manager_cases+=1
# Callback changes next: original reads it after call, bypassing second node.
v=VM();v.r['ecx']=0xb000;v.put(0xb000,0xd000);v.put(0xb004,bits(15.));v.now=12.
for node,nxt in [(0xd000,0xd100),(0xd100,0)]:v.put(node,0xf000);v.put(node+8,nxt);v.outcomes[node]=0
v.next_mutation[0xd000]=0;v.run(0x10094073,{0x1009410b,0x1009411c});assert named(v,'Virtual')==[[bits(12.),bits(-3.)]]and v.get(0xb004)==bits(12.);steps+=v.steps;manager_cases+=1

def puff(now,dt,lifetime=2.,start=10.,sprite=True):
 v=VM();v.sprite=sprite;v.r['ecx']=0xd000;v.put(0x9008,bits(now));v.put(0x900c,bits(dt));v.put(0xd004,bits(start));v.put(0xd09c,bits(lifetime));v.put(0xd098,bits(.1))
 for i,x in enumerate((.4,.27,.14)):v.put(0xd0a0+4*i,bits(x))
 for i in range(5):
  for j,x in enumerate((10.+i,20.+i,30.+i,1.,2.,3.,4.+i)):v.put(0xd00c+28*i+4*j,bits(x))
 v.run(0x10094123,{0x10094151,0x1009417e,0x100943cf-2})
 return v
# Full live puff path with nested native ViewCache and VectorMA bodies; engine and
# corner submission are explicit mocks. Observe 20 UV/corner pairs and translation.
puff_cases=0
for now,dt in [(10.,0.),(11.,.25),(12.,-.5),(9.,.25)]:
 v=puff(now,dt);t=f32(f32(now-10.)/2.);assert v.r['eax']==0
 assert named(v,'SPR_Load')==[[0x10151c50]]and named(v,'GetSpritePointer')==[[77]]
 assert named(v,'SpriteTexture')==[[0xe000,int(f32(8.*t))&MASK]]
 assert named(v,'RenderMode')==[[5],[0]]and named(v,'Begin')==[[2]]and named(v,'End')==[[]]and named(v,'CullFace')==[[1]]
 assert named(v,'Color4f')==[[bits(x)for x in (.4,.27,.14,.1)]]and v.matrix_calls==1
 assert named(v,'TexCoord2f')==[[bits(u),bits(w)]for u,w in [(0.,0.),(0.,1.),(1.,1.),(1.,0.)]]*5
 assert len(v.corners)==20 and len(named(v,'VectorMA'))==5
 for i in range(5):
  position=[bits(f32(f32(float(j+1)*dt)+(10.*(j+1)+i)))for j in range(3)]
  extent=bits(f32((4.+i)*t));neg=extent^0x80000000
  expected=[[0,extent,extent],[0,extent,neg],[0,neg,neg],[0,neg,extent]]
  assert v.corners[i*4:(i+1)*4]==[(corner,position)for corner in expected]
  assert[v.get(0xd00c+28*i+4*j)for j in range(3)]==position
 assert v.r['esp']==0x9004;steps+=v.steps;puff_cases+=1
for now,lifetime,sprite,expected in [(12.01,2.,True,1),(11.,2.,False,1),(11.,0.,True,1),(10.,0.,True,0),(float('nan'),2.,True,0),(11.,-2.,True,0)]:
 v=puff(now,0.,lifetime=lifetime,sprite=sprite);assert v.r['eax']==expected
 if expected:
  assert not v.corners and not named(v,'VectorMA')and v.matrix_calls==0
  assert named(v,'Print')==([[0x10151c64]]if not sprite else[])
 else:
  assert len(v.corners)==20
  if math.isnan(now)or lifetime==0:assert named(v,'SpriteTexture')==[[0xe000,0x80000000]]
 steps+=v.steps;puff_cases+=1
# Already-reviewed helpers rechecked without new REVIEW: exact in-place output and
# raw sign XOR including NaN payload, signed zero, infinity.
helper_cases=0
for dst in (0xa000,0xb000,0xc100):
 v=VM()
 for a,x in {0x9008:0xa000,0x900c:bits(.5),0x9010:0xb000,0x9014:dst}.items():v.put(a,x)
 for i in range(3):v.put(0xa000+4*i,bits(float(i+1)));v.put(0xb000+4*i,bits(float(i+4)))
 v.run(0x10094773,0x100947b8);assert[value(v.get(dst+4*i))for i in range(3)]==[3.,4.5,6.];steps+=v.steps;helper_cases+=1
v=VM();v.put(0x9008,0xa000);values=[0x7fc12345,0x80000000,0x7f800000]
for i,x in enumerate(values):v.put(0xa000+4*i,x)
v.run(0x10094733,0x10094764);assert[v.get(0xa000+4*i)for i in range(3)]==[x^0x80000000 for x in values];steps+=v.steps;helper_cases+=1
report=dict(result='PASS',target_executed=False,primary_bodies=4,source_c=4,assembly_ranges=6,already_reviewed_support_bodies=2,verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=1,basis_cases=basis_cases,view_cache_cases=cache_cases,manager_cases=manager_cases,puff_cases=puff_cases,known_helper_cases=helper_cases,native_subset_steps=steps,checks=['independent PE/SHA/REA full boundaries','SDK32 engine/triangle API and model frame offset','all direct transfers plus field/ABI checkpoints','native basis control/stack with explicit cross oracle','native lazy cache with matrix/engine mock','native list removal/publication order and post-callback next read','complete selected puff instruction paths with native nested VectorMA/cache, mocked engine/corner','all20UV/corner pairs and bitwise signs, no lifetime/alpha/frame clamp inferred'],unresolved=['100944a0 transformed corner submission','manager initialization and outer frame call order','engine sprite/triangle callbacks and rendering fidelity','FP exception policy and real runtime equivalence'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(report,ensure_ascii=False))
