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
primary='1004e000 1004e050 1004e310 1004e370'.split()
ends=[0x1004e04a,0x1004e24f,0x1004e362,0x1004e38f]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==4 and len(e['ranges'])==5
meta=json.loads((R/'decompiled/client/captures/event-shell-native/capture.json').read_text());assert len(meta['functions'])==4 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',8)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/event-shell-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x1004e310,0x1004e370}

points={
0x1004e006:'push DWORD PTR [ebp+0x18]',0x1004e009:'movss xmm0,DWORD PTR [ebp+0x10]',0x1004e011:'push DWORD PTR [ebp+0x14]',0x1004e014:'mov DWORD PTR [ebp-0xc],0x0',0x1004e01c:'mov DWORD PTR [esp],0x40200000',0x1004e029:'push DWORD PTR [ebp+0xc]',0x1004e02c:'mov DWORD PTR [ebp-0x4],0x0',0x1004e033:'push DWORD PTR [ebp+0x8]',0x1004e036:'movss DWORD PTR [ebp-0x8],xmm0',0x1004e03b:'mov eax,DWORD PTR [eax+0xc0]',0x1004e041:'call eax',0x1004e043:'add esp,0x18',0x1004e049:'ret',
0x1004e05c:'mov DWORD PTR [ebp-0x10],0x0',0x1004e063:'mov DWORD PTR [ebp-0xc],0x0',0x1004e06a:'mov edi,DWORD PTR [esi+0x4]',0x1004e06e:'mov DWORD PTR [ebp-0x8],0x41e00000',0x1004e075:'call 0x1004e370',0x1004e07f:'je 0x1004e0ae',0x1004e082:'call 0x1004e310',0x1004e08c:'je 0x1004e0a1',0x1004e097:'mov eax,DWORD PTR [eax+0x18]',0x1004e09a:'call eax',0x1004e09f:'jmp 0x1004e0ae',0x1004e0a1:'cmp DWORD PTR [esi+0x2c],0x1',0x1004e0a5:'jne 0x1004e0ae',0x1004e0a7:'mov DWORD PTR [ebp-0x8],0x41400000',
0x1004e0b1:'mov DWORD PTR [esp+0x4],0x42f00000',0x1004e0b9:'mov DWORD PTR [esp],0x42a00000',0x1004e0c0:'call DWORD PTR ds:0x101b2714',0x1004e0c6:'fstp DWORD PTR [ebp+0x8]',0x1004e0c9:'mov DWORD PTR [esp+0x4],0x41f00000',0x1004e0d1:'mov DWORD PTR [esp],0x41200000',0x1004e0d8:'call DWORD PTR ds:0x101b2714',0x1004e115:'fstp DWORD PTR [ebp-0x4]',0x1004e24e:'ret',
0x1004e313:'mov eax,ds:0x105593b8',0x1004e318:'cmp eax,0x4',0x1004e31b:'je 0x1004e352',0x1004e31f:'je 0x1004e338',0x1004e321:'mov eax,ds:0x1018e998',0x1004e32b:'ucomiss xmm0,DWORD PTR ds:0x1013e3e0',0x1004e332:'lahf',0x1004e333:'test ah,0x44',0x1004e336:'jnp 0x1004e352',0x1004e33b:'dec eax',0x1004e342:'mov eax,DWORD PTR [eax+0x10]',0x1004e345:'call eax',0x1004e34a:'neg eax',0x1004e34c:'sbb eax,eax',0x1004e34e:'neg eax',0x1004e352:'mov ecx,DWORD PTR ds:0x105593bc',0x1004e35d:'sete al',
0x1004e373:'cmp DWORD PTR [ebp+0x8],0x1',0x1004e377:'jl 0x1004e38b',0x1004e379:'call DWORD PTR ds:0x101b2698',0x1004e382:'jg 0x1004e38b',0x1004e384:'mov eax,0x1',
0x1004fba6:'mov DWORD PTR [esp+0x8],0x40800000',0x1004fbae:'mov DWORD PTR [esp+0x4],0xc1400000',0x1004fbb6:'mov DWORD PTR [esp],0x41a00000',0x1004fbd7:'call 0x1004e050'
}
for a,t in points.items():at(a,t)
rel(0x1004fbd7,0x1004e050)
assert [q['value']for q in e['constants']]==[25.,2.]
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
# Parse 32-bit API slots from SDK declarations, including data pointer slots.
def api(path,start,end,data_members=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end,h.index(start))];out=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data_members:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:out.append(m[1])
 return out
