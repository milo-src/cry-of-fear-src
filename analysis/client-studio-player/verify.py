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
primary='1008dad0 1008bd20 1008e780 1008efe0 1008ea00 1008e270 1008eae0 10091790'.split()
ends=[0x1008e15c,0x1008bdc1,0x1008e9ff,0x1008f0b0,0x1008ead5,0x1008e52f,0x1008edcc,0x10091829]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==8 and len(e['ranges'])==13
meta=json.loads((R/'decompiled/client/captures/studio-player-native/capture.json').read_text());assert len(meta['functions'])==8 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',14),('rea-math',2)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/studio-player-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x10072710,0x10068c80,0x100678d0,0x1008b3f0,0x10090130,0x100b42c0,0x10091790,0x10065260,0x100f00d4,0x1010b99c,0x10091190,0x100911c0,0x10090f10,0x10094510,0x100f7c30}
# Author-selected semantic anchors, checked against independently mapped original bytes above.
points={
0x1008daf0:'test al,al',0x1008daf2:'jne 0x1008e147',0x1008daf8:'cmp DWORD PTR ds:0x10542bc0,0x0',
0x1008db64:'mov DWORD PTR [eax+0xb54],0x0',0x1008db79:'mov DWORD PTR [eax+0x2cc],0x0',0x1008db86:'mov DWORD PTR [eax+0x178],0x0',0x1008db93:'mov DWORD PTR [eax+0xb28],0x0',
0x1008dba6:'js 0x1008e147',0x1008dbb6:'jge 0x1008e147',0x1008dbcb:'je 0x1008e147',0x1008dc1e:'cmp DWORD PTR [edi+0xb8],0x0',0x1008dc72:'call DWORD PTR [eax+0x60]',0x1008dca5:'mov DWORD PTR [ecx+0x17c],eax',0x1008dcab:'mov DWORD PTR [ebx+0x38],0x0',
0x1008dc99:'maxss xmm1,xmm0',0x1008dcb2:'minss xmm2,xmm1',0x1008dcc1:'divss xmm2,DWORD PTR ds:0x1013ef48',0x1008dcc9:'minss xmm3,xmm2',0x1008dcd0:'jbe 0x1008dcd5',0x1008dce3:'mulss xmm3,xmm1',0x1008dce9:'subss xmm0,xmm3',0x1008dced:'minss xmm1,xmm0',0x1008dcf4:'maxss xmm0,xmm1',0x1008dcf8:'cvttss2si ecx,xmm0',0x1008dcfc:'mov BYTE PTR [eax+0x31b],cl',0x1008dd0b:'mov BYTE PTR [ecx+0xb3f],al',0x1008dd15:'call DWORD PTR [eax+0x14]',
0x1008dd80:'mov BYTE PTR [eax+0x318],0x7f',0x1008dd96:'mov BYTE PTR [eax+0x319],0x7f',0x1008ddab:'mov BYTE PTR [eax+0x31a],0x7f',0x1008de36:'mov DWORD PTR [eax+0x17c],0x0',0x1008de44:'call DWORD PTR [eax+0x14]',
0x1008de4a:'and esi,0x1',0x1008de57:'je 0x1008e147',0x1008de63:'inc DWORD PTR [eax]',0x1008de6b:'inc DWORD PTR [eax]',0x1008de70:'cmp DWORD PTR [eax+0xcc],0x0',0x1008de77:'je 0x1008e12f',0x1008de90:'call DWORD PTR [eax+0x18]',0x1008de97:'call DWORD PTR [eax+0x20]',0x1008de9a:'test BYTE PTR [ebp+0x8],0x2',0x1008dea4:'mov DWORD PTR [ecx+0x178],eax',0x1008deb7:'call DWORD PTR [eax+0x1c]',
0x1008ded6:'movups xmm0,XMMWORD PTR [ecx+0xb60]',0x1008dedd:'movups XMMWORD PTR [eax+0xb60],xmm0',0x1008dee4:'movups xmm0,XMMWORD PTR [ecx+0xb70]',0x1008deeb:'movups XMMWORD PTR [eax+0xb70],xmm0',0x1008def2:'movups xmm0,XMMWORD PTR [ecx+0xb80]',0x1008def9:'movups XMMWORD PTR [eax+0xb80],xmm0',
0x1008dfa3:'cmp ecx,0x168',0x1008dfc6:'cmp eax,0x168',0x1008dfe8:'call DWORD PTR [eax+0x48]',0x1008dff2:'cmp DWORD PTR [edi+0xb4],0x0',0x1008e002:'lea ecx,[ebp-0xbbc]',0x1008e008:'call 0x1008b3f0',0x1008e023:'mov DWORD PTR [ebx+0x44],eax',0x1008e065:'call DWORD PTR [eax+0x24]',0x1008e0ae:'call DWORD PTR [eax+0x48]',0x1008e0b5:'call DWORD PTR [eax+0x1c]',0x1008e0b8:'cmp DWORD PTR ds:0x101ba474,0x0',0x1008e0c4:'mov eax,ds:0x101ba47c',0x1008e0ce:'mov DWORD PTR [esp],0x3f800000',0x1008e0dc:'mov DWORD PTR ds:0x101ba474,0x0',0x1008e0e6:'call 0x10090130',0x1008e0f4:'mov ecx,0x2ee',0x1008e0f9:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x1008e106:'movss DWORD PTR [eax+0xb54],xmm0',0x1008e111:'movss DWORD PTR [eax+0x2cc],xmm0',0x1008e11c:'movss DWORD PTR [eax+0x178],xmm0',0x1008e127:'movss DWORD PTR [eax+0xb28],xmm0',0x1008e131:'mov eax,0x1',0x1008e144:'ret 0x8',0x1008e14a:'xor eax,eax',0x1008e159:'ret 0x8',
0x1008bd32:'cmp ecx,0x4',0x1008bd35:'jg 0x1008bda3',0x1008bd44:'jle 0x1008bd8c',0x1008bd64:'add eax,DWORD PTR [esi+0x40ac]',0x1008bd6c:'call 0x10091790',0x1008bd7e:'add edi,0x58',0x1008bd95:'cmp eax,0x1',0x1008bd9a:'call 0x10065260',0x1008bda6:'push DWORD PTR [eax+0xb94]',0x1008bdba:'push 0xffffffff',0x1008bdbc:'call 0x100f00d4',
0x1008e7aa:'jl 0x1008e7bc',0x1008e7d0:'mov eax,DWORD PTR [eax+0x2c]',0x1008e7e1:'call DWORD PTR [eax+0x10]',0x1008e803:'call DWORD PTR [edx+0x44]',0x1008e840:'mov eax,DWORD PTR [edi+0x5c]',0x1008e85a:'call 0x1010b99c',0x1008e86a:'add esi,0x20',0x1008e884:'lea eax,[edi+0x1060]',0x1008e89c:'lea eax,[edi+0x2860]',0x1008e8bb:'jl 0x1008e9c0',0x1008e8c8:'call 0x100911c0',0x1008e8f5:'cmp edx,0xffffffff',0x1008e918:'push DWORD PTR [edi+0x40a0]',0x1008e93f:'push DWORD PTR [edi+0x40a4]',0x1008e957:'push DWORD PTR [edi+0x40a0]',0x1008e975:'call DWORD PTR [edx+0x30]',0x1008e9d1:'add ecx,0x70',0x1008e9fc:'ret 0x4',
0x1008efe5:'call DWORD PTR ds:0x10545844',0x1008f003:'call DWORD PTR ds:0x10545820',0x1008f018:'call DWORD PTR ds:0x10545818',0x1008f038:'call DWORD PTR ds:0x10545800',0x1008f041:'call DWORD PTR ds:0x10545814',0x1008f072:'push 0x5',0x1008f074:'mov eax,DWORD PTR [eax+0x4]',0x1008f079:'call DWORD PTR ds:0x10545818',0x1008f084:'push 0x0',0x1008f0a4:'call DWORD PTR ds:0x1054581c',0x1008f0aa:'jmp DWORD PTR ds:0x10545848',
0x1008ea15:'cvttss2si eax,xmm0',0x1008ea22:'cvtdq2ps xmm2,xmm2',0x1008ea2d:'comiss xmm4,xmm2',0x1008ea39:'divsd xmm0,QWORD PTR ds:0x101468c0',0x1008ea62:'comiss xmm2,xmm3',0x1008ea6e:'divsd xmm0,QWORD PTR ds:0x101468c0',0x1008ea97:'subss xmm3,xmm4',0x1008ea9e:'comisd xmm0,xmm1',0x1008eaa4:'mov eax,0x7f',0x1008eab9:'mulss xmm2,DWORD PTR ds:0x1013f548',0x1008eac1:'divss xmm2,xmm3',0x1008eac5:'cvttss2si eax,xmm2',0x1008ead2:'ret 0xc',
0x1008e28d:'ja 0x1008e49c',0x1008e29b:'minss xmm0,xmm2',0x1008e2ab:'jnp 0x1008e49c',0x1008e2bd:'je 0x1008e49c',0x1008e2c3:'cmp DWORD PTR [esi+0x1c],0x0',0x1008e315:'mov DWORD PTR [ecx+0x188],eax',0x1008e327:'mov DWORD PTR [ecx+0x18c],eax',0x1008e339:'mov DWORD PTR [ecx+0x190],eax',0x1008e363:'jae 0x1008e376',0x1008e371:'comiss xmm0,xmm2',0x1008e374:'jbe 0x1008e3c5',0x1008e3b7:'fmul DWORD PTR [ebp-0x4]',0x1008e3d9:'jp 0x1008e4aa',0x1008e3e6:'jp 0x1008e4aa',0x1008e415:'cvttss2si eax,xmm0',0x1008e419:'imul eax,eax,0x168',0x1008e455:'mulss xmm1,DWORD PTR ds:0x1013ef00',0x1008e49c:'mov DWORD PTR [esi+0x40],0x0',0x1008e4b2:'fld QWORD PTR [ebp-0x8]',0x1008e4bd:'fld QWORD PTR [ebp-0x8]',0x1008e4c0:'call 0x100f7c30',0x1008e4cd:'mulsd xmm0,QWORD PTR ds:0x1013e400',0x1008e4d8:'divsd xmm0,QWORD PTR ds:0x1013e3f8',
0x1008eb30:'call DWORD PTR [edx+0x58]',0x1008eb3c:'mov DWORD PTR [ecx+0xb28],eax',0x1008eb49:'mov BYTE PTR [ecx+0x31c],al',0x1008eb59:'mov BYTE PTR [ecx+0xb40],al',0x1008eb69:'mov BYTE PTR [ecx+0xb18],al',0x1008eb83:'ja 0x1008eb91',0x1008eb8d:'minss xmm0,xmm1',0x1008eb9e:'call DWORD PTR [eax+0x5c]',0x1008ec01:'comiss xmm1,DWORD PTR ds:0x1013ef64',0x1008ec1c:'comiss xmm0,xmm1',0x1008ec36:'xorps xmm0,XMMWORD PTR ds:0x1013e430',0x1008ec4b:'mulsd xmm0,QWORD PTR ds:0x1013ee68',0x1008ec53:'addsd xmm0,QWORD PTR ds:0x10149868',0x1008ec5b:'divsd xmm0,QWORD PTR ds:0x101517b8',0x1008ec63:'cvttsd2si ecx,xmm0',0x1008ecfd:'mov DWORD PTR [edi+0xb8],0x0',0x1008ed27:'jbe 0x1008ed50',0x1008ed2e:'divss xmm1,xmm0',0x1008ed32:'movd xmm0,DWORD PTR [edi+0x38]',0x1008ed55:'mulss xmm0,DWORD PTR [ebp-0x4]',0x1008ed86:'cvttss2si eax,xmm1',0x1008ed8a:'imul eax,ecx',0x1008edb0:'movd xmm0,DWORD PTR [edi+0x38]',0x1008edc9:'ret 0x4',
0x1010b973:'lea eax,[ecx-0x41]',0x1010b976:'cmp eax,0x19',0x1010b97b:'add ecx,0x20',0x1010b98a:'add edx,0x20',0x1010b990:'sub eax,edx',0x1010b996:'jne 0x1010b970',0x1010b9a1:'cmp DWORD PTR ds:0x1055aae8,0x0',0x1010b9ce:'jmp 0x1010b963',0x1010b9db:'call 0x1010b9e5',0x1010ba3a:'mov ebx,DWORD PTR [eax+0x94]',0x1010ba44:'movzx ecx,BYTE PTR [eax+ebx*1]',0x1010ba50:'movzx eax,BYTE PTR [eax+ebx*1]',0x100f7c30:'mov edx,0x10162920',0x100f7c35:'jmp 0x10119130',0x10119141:'fstp TBYTE PTR [ebp-0x52]',0x10119145:'fstp TBYTE PTR [ebp-0x48]',
}
for a,t in points.items():at(a,t)
for a,d in [(0x1010b9ce,0x1010b963),(0x100f7c35,0x10119130)]:rel(a,d,0xe9)
assert raw(0x10162921,6)==b'atan2\0'
assert raw(0x101516b8,len(b'Too many attachments on %s\n\0'))==b'Too many attachments on %s\n\0'
assert raw(0x1013e430,16)==struct.pack('<4I',*([0x80000000]*4))
expected_constants=[3,4,5,3,255,.25,120,-120,.25,30,60/255,30,60,180,3.141592653589793,360,180,-180,-1,1,2,.1]
assert [q['value']for q in e['constants']]==expected_constants
for q in e['constants']:assert struct.unpack('<d'if q['size']==8 else'<f',raw(int(q['address'],16),q['size']))[0]==q['value']
for table in e['vtables']:
 base=int(table['address'],16)
 for q in table['slots']:assert struct.unpack('<I',raw(base+int(q['offset'],16),4))[0]==int(q['target'],16)
 for off,dst in {0xc:0x1008dad0,0x1c:0x1008bd20,0x24:0x1008e780,0x50:0x1008efe0,0x58:0x1008ea00,0x5c:0x1008e270,0x60:0x1008eae0}.items():assert struct.unpack('<I',raw(base+off,4))[0]==dst
