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
primary='100587d0 100579c0 10069eb0 10058d20'.split()
ends=[0x10058cb5,0x10057cb9,0x10069eeb,0x10058df4]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==4 and len(e['ranges'])==5
meta=json.loads((R/'decompiled/client/captures/decal-geometry-native/capture.json').read_text());assert len(meta['functions'])==4 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',6),('rea-extra',2)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/decal-geometry-native'/f['file'];assert sha(p)==f['sha256']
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
    assert start<=dst<end and dst in ins;branches+=1
assert {d for a,d in direct_calls}=={0x10058e40,0x10094770,0x100579c0,0x10060e10,0x100b42c0,0x10058d20,0x10069290,0x100692b0,0x100b42a4}

for addr,val in [(0x1013e428,-1.),(0x1013ccf0,1.),(0x1013ee28,.5)]:assert raw(addr,4)==struct.pack('<f',val)
dispatch=json.loads((R/'analysis/graphics/native-gl-dispatch-map.json').read_text());assert dispatch['binary_sha256']==e['sha256']
gl={q['global_if_manager_101be5f8']:q['api']for q in dispatch['entries']}
for a,n in {0x101be648:'glBegin',0x101be6a0:'glEnd',0x101be74c:'glVertex3fv'}.items():assert gl[hex(a)]==n
optional=json.loads((R/'analysis/graphics/gl-optional-dispatch-map.json').read_text());assert optional['binary_sha256']==e['sha256']
assert any(q['native_address']=='0x101be770'and q['api']=='glMultiTexCoord2fARB'for q in optional['assignments'])
h=(R/'external/xash3d-fwgs/ref/gl/gl_export.h').read_text()
for name,num in [('GL_POLYGON',9),('GL_TEXTURE0_ARB',0x84c0)]:assert int(re.search(r'#define\s+'+name+r'\s+(0x[0-9a-fA-F]+)',h)[1],16)==num
points={
0x100587ed:'cmp eax,DWORD PTR ds:0x104cdd44',0x100587f3:'jne 0x10058ca2',
0x1005881d:'call 0x10058e40',0x10058892:'mov ebx,DWORD PTR [eax+0x24]',
0x100588c9:'mov eax,DWORD PTR [edx-0x14]',0x100588bf:'lea edx,[edx+0x1c]',
0x1005896c:'call 0x100579c0',0x10058a1a:'call 0x100579c0',0x10058ab5:'call 0x100579c0',0x10058b60:'call 0x100579c0',
0x10058b6c:'je 0x10058ca2',0x10058b84:'push 0x9',0x10058c8c:'mov eax,0x1',0x10058ca5:'xor eax,eax',
0x10057a4c:'cmova edx,ecx',0x10057abc:'jbe 0x10057afd',0x10057b1c:'jbe 0x10057b7e',0x10057c68:'inc edi',0x10057c93:'mov eax,edi',
0x10058da5:'jnp 0x10058dd9',0x10058dc3:'divss xmm3,xmm6',0x10058dcd:'call 0x10094770',
0x10069eb1:'mov esi,DWORD PTR ds:0x104e1148',0x10069ecd:'mov esi,DWORD PTR ds:0x104e114c'}
for a,t in points.items():at(a,t)
# Peer-authored VM and independent convex oracle. Extend its instruction dictionary
# with this packet's full draw/teardown bodies; no original DLL execution.
import clip_verify as cv
assert all(Path(p).parent.resolve()==P.resolve()for p in cv.paths)
clip_report=cv.run_clip_tests()
cv.ins.update(ins);order=sorted(cv.ins);cv.nextpc.update({a:b for a,b in zip(order,order[1:])})
from clip_verify import bits,value,signed,f32,MASK,vecput,vecget,same_vector,abi_snapshot
import math,itertools
class DrawVM(cv.VM):
 def __init__(self):
  super().__init__();self.clip_calls=[];self.clip_results=[];self.gl=[];self.basis_calls=[];self.ma_calls=[]
  self.basisA=(1.,0.,0.);self.basisB=(0.,1.,0.);self.scripted_clips=None
  self.scripted_vertices=[(-1.,-.5,0.),(1.,-.5,0.),(0.,.5,0.)]
  self.put(0x104cdd44,55)
  for q in e['raw']:
   for i,x in enumerate(bytes.fromhex(q['bytes_hex'])):self.put(int(q['address'],16)+i,x,1)
  for a,t in [(0x101be648,0x600000),(0x101be6a0,0x600004),(0x101be770,0x600008),(0x101be74c,0x60000c)]:self.put(a,t)
 def args(self,n):return [self.get(self.r['esp']+4*i)for i in range(n)]
 def call(self,target):
  if target==0x10058e40:
   a=self.args(5);self.basis_calls.append(a);vecput(self,a[3],self.basisB);vecput(self,a[4],self.basisA);self.r['eax']=0;return
  if target==0x10094770:
   a=self.args(4);self.ma_calls.append((vecget(self,a[0]),value(a[1]),vecget(self,a[2])))
   return super().call(target)
  if target==0x100579c0:
   a=self.args(9);self.clip_calls.append(a)
   if self.scripted_clips is None:self.invoke(target,{0x10057ca5,0x10057cb8})
   else:
    count=self.scripted_clips[len(self.clip_calls)-1]
    for i,point in enumerate(self.scripted_vertices[:max(count,0)]):vecput(self,a[8]+12*i,point)
    self.r['eax']=count&MASK
   self.clip_results.append(signed(self.r['eax']));return
  if target==0x10060e10:self.gl.append(('BindTexture',self.args(2)));self.r['eax']=0;return
  count={0x600000:1,0x600004:0,0x600008:3,0x60000c:1}.get(target)
  if count is not None:
   a=self.args(count);name={0x600000:'Begin',0x600004:'End',0x600008:'UV',0x60000c:'Vertex'}[target]
   self.gl.append((name,vecget(self,a[0])if name=='Vertex'else a));self.r['esp']+=count*4;self.r['eax']=0;return
  return super().call(target)

