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
primary='1004e250 1004dfe0 1004e390 1004e3b0 1004e3c0'.split()
ends=[0x1004e30e,0x1004dff1,0x1004e3a1,0x1004e3ba,0x1004e3c6]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==5 and len(e['ranges'])==7
meta=json.loads((R/'decompiled/client/captures/event-view-native/capture.json').read_text());assert len(meta['functions'])==5 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',12)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=False,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==10;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/event-view-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x1004e310,0x1004e370,0x1004e3c0}


# Preserve both nonretryable Ghidra-inventory failures; only the 10 successful
# evidence records are used to make provider pseudocode/body claims.
for suffix,op in [('001-procedure_pseudo_code','procedure_pseudo_code'),('007-procedure_info','procedure_info')]:
 q=json.loads((P/('rea-failed-'+suffix+'.json')).read_text(encoding='utf8'));assert q['isError']is True
 errors=[json.loads(c['text'])['error']for c in q['content']if c['type']=='text']
 assert len(errors)==1 and errors[0]['code']=='invalid_request'and errors[0]['retryable']is False
 assert 'No procedure exists at the requested address: ram:0x1006e2e0'in errors[0]['message']
 assert errors[0]['details']['operation']==op
assert not any(f['procedure']=='ram:0x1006e2e0'for f in meta['functions'])
points={
0x1004e25b:'mov DWORD PTR [ebp-0xc],0x0',0x1004e262:'mov DWORD PTR [ebp-0x8],0x0',0x1004e269:'mov edi,DWORD PTR [esi+0x4]',0x1004e26d:'mov DWORD PTR [ebp-0x4],0x41e00000',0x1004e274:'call 0x1004e370',0x1004e27e:'je 0x1004e2c3',0x1004e281:'call 0x1004e310',0x1004e28b:'je 0x1004e2fe',0x1004e28d:'mov eax,ds:0x105593b8',0x1004e292:'cmp eax,0x4',0x1004e295:'je 0x1004e2fe',0x1004e299:'je 0x1004e2b2',0x1004e29b:'mov eax,ds:0x1018e998',0x1004e2a5:'ucomiss xmm0,DWORD PTR ds:0x1013e3e0',0x1004e2ad:'test ah,0x44',0x1004e2b0:'jnp 0x1004e2fe',0x1004e2bb:'mov eax,DWORD PTR [eax+0x18]',0x1004e2be:'call eax',0x1004e2c3:'movss xmm1,DWORD PTR [ebp-0x4]',0x1004e2d9:'movss DWORD PTR [eax],xmm0',0x1004e2e7:'movss DWORD PTR [eax+0x4],xmm0',0x1004e2f5:'movss DWORD PTR [eax+0x8],xmm0',0x1004e2fe:'cmp DWORD PTR [esi+0x2c],0x1',0x1004e302:'jne 0x1004e2c3',0x1004e304:'movss xmm1,DWORD PTR ds:0x1013f534',0x1004e30c:'jmp 0x1004e2c8',
0x1004dfe0:'push ebp',0x1004dfe1:'mov ebp,esp',0x1004dfe3:'mov eax,ds:0x101b2754',0x1004dfe8:'mov eax,DWORD PTR [eax+0xac]',0x1004dfee:'pop ebp',0x1004dfef:'jmp eax',
0x1004e390:'call 0x1004e3c0',0x1004e395:'test eax,eax',0x1004e397:'je 0x1004e3a0',0x1004e399:'or DWORD PTR [eax+0x2ec],0x2',0x1004e3a0:'ret',
0x1004e3b0:'push ebp',0x1004e3b1:'mov ebp,esp',0x1004e3b3:'pop ebp',0x1004e3b4:'jmp DWORD PTR ds:0x101b26dc',0x1004e3c0:'jmp DWORD PTR ds:0x101b26d8',
0x1006d3f2:'push 0x1006e2e0',0x1006d3f7:'push 0x1014ead4',0x1006d3fc:'call DWORD PTR ds:0x101b264c',0x1006e2e0:'mov DWORD PTR ds:0x10542bc0,0x0',0x1006e2ea:'ret'
}
for a,t in points.items():at(a,t)
assert [q['value']for q in e['constants']]==[12.,2.]
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert e['literals']==[dict(address='0x1014ead4',value='finishladder')]
assert raw(0x1014ead4,13)==b'finishladder\0'
def api(path,start,end,data_members=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end,h.index(start))];out=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data_members:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:out.append(m[1])
 return out
