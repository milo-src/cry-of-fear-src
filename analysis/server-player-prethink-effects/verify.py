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

assert e['primary']=='100f67f0 1001f0a0 1011bb50 100f92a0 100e6b20 10065db0 100125e0'.split()
assert not e['target_executed'] and len(e['ranges'])==13 and len(e['source_c'])==9
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1011bb5d mov eax,DWORD PTR [esi+0x160]
1011bb65 je 0x1011bfb6
1011bb6e movss xmm1,DWORD PTR [edi+0x24]
1011bb73 movss xmm0,DWORD PTR [edi+0x20]
1011bb78 mulss xmm0,xmm0
1011bb7c mulss xmm1,xmm1
1011bb80 addss xmm0,xmm1
1011bb87 cvtps2pd xmm0,xmm0
1011bb8a ucomisd xmm1,xmm0
1011bb8e ja 0x1011bb96
1011bb90 sqrtsd xmm0,xmm0
1011bbae cvtsd2ss xmm1,xmm0
1011bbb2 comiss xmm1,xmm7
1011bbb5 jbe 0x1011bc10
1011bbb7 test DWORD PTR [edi+0x1a8],0x44000
1011bbc1 jne 0x1011bc10
1011bbcb comiss xmm3,xmm0
1011bbce jbe 0x1011bbe7
1011bbd0 mov DWORD PTR ds:0x10231f5c,0x3
1011bbdd mov DWORD PTR [esi+0x19c],0x40400000
1011bbe7 cmp BYTE PTR ds:0x10231f0a,0x0
1011bbee jne 0x1011bc17
1011bbf0 cvtps2pd xmm0,xmm0
1011bbf3 mulsd xmm0,QWORD PTR ds:0x101a1e88
1011bbfb cvtpd2ps xmm0,xmm0
1011bc07 mov BYTE PTR ds:0x10231f0a,0x1
1011bc10 mov BYTE PTR ds:0x10231f0a,0x0
1011bc28 test DWORD PTR [eax+0x1a8],0x40000
1011bc32 je 0x1011bc77
1011bc34 comiss xmm4,DWORD PTR [esi+0x19c]
1011bc3b jbe 0x1011bc51
1011bc3d mov DWORD PTR ds:0x10231f5c,0x7
1011bc47 mov DWORD PTR [esi+0x19c],0x40e00000
1011bc51 cmp BYTE PTR ds:0x10231f0f,0x0
1011bc58 jne 0x1011bc7e
1011bc5a mov BYTE PTR ds:0x10231f0f,0x1
1011bc69 mulss xmm0,xmm3
1011bc77 mov BYTE PTR ds:0x10231f0f,0x0
1011bc8f test DWORD PTR [eax+0x1a8],0x4000
1011bc99 je 0x1011bced
1011bc9b cmp BYTE PTR ds:0x10231f0e,0x0
1011bca2 jne 0x1011bcc5
1011bca4 mov BYTE PTR ds:0x10231f0e,0x1
1011bcb3 mulss xmm0,DWORD PTR ds:0x101a1dd8
1011bccd comiss xmm1,xmm7
1011bcd0 jbe 0x1011bcf4
1011bcd2 comiss xmm5,xmm0
1011bcd5 jbe 0x1011bcf4
1011bcd7 mov DWORD PTR ds:0x10231f5c,0x2
1011bce1 mov DWORD PTR [esi+0x19c],0x40000000
1011bced mov BYTE PTR ds:0x10231f0e,0x0
1011bd05 test DWORD PTR [eax+0x1a8],0x200
1011bd0f jne 0x1011bd63
1011bd11 cmp BYTE PTR ds:0x10231f0b,0x0
1011bd18 jne 0x1011bd37
1011bd1a mov BYTE PTR ds:0x10231f0b,0x1
1011bd29 addss xmm0,xmm2
1011bd3f comiss xmm2,xmm0
1011bd42 jbe 0x1011bd58
1011bd44 mov DWORD PTR ds:0x10231f5c,0x8
1011bd4e mov DWORD PTR [esi+0x19c],0x41000000
1011bd5f jne 0x1011bd9a
1011bd6c mov BYTE PTR ds:0x10231f0b,0x0
1011bd73 cmp BYTE PTR ds:0x10231f0a,0x0
1011bd7a jne 0x1011bd9a
1011bd7c cmp BYTE PTR ds:0x10231f0e,0x0
1011bd83 jne 0x1011bd9a
1011bd8c cmp BYTE PTR ds:0x10231f0f,cl
1011bd92 cmove eax,ecx
1011bd95 mov ds:0x10231f5c,eax
1011bd9a cmp DWORD PTR [esi+0x168],0xf
1011bda9 jne 0x1011bdbd
1011bdab mov DWORD PTR [esi+0x19c],0x40e00000
1011bdb8 jmp 0x1011bebd
1011bdc5 comiss xmm6,xmm1
1011bdc8 jbe 0x1011bde4
1011bdca movq xmm0,QWORD PTR ds:0x10222f34
1011bdda mov eax,ds:0x10222f3c
1011bf0f comiss xmm1,xmm7
1011bf12 jb 0x1011bf39
1011bf28 unpcklps xmm0,xmm0
1011bf2b movq QWORD PTR [esi+0x18c],xmm0
1011bf33 mov DWORD PTR [esi+0x194],eax
1011bf42 comiss xmm0,DWORD PTR [esi+0x1a0]
1011bf49 jbe 0x1011bf77
1011bf4b subss xmm1,xmm6
1011bf4f movss DWORD PTR [esi+0x19c],xmm1
1011bf60 cvtps2pd xmm0,xmm0
1011bf63 addsd xmm0,QWORD PTR ds:0x101a1df8
1011bf6b cvtpd2ps xmm0,xmm0
1011bf6f movss DWORD PTR [esi+0x1a0],xmm0
1011bf7a comiss xmm0,xmm1
1011bf7d jbe 0x1011bf8c
1011bf7f mov DWORD PTR [esi+0x19c],0x0
1011bf8c movd xmm0,DWORD PTR ds:0x10231f5c
1011bf94 cvtdq2ps xmm0,xmm0
1011bf97 comiss xmm0,xmm1
1011bf9a jbe 0x1011bfa7
1011bf9c movss DWORD PTR [esi+0x19c],xmm0
1011bfa7 comiss xmm1,xmm7
1011bfaa jbe 0x1011bfb6
1011bfac mov DWORD PTR [esi+0x19c],0x41200000
1011bfbb ret
100f67f6 push DWORD PTR [eax+0x20c]
100f67fc push 0x0
100f67fe push DWORD PTR ds:0x10226628
100f6804 push 0x1
100f6806 call DWORD PTR ds:0x10223000
100f680c push 0x0
100f680e call DWORD PTR ds:0x10223008
100f6814 push 0xff
100f6819 call DWORD PTR ds:0x10223010
100f6822 call DWORD PTR ds:0x10223004
100f6828 mov DWORD PTR [esi+0x2814],0x0
1001f0ac movss xmm0,DWORD PTR [ecx+0x18]
1001f0b5 test ah,0x44
1001f0b8 jp 0x1001f0d8
1001f0ba movss xmm0,DWORD PTR [ecx+0x14]
1001f0c3 test ah,0x44
1001f0c6 jp 0x1001f0d8
1001f0c8 push 0x101a8490
1001f0cd call DWORD PTR ds:0x10222fe4
1001f0d8 push DWORD PTR [ebp+0x8]
1001f0e3 mov ecx,eax
1001f0e8 jmp DWORD PTR [edx+0x2c]
100f92b6 mov BYTE PTR [esi+0x2280],0x1
100f92bd mov DWORD PTR [esp],0xc1a00000
100f92cd push DWORD PTR ds:0x10226490
100f92d3 push 0x2
100f92d5 call DWORD PTR ds:0x10223000
100f92e4 call DWORD PTR ds:0x10223064
100f92eb call DWORD PTR ds:0x10223010
100f92f1 push 0x101dc978
100f92f6 call DWORD PTR ds:0x10223020
100f92fc push 0x0
100f92fe call DWORD PTR ds:0x10223008
100f9307 mov ecx,DWORD PTR [eax+0xb8]
100f9312 add ecx,DWORD PTR [eax+0x98]
100f9319 call DWORD PTR ds:0x10223020
100f931f push 0x0
100f9321 call DWORD PTR ds:0x10223010
100f932a call DWORD PTR ds:0x10223004
100f9330 push 0x64
100f9332 push 0x0
100f9337 mov DWORD PTR [esp+0x4],0x3f4ccccd
100f933f mov DWORD PTR [esp],0x3f800000
100f9346 push 0x0
100f9348 push 0x0
100f934a call DWORD PTR ds:0x102230b0
100f9350 add esp,0x8
100f9353 mov eax,DWORD PTR [eax*4+0x10217ee0]
100f935e push 0x2
100f936b add esp,0x1c
100e6b2b je 0x100e6b49
100e6b2f call DWORD PTR [eax+0x20]
100e6b34 je 0x100e6b49
100e6b36 push 0x3
100e6b38 push 0x0
100e6b40 mov ecx,DWORD PTR [eax*4+0x10217f5c]
100e6b4c push 0x4
100e6b4e push 0x0
100e6b50 movss xmm0,DWORD PTR [eax+0x268]
100e6b58 ucomiss xmm0,DWORD PTR ds:0x101a1370
100e6b60 test ah,0x44
100e6b63 jnp 0x100e6b74
100e6b6b mov ecx,DWORD PTR [eax*4+0x10217fd0]
100e6b7a mov ecx,DWORD PTR [eax*4+0x10217ee4]
100e6b84 add esp,0x8
100e6b8d push 0x64
100e6b8f push 0x0
100e6b94 mov DWORD PTR [esp+0x4],0x3f4ccccd
100e6b9c mov DWORD PTR [esp],0x3f800000
100e6ba4 push 0x2
100e6bac add esp,0x1c
100ef7b2 mov ecx,DWORD PTR [esi+0x252c]
100ef7ba je 0x100ef7c1
100ef7cf mov ds:0x10226489,al
100ef7de cmp BYTE PTR [esi+0x2280],0x0
100ef7e5 jne 0x100ef800
100ef7f0 comiss xmm0,DWORD PTR [esi+0x2270]
100ef7f7 jbe 0x100ef800
100ef724 add esp,0x8
100efad9 push 0x1e
100efadb push 0xa
100efadd call DWORD PTR ds:0x102230b0
100efaf6 movss DWORD PTR [esi+0x21cc],xmm0
100f9231 ret 0xc
100f9292 ret 0xc
100f9251 subss xmm0,xmm1
100fca11 cmp esi,0x101a8e8c
100fca21 mulsd xmm0,QWORD PTR ds:0x101a1e18
100fcad3 call DWORD PTR ds:0x10222fbc
''')
# Two exact factory layouts; the failure-path NULL+4 write is a real instruction.
for entry,size,vptr in [(0x10065db0,0x210,0x101b7470),(0x100125e0,0x281c,0x101a4da8)]:
 for off,t in {0x0c:f'jne {entry+0x21:#x}',0x0e:'call DWORD PTR ds:0x10222f9c',0x16:f'je {entry+0x1e:#x}',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x29:f'je {entry+0x32:#x}',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:f'jne {entry+0x59:#x}',0x32:f'push {size:#x}',0x38:'call DWORD PTR ds:0x10223044',0x46:f'je {entry+0x54:#x}',0x48:f'mov DWORD PTR [eax],{vptr:#x}',0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():expected[entry+off]=t
bits=[0x3c0f0846,0x3c8ef34d,0x3cd67770,0x3d0ef34d,0x3d32aae3,0x3d566278,0x3d7a0f91,0x3d8ede55,0x3da0afa3,0x3db280f1]
loads=[0x1011bdee,0x1011be0d,0x1011be34,0x1011be5b,0x1011be82,0x1011bea1,0x1011bebd,0x1011bee1,0x1011befd,0x1011bf14]
for q,b,a in zip(e['kick_bands'],bits,loads):
 addr=int(q['address'],16);assert int(q['bits'],16)==struct.unpack('<I',raw(addr,4))[0]==b
 expected[a]=f'movss xmm0,DWORD PTR ds:{addr:#x}';expected[a+8]=f'mov DWORD PTR [esp+0x14],{b:#x}'
# Lower-bound comparisons use JB (including unordered); upper-bound JBE excludes each band.
lower=[(0x1011bde4,'xmm6',0x1011be03),(0x1011be03,'xmm5',0x1011be22),(0x1011be22,'xmm3',0x1011be49),(0x1011be49,'xmm0',0x1011be70),(0x1011be70,'xmm0',0x1011be97),(0x1011be97,'xmm0',0x1011beb3),(0x1011beb3,'xmm4',0x1011becf),(0x1011becf,'xmm2',0x1011bef3),(0x1011bef3,'xmm0',0x1011bf0f)]
for a,reg,target in lower:
 expected[a]=f'comiss xmm1,{reg}';off=11 if a in [0x1011be22,0x1011be49,0x1011be70,0x1011becf]else 3;expected[a+off]=f'jb {target:#x}'
for a,reg,target in [(0x1011bde9,'xmm5',0x1011be03),(0x1011be08,'xmm3',0x1011be22),(0x1011be2f,'xmm0',0x1011be49),(0x1011be56,'xmm0',0x1011be70),(0x1011be7d,'xmm0',0x1011be97),(0x1011be9c,'xmm4',0x1011beb3),(0x1011beb8,'xmm2',0x1011becf),(0x1011bedc,'xmm0',0x1011bef3),(0x1011bef8,'xmm7',0x1011bf0f)]:expected[a]=f'comiss {reg},xmm1';expected[a+3]=f'jbe {target:#x}'
for a,t in expected.items():at(a,t)
calls={0x1011bb96:0x1016be90,0x1001f0db:0x100125e0,0x100f92c4:0x100f91b0,0x100f9366:0x100fc9f0,0x100e6ba7:0x100fc9f0,0x100ef34e:0x10065db0,0x100ef708:0x100f67f0,0x100ef71f:0x1001f0a0,0x100ef7bc:0x1011bb50,0x100ef7fb:0x100f92a0,0x100efad4:0x100e6b20}
for a,d in calls.items():rel(a,d)
assert [q['value']for q in e['constants']]==[0.,1.,2.,3.,4.,5.,6.,7.,8.,9.,10.,1.5,.5,.1,.25,20.]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['reload\n','aurora/vomit.aur','player/morphine_dream.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [q['address']for q in e['sound_arrays']]==['0x10217ee0','0x10217ee4','0x10217f5c','0x10217fd0']
names=[['player/vocal/Vomit/vomit1.wav']]+[[f'player/{who}/LowHealth/lhealth{i}.wav'for i in range(1,n+1)]for who,n in [('vocal',5),('police',4),('Doctor',5)]]
for q,wanted in zip(e['sound_arrays'],names):
 assert [x['value']for x in q['entries']]==wanted
 for i,x in enumerate(q['entries']):assert struct.unpack('<I',raw(int(q['address'],16)+4*i,4))[0]==int(x['address'],16);assert string(int(x['address'],16))==x['value']
assert [(x['vptr'],x['name'])for x in e['rtti']]==[('0x101b7470','.?AVCRifle@@'),('0x101a4da8','.?AVCBasePlayer@@')]
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']
assert struct.unpack('<I',raw(0x101a4dd4,4))[0]==0x100f4090
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
assert fields=={**{('ENTVARS',k):v for k,v in {0x20:'velocity',0xb8:'model',0x1a8:'flags',0x268:'vuser1'}.items()},**{('ITEM',k):v for k,v in {0x160:'m_pPlayer',0x168:'m_iId',0x106:'m_bRaised',0x128:'m_iSprintState',0x140:'m_iSuicideState'}.items()},**{('WEAPON',k):v for k,v in {0x18c:'m_AccuracyVector',0x19c:'m_flCurrentKick',0x1a0:'m_flNextKickReductionTime'}.items()},**{('PLAYER',k):v for k,v in {0x2278:'m_bIsTripping',0x2270:'m_fVomitTime',0x2814:'m_iViewValue'}.items()}}
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222fe4:'pfnServerCommand',0x10223000:'pfnMessageBegin',0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x10223020:'pfnWriteString',0x10223064:'pfnIndexOfEdict',0x102230b0:'pfnRandomLong',0x10222fbc:'pfnEmitSound'}.items():assert api[(a-0x10222f48)//4]==name
# TEST AH,44 makes parity even for unequal and unordered, odd only for ordered equality.
assert {k:((f&0x44).bit_count()%2==0)for k,f in [('zero',0x40),('less',1),('greater',0),('NaN',0x45)]}==dict(zero=False,less=True,greater=True,NaN=True)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==7 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS PreThink effects: 7 primary (6 new+1 refined),2 support,4 bounded caller ranges; 9 C/13 ASM/{rows} byte rows; {len(expected)} instruction checkpoints,{len(calls)} direct calls;10 accuracy bands,15 vocal paths,RTTI/fields,ABI/protocol/FP gates checked. Static only.')

