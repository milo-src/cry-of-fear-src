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
primary='1008e160 1008e530 1008e6e0 1008c3f0 1008ffb0 1008e5a0'.split()
ends=[0x1008e265,0x1008e595,0x1008e77d,0x1008c64e,0x10090122,0x1008e6df]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==7 and len(e['ranges'])==6
meta=json.loads((R/'decompiled/client/captures/studio-animation-native/capture.json').read_text(encoding='utf8'));assert len(meta['functions'])==6 and meta['binary_sha256']==e['sha256']
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
request=json.loads((P/'rea-request.json').read_text());assert len(request['queries'])==12 and request['target_executed']is False
all_records=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'))['records'];assert len(all_records)==12
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/studio-animation-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x100913f0,0x10094880,0x100b42c0}
points={
0x1008e16b:'cmp DWORD PTR [eax+0x18],0x0',0x1008e188:'comisd xmm0,xmm3',0x1008e18c:'ja 0x1008e1af',0x1008e19d:'mulsd xmm3,xmm0',0x1008e1a9:'mulsd xmm3,xmm0',0x1008e1b5:'lea edx,[ecx-0x1]',0x1008e1b8:'cmp ecx,0x1',0x1008e1cc:'mulss xmm0,DWORD PTR [eax+0x2e0]',0x1008e1d7:'mulsd xmm1,QWORD PTR ds:0x101517b0',0x1008e1df:'test BYTE PTR [esi+0x24],0x1',0x1008e203:'cvttsd2si eax,xmm0',0x1008e207:'imul eax,edx',0x1008e212:'subsd xmm1,xmm0',0x1008e21b:'comisd xmm2,xmm1',0x1008e21f:'jbe 0x1008e256',0x1008e221:'addsd xmm3,xmm1',0x1008e241:'subsd xmm0,QWORD PTR ds:0x101517c0',0x1008e249:'minsd xmm0,xmm1',0x1008e24d:'maxsd xmm2,xmm0',0x1008e259:'fstp DWORD PTR [ebp+0x8]',0x1008e262:'ret 0x4',
0x1008e538:'mov DWORD PTR [ebp-0x4],0x3f800000',0x1008e55a:'addsd xmm0,QWORD PTR ds:0x10149840',0x1008e562:'comisd xmm1,xmm0',0x1008e566:'jb 0x1008e58e',0x1008e579:'divsd xmm0,QWORD PTR ds:0x1013ee48',0x1008e581:'cvtpd2ps xmm0,xmm0',0x1008e585:'minss xmm1,xmm0',0x1008e594:'ret',
0x1008e6f7:'imul eax,edx,0x68',0x1008e700:'jne 0x1008e710',0x1008e702:'mov eax,DWORD PTR [esi+0x64]',0x1008e705:'add eax,DWORD PTR [ebx+0x7c]',0x1008e714:'mov edi,DWORD PTR [edi+0x7c]',0x1008e71b:'push 0x4',0x1008e71d:'push 0x10',0x1008e72d:'mov DWORD PTR [eax+0x7c],edi',0x1008e736:'lea ecx,[edi+edx*4]',0x1008e743:'test eax,eax',0x1008e745:'jne 0x1008e76a',0x1008e747:'add esi,0x20',0x1008e74b:'push 0x10151678',0x1008e770:'mov eax,DWORD PTR [edi+eax*4]',0x1008e773:'add eax,DWORD PTR [ebx+0x7c]',0x1008e77a:'ret 0x8',
0x1008c41b:'dec eax',0x1008c42d:'comiss xmm2,xmm0',0x1008c430:'jbe 0x1008c437',0x1008c432:'xorps xmm2,xmm2',0x1008c442:'comisd xmm0,xmm1',0x1008c446:'jbe 0x1008c455',0x1008c448:'movss xmm2,DWORD PTR ds:0x101517cc',0x1008c455:'cvttss2si eax,xmm2',0x1008c45e:'mov eax,DWORD PTR [eax+0x28]',0x1008c461:'call eax',0x1008c484:'subss xmm1,xmm0',0x1008c488:'cmp DWORD PTR [ecx+0x304],0x33',0x1008c4a5:'movzx eax,BYTE PTR [ecx+0xb08]',0x1008c4af:'lea eax,[ecx+0xb3c]',0x1008c4b6:'lea eax,[ecx+0x318]',0x1008c4bd:'lea eax,[ebp-0x24]',0x1008c4c9:'call DWORD PTR [edx+0x38]',0x1008c50b:'call DWORD PTR [eax+0x3c]',0x1008c529:'call DWORD PTR [eax+0x40]',0x1008c52f:'add esi,0x70',0x1008c536:'add DWORD PTR [ebp-0x30],0x10',0x1008c53a:'add edi,0xc',0x1008c53d:'add DWORD PTR [ebp-0x34],0xc',0x1008c555:'test cl,0x1',0x1008c56a:'test cl,0x2',0x1008c580:'test cl,0x4',0x1008c5a9:'subsd xmm1,xmm0',0x1008c5b6:'divsd xmm1,xmm0',0x1008c5c2:'mulsd xmm1,QWORD PTR ds:0x1013f508',0x1008c5cd:'mulsd xmm1,xmm0',0x1008c5d1:'cvtpd2ps xmm1,xmm1',0x1008c5d5:'test cl,0x40',0x1008c5f6:'test cl,cl',0x1008c5f8:'jns 0x1008c618',0x1008c618:'test ecx,0x100',0x1008c64b:'ret 0x14',
0x1008ffc8:'comiss xmm2,xmm0',0x1008ffe5:'ja 0x1008fff8',0x1008ffef:'minss xmm2,xmm0',0x10090014:'subsd xmm1,xmm0',0x10090018:'cvtpd2ps xmm0,xmm1',0x10090021:'jle 0x10090111',0x10090045:'lea eax,[ebp-0x14]',0x10090054:'call 0x100913f0',0x1009007f:'add edi,0x10',0x100900a2:'mulss xmm0,DWORD PTR [esi-0x4]',0x100900aa:'mulss xmm1,xmm2',0x100900b8:'addss xmm1,xmm0',0x100900c6:'movss DWORD PTR [esi-0x4],xmm1',0x100900da:'addss xmm1,xmm0',0x100900e7:'movss DWORD PTR [esi],xmm1',0x100900f0:'add ebx,0xc',0x100900f7:'addss xmm1,xmm0',0x100900fb:'movss DWORD PTR [esi+0x4],xmm1',0x10090100:'add esi,0xc',0x10090109:'jl 0x10090045',0x1009011f:'ret 0x14',
0x1008e5ac:'cmp eax,0xf',0x1008e5af:'jl 0x1008e6db',0x1008e5b5:'cmp eax,0x10',0x1008e5b8:'jle 0x1008e628',0x1008e5ba:'cmp eax,0x12',0x1008e5da:'mulsd xmm1,QWORD PTR ds:0x10149860',0x1008e5e2:'addsd xmm1,QWORD PTR ds:0x1013eec0',0x1008e5f6:'minss xmm1,xmm0',0x1008e603:'movss DWORD PTR [eax+0x4],xmm0',0x1008e611:'movss DWORD PTR [eax+0x14],xmm0',0x1008e61f:'movss DWORD PTR [eax+0x24],xmm0',0x1008e628:'push 0x31',0x1008e637:'jne 0x1008e686',0x1008e649:'cmp eax,0x1',0x1008e651:'cmove eax,ecx',0x1008e659:'push esi',0x1008e65d:'mov DWORD PTR [esp+0x4],0x3fbdf3b6',0x1008e665:'mov DWORD PTR [esp],0x3f800000',0x1008e672:'add esp,0x4',0x1008e675:'fstp DWORD PTR [esp]',0x1008e678:'push esi',0x1008e679:'call 0x10094880',0x1008e67e:'add esp,0xc',0x1008e683:'ret 0x8',0x1008e686:'push 0x31',0x1008e695:'jne 0x1008e6db',0x1008e697:'push 0x1',0x1008e69a:'call DWORD PTR ds:0x101b2718',0x1008e6a0:'mov DWORD PTR [esp+0x4],0x41200000',0x1008e6a8:'mov DWORD PTR [esp],0xc1200000',0x1008e6b5:'push 0x2',0x1008e6b9:'fstp DWORD PTR [ebp+0x8]',0x1008e6bc:'call DWORD PTR ds:0x101b2718',0x1008e6c8:'add eax,eax',0x1008e6d5:'movss DWORD PTR [ecx+eax*8+0xc],xmm0',0x1008e6dc:'ret 0x8',
}
for a,t in points.items():at(a,t)
callbacks={0x1008e71f:0x105457b0,0x1008e73a:0x105457b4,0x1008e750:0x101b26ac,0x1008e761:0x105457b8,0x1008e62c:0x101b2718,0x1008e63d:0x101b2718,0x1008e66c:0x101b2714,0x1008e68a:0x101b2718,0x1008e69a:0x101b2718,0x1008e6af:0x101b2714,0x1008e6bc:0x101b2718}
for a,slot in callbacks.items():
 assert raw(a,2)==b'\xff\x15' and struct.unpack('<I',raw(a+2,4))[0]==slot
 at(a,'call DWORD PTR ds:'+hex(slot))
