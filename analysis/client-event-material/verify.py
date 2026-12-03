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
primary='1004ea60 10057d40'.split()
ends=[0x1004f008,0x10057d9f]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==2 and len(e['ranges'])==4
meta=json.loads((R/'decompiled/client/captures/event-material-native/capture.json').read_text());assert len(meta['functions'])==2 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',4)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/event-material-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x10012340,0x100b44cb,0x10093e20,0x10094000,0x100b42c0,0x10057da0}



# Check the compact native dispatch independently of decompiler switch recovery.
targets=[0x1004ecfc,0x1004eeaf,0x1004ed48,0x1004eebc,0x1004ec22,0x1004edc6,0x1004ed57,0x1004ed0b,0x1004edd5,0x1004eecb]
material_map=[0,9,1,2,9,9,3,3,9,4,9,9,9,9,9,5,6,0,7,8]
assert e['switch_targets']==[hex(x)for x in targets] and struct.unpack('<10I',raw(0x1004f008,40))==tuple(targets)
assert e['material_map']==material_map and list(raw(0x1004f030,20))==material_map
assert [q['value']for q in e['constants']]==[20.,50.,10.,30.,60.,15.,35.,65.,7.,1.]
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
# Full normal flow is interpreted below; the prologue/unwind/epilogue are only byte checked.
points={0x1004ea65:'push 0x101347fe',0x1004ea77:'mov eax,ds:0x10190600',0x1004ec02:'movsx ecx,bl',0x1004ec08:'add ecx,0xffffffbc',0x1004ec0b:'cmp ecx,0x13',0x1004ec14:'movzx ecx,BYTE PTR [ecx+0x1004f030]',0x1004ec1b:'jmp DWORD PTR [ecx*4+0x1004f008]',0x1004ebe3:'mov BYTE PTR [ebp-0x84],bl',0x1004efda:'mov DWORD PTR [ebp-0x4],0xffffffff',0x1004efe6:'fld DWORD PTR [ebp-0x98]',0x1004eeb5:'fldz',0x1004efff:'call 0x100b42c0',0x1004f007:'ret',0x10093fd0:'ret 0x40',0x10057d56:'ucomiss xmm0,DWORD PTR ds:0x1013ccf0',0x10057d5d:'lahf',0x10057d5e:'test ah,0x44',0x10057d61:'jnp 0x10057d9d',0x10057d95:'call 0x10057da0',0x10057d9a:'add esp,0x20',0x10057d9e:'ret'}
for a,t in points.items():at(a,t)
assert not any(re.search(r'\[ebp\+0x8\]',t)for a,t in ins.items()if 0x1004ea60<=a<0x1004f008)

def api(path,start,end,data_members=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end,h.index(start))];out=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data_members:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:out.append(m[1])
 return out
