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
primary='1008bdd0 1008c200 1008c040 100913f0 10090dd0 10091750'.split()
ends=[0x1008c007,0x1008c3ec,0x1008c1fa,0x10091744,0x10090f0c,0x10091784]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==6 and len(e['ranges'])==9
meta=json.loads((R/'decompiled/client/captures/studio-decode-native/capture.json').read_text());assert len(meta['functions'])==6 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',8),('rea-math',4)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/studio-decode-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra'and q['provider']['version']=='12.1.4'
 info=next(x['normalized_result']for x in all_records if x['operation']=='procedure_info'and x['parameters']['procedure']==f['procedure'])
 expected=[dict(start=hex(start),end=hex(end-1))]if start!=0x100913f0 else[dict(start='0x100913f0',end='0x10091509'),dict(start='0x10091510',end='0x10091743')]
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
assert {d for a,d in direct_calls}=={0x10091750,0x10090dd0,0x100913f0,0x100b42c0,0x100f7c40,0x100f8320,0x100f8160}
points={
0x1008bddf:'mov ecx,DWORD PTR [eax+0x98]',0x1008bde7:'cmp DWORD PTR [eax+0x94],edi',0x1008be22:'mov edx,DWORD PTR [ecx+0xc]',0x1008be25:'mov esi,DWORD PTR [ecx-0x4]',0x1008be28:'cmp edx,0x3',0x1008be2b:'jg 0x1008bf68',0x1008be31:'test esi,0x8000',0x1008be3d:'movzx eax,BYTE PTR [edx+eax*1]',0x1008be47:'movzx edx,BYTE PTR [edx+eax*1]',0x1008be58:'cmp eax,0x80',0x1008be5d:'jle 0x1008beb1',0x1008be68:'subss xmm0,xmm4',0x1008be6c:'movzx eax,BYTE PTR [eax+ebx*1]',0x1008be70:'add eax,0xffffff80',0x1008be73:'movzx eax,al',0x1008be7a:'movzx eax,BYTE PTR [ebx]',0x1008be92:'addss xmm1,xmm0',0x1008be9d:'subss xmm1,DWORD PTR ds:0x1014a310',0x1008bea8:'mulsd xmm3,xmm7',0x1008bebb:'subsd xmm3,xmm0',0x1008bed3:'mulss xmm0,xmm4',0x1008beda:'addsd xmm3,xmm0',0x1008bf30:'divsd xmm1,QWORD PTR ds:0x101468e0',0x1008bf3f:'maxss xmm1,xmm0',0x1008bf46:'minss xmm2,xmm1',0x1008bf68:'movzx eax,BYTE PTR [ebp+0x18]',0x1008bf79:'mulsd xmm0,QWORD PTR ds:0x1014c808',0x1008bf85:'minss xmm1,xmm0',0x1008bfab:'addsd xmm3,xmm0',0x1008bfaf:'and esi,0x7fff',0x1008bfb5:'dec esi',0x1008bfbd:'cmp esi,0x1f',0x1008bfc0:'ja 0x1008bfe7',0x1008bfc2:'movzx eax,BYTE PTR [esi+0x1008c014]',0x1008bfc9:'jmp DWORD PTR [eax*4+0x1008c008]',0x1008bfd3:'mulsd xmm0,QWORD PTR ds:0x1013e3f0',0x1008bfe2:'movss DWORD PTR [eax+edi*4],xmm0',0x1008bfeb:'inc ebx',0x1008bfec:'add ecx,0x18',0x1008c004:'ret 0x14',
0x1008c07d:'movzx eax,WORD PTR [ebx+edi*2]',0x1008c091:'cmp BYTE PTR [esi+0x1],bl',0x1008c098:'cmovae edx,DWORD PTR [ebp+0x8]',0x1008c0a1:'jg 0x1008c0ca',0x1008c0a8:'lea esi,[esi+eax*2]',0x1008c0ad:'add esi,0x2',0x1008c0b0:'sub eax,edi',0x1008c0bd:'cmovae edx,eax',0x1008c0c2:'jle 0x1008c0a5',0x1008c0d3:'cmp ebx,edx',0x1008c0d9:'jle 0x1008c132',0x1008c0db:'movsx eax,WORD PTR [esi+edx*2+0x4]',0x1008c0ed:'movsx eax,WORD PTR [esi+edx*2+0x2]',0x1008c0f2:'mulss xmm0,xmm4',0x1008c100:'subsd xmm1,xmm0',0x1008c10b:'mulsd xmm1,xmm0',0x1008c116:'addsd xmm2,xmm1',0x1008c11a:'mulsd xmm2,xmm0',0x1008c125:'addsd xmm2,xmm0',0x1008c129:'cvtpd2ps xmm3,xmm2',0x1008c132:'movsx eax,WORD PTR [esi+edx*2+0x2]',0x1008c141:'mulss xmm0,DWORD PTR [ecx]',0x1008c145:'addss xmm3,xmm0',0x1008c149:'jmp 0x1008c1b9',0x1008c14f:'movzx edx,WORD PTR [esi+ebx*2]',0x1008c156:'jg 0x1008c1a7',0x1008c158:'movsx eax,WORD PTR [esi+ebx*2+0x4]',0x1008c1c1:'mov eax,DWORD PTR [ecx-0x30]',0x1008c1c4:'cmp eax,0xffffffff',0x1008c1cc:'test ebx,ebx',0x1008c1ce:'je 0x1008c1de',0x1008c1d0:'movss xmm0,DWORD PTR [ebx+eax*4]',0x1008c1e8:'cmp edi,0x3',0x1008c1f7:'ret 0x18',
0x1008c216:'add ecx,0x4c',0x1008c22a:'lea edx,[esi+0x6]',0x1008c233:'movzx eax,WORD PTR [edx]',0x1008c253:'cmp BYTE PTR [edx+0x1],bl',0x1008c259:'cmovae esi,DWORD PTR [ebp+0x8]',0x1008c266:'lea edx,[edx+eax*2]',0x1008c26b:'add edx,0x2',0x1008c26e:'sub eax,edi',0x1008c27b:'cmovae esi,eax',0x1008c28d:'jle 0x1008c2c3',0x1008c28f:'movsx eax,WORD PTR [edx+esi*2+0x2]',0x1008c2a8:'movsx eax,WORD PTR [edx+esi*2+0x4]',0x1008c2b5:'jle 0x1008c2bc',0x1008c2bc:'movsx eax,WORD PTR [edx+ebx*2+0x4]',0x1008c2c3:'movsx eax,WORD PTR [edx+eax*2]',0x1008c2dd:'jle 0x1008c2e4',0x1008c2e7:'movsx eax,WORD PTR [edx+eax*2+0x4]',0x1008c308:'mulss xmm2,DWORD PTR [ecx+0x18]',0x1008c30d:'mulss xmm3,DWORD PTR [ecx+0x18]',0x1008c312:'addss xmm2,DWORD PTR [ecx]',0x1008c316:'addss xmm3,DWORD PTR [ecx]',0x1008c326:'mov eax,DWORD PTR [ecx-0x18]',0x1008c329:'cmp eax,0xffffffff',0x1008c334:'addss xmm0,DWORD PTR [ebx+eax*4]',0x1008c373:'call 0x10091750',0x1008c380:'jne 0x1008c3cd',0x1008c38a:'call 0x10090dd0',0x1008c397:'call 0x10090dd0',0x1008c3b5:'call 0x100913f0',0x1008c3d4:'call 0x10090dd0',0x1008c3e9:'ret 0x18',
0x100914c1:'comiss xmm7,xmm6',0x100914c4:'jbe 0x10091510',0x100914c9:'xorps xmm0,XMMWORD PTR ds:0x1013e430',0x100914d0:'movups XMMWORD PTR [edi],xmm0',0x1009154a:'addss xmm1,xmm0',0x10091556:'addss xmm1,xmm2',0x1009155a:'addss xmm1,xmm5',0x10091569:'subsd xmm2,xmm0',0x10091584:'comisd xmm1,xmm0',0x10091588:'jbe 0x10091673',0x10091592:'comisd xmm5,xmm0',0x10091596:'jbe 0x10091605',0x1009159b:'call 0x100f7c40',0x100915a0:'cvtsd2ss xmm0,xmm0',0x100915b2:'call 0x100f8320',0x100915b7:'cvtsd2ss xmm0,xmm0',0x100915c9:'mulss xmm0,DWORD PTR [ebp+0x10]',0x100915d6:'divsd xmm0,QWORD PTR [ebp-0x28]',0x100915db:'cvtsd2ss xmm0,xmm0',0x100915e9:'mulsd xmm0,QWORD PTR [ebp-0x18]',0x100915fb:'divsd xmm2,QWORD PTR [ebp-0x28]',0x1009160d:'cvtsd2ss xmm2,xmm2',0x10091620:'movss DWORD PTR [eax],xmm4',0x1009166a:'movss DWORD PTR [eax+0xc],xmm0',0x10091685:'xorps xmm3,xmm1',0x10091688:'movss DWORD PTR [esi],xmm3',0x10091690:'movss DWORD PTR [esi+0x4],xmm0',0x100916a7:'movss DWORD PTR [esi+0x8],xmm0',0x100916b7:'mov DWORD PTR [esi+0xc],eax',0x10091705:'movss DWORD PTR [esi],xmm3',0x1009171f:'movss DWORD PTR [esi+0x4],xmm0',0x1009173a:'movss DWORD PTR [esi+0x8],xmm0',0x10091743:'ret',
0x10090de2:'mulsd xmm0,QWORD PTR ds:0x1013c700',0x10090dea:'cvtpd2ps xmm0,xmm0',0x10090df6:'call 0x100f8320',0x10090e09:'call 0x100f8160',0x10090e1f:'mulsd xmm0,QWORD PTR ds:0x1013c700',0x10090e33:'call 0x100f8320',0x10090e46:'call 0x100f8160',0x10090e5b:'mulsd xmm0,QWORD PTR ds:0x1013c700',0x10090e6f:'call 0x100f8320',0x10090e82:'call 0x100f8160',0x10090ee0:'movss DWORD PTR [eax],xmm1',0x10090ef5:'movss DWORD PTR [eax+0x4],xmm2',0x10090efe:'movss DWORD PTR [eax+0x8],xmm1',0x10090f03:'movss DWORD PTR [eax+0xc],xmm6',0x10090f0b:'ret',
0x10091765:'ucomiss xmm0,DWORD PTR [ecx]',0x10091769:'test ah,0x44',0x1009176c:'jp 0x1009177f',0x10091772:'cmp edx,0x3',0x10091777:'mov eax,0x1',0x1009177f:'xor eax,eax',0x10091783:'ret',
0x100f7c43:'stmxcsr DWORD PTR [esp+0x4]',0x100f7c56:'jne 0x100f8149',0x100f7c6b:'jne 0x100f8149',0x100f8149:'movq QWORD PTR [esp],xmm0',0x100f814e:'call 0x1011995f',0x100f8153:'fstp QWORD PTR [esp]',0x100f8156:'movq xmm0,QWORD PTR [esp]',0x1011998d:'fsqrt',0x10119991:'fpatan',0x101199a5:'lea ecx,ds:0x101629e0',
}
for a,t in points.items():at(a,t)
rel(0x100f814e,0x1011995f)
assert raw(0x1009150a,6)==bytes.fromhex('660f1f440000')
# Branch table is data, never disassembled as executable instructions.
targets=struct.unpack('<3I',raw(0x1008c008,12));indices=raw(0x1008c014,32)
assert targets==(0x1008bfdf,0x1008bfd0,0x1008bfe7)
assert e['controller_dispatch']==dict(targets=[hex(a)for a in targets],indices=list(indices))
for ty,ix in enumerate(indices,1):assert targets[ix]==(0x1008bfdf if ty in [1,2,4]else 0x1008bfd0 if ty in [8,16,32]else 0x1008bfe7)
for table in e['vtables']:
 base=int(table['address'],16)
 for slot in table['slots']:assert struct.unpack('<I',raw(base+int(slot['offset'],16),4))[0]==int(slot['target'],16)
 for off,dst in {0x38:0x1008bdd0,0x3c:0x1008c200,0x40:0x1008c040}.items():assert struct.unpack('<I',raw(base+off,4))[0]==dst
