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
primary='10058e40 10058f50 10069210 10069250 10069290 100692b0'.split()
ends=[0x10058f46,0x10058fb2,0x10069245,0x10069282,0x100692ac,0x100692cc]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==6 and len(e['ranges'])==8
meta=json.loads((R/'decompiled/client/captures/decal-basis-owners-native/capture.json').read_text());assert len(meta['functions'])==6 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',12)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/decal-basis-owners-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x100947c0,0x10069290,0x100692b0,0x100b42a4}


for addr,val in [(0x1013ccf0,1.),(0x1013ccec,0.)]:assert raw(addr,4)==struct.pack('<f',val)
expected_strings={0x1014c498:'pastedecal',0x1014c4a4:'decalsclear',0x1013c8c4:'1',0x1014c4b0:'gl_customdecals',0x1013c8d8:'0',0x1014c4c0:'gl_decalstatus',0x1014c4d0:'customdecal'}
assert {int(q['address'],16):q['text']for q in e['literals']}==expected_strings
for a,t in expected_strings.items():assert raw(a,len(t)+1)==t.encode()+b'\0'
h=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();h=h[h.index('typedef struct cl_enginefuncs_s'):h.index('} cl_enginefunc_t')];api=[]
for line in h.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)or re.search(r'\*\s*(p\w+)\s*;',line)
 if m:api.append(m[1])
