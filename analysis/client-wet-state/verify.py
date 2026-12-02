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

assert e['primary']=='100af790 1006d9e0 10065ef0'.split()
assert len(e['source_c'])==4 and len(e['ranges'])==8 and not e['target_executed']
assert all('bounded'in q['scope']for q in e['source_c'])
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100af7a4 mov esi,DWORD PTR [ebp+0x8]
100af7a8 mov eax,DWORD PTR [esi+0x54]
100af7ab mov ds:0x1054506c,eax
100afaf5 call DWORD PTR ds:0x101b26d8
100afafb mov edi,eax
100afb56 lea eax,[edi+0xb48]
100afb5c push 0x0
100afb5e push eax
100afb5f call DWORD PTR ds:0x101b26ec
100afb68 cmp eax,0xfffffffd
100afb6b jne 0x100afb99
100afb6d call DWORD PTR ds:0x101b26e0
100afb73 fstp DWORD PTR ds:0x105595a0
100afb79 mov DWORD PTR ds:0x105595a4,0x41200000
100afb83 call DWORD PTR ds:0x101b26e0
100afb89 fstp DWORD PTR ds:0x105595a8
100afb8f mov DWORD PTR ds:0x105595ac,0x0
1006dbda mov DWORD PTR ds:0x105595a0,0x0
1006dbe4 mov DWORD PTR ds:0x105595a4,0x0
1006dbee mov DWORD PTR ds:0x105595a8,0x0
1006dbf8 mov DWORD PTR ds:0x105595ac,0x0
10065eff mov ebx,ecx
10065f02 mov DWORD PTR [ebp-0x8],ebx
1006747d mov edi,DWORD PTR [ebp-0x8]
100674b4 mov eax,ds:0x104cddbc
100674bc movss xmm0,DWORD PTR [eax+0xc]
100674c1 ucomiss xmm0,xmm1
100674c5 test ah,0x44
100674c8 jnp 0x10067718
100674ce call DWORD PTR ds:0x101b26d8
100674d4 xor ebx,ebx
100674d6 cmp DWORD PTR [edi+0x30],eax
100674d9 push 0x1014dd68
100674de push DWORD PTR [ebp-0xc]
100674e1 sete bl
100674ee je 0x100675ad
100674f7 push 0x1014de3c
10067514 cmp BYTE PTR ds:0x1018cb49,0x0
10067521 jne 0x10067659
10067542 jmp 0x100676d7
1006754c push 0x1014dd74
100675ad cmp DWORD PTR ds:0x10556b48,0x0
100675b4 jne 0x100675be
100675b6 test ebx,ebx
100675b8 je 0x10067645
100675c1 push 0x1014dd38
100675d1 jne 0x100675e5
100675d3 push 0x1014dd48
100675e3 je 0x10067648
100675e5 movss xmm0,DWORD PTR ds:0x105595a4
100675ed addss xmm0,DWORD PTR ds:0x105595a0
100675f5 movss DWORD PTR [ebp-0x38],xmm0
100675fa call DWORD PTR ds:0x101b26e0
10067605 fstp DWORD PTR [ebp-0x14]
10067608 comiss xmm0,DWORD PTR [ebp-0x14]
1006760c jbe 0x10067684
10067612 call DWORD PTR ds:0x101b26e0
10067618 fsub DWORD PTR ds:0x105595a0
1006761e movss xmm1,DWORD PTR ds:0x1013ccf0
10067626 fdiv DWORD PTR ds:0x105595a4
1006762c movaps xmm0,xmm1
1006762f fstp DWORD PTR [ebp-0x38]
10067632 minss xmm0,DWORD PTR [ebp-0x38]
10067637 subss xmm1,xmm0
1006763b addss xmm1,DWORD PTR ds:0x1013e3e0
10067643 jmp 0x1006768c
10067684 movss xmm1,DWORD PTR ds:0x1013ccf0
1006768c movsx eax,WORD PTR [esi+0x2]
10067693 movss xmm0,DWORD PTR ds:0x1018fe88
1006769b lea ecx,[eax+eax*2]
1006769e movss DWORD PTR [esp+0xc],xmm0
100676a4 mov eax,ds:0x104ce4ac
100676a9 movss xmm0,DWORD PTR [eax+ecx*4+0x8]
100676af divss xmm0,xmm1
100676b9 movss xmm0,DWORD PTR [eax+ecx*4+0x4]
100676bf divss xmm0,xmm1
100676c9 movss xmm0,DWORD PTR [eax+ecx*4]
100676ce divss xmm0,xmm1
100676d7 call DWORD PTR ds:0x101be664
10073616 movss xmm0,DWORD PTR ds:0x105595a4
1007361e addss xmm0,DWORD PTR ds:0x105595a0
1007363d comiss xmm0,DWORD PTR [ebp-0x8]
10073641 jbe 0x10073700
10073647 cmp DWORD PTR ds:0x1054506c,0x3
1007364e jge 0x10073700
10073654 call DWORD PTR ds:0x101b26d4
1007365c je 0x10073700
10073670 comiss xmm0,DWORD PTR ds:0x105595a8
10073677 jbe 0x10073700
1007367d inc DWORD PTR ds:0x105595ac
10073684 mov DWORD PTR [esp],0x3f800000
1007368b call DWORD PTR ds:0x101b26d4
10073696 mov ecx,DWORD PTR [eax+0xb48]
1007369e mov ecx,DWORD PTR [eax+0xb4c]
100736a7 mov eax,DWORD PTR [eax+0xb50]
100736bb movd xmm0,DWORD PTR ds:0x105595ac
100736c6 cvtdq2pd xmm0,xmm0
100736ca mov DWORD PTR [esp+0x4],0x3e800000
100736d2 mov DWORD PTR [esp],0x3dcccccd
100736dc mulsd xmm0,QWORD PTR ds:0x1013ee40
100736e4 addsd xmm0,QWORD PTR [ebp-0xc]
100736ee call DWORD PTR ds:0x101b2714
100736f4 fadd QWORD PTR [ebp-0xc]
100736fa fstp DWORD PTR ds:0x105595a8
1001d5a7 mov ecx,0x65
1001d5b3 mov edi,0x101b2608
1001d5b8 rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
''')
for a,t in expected.items():at(a,t)
for a,d in {0x1006dcd3:0x100860e0,0x100736b0:0x10085600,0x100674e4:0x100d3cf0,0x100674fd:0x100d3cf0,0x10067561:0x100d3cf0,0x100675c7:0x100d3cf0,0x100675d9:0x100d3cf0}.items():rel(a,d)
# The viewmodel pointer is not replaced before the point-contents origin is formed.
assert not any(re.match(r'(?:mov|lea|pop) edi\b',t)for a,t in ins.items()if 0x100afafd<=a<0x100afb56)
lits={0x1014dd38:'sleeve',0x1014dd48:'glove',0x1014dd68:'fullbright',0x1014de3c:'fullbright_mess',0x1014dd74:'corona_'}
for a,t in lits.items():assert string(a)==t
assert {int(q['address'],16):q['value']for q in e['literals']}==lits
for a,f,v in [(0x1013ccf0,'f',1.),(0x1013e3e0,'f',2.),(0x1013ee40,'d',.05)]:assert struct.unpack('<'+f,raw(a,struct.calcsize(f)))[0]==v
assert struct.unpack('<f',struct.pack('<I',0x41200000))[0]==10.
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')];names=[m[1]for line in hdr.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,n in {0x101b26d4:'GetLocalPlayer',0x101b26d8:'GetViewModel',0x101b26ec:'PM_PointContents',0x101b26e0:'GetClientTime',0x101b2714:'pfnRandomFloat'}.items():assert names[(a-0x101b2608)//4]==n
ref=(R/'external/hlsdk-portable/common/ref_params.h').read_text();ref=ref[ref.index('typedef struct ref_params_s'):ref.index('vec3_t\t\tsimvel')]
fields=re.findall(r'^\s*(vec3_t|float|int)\s+(\w+)\s*;',ref,re.M)
assert fields[-1]==('int','waterlevel') and sum(12 if ty=='vec3_t' else 4 for ty,name in fields[:-1])==0x54
gl=json.loads((R/'analysis/graphics/native-gl-dispatch-map.json').read_text());assert any(q['api']=='glColor4f'and q.get('global_if_manager_101be5f8')=='0x101be664'for q in gl['entries'])
# Limited arithmetic witnesses for the documented original discontinuity.
import math
f32=lambda v:struct.unpack('<f',struct.pack('<f',v))[0]
def divisor(first,second,start=0.,duration=10.):
 if not f32(start+duration)>f32(first):return 1.
 t=f32((second-start)/duration);q=t if math.isnan(t)or t<=1. else 1.
 return f32(f32(1.-q)+2.)
assert divisor(0,0)==3. and divisor(5,5)==2.5 and divisor(10,10)==1.
assert 2.<divisor(9.99,9.99)<2.01 and divisor(9.99,10.01)==2.
assert divisor(-5,-5)==3.5 and divisor(float('nan'),0)==1.
assert math.isnan(divisor(0,float('nan')))
for ah,skip in [(0x40,True),(0,False),(0x45,False)]:assert (((ah&0x44).bit_count()%2)==1)==skip
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];old=json.loads((P/'previous-reviews.json').read_text(encoding='utf8'))
assert {q['address'][2:]for q in notes}==set(e['primary']) and len(notes)==3
for q in notes:
 k='client:'+q['address'];b=old[k]
 assert all(d in q['details_ru']for d in re.findall(r'^  Разбор: (.+)$',b,re.M))
 assert all(f in q['evidence_paths']for f in re.findall(r'^  Основание: (.+)$',b,re.M))
 assert all((R/f).is_file()for f in q['evidence_paths'])
print(f'PASS wet links:0 new/3 scoped refinements,4 C/8 ASM/{rows} byte rows,{len(expected)} checkpoints,7 direct calls,5 API slots;wet trigger/reset/ABI/RGB deadline boundaries;no full-body closure')

