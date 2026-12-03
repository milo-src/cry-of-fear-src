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
primary='1004e3d0 1004e410 1004e530'.split()
ends=[0x1004e410,0x1004e52d,0x1004e5a8]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==3 and len(e['ranges'])==4
meta=json.loads((R/'decompiled/client/captures/event-impact-native/capture.json').read_text());assert len(meta['functions'])==3 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',6)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/event-impact-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x1004dfe0,0x1000c900}


points={
0x1004e3d3:'mov ecx,DWORD PTR [ebp+0x8]',0x1004e3d6:'movq xmm0,QWORD PTR [ecx+0x170]',0x1004e3de:'mov eax,DWORD PTR [ecx+0x178]',0x1004e3e4:'movq QWORD PTR [ecx+0xb8c],xmm0',0x1004e3ec:'movq xmm0,QWORD PTR [ecx+0x17c]',0x1004e3f4:'mov DWORD PTR [ecx+0xb94],eax',0x1004e3fa:'mov eax,DWORD PTR [ecx+0x184]',0x1004e400:'movq QWORD PTR [ecx+0xb98],xmm0',0x1004e408:'mov DWORD PTR [ecx+0xba0],eax',0x1004e40f:'ret',
0x1004e41f:'cmp esi,0x1',0x1004e422:'jl 0x1004e432',0x1004e424:'call DWORD PTR ds:0x101b2698',0x1004e430:'jle 0x1004e436',0x1004e436:'mov ebx,DWORD PTR [ebp+0x20]',0x1004e43b:'je 0x1004e524',0x1004e441:'mov esi,DWORD PTR [ebp+0x24]',0x1004e444:'mov ecx,DWORD PTR [esi]',0x1004e446:'mov eax,ecx',0x1004e448:'cdq',0x1004e449:'idiv ebx',0x1004e44b:'lea eax,[ecx+0x1]',0x1004e44e:'mov DWORD PTR [esi],eax',0x1004e450:'test edx,edx',0x1004e452:'jne 0x1004e524',0x1004e45f:'je 0x1004e4ed',0x1004e465:'mov ecx,DWORD PTR [ebp+0x18]',0x1004e46b:'mov eax,DWORD PTR [ebp+0x14]',0x1004e4eb:'jmp 0x1004e506',0x1004e506:'push DWORD PTR [ebp+0x10]',0x1004e509:'lea eax,[ebp-0xc]',0x1004e50d:'call 0x1004dfe0',0x1004e515:'xor eax,eax',0x1004e517:'cmp ebx,0x1',0x1004e51a:'setne al',0x1004e526:'xor eax,eax',
0x1004e536:'cmp DWORD PTR [eax+0x8c],0x1',0x1004e53d:'jne 0x1004e564',0x1004e53f:'push 0x2',0x1004e541:'push 0x0',0x1004e543:'call DWORD PTR ds:0x101b2718',0x1004e549:'inc eax',0x1004e54b:'push 0x10149890',0x1004e550:'push 0x101ba510',0x1004e555:'call 0x1000c900',0x1004e55d:'mov eax,0x101ba510',0x1004e564:'cmp DWORD PTR [eax+0x68],0x0',0x1004e568:'je 0x1004e583',0x1004e56a:'push 0x1014989c',0x1004e574:'call 0x1000c900',0x1004e583:'push 0x4',0x1004e585:'push 0x0',0x1004e587:'call DWORD PTR ds:0x101b2718',0x1004e58d:'inc eax',0x1004e58f:'push 0x101498a8',0x1004e599:'call 0x1000c900',0x1004e5a1:'mov eax,0x101ba510',
0x100506e8:'mov eax,DWORD PTR [eax+0xc0]',0x100506ee:'call eax',0x100506f7:'je 0x10050780',0x100506fd:'or DWORD PTR [ecx],0x80000',0x10050779:'mov DWORD PTR [ecx+0x28],0x1004e3d0'
}
for a,t in points.items():at(a,t)
assert [q['value']for q in e['constants']]==[16.,4.,10.]
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert [q['value']for q in e['literals']]==['{break%i','{bproof1','{shot%i']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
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

types['cl_entity_t']=(sz,al)
temp=clean((R/'external/hlsdk-portable/common/r_efx.h').read_text());body=re.search(r'typedef struct tempent_s\s*\{(.*?)\}\s*TEMPENTITY;',temp,re.S)[1]
body=re.sub(r'void\s*\(\s*\*(\w+)\)\s*\([^;]*\);',r'void * \1;',body)
to,_,_=layout(body);assert to['entity']==0x44 and to['callback']==0x28 and to['flags']==0
assert to['entity']+ce['baseline']+es['vuser1']==0x170 and to['entity']+ce['baseline']+es['vuser2']==0x17c
assert to['entity']+ce['origin']==0xb8c and to['entity']+ce['angles']==0xb98
ph=clean((R/'external/hlsdk-portable/pm_shared/pm_defs.h').read_text());body=re.search(r'typedef struct physent_s\s*\{(.*?)\}\s*physent_t;',ph,re.S)[1]
body=body.replace('mins, maxs','mins; vec3_t maxs');po,_,_=layout(body)
assert po['classnumber']==0x8c and po['rendermode']==0x68
assert re.search(r'#define\s+FTENT_CLIENTCUSTOM\s+0x00080000\b',temp)
def api(path,start,end,data_members=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end,h.index(start))];out=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data_members:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:out.append(m[1])
 return out