engine=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for addr,n in {0x101b264c:'pfnAddCommand',0x101b26d8:'GetViewModel',0x101b26dc:'GetEntityByIndex',0x101b2754:'pEfxAPI',0x101b2758:'pEventAPI'}.items():assert engine[(addr-0x101b2608)//4]==n
fx=api('external/hlsdk-portable/common/r_efx.h','struct efx_api_s','};');assert fx[0xac//4]=='R_TracerEffect'
ev=api('external/hlsdk-portable/common/event_api.h','struct event_api_s','} event_api_t');assert ev[(0x18-4)//4]=='EV_LocalPlayerViewheight'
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
ent=clean((R/'external/hlsdk-portable/common/entity_state.h').read_text());es,sz,al=layout(re.search(r'struct entity_state_s\s*\{(.*?)\};',ent,re.S)[1]);types['entity_state_t']=(sz,al);assert sz==0x154
cl=clean((R/'external/hlsdk-portable/common/cl_entity.h').read_text());layouts={}
for name,body in [(m[2],m[1])for m in re.finditer(r'typedef struct\s*\{(.*?)\}\s*(\w+);',cl,re.S)]:
 off,sz,al=layout(body);types[name]=(sz,al);layouts[name]=off
ce,sz,al=layout(re.search(r'struct cl_entity_s\s*\{(.*?)\};',cl,re.S)[1]);assert sz==0xbb8

assert ce['curstate']+es['effects']==0x2ec
assert re.search(r'#define\s+EF_MUZZLEFLASH\s+2\b',(R/'external/hlsdk-portable/common/const.h').read_text())

# Bounded instruction interpreter, not target execution. Calls to previously
# analyzed helpers/engine are explicit stubs; all instructions of current bodies
# exercised here come from byte-verified disassembly. Float exception handling,
# MXCSR denormal policy and engine side effects are outside this model.
import math
u32=lambda x:x&0xffffffff
fb=lambda x:struct.unpack('<I',struct.pack('<f',x))[0]
bf=lambda x:struct.unpack('<f',struct.pack('<I',x))[0]
f32=lambda x:bf(fb(x))

def execute(entry,isplayer=1,islocal=1,mode=0,pip=0.,duck=0,view=(2.,-3.,19.),same=False,entity=0x110000,effects=0,camera=0x120000):
 reg={k:0 for k in ['eax','ebx','ecx','edx','ebp','esp','esi','edi']};reg.update(esp=0x90000,eax=0x12345678,ebp=0x88888888,esi=0x33333333,edi=0x44444444)
 origin=0xe0000;dest=origin if same else 0xf0000;initial=(.25,-2.5,1024.)
 mem={0x90000:0,0x90004:0xd0000,0x90008:dest,0x9000c:origin,0xd0004:7,0xd002c:u32(duck),0x105593b8:123,0x1018e998:0xa0000,0xa000c:fb(pip),0x1013e3e0:fb(2.),0x1013f534:fb(12.),0x101b2758:0xb0000,0xb0018:0xc0000,0x10542bc0:camera}
 for i,v in enumerate(initial):mem[origin+4*i]=fb(v)
 if not same:
  for i in range(3):mem[dest+4*i]=0xdeadbeef
 if entity:mem[entity+0x2ec]=u32(effects)
 flags=dict(zf=False,sf=False,of=False,cf=False,pf=False);calls=[];reads=[];writes=[]
 def addr(x):
  if 'ds:'in x:return int(x.split('ds:')[1],16)
  m=re.search(r'\[([a-z]+)([+-]0x[0-9a-f]+)?\]',x);assert m,x
  return u32(reg[m[1]]+int(m[2]or'0',16))
 def rd(x):
  if '['in x or'ds:'in x:
   a=addr(x);reads.append(a);return mem[a]
  if x=='ah':return (reg['eax']>>8)&255
  return reg[x]if x in reg else int(x,0)
 def wr(x,v):
  if x=='ah':reg['eax']=(reg['eax']&0xffff00ff)|((v&255)<<8)
  elif '['in x or'ds:'in x:a=addr(x);mem[a]=v;writes.append((a,v))
  else:reg[x]=v if x.startswith('xmm')else u32(v)
 def sfread(x):return rd(x)if x.startswith('xmm')else bf(rd(x))
 def sfwrite(x,v):wr(x,v if x.startswith('xmm')else fb(v))
 def logical(v):flags.update(zf=v==0,sf=bool(v&0x80000000),of=False,cf=False,pf=(v&255).bit_count()%2==0)
 def sub(a,b):
  v=u32(a-b);logical(v);flags.update(cf=a<b,of=bool(((a^b)&(a^v))&0x80000000));return v
 ranges=dict(zip(map(lambda x:int(x,16),primary),ends));ranges[0x1006e2e0]=0x1006e2eb
 addresses=sorted(a for a in ins if entry<=a<ranges[entry]);ix={a:i for i,a in enumerate(addresses)};pc=entry;steps=0
 while True:
  t=ins[pc];op,_,tail=t.partition(' ');ps=tail.split(',');steps+=1;assert steps<150
  nxt=addresses[ix[pc]+1]if ix[pc]+1<len(addresses)else None
  if op=='ret':return dict(reg=reg,mem=mem,calls=calls,reads=reads,writes=writes,steps=steps,dest=dest,origin=origin,initial=initial)
  elif op=='push':v=rd(ps[0]);reg['esp']-=4;mem[reg['esp']]=v
  elif op=='pop':wr(ps[0],mem[reg['esp']]);reg['esp']+=4
  elif op=='mov':wr(ps[0],rd(ps[1]))
  elif op=='movss':sfwrite(ps[0],sfread(ps[1]))
  elif op=='addss':sfwrite(ps[0],f32(sfread(ps[0])+sfread(ps[1])))
  elif op=='lea':wr(ps[0],addr(ps[1]))
  elif op=='add':wr(ps[0],rd(ps[0])+rd(ps[1]))
  elif op=='sub':wr(ps[0],sub(rd(ps[0]),rd(ps[1])))
  elif op=='cmp':sub(rd(ps[0]),rd(ps[1]))
  elif op=='test':logical(rd(ps[0])&rd(ps[1]))
  elif op=='or':v=rd(ps[0])|rd(ps[1]);wr(ps[0],v);logical(v)
  elif op=='ucomiss':
   a,b=sfread(ps[0]),sfread(ps[1]);un=math.isnan(a)or math.isnan(b);flags.update(zf=un or a==b,cf=un or a<b,pf=un,sf=False,of=False)
  elif op=='lahf':wr('ah',int(flags['sf'])*128+int(flags['zf'])*64+int(flags['pf'])*4+2+int(flags['cf']))
  elif op=='call':
   if tail=='0x1004e370':assert mem[reg['esp']]==7;calls.append(('IsPlayer',7));reg['eax']=u32(isplayer)
   elif tail=='0x1004e310':
    assert mem[reg['esp']]==7;calls.append(('IsLocal',7));reg['eax']=u32(islocal);mem[0x105593b8]=u32(mode) # simulate fresh post-helper mode
   elif tail=='eax'and reg['eax']==0xc0000:
    out=mem[reg['esp']];calls.append(('LocalViewheight',out))
    for i,v in enumerate(view):mem[out+4*i]=fb(v)
    reg['eax']=0x76543210 # ignored callback return
   elif tail=='0x1004e3c0':calls.append(('GetViewModel',));reg['eax']=entity
   else:raise AssertionError(t)
  elif op in ('je','jne','jnp','jmp'):
   take={'je':flags['zf'],'jne':not flags['zf'],'jnp':not flags['pf'],'jmp':True}[op]
   if take:nxt=int(tail,16)
  else:raise AssertionError((hex(pc),t))
  assert nxt is not None;pc=nxt
fixtures=0;steps=0
for player in [0,1]:
 for local in [0,1]:
  for mode in [-1,0,1,4,5]:
   for pip in [float('nan'),float('inf'),0.,2.,2.000000238418579]:
    for duck in [-1,0,1,2]:
     for same in [False,True]:
      q=execute(0x1004e250,player,local,mode,pip,duck,same=same)
      engine=bool(player and local and mode!=4 and not(mode!=0 and pip==2.))
      offs=(2.,-3.,19.)if engine else (0.,0.,12. if player and duck==1 else 28.)
      want=[fb(f32(a+b))for a,b in zip(q['initial'],offs)]
      got=[q['mem'][q['dest']+4*i]for i in range(3)];assert got==want
      names=[x[0]for x in q['calls']];assert names==['IsPlayer']+(['IsLocal']if player else[])+(['LocalViewheight']if engine else[])
      assert (0xd002c in q['reads'])==bool(player and not engine)
      assert (0x105593b8 in q['reads'])==bool(player and local)
      assert (0x1018e998 in q['reads'])==bool(player and local and mode not in(0,4))
      expected_stores=[(q['dest']+4*i,want[i])for i in range(3)]
      assert [(a,v)for a,v in q['writes']if not 0x8ff00<=a<0x90000]==expected_stores
      assert q['reg']['eax']==q['dest']and q['reg']['esp']==0x90000 and q['reg']['ebp']==0x88888888 and q['reg']['esi']==0x33333333 and q['reg']['edi']==0x44444444
      if player and not engine and duck==1:assert q['mem'][0x8fff8]==fb(28.) # z12 stays in XMM1, local z unchanged
      fixtures+=1;steps+=q['steps']
flash_cases=0
for entity in [0,0x110000]:
 for effects in [0,1,2,3,0x80000000,0xffffffff]:
  q=execute(0x1004e390,entity=entity,effects=effects)
  assert q['calls']==[('GetViewModel',)]and q['reg']['eax']==entity
  assert q['writes']==([(entity+0x2ec,effects|2)]if entity else[])
  flash_cases+=1;steps+=q['steps']
for camera in [0,1,0x120000,0xffffffff]:
 q=execute(0x1006e2e0,camera=camera);assert q['writes']==[(0x10542bc0,0)]and not q['calls']and not q['reads']
 assert q['reg']['eax']==0x12345678 and q['reg']['esp']==0x90000;steps+=q['steps']
report=dict(result='PASS',target_executed=False,primary_bodies=5,source_c=5,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=2,gun_position_fixtures=fixtures,flash_fixtures=flash_cases,finishladder_fixtures=4,interpreted_instructions=steps,provider_successful_queries=10,provider_expected_failures=2,native_only_support=['0x1006e2e0'],checks=['independent PE byte mapper and pinned original','complete successful REA subset and retained inventory errors','SDK32 API/entity/event layout','native gun-position branches, ordered stores and in-place vectors with explicit external stubs','muzzle effects preservation and finishladder single store'],unresolved=['engine callbacks and original runtime equivalence','other camera resets and transition/lifetime','Ghidra procedure inventory missing finishladder'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(report,ensure_ascii=False))
