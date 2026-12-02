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

assert e['primary']=='100e6e90 100e80b0 100e8440 100e87d0 1011c0c0 101191d0 1011c090 10118c20'.split()
assert not e['target_executed'] and len(e['ranges'])==len(e['source_c'])==19
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100e6e9d add eax,0x74
100e6eb1 call DWORD PTR [eax+0x228]
100e6ebc movss xmm0,DWORD PTR ds:0x101ab670
100e6f19 push 0x0
100e6f35 comiss xmm0,xmm1
100e6f38 jb 0x100e7001
100e6f4e push 0x3
100e6f50 push 0x0
100e6f67 comiss xmm0,DWORD PTR [ebp-0x58]
100e6f6b jbe 0x100e7134
100e6f79 call DWORD PTR ds:0x1022305c
100e6f86 mov ecx,DWORD PTR [eax+0x7c]
100e6f8f call DWORD PTR [eax+0xc0]
100e6f97 je 0x100e6fe4
100e6fa8 mov DWORD PTR [ebp-0x24],0x41800000
100e6fb3 mov DWORD PTR [ebp-0x20],0x41800000
100e6fbe mov DWORD PTR [ebp-0x1c],0x41900000
100e6fc9 mov DWORD PTR [ebp-0x30],0xc1800000
100e6fd1 mov DWORD PTR [ebp-0x2c],0xc1800000
100e6fd8 mov DWORD PTR [ebp-0x28],0xc1900000
100e7001 comiss xmm1,xmm0
100e7004 jbe 0x100e7134
100e7012 call DWORD PTR ds:0x1022305c
100e7034 push 0x4001000
100e703a sub esp,0xc
100e7043 mov DWORD PTR [ecx],eax
100e7048 mov DWORD PTR [ecx+0x4],eax
100e704e mov DWORD PTR [ecx+0x8],eax
100e7053 movss xmm0,DWORD PTR ds:0x10226848
100e7062 push DWORD PTR [esi+0x4]
100e7065 call DWORD PTR [eax+0x60]
100e7079 call DWORD PTR [eax+0x50]
100e707e je 0x100e709b
100e7084 call DWORD PTR [eax+0x50]
100e7087 cmp eax,0x1
100e708a je 0x100e709b
100e708c push 0xa
100e708e push 0xfffffff6
100e70a4 mov DWORD PTR [esp+0xc],0x40000000
100e70ac mov DWORD PTR [esp+0x8],0x3e19999a
100e70b4 mov DWORD PTR [esp+0x4],0x3e800000
100e70bc mov DWORD PTR [esp],0x40000000
100e70d6 add eax,0x64
100e70f1 push 0x101ab3d0
100e70f6 push 0x1
100e710c mov DWORD PTR [esp+0xc],0x40000000
100e7114 mov DWORD PTR [esp+0x8],0x3dcccccd
100e711c mov DWORD PTR [esp+0x4],0x3e800000
100e7124 mov DWORD PTR [esp],0x40000000
100e7139 ret
100e80c3 push 0x64
100e80d9 push 0x101ade60
100e80de push 0x1
100e8102 call DWORD PTR [eax+0x228]
100e810d movss xmm0,DWORD PTR ds:0x101a9728
100e817b mov DWORD PTR [esp+0x8],0x0
100e8183 mov DWORD PTR [esp+0x4],0x3f800000
100e818b mov DWORD PTR [esp],0xc0800000
100e81a7 jb 0x100e8270
100e81bd push 0x3
100e81da jbe 0x100e8430
100e81fe call DWORD PTR [eax+0xc0]
100e8273 jbe 0x100e8430
100e82ab push 0x4001000
100e82ca movss xmm0,DWORD PTR ds:0x10226840
100e82dc call DWORD PTR [eax+0x60]
100e82f0 call DWORD PTR [eax+0x50]
100e82ff call DWORD PTR [eax+0x50]
100e8305 je 0x100e83b0
100e831c mov DWORD PTR [esp+0x8],0x3dcccccd
100e832c mov DWORD PTR [esp],0x3f800000
100e8339 push 0x1
100e833b push 0x0
100e8349 cmp eax,0x1
100e834c mov ecx,0x101bba84
100e8351 mov edx,0x101bba54
100e8356 cmovne edx,ecx
100e8385 call DWORD PTR [eax+0x70]
100e8388 cmp eax,0xf7
100e838d jne 0x100e8430
100e8399 cmp eax,0xa
100e839c jge 0x100e8430
100e83a3 mov DWORD PTR [edi+0x1f08],eax
100e83c1 mov DWORD PTR [esp+0x8],0x3e19999a
100e83d1 mov DWORD PTR [esp],0x40000000
100e83e1 push 0x5
100e840f cmp eax,0x1
100e8414 push 0x101aed08
100e841b push 0x101aed38
100e8436 ret
100e8468 push 0x101ade60
100e846d push 0x1
100e8491 call DWORD PTR [eax+0x228]
100e849c movss xmm0,DWORD PTR ds:0x101a9728
100e850a mov DWORD PTR [esp+0x8],0x40c00000
100e8512 mov DWORD PTR [esp+0x4],0x41400000
100e851a mov DWORD PTR [esp],0xc1700000
100e8536 jb 0x100e85ff
100e854c push 0x3
100e8569 jbe 0x100e87bb
100e858d call DWORD PTR [eax+0xc0]
100e8602 jbe 0x100e87bb
100e863a push 0x4001000
100e8659 movss xmm0,DWORD PTR ds:0x10226840
100e8663 cvtps2pd xmm0,xmm0
100e8666 mulsd xmm0,QWORD PTR ds:0x101a1e88
100e866e cvtpd2ps xmm0,xmm0
100e867a call DWORD PTR [eax+0x60]
100e868e call DWORD PTR [eax+0x50]
100e869d call DWORD PTR [eax+0x50]
100e86a3 je 0x100e873b
100e86ba mov DWORD PTR [esp+0x8],0x3dcccccd
100e86ca mov DWORD PTR [esp],0x3f800000
100e86e7 cmp eax,0x1
100e86ea mov ecx,0x101bba54
100e86ef mov edi,0x101bba84
100e86f4 cmovne ecx,edi
100e8725 cmp eax,0xa
100e8728 jge 0x100e87bb
100e872f mov DWORD PTR [esi+0x1f08],eax
100e874c mov DWORD PTR [esp+0x8],0x3e19999a
100e875c mov DWORD PTR [esp],0x40000000
100e876c push 0x5
100e879f push 0x101aed08
100e87a6 push 0x101aed38
100e87c0 ret
100e87d9 push 0xa
100e87db push 0x1
100e87df call DWORD PTR ds:0x102230b0
100e87e8 cmp eax,0x7
100e87eb jg 0x100e87f4
100e880b call DWORD PTR [eax+0x228]
100e8816 movss xmm0,DWORD PTR ds:0x101a9728
100e8884 mov DWORD PTR [esp+0x8],0x0
100e888c mov DWORD PTR [esp+0x4],0xc0a00000
100e8894 mov DWORD PTR [esp],0x40000000
100e88b0 jb 0x100e8979
100e88c6 push 0x3
100e88e3 jbe 0x100e8b39
100e8907 call DWORD PTR [eax+0xc0]
100e897c jbe 0x100e8b39
100e89b4 push 0x4001000
100e89d3 movss xmm0,DWORD PTR ds:0x1022683c
100e89e5 call DWORD PTR [eax+0x60]
100e89f9 call DWORD PTR [eax+0x50]
100e8a08 call DWORD PTR [eax+0x50]
100e8a0e je 0x100e8ab9
100e8a14 push 0x1
100e8a16 push 0x0
100e8a24 cmp eax,0x1
100e8a27 mov ecx,0x101bba54
100e8a2c mov ebx,0x101bba84
100e8a31 cmovne ecx,ebx
100e8a6a mov DWORD PTR [esp+0x8],0x3dcccccd
100e8a7a mov DWORD PTR [esp],0x3f800000
100e8a8e call DWORD PTR [eax+0x70]
100e8a91 cmp eax,0xf7
100e8a96 jne 0x100e8b39
100e8aa2 cmp eax,0xa
100e8aa5 jge 0x100e8b39
100e8aac mov DWORD PTR [esi+0x1f08],eax
100e8aca mov DWORD PTR [esp+0x8],0x3e19999a
100e8ada mov DWORD PTR [esp],0x40400000
100e8aea push 0x5
100e8b1d push 0x101aed08
100e8b24 push 0x101aed38
100e8b3f ret
1011c0c7 push DWORD PTR [esi+0x30]
1011c0d4 je 0x1011c197
1011c0da cmp DWORD PTR [esi+0xc],0x0
1011c0de jne 0x1011c197
1011c0ee lea eax,[edx+0x18c]
1011c0f7 cmp DWORD PTR [ecx],0x4
1011c0fa je 0x1011c115
1011c0fe lea eax,[edx+0x188]
1011c10c cmp DWORD PTR [ecx],0xd
1011c10f jne 0x1011c197
1011c11d call DWORD PTR ds:0x10223060
1011c128 je 0x1011c142
1011c12a mov eax,DWORD PTR [esi+0x30]
1011c132 call DWORD PTR ds:0x1022305c
1011c13f mov edi,DWORD PTR [eax+0x7c]
1011c145 sub eax,0x5
1011c148 je 0x1011c181
1011c14a sub eax,0x1
1011c14d je 0x1011c168
1011c14f push 0x2
1011c151 sub eax,0x3
1011c168 push 0x2000000
1011c181 push 0x80
1011c199 ret
101191d8 je 0x101191f2
101191da cmp DWORD PTR [eax],0x0
101191dd jne 0x101191f2
101191df test DWORD PTR [eax+0x228],0x40000000
101191e9 jne 0x101191f2
101191eb mov eax,0x1
101191f2 xor eax,eax
1011c096 test ecx,ecx
1011c098 jne 0x1011c0ab
1011c09a mov DWORD PTR [ebp+0xc],0x4
1011c0a1 mov DWORD PTR [ebp+0x8],ecx
1011c0a5 jmp DWORD PTR ds:0x102230b0
1011c0ad push DWORD PTR [ebp+0xc]
1011c0b0 call DWORD PTR [eax+0xa4]
1011c0b7 ret
10118c28 js 0x10118cc6
10118c2f mov ebx,DWORD PTR [eax*8+0x1021b944]
10118c38 js 0x10118cc5
10118c47 ucomiss xmm0,DWORD PTR ds:0x101a1390
10118c4f test ah,0x44
10118c52 jnp 0x10118cc4
10118c55 push 0x0
10118c57 lea esi,[edi+0x14]
10118c5a push esi
10118c5b push 0x17
10118c5d push 0x5
10118c5f call DWORD PTR ds:0x10223000
10118c65 push 0x6d
10118c67 call DWORD PTR ds:0x10223008
10118c79 call DWORD PTR ds:0x1022301c
10118c89 call DWORD PTR ds:0x1022301c
10118c99 call DWORD PTR ds:0x1022301c
10118c9f push DWORD PTR [edi+0x30]
10118ca2 call DWORD PTR ds:0x10223064
10118ca8 cwde
10118caa call DWORD PTR ds:0x10223010
10118cb0 push ebx
10118cb1 call DWORD PTR ds:0x10223008
10118cbe jmp DWORD PTR ds:0x10223004
''')
for a,t in expected.items():at(a,t)

# Expected ordered direct-call targets, derived from the native control-flow paths.
seq={
 '100e6e90':'10119320 1011a800 1011a7e0 100df820 1011c070 1011b8f0 10119de0 100fc9f0 10119de0',
 '100e80b0':'100f5db0 100fc9f0 10119320 1011a800 100f91b0 1011a7e0 100df820 1011c070 1011b8f0 10119de0 100fc9f0 10119de0 1011c0c0 100fc9f0',
 '100e8440':'100f5db0 100fc9f0 10119320 1011a800 100f91b0 1011a7e0 100df820 1011c070 1011b8f0 10119de0 100fc9f0 10119de0 1011c0c0 100fc9f0',
 '100e87d0':'100f5db0 10119320 1011a800 100f91b0 1011a7e0 100df820 1011c070 1011b8f0 100fc9f0 10119de0 10119de0 1011c0c0 100fc9f0',
 '1011c0c0':'101191d0 1011c090 10118c20 1011c090 10118c20 1011c090 101180b0',
 '101191d0':'','1011c090':'','10118c20':''}
calls=0
for q in e['ranges']:
 k=q['entry'][2:]
 if k not in seq:continue
 lo,hi=int(q['start'],16),int(q['end_exclusive'],16)
 actual=[(a,int(t.split()[1],16))for a,t in ins.items()if lo<=a<hi and re.fullmatch(r'call 0x[0-9a-f]+',t)]
 assert [d for a,d in actual]==[int(x,16)for x in seq[k].split()],k
 for a,d in actual:rel(a,d);calls+=1
 # One initial eye-position call; no damage callbacks hidden in wrappers here.
 if k.startswith('100e'):
  block=[t for a,t in ins.items()if lo<=a<hi]
  assert sum(t=='call DWORD PTR [eax+0x50]'for t in block)==2
  assert sum(t=='call DWORD PTR [eax+0x60]'for t in block)==1
  assert sum(t=='call DWORD PTR [eax+0x70]'for t in block)==(k in ['100e80b0','100e87d0'])
  assert not any(t.startswith('mov ') and ('+0x78]'in t or '+0x1cc]'in t or '+0x1d0]'in t)for t in block)
assert calls==57
assert [q['value']for q in e['constants']]==[40.,32.,1.,1.5]
for q in e['constants']:assert struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['weapons/branch/branch_hit.wav','weapons/switchblade/switchblade_swing.wav','weapons/switchblade/switchblade_hitbody1.wav','weapons/switchblade/switchblade_hitbody2.wav','weapons/switchblade/switchblade_hitwall1.wav','weapons/switchblade/switchblade_hitwall2.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert struct.unpack('<I',raw(0x101a4da8+0x228,4))[0]==0x100e01e0
for x in e['rtti']:
 col=struct.unpack('<I',raw(int(x['vptr'],16)-4,4))[0];assert col==int(x['col'],16);ty=struct.unpack('<5I',raw(col,20))[3];assert ty==int(x['type'],16)and string(ty+8)==x['name']=='.?AVCBasePlayer@@'
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,ft,ntab,ot=ex[5:];exports=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+ntab+4*i,4))[0];ix=struct.unpack('<H',raw(base+ot+2*i,2))[0];va=base+struct.unpack('<I',raw(base+ft+4*ix,4))[0]
 if f'{va:08x}'in e['primary']:exports.append(dict(name=string(base+nr),entry=hex(va),ordinal=ob+ix))
assert exports==e['exports'] and len(exports)==4
for a,n,o in zip(e['primary'][:4],['MeleeHitThinkBranch','MeleeHitThinkSwitchblade2','MeleeHitThinkSwitchblade3','MeleeHitThinkSwitchblade'],[179,190,192,194]):assert dict(name=f'?{n}@CBasePlayer@@QAEXXZ',entry='0x'+a,ordinal=o)in exports
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];api=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for addr,n in {0x102230b0:'pfnRandomLong',0x1022305c:'pfnPEntityOfEntOffset',0x10223060:'pfnEntOffsetOfPEntity',0x10223064:'pfnIndexOfEdict',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x1022301c:'pfnWriteCoord'}.items():assert api[(addr-0x10222f48)//4]==n
skill=(R/'analysis/server-skill-refresh/skill-writes.tsv').read_text(encoding='utf8')
for n,a in [('sk_cof_switchblade','0x1022683c'),('sk_cof_2switchblade','0x10226840'),('sk_cof_branch','0x10226848')]:assert '\t'+n+'\t'+a+'\t'in skill
header=(R/'external/hlsdk-portable/common/const.h').read_text();assert re.search(r'#define\s+TE_GUNSHOTDECAL\s+109\b',header)and re.search(r'#define\s+MSG_PAS\s+5\b',header)
assert re.search(r'#define\s+BLOOD_COLOR_RED\s+\(BYTE\)247',(R/'external/hlsdk-portable/dlls/util.h').read_text())
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==8 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS player branch/knife:8 primary+11 full support;19 C/19 ASM/{rows} byte rows;{len(expected)} checkpoints,{calls} direct calls,4 exports,RTTI/eye slot,trace/damage/vector ABI,FP,effect order,decals/engine API verified. Static only; no runtime parity claimed.')

