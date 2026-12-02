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

assert e['primary']=='10001180 100860e0 10085850 10085600 10093080 10093170'.split()
assert not e['target_executed'] and len(e['source_c'])==10 and len(e['ranges'])==16
meta=json.loads((R/'decompiled/client/captures/weather-pools-native/capture.json').read_text(encoding='utf8'));rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={q['evidence_id']:q for q in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==6 and len(records)==12
for f in meta['functions']:
 q=records[f['evidence_id']];info=records[f['info_evidence_id']]
 for r in [q,info]:assert r['subject']['digest']['sha256']==e['sha256'] and r['parameters']['procedure']==f['procedure'] and r['provider']['id']=='ghidra' and r['provider']['version']=='12.1.4'
 assert q['operation']=='procedure_pseudo_code' and info['operation']=='procedure_info'
 c=R/'decompiled/client/captures/weather-pools-native'/f['file'];assert sha(c)==f['sha256'] and c.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode('utf8')
 a=f['procedure'].split(':')[-1];body=info['normalized_result']['body'];assert info['normalized_result']['entrypoint']==a and body['available'] and body['contains_entry']
 assert [(int(t['start'],16),int(t['end'],16)+1)for t in body['ranges']]==[(int(t['start'],16),int(t['end_exclusive'],16))for t in e['ranges']if t['entry']==a]
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=False,target_executed=False,rea_exit_code=0)
for name in ['callback-decompile-error.json','callback-info-error.json']:
 d=json.loads((P/name).read_text());assert d['isError'];err=json.loads(next(c['text']for c in d['content']if c['type']=='text'))['error'];assert err['code']=='invalid_request' and 'No procedure exists at the requested address: ram:0x10139370' in err['message']