for q in e['constants']:assert struct.unpack('<d'if q['size']==8 else'<f',raw(int(q['address'],16),q['size']))[0]==q['value']
assert [q['value']for q in e['constants']]==[360/256,128.,1/64,1e-6,1.5707963267948966,0.017453292519943295,255.,.5,1.,1.]
assert raw(0x101629e0,5)==b'acos\0' and raw(0x1013e430,16)==struct.pack('<4I',*([0x80000000]*4))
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
sh=clean((R/'external/hlsdk-portable/engine/studio.h').read_text());structs={m[2]:m[1]for m in re.finditer(r'typedef struct\s*\{(.*?)\}\s*(\w+);',sh,re.S)}
ho,_,_=layout(structs['studiohdr_t'],'bonecontrollerindex');assert ho['numbonecontrollers']==0x94 and ho['bonecontrollerindex']==0x98
bo,sz,_=layout(structs['mstudiobone_t']);assert sz==0x70 and bo['bonecontroller']==0x28 and bo['value']==0x40 and bo['scale']==0x58
co,sz,_=layout(structs['mstudiobonecontroller_t']);assert sz==24 and co==dict(bone=0,type=4,start=8,end=12,rest=16,index=20)
ao,sz,_=layout(structs['mstudioanim_t']);assert sz==12 and ao['offset']==0
assert re.search(r'byte\s+valid\s*;\s*byte\s+total\s*;',sh) and re.search(r'short\s+value\s*;',sh)
for name,n in {'STUDIO_X':1,'STUDIO_Y':2,'STUDIO_Z':4,'STUDIO_XR':8,'STUDIO_YR':16,'STUDIO_ZR':32,'STUDIO_RLOOP':0x8000}.items():assert int(re.search(r'#define\s+'+name+r'\s+(0x[0-9A-Fa-f]+|[0-9]+)',sh)[1],0)==n