# Raw direct/indirect API addresses are tied to the SDK declarations, including data-pointer slots.
def api(path,start,end,data_members=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end)];out=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data_members:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:out.append(m[1])
 return out
studio=api('external/hlsdk-portable/common/r_studioint.h','typedef struct engine_studio_api_s','} engine_studio_api_t')
studio_expected={0x105457c0:'Mod_Extradata',0x105457c4:'GetModelByIndex',0x105457c8:'GetCurrentEntity',0x105457cc:'PlayerInfo',0x105457d8:'GetTimes',0x105457e0:'GetViewInfo',0x105457ec:'GetAliasScale',0x10545800:'StudioSetupModel',0x10545804:'StudioCheckBBox',0x10545808:'StudioDynamicLight',0x1054580c:'StudioEntityLight',0x10545810:'StudioSetupLighting',0x10545814:'StudioDrawPoints',0x10545818:'StudioDrawHulls',0x1054581c:'StudioDrawAbsBBox',0x10545820:'StudioDrawBones',0x10545828:'StudioSetRemapColors',0x1054582c:'SetupPlayerModel',0x10545830:'StudioClientEvents',0x1054583c:'StudioSetHeader',0x10545840:'SetRenderModel',0x10545844:'SetupRenderer',0x10545848:'RestoreRenderer',0x10545850:'IsHardware'}
for addr,n in studio_expected.items():assert studio[(addr-0x105457b0)//4]==n
engine=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for addr,n in {0x101b2698:'GetMaxClients',0x101b26ac:'Con_DPrintf',0x101b26dc:'GetEntityByIndex',0x101b2750:'pTriAPI'}.items():assert engine[(addr-0x101b2608)//4]==n
tri=api('external/hlsdk-portable/common/triangleapi.h','typedef struct triangleapi_s','} triangleapi_t');assert tri[0]=='RenderMode'
th=(R/'external/hlsdk-portable/common/triangleapi.h').read_text();assert re.search(r'int\s+version;',th)
const=(R/'external/hlsdk-portable/common/const.h').read_text();render_names=re.search(r'kRenderNormal,(.*?)kRenderTransAdd,',const,re.S)[1];assert len(re.findall(r'\bkRender\w+',render_names))==4
# Direct-CFG reachability checks make the pitch cleanup bypass explicit; calls are opaque returning edges.
def reachable(start,target,blocked):
 seen=set();todo=[start];ordered=sorted(a for a in ins if 0x1008dad0<=a<0x1008e15c);nxt=dict(zip(ordered,ordered[1:]))
 while todo:
  a=todo.pop()
  if a in blocked or a in seen:continue
  if a==target:return True
  seen.add(a);t=ins[a];op=t.split()[0]
  if op=='ret':continue
  if op.startswith('j'):
   dst=int(t.split()[1],16);todo.append(dst)
   if op!='jmp':todo.append(nxt[a])
  elif a in nxt:todo.append(nxt[a])
 return False
cleanup={0x1008e106,0x1008e111,0x1008e11c,0x1008e127}
assert reachable(0x1008e147,0x1008e159,cleanup) and reachable(0x1008e12f,0x1008e144,cleanup)
assert not reachable(0x1008e0fb,0x1008e144,cleanup)
assert sum(t=='call DWORD PTR ds:0x10545840' for a,t in ins.items()if 0x1008dad0<=a<0x1008e15c)==1
assert not any(t.startswith('call')and '10545840'in t for a,t in ins.items()if 0x1008dfff<=a<0x1008e0fb)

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
ho,_,_=layout(structs['studiohdr_t'],'attachmentindex');assert{n:ho[n]for n in ['numbones','boneindex','numseq','seqindex']}==dict(numbones=0x8c,boneindex=0x90,numseq=0xa4,seqindex=0xa8)
bo,sz,_=layout(structs['mstudiobone_t']);assert sz==0x70 and bo['parent']==0x20 and bo['name']==0
so,sz,_=layout(structs['mstudioseqdesc_t']);assert sz==0xb0 and so['numblends']==0x78
pi=clean((R/'external/hlsdk-portable/common/com_model.h').read_text());po,_,_=layout(re.search(r'typedef struct player_info_s\s*\{(.*?)\}\s*player_info_t;',pi,re.S)[1],'prevgaitorigin');assert po['gaitsequence']==0x17c and po['gaitframe']==0x180

assert {k:es[k]for k in ['number','velocity','weaponmodel','gaitsequence']}==dict(number=4,velocity=0x70,weaponmodel=0xb4,gaitsequence=0xb8)
assert {k:po[k]for k in ['topcolor','bottomcolor','renderframe','gaityaw','prevgaitorigin']}==dict(topcolor=0x170,bottomcolor=0x174,renderframe=0x178,gaityaw=0x184,prevgaitorigin=0x188)
assert ho['numbodyparts']==0xcc and ho['numattachments']==0xd4 and ho['attachmentindex']==0xd8
assert ce['attachment']==0xb60 and ce['model']==0xb94 and ce['prevstate']+es['angles']==0x178
assert ce['curstate']+es['controller']==0x318 and ce['latched']+layouts['latchedvars_t']['prevcontroller']==0xb3c
assert so['blendstart']==0x88 and so['blendend']==0x90 and so['linearmovement']==0x4c and so['numframes']==0x38 and so['fps']==0x20
ao,sz,_=layout(structs['mstudioattachment_t']);assert sz==0x58 and ao['bone']==0x24 and ao['org']==0x28
assert 0x2ee*4==0xbb8
for name,n in [('STUDIO_RENDER',1),('STUDIO_EVENTS',2)]:assert int(re.search(r'#define\s+'+name+r'\s+(\d+)',pi)[1])==n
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

V=[sym('v'+str(i))for i in range(3)];M=[sym('m'+str(i))for i in range(12)]
mem,stores,_,conv=arithmetic(0x10091790,0x10091829,{'edx':'V','ecx':'M','eax':'C'},{**{('V',i*4):v for i,v in enumerate(V)},**{('M',i*4):v for i,v in enumerate(M)}})
assert stores==[0,4,8] and not conv
for r in range(3):assert mem['C',r*4]==sum(M[4*r+k]*V[k]for k in range(3))+M[4*r+3]
# Non-overlap is required: reads of input x occur after output x has been stored.
at(0x100917c5,'movss DWORD PTR [eax],xmm1');at(0x100917ce,'mulss xmm1,DWORD PTR [edx]');at(0x10091802,'mulss xmm1,DWORD PTR [edx]')
# Bounded contract fixtures exercise quantization, endpoint and wrap distinctions. No target execution.
import math
f32=lambda v:struct.unpack('<f',struct.pack('<f',v))[0]
i32=lambda v:(v+2**31)%2**32-2**31

def trunc(v):return -2**31 if not math.isfinite(v)or v>=2**31 or v<-(2**31)else int(v)
def wrap(v,n):return f32(v-f32(i32(trunc(f32(v/f32(n)))*n)))
def playerblend(p,lo,hi):
 p,lo,hi=map(f32,[p,lo,hi]);x=f32(trunc(f32(p*3)))
 if lo>x:return 0,f32(p-lo/3)
 if x>hi:return 255,f32(p-hi/3)
 w=f32(hi-lo)
 return (127 if w<.1 else trunc(f32(f32(f32(x-lo)*255)/w))),0.
fixtures=0
for args,expected in [((0,-30,30),(127,0)),((.2,-30,30),(127,0)),((.34,-30,30),(131,0)),((-20,-30,30),(0,-10)),((20,-30,30),(255,10)),((0,0,0),(127,0)),((10,-30,30),(255,0)),((-10,-30,30),(0,0))]:
 assert playerblend(*args)==expected;(fixtures:=fixtures+1)

def gait_turn(d,yaw,move):
 d=wrap(f32(d),360)
 if d< -180:d=f32(d+360)
 if d>180:d=f32(d-360)
 if d>120:yaw=f32(yaw-180);d=f32(d-180);move=-move
 elif d< -120:yaw=f32(yaw+180);d=f32(d+180);move=-move
 return d,yaw,move
for d,want in [(120,(120,0,1)),(-120,(-120,0,1)),(121,(-59,-180,-1)),(-121,(59,180,-1)),(360,(0,0,1)),(540,(0,-180,-1))]:assert gait_turn(d,0,1)==want;fixtures+=1
assert math.copysign(1,gait_turn(121,0,0.)[2])==-1;fixtures+=1
for frame,n,want in [(-1,30,29),(30,30,0),(31,30,1),(29,30,29)]:
 value=wrap(frame,n)
 if value<0:value=f32(value+f32(n))
 assert value==want;fixtures+=1
# dt=.25 switches from *4 to dt itself, so the boundary is intentionally discontinuous.
weight=lambda dt:f32(dt*4)if dt<.25 else dt
assert weight(f32(.249))>.99 and weight(.25)==.25;fixtures+=1
# Catalog coverage union allows standalone replay both before and after integration.
cat=(R/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
reviewed=set(re.findall(r'^\[REVIEW client:(0x[0-9a-f]+)\]$',cat,re.M))|{'0x'+a for a in primary}
table_targets={q['target']for t in e['vtables']for q in t['slots']}
assert len(table_targets)==26 and table_targets<=reviewed
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==8 and {q['address']for q in notes}=={'0x'+a for a in primary}
for q in notes:
 assert q['confidence']=='high'and all((R/f).is_file()for f in q['evidence_paths'])
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=8,source_c=8,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=len(e['constants']),studio_vtable_unique_entries=len(table_targets),gait_blend_fixtures=fixtures,symbolic_vector_outputs=3,checks=['independent PE byte mapping and pinned originals','REA full body boundaries and normalized C','SDK32 fields and engine/studio/TriangleAPI member slots','native player return/cleanup paths and weapon header lifetime','case-insensitive bone name reuse and root/child matrix paths','symbolic affine transform and alias ordering','bounded gait/blend arithmetic models (not runtime)'],unresolved=['entity snapshot initializer1008b3f0','deferred weapon consumer10090130 and flag producers','full CRT/FP environment and invalid input behavior','original runtime/asset equivalence']),ensure_ascii=False))
