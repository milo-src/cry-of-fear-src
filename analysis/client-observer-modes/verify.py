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

assert e['primary']=='10076860 10077540 10077b40'.split()
assert len(e['source_c'])==5 and len(e['ranges'])==8 and not e['target_executed']
meta=json.loads((R/'decompiled/client/captures/observer-modes-native/capture.json').read_text(encoding='utf8'))
records={q['evidence_id']:q for q in json.loads((P/'rea-evidence.json').read_text(encoding='utf8'))['records']}
assert len(meta['functions'])==3 and len(records)==6 and meta['binary_sha256']==e['sha256']
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
assert not json.loads((P/'rea-close.json').read_text()).get('isError',False)
for f in meta['functions']:
 q=records[f['evidence_id']];info=records[f['info_evidence_id']]
 for r in [q,info]:assert r['subject']['digest']['sha256']==e['sha256'] and r['parameters']['procedure']==f['procedure'] and r['provider']['id']=='ghidra' and r['provider']['version']=='12.1.4'
 c=R/'decompiled/client/captures/observer-modes-native'/f['file'];assert sha(c)==f['sha256'] and c.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode('utf8')
 a=f['procedure'].split(':')[-1];body=info['normalized_result']['body'];assert info['normalized_result']['entrypoint']==a and body==e['provider_bodies'][a]
 captured=[(int(t['start'],16),int(t['end_exclusive'],16))for t in e['ranges']if t['entry']==a]
 provider=[(int(t['start'],16),int(t['end'],16)+1)for t in body['ranges']]
 if a=='0x10077540':
  assert provider==[(0x10077540,0x10077603),(0x100777b4,0x100777d5)] and captured==[(0x10077540,0x100777d5)]
  assert 'Could not recover jumptable at 0x100775fc' in q['normalized_result'] and 'partial provider C'in f['coverage']
 else:assert captured==provider
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10076871 mov ebx,ecx
10076873 call DWORD PTR ds:0x101b2768
1007687b jne 0x100768ae
1007687d movzx eax,BYTE PTR [ebp+0x8]
10076881 push eax
10076885 push 0x1014f5ac
10076894 call DWORD PTR ds:0x101b2654
100768ab ret 0x4
100768ae mov eax,ds:0x105593bc
100768b3 mov ecx,0x1
100768ba mov DWORD PTR ds:0x105593bc,0x0
100768c5 cmovne ecx,eax
100768c8 movzx eax,BYTE PTR [ebp+0x8]
100768cc xor eax,0x1
100768cf mov DWORD PTR [ebp-0x2c],ecx
100768d2 mov esi,ecx
100768d4 mov ecx,DWORD PTR ds:0x101b2600
100768db lea eax,[eax*2-0x1]
100768e2 mov DWORD PTR [ebp-0x28],eax
100768f0 add esi,DWORD PTR [ebp-0x28]
100768f3 cmp esi,0x40
100768f6 jle 0x100768ff
100768f8 mov esi,0x1
100768fd jmp 0x10076905
100768ff cmp esi,0x1
10076902 cmovl esi,eax
10076906 call DWORD PTR ds:0x101b26dc
1007690f mov edi,eax
10076911 mov ecx,ebx
10076913 push edi
10076919 test al,al
1007691b jne 0x1007692f
1007691d mov eax,0x40
10076922 cmp esi,DWORD PTR [ebp-0x2c]
10076925 jne 0x100768f0
10076927 mov esi,DWORD PTR ds:0x105593bc
1007692f mov DWORD PTR ds:0x105593bc,esi
10076935 test esi,esi
10076937 jne 0x100769a1
10076939 push 0x1014f5bc
1007693e call DWORD PTR ds:0x101b26ac
10076944 movss xmm0,DWORD PTR [ebx+0xf18]
1007694f movss DWORD PTR ds:0x10559540,xmm0
10076957 movss xmm0,DWORD PTR [ebx+0xf1c]
1007695f movss DWORD PTR ds:0x10559544,xmm0
10076967 movss xmm0,DWORD PTR [ebx+0xf20]
1007696f movss DWORD PTR ds:0x10559548,xmm0
10076977 movss xmm0,DWORD PTR [ebx+0xf24]
1007697f movss DWORD PTR ds:0x1055954c,xmm0
10076987 movss xmm0,DWORD PTR [ebx+0xf28]
1007698f movss DWORD PTR ds:0x10559550,xmm0
10076997 movss xmm0,DWORD PTR [ebx+0xf2c]
1007699f jmp 0x100769f9
100769a1 movss xmm0,DWORD PTR [edi+0xb48]
100769b1 movss xmm0,DWORD PTR [edi+0xb4c]
100769c1 movss xmm0,DWORD PTR [edi+0xb50]
100769d1 movss xmm0,DWORD PTR [edi+0xb54]
100769e1 movss xmm0,DWORD PTR [edi+0xb58]
100769f1 movss xmm0,DWORD PTR [edi+0xb5c]
10076a00 movss DWORD PTR ds:0x10559554,xmm0
10076a08 mov DWORD PTR ds:0x1055b5d4,0x1
10076a1b ret 0x4
10076e47 test esi,esi
10076e49 je 0x10076e7b
10076e4b cmp DWORD PTR [esi+0x4],0x0
10076e4f je 0x10076e7b
10076e51 cmp WORD PTR [esi+0x2ea],0x0
10076e59 je 0x10076e7b
10076e5b call DWORD PTR ds:0x101b26d4
10076e61 cmp esi,eax
10076e63 je 0x10076e7b
10076e65 mov eax,DWORD PTR [esi]
10076e67 lea eax,[eax+eax*4]
10076e6a cmp DWORD PTR [eax*4+0x10556cb0],0x0
10076e72 je 0x10076e7b
10076e74 mov al,0x1
10076e78 ret 0x4
10076e7b xor al,al
10076e7f ret 0x4
100a8f83 mov ebx,ecx
100a8f85 mov edi,0x1
100a8f8a mov esi,0x10556cca
100a8f90 lea eax,[esi-0x6]
100a8f93 push eax
100a8f94 push edi
100a8f95 call DWORD PTR ds:0x101b265c
100a8f9e cmp BYTE PTR [esi],0x0
100a8fa1 je 0x100a8faf
100a8fa3 mov eax,DWORD PTR [ebx+0x13e0]
100a8fa9 mov DWORD PTR [eax+0x26850],edi
100a8faf add esi,0x14
100a8fb2 inc edi
100a8fb3 cmp esi,0x105571b6
100a8fb9 jl 0x100a8f90
100a8fbe ret
10077556 mov edi,DWORD PTR [ebp+0x8]
10077559 mov esi,ecx
1007755b mov ecx,DWORD PTR [ebp+0xc]
1007755e cmp edi,0xffffffff
10077561 cmove edi,DWORD PTR ds:0x105593b8
10077568 mov eax,DWORD PTR [esi+0xf10]
1007756e cmp ecx,0xffffffff
10077571 jne 0x10077578
10077573 cvttss2si ecx,DWORD PTR [eax+0xc]
10077578 movd xmm0,ecx
1007757c lea ebx,[edi-0x1]
1007757f cvtdq2ps xmm0,xmm0
10077582 movss DWORD PTR [eax+0xc],xmm0
10077587 cmp ebx,0x5
1007758a ja 0x100777b4
10077590 cmp edi,DWORD PTR ds:0x105593b8
10077596 je 0x100777c2
1007759c call DWORD PTR ds:0x101b2768
100775a4 je 0x100777c2
100775aa mov ecx,DWORD PTR ds:0x105593bc
100775b2 jne 0x100775fc
100775b4 cmp edi,0x3
100775b7 je 0x100775fc
100775b9 push DWORD PTR [esi+0x1274]
100775bf call DWORD PTR ds:0x101b26dc
100775d0 test al,al
100775d2 je 0x100775ed
100775d4 mov ecx,DWORD PTR [esi+0x1274]
100775da mov DWORD PTR ds:0x105593bc,ecx
100775e0 mov eax,DWORD PTR [esi+0x1278]
100775e6 mov ds:0x105593c0,eax
100775ed push 0x0
100775ef mov ecx,esi
100775f6 mov ecx,DWORD PTR ds:0x105593bc
100775fc jmp DWORD PTR [ebx*4+0x100777d8]
10077603 mov DWORD PTR ds:0x105593b8,0x1
1007760d jmp 0x10077798
10077612 mov DWORD PTR ds:0x105593b8,0x2
1007761c jmp 0x10077798
10077621 mov DWORD PTR ds:0x105593b8,0x3
1007762b test ecx,ecx
1007762d je 0x10077677
1007762f push 0x1055954c
10077634 push 0x10559540
10077639 push 0x105595d8
1007763e push ecx
10077647 cmp BYTE PTR ds:0x1018d27c,0x0
1007764e jne 0x1007765e
10077650 push 0x1055954c
10077655 call DWORD PTR ds:0x101b2694
1007765e mov DWORD PTR ds:0x1055b5d4,0x1
10077668 jmp 0x10077781
1007766d mov DWORD PTR ds:0x105593b8,0x4
10077677 push 0xff
1007767c push 0xff
10077681 push 0xff
10077686 sub esp,0x10
10077689 mov DWORD PTR [esi+0x1254],0x18
10077693 mov eax,esp
10077695 mov DWORD PTR [esi+0x125c],0x0
1007769f mov DWORD PTR [esi+0x1258],0x30
100776a9 mov DWORD PTR [esi+0x1260],0x18
100776b3 push DWORD PTR [esi+0x1250]
100776b9 movups xmm0,XMMWORD PTR [esi+0x1254]
100776c0 movups XMMWORD PTR [eax],xmm0
100776c3 call DWORD PTR ds:0x101b263c
100776c9 add esp,0x20
100776cc lea eax,[ebp-0x84]
100776d2 push DWORD PTR ds:0x105593b8
100776d8 push 0x1014f5f0
100776e3 lea eax,[ebp-0x84]
100776e9 push eax
100776ef push eax
100776f0 push 0x4
100776f2 lea eax,[ebp-0x84]
100776f8 push 0x1014f600
10077710 mov al,BYTE PTR [ecx]
10077712 inc ecx
10077713 test al,al
10077715 jne 0x10077710
10077717 sub ecx,edx
10077720 lea eax,[ecx+0x1]
10077723 mov ecx,0x1018f19c
10077728 push eax
10077729 push 0x0
10077740 ret 0x8
10077743 mov DWORD PTR ds:0x105593b8,0x5
1007774f mov DWORD PTR ds:0x105593b8,0x6
10077759 mov eax,DWORD PTR [esi+0x5c8]
1007775f movq xmm0,QWORD PTR [esi+0x5bc]
10077767 mov DWORD PTR [esi+0xef0],eax
1007776d mov eax,DWORD PTR [esi+0x5c4]
10077773 movq QWORD PTR [esi+0xef4],xmm0
1007777b mov DWORD PTR [esi+0xefc],eax
10077781 mov eax,ds:0x105593b8
10077786 cmp eax,0x4
10077789 je 0x10077677
1007778f cmp eax,0x3
10077792 je 0x10077677
10077798 push 0x0
1007779a push 0x0
1007779c push 0x0
1007779e sub esp,0x10
100777a1 xorps xmm0,xmm0
100777a4 mov eax,esp
100777a6 movups XMMWORD PTR [esi+0x1254],xmm0
100777ad push 0x0
100777af jmp 0x100776b9
100777b4 push 0x1014f5d4
100777b9 call DWORD PTR ds:0x101b26a8
100777d2 ret 0x8
10077b43 mov eax,DWORD PTR [ecx+0xf10]
10077b49 cvttss2si eax,DWORD PTR [eax+0xc]
10077b4e inc eax
10077b4f cmp DWORD PTR ds:0x105593b8,0x5
10077b56 jge 0x10077b7c
10077b58 cmp eax,0x4
10077b5b jle 0x10077b6e
10077b5d xor ecx,ecx
10077b5f mov eax,0x3
10077b64 cmp BYTE PTR [ebp+0x8],cl
10077b67 cmovne eax,ecx
10077b6b ret 0x4
10077b6e cmp eax,0x1
10077b71 jne 0x10077b89
10077b73 mov eax,0x3
10077b79 ret 0x4
10077b7c cmp eax,0x2
10077b7f jle 0x10077b89
10077b81 xor eax,eax
10077b83 cmp BYTE PTR [ebp+0x8],al
10077b86 sete al
10077b8a ret 0x4
10091833 push 0x400
10091838 push 0x10556448
1009183d push DWORD PTR [ebp+0x8]
10091848 mov eax,0x10556448
1009184e ret
''')
for a,t in expected.items():at(a,t)
direct={0x1007688b:0x1000c900,0x100768a3:0x100b42c0,0x100768e5:0x100a8f80,0x10076914:0x10076e40,0x10076a13:0x100b42c0,0x100775cb:0x10076e40,0x100775f1:0x10076860,0x1007763f:0x100b24a0,0x100776de:0x1000c900,0x100776ea:0x10091830,0x100776fe:0x1000c900,0x1007772b:0x100919d0,0x10077738:0x100b42c0,0x100777ca:0x100b42c0,0x10091840:0x100918b0,0x1001d5d0:0x1004dfd0}
for a,d in direct.items():rel(a,d)
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)}==direct
targets=[0x10077603,0x10077612,0x10077621,0x1007766d,0x10077743,0x1007774f]
assert list(struct.unpack('<6I',raw(0x100777d8,24)))==targets
assert e['mode_dispatch']['targets']==[hex(a)for a in targets] and all(a in ins for a in targets)
# The function entry gates the only indirect jump to exactly six populated case entries.
assert [(a,t)for a,t in ins.items()if t.startswith('jmp DWORD')]==[(0x100775fc,'jmp DWORD PTR [ebx*4+0x100777d8]')]
assert not any('0x101b2654'in t for a,t in ins.items()if 0x10077540<=a<0x100777d5)
assert (0x105571b6-0x10556cca)//20==63 and 0x10556cca-6==0x10556cb0+20
assert 0x10556cb0+64*20+6==0x105571b6
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [string(a)for a in [0x1014f5ac,0x1014f5bc,0x1014f5d4,0x1014f5f0,0x1014f600]]==['follownext %i','No observer targets.\n','Invalid spectator mode.\n','#Spec_Mode%d','%c%s']
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')]
names=[]
for line in hdr.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)|struct\s+\w+\s*\*\s*(\w+)',line)
 if m:names.append(m[1]or m[2])
apis={0x101b263c:'pfnSetCrosshair',0x101b2640:'pfnRegisterVariable',0x101b2654:'pfnServerCmd',0x101b265c:'pfnGetPlayerInfo',0x101b2694:'SetViewAngles',0x101b26a8:'Con_Printf',0x101b26ac:'Con_DPrintf',0x101b26d4:'GetLocalPlayer',0x101b26dc:'GetEntityByIndex',0x101b2768:'IsSpectateOnly'}
for a,n in apis.items():assert names[(a-0x101b2608)//4]==n
assert re.search(r'pfnSetCrosshair\)\( HSPRITE hspr, wrect_t rc, int r, int g, int b \)',hdr)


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

assert ce['player']==4 and ce['curstate']+es['solid']==0x2ea and ce['origin']==0xb48 and ce['angles']==0xb54
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==3 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all((R/f).is_file()for r in notes for f in r['evidence_paths'])
print(f'PASS observer-modes:3 new C (2 full/1 provider-partial plus full native dispatch);5 C/8 ASM/{rows} byte rows,{len(expected)} checkpoints,{len(direct)} direct calls,{len(apis)} API slots;6 table cases;6 REA records;static only')
