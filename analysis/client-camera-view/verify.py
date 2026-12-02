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
assert e['primary']==['100945e0','100b3240'] and e['module']=='client' and e['target_executed'] is False
assert len(e['source_c'])==6 and len(e['ranges'])==8
meta=json.loads((R/'decompiled/client/captures/camera-view-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={x['evidence_id']:x for x in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==2
for f in meta['functions']:
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['subject']['digest']['sha256']==e['sha256'] and q['parameters']['procedure']==f['procedure']
 p=R/'decompiled/client/captures/camera-view-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode('utf8')
 assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
assert json.loads((P/'rea-request.json').read_text())['target_executed'] is False

for a,t in {
0x100945ed:'mov esi,DWORD PTR [ebp+0x8]',0x100945f5:'ucomiss xmm1,xmm2',0x100945f9:'test ah,0x44',0x100945fc:'jp 0x10094632',0x10094602:'ucomiss xmm0,xmm2',0x10094606:'test ah,0x44',0x10094609:'jp 0x10094632',0x10094613:'comiss xmm0,xmm2',0x10094616:'jbe 0x10094625',0x10094618:'movss xmm0,DWORD PTR ds:0x1013e418',0x10094625:'movss xmm0,DWORD PTR ds:0x1013e420',
0x1009463f:'fld QWORD PTR [esp+0x8]',0x1009464c:'fld QWORD PTR [esp+0x8]',0x10094662:'mulsd xmm0,QWORD PTR ds:0x1013e400',0x1009466a:'divsd xmm0,QWORD PTR ds:0x1013e3f8',0x10094672:'cvtpd2ps xmm0,xmm0',0x1009467f:'jbe 0x1009468f',0x10094681:'addss xmm0,DWORD PTR ds:0x1013e424',0x1009469b:'mulss xmm1,xmm1',0x100946aa:'mulss xmm0,xmm0',0x100946ae:'addss xmm1,xmm0',0x100946b2:'cvtps2pd xmm0,xmm1',0x100946bc:'ja 0x100946c4',0x100946be:'sqrtsd xmm0,xmm0',0x100946cd:'cvtsd2ss xmm0,xmm0',0x100946d1:'cvtss2sd xmm0,xmm0',0x100946c9:'fld QWORD PTR [esp+0x18]',0x100946db:'fld QWORD PTR [esp+0x10]',0x1009470e:'jbe 0x10094718',0x10094710:'addss xmm0,DWORD PTR ds:0x1013e424',0x10094718:'mov eax,DWORD PTR [ebp+0xc]',0x1009471c:'movss DWORD PTR [eax],xmm0',0x10094720:'movss DWORD PTR [eax+0x4],xmm1',0x10094725:'mov DWORD PTR [eax+0x8],0x0',0x1009472f:'ret',
0x100b3243:'push DWORD PTR [ebp+0xc]',0x100b3246:'push DWORD PTR [ebp+0x10]',0x100b3251:'cmp DWORD PTR ds:0x10542bc0,0x0',0x100b3258:'je 0x100b328c',0x100b3260:'mov esi,eax',0x100b3262:'test esi,esi',0x100b3264:'js 0x100b3284',0x100b3266:'call DWORD PTR ds:0x101b26e0',0x100b326c:'mov ecx,DWORD PTR ds:0x10542bc0',0x100b3272:'fstp DWORD PTR [ecx+0x30c]',0x100b3278:'mov ecx,DWORD PTR ds:0x10542bc0',0x100b327e:'mov DWORD PTR [ecx+0x2dc],esi',0x100b3284:'mov eax,0x1',0x100b328b:'ret',0x100b328c:'mov eax,0x1',0x100b3292:'ret',
0x100b3053:'push 0x100b3240',0x100b3058:'push 0x1015a5f0',0x100b305d:'call DWORD PTR ds:0x101b2650',0x100f7c30:'mov edx,0x10162920',
0x1008d958:'mov eax,ds:0x10542bc0',0x1008d95f:'je 0x1008daa2',0x1008d965:'mov ecx,DWORD PTR [edi+0x30]',0x1008d968:'cmp ecx,eax',0x1008d96a:'jne 0x1008daa2',0x1008da06:'xorps xmm0,XMMWORD PTR ds:0x1013e430',0x1008da28:'movq QWORD PTR ds:0x1055033c,xmm0',0x1008da33:'movss xmm0,DWORD PTR [eax+0xb84]',0x1008da3b:'subss xmm0,DWORD PTR [eax+0xb60]',0x1008da4b:'movss xmm0,DWORD PTR [eax+0xb88]',0x1008da53:'subss xmm0,DWORD PTR [eax+0xb64]',0x1008da63:'movss xmm0,DWORD PTR [eax+0xb8c]',0x1008da6b:'subss xmm0,DWORD PTR [eax+0xb68]',0x1008da93:'movss DWORD PTR ds:0x10550344,xmm0',0x1008da9b:'mov BYTE PTR ds:0x10542bb3,0x1',
0x100afe25:'cmp DWORD PTR ds:0x10542bc0,0x0',0x100afe2c:'je 0x100afe93',0x100afe2e:'cmp BYTE PTR ds:0x10542bb3,0x0',0x100afe35:'je 0x100afe93',0x100afe37:'cmp BYTE PTR ds:0x104ce4a3,0x0',0x100afe3e:'jne 0x100afe9c',0x100afe48:'mov DWORD PTR ds:0x10542bc8,0x0',0x100afe91:'jmp 0x100afecb',0x100afe93:'cmp BYTE PTR ds:0x104ce4a3,0x0',0x100afe9a:'je 0x100afeea',0x100afed0:'cmp BYTE PTR ds:0x10559514,0x0',0x100afed7:'jne 0x100afeea',0x100afeda:'mov BYTE PTR ds:0x10559514,0x1',0x100afee1:'call DWORD PTR ds:0x101b2694',0x100afef2:'mov DWORD PTR ds:0x10542bc8,0x0',
0x1008085e:'mov DWORD PTR ds:0x105440bc,0x0',0x10080868:'mov DWORD PTR ds:0x105440c0,0x0',0x100808bf:'jle 0x100808cf',0x100808c1:'mov DWORD PTR ds:0x105440c0,0x1',0x100808cb:'or eax,0xffffffff',0x100808d4:'mov DWORD PTR ds:0x105440bc,edx',0x100808da:'movzx eax,BYTE PTR [eax+ecx*1]'
}.items():at(a,t)
for a,d in {0x10094650:0x100f7c30,0x100946df:0x100f7c30,0x100946c4:0x100f84f0,0x100b3249:0x10080850,0x100b325b:0x100808b0,0x1008d9f9:0x100945e0,0x1008da83:0x100945e0}.items():rel(a,d)
rel(0x100f7c35,0x10119130,0xe9)
assert raw(0x1015a5f0,12)==b'CoopCamAnim\0'
assert raw(0x10162920,7)==b'\x05atan2\0'
assert struct.unpack('<d',raw(0x1013e3f8,8))[0]==3.141592653589793
assert struct.unpack('<d',raw(0x1013e400,8))[0]==180
assert [struct.unpack('<f',raw(a,4))[0]for a in [0x1013e418,0x1013e420,0x1013e424]]==[90,270,360]
assert raw(0x1013e430,4)==bytes.fromhex('00000080')
# Complete instruction sequence for the two vector loads, in-place calls and cached result.
for a in [0x1008d9ef,0x1008d9f0,0x1008da79,0x1008da7a]:at(a,'push eax')
for a,off in [(0x1008d970,0xb60),(0x1008d983,0xb64),(0x1008d996,0xb68),(0x1008d9a9,0xb6c),(0x1008d9c1,0xb70),(0x1008d9d9,0xb74)]:
 assert ins[a].startswith('movss xmm0,DWORD PTR [') and hex(off) in ins[a]
for a,off in [(0x1008d9b1,0xb60),(0x1008d9c9,0xb64),(0x1008d9e1,0xb68)]:at(a,f'subss xmm0,DWORD PTR [eax+{hex(off)}]')
for a,g in [(0x1008d978,0x10550324),(0x1008d98b,0x10550328),(0x1008d99e,0x1055032c)]:at(a,f'movss DWORD PTR ds:{hex(g)},xmm0')
for a,t in [(0x100afe52,'movss DWORD PTR [esi],xmm0'),(0x100afe5e,'movss DWORD PTR [esi+0x4],xmm0'),(0x100afe6b,'movss DWORD PTR [esi+0x8],xmm0'),(0x100afe78,'movss DWORD PTR [ecx],xmm0'),(0x100afe84,'movss DWORD PTR [esi+0x10],xmm0'),(0x100afea4,'addss xmm0,DWORD PTR [ecx]'),(0x100afeb4,'addss xmm0,DWORD PTR [esi+0x10]'),(0x100afec6,'addss xmm0,DWORD PTR [esi+0x14]'),(0x100afecb,'movss DWORD PTR [esi+0x14],xmm0')]:at(a,t)
# Header-derived x86 layout; no compiled game or target execution.
def clean(s):return re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
types={'int':(4,4),'float':(4,4),'qboolean':(4,4),'byte':(1,1),'short':(2,2),'vec3_t':(12,4),'color24':(3,1)}
def layout(body,stop=None):
 offsets={};pos=0;align=1
 for decl in body.split(';'):
  decl=' '.join(decl.split())
  if not decl:continue
  m=re.fullmatch(r'(.+?)\s+(\w+)(?:\[(\w+)\])?',decl);assert m,decl
  ty,name,n=m.groups();size,a=types[ty];count=64 if n=='HISTORY_MAX' else int(n or 1)
  pos=(pos+a-1)//a*a;offsets[name]=pos;pos+=size*count;align=max(align,a)
  if name==stop:break
 return offsets,(pos+align-1)//align*align,align
ent=clean((R/'external/hlsdk-portable/common/entity_state.h').read_text())
body=re.search(r'struct entity_state_s\s*\{(.*?)\};',ent,re.S)[1]
es,sz,al=layout(body);types['entity_state_t']=(sz,al);assert sz==0x154
cl=clean((R/'external/hlsdk-portable/common/cl_entity.h').read_text())
for name,body in [(m[2],m[1]) for m in re.finditer(r'typedef struct\s*\{(.*?)\}\s*(\w+);',cl,re.S)]:
 off,sz,al=layout(body);types[name]=(sz,al)
body=re.search(r'struct cl_entity_s\s*\{(.*?)\};',cl,re.S)[1]
ce,sz,al=layout(body,'attachment');assert ce['attachment']==0xb60 and ce['curstate']==0x2b0
assert ce['curstate']+es['sequence']==0x2dc and ce['curstate']+es['animtime']==0x30c
ref=clean((R/'external/hlsdk-portable/common/ref_params.h').read_text());rr,_,_=layout(re.search(r'typedef struct ref_params_s\s*\{(.*?)\}',ref,re.S)[1],'viewangles');assert rr=={'vieworg':0,'viewangles':12}
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')]
names=[m[1]for line in hdr.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert names[18]=='pfnHookUserMsg' and names[35]=='SetViewAngles' and names[54]=='GetClientTime'
assert [0x101b2608+i*4 for i in [18,35,54]]==[0x101b2650,0x101b2694,0x101b26e0]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==2 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all(r['module']=='client' and all((R/f).is_file()for f in r['evidence_paths'])for r in notes)
print(f'PASS camera-view: 2 new full bodies, 6 C / 8 ASM / {rows} byte rows; REA provenance, angle ABI/rounding/constants, CoopCamAnim hook/read/write gates, bounded attachment producer and view consumer, header-derived x86 layout. No whole-renderer or runtime parity claim.')
