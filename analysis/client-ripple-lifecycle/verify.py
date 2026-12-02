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
  assert '.byte' not in p.read_text() and '(bad)' not in p.read_text(),p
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
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode('cp1251')

assert e['primary']=='10094580 100858a0 10092390'.split()
assert e['module']=='client' and not e['target_executed'] and len(e['source_c'])==6 and len(e['ranges'])==7
rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));old=json.loads((P/'previous-c-evidence.json').read_text(encoding='utf8'))
records=rea['records']+old['records'];infos={q['parameters']['procedure']:q for q in rea['records']if q['operation']=='procedure_info'}
for source in e['source_c'][:3]:
 a=source['entry'];q=next(q for q in records if q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']=='ram:'+a);i=infos['ram:'+a]
 for r in [q,i]:assert r['subject']['digest']['sha256']==e['sha256'] and r['provider']['id']=='ghidra'
 saved=(R/source['path']).read_text(encoding='utf8')
 # Historical menu-weather writer doubled line breaks; preserve those files.
 if a!='0x10094580':saved=saved.replace('\n\n','\n')
 assert saved==q['normalized_result'].replace('\r\n','\n'),a
 body=i['normalized_result']['body'];assert body['available'] and body['contains_entry']
 assert [(int(t['start'],16),int(t['end'],16)+1)for t in body['ranges']]==[(int(t['start'],16),int(t['end_exclusive'],16))for t in e['ranges']if t['entry']==a]
meta=json.loads((R/'decompiled/client/captures/ripple-lifecycle-native/capture.json').read_text(encoding='utf8'));assert len(meta['functions'])==1 and meta['binary_sha256']==e['sha256']
f=meta['functions'][0];assert f['procedure']=='ram:0x10094580' and sha(R/'decompiled/client/captures/ripple-lifecycle-native'/f['file'])==f['sha256']
assert {f['evidence_id'],f['info_evidence_id']}<={q['evidence_id']for q in records}
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
assert not json.loads((P/'rea-close.json').read_text()).get('isError',False)
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10094583 sub esp,0x104
10094590 mov DWORD PTR [ebp-0x4],eax
10094593 mov eax,0x280
10094598 mov ecx,0x140
1009459d cmp DWORD PTR ds:0x1018f430,eax
100945a3 cmovl eax,ecx
100945a6 push eax
100945a7 push DWORD PTR [ebp+0x8]
100945aa lea eax,[ebp-0x104]
100945b0 push eax
100945b6 lea eax,[ebp-0x104]
100945bc push eax
100945bd call DWORD PTR ds:0x101b2608
100945c3 mov ecx,DWORD PTR [ebp-0x4]
100945c6 add esp,0x10
100945c9 xor ecx,ebp
100945d3 ret
1000c903 lea eax,[ebp+0x10]
1000c906 push eax
1000c907 push 0x0
1000c909 push DWORD PTR [ebp+0xc]
1000c90c push 0xffffffff
1000c90e push DWORD PTR [ebp+0x8]
1000c91b or ecx,0x1
1000c927 add esp,0x1c
1000c92c cmovs eax,ecx
100b42c0 cmp ecx,DWORD PTR ds:0x10190600
100b42c6 bnd jne 0x100b42cb
100b42c9 bnd ret
100b42cb bnd jmp 0x100b4ab5
100858a4 call DWORD PTR ds:0x101b26e0
100858ac cmp DWORD PTR ds:0x10190240,0x1
100858b3 fstp DWORD PTR [ebp-0x4]
100858b6 mov DWORD PTR ds:0x10190244,ecx
100858bc jle 0x1008594b
100858c9 mov eax,DWORD PTR [edi]
100858cd je 0x10085946
100858cf imul eax,eax,0x34
100858d2 add eax,0x4
100858d7 je 0x10085946
100858e0 movss xmm0,DWORD PTR [eax+0x4]
100858e5 addss xmm0,DWORD PTR [eax]
100858e9 comiss xmm1,xmm0
100858ec jbe 0x10085925
100858ee imul ecx,ecx,0x34
100858f1 mov esi,DWORD PTR [ecx+edi*1]
100858f4 imul edx,esi,0x34
100858f7 mov eax,DWORD PTR [edx+edi*1]
100858fa mov DWORD PTR [ecx+edi*1],eax
10085908 mov DWORD PTR [edx+eax*1],ecx
1008590b dec DWORD PTR ds:0x1054504c
1008591d mov DWORD PTR ds:0x10190248,esi
10085923 jmp 0x10085931
1008592b mov DWORD PTR ds:0x10190244,ecx
10085939 je 0x10085945
10085943 jne 0x100858e0
1008594b push 0x1015102c
10085950 mov DWORD PTR ds:0x10545008,ecx
10085956 call DWORD PTR ds:0x101b26a8
10092393 mov eax,ds:0x1019023c
1009239b cmp DWORD PTR [eax],0x0
1009239e je 0x1009284c
100923a5 call DWORD PTR ds:0x101b26e0
100923b1 mov DWORD PTR ds:0x10190244,0x0
100923bb fstp DWORD PTR [ebp-0x10]
100923c4 xor esi,esi
100923d2 push 0x10151c0c
100923dd call DWORD PTR ds:0x101b2700
100923ee mov ecx,DWORD PTR [ecx+0x2c]
100923f9 push 0x5
100923fb mov ecx,DWORD PTR [ecx+0x4]
10092405 push 0x1
10092407 mov eax,DWORD PTR [eax+0x28]
1009240c push 0x101496e4
10092417 call DWORD PTR ds:0x101b2700
10092449 push 0x10151ba4
10092454 call DWORD PTR ds:0x101b2700
1009248c je 0x10092849
100924a0 movss xmm0,DWORD PTR ds:0x1013f530
100924a8 mov eax,DWORD PTR [esi+0x18]
100924b0 cmp eax,0x1
100924b5 mov eax,DWORD PTR [edi+0x48]
100924b8 mov ecx,DWORD PTR [esi+0x1c]
100924bb dec eax
100924be jge 0x100924c6
100924c0 lea eax,[ecx+0x1]
100924c3 mov DWORD PTR [esi+0x1c],eax
100924c6 movss xmm1,DWORD PTR ds:0x1014b1b4
100924d8 cmp eax,0x2
100924dd call DWORD PTR ds:0x101b26e0
100924e3 fsub DWORD PTR [esi]
100924ed fstp DWORD PTR [ebp-0x8]
100924f5 divss xmm0,DWORD PTR [esi+0x4]
100924ff minss xmm1,xmm0
10092506 mulss xmm0,xmm1
1009250a cvtps2pd xmm1,xmm1
1009250d subss xmm2,xmm0
10092514 cvtsi2sd xmm0,DWORD PTR [esi+0x20]
10092519 mulsd xmm1,QWORD PTR ds:0x10143a58
10092521 mulsd xmm1,xmm0
10092525 cvtpd2ps xmm0,xmm1
1009252e cmp eax,0x3
10092537 call DWORD PTR ds:0x101b26e0
1009253f lea edi,[esi+0x8]
10092542 push 0x0
10092544 push edi
10092555 divss xmm0,DWORD PTR [esi+0x4]
1009255a minss xmm1,xmm0
10092566 mulss xmm0,DWORD PTR ds:0x10151c3c
1009256e movss xmm1,DWORD PTR [esi+0x2c]
10092573 cvttss2si eax,xmm0
1009257b cvtdq2ps xmm0,xmm0
1009257e subss xmm1,xmm0
10092582 movss DWORD PTR [esi+0x2c],xmm1
10092587 movss DWORD PTR [esi+0x10],xmm1
1009258c call DWORD PTR ds:0x101b26ec
10092592 movss xmm0,DWORD PTR [esi+0x2c]
1009259a subss xmm0,DWORD PTR ds:0x10151c3c
100925a2 comiss xmm0,DWORD PTR [esi+0x10]
100925a6 jae 0x100925cd
100925a8 cmp eax,0xfffffffe
100925ad cmp eax,0xfffffffd
100925cf mov DWORD PTR [esp],0x3f800000
100925d6 push 0x10151c24
100925db call DWORD PTR ds:0x101b2704
100925e4 xorps xmm0,xmm0
100925ea movss DWORD PTR [ebp-0x8],xmm0
100925f9 addss xmm2,DWORD PTR [esi]
100925fd subss xmm0,DWORD PTR [esi]
10092601 subss xmm2,xmm3
10092605 mulss xmm0,DWORD PTR ds:0x10142824
1009260d divss xmm2,DWORD PTR [esi+0x4]
10092612 mulss xmm2,DWORD PTR [esi+0x14]
10092621 mov eax,DWORD PTR [esi+0x18]
10092629 push DWORD PTR [esi+0x1c]
1009263b push DWORD PTR [ebp-0x14]
10092642 push ebx
10092648 mov eax,DWORD PTR [eax+0x2c]
1009265d mov eax,DWORD PTR [eax+0x10]
10092684 push 0x2
10092686 mov eax,DWORD PTR [eax+0x8]
100926ce subss xmm0,DWORD PTR [ebp-0x4]
1009270c addss xmm0,DWORD PTR [ebp-0x4]
1009271e subss xmm0,DWORD PTR [ebp-0x4]
1009275c addss xmm0,DWORD PTR [ebp-0x4]
1009276e addss xmm0,DWORD PTR [esi+0x8]
100927b1 subss xmm0,xmm1
100927b5 addss xmm1,DWORD PTR [esi+0x8]
100927d2 mov eax,DWORD PTR [eax+0xc]
100927d5 call eax
100927e0 comiss xmm0,DWORD PTR [ebp-0x8]
100927e4 jb 0x1009281a
100927e6 imul esi,DWORD PTR ds:0x10190244,0x34
100927ed mov edi,DWORD PTR [esi+ecx*1]
100927f0 imul edx,edi,0x34
100927f3 mov eax,DWORD PTR [edx+ecx*1]
100927f6 mov DWORD PTR [esi+ecx*1],eax
10092804 mov DWORD PTR [edx+eax*1],ecx
10092812 mov DWORD PTR ds:0x10190248,edi
10092818 jmp 0x10092829
10092824 mov ds:0x10190244,eax
10092831 je 0x10092849
10092843 jne 0x100924a0
10093d90 push 0x1014eda8
10093d95 call DWORD PTR ds:0x101b2644
10093da9 ucomiss xmm0,xmm1
10093dad test ah,0x44
10093db0 jnp 0x10093dc6
1001d5a7 mov ecx,0x65
1001d5b3 mov edi,0x101b2608
1001d5b8 rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
''')
for a,t in expected.items():at(a,t)
direct={0x100945b1:0x1000c900,0x100945cb:0x100b42c0,0x100923d7:0x10094580,0x10092411:0x10094580,0x1009244e:0x10094580}
for a,d in direct.items():rel(a,d)
for a,d in {0x1000c911:0x10006e40,0x1000c91f:0x100efb51,0x10093db2:0x100858a0,0x10093db7:0x10085980,0x10093dbc:0x10092850,0x10093dc1:0x10092390}.items():rel(a,d)
primary_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in primary_ranges)}==direct
# Full-body scan in addition to the selected splice checkpoints.
assert not any('0x1054504c'in t for a,t in ins.items()if 0x10092390<=a<0x10092850)
assert [a for a,t in ins.items()if '0x1054504c'in t and 0x100858a0<=a<0x10085963]==[0x1008590b]
literals={0x1015102c:'Rain error: failed to allocate memory block for fx objects!\n',0x10151c0c:'sprites/waterring.spr',0x101496e4:'sprites/wsplash_x.spr',0x10151ba4:'sprites/hi_rain.spr',0x10151c24:'ambience/drip.wav',0x1014eda8:'r_weather'}
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
for a,t in literals.items():assert string(a)==t
for a,f,v in [(0x1013f530,'f',5),(0x1014b1b4,'f',struct.unpack('<f',struct.pack('<f',.4))[0]),(0x1013ccf0,'f',1),(0x10143a58,'d',1.2),(0x10151c3c,'f',512),(0x10142824,'f',25)]:assert struct.unpack('<'+f,raw(a,struct.calcsize(f)))[0]==v
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')]
names=[]
for line in hdr.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)or re.search(r'^\s*struct\s+\w+\s*\*\s*(\w+)\s*;',line)
 if m:names.append(m[1])
for a,n in {0x101b2608:'pfnSPR_Load',0x101b2644:'pfnGetCvarFloat',0x101b26a8:'Con_Printf',0x101b26e0:'GetClientTime',0x101b26ec:'PM_PointContents',0x101b2700:'GetSpritePointer',0x101b2704:'pfnPlaySoundByNameAtLocation',0x101b2750:'pTriAPI'}.items():assert names[(a-0x101b2608)//4]==n,(hex(a),n)
tri=(R/'external/hlsdk-portable/common/triangleapi.h').read_text();names=['version']+re.findall(r'\(\s*\*\s*(\w+)\s*\)',tri)
for off,name in {4:'RenderMode',8:'Begin',12:'End',16:'Color4f',24:'TexCoord2f',32:'Vertex3f',40:'CullFace',44:'SpriteTexture'}.items():assert names[off//4]==name
# Limited float32 examples test the documented boundary, not the live engine.
import math
f32=lambda v:struct.unpack('<f',struct.pack('<f',v))[0]
def minss_upper(t):return t if math.isnan(t)or t<=1 else 1.
def type2(t,size):
 q=minss_upper(f32(t));return f32(1-f32(q)),f32(float(q)*1.2*size)
assert type2(1,10)==(0,12) and type2(1,60)==(0,72)
assert type2(-.5,10)==(1.5,-6) and type2(2,60)==(0,72)
assert math.isnan(type2(float('nan'),10)[0])
assert not (1>f32(0+1)) and type2(1,10)[0]==0
z=1000.
for wanted in [744.,488.]:z=f32(z-f32(int(f32(.5*512))));assert z==wanted
for cf,zf,expire,keep in [(0,0,True,False),(1,0,False,True),(0,1,False,False),(1,1,False,True)]:assert(not(cf or zf))==expire and bool(cf)==keep
for ah,skip in [(0x40,True),(0x00,False),(0x45,False)]:assert (((ah&0x44).bit_count()%2)==1)==skip
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==3 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all(q['module']=='client' and all((R/f).is_file()for f in q['evidence_paths'])for q in notes)
old=json.loads((P/'previous-reviews.json').read_text(encoding='utf8'))
for q in notes:
 for path in re.findall(r'^  Основание: (.+)$',old.get('client:'+q['address'],''),re.M):assert path in q['evidence_paths']
print(f'PASS FX lifecycle:1 new C/2 refined cards,6 C/7 ASM/{rows} byte rows;{len(expected)} checkpoints,5 primary/6 support calls,8 engine/8 triangle slots;full-body REA provenance,count asymmetry and float boundaries;static only')

