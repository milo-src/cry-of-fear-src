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
primary='1008f210 1008f860 1008f150 10090c30 10090f10 10091190 100911c0'.split()
ends=[0x1008f85a,0x1008ffa7,0x1008f207,0x10090dc8,0x10091129,0x100911b1,0x100913e3]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==9 and len(e['ranges'])==8
meta=json.loads((R/'decompiled/client/captures/studio-pose-native/capture.json').read_text(encoding='utf8'));assert len(meta['functions'])==7 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',6),('rea-math',8)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/studio-pose-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra'and q['provider']['version']=='12.1.4'
 info=next(x['normalized_result']for x in all_records if x['operation']=='procedure_info'and x['parameters']['procedure']==f['procedure'])
 assert info['entrypoint']==hex(start)and info['body']['ranges']==[dict(start=hex(start),end=hex(end-1))]and info['body']['total_bytes']==end-start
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
assert {d for a,d in direct_calls}=={0x10090c30,0x10094730,0x10090f10,0x100911c0,0x10091190,0x100b42c0,0x100f8320,0x100f8160}
points={
0x1008f27d:'cmp eax,0x4',0x1008f280:'jne 0x1008f402',0x1008f29e:'addss xmm0,xmm3',0x1008f2a5:'comisd xmm0,xmm2',0x1008f2a9:'jbe 0x1008f2d4',0x1008f2ab:'ucomiss xmm1,DWORD PTR [ecx+0xb10]',0x1008f2b3:'test ah,0x44',0x1008f2b6:'jnp 0x1008f2d4',0x1008f2bb:'subss xmm1,DWORD PTR [ecx+0xb10]',0x1008f2ca:'divsd xmm2,xmm0',0x1008f2d7:'cmp DWORD PTR [esi+0x18],0x0',0x1008f2db:'je 0x1008f2ec',0x1008f2e0:'subsd xmm0,QWORD PTR ds:0x1013eec0',0x1008f2f4:'minss xmm3,xmm7',0x1008f318:'maxss xmm2,xmm3',
0x1008f359:'comiss xmm1,xmm5',0x1008f37e:'jbe 0x1008f386',0x1008f380:'subss xmm1,xmm3',0x1008f386:'comiss xmm4,xmm1',0x1008f389:'jbe 0x1008f38f',0x1008f38b:'addss xmm1,xmm3',0x1008f3a3:'comiss xmm0,xmm5',0x1008f3ab:'jbe 0x1008f3b3',0x1008f3b3:'comiss xmm4,xmm0',0x1008f3b6:'jbe 0x1008f3bc',0x1008f3da:'comiss xmm0,xmm5',0x1008f3dd:'jbe 0x1008f3ee',0x1008f3ee:'comiss xmm4,xmm0',0x1008f3f1:'jbe 0x1008f3f7',
0x1008f405:'test eax,eax',0x1008f407:'je 0x1008f42b',0x1008f431:'xorps xmm1,XMMWORD PTR ds:0x1013e430',0x1008f449:'call DWORD PTR ds:0x10545850',0x1008f451:'jne 0x1008f71e',0x1008f552:'cmp DWORD PTR [ebp+0x8],0x0',0x1008f556:'je 0x1008f71e',0x1008f56a:'movsd xmm2,QWORD PTR ds:0x101517a8',0x1008f75c:'ucomiss xmm1,xmm0',0x1008f760:'test ah,0x44',0x1008f763:'jnp 0x1008f853',0x1008f857:'ret 0x4',
0x1008f881:'cmp eax,DWORD PTR [edx+0xa4]',0x1008f887:'jl 0x1008f899',0x1008f889:'mov DWORD PTR [ecx+0x2dc],0x0',0x1008f899:'imul ebx,DWORD PTR [ecx+0x2dc],0xb0',0x1008f8bd:'fstp QWORD PTR [ebp-0x4c]',0x1008f8e7:'cmp DWORD PTR [ebx+0x78],0x1',0x1008f8eb:'jle 0x1008facb',0x1008f9a3:'cmp DWORD PTR [ebx+0x78],0x4',0x1008f9a7:'jne 0x1008facb',0x1008facb:'cmp DWORD PTR [edi+0x18],0x0',0x1008facf:'je 0x1008fd19',0x1008fae0:'ucomiss xmm0,DWORD PTR ds:0x1013ccec',0x1008fae8:'test ah,0x44',0x1008faeb:'jnp 0x1008fd19',0x1008faf4:'addsd xmm0,QWORD PTR ds:0x1013ee60',0x1008fafc:'comisd xmm0,QWORD PTR [edi+0x8]',0x1008fb01:'jbe 0x1008fd19',0x1008fb10:'cmp eax,DWORD PTR [ecx+0xa4]',0x1008fb16:'jge 0x1008fd19',0x1008fb5d:'cmp DWORD PTR [ebx+0x78],0x1',0x1008fb61:'jle 0x1008fcc7',0x1008fbd9:'cmp DWORD PTR [ebx+0x78],0x4',0x1008fbdd:'jne 0x1008fcc7',0x1008fceb:'divsd xmm1,QWORD PTR ds:0x1013ee60',0x1008fcf3:'subsd xmm0,xmm1',0x1008fd17:'jmp 0x1008fd2d',0x1008fd25:'movss DWORD PTR [eax+0xb38],xmm0',
0x1008fd40:'test ecx,ecx',0x1008fd42:'je 0x1008fe4f',0x1008fd48:'mov edx,DWORD PTR [ecx+0x17c]',0x1008fd4e:'test edx,edx',0x1008fd50:'je 0x1008fe4f',0x1008fd56:'cmp edx,DWORD PTR [eax+0xa4]',0x1008fd5c:'jl 0x1008fd6e',0x1008fd5e:'mov DWORD PTR [ecx+0x17c],0x0',0x1008fd6e:'imul esi,DWORD PTR [ecx+0x17c],0xb0',0x1008fd91:'movss xmm0,DWORD PTR [ecx+0x180]',0x1008fdd0:'mov ecx,0x10151684',0x1008fdfc:'je 0x1008fe4f',0x1008fe4d:'jl 0x1008fdd0',
0x1008fead:'mov edx,DWORD PTR [eax]',0x1008feaf:'cmp edx,0xffffffff',0x1008feb2:'jne 0x1008ff2d',0x1008feb4:'call DWORD PTR ds:0x10545850',0x1008fec9:'je 0x1008fef2',0x1008fed1:'call 0x10090f10',0x1008fee8:'call 0x10091190',0x1008fef8:'call 0x10090f10',0x1008ff10:'call 0x10090f10',0x1008ff28:'call DWORD PTR [edx+0x30]',0x1008ff44:'call 0x10090f10',0x1008ff65:'call 0x10090f10',0x1008ff7a:'add esi,0x30',0x1008ff7d:'add DWORD PTR [ebp-0x38],0x70',0x1008ff81:'add edx,0x10',0x1008ff90:'jl 0x1008fe80',
0x1008f175:'mov DWORD PTR [esi+0x5c],eax',0x1008f17f:'jle 0x1008f201',0x1008f186:'lea ecx,[esi+0x60]',0x1008f18b:'add esi,0x2860',0x1008f1ab:'jne 0x1008f1a0',0x1008f1af:'lea eax,[esi-0x1800]',0x1008f1b9:'mov eax,DWORD PTR [eax+0x40a8]',0x1008f1cb:'mov eax,DWORD PTR [esi+0x40ac]',0x1008f1e2:'add edi,0x70',0x1008f1ec:'add ecx,0x20',0x1008f1ef:'add ebx,0x30',0x1008f1fe:'jl 0x1008f197',
}
for a,t in points.items():at(a,t)
# Every virtual-callback site in SetupBones is assigned a table target, but targets' internals remain queued.
virtual={0x1008f8ad:0x2c,0x1008f8c0:0x10,0x1008f8e4:0x44,0x1008f91f:0x44,0x1008f926:0x28,0x1008f9a0:0x34,0x1008f9db:0x44,0x1008fa0c:0x44,0x1008fa6a:0x34,0x1008fac8:0x34,0x1008fb34:0x10,0x1008fb5a:0x44,0x1008fb97:0x44,0x1008fbd6:0x34,0x1008fc13:0x44,0x1008fc46:0x44,0x1008fc85:0x34,0x1008fcc4:0x34,0x1008fd14:0x34,0x1008fd88:0x10,0x1008fdac:0x44,0x1008ff28:0x30}
targets={0x10:0x1008e6e0,0x14:0x1008f210,0x18:0x1008f860,0x20:0x1008f150,0x28:0x1008e530,0x2c:0x1008e160,0x30:0x1008e5a0,0x34:0x1008ffb0,0x44:0x1008c3f0}
for a,off in virtual.items():assert re.search(r'\[e[ad]x\+'+hex(off)+r'\]',ins[a]),(hex(a),ins[a])
for table in e['vtables']:
 base=int(table['address'],16)
 for slot in table['slots']:assert struct.unpack('<I',raw(base+int(slot['offset'],16),4))[0]==int(slot['target'],16)
 for off,dst in targets.items():assert struct.unpack('<I',raw(base+off,4))[0]==dst
