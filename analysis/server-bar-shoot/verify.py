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





assert e['primary']=='10021900 10021960 10021970 10021980 100219b0 10021a30 10021b70'.split()
assert not e['target_executed'] and len(e['source_c'])==11 and len(e['ranges'])==12
assert e['native_support_only']==['1016f5ec']
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec("""
10021904 mov esi,DWORD PTR [ebp+0x8]
1002190a test esi,esi
1002190c jne 0x10021921
1002190e call DWORD PTR ds:0x10222f9c
10021916 je 0x1002191e
10021918 lea esi,[eax+0x80]
10021921 mov ecx,DWORD PTR [esi+0x20c]
10021929 je 0x10021932
1002192b mov eax,DWORD PTR [ecx+0x7c]
10021930 jne 0x10021959
10021932 push 0xec
10021937 push ecx
10021938 call DWORD PTR ds:0x10223044
1002193e add esp,0x8
10021946 je 0x10021954
10021948 mov DWORD PTR [eax],0x101aa498
1002194e mov DWORD PTR [eax+0x4],esi
10021953 ret
10021954 xor eax,eax
10021956 mov DWORD PTR [eax+0x4],esi
1002195b ret
10021960 xor eax,eax
10021962 ret
10021970 mov ecx,DWORD PTR [ecx+0x14]
10021973 test ecx,ecx
10021975 je 0x1002197c
10021979 call DWORD PTR [eax+0x40]
1002197c xor eax,eax
1002197e ret
10021981 xor esi,esi
10021983 push DWORD PTR [esi+0x10211fa4]
10021989 call 0x10116a30
1002198e add esi,0x4
10021991 add esp,0x4
10021994 cmp esi,0x18
10021997 jb 0x10021983
10021999 push 0x101aa5b4
1002199e call 0x10116a30
100219a7 ret
100219b1 mov esi,ecx
100219b5 call DWORD PTR [eax+0x30]
100219bb mov DWORD PTR [eax+0x170],0x3f800000
100219c8 mov DWORD PTR [eax+0x10c],0x4
100219d5 mov DWORD PTR [eax+0x108],0x7
100219df mov eax,ds:0x10223188
100219e7 mov eax,DWORD PTR [eax]
100219e9 mov DWORD PTR [ecx+0x1b8],eax
100219f2 mov DWORD PTR [eax+0x168],0xbf800000
10021a04 mov ecx,DWORD PTR [edx+0xb8]
10021a0a add ecx,DWORD PTR [eax+0x98]
10021a10 push ecx
10021a11 push DWORD PTR [edx+0x20c]
10021a17 call DWORD PTR ds:0x10222f50
10021a21 ret
10021a39 mov edi,DWORD PTR [ebp+0x1c]
10021a3c mov ebx,ecx
10021a3e add edi,0x14
10021a41 push edi
10021a42 call 0x1011a290
10021a47 push 0x0
10021a49 call DWORD PTR ds:0x1022305c
10021a4f push 0xa
10021a51 push 0xfffffff6
10021a53 mov esi,eax
10021a55 call DWORD PTR ds:0x102230b0
10021a5b add esp,0x10
10021a5e add eax,0x64
10021a61 push eax
10021a62 push 0x0
10021a67 mov DWORD PTR [esp+0x4],0x0
10021a6f mov DWORD PTR [esp],0x3fc00000
10021a76 push 0x101aa5b4
10021a7b push edi
10021a7c push esi
10021a7d call 0x101182b0
10021a82 mov eax,ds:0x10223188
10021a8a mov ecx,DWORD PTR [ebx+0x4]
10021a8d movss xmm0,DWORD PTR [eax]
10021a91 comiss xmm0,DWORD PTR [ecx+0x1b8]
10021a98 jbe 0x10021b63
10021aa0 push 0x5
10021aa2 push 0x0
10021aa4 call DWORD PTR ds:0x102230b0
10021aaa mov ecx,DWORD PTR [ebx+0x4]
10021aad mov esi,eax
10021ab2 movd xmm0,esi
10021ab6 cvtdq2ps xmm0,xmm0
10021ab9 ucomiss xmm0,DWORD PTR [ecx+0x168]
10021ac1 test ah,0x44
10021ac4 jnp 0x10021aa0
10021ac6 movss DWORD PTR [ecx+0x168],xmm0
10021ad1 mov ecx,DWORD PTR [eax+0x1d8]
10021ad9 je 0x10021b63
10021ae4 mov eax,DWORD PTR [eax+0x98]
10021aea add eax,ecx
10021aec push eax
10021aed push 0x0
10021aef call 0x10118590
10021af4 mov edi,eax
10021af9 test edi,edi
10021afb je 0x10021b63
10021afd push DWORD PTR [esi*4+0x10211f8c]
10021b04 call 0x1016f5ec
10021b09 mov eax,ds:0x10223188
10021b11 movss xmm0,DWORD PTR [eax]
10021b15 mov eax,DWORD PTR [ebx+0x4]
10021b18 cvtps2pd xmm0,xmm0
10021b1b push 0x64
10021b1d push 0x0
10021b22 movsd QWORD PTR [ebp-0x8],xmm0
10021b27 fadd QWORD PTR [ebp-0x8]
10021b2a mov DWORD PTR [esp+0x4],0x3f4ccccd
10021b32 mov DWORD PTR [esp],0x3f800000
10021b39 fstp DWORD PTR [ebp+0x1c]
10021b3c movss xmm0,DWORD PTR [ebp+0x1c]
10021b41 movss DWORD PTR [eax+0x1b8],xmm0
10021b49 push DWORD PTR [esi*4+0x10211fa4]
10021b50 mov eax,DWORD PTR [edi+0x4]
10021b53 push 0x2
10021b55 push DWORD PTR [eax+0x20c]
10021b5b call 0x100fc9f0
10021b69 ret 0x1c
10021b70 jmp 0x10021900
10116a34 jmp DWORD PTR ds:0x10222f4c
1011a294 mov esi,DWORD PTR [ebp+0x8]
1011a297 push 0x0
1011a299 push esi
1011a29a push 0x17
1011a29c push 0x4
1011a29e call DWORD PTR ds:0x10223000
1011a2a4 push 0x9
1011a2a6 call DWORD PTR ds:0x10223008
1011a2ac movss xmm0,DWORD PTR [esi]
1011a2b8 call DWORD PTR ds:0x1022301c
1011a2be movss xmm0,DWORD PTR [esi+0x4]
1011a2c8 call DWORD PTR ds:0x1022301c
1011a2ce movss xmm0,DWORD PTR [esi+0x8]
1011a2d8 call DWORD PTR ds:0x1022301c
1011a2e3 jmp DWORD PTR ds:0x10223004
10118599 call 0x10118980
101185a1 test eax,eax
101185a3 jne 0x101185b8
101185a8 push 0x101e54bc
101185b0 call 0x10118480
101185b9 ret
101182cc movss xmm0,DWORD PTR [edi]
101182d0 movss DWORD PTR [ebp-0x30],xmm0
101182d5 movss xmm0,DWORD PTR [edi+0x4]
101182da movss DWORD PTR [ebp-0x2c],xmm0
101182df movss xmm0,DWORD PTR [edi+0x8]
101182e4 movss DWORD PTR [ebp-0x28],xmm0
101182eb je 0x1011834e
101182ed cmp BYTE PTR [esi],0x21
101182f0 jne 0x1011834e
101182f7 call 0x100fe300
10118301 js 0x10118333
1011832a call DWORD PTR ds:0x10222fc0
10118335 call 0x1011a220
10118372 call DWORD PTR ds:0x10222fc0
1016f5f1 push 0x0
1016f5f3 push DWORD PTR [ebp+0x8]
1016f5f6 call 0x1016da44
1016f5fb pop ecx
1016f5fc pop ecx
1016f5fd pop ebp
1016f5fe ret
""")
for a,t in expected.items():at(a,t)
direct={a:int(t.split()[1],16)for a,t in expected.items() if re.fullmatch(r'call 0x[0-9a-f]+',t)}
for a,d in direct.items():rel(a,d)
rel(0x10021b70,0x10021900,0xe9)
prim_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
actual={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in prim_ranges)}
assert actual=={a:d for a,d in direct.items()if any(lo<=a<hi for lo,hi in prim_ranges)}
assert set(actual.values())=={0x10116a30,0x1011a290,0x101182b0,0x10118590,0x1016f5ec,0x100fc9f0}
tablevalues=[]
for t in e['tables']:
 a=int(t['address'],16);assert len(t['entries'])==6
 vals=[]
 for i,x in enumerate(t['entries']):
  ptr=struct.unpack('<I',raw(a+4*i,4))[0]
  assert ptr==int(x['address'],16) and string(ptr)==x['value'];vals.append(x['value'])
 tablevalues.append(vals)
