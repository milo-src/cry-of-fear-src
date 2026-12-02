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




assert e['primary']==['100e9eb0','100ead70'] and not e['target_executed']
assert len(e['source_c'])==4 and len(e['ranges'])==8
assert e['source_c'][-1]['scope'].startswith('scoped refinement:')
assert len(e['bounded_primary'])==5
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec("""
100ead8c mov edi,ecx
100e9eb1 mov esi,ecx
100e9eb6 cmp DWORD PTR [eax+0x1c4],0x3
100e9ebd jge 0x100e9f55
100e9ecb je 0x100e9ee9
100e9ecf call DWORD PTR [eax+0x20]
100e9ed4 je 0x100e9ee9
100e9ed6 push 0x9
100e9ed8 push 0x0
100e9eda call DWORD PTR ds:0x102230b0
100e9ee0 mov ecx,DWORD PTR [eax*4+0x10217f08]
100e9eec movss xmm0,DWORD PTR [eax+0x268]
100e9ef4 ucomiss xmm0,DWORD PTR ds:0x101a1370
100e9efc test ah,0x44
100e9eff jnp 0x100e9f14
100e9f01 push 0x7
100e9f03 push 0x0
100e9f0b mov ecx,DWORD PTR [eax*4+0x10217f6c]
100e9f14 push 0xf
100e9f16 push 0x0
100e9f1e mov ecx,DWORD PTR [eax*4+0x10217e78]
100e9f25 mov eax,DWORD PTR [esi+0x4]
100e9f2b mov eax,DWORD PTR [eax+0x20c]
100e9f31 push 0x64
100e9f33 push 0x0
100e9f38 mov DWORD PTR [esp+0x4],0x3f4ccccd
100e9f40 mov DWORD PTR [esp],0x3f800000
100e9f47 push ecx
100e9f48 push 0x2
100e9f4b call 0x100fc9f0
100e9f54 ret
100e9f55 cmp BYTE PTR [esi+0x5a8],0x0
100e9f5c jne 0x100e9fec
100e9f62 push 0x2
100e9f64 push 0x0
100e9f66 mov BYTE PTR [esi+0x5a8],0x1
100e9f6d call DWORD PTR ds:0x102230b0
100e9f76 sub eax,0x0
100e9f79 je 0x100e9fbe
100e9f7b sub eax,0x1
100e9f7e je 0x100e9fa1
100e9f80 sub eax,0x1
100e9f83 jne 0x100e9fec
100e9f87 push eax
100e9f9a push 0x101a8f08
100e9fb7 push 0x101a8ee4
100e9fd4 push 0x101a8ec0
100e9fd9 mov eax,DWORD PTR [esi+0x4]
100e9fdc push 0x2
100e9fde push DWORD PTR [eax+0x20c]
100e9fe4 call 0x100fc9f0
100e9fed ret
100ebe0c cmp BYTE PTR [edi+0x50c],0x0
100ebe13 movss xmm1,DWORD PTR ds:0x101a1380
100ebe1b je 0x100ebed0
100ebe24 movss xmm0,DWORD PTR [eax+0x260]
100ebe2c ucomiss xmm0,xmm1
100ebe30 test ah,0x44
100ebe33 jnp 0x100ebed0
100ebe39 push 0x101db3e8
100ebe40 call 0x1000e9b0
100ebe49 cmp esi,0xffffffff
100ebe4c cmove esi,eax
100ebe52 cmp DWORD PTR [eax+0x12c],esi
100ebe5a cmp DWORD PTR [edi+0xfc],0x0
100ebe63 mov DWORD PTR [eax+0x134],0x0
100ebe70 mov DWORD PTR [eax+0x130],0x0
100ebe7d push esi
100ebe7e push DWORD PTR [eax+0x20c]
100ebe84 call DWORD PTR ds:0x10223070
100ebe8a add esp,0x4
100ebe8d push eax
100ebe8e call 0x1000f390
100ebe98 add esp,0x8
100ebe9b fadd DWORD PTR [eax]
100ebea0 fstp DWORD PTR [edi+0x4f4]
100ebeae mov DWORD PTR [eax+0x12c],esi
100ebec3 call 0x1000e9e0
100ebedd ucomiss xmm0,xmm1
100ebee4 jp 0x100ebf9f
100ebeea cmp BYTE PTR [edi+0x500],0x0
100ebef1 jne 0x100ebf9f
100ebf00 comiss xmm0,DWORD PTR [edi+0x4f4]
100ebf07 jbe 0x100ebf9f
100ebf0d push 0x101db1f0
100ebf14 call 0x1000e9b0
100ebf1d cmp esi,0xffffffff
100ebf20 cmove esi,eax
100ebf44 mov DWORD PTR [eax+0x130],0x0
100ebf51 push esi
100ebf58 call DWORD PTR ds:0x10223070
100ebf62 call 0x1000f390
100ebf72 fadd DWORD PTR [eax]
100ebf74 fstp DWORD PTR [edi+0x4f4]
100ebf97 call 0x1000e9e0
100ebf9f cmp BYTE PTR [edi+0x50c],0x0
100ebfa6 xorps xmm3,xmm3
100ebfa9 je 0x100ec218
100ebfaf test DWORD PTR [ecx+0x1a8],0x200
100ebfb9 je 0x100ec218
100ebfc7 ucomiss xmm0,xmm3
100ebfce jp 0x100ec218
100ebfd4 push 0x5a
100ebfd6 push 0x0
100ebfdb mov DWORD PTR [esp+0x4],0x3f4ccccd
100ebfe3 mov DWORD PTR [esp],0x3f800000
100ebfea push 0x101bc1fc
100ebfef push 0x0
100ebff7 call 0x100fc9f0
100ec001 push 0x101db3f4
100ec006 call 0x1000e9b0
100ec00f cmp esi,0xffffffff
100ec012 cmove esi,eax
100ec036 mov DWORD PTR [eax+0x130],0x0
100ec043 push esi
100ec04a call DWORD PTR ds:0x10223070
100ec054 call 0x1000f390
100ec061 fadd DWORD PTR [eax]
100ec066 fstp DWORD PTR [edi+0x4f4]
100ec089 call 0x1000e9e0
100ec096 movss xmm1,DWORD PTR ds:0x101a1dd8
100ec09e mulss xmm0,xmm1
100ec0af mulss xmm0,xmm1
100ec0c0 mulss xmm0,xmm1
100ec0d1 je 0x100ec0f1
100ec0d5 mov eax,DWORD PTR [eax+0x20]
100ec0dc je 0x100ec0f1
100ec0e7 addss xmm0,DWORD PTR ds:0x101a1ea0
100ec0fa addss xmm0,DWORD PTR ds:0x101a9724
100ec102 movss DWORD PTR [edi+0x1ecc],xmm0
100ec10d mov BYTE PTR [edi+0x1ed0],0x1
100ec114 mov DWORD PTR [eax+0x260],0x40000000
100ec129 push DWORD PTR ds:0x102265b4
100ec12f push 0x1
100ec131 call DWORD PTR ds:0x10223000
100ec137 push 0x1
100ec139 call DWORD PTR ds:0x10223008
100ec13f push 0xc
100ec141 push 0x6
100ec143 call DWORD PTR ds:0x102230b0
100ec14a call DWORD PTR ds:0x10223008
100ec153 call DWORD PTR ds:0x10223004
100ec159 push 0x0
100ec15b push 0x64
100ec15f call 0x100f3d90
100ec164 push 0x23
100ec166 push 0xffffffdd
100ec168 call DWORD PTR ds:0x102230b0
100ec175 cvtdq2ps xmm0,xmm0
100ec178 movss DWORD PTR [esp],xmm0
100ec17d push 0x23
100ec17f push 0xffffffdd
100ec181 call DWORD PTR ds:0x102230b0
100ec18d cvtdq2ps xmm0,xmm0
100ec190 movss DWORD PTR [esp+0x4],xmm0
100ec196 mov DWORD PTR [esp],0xc1f00000
100ec19d call 0x100f91b0
100ec1a4 call 0x100e9eb0
100ec1ac and DWORD PTR [eax+0x1a8],0xfffbffff
100ec1b9 mov cl,BYTE PTR [edi+0x1ec8]
100ec1bf test DWORD PTR [eax+0x1a8],0x80000
100ec1cf movss xmm0,DWORD PTR ds:0x102268b0
100ec1dd movss xmm0,DWORD PTR ds:0x102268b4
100ec1e7 movss xmm0,DWORD PTR ds:0x102268bc
100ec1ef movss DWORD PTR [eax+0x214],xmm0
100ec205 comiss xmm0,DWORD PTR [eax+0x214]
100ec20c jbe 0x100ec218
100ec20e mov DWORD PTR [eax+0x214],0x41f00000
100ec64e mov eax,ecx
100ec685 call 0x100fc9f0
100ec68a mov eax,DWORD PTR [edi+0x4]
100ec690 cmp BYTE PTR [edi+0x5a8],0x0
100ec697 je 0x100ec6a9
100ec699 cmp DWORD PTR [eax+0x1c4],0x3
100ec6a0 jge 0x100ec6a9
100ec6a2 mov BYTE PTR [edi+0x5a8],0x0
100edfb4 cmp BYTE PTR [edi+0x1ef9],0x0
100edfbb je 0x100ee068
100edfca comiss xmm0,DWORD PTR [edi+0x308]
100edfd1 jbe 0x100ee068
100edfd7 mov esi,DWORD PTR [edi+0x2538]
100edfdd mov eax,DWORD PTR [edi+0x252c]
100edfe3 mov DWORD PTR [edi+0x2534],eax
100edfe9 mov DWORD PTR [edi+0x252c],esi
100edff1 je 0x100ee061
100edffa mov edx,0x101a9ae4
100edfff mov ecx,DWORD PTR [eax+0x20c]
100ee005 lea eax,[ecx+0x80]
100ee00d sbb ecx,ecx
100ee00f and ecx,eax
100ee016 mov ecx,DWORD PTR [ecx]
100ee018 add ecx,DWORD PTR [eax+0x98]
100ee020 mov al,BYTE PTR [ecx]
100ee022 cmp al,BYTE PTR [edx]
100ee02a mov al,BYTE PTR [ecx+0x1]
100ee02d cmp al,BYTE PTR [edx+0x1]
100ee032 add ecx,0x2
100ee035 add edx,0x2
100ee047 je 0x100ee061
100ee04d call DWORD PTR [eax+0x144]
100ee053 mov ecx,DWORD PTR [edi+0x252c]
100ee05b call DWORD PTR [eax+0x150]
100ee061 mov BYTE PTR [edi+0x1ef9],0x0
100ee39c comiss xmm0,DWORD PTR [edi+0x1ecc]
100ee3a3 jbe 0x100ee5ed
100ee3a9 cmp BYTE PTR [edi+0x1ed0],0x0
100ee3b0 je 0x100ee5ed
100ee3ba mov eax,DWORD PTR [eax+0xbc]
100ee3c0 call eax
100ee3c4 je 0x100ee5ed
100ee3ca cmp BYTE PTR [edi+0x50c],0x0
100ee3d1 je 0x100ee5af
100ee3df je 0x100ee4c1
100ee3e7 mov eax,DWORD PTR [eax+0x20]
100ee3ee je 0x100ee4c1
100ee3f4 cmp BYTE PTR [edi+0x500],0x0
100ee3fb jne 0x100ee424
100ee3fd push 0x0
100ee3ff push 0x101db408
100ee406 call 0x100ea240
100ee40b movss xmm1,DWORD PTR [edi+0x4f4]
100ee413 mov BYTE PTR [edi+0x500],0x1
100ee41a movss DWORD PTR [edi+0x4fc],xmm1
100ee424 movss xmm1,DWORD PTR [edi+0x4fc]
100ee435 comiss xmm0,xmm1
100ee438 jbe 0x100ee5ed
100ee449 push DWORD PTR ds:0x102265b4
100ee44f push 0x1
100ee457 push 0x0
100ee46b mov DWORD PTR [edi+0x4f8],0xffffffff
100ee475 mov DWORD PTR [edi+0x508],0xffffffff
100ee47f movss xmm0,DWORD PTR [ecx+0x260]
100ee487 ucomiss xmm0,DWORD PTR ds:0x101a1380
100ee492 jp 0x100ee49b
100ee494 mov BYTE PTR [edi+0x1ef9],0x1
100ee49b mov DWORD PTR [ecx+0x260],0x0
100ee4a7 push 0x1
100ee4a9 mov BYTE PTR [edi+0x1ed0],0x0
100ee4b0 mov BYTE PTR [edi+0x50c],0x0
100ee4b7 call 0x100f2a50
100ee4bc jmp 0x100ee5ed
100ee4cc push DWORD PTR ds:0x102265b4
100ee4d2 push 0x1
100ee4da push 0x0
100ee4f6 ucomiss xmm0,DWORD PTR ds:0x101a1380
100ee501 jp 0x100ee50a
100ee503 mov BYTE PTR [edi+0x1ef9],0x1
100ee50a push 0x101db408
100ee511 call 0x1000e9b0
100ee51a cmp esi,0xffffffff
100ee51d cmove esi,eax
100ee523 cmp DWORD PTR [eax+0x12c],esi
100ee52b cmp DWORD PTR [edi+0xfc],0x0
100ee534 mov DWORD PTR [eax+0x134],0x0
100ee541 mov DWORD PTR [eax+0x130],0x0
100ee54e push esi
100ee555 call DWORD PTR ds:0x10223070
100ee55b add esp,0x4
100ee55e push eax
100ee55f call 0x1000f390
100ee56c fadd DWORD PTR [eax]
100ee571 fstp DWORD PTR [edi+0x4f4]
100ee57f mov DWORD PTR [eax+0x12c],esi
100ee594 call 0x1000e9e0
100ee59c mov DWORD PTR [eax+0x260],0x0
100ee5a6 mov BYTE PTR [edi+0x50c],0x0
100ee5ad jmp 0x100ee5e6
100ee5ba push DWORD PTR ds:0x102265b4
100ee5c0 push 0x1
100ee5c8 push 0x0
100ee5dc mov DWORD PTR [eax+0x260],0x0
100ee5e6 mov BYTE PTR [edi+0x1ed0],0x0
1000f39d cmp eax,DWORD PTR [ecx+0xa4]
1000f3a3 jge 0x1000f3d4
1000f3ab imul eax,eax,0xb0
1000f3b3 mov eax,DWORD PTR [edx+ecx*1+0x38]
1000f3b7 cmp eax,0x1
1000f3ba jle 0x1000f3d4
1000f3bc dec eax
1000f3c1 cvtdq2ps xmm0,xmm0
1000f3c4 divss xmm0,DWORD PTR [edx+ecx*1+0x20]
1000f3cf fld DWORD PTR [ebp+0x8]
1000f3d4 fldz
10013563 cmp DWORD PTR [eax+0x174],0x0
1001356a jne 0x10013583
10013574 comiss xmm0,DWORD PTR ds:0x101a1370
1001357b jbe 0x10013583
1001357d mov eax,0x1
10013583 xor eax,eax
""")
for a,t in expected.items():at(a,t)
calls={}
for a,t in expected.items():
 m=re.fullmatch(r'call (0x[\da-f]+)',t)
 if m:rel(a,int(m[1],16));calls[hex(a)]=m[1]
