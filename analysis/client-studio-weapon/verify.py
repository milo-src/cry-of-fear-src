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
primary='1008b3f0 10090130 1008b6a0 10052aa0'.split()
ends=[0x1008b69e,0x100905e9,0x1008b9fa,0x10052b14]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==4 and len(e['ranges'])==6
meta=json.loads((R/'decompiled/client/captures/studio-weapon-native/capture.json').read_text());assert len(meta['functions'])==4 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',4),('rea-support',4)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/studio-weapon-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x1008b6a0,0x10091790,0x100d3cf0,0x1004bb80,0x1005c0f0,0x1004e000,0x100b42c0,0x100f00d4}
points={
0x1008b412:'call 0x1008b6a0',0x1008b424:'call 0x1008b6a0',0x1008b436:'call 0x1008b6a0',0x1008b44d:'mov edi,0x40',0x1008b496:'sub edi,0x1',0x1008b499:'jne 0x1008b463',0x1008b4d8:'mov WORD PTR [ecx+0xb18],ax',0x1008b552:'mov WORD PTR [ecx+0xb40],ax',0x1008b690:'movups XMMWORD PTR [ecx+0xba8],xmm0',0x1008b69b:'ret 0x4',0x1008b718:'mov BYTE PTR [ecx+0x44],al',0x1008b72b:'mov WORD PTR [ecx+0x50],ax',0x1008b733:'mov BYTE PTR [ecx+0x52],al',0x1008b9f4:'mov eax,ecx',0x1008b9f7:'ret 0x4',
0x10052aa8:'mov edi,DWORD PTR [esi+0x4]',0x10052aac:'call DWORD PTR ds:0x101b26dc',0x10052ab7:'je 0x10052b10',0x10052ab9:'mov eax,DWORD PTR [eax+0x364]',0x10052ac1:'je 0x10052b10',0x10052ac4:'call DWORD PTR ds:0x101b26dc',0x10052acf:'je 0x10052b10',0x10052ad1:'mov DWORD PTR ds:0x101ba474,0x1',0x10052adb:'mov eax,DWORD PTR [esi+0x38]',0x10052ade:'mov ds:0x101ba478,eax',0x10052ae3:'movss xmm1,DWORD PTR [esi+0x18]',0x10052ae8:'movss xmm2,DWORD PTR [esi+0x1c]',0x10052aed:'movss xmm0,DWORD PTR [esi+0x14]',0x10052b0a:'mov DWORD PTR ds:0x101ba47c,edi',0x10052b13:'ret',
0x1006c559:'push 0x10052aa0',0x1006c55e:'push 0x1014e760',0x1006c563:'call DWORD PTR ds:0x101b271c',0x1008e008:'call 0x1008b3f0',0x1008e065:'call DWORD PTR [eax+0x24]',0x1008e0b5:'call DWORD PTR [eax+0x1c]',0x1008e0b8:'cmp DWORD PTR ds:0x101ba474,0x0',0x1008e0c4:'mov eax,ds:0x101ba47c',0x1008e0cb:'jne 0x1008e0eb',0x1008e0ce:'mov DWORD PTR [esp],0x3f800000',0x1008e0d7:'push 0x0',0x1008e0d9:'push 0x0',0x1008e0dc:'mov DWORD PTR ds:0x101ba474,0x0',0x1008e0e6:'call 0x10090130',0x1008e0f4:'mov ecx,0x2ee',0x1008e0f9:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x1009015c:'mov eax,DWORD PTR [ecx+0x44]',0x10090170:'cmp edx,0x4',0x10090173:'jg 0x100905d3',0x1009018b:'jle 0x100901cd',0x1009019c:'add eax,DWORD PTR [ecx+0x40ac]',0x100901a4:'call 0x10091790',0x100901b6:'add edi,0x58',0x100901cf:'je 0x100905be',0x100901df:'call 0x100d3cf0',0x100901f2:'cmovne ecx,edx',0x100901f8:'call DWORD PTR ds:0x101b26d4',0x10090203:'je 0x100905be',
0x10090212:'call DWORD PTR ds:0x101b26f8',0x1009021e:'mov edx,0x101516d4',0x10090229:'jne 0x10090245',0x10090257:'call DWORD PTR ds:0x101b26f8',0x10090263:'mov ecx,0x101516f8',0x10090295:'mov DWORD PTR [ebp-0x38],0x40400000',0x100902a9:'call DWORD PTR ds:0x101b26f8',0x100902b5:'mov DWORD PTR [ebp-0x38],0x40800000',0x100902bc:'mov eax,0x10151720',0x100902f3:'call DWORD PTR ds:0x101b26f8',0x100902ff:'mov DWORD PTR [ebp-0x38],0x40000000',0x10090306:'cmp BYTE PTR [ebx+0x10],0x0',0x10090315:'call DWORD PTR ds:0x101b26f8',0x10090321:'cmp BYTE PTR [ebp-0x50],0x0',0x10090327:'mov DWORD PTR [ebp-0x38],0x40000000',
0x1009033d:'mov DWORD PTR [esp+0x4],0x3f800000',0x10090345:'mov DWORD PTR [esp],0xbf800000',0x1009034c:'call DWORD PTR ds:0x101b2714',0x10090352:'fadd DWORD PTR [ebp-0x38]',0x10090358:'mov ecx,0x2ee',0x10090362:'mov edi,0x105499a0',0x10090367:'mov DWORD PTR [esp+0x4],0x43b38000',0x1009036f:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',0x10090374:'fstp DWORD PTR [ebp-0x38]',0x1009037c:'mulss xmm0,DWORD PTR [ebx+0x14]',0x10090381:'mov ds:0x1054a534,eax',0x10090389:'mov ds:0x10549c78,eax',0x1009039d:'movss DWORD PTR ds:0x10549c90,xmm0',0x100903ab:'mov DWORD PTR ds:0x105499a4,0x0',
0x10090404:'call DWORD PTR ds:0x101b2714',0x1009040d:'mov DWORD PTR ds:0x10549c98,0x5',0x1009041b:'fstp DWORD PTR ds:0x1054a4fc',0x10090421:'mov DWORD PTR ds:0x10549c9c,0x64',0x1009043c:'addss xmm0,DWORD PTR ds:0x1013e418',0x1009044c:'call DWORD PTR ds:0x101b26fc',0x10090465:'call 0x1004bb80',0x10090479:'mov eax,DWORD PTR [eax+0x100]',0x1009049b:'mov DWORD PTR [esi+0xc],0x43000000',0x100904a2:'mov WORD PTR [esi+0x10],0x60e1',0x100904a8:'mov BYTE PTR [esi+0x12],0x0',0x100904b2:'fadd QWORD PTR ds:0x10149848',0x100904bd:'call 0x1005c0f0',0x100904d7:'unpcklps xmm1,xmm0',0x100904f1:'movq QWORD PTR [esi+0x10],xmm1',0x10090500:'mov DWORD PTR [esi+0x18],eax',0x10090509:'fadd QWORD PTR ds:0x10149848',0x1009050f:'fstp DWORD PTR [esi+0x1c]',
0x10090544:'call DWORD PTR ds:0x101b2668',0x1009054d:'cmp DWORD PTR ds:0x101ba478,0x3',0x1009055b:'push 0x101496fc',0x10090560:'mov eax,DWORD PTR [eax+0xc]',0x10090578:'divss xmm0,xmm1',0x10090583:'mov DWORD PTR [esp],0x0',0x1009058b:'lea eax,[ebp-0x28]',0x1009059c:'divss xmm0,xmm1',0x100905ad:'divss xmm0,xmm1',0x100905b6:'call 0x1004e000',0x100905d0:'ret 0x10',0x100905e4:'call 0x100f00d4',
}
for a,t in points.items():at(a,t)
rel(0x1008e008,0x1008b3f0);rel(0x1008e0e6,0x10090130)
assert [q['value']for q in e['constants']]==[struct.unpack('<f',struct.pack('<f',.37))[0],.06,20,90,1]
for q in e['constants']:assert struct.unpack('<d'if q['size']==8 else'<f',raw(int(q['address'],16),q['size']))[0]==q['value']
literals={int(q['address'],16):q['value']for q in e['literals']}
for a,s in literals.items():assert raw(a,len(s)+1)==s.encode()+b'\0'
assert literals=={0x1014e760:'events/muzzleflash.sc',0x10149630:'models/cs/',0x1014963c:'models/flash1.mdl',0x10149650:'models/flash2.mdl',0x10149664:'models/flash3.mdl',0x101496fc:'models/shell.mdl',0x101516d4:'police/models/weapons/m16/p_m16.mdl',0x101516f8:'police/models/weapons/rifle/p_rifle.mdl',0x10151720:'police/models/weapons/tmp/p_tmp.mdl',0x101516b8:'Too many attachments on %s\n'}
# Limited byte-provenance interpreter for both exact native copy bodies. It interprets
# only this instruction subset, never loads/executes the target module. Source bytes
# are distinct symbols; stack/pointer values are integers; unknown instructions fail.
def copy_provenance(entry,size,same=False):
 src=0x100000;dst=src if same else 0x200000;stack=0x400000
 mem={src+i:('source',i)for i in range(size)}
 if not same:mem.update({dst+i:('untouched',i)for i in range(size)})
 regs={k:0 for k in ['eax','ebx','ecx','edx','esi','edi','ebp','esp']};regs.update(ecx=dst,esp=stack)
 written=set();source_reads=set();steps=0;calls=0;last=0
 def packed(v,n):return tuple((v>>(8*i))&255 for i in range(n))if isinstance(v,int)else tuple(v[:n])
 def read(a,n):
  source_reads.update(a+i-src for i in range(n)if src<=a+i<src+size)
  v=tuple(mem[a+i]for i in range(n))
  return sum(x<<(8*i)for i,x in enumerate(v))if all(isinstance(x,int)for x in v)else v
 def write(a,v,n):
  v=packed(v,n);assert len(v)==n
  for i,b in enumerate(v):
   mem[a+i]=b
   if dst<=a+i<dst+size:written.add(a+i-dst)
 def address(x):
  expr=re.search(r'\[(.*)\]',x)[1];total=0
  for part in re.findall(r'[+-]?[^+-]+',expr):
   sign=-1 if part.startswith('-')else 1;part=part.lstrip('+-');v=1
   for atom in part.split('*'):v*=regs[atom]if atom in regs else int(atom,0)
   total+=sign*v
  return total&0xffffffff
 def width(x):return 16 if x.startswith('XMMWORD')else 4 if x.startswith('DWORD')else 2 if x.startswith('WORD')else 1
 def get(x):
  if x in regs:return regs[x]
  if x in ['al','ax']:return packed(regs['eax'],1 if x=='al'else 2)
  if '['in x:return read(address(x),width(x))
  return int(x,0)
 def put(x,v):
  if '['in x:write(address(x),v,width(x))
  else:regs[x]=v
 def push(v):regs['esp']-=4;write(regs['esp'],v,4)
 write(stack,0,4);write(stack+4,src,4)
 addrs=sorted(a for a in ins if 0x1008b3f0<=a<0x1008b69e or 0x1008b6a0<=a<0x1008b9fa);nxt=dict(zip(addrs,addrs[1:]));pc=entry
 while pc:
  assert pc in ins and steps<10000;steps+=1;t=ins[pc];op,_,tail=t.partition(' ');args=tail.split(',');go=nxt.get(pc)
  if op in ['mov','movzx','movups']:put(args[0],get(args[1]))
  elif op=='lea':put(args[0],address(args[1]))
  elif op=='push':push(get(tail))
  elif op=='pop':put(tail,read(regs['esp'],4));regs['esp']+=4
  elif op=='sub':last=(get(args[0])-get(args[1]))&0xffffffff;put(args[0],last)
  elif op=='jne':go=int(tail,16)if last else go
  elif op=='call':assert int(tail,16)==0x1008b6a0;push(go);go=int(tail,16);calls+=1
  elif op=='ret':go=read(regs['esp'],4);regs['esp']+=4+int(tail,16)
  else:raise AssertionError((hex(pc),t))
  pc=go
 assert regs['eax']==dst and regs['esp']==stack+8
 assert source_reads==written
 for i in range(size):
  assert mem[src+i]==('source',i)
  assert mem[dst+i]==(('source',i)if i in written or same else('untouched',i))
 return written,steps,calls
