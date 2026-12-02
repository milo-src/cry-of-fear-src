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

assert e['primary']=='1008cee0 100af790 10065ef0'.split()
assert len(e['source_c'])==7 and len(e['ranges'])==11 and not e['target_executed']
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1008cef5 mov edi,ecx
1008cefd call DWORD PTR ds:0x105457c8
1008cf03 mov DWORD PTR [edi+0x30],eax
1008d8cc mov eax,ds:0x10542bbc
1008d8d1 test eax,eax
1008d8d3 je 0x1008d912
1008d8d5 mov ecx,DWORD PTR [edi+0x30]
1008d8d8 cmp ecx,eax
1008d8da jne 0x1008d912
1008d8dc movss xmm0,DWORD PTR [ecx+0xb60]
1008d8e4 movss DWORD PTR ds:0x105458d0,xmm0
1008d8ec mov eax,DWORD PTR [edi+0x30]
1008d8ef movss xmm0,DWORD PTR [eax+0xb64]
1008d8f7 movss DWORD PTR ds:0x105458d4,xmm0
1008d8ff mov eax,DWORD PTR [edi+0x30]
1008d902 movss xmm0,DWORD PTR [eax+0xb68]
1008d90a movss DWORD PTR ds:0x105458d8,xmm0
100af7a4 mov esi,DWORD PTR [ebp+0x8]
100afd93 cmp DWORD PTR ds:0x10542bbc,0x0
100afd9a je 0x100afe22
100afda0 movss xmm2,DWORD PTR ds:0x105458d0
100afdab ucomiss xmm2,xmm1
100afdaf test ah,0x44
100afdb2 jp 0x100afdd6
100afdb4 movss xmm0,DWORD PTR ds:0x105458d4
100afdbc ucomiss xmm0,xmm1
100afdc0 test ah,0x44
100afdc3 jp 0x100afdd6
100afdc5 movss xmm0,DWORD PTR ds:0x105458d8
100afdcd ucomiss xmm0,xmm1
100afdd1 test ah,0x44
100afdd4 jnp 0x100afe22
100afdd6 movss DWORD PTR [esi],xmm2
100afdda lea ecx,[esi+0xc]
100afddd movss xmm0,DWORD PTR ds:0x105458d4
100afde5 movss DWORD PTR [esi+0x4],xmm0
100afdea movss xmm0,DWORD PTR ds:0x105458d8
100afdf2 movss DWORD PTR [esi+0x8],xmm0
100afdf7 mov eax,ds:0x10542bbc
100afdfc mov eax,DWORD PTR [eax+0x2cc]
100afe02 mov DWORD PTR [ecx],eax
100afe04 mov eax,ds:0x10542bbc
100afe09 mov eax,DWORD PTR [eax+0x2d0]
100afe0f mov DWORD PTR [esi+0x10],eax
100afe12 mov eax,ds:0x10542bbc
100afe17 mov eax,DWORD PTR [eax+0x2d4]
100afe1d mov DWORD PTR [esi+0x14],eax
100afe20 jmp 0x100afe25
100afe25 cmp DWORD PTR ds:0x10542bc0,0x0
100afe2c je 0x100afe93
100afe2e cmp BYTE PTR ds:0x10542bb3,0x0
100afe35 je 0x100afe93
100afe37 cmp BYTE PTR ds:0x104ce4a3,0x0
100afe3e jne 0x100afe9c
100afe52 movss DWORD PTR [esi],xmm0
100afe78 movss DWORD PTR [ecx],xmm0
100afe93 cmp BYTE PTR ds:0x104ce4a3,0x0
100afe9a je 0x100afeea
100afea4 addss xmm0,DWORD PTR [ecx]
100afeb4 addss xmm0,DWORD PTR [esi+0x10]
100afec6 addss xmm0,DWORD PTR [esi+0x14]
1006dc20 mov DWORD PTR ds:0x10542bbc,0x0
10065ef6 cmp DWORD PTR ds:0x10542bb4,0x0
10065eff mov ebx,ecx
10065f05 jne 0x1006783a
10065f0f call DWORD PTR ds:0x101b2698
10065f1e cmp eax,edx
10065f20 cmovg ecx,edx
10065f26 call DWORD PTR ds:0x101b26d8
10065f2c mov edx,DWORD PTR [ebx+0x30]
10065f31 cmp edx,eax
10065f33 sete cl
10065f36 jne 0x10065f5f
10065f38 cmp DWORD PTR ds:0x10542bbc,0x0
10065f3f jne 0x1006783a
10065f45 cmp DWORD PTR ds:0x10542bc0,0x0
10065f4c jne 0x1006783a
10065f52 cmp DWORD PTR ds:0x105436d8,0x0
10065f59 jne 0x1006783a
10065f63 cmp DWORD PTR ds:0x1054506c,0x3
10065f6a jl 0x10065f82
10065f6c mov eax,ds:0x1018d578
10065f73 je 0x10065f82
10065f75 cmp DWORD PTR [eax+0x9c],0x11
10065f7c jne 0x1006783a
10065f82 cmp DWORD PTR [edx+0x304],0x5c
10065f89 jne 0x100661eb
10065f94 test al,al
10065f96 jne 0x100661eb
10065f9c cmp DWORD PTR ds:0x10542bc0,0x0
10065fa3 jne 0x100661eb
10065fa9 call DWORD PTR ds:0x101b2730
10065faf mov ecx,DWORD PTR ds:0x105433e4
10065fba movss xmm0,DWORD PTR [ecx+0xc]
10065fbf ucomiss xmm0,xmm1
10065fc3 test ah,0x44
10065fc6 jp 0x10066056
10065fce je 0x100661eb
10066050 je 0x100661eb
10066056 call DWORD PTR ds:0x101b26d4
10066060 je 0x100661eb
10066066 cmp DWORD PTR ds:0x10542bbc,0x0
1006606d mov eax,DWORD PTR [ebx+0x30]
10066070 je 0x100660a6
10066072 movss xmm0,DWORD PTR ds:0x105458d0
1006607a subss xmm0,DWORD PTR [eax+0xb48]
10066087 movss xmm0,DWORD PTR ds:0x105458d4
1006608f subss xmm0,DWORD PTR [eax+0xb4c]
1006609c movss xmm0,DWORD PTR ds:0x105458d8
100660a4 jmp 0x10066116
100660a6 mov ecx,DWORD PTR ds:0x105436d8
100660ae je 0x100660e4
100660b0 movss xmm0,DWORD PTR [ecx+0xb48]
100660c5 movss xmm0,DWORD PTR [ecx+0xb4c]
100660da movss xmm0,DWORD PTR [ecx+0xb50]
100660e2 jmp 0x10066116
100660e4 movss xmm0,DWORD PTR [edx+0xb48]
100660f9 movss xmm0,DWORD PTR [edx+0xb4c]
1006610e movss xmm0,DWORD PTR [edx+0xb50]
10066116 subss xmm0,DWORD PTR [eax+0xb50]
10066125 je 0x100661ca
100661a7 je 0x100661ca
100661bd comiss xmm0,DWORD PTR ds:0x1014de98
100661c4 ja 0x1006783a
100661de comiss xmm0,DWORD PTR ds:0x1014de9c
100661e5 ja 0x1006783a
10067840 ret
10072710 call DWORD PTR ds:0x101b26d4
10072718 je 0x10072736
1007271a cmp DWORD PTR ds:0x1018d280,0x0
10072721 je 0x10072736
10072723 call DWORD PTR ds:0x101b26d4
10072729 mov ecx,DWORD PTR ds:0x1018d280
1007272f cmp ecx,DWORD PTR [eax]
10072731 je 0x10072736
10072733 mov al,0x1
10072735 ret
10072736 xor al,al
10072738 ret
1007a211 push 0x1
1007a213 push 0x1013c8d8
1007a218 push 0x1014fd80
1007a222 call DWORD PTR ds:0x101b2640
1007a234 mov ds:0x105433e4,eax
1001d5a7 mov ecx,0x65
1001d5b3 mov edi,0x101b2608
1001d5b8 rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1009452a mulss xmm2,xmm2
1009452e mulss xmm0,xmm0
10094532 addss xmm2,DWORD PTR ds:0x1013ccec
1009453a mulss xmm1,xmm1
1009453e addss xmm2,xmm0
10094542 addss xmm2,xmm1
10094549 cvtps2pd xmm0,xmm2
10094550 ja 0x10094568
10094552 sqrtsd xmm0,xmm0
10094556 cvtsd2ss xmm0,xmm0
10094560 fld DWORD PTR [esp+0x4]
10094567 ret
1009457e ret
''')
for a,t in expected.items():at(a,t)
direct={0x10065f8f:0x10072710,0x100661ad:0x10094510,0x100661ce:0x10094510,0x10094568:0x100f84f0,0x1001d5d0:0x1004dfd0}
for a in [0x10065fda,0x10065fec,0x10065ffe,0x10066010,0x10066022,0x10066034,0x10066046,0x10066131,0x10066143,0x10066155,0x10066167,0x10066179,0x1006618b,0x1006619d]:direct[a]=0x100d3cf0
for a,d in direct.items():rel(a,d)
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)}==direct
maps=[0x1014dc14,0x1014dc24,0x1014dc2c,0x1014dc34,0x1014dc3c,0x1014dc44,0x1014dc4c]
assert [string(a)for a in maps]==['college1dark']+['forest'+str(n)for n in range(1,7)]
for lo,hi in [(0x10065fd4,0x10066056),(0x1006612b,0x100661a9)]:
 assert [int(t.split()[1],16)for a,t in ins.items()if lo<=a<hi and t.startswith('push 0x')]==maps
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert string(0x1014fd80)=='cl_propdistance' and string(0x1013c8d8)=='0'
assert [struct.unpack('<f',raw(a,4))[0]for a in [0x1014de98,0x1014de9c,0x1013ccec]]==[800.,1000.,0.]
# This native interval contains no zero-vector validation before consuming the cache.
assert not any(t.startswith(('ucomiss','comiss'))for a,t in ins.items()if 0x10066066<=a<0x10066123)
# Scope-limited absence: the selected reset does not write cached attachment globals.
assert raw(0x1006dc20,10)==bytes.fromhex('c705bc2b541000000000')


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

assert ce['curstate']+es['angles']==0x2cc and ce['curstate']+es['renderfx']==0x304
assert ce['origin']==0xb48 and ce['angles']==0xb54
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')]
names=[m[1]for line in hdr.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,n in {0x101b2640:'pfnRegisterVariable',0x101b2698:'GetMaxClients',0x101b26d4:'GetLocalPlayer',0x101b26d8:'GetViewModel',0x101b2730:'pfnGetLevelName',0x101b2694:'SetViewAngles'}.items():assert names[(a-0x101b2608)//4]==n,(hex(a),n)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];old=json.loads((P/'previous-reviews.json').read_text(encoding='utf8'))
assert len(notes)==3 and {r['address'][2:]for r in notes}==set(e['primary'])
for row in notes:
 k='client:'+row['address'];assert all(x in row['details_ru']for x in re.findall(r'^  Разбор: (.+)$',old[k],re.M))
 assert all((R/f).is_file()for f in row['evidence_paths'])
print(f'PASS boat-view:0 new/3 bounded refinements;7 C/11 ASM/{rows} byte rows,{len(expected)} checkpoints,{len(direct)} direct calls,6 API slots;SDK32 layout;native-only predicate;static only')