# Symbolic execution of AngleQuaternion's actual scalar arithmetic, with sin/cos leaves.
# Rounding is abstracted here; native opcodes above establish operation widths/order.
def atom(n):return {(n,):1}
def add(a,b,sgn=1):
 c=dict(a)
 for k,v in b.items():c[k]=c.get(k,0)+sgn*v
 return {k:v for k,v in c.items()if v}
def mul(a,b):
 c={}
 for k,v in a.items():
  for j,w in b.items():t=tuple(sorted(k+j));c[t]=c.get(t,0)+v*w
 return {k:v for k,v in c.items()if v}
sx,cx,sy,cy,sz,cz=[atom(x)for x in ['sx','cx','sy','cy','sz','cz']]
mem={'DWORD PTR [ebp-0x8]':sx,'DWORD PTR [ebp-0xc]':cy,'DWORD PTR [ebp-0x14]':sy,'DWORD PTR [ebp-0x4]':sz,'DWORD PTR [ebp+0x8]':cz}
regs={'xmm0':cx};stores={};symbolic_ops=0
for a,t in sorted(ins.items()):
 if not 0x10090e87<=a<0x10090f08:continue
 op,_,tail=t.partition(' ')
 if op not in ['movss','movaps','xorps','cvtsd2ss','mulss','addss','subss']:continue
 dst,src=tail.split(',',1);symbolic_ops+=1
 if op=='xorps':assert dst==src;regs[dst]={};continue
 v=regs[src]if src.startswith('xmm')else mem[src]
 if dst.startswith('DWORD PTR [eax'):
  assert op=='movss';stores[dst]=dict(v);continue
 if op in ['movss','movaps','cvtsd2ss']:regs[dst]=dict(v)
 elif op=='mulss':regs[dst]=mul(regs[dst],v)
 else:regs[dst]=add(regs[dst],v,-1 if op=='subss'else 1)