for q in e['constants']:assert struct.unpack('<d'if q['size']==8 else'<f',raw(int(q['address'],16),q['size']))[0]==q['value']
assert [q['value']for q in e['constants']]==[1.,1.,-1.,360.,-180.,180.,2**-31,255.,0.,.2,0.017453292519943295]
assert raw(0x1013e430,16)==struct.pack('<4I',*([0x80000000]*4))
assert raw(0x10151684,12)==b'Bip01 Spine\0'
# SDK32 declarations are parsed independently; no host pointer-size assumptions.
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
for k,v in {'angles':0x2cc,'sequence':0x2dc,'scale':0x2f0,'movetype':0x308,'animtime':0x30c,'blending':0x31c}.items():assert ce['curstate']+es[k]==v
for k,v in {'prevanimtime':0xb10,'sequencetime':0xb14,'prevseqblending':0xb18,'prevorigin':0xb1c,'prevangles':0xb28,'prevsequence':0xb34,'prevframe':0xb38,'prevblending':0xb40}.items():assert ce['latched']+layouts['latchedvars_t'][k]==v
assert ce['origin']==0xb48 and ce['angles']==0xb54
sh=clean((R/'external/hlsdk-portable/engine/studio.h').read_text());structs={m[2]:m[1]for m in re.finditer(r'typedef struct\s*\{(.*?)\}\s*(\w+);',sh,re.S)}
ho,_,_=layout(structs['studiohdr_t'],'seqindex');assert{n:ho[n]for n in ['numbones','boneindex','numseq','seqindex']}==dict(numbones=0x8c,boneindex=0x90,numseq=0xa4,seqindex=0xa8)
bo,sz,_=layout(structs['mstudiobone_t']);assert sz==0x70 and bo['parent']==0x20 and bo['name']==0
so,sz,_=layout(structs['mstudioseqdesc_t']);assert sz==0xb0 and so['numblends']==0x78
pi=clean((R/'external/hlsdk-portable/common/com_model.h').read_text());po,_,_=layout(re.search(r'typedef struct player_info_s\s*\{(.*?)\}\s*player_info_t;',pi,re.S)[1],'gaitframe');assert po['gaitsequence']==0x17c and po['gaitframe']==0x180
assert re.search(r'#define\s+MOVETYPE_STEP\s+4\b',(R/'external/hlsdk-portable/common/const.h').read_text())
assert re.search(r'#define\s+MAXSTUDIOBONES\s+128\b',sh)
api=(R/'external/hlsdk-portable/common/r_studioint.h').read_text();api=api.split('typedef struct engine_studio_api_s')[1].split('} engine_studio_api_t;')[0]
names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',api);assert names[(0x10545850-0x105457b0)//4]=='IsHardware'
assert 0x60+128*32==0x1060 and 0x1060+128*48==0x2860 and 0x2860+128*48==0x4060
for p,q,nxt in [(0x10550f48,0x10551548,0x10551d48),(0x10551d48,0x10552348,0x10552b48),(0x10552b48,0x10553148,0x10553948),(0x10553948,0x10553f48,0x10554748)]:assert q-p==128*12 and nxt-q==128*16
# Symbolic execution of decoded arithmetic verifies matrix formula/sign/transpose and store coverage.
# This intentionally abstracts rounding, not a floating-point or runtime-equivalence assertion.
from fractions import Fraction
class Poly:
 def __init__(self,x=0):
  self.v=x if isinstance(x,dict)else({():Fraction(x)}if x else{})
 def __add__(self,o):
  o=o if isinstance(o,Poly)else Poly(o);v=dict(self.v)
  for k,n in o.v.items():v[k]=v.get(k,0)+n
  return Poly({k:n for k,n in v.items()if n})
 def __neg__(self):return Poly({k:-n for k,n in self.v.items()})
 def __sub__(self,o):return self+-aspoly(o)
 def __mul__(self,o):
  o=aspoly(o);v={}
  for k,n in self.v.items():
   for j,m in o.v.items():t=tuple(sorted(k+j));v[t]=v.get(t,0)+n*m
  return Poly({k:n for k,n in v.items()if n})
 __radd__=__add__
 __rmul__=__mul__
 def __rsub__(self,o):return aspoly(o)+-self
 def __eq__(self,o):return self.v==aspoly(o).v
 def __repr__(self):return str(self.v)
