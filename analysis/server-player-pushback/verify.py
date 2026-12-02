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

raw,ins,rows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode('cp1251')

assert e['primary']==['100e8b40'] and not e['target_executed']
assert len(e['ranges'])==len(e['source_c'])==7
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100e8b46 xorps xmm0,xmm0
100e8b4c comiss xmm0,DWORD PTR [ebx+0x21f0]
100e8b53 jae 0x100e8c8c
100e8b5c push 0x64
100e8b5e push 0x0
100e8b63 mov DWORD PTR [esp+0x4],0x3f4ccccd
100e8b6b mov DWORD PTR [esp],0x3f800000
100e8b72 push 0x101dcc74
100e8b77 push 0x1
100e8b79 push DWORD PTR [eax+0x20c]
100e8b87 add eax,0x74
100e8b92 lea ecx,[ebp-0xc]
100e8b98 push ecx
100e8b99 mov ecx,ebx
100e8b9b call DWORD PTR [eax+0x228]
100e8ba1 cmp BYTE PTR [ebx+0x21e8],0x0
100e8ba8 jne 0x100e8bc2
100e8baa movss xmm0,DWORD PTR [ebx+0x21f0]
100e8bb2 subss xmm0,DWORD PTR ds:0x101ceb90
100e8bba movss DWORD PTR [ebx+0x21f0],xmm0
100e8bc8 mov DWORD PTR [esp+0x8],0xc1000000
100e8bd0 mov DWORD PTR [esp+0x4],0x3f800000
100e8bd8 mov DWORD PTR [esp],0x3f800000
100e8be5 lea eax,[ebp-0xc]
100e8be8 mov DWORD PTR [esp],0x42200000
100e8bf0 push 0x0
100e8bf7 mov esi,eax
100e8bfe je 0x100e8c8b
100e8c05 cmp esi,ebx
100e8c07 je 0x100e8c6b
100e8c0b mov ecx,esi
100e8c0d call DWORD PTR [eax+0x78]
100e8c10 mov edi,eax
100e8c14 je 0x100e8c6b
100e8c18 mov ecx,edi
100e8c1a call DWORD PTR [edx+0xbc]
100e8c22 je 0x100e8c6b
100e8c24 mov eax,DWORD PTR [ebx+0x4]
100e8c29 push 0x5001000
100e8c2f mov DWORD PTR [esp],0x40400000
100e8c36 mov ecx,edi
100e8c38 push eax
100e8c39 push eax
100e8c3a call DWORD PTR [edx+0x64]
100e8c3d mov eax,DWORD PTR [edi+0x4]
100e8c40 push 0x64
100e8c42 push 0x0
100e8c47 mov DWORD PTR [esp+0x4],0x3f4ccccd
100e8c4f mov DWORD PTR [esp],0x3f800000
100e8c56 push 0x101dcc8c
100e8c5b push 0x0
100e8c5d push DWORD PTR [eax+0x20c]
100e8c6c lea eax,[ebp-0xc]
100e8c6f mov DWORD PTR [esp],0x42200000
100e8c77 push esi
100e8c7d mov esi,eax
100e8c84 jne 0x100e8c05
100e8c90 ret
101186b8 je 0x101186c5
101186ba mov eax,DWORD PTR [eax+0x4]
101186bd mov eax,DWORD PTR [eax+0x20c]
101186ce movss DWORD PTR [esp],xmm0
101186d3 push DWORD PTR [ebp+0xc]
101186d6 push eax
101186d7 call DWORD PTR ds:0x10222f88
101186e4 je 0x101186fa
101186e7 call DWORD PTR ds:0x10223060
101186f2 je 0x101186fa
101186f4 mov eax,DWORD PTR [esi+0x7c]
101186f9 ret
101186fa xor eax,eax
101186fe ret
100e0201 addss xmm2,DWORD PTR [eax+0x8]
100e0206 addss xmm1,DWORD PTR [eax+0xc]
100e020b addss xmm0,DWORD PTR [eax+0x10]
100e021e movq QWORD PTR [eax],xmm2
100e0222 mov DWORD PTR [eax+0x8],ecx
100e0228 ret 0x4
10013ef0 mov eax,ecx
10013ef2 ret
10013553 xor eax,eax
10013555 cmp DWORD PTR [ecx+0x174],0x2
1001355c setne al
1001355f ret
10087da6 movsd xmm1,QWORD PTR ds:0x101a61c0
10087dae movss xmm0,DWORD PTR [eax+0xf8]
10087db6 mulss xmm0,DWORD PTR [eax+0xf4]
10087dbe mulss xmm0,DWORD PTR [eax+0xfc]
10087dc6 cvtps2pd xmm0,xmm0
10087dc9 divsd xmm1,xmm0
10087dd2 cvtps2pd xmm0,xmm0
10087dd5 mulsd xmm1,xmm0
10087dd9 mulsd xmm1,QWORD PTR ds:0x101a61b8
10087de1 cvtpd2ps xmm0,xmm1
10087ded comisd xmm0,QWORD PTR ds:0x101a1ec0
10087df5 jbe 0x10087dfe
10087df7 mov DWORD PTR [ebp+0x8],0x447a0000
10087dfe fld DWORD PTR [ebp+0x8]
10087e02 ret 0x4
100f91c5 call DWORD PTR [eax+0x20]
100f9204 movzx eax,WORD PTR ds:0x10231f44
100f9222 push 0x10
100f9224 call DWORD PTR ds:0x10223134
100f9231 ret 0xc
100f9251 subss xmm0,xmm1
100f9255 movss DWORD PTR [eax+0x280],xmm0
100f926e movss DWORD PTR [eax+0x284],xmm0
100f9287 movss DWORD PTR [eax+0x288],xmm0
100f9292 ret 0xc
''')
for a,t in expected.items():at(a,t)
calls={0x100e8b7f:0x100fc9f0,0x100e8b8b:0x10119320,0x100e8bdf:0x100f91b0,0x100e8bf2:0x101186b0,0x100e8c63:0x100fc9f0,0x100e8c78:0x101186b0}
actual={a:int(t[5:],16)for a,t in ins.items()if 0x100e8b40<=a<=0x100e8c90 and t.startswith('call 0x')};assert actual==calls
for a,d in calls.items():rel(a,d)
want={0x101ce36c:{0x78:0x10013ef0,0xbc:0x10013550,0x64:0x1008bc50},0x101a4da8:{0x78:0x10013ef0,0xbc:0x10013560,0x64:0x100f6030,0x228:0x100e01e0}}
for vp,slots in want.items():
 for off,target in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==target
assert [q['name']for q in e['rtti']]==['.?AVCGenericMonster@@','.?AVCBasePlayer@@']
for q in e['rtti']:
 col=struct.unpack('<I',raw(int(q['vptr'],16)-4,4))[0];ty=struct.unpack('<5I',raw(col,20))[3];assert string(ty+8)==q['name']
assert [q['value']for q in e['constants']]==[15,20,73728,5,1000]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['weapons/melee_swing.wav','weapons/melee_hit.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];erva=struct.unpack_from('<I',blob,nt+120)[0]
ob,nf,nn,ft,ntab,ot=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erva,40))[5:];exports={}
for i in range(nn):
 nm=string(0x10000000+struct.unpack('<I',raw(0x10000000+ntab+4*i,4))[0]);oi=struct.unpack('<H',raw(0x10000000+ot+2*i,2))[0];target=0x10000000+struct.unpack('<I',raw(0x10000000+ft+4*oi,4))[0];exports[nm]=(target,ob+oi)
assert exports['?MeleePushBack@CBasePlayer@@QAEXXZ']==(0x100e8b40,196)
assert len(e['exports'])==1
for q in e['exports']:assert exports[q['name']]==(int(q['entry'],16),q['ordinal'])
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert len(notes['functions'])==1 and notes['functions'][0]['address']=='0x100e8b40'
q=notes['functions'][0];assert all((R/f).is_file()for f in q['evidence_paths'])
prior=(P/'prior-reviews.txt').read_text(encoding='utf8');assert all(f in q['evidence_paths']for f in re.findall(r'^  Основание: (.+)$',prior,re.M))
print(f'PASS player pushback:1 refined primary+6 full support;7 C/7 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,6 primary calls,7 vslots,export196,FP/ABI/sphere continuation/class-specific alive and damage-force links verified. Static only; no runtime parity claimed.')