expected=[add(mul(mul(sx,cy),cz),mul(mul(cx,sy),sz),-1),add(mul(mul(cx,sy),cz),mul(mul(sx,cy),sz)),add(mul(mul(cx,cy),sz),mul(mul(sx,sy),cz),-1),add(mul(mul(sx,sy),sz),mul(mul(cx,cy),cz))]
assert list(stores)==['DWORD PTR [eax]','DWORD PTR [eax+0x4]','DWORD PTR [eax+0x8]','DWORD PTR [eax+0xc]'] and list(stores.values())==expected
# Contract models exercised on hand-authored bounded fixtures, not target execution.
import math
f32=lambda v:struct.unpack('<f',struct.pack('<f',v))[0]
def minss(a,b):return b if math.isnan(a)or math.isnan(b)or a==b else min(a,b)
def maxss(a,b):return b if math.isnan(a)or math.isnan(b)or a==b else max(a,b)
def block(total,values):return bytes([len(values),total])+struct.pack('<'+'h'*len(values),*values)
def locate(data,frame):
 ptr=0;k=frame;visited=[]
 for _ in range(32): # Fixture harness guard, not a native limit.
  valid,total=data[ptr:ptr+2];visited.append(ptr)
  if total<valid:k=0
  if total>k:return ptr,k,valid,total,visited
  k-=total;ptr+=2*(valid+1)
 raise AssertionError('fixture traversal limit')