for table in e['vtables']:
 base=int(table['address'],16)
 for slot in table['slots']:assert struct.unpack('<I',raw(base+int(slot['offset'],16),4))[0]==int(slot['target'],16)
 for off,dst in {0x2c:0x1008e160,0x28:0x1008e530,0x10:0x1008e6e0,0x44:0x1008c3f0,0x34:0x1008ffb0,0x30:0x1008e5a0,0x38:0x1008bdd0,0x3c:0x1008c200,0x40:0x1008c040}.items():assert struct.unpack('<I',raw(base+off,4))[0]==dst
for q in e['constants']:assert struct.unpack('<d'if q['size']==8 else'<f',raw(int(q['address'],16),q['size']))[0]==q['value']
assert [q['value']for q in e['constants']]==[1/256,1.001,.01,2.,.1,-.01,struct.unpack('<f',struct.pack('<f',-.01))[0],0.,10.,1.,1.]
assert raw(0x1013f508,8)==bytes(8) and raw(0x10151678,12)==b'loading %s\n\0'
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
for k,v in {'frame':0x2e0,'animtime':0x30c,'framerate':0x310,'renderfx':0x304,'controller':0x318}.items():assert ce['curstate']+es[k]==v
assert ce['latched']+layouts['latchedvars_t']['prevanimtime']==0xb10 and ce['latched']+layouts['latchedvars_t']['prevcontroller']==0xb3c
assert ce['mouth']+layouts['mouth_t']['mouthopen']==0xb08
sh=clean((R/'external/hlsdk-portable/engine/studio.h').read_text());structs={m[2]:m[1]for m in re.finditer(r'typedef struct\s*\{(.*?)\}\s*(\w+);',sh,re.S)}
ho,_,_=layout(structs['studiohdr_t'],'seqgroupindex');assert{n:ho[n]for n in ['numbones','boneindex','seqgroupindex']}==dict(numbones=0x8c,boneindex=0x90,seqgroupindex=0xb0)
bo,sz,_=layout(structs['mstudiobone_t']);assert sz==0x70
so,sz,_=layout(structs['mstudioseqdesc_t']);assert sz==0xb0
for k,v in {'fps':0x20,'flags':0x24,'numframes':0x38,'motiontype':0x44,'motionbone':0x48,'linearmovement':0x4c,'animindex':0x7c,'seqgroup':0x9c}.items():assert so[k]==v
sg,sz,_=layout(structs['mstudioseqgroup_t']);assert sz==0x68 and sg['name']==0x20 and sg['unused2']==0x64
# model_t prefix contains multi-declarators, expanded without relying on pointer host width.
model=clean((R/'external/hlsdk-portable/common/com_model.h').read_text());body=re.search(r'typedef struct model_s\s*\{(.*?)\}\s*model_t;',model,re.S)[1]
body=body.replace('mins, maxs','mins; vec3_t maxs').replace('firstmodelsurface, nummodelsurfaces','firstmodelsurface; int nummodelsurfaces')
types.update(modtype_t=(4,4),synctype_t=(4,4));macros['MAX_MODEL_NAME']=64
mo,_,_=layout(body,'submodels');assert mo['submodels']==0x7c
for name,n in {'STUDIO_X':1,'STUDIO_Y':2,'STUDIO_Z':4,'STUDIO_LX':0x40,'STUDIO_LY':0x80,'STUDIO_LZ':0x100,'STUDIO_LOOPING':1}.items():assert int(re.search(r'#define\s+'+name+r'\s+(0x[0-9A-Fa-f]+|[0-9]+)',sh)[1],0)==n
const=clean((R/'external/hlsdk-portable/common/const.h').read_text());enum=re.search(r'enum\s*\{\s*kRenderFxNone(.*?)\}',const,re.S)[1];fx=['kRenderFxNone']+re.findall(r'kRenderFx\w+',enum)
assert {n:fx.index(n)for n in ['kRenderFxDistort','kRenderFxHologram','kRenderFxExplode']}=={'kRenderFxDistort':15,'kRenderFxHologram':16,'kRenderFxExplode':18}
def api_names(path,start,end):
 txt=(R/path).read_text();return re.findall(r'\(\s*\*\s*(\w+)\s*\)',txt.split(start)[1].split(end)[0])