def draw_fixture(vertices,position=(0.,0.,0.),W=2,H=1,marker=True,bases=None,scripted=None,count=None):
 v=DrawVM();before=abi_snapshot(v);rec=0x20000;face=0x21000;poly=0x22000;desc=0x23000
 v.put(0x8004,rec);v.put(rec,face);v.put(face,55 if marker else 54)
 # Deliberately omit the descriptor/geometry when invisible: native must gate early.
 if marker:
  vecput(v,rec+4,position);vecput(v,rec+16,(0.,0.,1.));v.put(rec+28,desc)
  v.put(desc,0x1234);v.put(desc+4,W&MASK);v.put(desc+8,H&MASK)
  v.put(face+36,poly);v.put(poly+8,len(vertices)if count is None else count&MASK)
  for i,q in enumerate(vertices):vecput(v,poly+16+28*i,q)
  if bases:v.basisA,v.basisB=bases
  v.scripted_clips=scripted
 v.run(0x100587d0,{0x10058ca1,0x10058cb4})
 assert abi_snapshot(v)==before and v.get(0x8000)==0xdeadbeef and v.get(0x8004)==rec
 if not marker:assert v.r['eax']==0 and not v.gl and not v.clip_calls and not v.basis_calls;return v
 assert len(v.basis_calls)==1 and v.basis_calls[0][:3]==list(map(bits,(0.,0.,1.)))
 assert len(v.clip_calls)==len(v.clip_results)==4
 assert v.clip_calls[0][1]==(len(vertices)if count is None else count&MASK)
 for i in range(1,4):assert v.clip_calls[i][1]==(v.clip_results[i-1]&MASK)
 a0=v.clip_calls[0][0];b0=v.clip_calls[0][8];assert a0-b0==0x300
 assert [(a[0],a[8])for a in v.clip_calls]==[(a0,b0),(b0,a0),(a0,b0),(b0,a0)]
 normal=[v.basisA,tuple(f32(-x)for x in v.basisA),v.basisB,tuple(f32(-x)for x in v.basisB)]
 scales=[float(signed((-W)&MASK)),float(signed(W&MASK)),float(signed((-H)&MASK)),float(signed(H&MASK))]
 for i,args in enumerate(v.clip_calls):
  assert all(same_vector(tuple(value(x)for x in args[2:5]),normal[i])for _ in[0])
  expected=tuple(f32(position[j]+f32(f32(scales[i])*(v.basisA if i<2 else v.basisB)[j]))for j in range(3))
  assert same_vector(tuple(value(x)for x in args[5:8]),expected),(i,args,expected)
 last=v.clip_results[-1];assert v.r['eax']==int(last!=0)
 if last==0:assert not v.gl;return v
 assert v.gl[:2]==[('BindTexture',[0x84c0,0x1234]),('Begin',[9])]and v.gl[-1]==('End',[])
 assert len(v.gl)==3+2*max(last,0)
 def project(b,q,flip=False):
  x=f32(b[0]*q[0]);y=f32(b[1]*q[1]);z=f32(b[2]*q[2]);return f32(f32(y+x if flip else x+y)+z)
 def div(x,y):return x/y if y!=0 else float('nan')if x==0 or math.isnan(x)else math.copysign(float('inf'),x*math.copysign(1.,y))
 for i in range(max(last,0)):
  kind,uv=v.gl[2+2*i];assert kind=='UV'and uv[0]==0x84c0
  kind,q=v.gl[3+2*i];assert kind=='Vertex'and q==vecget(v,a0+12*i)
  expected=[]
  for b,d in [(v.basisA,W),(v.basisB,H)]:
   val=f32(project(b,q,True)-project(b,position));val=f32(div(val,f32(float(d))));expected.append(f32(f32(val+1.)*.5))
  assert same_vector([value(x)for x in uv[1:]],expected),(q,uv,expected)
 return v