def pair(data,frame,rotation):
 ptr,k,v,t,visited=locate(data,frame)
 sample=lambda j:struct.unpack_from('<h',data,ptr+2*j)[0]
 if k<v:
  a=sample(k+1)
  if k+1<v:return a,sample(k+2),True,visited
  if rotation and k+1>=t:return a,sample(v+2),True,visited
  return a,a,False,visited
 a=sample(v)
 if k+1<t:return a,a,False,visited
 return a,sample(v+2),True,visited
stream=block(2,[10,20])+block(4,[30,40])+block(3,[50])+block(2,[-60,70])
# Explicit pairs establish the position/rotation difference at valid==total.
fixtures=[(0,(10,20,True),(10,20,True)),(1,(20,30,True),(20,20,False)),(2,(30,40,True),(30,40,True)),(3,(40,40,False),(40,40,False)),(4,(40,40,False),(40,40,False)),(5,(40,50,True),(40,50,True)),(6,(50,50,False),(50,50,False)),(7,(50,50,False),(50,50,False)),(8,(50,-60,True),(50,-60,True))]
for frame,rotation,position in fixtures:
 assert pair(stream,frame,True)[:3]==rotation,(frame,pair(stream,frame,True))
 assert pair(stream,frame,False)[:3]==position
assert pair(stream,2,True)[3]==[0,6]
assert pair(block(2,[101,102,103])+block(2,[200,300]),99,True)[:3]==(101,102,True) # malformed total<valid resets frame to0
assert pair(block(0,[])+block(2,[11,22]),0,True)[:3]==(11,22,True) # total0 has no reject, advances
# Negative frame is not clamped here: S[0] is read as signed header value.
assert pair(block(2,[11,22]),-1,True)[:3]==(514,11,True)
def pos(data,frame,s,base,scale):
 a,b,blend,_=pair(data,frame,False)
 return f32((float(f32(b*s))+(1.-s)*a)*scale+base)if blend else f32(base+f32(a*scale))
assert pos(stream,1,.5,1.,2.)==41 and pos(stream,0,.5,1.,2.)==31 and pos(stream,5,.5,1.,2.)==91
# Position/rotation rounding routes really differ for some representable finite inputs.
scale=f32(.000123456);base=f32(1.234567)
rounding_difference=False
for a in [12345,32767,-32768]:
 for b in [-23456,23456]:
  for s in map(f32,[.01,.1234567,.9]):
   x=f32((float(f32(b*s))+(1.-s)*a)*scale+base)
   y=f32(f32(f32(f32(b*s)+f32(a*f32(1-s)))*scale)+base)
   rounding_difference|=x!=y
assert rounding_difference

def controller(j,index,ty,start,end,d,cur,prev,mouth):
 if index<=3:
  u,v=cur[index],prev[index]
  if ty&0x8000:
   if abs(u-v)>128:
    A=(cur[j]+128)&255;B=(prev[j]+128)&255
    z=f32(f32(f32(B*f32(1.-d))+f32(A*d))-128.)
    value=f32(z*(360/256)+start)
   else:value=f32(((1.-d)*v+float(f32(u*d)))*(360/256)+start)
  else:
   z=minss(1.,maxss(0.,f32(((1.-d)*v+float(f32(u*d)))/255)))
   value=f32((1.-z)*start+float(f32(end*z)))
 else:
  z=minss(1.,f32((mouth&255)/64));value=f32((1.-z)*start+float(f32(end*z)))
 kind=ty&0x7fff
 return f32(value*0.017453292519943295)if kind in [8,16,32]else value if kind in [1,2,4]else None