state_holes={0x45,0x46,0x47,0x53};entity_holes={base+h for base in [8,0x15c,0x2b0]for h in state_holes}|{0xb1a,0xb1b,0xb42,0xb43}
state_bytes,state_steps,calls=copy_provenance(0x1008b6a0,0x154);assert set(range(0x154))-state_bytes==state_holes and len(state_bytes)==336 and calls==0
entity_bytes,entity_steps,calls=copy_provenance(0x1008b3f0,0xbb8);assert set(range(0xbb8))-entity_bytes==entity_holes and len(entity_bytes)==2984 and calls==3
for entry,n,want in [(0x1008b6a0,0x154,state_bytes),(0x1008b3f0,0xbb8,entity_bytes)]:assert copy_provenance(entry,n,True)[0]==want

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

assert ce['baseline']==8 and ce['prevstate']==0x15c and ce['curstate']==0x2b0 and ce['ph']==0x408 and ce['mouth']==0xb08 and ce['latched']==0xb10
assert ce['curstate']+es['weaponmodel']==0x364
assert es['eflags']==0x44 and es['rendercolor']==0x50
assert ce['latched']+layouts['latchedvars_t']['prevseqblending']==0xb18 and ce['latched']+layouts['latchedvars_t']['prevblending']==0xb40
assert ce['cvFloorColor']==0xba8 and ce['model']==0xb94 and ce['player']==4
G=0x105499a0
for absolute,field in [(0x10549c90,'scale'),(0x10549c78,'modelindex'),(0x10549c98,'rendermode'),(0x10549c9c,'renderamt')]:assert absolute==G+ce['curstate']+es[field]
assert G+ce['origin']==0x1054a4e8 and G+ce['angles']==0x1054a4f4 and G+ce['model']==0x1054a534
args=clean((R/'external/hlsdk-portable/common/event_args.h').read_text());ao,_,_=layout(re.search(r'typedef struct event_args_s\s*\{(.*?)\}\s*event_args_t;',args,re.S)[1]);assert ao['entindex']==4 and ao['angles']==0x14 and ao['iparam1']==0x38
model=clean((R/'external/hlsdk-portable/common/com_model.h').read_text());macros['MAX_MODEL_NAME']=64
mo,_,_=layout(re.search(r'typedef struct model_s\s*\{(.*?)\}\s*model_t;',model,re.S)[1],'name');assert mo['name']==0
def api(path,start,end,data_members=False):
 h=(R/path).read_text();h=h[h.index(start):h.index(end,h.index(start))];out=[]
 for line in h.splitlines():
  m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)
  if not m and data_members:m=re.search(r'\*\s*(p\w+)\s*;',line)
  if m:out.append(m[1])
 return out

