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

assert e['primary']=='100f9370 100dce80 100dce60 100f9010 10117cb0 1011aa30 100f6a40'.split()
assert not e['target_executed'] and len(e['ranges'])==15 and len(e['source_c'])==12
# Manually checked branch map; includes every primary branch, not merely happy paths.
branch_spec='''
100f9384 je 0x100f9786
100f9394 ja 0x100f9786
100f93a1 jne 0x100f94ac
100f93ae jle 0x100f94ac
100f93dd jbe 0x100f949e
100f93ea jbe 0x100f94fd
100f941a jbe 0x100f9429
100f949c jmp 0x100f94fd
100f94aa jmp 0x100f94fd
100f94de jle 0x100f94fd
100f9508 je 0x100f9773
100f9515 jle 0x100f9773
100f951e jl 0x100f96c2
100f9530 je 0x100f96c2
100f9546 jbe 0x100f96c2
100f96ce jne 0x100f96f1
100f96e0 jbe 0x100f974a
100f96ef jmp 0x100f9720
100f96f4 jne 0x100f974a
100f9755 jne 0x100f9786
100f977b je 0x100f9786
100dce96 je 0x100dcfd2
100dcec2 ja 0x100dcfd2
100dcee5 je 0x100dcfc7
100dceee ja 0x100dcf57
100dcef0 jmp DWORD PTR [edi*4+0x100dcfd8]
100dcef9 jmp 0x100dcf59
100dcf13 jmp 0x100dcf59
100dcf23 jle 0x100dcf53
100dcf55 jmp 0x100dcf59
100dcf62 je 0x100dcfc0
100dcf67 jne 0x100dcf6f
100dcf6b jb 0x100dcf7a
100dcf6d jmp 0x100dcfa0
100dcf74 jne 0x100dcf9a
100dcf78 jae 0x100dcf9a
100dcf83 je 0x100dcf9a
100dcf9e je 0x100dcfab
100dcfa9 jne 0x100dcfc7
100dcfbe jmp 0x100dcfc7
100dcfcb jl 0x100dced3
100dce6a jl 0x100f8630
100f8647 ja 0x100f86cf
100f8682 je 0x100f86b3
100f86c3 jne 0x100f86cf
100f9021 jne 0x100f9025
1011aa6a je 0x1011aa73
1011aa91 jne 0x1011aa9a
1011aaaf jbe 0x1011ab0a
1011aadb jne 0x1011aaee
1011aaec jmp 0x1011aafd
1011ab08 ja 0x1011aab1
100f6a48 jns 0x100f6a51
100f6a51 jne 0x100f6a5a
100f6a7c jbe 0x100f6a85
'''
def spec(s):return {int(a,16):t for a,t in (line.split(' ',1)for line in s.strip().splitlines())}
branches=spec(branch_spec)
pr=[(int(q['start'],16),int(q['end_exclusive'],16))for q in e['ranges']if q['entry'][2:]in e['primary']]
assert {a:t for a,t in ins.items()if any(lo<=a<hi for lo,hi in pr)and t.startswith('j')}==branches
expected=spec('''
100f937d cmp DWORD PTR [ecx+0x108],0x8
100f938d comiss xmm0,DWORD PTR [ecx+0x164]
100f939a cmp DWORD PTR [ecx+0x1c4],0x3
100f93a7 cmp DWORD PTR [ecx+0x1c8],0xffffffef
100f93ba and edx,0xfff7ffff
100f93c6 mov BYTE PTR [edi+0x314],0x0
100f93d6 comiss xmm0,DWORD PTR [ecx+0x200]
100f93e3 comiss xmm0,DWORD PTR [ecx+0x204]
100f93f8 addss xmm0,DWORD PTR ds:0x101a1390
100f9413 comiss xmm0,DWORD PTR ds:0x101a9724
100f941c mov DWORD PTR [eax+0x1e4],0x40a00000
100f9433 push 0x4000
100f9439 movss DWORD PTR [esp],xmm0
100f943e push 0x0
100f9445 add esp,0x4
100f9448 push eax
100f9449 push 0x0
100f9450 add esp,0x4
100f9453 mov ecx,edi
100f9455 push eax
100f9456 call DWORD PTR [esi+0x64]
100f9462 addss xmm0,DWORD PTR ds:0x101a1390
100f946d movss DWORD PTR [eax+0x204],xmm0
100f9475 movd xmm0,DWORD PTR [edi+0x24c0]
100f9480 cvtdq2ps xmm0,xmm0
100f9483 mov BYTE PTR [edi+0x21e0],0x1
100f948a addss xmm0,DWORD PTR [eax+0x1e4]
100f9492 cvttss2si eax,xmm0
100f9496 mov DWORD PTR [edi+0x24c0],eax
100f949e and edx,0xffffbfff
100f94b5 addss xmm0,DWORD PTR ds:0x101ddadc
100f94bd movss DWORD PTR [ecx+0x200],xmm0
100f94c8 mov DWORD PTR [eax+0x1e4],0x40000000
100f94d8 cmp eax,DWORD PTR [edi+0x24c4]
100f94e6 and eax,0xffffbfff
100f94eb or eax,0x80000
100f94f6 mov BYTE PTR [edi+0x314],0x0
100f950e cmp DWORD PTR [ecx+0x1c8],0xffffffef
100f951b cmp eax,0x3
100f9528 call DWORD PTR [eax+0xbc]
100f953f comiss xmm0,DWORD PTR [edi+0x21dc]
100f954f movss xmm2,DWORD PTR [eax+0x68]
100f9554 movss xmm1,DWORD PTR [eax+0x6c]
100f9559 movss xmm0,DWORD PTR [eax+0x70]
100f955e addss xmm2,DWORD PTR [eax+0x74]
100f9563 addss xmm1,DWORD PTR [eax+0x78]
100f9568 addss xmm0,DWORD PTR [eax+0x7c]
100f958d movss xmm1,DWORD PTR ds:0x101a1ee0
100f9598 movss xmm0,DWORD PTR [eax+0x34]
100f95a9 movss xmm0,DWORD PTR [eax+0x38]
100f95b7 movss xmm0,DWORD PTR [eax+0x3c]
100f95c5 movss xmm0,DWORD PTR [eax+0x28]
100f95d3 movss xmm0,DWORD PTR [eax+0x2c]
100f95e1 movss xmm0,DWORD PTR [eax+0x30]
100f95f1 call DWORD PTR [eax+0x100]
100f95fa push 0x5
100f960f addss xmm5,DWORD PTR [ebp-0x4]
100f9614 addss xmm4,DWORD PTR [ebp-0x8]
100f9619 addss xmm3,DWORD PTR [ebp-0xc]
100f9621 subss xmm5,DWORD PTR [ebp-0x10]
100f9626 subss xmm4,DWORD PTR [ebp-0x14]
100f962b subss xmm3,DWORD PTR [ebp-0x18]
100f9641 addss xmm0,DWORD PTR ds:0x101a9728
100f966c push 0x5
100f966e push 0xfffffffb
100f9670 call DWORD PTR ds:0x102230b0
100f9676 add esp,0x24
100f9679 add eax,0x64
100f9680 push 0x0
100f9685 mov DWORD PTR [esp+0x4],0x3f4ccccd
100f968d mov DWORD PTR [esp],0x3f800000
100f9694 push 0x101a1d40
100f9699 push 0x4
100f969b push DWORD PTR [eax+0x20c]
100f96ab add esp,0x1c
100f96b2 addss xmm0,DWORD PTR ds:0x101a1eb8
100f96ba movss DWORD PTR [edi+0x21dc],xmm0
100f96cb cmp eax,0xfffffffb
100f96d9 comiss xmm0,DWORD PTR [ecx+0x1e8]
100f96e8 push 0x8
100f96ea lea eax,[eax+eax*4]
100f96ed add eax,eax
100f96f1 cmp eax,0xfffffffc
100f96fb push 0x100000
100f9704 addss xmm0,DWORD PTR ds:0x101a1390
100f970c movss DWORD PTR [ecx+0x1e8],xmm0
100f971d shl eax,0x2
100f9726 cvtdq2ps xmm0,xmm0
100f972f push 0x0
100f9736 add esp,0x4
100f9739 push eax
100f973a push 0x0
100f9741 add esp,0x4
100f9747 call DWORD PTR [esi+0x64]
100f9753 test al,0x10
100f9757 or eax,0x10
100f9763 mov DWORD PTR [eax+0x1e8],0x0
100f977d and eax,0xffffffef
100f978b ret
100dce8c test DWORD PTR [esi+0x30c],0xffffc000
100dcea1 movss xmm0,DWORD PTR ds:0x101a1380
100dceb0 subss xmm1,DWORD PTR [esi+0x249c]
100dceb8 andps xmm1,XMMWORD PTR ds:0x101a1f80
100dcebf comiss xmm0,xmm1
100dcec9 movss DWORD PTR [esi+0x249c],xmm2
100dced1 xor edi,edi
100dced3 mov eax,0x8000
100dceda shl eax,cl
100dcedf test DWORD PTR [esi+0x30c],eax
100dcef7 mov cl,0x2
100dcf00 push 0x0
100dcf03 mov DWORD PTR [esp],0x40000000
100dcf0c push eax
100dcf0d push eax
100dcf0e call DWORD PTR [edx+0x64]
100dcf11 mov cl,0x5
100dcf15 mov eax,DWORD PTR [esi+0x24c0]
100dcf1b mov ecx,DWORD PTR [esi+0x24c4]
100dcf25 sub eax,ecx
100dcf27 mov esi,0xa
100dcf33 cmovl esi,eax
100dcf3d cvtdq2ps xmm0,xmm0
100dcf45 call DWORD PTR [eax+0x68]
100dcf4b add DWORD PTR [eax+0x24c4],esi
100dcf53 mov cl,0x4
100dcf59 mov al,BYTE PTR [edi+esi*1+0x310]
100dcf69 cmp al,0x2
100dcf76 cmp al,0x5
100dcf7a cmp DWORD PTR [esi+0x22d0],0x0
100dcf85 mov BYTE PTR [edi+esi*1+0x310],0x0
100dcf8d dec DWORD PTR [esi+0x22d0]
100dcf93 mov cl,BYTE PTR [edi+esi*1+0x310]
100dcfa0 sub al,0x1
100dcfa2 mov BYTE PTR [edi+esi*1+0x310],al
100dcfae not eax
100dcfb8 and DWORD PTR [esi+0x30c],eax
100dcfc0 mov BYTE PTR [edi+esi*1+0x310],cl
100dcfc8 cmp edi,0x8
100dcfd6 ret
100dce63 cmp DWORD PTR [eax+0x16c],0x0
100f8644 comiss xmm0,xmm1
100f864d cvtps2pd xmm0,xmm1
100f8651 addsd xmm0,QWORD PTR ds:0x101a1e18
100f8659 cvtpd2ps xmm0,xmm0
100f865d movss DWORD PTR [esi+0x24a4],xmm0
100f866d mulss xmm0,DWORD PTR ds:0x101ae074
100f8675 cvttss2si eax,xmm0
100f8679 movzx edi,al
100f867c cmp edi,DWORD PTR [esi+0x24a8]
100f8687 mov DWORD PTR [esi+0x24a8],edi
100f868d push DWORD PTR [eax+0x20c]
100f8693 push 0x0
100f8695 push DWORD PTR ds:0x10226528
100f869b push 0x1
100f869d call DWORD PTR ds:0x10223000
100f86a3 push edi
100f86a4 call DWORD PTR ds:0x10223008
100f86ad call DWORD PTR ds:0x10223004
100f86b3 push 0x3
100f86b5 push 0x0
100f86b7 call DWORD PTR ds:0x102230b0
100f86c5 mov DWORD PTR [esi+0x24a0],0x447a0000
100f86d0 ret
100f9013 push DWORD PTR [ebp+0x8]
100f9016 call DWORD PTR ds:0x1022305c
100f901c add esp,0x4
100f9025 sub eax,0xffffff80
100f9029 ret
10117cc3 movss xmm1,DWORD PTR ds:0x101a1dd8
10117d00 addss xmm0,DWORD PTR ds:0x101afed4
10117d19 fstp DWORD PTR [ebp-0x4]
10117d24 subss xmm0,DWORD PTR [ebp+0x10]
10117d29 push 0x0
10117d2b push eax
10117d2c push 0x17
10117d2e push 0x5
10117d35 call DWORD PTR ds:0x10223000
10117d3b push 0x71
10117d3d call DWORD PTR ds:0x10223008
10117db6 movsx eax,WORD PTR ds:0x10231f1c
10117dbe call DWORD PTR ds:0x10223010
10117dc4 push DWORD PTR [ebp+0x20]
10117dc7 call DWORD PTR ds:0x10223008
10117dd0 mov DWORD PTR [esp],0x41000000
10117dd7 call DWORD PTR ds:0x1022301c
10117de0 call DWORD PTR ds:0x10223004
10117de9 ret
1011aa67 cmp eax,0xfffffffd
1011aa6c fld DWORD PTR [ebp+0xc]
1011aa8e cmp eax,0xfffffffd
1011aa93 fld DWORD PTR [ebp+0x10]
1011aaa4 subss xmm0,xmm2
1011aaa8 comiss xmm0,DWORD PTR ds:0x101a1390
1011aab1 cvtps2pd xmm1,xmm0
1011aab8 cvtps2pd xmm0,xmm2
1011aabb mulsd xmm1,QWORD PTR ds:0x101a1e48
1011aac3 addsd xmm1,xmm0
1011aac7 cvtpd2ps xmm0,xmm1
1011aad8 cmp eax,0xfffffffd
1011aae7 movss DWORD PTR [ebp-0x4],xmm2
1011aaf8 movss DWORD PTR [ebp+0x8],xmm0
1011aafd subss xmm0,xmm2
1011ab01 comiss xmm0,DWORD PTR ds:0x101a1390
1011ab0a fld DWORD PTR [ebp-0x8]
1011ab10 ret
100f6a4a mov eax,0x5
100f6a53 mov eax,0x1
100f6a63 cvtdq2ps xmm1,xmm1
100f6a66 cvtdq2ps xmm0,xmm0
100f6a69 divss xmm1,xmm0
100f6a6d movsd xmm0,QWORD PTR ds:0x101a9900
100f6a75 cvtps2pd xmm1,xmm1
100f6a78 comisd xmm0,xmm1
100f6a7e mov eax,0x2
100f6a85 movsd xmm0,QWORD PTR ds:0x101a9b50
100f6a8d xor eax,eax
100f6a8f comisd xmm0,xmm1
100f6a93 setbe al
100f6a96 add eax,0x3
100f6a9a ret
100f0443 push DWORD PTR [eax+0x188]
100f0449 cvttss2si eax,DWORD PTR [eax+0x1fc]
100f045a or eax,0xc0
100f045f mov DWORD PTR [esi+0x24d4],eax
100f024a call DWORD PTR [eax+0x258]
10119784 jmp DWORD PTR ds:0x10222ffc
10119320 jmp DWORD PTR ds:0x10222f94
1000d62f ret 0x4
1001357b jbe 0x10013583
100f6507 ret 0x8
''')
for a,t in branches.items():at(a,t)
for a,t in expected.items():at(a,t)
calls={0x100f9440:0x100f9010,0x100f944b:0x100f9010,0x100f9731:0x100f9010,0x100f973c:0x100f9010,0x100f9580:0x10119320,0x100f9667:0x10117cb0,0x100f96a1:0x100fc9f0,0x10117d14:0x1011aa30,0x1011aa5f:0x10119780,0x1011aa86:0x10119780,0x1011aad0:0x10119780,0x100f021c:0x100f9370,0x100f0252:0x100dce80,0x100f0259:0x100dce60,0x100f0260:0x100dca10,0x100f0452:0x100f6a40,0x100f6501:0x1008c340}
for a,d in calls.items():rel(a,d)
# All eight COORD fields and callback order, including speed after SHORT and BYTE.
coord=[a for a in range(0x10117d50,0x10117db1,0x10)]+[0x10117dd7]
for a in coord:at(a,'call DWORD PTR ds:0x1022301c')
for a,off in [(0x10117d43,8),(0x10117d56,12),(0x10117d66,16),(0x10117d76,20),(0x10117d86,24),(0x10117d96,28)]:at(a,f'movss xmm0,DWORD PTR [ebp+{off:#x}]')
assert e['time_damage_switch']==[hex(x)for x in struct.unpack('<8I',raw(0x100dcfd8,32))]==['0x100dcef7','0x100dcef7','0x100dcefb','0x100dcef7','0x100dcf15','0x100dcef7','0x100dcef7','0x100dcef7']
assert struct.unpack('<4I',raw(0x101a1f80,16))[0]==0x7fffffff
assert [q['value']for q in e['constants']]==[1.,5.,12.,10.,32.,4.,2.,.25,.25,.5,1024.,.5,.33,.66]
for q in e['constants']:
 fmt='<d' if int(q['address'],16)in [0x101a1e18,0x101a1e48,0x101a9900,0x101a9b50]else '<f'
 assert struct.unpack(fmt,raw(int(q['address'],16),struct.calcsize(fmt)))[0]==q['value']