def aspoly(x):return x if isinstance(x,Poly)else Poly(x)
def sym(x):return Poly({(x,):Fraction(1)})
def arithmetic(start,end,registers,inputs,call_results=None):
 regs={};mem={k:aspoly(v)for k,v in inputs.items()};writes=[];calls=[];conversions=[]
 def key(x):
  m=re.search(r'\[([a-z]+)([+-]0x[0-9a-f]+)?\]',x)
  if m:return registers.get(m[1],m[1]),int(m[2],16)if m[2]else 0
  m=re.search(r'ds:(0x[0-9a-f]+)',x)
  if m:return 'raw',int(m[1],16)
  raise AssertionError(x)
 def get(x):
  if x.startswith('xmm'):return regs[x]
  k=key(x)
  if k[0]=='raw':
   size=8 if 'QWORD'in x else 4
   return Poly(struct.unpack('<d'if size==8 else'<f',raw(k[1],size))[0])
  return mem[k]
 def put(x,v):
  if x.startswith('xmm'):regs[x]=v
  else:
   k=key(x);mem[k]=v
   if k[0]=='C':writes.append(k[1])
 for addr,t in ins.items():
  if not start<=addr<end:continue
  op,_,arg=t.partition(' ');ops=arg.split(',')
  if op in ['movss','movsd','movaps']:put(ops[0],get(ops[1]))
  elif op in ['cvtps2pd','cvtpd2ps','cvtsd2ss']:conversions.append((addr,op));put(ops[0],get(ops[1]))
  elif op in ['mulss','mulsd','addss','addsd','subss','subsd']:
   a,b=get(ops[0]),get(ops[1]);put(ops[0],a*b if op.startswith('mul')else a+b if op.startswith('add')else a-b)
  elif op=='xorps':
   if ops[0]==ops[1]:put(ops[0],Poly())
   else:assert ops[1]=='XMMWORD PTR ds:0x1013e430';put(ops[0],-get(ops[0]))
  elif op=='call':
   assert call_results and addr in call_results
   source,result=call_results[addr];assert regs['xmm0']==source,(hex(addr),regs['xmm0'],source);regs['xmm0']=result;calls.append(addr)
  elif op=='mov'and ops[0].startswith('DWORD PTR [eax'):
   assert ops[1]=='0x0';put(ops[0],Poly())
  else:assert op in ['push','pop','mov','sub','ret'],(hex(addr),t)
 return mem,writes,calls,conversions
