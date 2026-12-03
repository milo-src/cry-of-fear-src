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
primary='1004e5f0 1004e5b0 1004e890'.split()
ends=[0x1004e88a,0x1004e5ea,0x1004ea3d]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==3 and len(e['ranges'])==3
meta=json.loads((R/'decompiled/client/captures/event-bullets-native/capture.json').read_text());assert len(meta['functions'])==3 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',6)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/event-bullets-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x1004ea60,0x1004e5b0,0x1004e530,0x1004e890,0x10057d40}



points={
0x1004e5f6:'cmp DWORD PTR [ebp+0x18],0x1',0x1004e5fa:'jl 0x1004e886',0x1004e608:'dec eax',0x1004e622:'cmp DWORD PTR [ebp+0x28],0x4',0x1004e626:'jne 0x1004e748',0x1004e633:'mov DWORD PTR [esp+0x4],0x3f000000',0x1004e63b:'mov DWORD PTR [esp],0xbf000000',0x1004e642:'call DWORD PTR ds:0x101b2714',0x1004e648:'fstp DWORD PTR [ebp-0x4]',0x1004e65a:'call DWORD PTR ds:0x101b2714',0x1004e660:'fadd DWORD PTR [ebp-0x4]',0x1004e672:'fstp DWORD PTR [ebp-0x8]',0x1004e675:'call DWORD PTR ds:0x101b2714',0x1004e67b:'fstp DWORD PTR [ebp-0x4]',0x1004e68d:'call DWORD PTR ds:0x101b2714',0x1004e693:'fadd DWORD PTR [ebp-0x4]',0x1004e69e:'fstp DWORD PTR [ebp-0x4]',0x1004e6ac:'mulss xmm0,xmm2',0x1004e6b0:'mulss xmm1,xmm3',0x1004e6b4:'addss xmm1,xmm0',0x1004e6b8:'comiss xmm1,DWORD PTR ds:0x1013ccf0',0x1004e6bf:'ja 0x1004e630',
0x1004e7c7:'push 0x1',0x1004e7c9:'push 0x0',0x1004e7cb:'mov eax,DWORD PTR [eax+0x28]',0x1004e7d5:'mov eax,DWORD PTR [eax+0x2c]',0x1004e7df:'push DWORD PTR [ebp-0xc]',0x1004e7e2:'mov eax,DWORD PTR [eax+0x34]',0x1004e7ec:'push 0x2',0x1004e7ee:'mov eax,DWORD PTR [eax+0x38]',0x1004e7f3:'lea eax,[ebp-0x5c]',0x1004e7f7:'push 0xffffffff',0x1004e7f9:'push 0x2',0x1004e7fb:'lea eax,[ebp-0x18]',0x1004e804:'push esi',0x1004e805:'mov eax,DWORD PTR [eax+0x3c]',0x1004e80a:'movss xmm0,DWORD PTR [ebp-0x4c]',0x1004e812:'ucomiss xmm0,DWORD PTR ds:0x1013ccf0',0x1004e81d:'jnp 0x1004e860',0x1004e81f:'cmp DWORD PTR [ebp-0x50],0x0',0x1004e823:'jne 0x1004e860',0x1004e82b:'je 0x1004e852',0x1004e83a:'call 0x1004ea60',0x1004e845:'fstp st(0)',0x1004e848:'call 0x1004e5b0',0x1004e858:'call 0x1004e5b0',0x1004e865:'mov eax,DWORD PTR [eax+0x30]',0x1004e86a:'sub DWORD PTR [ebp+0x18],0x1',0x1004e87d:'jne 0x1004e622',
0x1004e5bc:'mov eax,DWORD PTR [eax+0x24]',0x1004e5bf:'push DWORD PTR [esi+0x30]',0x1004e5c7:'cmp DWORD PTR [esi+0xc],0x0',0x1004e5cb:'jne 0x1004e5e7',0x1004e5cf:'je 0x1004e5e7',0x1004e5d1:'cmp DWORD PTR [eax+0x60],0x4',0x1004e5d5:'jne 0x1004e5e7',0x1004e5d8:'call 0x1004e530',0x1004e5df:'call 0x1004e890',
0x1004e89d:'mov eax,DWORD PTR [eax+0x20]',0x1004e8a0:'lea edi,[ebx+0x14]',0x1004e8a4:'call eax',0x1004e8a6:'push 0x7fff',0x1004e8ab:'push 0x0',0x1004e8ad:'call DWORD PTR ds:0x101b2718',0x1004e8b8:'cmp ecx,0x3fff',0x1004e8be:'jge 0x1004e98a',0x1004e8c4:'mov eax,0x66666667',0x1004e8c9:'imul ecx',0x1004e8cb:'sar edx,1',0x1004e8cf:'shr eax,0x1f',0x1004e8d4:'lea eax,[eax+eax*4]',0x1004e8d7:'sub ecx,eax',0x1004e8d9:'cmp ecx,0x4',0x1004e8dc:'ja 0x1004e98a',0x1004e8e2:'jmp DWORD PTR [ecx*4+0x1004ea40]',
0x1004e97d:'push 0x0',0x1004e97f:'push edi',0x1004e980:'push 0xffffffff',0x1004e982:'mov eax,DWORD PTR [eax+0x4]',0x1004e98f:'push DWORD PTR [ebx+0x30]',0x1004e992:'mov eax,DWORD PTR [eax+0x24]',0x1004e99f:'je 0x1004ea39',0x1004e9a5:'cmp BYTE PTR [ecx],0x0',0x1004e9b0:'je 0x1004ea39',0x1004e9b6:'cmp DWORD PTR [eax+0x60],0x4',0x1004e9ba:'je 0x1004e9c2',0x1004e9bc:'cmp DWORD PTR [eax+0x7c],0xd',0x1004e9c7:'call DWORD PTR ds:0x101b2644',0x1004e9cd:'fstp DWORD PTR [ebp+0x8]',0x1004e9d8:'ucomiss xmm0,DWORD PTR ds:0x1013ccec',0x1004e9e3:'jnp 0x1004ea29',0x1004ea29:'push 0x0',0x1004ea2b:'push 0x10149920',0x1004ea30:'push ebx',0x1004ea31:'call 0x10057d40'
}
for a,t in points.items():at(a,t)
assert [q['value']for q in e['constants']]==[1.,0.]
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert [q['value']for q in e['literals']]==[f'weapons/ric{i}.wav'for i in range(1,6)]+['r_decals','shot']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
targets=[0x1004e8e9,0x1004e906,0x1004e923,0x1004e940,0x1004e95d]
assert e['switch_targets']==[hex(x)for x in targets]and struct.unpack('<5I',raw(0x1004ea40,20))==tuple(targets)
for i,t in enumerate(targets):
 assert t in ins;at(t,'push 0x64');at(t+2,'push 0x0');at(t+7,'mov DWORD PTR [esp+0x4],0x3f4ccccd');at(t+15,'mov DWORD PTR [esp],0x3f800000');at(t+22,'push '+hex(0x101498b0+i*20))