assert e['literals']==[dict(address='0x101a1d40',value='player/vocal/water_breathe.wav')]
assert string(0x101a1d40)=='player/vocal/water_breathe.wav'
t=e['vtables'][0];assert t['address']=='0x101a4da8'
slots={int(q['offset'],16):int(q['target'],16)for q in t['slots']};assert slots=={0x64:0x100f6030,0x68:0x100f64f0,0xbc:0x10013560,0x100:0x1000d5f0,0x258:0x100f6ca0}
for o,a in slots.items():assert struct.unpack('<I',raw(0x101a4da8+o,4))[0]==a
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
assert fields=={**{('ENTVARS',k):v for k,v in {0x68:'punchangle',0x74:'v_angle',0x108:'movetype',0x164:'health',0x16c:'weapons',0x188:'impulse',0x1a8:'flags',0x1c4:'waterlevel',0x1c8:'watertype',0x1e4:'dmg',0x1e8:'dmgtime',0x1fc:'speed',0x200:'air_finished',0x204:'pain_finished'}.items()},('MONSTER',0x30c):'m_bitsDamageType',('MONSTER',0x310):'m_rgbTimeBasedDamage',**{('PLAYER',k):v for k,v in {0x24c0:'m_idrowndmg',0x24c4:'m_idrownrestored',0x249c:'m_tbdPrev',0x21dc:'m_fUnderwaterBreatheTime',0x21e0:'m_bWasDrowning',0x24d4:'m_iTrain'}.items()}}
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,name in {0x1022305c:'pfnPEntityOfEntOffset',0x10222ffc:'pfnPointContents',0x10222f94:'pfnMakeVectors',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x1022301c:'pfnWriteCoord',0x102230b0:'pfnRandomLong'}.items():assert names[(a-0x10222f48)//4]==name
# IEEE flags: JA excludes unordered; JBE includes it. These differ from naive C guards.
flags={'less':(1,0,0),'equal':(0,1,0),'greater':(0,0,0),'unordered':(1,1,1)}
assert {k:not(c or z) for k,(c,z,p)in flags.items()}==dict(less=False,equal=False,greater=True,unordered=False)
assert {k:bool(c or z) for k,(c,z,p)in flags.items()}==dict(less=True,equal=True,greater=False,unordered=True)
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
assert f32(f32(33)/f32(100))>0.33 and f32(f32(66)/f32(100))>0.66
assert int(f32(1024*.25))&255==0
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==7 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS player environment: 7 primary +5 support bodies +2 bounded PreThink ranges; 12 C/15 ASM/{rows} byte rows; all {len(branches)} primary branches, {len(expected)} instruction checkpoints, {len(calls)} direct calls, fields/slots/constants/ABI and message ordering checked. Static only.')