steps=0;draw_cases=0
v=draw_fixture([],marker=False);steps+=v.steps;draw_cases+=1
# Nested actual clipping through four planes, real SSE UV computations, mocked GL/basis.
for vertices in [[],[(-.5,-.5,0.),(.5,-.5,0.),(.5,.5,0.),(-.5,.5,0.)],[(-4.,-3.,0.),(4.,-3.,0.),(4.,3.,0.),(-4.,3.,0.)],[(4.,0.,0.),(5.,0.,0.),(5.,1.,0.)],[(2.,-.5,0.),(2.,.5,0.),(2.,0.,1.)]]:
 for position in [(0.,0.,0.),(1.,-.5,2.)]:
  for W,H in [(2,1),(3,2)]:
   v=draw_fixture(vertices,position,W,H);steps+=v.steps;draw_cases+=1
# Independent expected clipped square / UV corners in original coordinates.
v=draw_fixture([(-4.,-3.,0.),(4.,-3.,0.),(4.,3.,0.),(-4.,3.,0.)]);q=[p for k,p in v.gl if k=='Vertex']
assert set(q)=={(-2.,-1.,0.),(2.,-1.,0.),(2.,1.,0.),(-2.,1.,0.)}
assert {(value(a[1]),value(a[2]))for k,a in v.gl if k=='UV'}=={(0.,0.),(1.,0.),(1.,1.),(0.,1.)};steps+=v.steps;draw_cases+=1
# Rotated, deliberately nonunit basis supplied by explicit stub, no claim about unknown helper.
v=draw_fixture([(-3.,-4.,0.),(3.,-4.,0.),(3.,4.,0.),(-3.,4.,0.)],bases=((0.,2.,0.),(-1.,0.,0.)))
assert len([a for k,a in v.gl if k=='Vertex'])==4;steps+=v.steps;draw_cases+=1
for n in [0,-1,-2147483648]:
 v=draw_fixture([],count=n);assert v.clip_results==[0,0,0,0];steps+=v.steps;draw_cases+=1