# Full function absence checks, not a string search in decompiler output.
body=[(a,t)for a,t in ins.items()if 0x1004e5f0<=a<0x1004e88a]
assert not any(re.search(r'\[ebp\+(0xc|0x2c|0x30)\]',t)for a,t in body)
assert not any(d in(0x1004e410,0x1004dfe0)for a,d in direct_calls if 0x1004e5f0<=a<0x1004e88a)
def api(path,start,end,data_members=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end,h.index(start))];out=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data_members:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:out.append(m[1])
 return out
engine=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for addr,n in {0x101b2644:'pfnGetCvarFloat',0x101b2714:'pfnRandomFloat',0x101b2718:'pfnRandomLong',0x101b2754:'pEfxAPI',0x101b2758:'pEventAPI'}.items():assert engine[(addr-0x101b2608)//4]==n
fx=api('external/hlsdk-portable/common/r_efx.h','struct efx_api_s','};')
for off,n in {0x20:'R_BulletImpactParticles',0xcc:'Draw_DecalIndex',0xd0:'Draw_DecalIndexFromName',0xd4:'R_DecalShoot'}.items():assert fx[off//4]==n
ev=api('external/hlsdk-portable/common/event_api.h','struct event_api_s','} event_api_t')
for off,n in {4:'EV_PlaySound',0x20:'EV_IndexFromTrace',0x24:'EV_GetPhysent',0x28:'EV_SetUpPlayerPrediction',0x2c:'EV_PushPMStates',0x30:'EV_PopPMStates',0x34:'EV_SetSolidPlayers',0x38:'EV_SetTraceHull',0x3c:'EV_PlayerTrace'}.items():assert ev[(off-4)//4]==n
def clean(s):return re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
types={'int':(4,4),'float':(4,4),'qboolean':(4,4),'byte':(1,1),'short':(2,2),'unsigned short':(2,2),'vec3_t':(12,4),'color24':(3,1),'colorVec':(16,4),'char':(1,1)}
macros={'HISTORY_MAX':64,'MAX_INFO_STRING':256,'MAX_SCOREBOARDNAME':32,'MAX_QPATH':64}
def layout(body,stop=None):
 offsets={};pos=0;align=1
 for decl in body.split(';'):
  decl=' '.join(decl.split());decl=re.sub(r'\[\s*(\w+)\s*\]',r'[\1]',decl);decl=re.sub(r'\*(\w+)',r'* \1',decl)
  if not decl:continue
  m=re.fullmatch(r'(.+?)\s+(\w+)(?:\[(\w+)\])?',decl);assert m,decl
  ty,name,n=m.groups();size,a=(4,4)if '*'in ty else types[ty];count=macros[n]if n in macros else int(n or 1)
  pos=(pos+a-1)//a*a;offsets[name]=pos;pos+=size*count;align=max(align,a)
  if name==stop:break
 return offsets,(pos+align-1)//align*align,align
trace=clean((R/'external/hlsdk-portable/common/pmtrace.h').read_text());types['pmplane_t']=(16,4)
body=re.search(r'struct pmtrace_s\s*\{(.*?)\};',trace,re.S)[1].replace('inopen, inwater','inopen; qboolean inwater')
tr,sz,_=layout(body);assert sz==0x44 and {k:tr[k]for k in ['inwater','fraction','endpos','ent']}==dict(inwater=0xc,fraction=0x10,endpos=0x14,ent=0x30)
assert -0x5c+tr['inwater']==-0x50 and -0x5c+tr['fraction']==-0x4c
ph=clean((R/'external/hlsdk-portable/pm_shared/pm_defs.h').read_text());body=re.search(r'typedef struct physent_s\s*\{(.*?)\}\s*physent_t;',ph,re.S)[1].replace('mins, maxs','mins; vec3_t maxs');po,_,_=layout(body)
assert po['solid']==0x60 and po['movetype']==0x7c
assert re.search(r'#define\s+PM_STUDIO_BOX\s+0x00000002\b',ph)
assert re.search(r'#define\s+MOVETYPE_PUSHSTEP\s+13\b',(R/'external/hlsdk-portable/common/const.h').read_text())

# Exact symbolic operand order for both endpoint arithmetic blocks (no reassociation).
add=lambda x,y:('addss',x,y);mul=lambda x,y:('mulss',x,y)
def endpoint(shot):
 reg={'ebp':0x9000,'edi':0x1000,'ebx':0x2000,'esi':0x3000,'eax':0,'xmm2':'randomX'if shot else'distance','xmm3':'randomY'if shot else'spreadY','xmm4':'spreadX'}
 mem={0x9014:0x4000,0x9024:'distance',0x9034:'spreadX',0x9038:'spreadY'};writes=[]
 for name,base in [('right',0x1000),('shoot',0x2000),('src',0x3000),('up',0x4000)]:
  for i in range(3):mem[base+4*i]=name+str(i)
 def addr(x):
  m=re.search(r'\[([a-z]+)([+-]0x[0-9a-f]+)?\]',x);assert m,x
  return reg[m[1]]+int(m[2]or'0',16)
 def rd(x):return mem[addr(x)]if '['in x else reg[x]
 def wr(x,v):
  if '['in x:a=addr(x);mem[a]=v;writes.append((a,v))
  else:reg[x]=v
 lo,hi=(0x1004e6c5,0x1004e743)if shot else(0x1004e748,0x1004e7c2);steps=0
 for a,t in sorted(ins.items()):
  if not lo<=a<hi:continue
  op,_,tail=t.partition(' ');ps=tail.split(',');steps+=1
  if op in ('mov','movss','movaps'):wr(ps[0],rd(ps[1]))
  elif op in ('mulss','addss'):wr(ps[0],(op,rd(ps[0]),rd(ps[1])))
  else:raise AssertionError(t)
 sx=mul('randomX','spreadX')if shot else'spreadX';sy=mul('randomY','spreadY')if shot else'spreadY'
 expected=[]
 for i in range(3):
  r=mul(sx,f'right{i}')if shot else mul(f'right{i}',sx)
  u=mul(sy,f'up{i}')if shot and i!=1 else mul(f'up{i}',sy)
  expected.append((0x8fe8+4*i,add(mul(add(add(r,f'shoot{i}'),u),'distance'),f'src{i}')))
 assert writes==expected,(shot,writes,expected)
 return steps
sse_steps=endpoint(False)+endpoint(True)
# Actual native stack instructions for nested decal API calls. Deliberately swap
# the global effect API during IndexFromTrace to prove cached/current table use.
reg={'ebp':0x9000,'esp':0x8000,'esi':0x12345678,'edi':0xa000,'ebx':0xb000,'eax':0};mem={0x900c:0xc000,0x101b2758:0x100000,0x101b2754:0x200000,0x100020:'IndexFromTrace',0x2000cc:'old.DrawIndex',0x2000d4:'old.DecalShoot',0x3000d0:'new.IndexFromName'};calls=[];stack_steps=0
arity={'IndexFromTrace':1,'new.IndexFromName':1,'old.DrawIndex':1,'old.DecalShoot':5};returns={'IndexFromTrace':77,'new.IndexFromName':12,'old.DrawIndex':42,'old.DecalShoot':0}
def addr(x):
 if 'ds:'in x:return int(x.split('ds:')[1],16)
 m=re.search(r'\[([a-z]+)([+-]0x[0-9a-f]+)?\]',x);assert m,x
 return reg[m[1]]+int(m[2]or'0',16)
def rd(x):return mem[addr(x)]if '['in x or'ds:'in x else reg[x]if x in reg else int(x,0)
for a,t in sorted(ins.items()):
 if not 0x1004e9e5<=a<0x1004ea29:continue
 op,_,tail=t.partition(' ');ps=tail.split(',');stack_steps+=1
 if op=='mov':reg[ps[0]]=rd(ps[1])
 elif op=='push':v=rd(ps[0]);reg['esp']-=4;mem[reg['esp']]=v
 elif op=='pop':reg[ps[0]]=mem[reg['esp']];reg['esp']+=4
 elif op=='add':reg[ps[0]]+=rd(ps[1])
 elif op=='call':
  assert tail=='eax';name=reg['eax'];args=[mem[reg['esp']+4*i]for i in range(arity[name])];calls.append((name,args))
  if name=='IndexFromTrace':mem[0x101b2754]=0x300000
  reg['eax']=returns[name]
 else:raise AssertionError(t)
assert calls==[('IndexFromTrace',[0xb000]),('new.IndexFromName',[0xc000]),('old.DrawIndex',[12]),('old.DecalShoot',[42,77,0,0xa000,0])]
assert reg['esp']==0x8000 and reg['esi']==0x12345678
# Native signed magic division reconstruction, checked against truncating integer
# remainder over every normal PRNG result and signed boundary cases.
def signed(x):x&=0xffffffff;return x-0x100000000 if x&0x80000000 else x
def ricochet(value):
 if value>=16383:return None
 edx=(0x66666667*value)>>32;edx>>=1;quotient=edx+((edx&0xffffffff)>>31);remainder=value-5*quotient
 return remainder if (remainder&0xffffffff)<=4 else None
values=list(range(32768))+[-2147483648,-2147483647,-100,-6,-5,-4,-1,2147483647]
for v in values:
 quotient=(abs(v)//5)*(-1 if v<0 else 1);rem=v-5*quotient
 expected=rem if v<16383 and 0<=rem<=4 else None
 assert ricochet(v)==expected
counts=[sum(ricochet(v)==i for v in range(32768))for i in range(5)];assert counts==[3277,3277,3277,3276,3276]
# Ordered equality UCOMISS/LAHF/TEST AH,44/JNP gates and local sequencing model.
import math

def ordered_equal_branch(a,b):
 unordered=math.isnan(a)or math.isnan(b);zf=unordered or a==b;pf=unordered
 ah=(64 if zf else 0)|(4 if pf else 0);return (ah&0x44).bit_count()%2==1
assert ordered_equal_branch(1.,1.)and not ordered_equal_branch(float('nan'),1.)
assert ordered_equal_branch(-0.,0.)and not ordered_equal_branch(-1.,0.)

def sequence(shots,bullet,fraction,water):
 out=[]
 for _ in range(max(0,shots)):
  out+=['prediction01','push','solid-idx','hull2','trace2-ignore-1']
  if not ordered_equal_branch(fraction,1.)and water==0:
   if bullet!=4:out.append('material-helper')
   out.append('impact-dispatch')
  out.append('pop')
 return out
seqfixtures=0
for shots in [-1,0,1,2]:
 for bullet in [0,4,99]:
  for frac in [0.,1.,2.,float('nan')]:
   for water in [0,1,-1]:
    out=sequence(shots,bullet,frac,water);n=max(0,shots);hit=frac!=1. and water==0
    assert out.count('push')==out.count('pop')==out.count('trace2-ignore-1')==n
    assert out.count('impact-dispatch')==(n if hit else 0)
    assert out.count('material-helper')==(n if hit and bullet!=4 else 0)
    seqfixtures+=1
# Rejection uses ordered >1, not >=; random generation itself is not emulated.
for value,retry in [(0.,False),(1.,False),(1.0000001192092896,True),(float('nan'),False),(float('inf'),True)]:assert (value>1.)==retry
report=dict(result='PASS',target_executed=False,primary_bodies=3,source_c=3,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=2,switch_targets=len(targets),symbolic_sse_steps=sse_steps,symbolic_endpoint_outputs=6,nested_api_stack_steps=stack_steps,nested_api_calls=calls,ricochet_fixtures=len(values),ricochet_normal_counts=counts,sequence_fixtures=seqfixtures,checks=['independent PE byte mapper and pinned original','complete REA boundaries and normalized C','SDK32 pmtrace/physent/API layouts','all direct transfers plus indirect switch table','scalar SSE operand order for both spread routes','native nested decal stack with cached/current API distinction','normal PRNG domain and signed remainder boundaries,ordered gate/sequence models'],unresolved=['material/audio1004ea60 and custom shot10057d40','engine trace/PRNG/effects and original runtime equivalence','weapon callers and server damage'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(report,ensure_ascii=False))