for a,n in [(0x101b264c,'pfnAddCommand'),(0x101b2640,'pfnRegisterVariable'),(0x101b2650,'pfnHookUserMsg')]:assert api[(a-0x101b2608)//4]==n
points={0x10058e70:'jp 0x10058e8e',0x10058e79:'jp 0x10058e8e',0x10058ee1:'call 0x100947c0',0x10058f38:'call 0x100947c0',0x10058eeb:'fstp st(0)',0x10058f40:'fstp st(0)',0x10058f8e:'mov ds:0x101bf360,eax',0x10058fa3:'mov ds:0x101bf364,eax',0x10058fae:'add esp,0x30',0x1006921b:'mov DWORD PTR [esi+0x20],eax',0x10069235:'mov DWORD PTR [esi+0x24],eax',0x1006923a:'mov DWORD PTR ds:0x104e1148,esi',0x10069242:'ret 0x8',0x10069272:'mov DWORD PTR [ecx+0x28],eax',0x10069277:'mov DWORD PTR ds:0x104e114c,ecx',0x1006927f:'ret 0x4',0x10069291:'mov esi,DWORD PTR [ecx+0x24]',0x1006929a:'call 0x10069290',0x100692b1:'mov esi,DWORD PTR [ecx+0x28]',0x100692ba:'call 0x100692b0'}
for a,t in points.items():at(a,t)
import basis_verify as bv
assert all(Path(p).parent.resolve()==P.resolve()for p in bv.paths)
basis_report=bv.run_basis_tests()
bv.ins.update(ins);order=sorted(bv.ins);bv.nextpc.update({a:b for a,b in zip(order,order[1:])})
from basis_verify import MASK,abi_snapshot
import itertools
class OwnerVM(bv.VM):
 def __init__(self):
  super().__init__();self.freed=[];self.mutations={};self.put(0x104e1148,0);self.put(0x104e114c,0)
 def call(self,target):
  if target in [0x10069290,0x100692b0]:
   self.invoke(target,0x100692ab if target==0x10069290 else 0x100692cb);return
  if target==0x100b42a4:
   args=[self.get(self.r['esp']+4*i)for i in range(2)];self.freed.append(args)
   for a,n in self.mutations.get(len(self.freed),[]):self.put(a,n)
   self.r['eax']=0;return
  return super().call(target)
def constructor(v,kind,ptr,name,payload=0x11223344):
 before=abi_snapshot(v);v.r['ecx']=ptr;src=0x60000;v.text(src,name)
 args=[src,payload]if kind==1 else[src]
 for a in reversed(args):v.r['esp']-=4;v.put(v.r['esp'],a)
 entry,end=(0x10069210,0x10069242)if kind==1 else(0x10069250,0x1006927f)
 v.invoke(entry,end);assert abi_snapshot(v)==before and v.r['eax']==ptr
 return ptr
steps=0;constructor_cases=0;cleanup_cases=0;registration_cases=0
for kind,length in itertools.product([1,2],[0,1,31,32,35,36,39,40,44]):
 v=OwnerVM();ptr=0x20000;head=0x104e1148 if kind==1 else 0x104e114c;off=36 if kind==1 else 40;old=0x44332211
 for i in range(80):v.put(ptr+i,0xa5,1)
 v.put(head,old);constructor(v,kind,ptr,'X'*length)
 assert v.get(head)==ptr and v.get(ptr+off)==old
 for i in range(min(length,32)):assert v.get(ptr+i,1)==ord('X')
 if length<32:assert v.get(ptr+length,1)==0
 if kind==1:
  expected=0x11223344 if length<32 else 0x11223300 if length==32 else 0x00585858 if length==35 else 0x58585858
  assert v.get(ptr+32)==expected,(kind,length,hex(v.get(ptr+32)))
 elif length<32:assert v.get(ptr+32)==v.get(ptr+36)==0xa5a5a5a5
 if length>=off:assert v.get(ptr+off,1)==0x11 # next write can erase terminating NUL
 assert v.get(ptr+max(length+1,off+4),1)==0xa5 and not v.freed
 steps+=v.steps;constructor_cases+=1
# Reconstructing the same node twice creates a self-link; never execute recursive cycle.
for kind in [1,2]:
 v=OwnerVM();constructor(v,kind,0x20000,'same');constructor(v,kind,0x20000,'same');assert v.get(0x20000+(36 if kind==1 else 40))==0x20000
 steps+=v.steps;constructor_cases+=1
# Actual constructors followed by actual recursive destructors: tail first, own node retained.
for kind,n in itertools.product([1,2],[1,2,4,32]):
 v=OwnerVM();nodes=[0x20000+128*i for i in range(n)]
 for i,p in enumerate(nodes):constructor(v,kind,p,'node'+str(i),0x80000000+i)
 before=abi_snapshot(v);v.r['ecx']=nodes[-1];v.run(0x10069290 if kind==1 else 0x100692b0,0x100692ab if kind==1 else 0x100692cb)
 assert abi_snapshot(v)==before and v.freed==[[p,0x28 if kind==1 else 0x2c]for p in nodes[:-1]]
 assert v.get(0x104e1148 if kind==1 else 0x104e114c)==nodes[-1]
 assert v.get(nodes[-1]+(36 if kind==1 else 40))==(nodes[-2]if n>1 else 0)
 steps+=v.steps;cleanup_cases+=1
# Known outer wrapper integrates both true recursive bodies and frees each head last.
for n,m in itertools.product([0,1,3],[0,1,4]):
 v=OwnerVM();first=[0x20000+128*i for i in range(n)];second=[0x30000+128*i for i in range(m)]
 for p in first:constructor(v,1,p,'first')
 for p in second:constructor(v,2,p,'second')
 before=abi_snapshot(v);v.run(0x10069eb0,0x10069eea)
 assert abi_snapshot(v)==before and v.freed==[[p,0x28]for p in first]+[[p,0x2c]for p in second]
 assert v.get(0x104e1148)==(first[-1]if first else 0)and v.get(0x104e114c)==(second[-1]if second else 0)
 steps+=v.steps;cleanup_cases+=1
# Allocator mocks may mutate globals/links: higher recursion frames retain saved next.
v=OwnerVM();nodes=[0x20000+128*i for i in range(3)]
for p in nodes:constructor(v,1,p,'n')
v.mutations={1:[(nodes[-1]+36,0x12345678),(0x104e114c,0)]};v.run(0x10069eb0,0x10069eea)
assert v.freed==[[p,0x28]for p in nodes];steps+=v.steps;cleanup_cases+=1
# Release of first head changes second head before outer wrapper's fresh read.
v=OwnerVM();constructor(v,1,0x20000,'first');constructor(v,2,0x30000,'old');constructor(v,2,0x31000,'new');v.put(0x31000+40,0)
v.mutations={1:[(0x104e114c,0x31000)]};v.run(0x10069eb0,0x10069eea)
assert v.freed==[[0x20000,0x28],[0x31000,0x2c]];steps+=v.steps;cleanup_cases+=1

class RegistrationVM(bv.VM):
 def __init__(self,results,hook):
  super().__init__();self.reg=[];self.results=results;self.hook=hook;self.put(0x101bf360,0x1111);self.put(0x101bf364,0x2222)
  for q in e['raw']:
   for i,x in enumerate(bytes.fromhex(q['bytes_hex'])):self.put(int(q['address'],16)+i,x,1)
  for a,t in [(0x101b264c,0x700000),(0x101b2640,0x700004),(0x101b2650,0x700008)]:self.put(a,t)
 def call(self,target):
  count=3 if target==0x700004 else 2;args=[self.get(self.r['esp']+4*i)for i in range(count)]
  assert target in[0x700000,0x700004,0x700008]
  view=(self.get(0x101bf360),self.get(0x101bf364));name=self.string(args[0]);item=[name,self.string(args[1]),args[2]]if count==3 else[name,args[1]]
  self.reg.append((target,item,view))
  self.r['eax']=self.results[0 if name=='gl_customdecals'else 1]if count==3 else self.hook if target==0x700008 else 0xbad
for first,second,hook in itertools.product([0,0xabcdef00],[0,0xabcdef40],[0,0xffffffff]):
 v=RegistrationVM((first,second),hook)
 for repeat in range(2):
  before=abi_snapshot(v);old=(v.get(0x101bf360),v.get(0x101bf364));v.reg=[];v.run(0x10058f50,0x10058fb1)
  assert abi_snapshot(v)==before and v.r['eax']==hook
  assert [item for _,item,_ in v.reg]==[['pastedecal',0x10059500],['decalsclear',0x100586a0],['gl_customdecals','1',0],['gl_decalstatus','0',0],['customdecal',0x10059450]]
  assert [view for _,_,view in v.reg]==[old,old,old,(first,old[1]),(first,second)]
  assert (v.get(0x101bf360),v.get(0x101bf364))==(first,second)
  registration_cases+=1
 steps+=v.steps
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=6,source_c=6,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,primary_bytes=sum(end-int(start,16)for start,end in zip(primary,ends)),semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),basis_verification=basis_report,constructor_cases=constructor_cases,cleanup_cases=cleanup_cases,registration_cases=registration_cases,caller_native_subset_steps=steps,total_native_subset_steps=steps+basis_report['native_subset_steps'],checks=['independentPE/SHA/REA boundaries/direct transfers','SDKengine API slots and7literalstrings','actualbasis/normalize andindependentvectororacle','thiscallRET4/RET8/EAXthis,unboundednames andpayload write order','actualconstructor/recursive/outercleanup;allocator mock','tail-firstorder/currentnode retained/staleglobals andsavednext','registrationorder,callbackvisibleglobals,NULLresults/repeatedcall'],unresolved=['owner consumer/payload roles andresource release','pastedecal10059500/customdecal10059450 bodies','frame-marker producer andouter startup/teardown','hardwareFP/CRTnegative-sqrtfallback/runtime fidelity'])) )