engine=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for addr,n in {0x101b2698:'GetMaxClients',0x101b2714:'pfnRandomFloat',0x101b2754:'pEfxAPI',0x101b2758:'pEventAPI'}.items():assert engine[(addr-0x101b2608)//4]==n
fx=api('external/hlsdk-portable/common/r_efx.h','struct efx_api_s','};');assert fx[0xc0//4]=='R_TempModel'
ev=api('external/hlsdk-portable/common/event_api.h','struct event_api_s','} event_api_t');assert ev[(0x10-4)//4]=='EV_IsLocal'and ev[(0x18-4)//4]=='EV_LocalPlayerViewheight'
args=(R/'external/hlsdk-portable/common/event_args.h').read_text();body=re.search(r'typedef struct event_args_s\s*\{(.*?)\}\s*event_args_t;',args,re.S)[1]
body=re.sub(r'//[^\n]*','',body);off=0;fields={}
for ty,n,count in re.findall(r'\b(int|float)\s+(\w+)\s*(?:\[(\d+)\])?\s*;',body):fields[n]=off;off+=4*int(count or 1)
assert fields['entindex']==4 and fields['ducking']==0x2c and off==0x48
assert 0x1018da88+0xf10==0x1018e998
# Symbolic SSE interpreter: exact native operand order, six stores, no algebraic simplification.
def expressions():
 reg={'ebp':0x80000,'esp':0x70000,'ebx':0,'esi':0,'edi':0,'eax':0,'ecx':0,'edx':0};mem={};stores=[]
 bases={}
 for off,name in [(0xc,'origin'),(0x10,'velocity'),(0x14,'outV'),(0x18,'outO'),(0x1c,'forward'),(0x20,'right'),(0x24,'up')]:
  b=0x10000+off*256;mem[reg['ebp']+off]=b;bases[name]=b
  for i in range(3):mem[b+4*i]=f'{name}{i}'
 for off,x in [(8,'fR'),(-16,'view0'),(-12,'view1'),(-8,'view2'),(0x28,'forwardScale'),(0x2c,'upScale'),(0x30,'rightScale')]:mem[reg['ebp']+off]=x
 mem[0x10142824]=25.
 def addr(x):
  if 'ds:'in x:return int(x.split('ds:')[1],16)
  z=re.search(r'\[([a-z]+)([+-]0x[0-9a-f]+)?\]',x);assert z,x
  return reg[z[1]]+int(z[2]or'0',16)
 def rd(x):return mem[addr(x)]if '['in x or'ds:'in x else reg[x]if x in reg else int(x,0)
 def wr(x,v):
  if '['in x:
   a=addr(x);mem[a]=v
   if a in [bases[k]+i*4 for k in ('outV','outO')for i in range(3)]:stores.append((a,v))
  else:reg[x]=v
 count=0
 for a,t in sorted(ins.items()):
  if not 0x1004e0de<=a<0x1004e24b:continue
  op,_,tail=t.partition(' ');ps=tail.split(',');count+=1
  if op in ('mov','movss'):wr(ps[0],rd(ps[1]))
  elif op in ('mulss','addss'):wr(ps[0],(op,rd(ps[0]),rd(ps[1])))
  elif op=='fstp':wr(ps[0],'fU')
  elif op=='add':wr(ps[0],rd(ps[0])+rd(ps[1]))
  elif op=='pop':pass # restored GPRs are not used in remaining instructions
  else:raise AssertionError((hex(a),t))
 mul=lambda a,b:('mulss',a,b);add=lambda a,b:('addss',a,b)
 expected=[]
 for i in range(3):
  v=add(add(add(mul(f'right{i}','fR'),f'velocity{i}'),mul(f'up{i}','fU')),mul(f'forward{i}',25.))
  u=mul(f'up{i}','upScale');o=add(f'origin{i}',f'view{i}')
  o=add(add(add(u,o)if i==0 else add(o,u),mul(f'forward{i}','forwardScale')),mul(f'right{i}','rightScale'))
  expected.extend([(bases['outV']+i*4,v),(bases['outO']+i*4,o)])
 assert stores==expected,(stores,expected)
 return count,len(stores)
sse_steps,sse_outputs=expressions()
# Actual instruction interpretation of the two small predicates. Engine calls are
# explicit stubs; no module execution and no claim about engine internals.
import math
u32=lambda x:x&0xffffffff
s32=lambda x:x-0x100000000 if x&0x80000000 else x

def predicate(entry,idx,maximum=32,mode=0,pip=0.,target=0,local_result=0):
 reg={k:0 for k in ['eax','ebx','ecx','edx','ebp','esp']};reg['esp']=0x90000
 mem={0x90000:0,0x90004:u32(idx),0x105593b8:u32(mode),0x105593bc:u32(target),0x1018e998:0xa0000,0xa000c:pip,0x1013e3e0:2.,0x101b2758:0xb0000,0xb0010:0xc0000}
 flags=dict(zf=False,sf=False,of=False,cf=False,pf=False);calls=[];reads=[]
 def addr(x):
  if 'ds:'in x:return int(x.split('ds:')[1],16)
  m=re.search(r'\[([a-z]+)([+-]0x[0-9a-f]+)?\]',x);assert m,x
  return u32(reg[m[1]]+int(m[2]or'0',16))
 def rd(x):
  if '['in x or 'ds:'in x:
   a=addr(x);reads.append(a);return mem[a]
  if x=='ah':return (reg['eax']>>8)&255
  if x=='al':return reg['eax']&255
  return reg[x]if x in reg else int(x,0)
 def wr(x,v):
  if x=='ah':reg['eax']=(reg['eax']&0xffff00ff)|((v&255)<<8)
  elif x=='al':reg['eax']=(reg['eax']&0xffffff00)|(v&255)
  elif '['in x or 'ds:'in x:mem[addr(x)]=v
  else:reg[x]=v if x.startswith('xmm')else u32(v)
 def logical(v):flags.update(zf=v==0,sf=bool(v&0x80000000),of=False,cf=False,pf=(v&255).bit_count()%2==0)
 def sub(a,b):
  v=u32(a-b);logical(v);flags.update(cf=a<b,of=bool(((a^b)&(a^v))&0x80000000));return v
 addresses=sorted(a for a in ins if entry<=a<dict(zip(map(lambda x:int(x,16),primary),ends))[entry]);ix={a:i for i,a in enumerate(addresses)};pc=entry;steps=0
 while True:
  t=ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');steps+=1;assert steps<100
  nxt=addresses[ix[pc]+1]if ix[pc]+1<len(addresses)else None
  if op=='ret':return reg['eax'],calls,reads,steps
  elif op=='push':v=rd(ps[0]);reg['esp']-=4;mem[reg['esp']]=v
  elif op=='pop':wr(ps[0],mem[reg['esp']]);reg['esp']+=4
  elif op in ('mov','movss'):wr(ps[0],rd(ps[1]))
  elif op=='add':wr(ps[0],rd(ps[0])+rd(ps[1]))
  elif op=='dec':cf=flags['cf'];wr(ps[0],sub(rd(ps[0]),1));flags['cf']=cf
  elif op=='cmp':sub(rd(ps[0]),rd(ps[1]))
  elif op=='test':logical(rd(ps[0])&rd(ps[1]))
  elif op=='xor':v=rd(ps[0])^rd(ps[1]);wr(ps[0],v);logical(v)
  elif op=='neg':wr(ps[0],sub(0,rd(ps[0])))
  elif op=='sbb':wr(ps[0],sub(rd(ps[0]),rd(ps[1])+int(flags['cf'])))
  elif op=='sete':wr(ps[0],int(flags['zf']))
  elif op=='ucomiss':
   a,b=rd(ps[0]),rd(ps[1]);un=math.isnan(a)or math.isnan(b);flags.update(zf=un or a==b,cf=un or a<b,pf=un,sf=False,of=False)
  elif op=='lahf':wr('ah',int(flags['sf'])*128+int(flags['zf'])*64+int(flags['pf'])*4+2+int(flags['cf']))
  elif op=='call':
   if tail=='DWORD PTR ds:0x101b2698':reg['eax']=u32(maximum);calls.append(('GetMaxClients',))
   elif tail=='eax'and reg['eax']==0xc0000:calls.append(('EV_IsLocal',s32(mem[reg['esp']])));reg['eax']=u32(local_result)
   else:raise AssertionError(t)
  elif op in ('je','jg','jl','jnp'):
   take={'je':flags['zf'],'jg':not flags['zf']and flags['sf']==flags['of'],'jl':flags['sf']!=flags['of'],'jnp':not flags['pf']}[op]
   if take:nxt=int(tail,16)
  else:raise AssertionError(t)
  assert nxt is not None;pc=nxt
fixtures=0;predicate_steps=0
for idx in [-2147483648,-1,0,1,2,32,33,2147483647]:
 for maximum in [-2147483648,-1,0,1,32,2147483647]:
  value,calls,reads,steps=predicate(0x1004e370,idx,maximum)
  assert value==int(idx>=1 and idx<=maximum)and calls==([('GetMaxClients',)]if idx>=1 else[])
  fixtures+=1;predicate_steps+=steps
for mode in [-1,0,1,4,5]:
 for pip in [float('nan'),float('inf'),float('-inf'),-0.,1.,2.,2.000000238418579,3.]:
  for idx in [-2147483648,-1,0,1,2,2147483647]:
   for target in [0,2]:
    for result in [0,-1,2147483647]:
     value,calls,reads,steps=predicate(0x1004e310,idx,mode=mode,pip=pip,target=target,local_result=result)
     observed=mode==4 or(mode!=0 and pip==2.)
     assert value==int(idx==target if observed else result!=0)
     assert calls==([]if observed else[('EV_IsLocal',s32(u32(idx-1)))])
     assert (0x1018e998 in reads)==(mode not in (0,4))
     fixtures+=1;predicate_steps+=steps
report=dict(result='PASS',target_executed=False,primary_bodies=4,source_c=4,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=2,symbolic_sse_steps=sse_steps,symbolic_outputs=sse_outputs,predicate_fixtures=fixtures,predicate_instruction_steps=predicate_steps,checks=['independent PE byte mapper and pinned original','complete REA boundaries and normalized C','SDK32 API/event fields','native scalar SSE operand/store order','native predicates interpreted with signed/NaN/short-circuit fixtures'],unresolved=['engine R_TempModel/temp entity physics/sound/lifetime','full gun-position1004e250','other10542bc0 resets and borrowed-pointer lifetime','original runtime equivalence'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(report,ensure_ascii=False))