engine=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for addr,n in {0x101b2698:'GetMaxClients',0x101b2718:'pfnRandomLong',0x101b2754:'pEfxAPI',0x101b2758:'pEventAPI'}.items():assert engine[(addr-0x101b2608)//4]==n
fx=api('external/hlsdk-portable/common/r_efx.h','struct efx_api_s','};');assert fx[0xa8//4]=='R_StreakSplash'
ev=api('external/hlsdk-portable/common/event_api.h','struct event_api_s','} event_api_t')
for off,n in {0x20:'EV_IndexFromTrace',0x24:'EV_GetPhysent',0x4c:'EV_TraceTexture'}.items():assert ev[(off-4)//4]==n
# Parse the relevant SDK32 layouts, without assuming host pointer width.
def clean(s):return re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
types={'int':(4,4),'float':(4,4),'qboolean':(4,4),'byte':(1,1),'short':(2,2),'unsigned short':(2,2),'vec3_t':(12,4),'char':(1,1),'pmplane_t':(16,4)}
macros={'MAX_INFO_STRING':256,'MAX_SCOREBOARDNAME':32,'MAX_QPATH':64}
def layout(body):
 offsets={};pos=0
 for decl in body.split(';'):
  decl=' '.join(decl.split());decl=re.sub(r'\[\s*(\w+)\s*\]',r'[\1]',decl);decl=re.sub(r'\*(\w+)',r'* \1',decl)
  if not decl:continue
  m=re.fullmatch(r'(.+?)\s+(\w+)(?:\[(\w+)\])?',decl);assert m,decl
  ty,name,n=m.groups();size,a=(4,4)if '*'in ty else types[ty];count=macros[n]if n in macros else int(n or 1)
  pos=(pos+a-1)//a*a;offsets[name]=pos;pos+=size*count
 return offsets,(pos+3)//4*4
h=clean((R/'external/hlsdk-portable/common/pmtrace.h').read_text());tr,sz=layout(re.search(r'struct pmtrace_s\s*\{(.*?)\};',h,re.S)[1].replace('inopen, inwater','inopen; qboolean inwater'))
assert sz==0x44 and {k:tr[k]for k in ['allsolid','fraction','endpos','plane','ent']}==dict(allsolid=0,fraction=0x10,endpos=0x14,plane=0x20,ent=0x30)
h=clean((R/'external/hlsdk-portable/pm_shared/pm_defs.h').read_text());ph,_=layout(re.search(r'typedef struct physent_s\s*\{(.*?)\}\s*physent_t;',h,re.S)[1].replace('mins, maxs','mins; vec3_t maxs'));assert ph['solid']==0x60

# Small explicit interpreter for these integer/bit-copy instruction subsets.
# External callees are mocks, not executed or claimed equivalent. No DLL loading.
# Native control flow is followed; unsupported instructions/missing memory fail.
MASK=0xffffffff
bits=lambda f:struct.unpack('<I',struct.pack('<f',f))[0]
signed=lambda n:n-0x100000000 if n&0x80000000 else n
ordered=sorted(ins);nextpc={a:b for a,b in zip(ordered,ordered[1:])}
alias={'al':('eax',0),'ah':('eax',8),'bl':('ebx',0)}
class VM:
 def __init__(self):
  self.r={r:0 for r in ['eax','ebx','ecx','edx','esi','edi','ebp','esp','xmm0']};self.r.update(ebp=0x9000,esp=0x8000,edi=0xa000)
  self.mem={};self.calls=[];self.steps=0;self.z=self.p=self.c=self.s=self.o=False;self.st0=None;self.classifier_input=None
  self.index=0;self.maxclients=32;self.material=0;self.physent=0xb000;self.allocation=0xd000;self.random=7
  self.texture=0xe000
  self.callbacks={0x600000:'IndexFromTrace',0x600004:'GetPhysent',0x600008:'TraceTexture',0x60000c:'GetMaxClients',0x600010:'RandomLong',0x600014:'StreakSplash'}
  for a,v in {0x101b2758:0x100000,0x101b2754:0x200000,0x100020:0x600000,0x100024:0x600004,0x10004c:0x600008,0x101b2698:0x60000c,0x101b2718:0x600010,0x2000a8:0x600014}.items():self.put(a,v)
  for q in e['raw']:
   for i,b in enumerate(bytes.fromhex(q['bytes_hex'])):self.mem[int(q['address'],16)+i]=b
  for a,v in {0x9008:123,0x900c:0xa000,0x9010:0xc000,0x9014:0xc100,0x9018:1,0xa030:0,0xb060:4}.items():self.put(a,v)
  # Include NaN payload, signed zero, infinity among opaque vector bit patterns.
  self.pose=[0x7fc12345,0x80000000,0x3f123456,0x7f800000,0xbf800000,0x00000001]
  for i,v in enumerate(self.pose):self.put(0xa014+i*4,v)
  self.string(b'CONCRETE')
 def put(self,a,v,n=4):
  for i in range(n):self.mem[(a+i)&MASK]=(v>>(8*i))&255
 def get(self,a,n=4):return sum(self.mem[(a+i)&MASK]<<(8*i)for i in range(n))
 def string(self,s):
  for i,v in enumerate(s+b'\0'):self.mem[self.texture+i]=v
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
  name=self.callbacks.get(target,{0x10012340:'Classify',0x100b44cb:'Allocate',0x10093e20:'Construct',0x10094000:'Manager',0x10057da0:'CustomShot'}.get(target));assert name is not None,hex(target)
  arity={'IndexFromTrace':1,'GetPhysent':1,'TraceTexture':3,'GetMaxClients':0,'RandomLong':2,'StreakSplash':7,'Classify':1,'Allocate':1,'Construct':16,'Manager':1,'CustomShot':8}[name]
  args=[self.get(self.r['esp']+4*i)for i in range(arity)];self.calls.append((name,args,self.r['ecx']))
  value=0;cleanup=0
  if name=='IndexFromTrace':value=self.index
  elif name=='GetPhysent':value=self.physent
  elif name=='TraceTexture':value=self.texture
  elif name=='GetMaxClients':value=self.maxclients
  elif name=='RandomLong':
   value=self.random;self.put(0x101b2754,0x300000) # cached effect table must still be used
  elif name=='Classify':
   a=args[0];out=[]
   while self.get(a,1):out.append(self.get(a,1));a+=1;assert len(out)<256
   self.classifier_input=bytes(out);value=self.material
  elif name=='Allocate':assert args==[0xac];value=self.allocation
  elif name=='Construct':assert self.r['ecx']==self.allocation;value=0xd100;cleanup=64
  elif name=='Manager':assert self.r['ecx']==0x10556b90;value=0x12345678;cleanup=4
  self.r['eax']=value&MASK;self.r['esp']+=cleanup
 def run(self,pc,stop):
  while pc!=stop:
   assert self.steps<3000,(hex(pc),self.calls)
   t=ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');nxt=nextpc[pc];self.steps+=1
   if op in('mov','movss'):self.wr(ps[0],self.rd(ps[1]))
   elif op in('movsx','movzx'):
    v=self.rd(ps[1]);w=self.width(ps[1]);self.wr(ps[0],v-(1<<w)if op=='movsx'and v&(1<<(w-1))else v)
   elif op=='lea':self.wr(ps[0],self.address(ps[1]))
   elif op in('add','sub','xor'):
    x,y=self.rd(ps[0]),self.rd(ps[1]);v=x+y if op=='add'else x-y if op=='sub'else x^y;self.wr(ps[0],v)
    if op=='sub':self.flag(x,y,self.width(ps[0]))
    elif op=='xor':self.flag(v,v,self.width(ps[0]),True)
   elif op=='inc':self.wr(tail,self.rd(tail)+1)
   elif op in('cmp','test'):self.flag(self.rd(ps[0]),self.rd(ps[1]),self.width(ps[0]),op=='test')
   elif op=='push':v=self.rd(tail);self.r['esp']-=4;self.put(self.r['esp'],v)
   elif op=='call':self.call(self.rd(tail))
   elif op=='jmp':nxt=self.rd(tail)
   elif op in('je','jne','jl','jg','ja','jnp'):
    take={'je':self.z,'jne':not self.z,'jl':self.s!=self.o,'jg':not self.z and self.s==self.o,'ja':not self.c and not self.z,'jnp':not self.p}[op]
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

def names(v):return [n for n,a,c in v.calls]
def args(v,n):return [a for k,a,c in v.calls if k==n]
# Entire normal dispatch paths: all 256 material bytes, all constructor parameter
# variants, NULL/non-brush/brush physent, explicit NULL/non-NULL allocation paths.
fixtures=steps=0
for m in range(256):
 for bullet in (1,5,13,14):
  for solid in (None,0,4):
   for allocation in (0,0xd000):
    v=VM();v.material=m;v.put(0x9018,bullet);v.physent=0 if solid is None else 0xb000;v.put(0xb060,solid or 0);v.allocation=allocation;v.run(0x1004ea8e,0x1004efec)
    ch=chr(m);response=.1 if ch in'DU'else(0 if bullet==5 else .2)if ch=='F'else .5 if ch=='G'else .2 if ch in'JKTW'else .3 if ch in'MV'else 0 if ch=='S'else .6
    assert v.st0==bits(response),(m,bullet,v.st0)
    effect=solid==4 and ch not in'DUFGJKS';streak=effect and ch not in'MVW';brown=ch=='W'
    expected=['IndexFromTrace','TraceTexture','Classify','GetPhysent']
    if streak:expected+=['RandomLong','StreakSplash']
    if effect:expected+=['Allocate']+(['Construct']if allocation else[])+['Manager']
    assert names(v)==expected,(m,bullet,solid,names(v),expected)
    assert args(v,'IndexFromTrace')==[[0xa000]] and args(v,'TraceTexture')==[[0,0xc000,0xc100]]and args(v,'GetPhysent')==[[0]]
    assert v.classifier_input==b'CONCRETE'
    if streak:
     assert args(v,'RandomLong')==[[1,2]] and args(v,'StreakSplash')==[[0xa014,0xa020,5,7,bits(200.),(-50)&MASK,50]]
    if effect:
     assert args(v,'Manager')==[[0xd100 if allocation else 0]]
     assert v.get(0x8ffc)==MASK # unwind state cleared before manager
     if allocation:
      abc=(35.,65.,7.)if bullet==13 else(30.,60.,15.)if bullet==14 else(20.,50.,10.)
      expected_args=v.pose+[bits(x)for x in (.8,.2 if brown else .1,abc[0],abc[1],10.,20.,abc[2],*( (.4,.27,.14)if brown else(1.,1.,1.) ))]
      assert args(v,'Construct')==[expected_args],(m,args(v,'Construct'),expected_args)
    assert v.r['esp']==0x8000 # all cdecl pending/callee cleanup balanced
    steps+=v.steps;fixtures+=1
# Classification index range and NULL texture paths; negative index does not trace.
index_fixtures=0
for index in (-2147483648,-1,0,1,32,33,2147483647):
 for nulltexture in (False,True):
  v=VM();v.index=index;v.texture=0 if nulltexture else v.texture;v.physent=0;v.run(0x1004ea8e,0x1004efec)
  expected=['IndexFromTrace']+(['GetMaxClients']if index>=1 else['TraceTexture']if index==0 else[])+(['Classify']if index==0 and not nulltexture else[])+['GetPhysent']
  assert names(v)==expected and v.st0==bits(.2 if 1<=index<=32 else .6)
  steps+=v.steps;index_fixtures+=1
# Safe, well-formed texture strings only. This does not bless the native unbounded copies.
textures={b'':b'',b'WOOD':b'WOOD',b'+0{WOOD':b'WOOD',b'-1!STONE':b'STONE',b'{!GLASS':b'!GLASS',b'~WATER':b'WATER',b'  DIRT':b' DIRT',b'lowerCase':b'lowerCase',b'ABCDEFGHIJKLMNO':b'ABCDEFGHIJKL',b'+0ABCDEFGHIJKLMNO':b'ABCDEFGHIJKL',b'+0~!WOOD':b'!WOOD'}
for s,want in textures.items():
 v=VM();v.string(s);v.physent=0;v.run(0x1004ea8e,0x1004efec);assert v.classifier_input==want,(s,v.classifier_input)
 assert v.get(0x8fb0,1)==(s[0]if s else 0) # native pointer skip does not rewrite first byte
 steps+=v.steps
# Custom shot gate through its actual UCOMISS/LAHF/TEST/JNP and stack copy.
shot_fixtures=0
for ent in (-1,0,1):
 for allsolid in (-1,0,1):
  for fraction in (float('-inf'),-1.,-0.,.5,1.,2.,float('inf'),float('nan')):
   v=VM();v.put(0x9008,0xa000);v.put(0x900c,0xf000);v.put(0x9010,0xfeedcafe);v.put(0xa030,ent);v.put(0xa000,allsolid);v.put(0xa010,bits(fraction));v.run(0x10057d43,0x10057d9d)
   allowed=ent==0 and allsolid==0 and fraction!=1.
   assert names(v)==(['CustomShot']if allowed else[])
   if allowed:assert args(v,'CustomShot')==[v.pose+[0xf000,0xfeedcafe]]
   assert v.r['esp']==0x8000 and [v.get(0xa014+i*4)for i in range(6)]==v.pose
   shot_fixtures+=1;steps+=v.steps
report=dict(result='PASS',target_executed=False,primary_bodies=2,source_c=2,assembly_ranges=4,verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=len(e['constants']),switch_targets=len(targets),material_cases=fixtures,index_cases=index_fixtures,texture_cases=len(textures),shot_cases=shot_fixtures,native_subset_steps=steps,checks=['independent PE byte mapper, exact raw tables and original SHA','REA complete boundaries and normalized C','SDK32 trace/physent/API layouts','all direct transfers plus material jump table','normal native paths interpreted with explicit mocked callees','constructor/streak/shot stack widths and arguments, bit-copy pose','all material bytes, bullet parameter variants, NULL allocation branch','index/texture prefix/float ordered gate cases'],unresolved=['10012340 texture classifier internals','10093e20 constructor and 10094000 ownership/update','10057da0 custom surface builder','CRT allocation failure, full SEH unwind and exception policy','engine callbacks and original runtime equivalence'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(report,ensure_ascii=False))
