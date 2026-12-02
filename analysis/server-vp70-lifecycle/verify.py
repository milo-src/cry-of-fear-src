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

assert e['primary']=='100852a0 10084790 10083940 10083740 10083fc0 10083cd0 10083a00 100857c0 10084ad0'.split()
assert not e['target_executed'] and len(e['ranges'])==13 and len(e['source_c'])==12
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100852a5 mov edx,0x101be398
100852ad sub edx,DWORD PTR [eax+0x98]
100852b6 mov DWORD PTR [eax],edx
100852ba call DWORD PTR [eax+0x30]
100852bd mov ecx,DWORD PTR [esi+0x170]
100852d7 push 0x101be3a4
100852e5 call DWORD PTR ds:0x10222f50
100852f1 mov DWORD PTR [esi+0x168],0x13
100852fb mov DWORD PTR [esi+0x158],0xe
10085305 mov DWORD PTR [esi+0x15c],0x29a
1008530f movss xmm0,DWORD PTR [edx+0x168]
10085317 comiss xmm0,DWORD PTR ds:0x101a1370
1008531e jbe 0x10085326
10085320 cvttss2si eax,xmm0
10085326 ucomiss xmm0,DWORD PTR ds:0x101a1f60
10085331 jp 0x1008533d
10085333 mov DWORD PTR [esi+0x1e4],0xfffffd66
1008533d mov eax,0x12
10085342 mov DWORD PTR [esi+0x1f4],eax
1008534f mov DWORD PTR [esi+0x198],0x3f400000
1008536a sub ecx,DWORD PTR [eax+0x98]
10085370 mov DWORD PTR [esi+0x110],ecx
10085376 je 0x10085360
10085378 mov eax,DWORD PTR [esi+0x174]
10085382 mov DWORD PTR [esi+0x110],eax
10085388 mov DWORD PTR [edx+0x160],0x63
10085397 mov BYTE PTR [esi+0x13c],0x1
100853a9 mov DWORD PTR [esi+0x10c],ecx
100847b1 mov eax,DWORD PTR [esi+0x16c]
100847c7 mov eax,DWORD PTR [esi+0x170]
100847e6 call DWORD PTR [eax+0x20]
100847ed push 0x101be3ec
100847fa push 0x101ab528
10084809 mov DWORD PTR [esi+0x1fc],eax
10083956 mov DWORD PTR [eax+0x18],edx
10083959 mov DWORD PTR [eax+0x8],0x101adf64
10083960 mov DWORD PTR [eax+0xc],0xb4
10083967 mov DWORD PTR [eax+0x10],0x0
1008396e mov DWORD PTR [eax+0x14],0xffffffff
10083975 mov DWORD PTR [eax+0x1c],0x12
1008397c mov DWORD PTR [eax],0x4
10083982 mov DWORD PTR [eax+0x4],0x0
10083989 mov DWORD PTR [eax+0x24],0x0
10083990 mov DWORD PTR [ecx+0x168],0x13
1008399a mov DWORD PTR [eax+0x20],0x13
100839a1 mov DWORD PTR [eax+0x28],0x5
100839a8 mov eax,0x1
100839ae ret 0x4
10083745 cmp DWORD PTR [esi+0x140],0x29a
1008374f mov DWORD PTR [esi+0x128],0x0
10083759 sete al
1008375c mov DWORD PTR [esi+0x1f8],0x0
10083766 cmp DWORD PTR [esi+0x1e4],0xfffffd66
10083770 mov DWORD PTR [esi+0x140],eax
10083778 mov DWORD PTR [esi+0x1e4],0x0
1008378e mov BYTE PTR [esi+0x178],0x0
10083795 cmp BYTE PTR [ecx+eax*1+0x3f4],0x0
1008379f mov BYTE PTR [ecx+eax*1+0x3f4],0x1
100837be push 0x101af530
100837c3 push 0x2
100837c5 push 0x101be3ec
100837e1 push 0x2
100837e3 push 0x101a9af4
10083812 push 0x1
10083814 push 0x101be3ec
10083830 push 0x1
10083832 push 0x101a9af4
10084ae0 mov ecx,DWORD PTR [edi+eax*4+0x2540]
10084ae9 jle 0x10084c1d
10084af5 cmp eax,0x1
10084af8 je 0x10084c1d
10084afe cmp eax,0x2
10084b01 jg 0x10084c1d
10084b28 ja 0x10084c1d
10084b39 ja 0x10084c1d
10084b45 mov eax,0x12
10084b4a sub eax,edx
10084b4c cmp eax,ecx
10084b4e jge 0x10084b58
10084b52 je 0x10084c1d
10084b58 cmp BYTE PTR [esi+0x1a4],0x0
10084b65 cmp BYTE PTR [esi+0x178],0x0
10084b6f mov BYTE PTR [esi+0x1a4],0x1
10084b78 mov DWORD PTR [esi+0x128],0x2
10084b84 mov DWORD PTR [esi+0x1f8],0x0
10084b94 push 0x101be470
10084ba1 push 0x0
10084ba3 push 0x0
10084ba5 mov DWORD PTR [esi+0x1e4],0x0
10084baf push 0x6
10084bb7 call DWORD PTR ds:0x10223070
10084bbd add esp,0x4
10084bc6 add esp,0x4
10084bcb fstp DWORD PTR [esp]
10084bce push 0x6
10084bd0 push 0x12
10084bda push 0x101be47c
10084beb mov DWORD PTR [esi+0x1e4],0x0
10084bf5 push 0x7
10084bfd call DWORD PTR ds:0x10223070
10084c03 add esp,0x4
10084c0c add esp,0x4
10084c11 fstp DWORD PTR [esp]
10084c14 push 0x7
10084c16 push 0x12
10083e70 push DWORD PTR ds:0x10226668
10083e8e call DWORD PTR ds:0x1022301c
10083ea1 call DWORD PTR ds:0x1022301c
10083eb4 call DWORD PTR ds:0x1022301c
10083eba push DWORD PTR [esi+0x188]
10083ec6 push 0x1
10083ed4 mov eax,DWORD PTR [esi+0x160]
10083ee5 push DWORD PTR ds:0x102265cc
10083ef6 mov DWORD PTR [esp],0x43af0000
10083f24 movd xmm0,DWORD PTR [esi+0x188]
10083f2c cvtdq2ps xmm0,xmm0
10083f36 push 0x8
10083f38 movss DWORD PTR [eax+0x274],xmm0
10083f42 call DWORD PTR [eax+0x198]
10083f48 mov BYTE PTR [esi+0x178],0x1
10083f61 addsd xmm0,QWORD PTR ds:0x101a1378
10083f6d movss DWORD PTR [esi+0x1d4],xmm0
10083f75 movss DWORD PTR [esi+0x1d0],xmm0
10083f7d movss DWORD PTR [esi+0x1cc],xmm0
10083f88 push DWORD PTR [eax+0x21c]
10083f97 call DWORD PTR ds:0x10223070
10083f9d add esp,0x4
10083fae fadd DWORD PTR [eax]
10083fb0 fstp DWORD PTR [esi+0x1d8]
10083ba0 push DWORD PTR ds:0x10226668
10083bb1 mov DWORD PTR [esp],0x0
10083bbe mov DWORD PTR [esp],0x0
10083bcb mov DWORD PTR [esp],0x0
10083bd8 push 0x0
10083be0 push 0x0
10083bff push DWORD PTR ds:0x102265cc
10083c10 mov DWORD PTR [esp],0x43af0000
10083c42 push 0xc
10083c47 mov DWORD PTR [eax+0x274],0x42b40000
10083c53 call DWORD PTR [eax+0x198]
10083c59 mov BYTE PTR [esi+0x178],0x0
10083c72 addsd xmm0,QWORD PTR ds:0x101a1378
10083c7e movss DWORD PTR [esi+0x1d4],xmm0
10083c86 movss DWORD PTR [esi+0x1d0],xmm0
10083c8e movss DWORD PTR [esi+0x1cc],xmm0
10083cbf fadd DWORD PTR [eax]
10083cc1 fstp DWORD PTR [esi+0x1d8]
10083fd3 cmp eax,0x2
10083fd8 cmp DWORD PTR [esi+0x1f0],0x0
10083fe5 mov DWORD PTR [esi+0x128],0x0
10084016 jbe 0x10084088
1008401f jbe 0x10084088
10084028 jbe 0x10084088
1008404d jp 0x10084088
10084061 mov eax,DWORD PTR [eax+0x184]
10084067 or eax,DWORD PTR [ecx+0x22b4]
1008406d or eax,DWORD PTR [ecx+0x22b0]
10084073 test al,0x40
1008407b mov BYTE PTR [esi+0x178],0x0
10084082 call DWORD PTR [eax+0x130]
10084088 cmp BYTE PTR [esi+0x1a4],0x0
1008409b cmp BYTE PTR [ecx+0x1ee8],0x0
100840a9 movss xmm0,DWORD PTR [ecx+0x1ee4]
100840b8 ja 0x1008411c
100840c5 ja 0x1008411c
100840d2 ja 0x1008411c
100840df ja 0x1008411c
10084100 mov BYTE PTR [esi+0x178],0x0
10084107 call DWORD PTR [eax+0x130]
1008410f mov BYTE PTR [esi+0x1a4],0x0
10084116 call DWORD PTR [eax+0x1c0]
1008411c cmp DWORD PTR [esi+0x140],0x2
1008412b push 0x80
1008414f mov DWORD PTR [esp+0x4],0x3f000000
10084157 mov DWORD PTR [esp],0x3f000000
10084173 test DWORD PTR [eax+0x22b0],0x801
10084183 inc DWORD PTR [esi+0x148]
1008418c mov DWORD PTR [esp+0x4],0x40000000
10084194 mov DWORD PTR [esp],0x3e19999a
1008419b push 0x9
1008419d push 0x5
100841a5 add esp,0x4
100841af movss DWORD PTR [esp],xmm0
100841b4 push 0x9
100841b6 push 0x5
100841be add esp,0x4
100841d4 movss DWORD PTR [esp],xmm0
100841ec cmp eax,0x2
100841fe add eax,0x5a
1008421f push 0x101a8b30
1008423a cmp eax,DWORD PTR [esi+0x144]
10084240 jl 0x1008424c
10084246 call DWORD PTR [eax+0x17c]
1008424c cmp DWORD PTR [esi+0x140],0x1
10084277 jbe 0x100842ec
10084284 addsd xmm0,QWORD PTR ds:0x101a9900
100842a4 addsd xmm0,QWORD PTR ds:0x101a1e28
100842c6 mov DWORD PTR [esi+0x128],0x0
100842d0 addsd xmm0,QWORD PTR ds:0x101a9900
100842fc jbe 0x10084316
10084306 mov DWORD PTR [esi+0x140],0x2
10084310 call DWORD PTR [eax+0x178]
10084331 addss xmm0,xmm1
10084341 sqrtsd xmm0,xmm0
1008434c cmp DWORD PTR [esi+0x1f0],0x0
10084353 cvtsd2ss xmm0,xmm0
10084363 cmp DWORD PTR [esi+0x140],0x0
10084370 cmp DWORD PTR [esi+0x128],0x2
1008438d jbe 0x10084775
100843a2 cmp BYTE PTR [esi+0x178],0x0
100843bf jbe 0x10084457
100843da push 0x10
100843dc mov DWORD PTR [esi+0x128],0x5
10084429 mulsd xmm1,QWORD PTR ds:0x101a1e48
1008443c movss DWORD PTR [esi+0x1cc],xmm0
10084449 addss xmm2,DWORD PTR [eax]
1008444d movss DWORD PTR [esi+0x12c],xmm2
10084468 push 0x11
100844a9 addss xmm0,DWORD PTR [eax]
100844be mov DWORD PTR [esi+0x128],0x0
100844c8 movss DWORD PTR [esi+0x1d8],xmm1
100844ee test DWORD PTR [eax+0x1a8],0x40000
1008451e push 0xd
10084520 mov DWORD PTR [esi+0x128],0x1
10084570 mulsd xmm1,QWORD PTR ds:0x101a1e48
10084589 movss DWORD PTR [esi+0x1d0],xmm0
10084591 movss DWORD PTR [esi+0x1cc],xmm0
100845a1 mulss xmm2,DWORD PTR ds:0x101a1dd8
100845ad movss DWORD PTR [esi+0x12c],xmm0
100845c1 movss DWORD PTR [esi+0x1d8],xmm2
10084615 jbe 0x100846b3
1008463d sqrtsd xmm0,xmm0
1008464f ucomiss xmm0,xmm1
10084656 jnp 0x100846b6
10084660 push 0xe
100846ab movss DWORD PTR [esi+0x12c],xmm0
100846ca jb 0x10084775
100846e0 jbe 0x10084775
10084702 push 0xf
10084746 addss xmm0,DWORD PTR [eax]
1008474a movss DWORD PTR [esi+0x1d0],xmm0
10084752 movss DWORD PTR [esi+0x1cc],xmm0
10084763 mov DWORD PTR [esi+0x128],0x0
1008476d movss DWORD PTR [esi+0x1d8],xmm1
100857c0 ret 0x0
1011d589 call DWORD PTR [eax+0x1d4]
100f5da0 xor eax,eax
100f5da2 cmp BYTE PTR [ecx+0x3aa],al
100f5da8 setne al
1000f39d cmp eax,DWORD PTR [ecx+0xa4]
1000f3a3 jge 0x1000f3d4
1000f3ab imul eax,eax,0xb0
1000f3b7 cmp eax,0x1
1000f3ba jle 0x1000f3d4
1000f3c4 divss xmm0,DWORD PTR [edx+ecx*1+0x20]
1000f3cf fld DWORD PTR [ebp+0x8]
1000f3d4 fldz
''')
# Repeated script blocks are byte-identical up to address translation; verify both copies explicitly.
for base in [0x10083a00,0x10083cd0]:
 for off,t in {0x1f:'push 0x101aec48',0x39:f'je {base+0x6c:#x}',0x63:'fstp DWORD PTR [esi+0x17c]',0x84:'push 0x101aec5c',0x9a:f'je {base+0xcd:#x}',0xc4:'fstp DWORD PTR [esi+0x180]',0xe5:'push 0x101aec6c',0xfb:f'je {base+0x12e:#x}',0x125:'fstp DWORD PTR [esi+0x184]',0x146:'push 0x101aec7c',0x15c:f'je {base+0x18f:#x}',0x189:'mov DWORD PTR [esi+0x188],eax'}.items():expected[base+off]=t
 for off in [0x24,0x58,0x89,0xb9,0xea,0x11a,0x14b,0x17b]:rel(base+off,0x100dff70)
 for off in [0x5e,0xbf,0x120]:rel(base+off,0x1016f5ec)
 rel(base+0x181,0x1016b55e)
for a,t in expected.items():at(a,t)
calls={0x100837d1:0x1011c1a0,0x100837ef:0x1011c1a0,0x10083820:0x1011c1a0,0x1008383e:0x1011c1a0,0x10084b99:0x100ea240,0x10084bdf:0x100ea240,0x10084bc1:0x1000f390,0x10084c07:0x1000f390,0x10084bd2:0x1011c560,0x10084c18:0x1011c560,0x10083fa1:0x1000f390,0x10083cb2:0x1000f390,0x10084165:0x10119c00,0x100841da:0x10119de0,0x1008422c:0x100fc9f0,0x10084347:0x1016be90,0x10084643:0x1016be90,0x10084395:0x100f5da0,0x1008440e:0x1000f390,0x10084492:0x1000f390,0x10084552:0x1000f390,0x1008468a:0x1000f390,0x1008472c:0x1000f390,0x10084777:0x1011d560}
for a in [0x10084798,0x100847a2,0x100847ac,0x100847f2,0x100847ff,0x1008480f]:calls[a]=0x10116990
for a in [0x100847bf,0x100847d2]:calls[a]=0x10116940
for a in [0x10084819,0x10084823,0x1008482d,0x10084837,0x10084841,0x1008484b]:calls[a]=0x10116a30
for a,d in calls.items():rel(a,d)
rel(0x100853b2,0x1011d150,0xe9)
assert [q['value']for q in e['constants']]==[0.,-2.,.3,.33,.35,.5,.5]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['weapon_vp70','models/weapons/vp70/w_vp70.mdl','inventoryitems/weapons/weapon_vp70.txt','models/weapons/vp70/v_vp70.mdl','models/null.mdl','police/models/weapons/vp70/p_vp70.mdl','models/shell.mdl','models/w_9mmclip.mdl','weapons/item_get.wav','weapons/vp70/vp70_cock.wav','weapons/vp70/vp70_magin.wav','weapons/vp70/vp70_magout.wav','weapons/vp70/vp70_draw_first_seq.wav','weapons/vp70/vp70_fire.wav','vp70','mp5','vp70_reload','vp70_reload_empty','ironsight_forward','ironsight_right','ironsight_up','ironsight_zoom','ironsights_toggle','weapons/mobile/punch_swing.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
slots={8:0x1011f680,0x2c:0x100852a0,0x30:0x10084790,0x12c:0x10083cd0,0x130:0x10083a00,0x13c:0x10083940,0x140:0x1011c020,0x144:0x10083740,0x158:0x10083fc0,0x178:0x100853f0,0x17c:0x10085570,0x198:0x1011f5d0,0x1c0:0x10084ad0,0x1c4:0x100857c0,0x1d0:0x1001f050,0x1d4:0x10083850}
assert len(e['vtables'])==1 and e['vtables'][0]['address']=='0x101be1a4'
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,d in slots.items():assert struct.unpack('<I',raw(0x101be1a4+off,4))[0]==d
fields={}
for q in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert string(nm)==q['name'];fields[q['table'],off]=q['name']
for k,v in {('ENTVARS',0x168):'frags',('ENTVARS',0x160):'renderfx',('ENTVARS',0x274):'vuser2',('PLAYER',0x3f4):'m_bFirstDeploy',('PLAYER',0x1ee8):'m_bInPhoneCall',('WEAPON',0x1a4):'m_bWaitingToReloadIronsights',('WEAPON',0x1f4):'m_iDefaultAmmo',('ITEM',0x128):'m_iSprintState',('ITEM',0x12c):'m_iNextSprintAnim'}.items():assert fields[k]==v
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,name in {0x10222f50:'pfnSetModel',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223008:'pfnWriteByte',0x1022301c:'pfnWriteCoord',0x1022302c:'pfnCVarGetFloat',0x10223070:'pfnGetModelPtr',0x102230b0:'pfnRandomLong'}.items():assert api[(a-0x10222f48)//4]==name
assert {k:((f&0x44).bit_count()%2==0)for k,f in [('zero',0x40),('less',1),('greater',0),('NaN',0x45)]}==dict(zero=False,less=True,greater=True,NaN=True)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==9 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS VP70 lifecycle:9 primary (8 new+1 refined),3 support+1 bounded shared-frame call;12 C/13 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(calls)+24} direct calls+FallInit jump;constants,16 vtable slots,descriptors,ABI/protocol/FP gates checked. Static only.')