assert len(calls)==21,len(calls)
assert {hex(a):t.split()[1] for a,t in ins.items() if re.fullmatch(r"call 0x[0-9a-f]+",t)}==calls
for t in e['sound_tables']:
 a=int(t['address'],16);assert len(t['entries'])==t['count']
 for i,x in enumerate(t['entries']):
  ptr=struct.unpack('<I',raw(a+4*i,4))[0];assert ptr==int(x['address'],16) and string(ptr)==x['sample']
assert [(t['count'],t['address'])for t in e['sound_tables']]==[(16,'0x10217e78'),(10,'0x10217f08'),(8,'0x10217f6c')]
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  a=int(f['record_va'],16);ty,nm,off,n,fl=struct.unpack('<IIIhH',raw(a,16))
  assert (ty,off,n,fl,string(nm))==(f['type_id'],int(f['offset'],16),f['count'],f['flags'],f['name'])
  fields[f['name']]=off
assert fields=={'m_bWaitingToFall':0x50c,'punchangle':0x68,'v_angle':0x74,'fuser1':0x258,'fuser3':0x260,'vuser1':0x268,'vuser4':0x28c}
assert struct.unpack('<I',raw(0x101a4da8+0xbc,4))[0]==0x10013560
assert {x['value'] for x in e['constants']}=={0,0.5,2,3,5,30}
registry=json.loads((R/'analysis/network/usermessage-registry.json').read_text(encoding='utf8'))
def find_message(x):
 if isinstance(x,dict):
  if x.get('name')=='FallOver' and x.get('id_global')=='0x102265b4':return x
  for v in x.values():
   if (v:=find_message(v)) is not None:return v
 elif isinstance(x,list):
  for v in x:
   if (v:=find_message(v)) is not None:return v
m=find_message(registry);assert m and m['registered_size']==-1
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert [n['address']for n in notes]==['0x100e9eb0','0x100ead70']
old=re.findall(r'^  Разбор: (.+)$',(P/'prior-reviews.txt').read_text(encoding='utf8'),re.M)
corrected=[x.replace('fuser1','fuser3').replace('punchangle74','v_angle74')for x in old]
assert notes[1]['details_ru'][:len(old)]==corrected
assert sum(a!=b for a,b in zip(old,corrected))==3
for n in notes:
 assert all((R/p).is_file()for p in n['evidence_paths'])
assert all(p in notes[1]['evidence_paths']for p in re.findall(r'^  Основание: (.+)$',(P/'prior-reviews.txt').read_text(encoding='utf8'),re.M))
print(f'PASS knockdown:1 new pain body,1 scoped PostThink refinement;4 C/8 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(calls)} direct calls,34 sound pointers,7 native field descriptors,4 inline duration pipelines,SP/MP gates and pending-item ordering. Whole PostThink/runtime parity not claimed.')