# Scripted clip results isolate caller ABI/control-flow outside realistic geometric reachability.
for result in [[0,0,0,0],[0,2,1,3],[3,0,0,0],[3,2,1,-1]]:
 v=draw_fixture([],scripted=result);assert v.clip_results==result;steps+=v.steps;draw_cases+=1
for W,H in [(0,1),(2,0),(-2,1),(-2147483648,1)]:
 v=draw_fixture([],W=W,H=H,scripted=[3,3,3,3]);steps+=v.steps;draw_cases+=1
# A first-stage zero does not prevent the remaining three stages.
v=draw_fixture([(8.,8.,0.),(9.,8.,0.),(9.,9.,0.)]);assert v.clip_results[-1]==0 and len(v.clip_calls)==4;steps+=v.steps;draw_cases+=1

class TeardownVM(cv.VM):
 def __init__(self,head1,head2,mutation=None):
  super().__init__();self.put(0x104e1148,head1);self.put(0x104e114c,head2);self.teardown=[];self.mutation=mutation or {}
 def call(self,target):
  if target in [0x10069290,0x100692b0]:
   name='FirstDestructor'if target==0x10069290 else 'SecondDestructor';self.teardown.append((name,[self.r['ecx']]))
  elif target==0x100b42a4:name='Release';self.teardown.append((name,[self.get(self.r['esp']+i*4)for i in range(2)]))
  else:raise AssertionError(hex(target))
  for a,val in self.mutation.get(len(self.teardown),[]):self.put(a,val)
  self.r['eax']=0
teardown_cases=0
for head1,head2 in itertools.product([0,0x70000],[0,0x71000]):
 v=TeardownVM(head1,head2);before=abi_snapshot(v);v.run(0x10069eb0,0x10069eea)
 expected=([('FirstDestructor',[head1]),('Release',[head1,0x28])]if head1 else [])+([('SecondDestructor',[head2]),('Release',[head2,0x2c])]if head2 else [])
 assert v.teardown==expected and abi_snapshot(v)==before and v.get(0x104e1148)==head1 and v.get(0x104e114c)==head2
 steps+=v.steps;teardown_cases+=1
for initial,changed,when in [(0,0x72000,1),(0x71000,0,1),(0x71000,0x72000,2),(0x71000,0x71000,1)]:
 v=TeardownVM(0x70000,initial,{when:[(0x104e1148,0x79999),(0x104e114c,changed)]});before=abi_snapshot(v);v.run(0x10069eb0,0x10069eea)
 assert v.teardown[:2]==[('FirstDestructor',[0x70000]),('Release',[0x70000,0x28])]
 assert v.teardown[2:]==([('SecondDestructor',[changed]),('Release',[changed,0x2c])]if changed else [])
 assert abi_snapshot(v)==before;steps+=v.steps;teardown_cases+=1
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=4,source_c=4,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,primary_bytes=sum(end-int(start,16)for start,end in zip(primary,ends)),semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),clip_verification=clip_report,draw_cases=draw_cases,teardown_cases=teardown_cases,caller_native_subset_steps=steps,total_native_subset_steps=steps+clip_report['native_subset_steps'],checks=['independentPE/SHA/REA boundaries/direct transfers','named native and optional GL dispatch and enums','actual nested clipper/intersection/VectorMA,explicit basis/GL/destructor/release mocks','four-stage byvalue ABI,intermediate zero,UV,return values and count guards','secondhead reread after callbacks,release saved firstpointer'],unresolved=['decalbasis10058e40','destructors10069290/100692b0 andglobalheadwriters','frame-marker producer andouterlifecycle','hardwareFP/driver/pixels,invalidmemory andruntime fidelity'])) )