A=[sym('A'+str(i))for i in range(12)];B=[sym('B'+str(i))for i in range(12)]
mem,stores,_,conv=arithmetic(0x10090f10,0x10091129,{'edx':'A','ecx':'B','eax':'C'},{**{('A',i*4):v for i,v in enumerate(A)},**{('B',i*4):v for i,v in enumerate(B)}})
assert stores==list(range(0,48,4)) and conv==[]
for r in range(3):
 for c in range(4):
  expected=sum(A[r*4+k]*B[k*4+c]for k in range(3))+(A[r*4+3]if c==3 else 0)
  assert mem['C',r*16+c*4]==expected
x,y,z,w=[sym(k)for k in ['x','y','z','w']]
mem,stores,_,conv=arithmetic(0x100911c0,0x100913e3,{'ecx':'Q','eax':'C'},{('Q',i*4):v for i,v in enumerate([x,y,z,w])})
expected=[1-2*y*y-2*z*z,2*x*y-2*w*z,2*x*z+2*w*y,2*x*y+2*w*z,1-2*x*x-2*z*z,2*y*z-2*w*x,2*x*z-2*w*y,2*w*x+2*y*z,1-2*x*x-2*y*y]
assert stores==[0,16,32,4,20,36,8,24,40]
for off,value in zip([0,4,8,16,20,24,32,36,40],expected):assert mem['C',off]==value
assert len([a for a,op in conv if op=='cvtpd2ps'])==9
angles=[sym('pitch'),sym('yaw'),sym('roll')];sp,cp,sy,cy,sr,cr=[sym(k)for k in ['sp','cp','sy','cy','sr','cr']];k=Poly(0.017453292519943295)
call_results={0x10090c56:(angles[1]*k,sy),0x10090c69:(angles[1]*k,cy),0x10090c92:(angles[0]*k,sp),0x10090ca5:(angles[0]*k,cp),0x10090ccf:(angles[2]*k,sr),0x10090ce2:(angles[2]*k,cr)}
mem,stores,calls,conv=arithmetic(0x10090c30,0x10090dc8,{'esi':'angles','eax':'C'},{('angles',i*4):v for i,v in enumerate(angles)},call_results)
assert sorted(stores)==list(range(0,48,4))and len(calls)==6
expected=[cp*cy,(sr*sp)*cy-cr*sy,(cr*sp)*cy-(-sy)*sr,0,cp*sy,(sr*sp)*sy+cr*cy,(cr*sp)*sy-sr*cy,0,-sp,sr*cp,cr*cp,0]
for i,v in enumerate(expected):assert mem['C',i*4]==v
assert len([a for a,op in conv if op=='cvtpd2ps'])==3 and len([a for a,op in conv if op=='cvtsd2ss'])==6
assert [(a,d)for a,d in direct_calls if 0x10090c30<=a<0x10090dc8]==[(a,0x100f8320 if i%2==0 else 0x100f8160)for i,a in enumerate(sorted(call_results))]
assert [t for a,t in ins.items()if 0x10091190<=a<0x100911b1 and t.startswith('movups')]==['movups xmm0,XMMWORD PTR [ecx]','movups XMMWORD PTR [eax],xmm0','movups xmm0,XMMWORD PTR [ecx+0x10]','movups XMMWORD PTR [eax+0x10],xmm0','movups xmm0,XMMWORD PTR [ecx+0x20]','movups XMMWORD PTR [eax+0x20],xmm0']
# Preserve original non-overlap contract: input loads still follow output stores in concat/quat.
for lo,hi in [(0x10090f10,0x10091129),(0x100911c0,0x100913e3)]:
 first=min(a for a,t in ins.items()if lo<=a<hi and t.startswith('movss DWORD PTR [eax'))
 assert any(a>first and ('DWORD PTR [ecx'in t or'DWORD PTR [edx'in t)for a,t in ins.items()if lo<=a<hi)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==7 and{n['address'][2:]for n in notes}==set(primary)
assert all(all((R/f).is_file()for f in n['evidence_paths'])for n in notes)
print(f'PASS studio pose: 7 new C,9 C/8 ASM/{rows} byte rows,{len(points)} semantic checkpoints,{branches} branches,{len(direct_calls)} direct calls,22 virtual sites,11 constants; independent symbolic matrix formulas/store coverage, SDK32 entity/latched/model/player layouts; static only')