cur=[64,250,0,0];prev=[32,10,0,0]
assert controller(0,1,0x8001,0,0,.5,cur,prev,0)==67.5
assert controller(1,1,0x8001,0,0,.5,cur,prev,0)==2.8125
assert controller(0,0,0x8008,0,0,.5,cur,prev,0)==f32(67.5*0.017453292519943295)
assert controller(0,0,3,0,1,.5,cur,prev,0)is None
assert controller(0,4,1,2,6,-5,cur,prev,32)==4
assert controller(0,4,1,2,6,0,cur,prev,255)==6
assert controller(0,0,1,2,6,-1,[255]*4,[0]*4,0)==2
assert controller(0,0,1,2,6,2,[255]*4,[0]*4,0)==6

def sum4(v):
 out=f32(v[0]+0.)
 for x in v[1:]:out=f32(out+x)
 return out
def mutable_slerp(p,q,t):
 minus=sum4([f32(f32(a-b)**2)for a,b in zip(p,q)])
 plus=sum4([f32(f32(a+b)**2)for a,b in zip(p,q)])
 if minus>plus:q[:]=[-x for x in q]
 products=[f32(p[i]*q[i])for i in [1,0,2,3]];c=products[0]
 for x in products[1:]:c=f32(c+x)
 if not 1.+c>1e-6:
  out=[-q[1],q[0],-q[3],q[2]];A=f32(math.sin((1.-t)*math.pi/2));B=f32(math.sin(t*math.pi/2))
  for i in range(3):out[i]=f32(f32(p[i]*A)+f32(out[i]*B))
  return out
 A=f32(1.-t);B=t
 if 1.-c>1e-6:
  theta=f32(math.acos(c));den=f32(math.sin(theta));B=f32(math.sin(f32(theta*t))/den);A=f32(math.sin((1.-t)*theta)/den)
 return [f32(f32(q[i]*B)+f32(p[i]*A))for i in range(4)]
p=[0.,0.,0.,1.];q=[0.,0.,0.,-1.]
assert mutable_slerp(p,q,0)==p and q==[0.,0.,0.,1.] # q mutates even at t0
q=[0.,0.,1.,0.];out=mutable_slerp(p,q,.5);assert abs(out[2]-2**-.5)<1e-6 and abs(out[3]-2**-.5)<1e-6
q=[0.,0.,0.,2.];assert mutable_slerp(p,q,2)==[0.,0.,0.,3.] # no normalization or t clamp
q=[0.,0.,.75,1.];out=mutable_slerp([float('nan'),0.,0.,1.],q,.25);assert out[3]==.75 and math.isnan(out[0]) # fallback leaves w=q.z
# Native comparison flags: TEST AH,44 has parity set for not-equal or unordered.
for zf,pf,expected in [(1,0,False),(0,0,True),(1,1,True)]:assert (((zf*0x40+pf*4).bit_count()%2)==0)==expected
assert [0.,float('inf'),1.]==[-0.,float('inf'),1.]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert {r['address'][2:]for r in notes['functions']}==set(primary)
report=dict(result='PASS',target_executed=False,primary_bodies=6,source_c=6,assembly_ranges=9,verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=len(e['constants']),controller_dispatch_types=32,symbolic_quaternion_ops=symbolic_ops,rle_frame_fixtures=len(fixtures),checks=['pinned original PE and portable C/Evidence','exact REA body ranges including quaternion NOP gap','native ABI/branch/table/offset evidence','SDK32 controller/bone/anim layouts','symbolic AngleQuaternion formula and stores','bounded RLE/controller/slerp fixtures (static models, no target execution)'],unresolved=['7 studio vtable bodies','full libm implementations and FP control/error behavior','original runtime/asset equivalence'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(report,ensure_ascii=False))