engine=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t',True)
for addr,n in {0x101b2668:'pfnAngleVectors',0x101b26d4:'GetLocalPlayer',0x101b26dc:'GetEntityByIndex',0x101b26e0:'GetClientTime',0x101b26f8:'CL_LoadModel',0x101b26fc:'CL_CreateVisibleEntity',0x101b2714:'pfnRandomFloat',0x101b271c:'pfnHookEvent',0x101b2754:'pEfxAPI',0x101b2758:'pEventAPI'}.items():assert engine[(addr-0x101b2608)//4]==n
fx=api('external/hlsdk-portable/common/r_efx.h','struct efx_api_s','};');assert fx[0x100//4]=='CL_AllocDlight'
ev=api('external/hlsdk-portable/common/event_api.h','struct event_api_s','} event_api_t');assert ev[(0xc-4)//4]=='EV_FindModelIndex'
dl=clean((R/'external/hlsdk-portable/common/dlight.h').read_text());do,_,_=layout(re.search(r'struct dlight_s\s*\{(.*?)\}',dl,re.S)[1]);assert do['origin']==0 and do['radius']==12 and do['color']==16 and do['die']==20
# Exact model-selection cases, preserving ordered loads and substring-vs-prefix distinction.
def flash(name,alternate):
 loads=['models/flash1.mdl'];size=3
 if name==literals[0x101516d4]:loads.append('models/flash2.mdl')
 if name==literals[0x101516f8]:loads.append('models/flash2.mdl');size=4
 if name==literals[0x10151720]:loads.append('models/flash1.mdl');size=2
 if alternate:loads.append('models/flash3.mdl')
 if 'models/cs/'in name:size=2
 return loads,size
fixtures=[('other',False,(['models/flash1.mdl'],3)),(literals[0x101516d4],False,(['models/flash1.mdl','models/flash2.mdl'],3)),(literals[0x101516f8],False,(['models/flash1.mdl','models/flash2.mdl'],4)),(literals[0x10151720],False,(['models/flash1.mdl','models/flash1.mdl'],2)),('prefix/models/cs/gun.mdl',False,(['models/flash1.mdl'],2)),('models/CS/gun.mdl',False,(['models/flash1.mdl'],3)),(literals[0x101516d4].upper(),False,(['models/flash1.mdl'],3)),(literals[0x101516f8],True,(['models/flash1.mdl','models/flash2.mdl','models/flash3.mdl'],4)),('prefix/models/cs/gun.mdl',True,(['models/flash1.mdl','models/flash3.mdl'],2))]
for name,alt,want in fixtures:assert flash(name,alt)==want
# Deferred producer/consumer state fixtures correspond to the pinned branch sites.
def produce(slot,index,iparam,angles,entity=True,weapon=1,weapon_entity=True):
 if not entity or not weapon or not weapon_entity:return slot
 return (1,iparam,index,angles)
def consume(slot,entity,weapon):
 pending,kind,index,angles=slot
 return (0,kind,index,angles)if pending and index==entity and weapon else slot
oldslot=(1,3,7,(1.,2.,3.))
for kwargs in [dict(entity=False),dict(weapon=0),dict(weapon_entity=False)]:assert produce(oldslot,9,2,(4.,5.,6.),**kwargs)==oldslot
newslot=produce(oldslot,9,2,(4.,5.,6.));assert newslot==(1,2,9,(4.,5.,6.))
assert consume(newslot,7,1)==newslot and consume(newslot,9,0)==newslot and consume(newslot,9,1)==(0,2,9,(4.,5.,6.))
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==4 and {q['address']for q in notes}=={'0x'+a for a in primary}
for q in notes:assert q['confidence']=='high'and all((R/f).is_file()for f in q['evidence_paths'])
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=4,source_c=4,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),constants=len(e['constants']),copied_entity_bytes=len(entity_bytes),entity_padding_bytes=len(entity_holes),copied_state_bytes=len(state_bytes),state_padding_bytes=len(state_holes),symbolic_copy_steps=entity_steps+state_steps,model_fixtures=len(fixtures),queue_fixtures=7,checks=['independent PE byte mapping and pinned originals','REA full body boundaries and normalized C','SDK32 fields/event/model/API identity','native flash selection and lighting stores','byte provenance of both memberwise copy bodies including nested calls and history loop','bounded model/global-slot fixtures (not runtime)'],unresolved=['shell helper1004e000','owner/reset semantics of10542bc0','engine callback side effects and original runtime equivalence']),ensure_ascii=False))