api=api_names('external/hlsdk-portable/common/r_studioint.h','typedef struct engine_studio_api_s','} engine_studio_api_t')
assert api[:3]==['Mem_Calloc','Cache_Check','LoadCacheFile']
eng=api_names('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t')
assert all(eng[(a-0x101b2604)//4]==n for a,n in [(0x101b26ac,'Con_DPrintf'),(0x101b2714,'pfnRandomFloat'),(0x101b2718,'pfnRandomLong')])
# Scalar boundary fixtures, independently written from native control-flow and typed operations.
# These check the documented formulas, not the execution of the target or universal FP equivalence.
import math
f32=lambda v:struct.unpack('<f',struct.pack('<f',v))[0]
def minss(a,b):return b if math.isnan(a)or math.isnan(b)or a==b else min(a,b)
def maxss(a,b):return b if math.isnan(a)or math.isnan(b)or a==b else max(a,b)
def cvtt(x):return math.trunc(x)if math.isfinite(x)and -2147483648<=math.trunc(x)<=2147483647 else -2147483648
i32=lambda x:(x+2147483648)%4294967296-2147483648
def frame(n,loop,eframe,interpolate,T,anim,rate,fps):
 dt=0. if not interpolate or anim>T else (T-anim)*rate*fps
 period=i32(n-1);v=(float(f32(f32(period)*f32(eframe)))/256 if n>1 else 0)+dt
 if loop:
  if n>1:v-=i32(cvtt(v/period)*period)
  if v<0:v+=period
 else:v=maxss(0.,minss(n-1.001,v))
 return f32(v)
assert frame(11,True,128,False,0,0,1,1)==5
assert frame(11,True,0,True,1,0,1,25)==5
assert frame(11,True,0,True,1,0,-1,1)==9
assert frame(1,False,0,False,0,0,1,1)==0
assert frame(11,False,256,False,0,0,1,1)==f32(9.999)
assert frame(11,True,0,True,0,1,1,1)==0
assert math.isnan(frame(11,False,0,True,float('nan'),0,1,1))
def interpolant(I,T,anim,prev):return minss(2.,f32((T-anim)/.1))if I and anim>=prev+.01 else 1.
assert interpolant(0,100,1,0)==1 and interpolant(1,100,1,0)==2
assert interpolant(1,.95,1,0)==f32(-.5) and interpolant(1,100,0,0)==1
assert interpolant(1,100,float('nan'),0)==1 and math.isnan(interpolant(1,float('nan'),1,0))
def poseframe(x,n):
 if x>f32(i32(n-1)):x=0.
 elif -.01>x:x=f32(-.01)
 k=cvtt(x);return k,f32(x-f32(k))
assert poseframe(10.5,11)==(0,0.) and poseframe(-1,11)==(0,f32(-.01))
assert poseframe(1.25,11)==(1,.25) and math.isnan(poseframe(float('nan'),11)[1])
weight=lambda x:0. if 0>x else minss(1.,x)
assert [weight(x)for x in [-2,0,.25,1,2]]==[0,0,.25,1,1] and math.isnan(weight(float('nan')))
assert math.copysign(1,weight(-0.))==-1
assert f32(f32(8*.25)+f32(4*f32(1.-.25)))==5
assert math.isnan(f32(float('nan')*0))
stretch=lambda T,anim:minss(2.,f32((T-anim)*10+1))
assert stretch(0,0)==1 and stretch(.5,0)==2 and stretch(0,.5)==-4 and math.isnan(stretch(float('nan'),0))
assert struct.unpack('<f',struct.pack('<I',0x3fbdf3b6))[0]==1.4839999675750732
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert {r['address'][2:]for r in notes['functions']}==set(primary)
report=dict(result='PASS',target_executed=False,primary_bodies=6,source_c=7,assembly_ranges=6,byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),engine_callback_sites=len(callbacks),constants=len(e['constants']),checks=['exact PE bytes and pinned support','REA full body boundaries and normalized C','typed SDK32 fields and callback slots','native comparisons, wrap arithmetic, motion flags, RNG argument/stack sequence','boundary formula fixtures (static, not runtime equivalence)'],unresolved=['1008bdd0 controller internals','1008c200 rotation RLE','1008c040 position RLE','100913f0 quaternion blending','10 remaining studio vtable bodies'])
(P/'verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(report,ensure_ascii=False))