assert tablevalues[0]==['4.5','4.0','2.5','2.0','2.5','3.0']
assert tablevalues[1]==['doc_ai/'+x+'.wav'for x in ['be_careful_dont_make_me_angry','dont_make_me_angry','simon_stop','stop','stop_doing_that','what_u_doin']]
assert e['rtti'][0]['name']=='.?AVCBarShoot@@'
assert string(0x101aa5b4)=='doc_ai/bar_ricochet.wav' and string(0x101e54bc)=='targetname'
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,fl=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert (ty,off,n,fl,string(nm))==(f['type_id'],int(f['offset'],16),f['count'],f['flags'],f['name'])
  fields[f['name']]=off
assert fields=={'model':0xb8,'solid':0x10c,'movetype':0x108,'frags':0x168,'takedamage':0x170,'teleport_time':0x1b8,'message':0x1d8,'m_pMoveWith':0x14}
slots={int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}
assert slots=={0x2c:0x100219b0,0x30:0x10021980,0x34:0x101023c0,0x38:0x10102ac0,0x3c:0x10102850,0x40:0x10021970,0x50:0x10021960,0x60:0x10021a30}
for off,d in slots.items():assert struct.unpack('<I',raw(0x101aa498+off,4))[0]==d
assert e['exports']==[{'name':'cof_barshoot','entry':'0x10021b70','ordinal':409}]
# Decode export arrays independently from the original PE rather than trusting labels.
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0]
erv=struct.unpack_from('<I',blob,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erv,40))
ob,nf,nn,funcs,names,ords=ex[5:];found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+4*oi,4))[0]
 if fr==0x21b70:found.append((string(0x10000000+nr),ob+oi))
assert found==[('cof_barshoot',409)]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert [n['address'][2:]for n in notes]==e['primary']
for n in notes:assert all((R/p).is_file()for p in n['evidence_paths'])
print(f'PASS CBarShoot:7 new full bodies;11 C/12 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(actual)} primary direct calls,8 vslots,12 table pointers,8 native fields,export409 and 19-byte parser wrapper. Engine/CRT/runtime equivalence remains bounded.')