engine=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
assert engine[(0x101b2718-0x101b2608)//4]=='pfnRandomLong'and engine[(0x101b2698-0x101b2608)//4]=='GetMaxClients'
# Symbolic dataflow over every instruction in the player tracer arithmetic block.
reg={'ebp':0x9000,'edi':0x1000,'eax':0,'ecx':0};mem={0x9014:0x2000,0x9018:0x3000,0x1013ef2c:16.,0x1013ef00:4.};writes=[]
for name,base in [('src',0x1000),('forward',0x2000),('right',0x3000)]:
 for i in range(3):mem[base+i*4]=name+str(i)
reg['xmm0']='src0'
def addr(x):
 if 'ds:'in x:return int(x.split('ds:')[1],16)
 m=re.search(r'\[([a-z]+)([+-]0x[0-9a-f]+)?\]',x);assert m,x
 return reg[m[1]]+int(m[2]or'0',16)
def rd(x):return mem[addr(x)]if '['in x or'ds:'in x else reg[x]
def wr(x,v):
 if '['in x:a=addr(x);mem[a]=v;writes.append((a,v))
 else:reg[x]=v
steps=0
for a,t in sorted(ins.items()):
 if not 0x1004e465<=a<0x1004e4eb:continue
 op,_,tail=t.partition(' ');ps=tail.split(',');steps+=1
 if op in ('mov','movss'):wr(ps[0],rd(ps[1]))
 elif op=='xorps':assert ps[0]==ps[1];wr(ps[0],0.)
 elif op in ('addss','mulss','subss'):wr(ps[0],(op,rd(ps[0]),rd(ps[1])))
 else:raise AssertionError(t)
add=lambda x,y:('addss',x,y);mul=lambda x,y:('mulss',x,y)
expected=[]
for i in range(3):
 src=('subss',f'src{i}',4.)if i==2 else add(f'src{i}',0.)
 expected.append((0x8ff4+i*4,add(add(add(f'right{i}',f'right{i}'),src),mul(f'forward{i}',16.))))
assert writes==expected
# Byte provenance for exact MOVQ/MOV pose copy, preserving arbitrary float bits.
regs={};memory={i:('source',i)for i in range(0x170,0x188)};copied=[]
for a,t in sorted(ins.items()):
 if not 0x1004e3d6<=a<=0x1004e408:continue
 op,_,tail=t.partition(' ');dst,src=tail.split(',');assert op in ('mov','movq');n=8 if 'QWORD'in tail else 4
 m=re.search(r'\[ecx\+(0x[0-9a-f]+)\]',tail);off=int(m[1],16)
 if '['in src:regs[dst]=tuple(memory[off+i]for i in range(n))
 else:
  for i,v in enumerate(regs[src]):memory[off+i]=v;copied.append(off+i)
assert copied==list(range(0xb8c,0xba4))
for i in range(24):assert memory[0xb8c+i]==('source',0x170+i)
# Signed IDIV semantics and documented counter update ordering; this is a bounded
# model tied to the exact checkpoints, not an engine runtime test.
def tick(old,freq):
 if freq==0:return old,False,0,None
 if old==-2147483648 and freq==-1:return old,False,None,'#DE'
 quotient=(abs(old)//abs(freq))*(-1 if (old<0)!=(freq<0)else 1);rem=old-quotient*freq
 count=(old+1)&0xffffffff;count=count-0x100000000 if count&0x80000000 else count
 emitted=rem==0;return count,emitted,int(emitted and freq!=1),None
cases=[(0,0,(0,False,0,None)),(0,1,(1,True,0,None)),(1,1,(2,True,0,None)),(0,2,(1,True,1,None)),(1,2,(2,False,0,None)),(-2,2,(-1,True,1,None)),(-1,2,(0,False,0,None)),(2,-2,(3,True,1,None)),(-1,-1,(0,True,1,None)),(-2147483648,-1,(-2147483648,False,None,'#DE')),(2147483647,1,(-2147483648,True,0,None))]
for old,freq,want in cases:assert tick(old,freq)==want
# Decal selection specifies calls and shared return; no claim about PRNG or CRT internals.
def decal(classnumber,render,result):
 if classnumber==1:return (0,2),'{break%i',((result+1+2**31)%2**32)-2**31
 if render!=0:return None,'{bproof1',None
 return (0,4),'{shot%i',((result+1+2**31)%2**32)-2**31
fixtures=[(1,0,0,((0,2),'{break%i',1)),(1,5,2,((0,2),'{break%i',3)),(0,1,0,(None,'{bproof1',None)),(2,-1,0,(None,'{bproof1',None)),(0,0,4,((0,4),'{shot%i',5)),(1,0,2147483647,((0,2),'{break%i',-2147483648))]
for cl,rm,value,want in fixtures:assert decal(cl,rm,value)==want
report=dict(result='PASS',target_executed=False,primary_bodies=3,source_c=3,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=3,symbolic_sse_steps=steps,symbolic_outputs=3,pose_bytes=24,tracer_boundary_fixtures=len(cases),decal_fixtures=len(fixtures),checks=['independent PE byte mapper and pinned original','complete REA boundaries and normalized C','SDK32 TEMPENTITY/entity/physent/API layouts','symbolic scalar SSE and bit-exact pose copy provenance','signed division ordering and decal selection models'],unresolved=['full bullet loop1004e5f0 and decal trace dispatch1004e5b0/1004e890','full temp model producer and engine update/collision/sound','original runtime equivalence'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(report,ensure_ascii=False))
