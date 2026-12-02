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

raw,ins,rows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert e['primary']==['100ea310'] and len(e['source_c'])==5 and len(e['ranges'])==7 and e['target_executed'] is False
u=lambda a:struct.unpack('<I',raw(a,4))[0]
assert [(q['start'],q['end_exclusive'])for q in e['ranges']]==[('0x100ea310','0x100ea586'),('0x10017ad0','0x10017af8'),('0x100f0265','0x100f02a0'),('0x100e5dfe','0x100e5e24'),('0x100e5f99','0x100e5fb6'),('0x100e6427','0x100e6445'),('0x100e6a66','0x100e6a84')]
assert len(e['field_descriptors'])==10
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']) and n==1 and flags==0
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields[(f['table'],off)]=f['name']
assert fields=={('ENTVARS',0x20):'velocity',('ENTVARS',0x104):'nextthink',('ENTVARS',0x108):'movetype',('ENTVARS',0x118):'effects',('ENTVARS',0x13c):'framerate',('ENTVARS',0x174):'deadflag',('ENTVARS',0x184):'button',('ENTVARS',0x1a8):'flags',('PLAYER',0x5b4):'m_iDeathBits',('PLAYER',0x5ac):'pDeathScene'}
assert next(f for f in e['field_descriptors']if f['name']=='pDeathScene')['type_id']==3
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 a=0x10000000+u(0x10000000+names+4*i);name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name==b'?PlayerDeathThink@CBasePlayer@@QAEXXZ':
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+u(0x10000000+funcs+oi*4)),ordinal=ob+oi))
assert found==e['exports']==[dict(name='?PlayerDeathThink@CBasePlayer@@QAEXXZ',entry='0x100ea310',ordinal=223)]
for a,t in {
0x100ea31c:'xorps xmm0,xmm0',0x100ea320:'movaps XMMWORD PTR [esp+0x10],xmm0',0x100ea325:'mov ecx,DWORD PTR [esi+0x5ac]',0x100ea32b:'test ecx,ecx',0x100ea32d:'je 0x100ea357',0x100ea330:'mov DWORD PTR [esp],0x0',0x100ea33c:'fstp DWORD PTR [esp+0xc]',0x100ea347:'mov ecx,DWORD PTR [esi+0x5ac]',0x100ea34d:'movss DWORD PTR [esp],xmm0',
0x100ea360:'comiss xmm0,DWORD PTR [esi+0x1f24]',0x100ea367:'jbe 0x100ea429',0x100ea36d:'cmp BYTE PTR [esi+0x1f28],0x0',0x100ea37a:'mov ecx,DWORD PTR ds:0x10222ee4',0x100ea382:'je 0x100ea429',0x100ea38a:'mov eax,DWORD PTR [eax+0x20]',0x100ea38d:'call eax',0x100ea391:'jne 0x100ea429',0x100ea397:'mov BYTE PTR [esi+0x1f28],0x1',
0x100ea39e:'mov eax,ds:0x10223190',0x100ea3a7:'mov edi,DWORD PTR [eax+0xdc]',0x100ea3af:'je 0x100ea3e7',0x100ea3b4:'push DWORD PTR [eax+0x20c]',0x100ea3ba:'push 0x0',0x100ea3bc:'push DWORD PTR ds:0x102266e0',0x100ea3c2:'push 0x1',0x100ea3c4:'call DWORD PTR ds:0x10223000',0x100ea3cf:'mov eax,DWORD PTR [eax+0x98]',0x100ea3d5:'add eax,edi',0x100ea3d8:'call DWORD PTR ds:0x10223020',0x100ea3e1:'call DWORD PTR ds:0x10223004',
0x100ea3ea:'push DWORD PTR [eax+0x20c]',0x100ea3f0:'push 0x0',0x100ea3f2:'push DWORD PTR ds:0x10226580',0x100ea3f8:'push 0x1',0x100ea3fa:'call DWORD PTR ds:0x10223000',0x100ea400:'push 0x23',0x100ea402:'call DWORD PTR ds:0x10223008',0x100ea40b:'test BYTE PTR [esi+0x5b4],0x10',0x100ea412:'jne 0x100ea418',0x100ea414:'push 0x0',0x100ea418:'push 0x1',0x100ea41a:'call DWORD PTR ds:0x10223008',0x100ea423:'call DWORD PTR ds:0x10223004',
0x100ea42c:'test DWORD PTR [edi+0x1a8],0x200',0x100ea436:'je 0x100ea504',0x100ea43c:'movss xmm1,DWORD PTR [edi+0x20]',0x100ea441:'movss xmm0,DWORD PTR [edi+0x24]',0x100ea44e:'addss xmm1,xmm0',0x100ea452:'movss xmm0,DWORD PTR [edi+0x28]',0x100ea45b:'addss xmm1,xmm0',0x100ea465:'ucomisd xmm1,xmm0',0x100ea469:'ja 0x100ea471',0x100ea46b:'sqrtsd xmm0,xmm0',0x100ea47e:'cvtsd2ss xmm2,xmm0',0x100ea485:'subss xmm4,DWORD PTR ds:0x101a1eec',0x100ea48d:'comiss xmm1,xmm4',0x100ea490:'jb 0x100ea4a6',0x100ea492:'movq xmm0,QWORD PTR ds:0x10222f34',0x100ea49f:'mov eax,ds:0x10222f3c',0x100ea4a6:'ucomiss xmm2,xmm1',0x100ea4aa:'test ah,0x44',0x100ea4ad:'jp 0x100ea4bc',0x100ea4af:'movss xmm2,DWORD PTR ds:0x101a1390',0x100ea4b7:'movaps xmm3,xmm1',0x100ea4c4:'divss xmm0,xmm2',0x100ea4d7:'mulss xmm1,xmm0',0x100ea4db:'mulss xmm3,xmm0',0x100ea4df:'mulss xmm2,xmm0',0x100ea4e3:'mulss xmm1,xmm4',0x100ea4e7:'mulss xmm3,xmm4',0x100ea4eb:'mulss xmm2,xmm4',0x100ea4f2:'movq QWORD PTR [edi+0x20],xmm1',0x100ea501:'mov DWORD PTR [edi+0x28],eax',
0x100ea509:'cmp DWORD PTR [ecx+0x108],0x0',0x100ea512:'test DWORD PTR [ecx+0x1a8],0x200',0x100ea51e:'mov DWORD PTR [ecx+0x108],0x0',0x100ea52b:'cmp DWORD PTR [eax+0x174],0x1',0x100ea534:'mov DWORD PTR [eax+0x174],0x2',0x100ea541:'mov DWORD PTR [eax+0x13c],0x0',0x100ea550:'or DWORD PTR [eax+0x118],0x20',0x100ea55a:'mov DWORD PTR [eax+0x13c],0x0',0x100ea567:'mov DWORD PTR [eax+0x184],0x0',0x100ea571:'mov DWORD PTR [esi+0x2654],0x0',0x100ea585:'ret',
0x10017ad0:'cmp DWORD PTR [ecx+0x14],0x0',0x10017ad4:'mov DWORD PTR [ecx+0x58],0x0',0x10017adb:'jne 0x10017af7',0x10017add:'cmp DWORD PTR [ecx+0x1c],0x0',0x10017ae1:'jne 0x10017af7',0x10017ae6:'mov DWORD PTR [eax+0x104],0x0',0x10017af0:'mov DWORD PTR [ecx+0x5c],0x0',0x10017af7:'ret',
0x100f0268:'cmp DWORD PTR [eax+0x174],0x1',0x100f026f:'jl 0x100f02a0',0x100f0271:'mov ecx,DWORD PTR ds:0x10222ee4',0x100f0279:'je 0x100f0293',0x100f027d:'mov eax,DWORD PTR [eax+0x20]',0x100f0280:'call eax',0x100f0284:'je 0x100f0293',0x100f0292:'ret',0x100f029f:'ret',
0x100e5dfe:'mov eax,ds:0x10223188',0x100e5e06:'movss xmm0,DWORD PTR [eax]',0x100e5e0a:'addss xmm0,DWORD PTR ds:0x101a1380',0x100e5e15:'mov BYTE PTR [edi+0x1f28],0x0',0x100e5e1c:'movss DWORD PTR [edi+0x1f24],xmm0',0x100e5f9c:'mov DWORD PTR [esp],0x3dcccccd',0x100e5fac:'mov DWORD PTR [edi+0x78],0x100ea310',0x100e5fb3:'call DWORD PTR [eax+0x8]',
0x100e6427:'push 0x2',0x100e6429:'push 0x101dad50',0x100e6433:'call DWORD PTR ds:0x10223074',0x100e6440:'mov ds:0x10226580,eax',0x100e6a66:'push 0xffffffff',0x100e6a68:'push 0x101db0e0',0x100e6a72:'call DWORD PTR ds:0x10223074',0x100e6a7f:'mov ds:0x102266e0,eax'
}.items():at(a,t)
for a,d in {0x100ea337:0x1000eda0,0x100ea352:0x1000e5f0,0x100ea471:0x1016be90,0x100ea57b:0x10017ad0,0x100f0288:0x100e9ab0,0x100f0295:0x100ea310}.items():rel(a,d)
for a,name in [(0x101dad50,'VGUIMenu'),(0x101db0e0,'CustomDoc')]:assert raw(a,len(name)+1)==name.encode()+b'\0'
for a,want in [(0x101a1eec,20.),(0x101a1390,1.),(0x101a1380,2.)]:assert struct.unpack('<f',raw(a,4))[0]==want
try:raw(0x10222f34,12)
except AssertionError:pass
else:raise AssertionError('fallback vector unexpectedly raw-backed; reconsider evidence boundary')
assert e['runtime_only_globals']==[dict(address='0x10222f34',size=12,purpose='fallback velocity vector; not raw-backed and no live values claimed')]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1
row=notes[0];assert row['address']=='0x100ea310' and row['module']=='server' and row['confidence']=='high'
old=(P/'prior-review.txt').read_text(encoding='utf8');assert '[REVIEW server:0x100ea310]'in old
for f in re.findall(r'^  Основание: (.+)$',old,re.M):assert f in row['evidence_paths']
assert all((R/f).is_file()for f in row['evidence_paths'])
print(f'PASS PlayerDeathThink refinement: 1 existing / 0 new; 5 C / 7 ASM / {rows} byte rows; native fields, scene receiver, message registration/payload, FP branches, CancelThink and direct PreThink dispatch verified. Client/runtime and other death-mode resets remain open.')