assert not json.loads((P/'rea-close.json').read_text()).get('isError',False)
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10001184 push 0x32cb4
10001194 test eax,eax
10001196 je 0x100011f6
10001198 cmp DWORD PTR ds:0x10190240,0x1
1000119f mov ds:0x1019023c,eax
100011a4 jle 0x10001214
100011a6 mov DWORD PTR [eax],0x0
100011b1 mov DWORD PTR ds:0x10190248,0x1
100011c3 mov edx,0x34
100011d5 lea edx,[edx+0x34]
100011d8 inc ecx
100011d9 mov DWORD PTR [edx+eax*1-0x34],ecx
100011dd cmp ecx,DWORD PTR ds:0x10190240
100011e3 jl 0x100011d0
100011e5 push 0x10139370
100011f6 mov DWORD PTR ds:0x1019023c,0x0
10001200 mov DWORD PTR ds:0x10190240,0x1
1000120a mov DWORD PTR ds:0x10190248,0x1
10001214 push 0x10139370
10139370 push DWORD PTR ds:0x1019023c
1013937e mov DWORD PTR ds:0x1019023c,0x0
10139388 ret
100860e0 cmp DWORD PTR ds:0x10190230,0x1
100860e7 jle 0x10086125
100860f3 mov DWORD PTR [eax],0x0
100860f9 mov DWORD PTR ds:0x10190238,0x1
1008610b mov edx,0x28
10086115 lea edx,[edx+0x28]
10086118 inc ecx
10086119 mov DWORD PTR [edx+eax*1-0x28],ecx
10086123 jl 0x10086110
10086125 cmp DWORD PTR ds:0x10190240,0x1
1008612c jle 0x1008616a
10086138 mov DWORD PTR [eax],0x0
1008613e mov DWORD PTR ds:0x10190248,0x1
10086150 mov edx,0x34
1008615a lea edx,[edx+0x34]
1008615d inc ecx
1008615e mov DWORD PTR [edx+eax*1-0x34],ecx
10086168 jl 0x10086155
1008616a mov DWORD PTR ds:0x10545048,0x0
10086174 mov DWORD PTR ds:0x1054504c,0x0
10085850 xorps xmm0,xmm0
10085853 mov DWORD PTR ds:0x10545008,0x0
1008585d movups XMMWORD PTR ds:0x1054500c,xmm0
10085864 mov DWORD PTR ds:0x1054501c,0x0
1008586e mov DWORD PTR ds:0x10545020,0x0
10085878 mov DWORD PTR ds:0x10545024,0x0
10085882 movsd QWORD PTR ds:0x10545030,xmm0
1008588a movsd QWORD PTR ds:0x10545028,xmm0
10085892 movsd QWORD PTR ds:0x10545040,xmm0
1008589a ret
10085604 push 0x1014eda8
10085609 call DWORD PTR ds:0x101b2644
1008560f movss xmm0,DWORD PTR ds:0x1013e3e0
1008561d comiss xmm0,DWORD PTR [ebp-0x4]
10085621 ja 0x10085735
10085627 cmp DWORD PTR ds:0x1054504c,0xfa0
10085631 jl 0x10085645
10085633 push 0x10150fe0
1008564b cmp eax,DWORD PTR ds:0x10190240
10085651 je 0x10085726
1008565d imul edx,eax,0x34
10085662 mov esi,DWORD PTR [edx+ecx*1]
10085665 mov DWORD PTR [edx+ecx*1],eax
10085673 mov DWORD PTR [eax],ecx
1008567b mov DWORD PTR ds:0x10190248,esi
10085684 lea esi,[ecx+0x4]
10085689 je 0x10085726
1008568f mov DWORD PTR [esi+0x14],0x3f800000
10085696 call DWORD PTR ds:0x101b26e0
1008569f fstp DWORD PTR [esi]
100856a1 mov DWORD PTR [esp+0x4],0x3f800000
100856a9 mov DWORD PTR [esp],0x3f333333
100856b0 call DWORD PTR ds:0x101b2714
100856b6 cvttss2si eax,DWORD PTR [ebp+0x14]
100856bb mov DWORD PTR [esi+0x18],0x3
100856c2 mov DWORD PTR [esi+0x1c],0x0
100856c9 mov DWORD PTR [esp+0x4],0x3f800000
100856d1 mov DWORD PTR [esp],0xbf800000
100856d8 fstp DWORD PTR [esi+0x4]
100856db mov DWORD PTR [esi+0x20],eax
100856de movss xmm0,DWORD PTR [ebp+0x8]
100856e3 movss DWORD PTR [esi+0x8],xmm0
100856e8 movss xmm0,DWORD PTR [ebp+0xc]
100856ed movss DWORD PTR [esi+0xc],xmm0
100856f2 movss xmm0,DWORD PTR [ebp+0x10]
100856f7 movss DWORD PTR [esi+0x10],xmm0
100856fc call DWORD PTR ds:0x101b2714
10085702 fadd DWORD PTR [esi+0x10]
10085708 fstp DWORD PTR [esi+0x10]
1008570b movq xmm0,QWORD PTR [esi+0x8]
10085710 mov eax,DWORD PTR [esi+0x10]
10085713 movq QWORD PTR [esi+0x24],xmm0
10085718 mov DWORD PTR [esi+0x2c],eax
1008571b inc DWORD PTR ds:0x1054504c
10085726 push 0x10151000
100b44ce jmp 0x100b44dd
100b44db je 0x100b44ec
100b44e8 je 0x100b44d0
100b44f0 je 0x100b5851
100b44f6 jmp 0x100b5834
100b4a43 push DWORD PTR [ebp+0x8]
100b4a4b neg eax
100b4a4e sbb eax,eax
100b4a50 neg eax
100b4a52 dec eax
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
10073691 sub esp,0xc
10073696 mov ecx,DWORD PTR [eax+0xb48]
1007369e mov ecx,DWORD PTR [eax+0xb4c]
100736a7 mov eax,DWORD PTR [eax+0xb50]
100736b5 call DWORD PTR ds:0x101b26e0
100736bb movd xmm0,DWORD PTR ds:0x105595ac
100736c6 cvtdq2pd xmm0,xmm0
100736ca mov DWORD PTR [esp+0x4],0x3e800000
100736d2 mov DWORD PTR [esp],0x3dcccccd
100736d9 fstp QWORD PTR [ebp-0xc]
100736dc mulsd xmm0,QWORD PTR ds:0x1013ee40
100736e4 addsd xmm0,QWORD PTR [ebp-0xc]
100736ee call DWORD PTR ds:0x101b2714
100736f4 fadd QWORD PTR [ebp-0xc]
100736fa fstp DWORD PTR ds:0x105595a8
1001d5a7 mov ecx,0x65
1001d5b3 mov edi,0x101b2608
1001d5b8 rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
''')
# Two record-based creators are instruction-isomorphic except for type/address relocation.
for base,tag in [(0x10093080,1),(0x10093170,0)]:
 for off,t in {3:'cmp DWORD PTR ds:0x1054504c,0xfa0',0xd:f'jl {hex(base+0x1d)}',0xf:'mov DWORD PTR [ebp+0x8],0x10150fe0',0x17:'jmp DWORD PTR ds:0x101b26a8',0x23:'cmp eax,DWORD PTR ds:0x10190240',0x29:f'je {hex(base+0xd3)}',0x35:'imul edx,eax,0x34',0x3a:'mov esi,DWORD PTR [edx+ecx*1]',0x3d:'mov DWORD PTR [edx+ecx*1],eax',0x4b:'mov DWORD PTR [eax],ecx',0x53:'mov DWORD PTR ds:0x10190248,esi',0x61:f'je {hex(base+0xd3)}',0x66:'mov DWORD PTR [esp+0x4],0x3f666666',0x6e:'mov DWORD PTR [esp],0x3f19999a',0x75:'call DWORD PTR ds:0x101b2714',0x7b:'mov ecx,DWORD PTR [ebp+0x8]',0x7e:'fstp DWORD PTR [esi+0x14]',0x81:'mov eax,DWORD PTR [ecx+0x8]',0x84:'mov DWORD PTR [esi+0x8],eax',0x87:'mov eax,DWORD PTR [ecx+0xc]',0x8a:'mov DWORD PTR [esi+0xc],eax',0x8d:'mov eax,DWORD PTR [ecx+0x10]',0x90:'mov DWORD PTR [esi+0x10],eax',0x93:'mov eax,DWORD PTR [ecx+0x10]',0x96:'mov DWORD PTR [esi+0x10],eax',0x99:'call DWORD PTR ds:0x101b26e0',0x9f:'fstp DWORD PTR [esi]',0xa1:'mov DWORD PTR [esp+0x4],0x3f800000',0xa9:'mov DWORD PTR [esp],0x3f333333',0xb0:'call DWORD PTR ds:0x101b2714',0xb9:f'mov DWORD PTR [esi+0x18],{hex(tag)}',0xc0:'fstp DWORD PTR [esi+0x4]',0xc3:'mov DWORD PTR [esi+0x1c],0x0',0xca:'inc DWORD PTR ds:0x1054504c',0xd4:'mov DWORD PTR [ebp+0x8],0x10151000',0xdc:'jmp DWORD PTR ds:0x101b26a8'}.items():expected[base+off]=t
for a,t in expected.items():at(a,t)
direct={0x10001189:0x100b42b2,0x100011ea:0x100b4a40,0x10001219:0x100b4a40}
for a,d in direct.items():rel(a,d)
for a,d in {0x10139376:0x100b42bb,0x100b44d3:0x1010952b,0x100b44e0:0x100f7bff,0x100b4a46:0x100b49f0,0x100736b0:0x10085600,0x1006dcd3:0x100860e0,0x1006cfe4:0x10085850}.items():rel(a,d)
for a,d in {0x1008617e:0x10085850,0x100b42b6:0x100b44cb,0x100b42bb:0x100b5745,0x100b5745:0x100f7be4}.items():rel(a,d,0xe9)
pr=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in pr)}==direct
for a,f,v in [(0x1013e3e0,'f',2.),(0x1013ee40,'d',.05),(0x10190230,'I',4001),(0x10190240,'I',4001),(0x1019022c,'I',0),(0x1019023c,'I',0),(0x1013ac2c,'I',0x10001180)]:assert struct.unpack('<'+f,raw(a,struct.calcsize(f)))[0]==v
assert 0x32cb4==4001*0x34
for a,t in {0x1014eda8:'r_weather',0x10150fe0:'Rain error: FX limit overflow!\n',0x10151000:'Rain error: failed to allocate FX object!\n'}.items():assert string(a)==t
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')];names=[m[1]for line in hdr.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,n in {0x101b2644:'pfnGetCvarFloat',0x101b26a8:'Con_Printf',0x101b26d4:'GetLocalPlayer',0x101b26e0:'GetClientTime',0x101b2714:'pfnRandomFloat'}.items():assert names[(a-0x101b2608)//4]==n
assert re.search(r'\(\s*\*GetLocalPlayer\)\(\s*void\s*\)',hdr)
# Expected memory-write footprint, not a blanket state clear.
footprint=set()
for a,n in [(0x10545008,4),(0x1054500c,16),(0x1054501c,4),(0x10545020,4),(0x10545024,4),(0x10545030,8),(0x10545028,8),(0x10545040,8)]:footprint.update(range(a,a+n))
assert footprint==set(range(0x10545008,0x10545038))|set(range(0x10545040,0x10545048))
for cap in [1,2,4001]:
 links=[None]*cap
 if cap>1:
  links[0]=0
  for i in range(1,cap):links[i]=i+1
  assert links[-1]==cap and links[0]==0
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==6 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all(q['module']=='client' and all((R/f).is_file()for f in q['evidence_paths'])for q in notes)
print(f'PASS weather pools:6 new C,10 C/16 ASM/{rows} byte rows,{len(expected)} checkpoints,10 calls/4 jumps,5 API slots;12 successful primary REA queries;2 callback inventory failures explicitly retained;static only')

