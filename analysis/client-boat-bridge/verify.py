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

assert e['primary']=='1006e530 1006fa50 1006e9c0 100716f0 10086190'.split()
assert e['module']=='client' and not e['target_executed'] and len(e['source_c'])==12 and len(e['ranges'])==12
meta=json.loads((R/'decompiled/client/captures/boat-bridge-native/capture.json').read_text(encoding='utf8'));rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={q['evidence_id']:q for q in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==5
for f in meta['functions']:
 q=records[f['evidence_id']];info=records[f['info_evidence_id']]
 for r in [q,info]:assert r['subject']['digest']['sha256']==e['sha256'] and r['parameters']['procedure']==f['procedure'] and r['provider']['id']=='ghidra' and r['provider']['version']=='12.1.4'
 assert q['operation']=='procedure_pseudo_code' and info['operation']=='procedure_info'
 c=R/'decompiled/client/captures/boat-bridge-native'/f['file'];assert sha(c)==f['sha256'] and c.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode('utf8')
 a=f['procedure'].split(':')[-1];body=info['normalized_result']['body'];assert info['normalized_result']['entrypoint']==a and body['available'] and body['contains_entry']
 assert [(int(t['start'],16),int(t['end'],16)+1)for t in body['ranges']]==[(int(t['start'],16),int(t['end_exclusive'],16))for t in e['ranges']if t['entry']==a]
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
assert not json.loads((P/'rea-close.json').read_text()).get('isError',False)
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
for base in [0x1006e530,0x1006e9c0]:
 for off,t in {3:'push DWORD PTR [ebp+0x10]',6:'push DWORD PTR [ebp+0xc]',9:'push DWORD PTR [ebp+0x8]',0xc:'push 0x1018a0c0',0x16:'add esp,0x10',0x1a:'ret'}.items():expected[base+off]=t
spec("""
1006fa53 push DWORD PTR [ebp+0x10]
1006fa56 push DWORD PTR [ebp+0x14]
1006fa66 test eax,eax
1006fa68 jg 0x1006fa7b
1006fa6a mov DWORD PTR ds:0x10542bbc,0x0
1006fa74 mov eax,0x1
1006fa7a ret
1006fa7b push eax
1006fa7c call DWORD PTR ds:0x101b26dc
1006fa82 mov ds:0x10542bbc,eax
1006fa8a mov eax,0x1
1006fa90 ret
100716f6 push DWORD PTR [ebp+0x10]
100716f9 push DWORD PTR [ebp+0x14]
10071706 fstp DWORD PTR [ebp-0x4]
1007170e fstp DWORD PTR [ebp-0x8]
10071716 fstp DWORD PTR [ebp-0xc]
1007171e sub esp,0x8
10071721 movd xmm0,eax
10071725 mov eax,esp
10071727 cvtdq2ps xmm0,xmm0
1007172a movss DWORD PTR [esp+0xc],xmm0
10071730 movss xmm0,DWORD PTR [ebp-0x4]
10071735 movss DWORD PTR [eax],xmm0
10071739 movss xmm0,DWORD PTR [ebp-0x8]
1007173e movss DWORD PTR [eax+0x4],xmm0
10071743 movss xmm0,DWORD PTR [ebp-0xc]
10071748 movss DWORD PTR [eax+0x8],xmm0
10071752 add esp,0x10
10071755 mov eax,0x1
1007175d ret
10086193 mov eax,ds:0x10543398
10086198 movss xmm0,DWORD PTR [eax+0xc]
1008619d ucomiss xmm0,DWORD PTR ds:0x1013ccec
100861a4 lahf
100861a5 test ah,0x44
100861a8 jnp 0x100862a6
100861ae cmp DWORD PTR ds:0x1054504c,0xfa0
100861b8 jl 0x100861ca
100861ba push 0x10150fe0
100861bf call DWORD PTR ds:0x101b26a8
100861c9 ret
100861ca mov eax,ds:0x10190248
100861d0 cmp eax,DWORD PTR ds:0x10190240
100861d6 je 0x10086297
100861dc mov ecx,DWORD PTR ds:0x1019023c
100861e2 imul edx,eax,0x34
100861e5 mov eax,DWORD PTR [ecx]
100861e7 mov esi,DWORD PTR [edx+ecx*1]
100861ea mov DWORD PTR [edx+ecx*1],eax
100861ed mov eax,ds:0x1019023c
100861f2 mov ecx,DWORD PTR ds:0x10190248
100861f8 mov DWORD PTR [eax],ecx
100861fa mov ecx,DWORD PTR ds:0x1019023c
10086200 mov DWORD PTR ds:0x10190248,esi
10086206 imul eax,DWORD PTR [ecx],0x34
10086209 lea esi,[ecx+0x4]
1008620c add esi,eax
1008620e je 0x10086297
10086214 mov DWORD PTR [esi+0x14],0x3f800000
1008621b movss xmm0,DWORD PTR [ebp+0x8]
10086220 movss DWORD PTR [esi+0x8],xmm0
10086225 movss xmm0,DWORD PTR [ebp+0xc]
1008622a movss DWORD PTR [esi+0xc],xmm0
1008622f movss xmm0,DWORD PTR [ebp+0x10]
10086234 movss DWORD PTR [esi+0x10],xmm0
10086239 movss xmm0,DWORD PTR [ebp+0x10]
1008623e cvtps2pd xmm0,xmm0
10086241 addsd xmm0,QWORD PTR ds:0x1013c700
10086249 cvtpd2ps xmm0,xmm0
1008624d movss DWORD PTR [esi+0x10],xmm0
10086252 call DWORD PTR ds:0x101b26e0
1008625b fstp DWORD PTR [esi]
1008625d mov DWORD PTR [esp+0x4],0x3f800000
10086265 mov DWORD PTR [esp],0x3f333333
1008626c call DWORD PTR ds:0x101b2714
10086272 cvttss2si eax,DWORD PTR [ebp+0x14]
1008627a mov DWORD PTR [esi+0x18],0x2
10086281 mov DWORD PTR [esi+0x1c],0x0
10086288 fstp DWORD PTR [esi+0x4]
1008628b mov DWORD PTR [esi+0x20],eax
1008628e inc DWORD PTR ds:0x1054504c
10086296 ret
10086297 push 0x10151000
1008629c call DWORD PTR ds:0x101b26a8
100862a7 ret
10080853 mov eax,DWORD PTR [ebp+0xc]
10080856 mov ds:0x105440b8,eax
1008085b mov eax,DWORD PTR [ebp+0x8]
1008085e mov DWORD PTR ds:0x105440bc,0x0
10080868 mov DWORD PTR ds:0x105440c0,0x0
10080872 mov ds:0x105440b4,eax
10080878 ret
10080a17 lea esi,[ecx+0x2]
10080a1a cmp esi,DWORD PTR ds:0x105440b8
10080a20 jle 0x10080a31
10080a22 mov DWORD PTR ds:0x105440c0,0x1
10080a2c or eax,0xffffffff
10080a3f mov DWORD PTR ds:0x105440bc,esi
10080a56 movsx eax,cx
1008091d cvtdq2pd xmm0,xmm0
10080921 mulsd xmm0,QWORD PTR ds:0x1013ee58
10080929 cvtpd2ps xmm0,xmm0
10080932 fld DWORD PTR [ebp-0x4]
10080938 ret
1006d289 push 0x1006e530
1006d28e push 0x1014e9d8
1006d293 call DWORD PTR ds:0x101b2650
1006d29c push 0x1006e9c0
1006d2a1 push 0x1014e9e0
1006d2a6 call DWORD PTR ds:0x101b2650
10073700 cmp DWORD PTR ds:0x10542bbc,0x0
10073707 je 0x10073765
10073709 test BYTE PTR ds:0x10543428,0x1
10073710 je 0x10073720
10073712 push 0x1014f060
10073717 call DWORD PTR ds:0x101b2654
10073720 test BYTE PTR ds:0x10543434,0x1
10073727 je 0x10073737
10073729 push 0x1014f068
1007372e call DWORD PTR ds:0x101b2654
10073737 test BYTE PTR ds:0x10543458,0x1
1007373e je 0x1007374e
10073740 push 0x1014f074
10073745 call DWORD PTR ds:0x101b2654
1007374e test BYTE PTR ds:0x10543464,0x1
10073755 je 0x10073765
10073757 push 0x1014f080
1007375c call DWORD PTR ds:0x101b2654
10079f95 push 0x1
10079f97 push 0x1013c8c4
10079f9c push 0x1014fc08
10079fa6 call DWORD PTR ds:0x101b2640
10079fb8 mov ds:0x10543398,eax
1001d5a7 mov ecx,0x65
1001d5ac mov eax,DWORD PTR [ebp+0x8]
1001d5b3 mov edi,0x101b2608
1001d5b8 rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
""")
for a,t in expected.items():at(a,t)
direct={0x1006e541:0x1006fa50,0x1006e9d1:0x100716f0,0x1006fa59:0x10080850,0x1006fa61:0x10080a10,0x100716fc:0x10080850,0x10071701:0x10080910,0x10071709:0x10080910,0x10071711:0x10080910,0x10071719:0x10080a10,0x1007174d:0x10086190}
for a,d in direct.items():rel(a,d)
primary_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in primary_ranges)}==direct
literals={0x1014e9d8:'Boat',0x1014e9e0:'Ripple',0x1014f060:'boatup',0x1014f068:'boatdown',0x1014f074:'boatleft',0x1014f080:'boatright',0x10150fe0:'Rain error: FX limit overflow!\n',0x10151000:'Rain error: failed to allocate FX object!\n',0x1014fc08:'cl_ripples',0x1013c8c4:'1'}
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
for a,t in literals.items():assert string(a)==t
for a,f,v in [(0x1013ccec,'f',0.0),(0x1013c700,'d',0.5),(0x1013ee58,'d',0.125)]:assert struct.unpack('<'+f,raw(a,struct.calcsize(f)))[0]==v
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')];names=[m[1]for line in hdr.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,n in {0x101b2640:'pfnRegisterVariable',0x101b2650:'pfnHookUserMsg',0x101b2654:'pfnServerCmd',0x101b26dc:'GetEntityByIndex',0x101b26a8:'Con_Printf',0x101b26e0:'GetClientTime',0x101b2714:'pfnRandomFloat'}.items():assert names[(a-0x101b2608)//4]==n
# Explicit malformed payload cases derived from reader instructions, not live game tests.
def readshort(data,cursor):
 if cursor+2>len(data):return -1,cursor,True
 return struct.unpack_from('<h',data,cursor)[0],cursor+2,False
for size in range(9):
 data=struct.pack('<hhhh',8,16,24,60)[:size];cursor=0;values=[];bad=False
 for i in range(4):v,cursor,b=readshort(data,cursor);values.append(v);bad|=b
 assert cursor==min(8,size//2*2) and bad==(size<8)
 assert values==[([8,16,24,60][i]if (i+1)*2<=size else -1)for i in range(4)]
for wire,signed,attach in [(0,0,False),(1,1,True),(32767,32767,True),(32768,-32768,False),(65535,-1,False)]:
 v,_,bad=readshort(struct.pack('<H',wire),0);assert v==signed and(v>0)==attach and not bad
# AH/ZF/PF pattern of the cvar gate: equal skips; unordered and nonzero proceed.
for ah,skip in [(0x40,True),(0x00,False),(0x45,False)]:assert (((ah&0x44).bit_count()%2)==1)==skip
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==5 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all(q['module']=='client' and all((R/f).is_file()for f in q['evidence_paths'])for q in notes)
print(f'PASS Boat/Ripple client: 5 new captured functions/12 C/12 ASM/{rows} byte rows; {len(expected)} instruction checkpoints,10 primary calls,REA full-body provenance,7 API slots,wire boundaries and cvar gate; static only')
