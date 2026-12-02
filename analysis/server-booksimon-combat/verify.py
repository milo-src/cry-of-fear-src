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
assert len(e['primary'])==8 and len(e['source_c'])==15 and len(e['ranges'])==15
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,t):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==t,(hex(a),hex(t))
slots={int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}
for off,target in slots.items():assert struct.unpack('<I',raw(0x101b9480+off,4))[0]==target
assert {k:slots[k]for k in [0x50,0x64,0x170,0x174,0x178,0x17c,0x1b0]}=={0x50:0x1006eea0,0x64:0x10070c30,0x170:0x1006ee80,0x174:0x1006ee90,0x178:0x1006ed80,0x17c:0x1006ee00,0x1b0:0x10070310}
assert 0x10070580 not in slots.values()
for a,x in [(0x101a1370,0.),(0x101a1390,1.),(0x101a1f04,64.),(0x101a1dd8,0.5)]:assert struct.unpack('<f',raw(a,4))[0]==x
for a,x in [(0x101a1e58,.7),(0x101a1378,.3),(0x101a61c0,73728.),(0x101a61b8,5.),(0x101a1ec0,1000.)]:assert struct.unpack('<d',raw(a,8))[0]==x
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
# Verify the precision boundary implied by CVTPS2PD plus COMISD.
f07=struct.unpack('<f',struct.pack('<f',.7))[0];bits=struct.unpack('<I',struct.pack('<f',.7))[0]
assert f07<struct.unpack('<d',raw(0x101a1e58,8))[0]<struct.unpack('<f',struct.pack('<I',bits+1))[0]
for a in [0x1006ee80,0x1006ee90]:assert raw(a,5)==bytes.fromhex('33 c0 c2 08 00')
assert raw(0x1006eea0,17)==bytes.fromhex('8b 89 50 03 00 00 b8 07 00 00 00 85 c9 0f 45 c1 c3')
def normalized(lo,hi):
 def norm(m):
  v=int(m[0],16);return 'LOCAL+'+hex(v-lo) if lo<=v<hi else m[0]
 return [(a-lo,re.sub(r'0x[0-9a-f]+',norm,t))for a,t in sorted(ins.items())if lo<=a<hi]
assert normalized(0x1006ed80,0x1006edfd)==normalized(0x1006ee00,0x1006ee7d)
anchors={
0x1006ed9a:'jp 0x1006eda5',0x1006ed9c:'cmp DWORD PTR [ecx+0x384],0x3',0x1006eda3:'jne 0x1006edf6',0x1006edad:'comiss xmm0,DWORD PTR [ebp+0xc]',0x1006edb1:'jb 0x1006edf6',0x1006edb8:'cvtps2pd xmm0,xmm0',0x1006edbb:'comisd xmm0,QWORD PTR ds:0x101a1e58',0x1006edc3:'jb 0x1006edf6',0x1006edc5:'lea esi,[ecx+0x184]',0x1006edd4:'je 0x1006edf6',0x1006eddd:'mov eax,DWORD PTR [eax+0x4]',0x1006ede0:'test DWORD PTR [eax+0x1a8],0x200',0x1006edec:'mov eax,0x1',0x1006edf3:'ret 0x8',
0x10070316:'xorps xmm0,xmm0',0x1007031c:'movss xmm1,DWORD PTR [eax+0x168]',0x10070324:'ucomiss xmm1,xmm0',0x10070328:'test ah,0x44',0x1007032b:'jp 0x10070578',0x1007033b:'je 0x10070385',0x10070340:'je 0x10070369',0x10070345:'je 0x1007034d',0x10070348:'jmp 0x100704f9',0x1007034d:'ucomiss xmm1,xmm0',0x1007035e:'cmovp ecx,edx',0x10070369:'ucomiss xmm1,xmm0',0x1007037a:'cmovp ecx,edx',0x10070385:'ucomiss xmm1,xmm0',0x1007038c:'jnp 0x100704f7',0x10070392:'push 0x1e',0x100703b6:'cmp DWORD PTR [esi+0x380],0x2',0x100703c9:'cmp eax,DWORD PTR [esi+0x36c]',0x100703cf:'jge 0x10070500',0x10070434:'jbe 0x10070500',0x1007048f:'jbe 0x10070500',0x100704e2:'jbe 0x10070500',0x100704f7:'push 0x1',0x10070503:'mov DWORD PTR [esi+0x214],ebx',0x10070509:'cmp edi,0xffffffff',0x1007050c:'jle 0x1007054a',0x10070516:'cmp DWORD PTR [esi+0xfc],0x0',0x1007051f:'mov DWORD PTR [ecx+0x134],0x0',0x1007052c:'mov DWORD PTR [ecx+0x12c],edi',0x1007053d:'call DWORD PTR [eax+0x1c0]',0x10070559:'push 0x101aaefc',0x1007055e:'push 0x1',0x10070560:'call DWORD PTR ds:0x1022303c',0x1007056d:'mov DWORD PTR [eax+0x12c],0x0',0x1007057a:'ret 0x4',
0x10070c40:'test BYTE PTR [ecx+0x118],0x80',0x10070c47:'jne 0x10070ee1',0x10070c5f:'jnp 0x10070c6e',0x10070c61:'cmp DWORD PTR [esi+0x380],0x3',0x10070c68:'je 0x10070ee1',0x10070c79:'movss DWORD PTR [esp+0x18],xmm0',0x10070c7f:'cmp edi,0x2',0x10070c82:'jne 0x10070e08',0x10070c9d:'movss xmm0,DWORD PTR [eax+0xd0]',0x10070ca5:'addss xmm0,DWORD PTR [eax+0xc4]',0x10070cba:'movss xmm0,DWORD PTR [eax+0xd4]',0x10070cc2:'addss xmm0,DWORD PTR [eax+0xc8]',0x10070cd7:'movss xmm0,DWORD PTR [eax+0xd8]',0x10070cdf:'addss xmm0,DWORD PTR [eax+0xcc]',0x10070cf4:'mulss xmm1,xmm3',0x10070cff:'mulss xmm0,xmm2',0x10070d03:'addss xmm1,xmm0',0x10070d10:'mulss xmm0,xmm4',0x10070d14:'addss xmm1,xmm0',0x10070d18:'cvtps2pd xmm0,xmm1',0x10070d22:'ja 0x10070d2a',0x10070d24:'sqrtsd xmm0,xmm0',0x10070d32:'cvtsd2ss xmm1,xmm0',0x10070d40:'jp 0x10070d52',0x10070d42:'xorps xmm1,xmm1',0x10070d45:'movaps XMMWORD PTR [esp+0x20],xmm1',0x10070d4a:'movss DWORD PTR [esp+0x14],xmm1',0x10070d50:'jmp 0x10070d8c',0x10070d5a:'divss xmm0,xmm1',0x10070d86:'movss DWORD PTR [esp+0x18],xmm1',0x10070d8c:'movss xmm0,DWORD PTR [ebp+0x10]',0x10070db2:'fstp DWORD PTR [esp+0x1c]',0x10070dc4:'addss xmm2,DWORD PTR [ecx+0x20]',0x10070dd2:'addss xmm1,DWORD PTR [ecx+0x28]',0x10070dd7:'addss xmm3,DWORD PTR [ecx+0x24]',0x10070ddc:'cvtps2pd xmm0,xmm0',0x10070de8:'mulsd xmm0,QWORD PTR ds:0x101a1378',0x10070df7:'movq QWORD PTR [ecx+0x20],xmm2',0x10070dfc:'mov DWORD PTR [ecx+0x28],eax',0x10070e02:'cvtpd2ps xmm2,xmm0',0x10070e08:'movss xmm2,DWORD PTR [ebp+0x10]',0x10070e22:'jnp 0x10070ec5',0x10070e2e:'cmp eax,DWORD PTR [esi+0x36c]',0x10070e34:'jge 0x10070ee1',0x10070e3f:'mov ecx,DWORD PTR [ecx+0x1d8]',0x10070e4c:'push 0x0',0x10070e58:'je 0x10070e74',0x10070e71:'call DWORD PTR [edx+0x64]',0x10070e74:'movd xmm0,DWORD PTR [esi+0x368]',0x10070e7f:'mov eax,DWORD PTR [esi+0x36c]',0x10070e85:'xorps xmm2,xmm2',0x10070e88:'cvtdq2ps xmm0,xmm0',0x10070e8b:'addss xmm0,DWORD PTR [esp+0x14]',0x10070e91:'cvttss2si ecx,xmm0',0x10070e95:'sub eax,ecx',0x10070e97:'mov DWORD PTR [esi+0x368],ecx',0x10070ea7:'movss DWORD PTR [eax+0x164],xmm0',0x10070eb2:'comiss xmm1,DWORD PTR [eax+0x164]',0x10070eb9:'jb 0x10070ec5',0x10070ebb:'mov DWORD PTR [eax+0x164],0x3f800000',0x10070ec5:'push edi',0x10070ec7:'movss DWORD PTR [esp],xmm2',0x10070ece:'push DWORD PTR [ebp+0xc]',0x10070ed1:'push DWORD PTR [ebp+0x8]',0x10070ede:'ret 0x10',0x10070ee2:'xor eax,eax',0x10070ee8:'ret 0x10',
0x10070591:'mov DWORD PTR [edx+0x14c],eax',0x1007059a:'movss DWORD PTR [eax+0x154],xmm0',0x100705ad:'movss DWORD PTR [eax+0x158],xmm0',0x100705c0:'movss DWORD PTR [eax+0x15c],xmm0',0x100705d3:'movss DWORD PTR [eax+0x150],xmm0',0x100705e1:'mov DWORD PTR [ecx+0x160],eax',0x100705e8:'ret 0x18',
}
for a,t in anchors.items():at(a,t)
for a,t in [(0x1006edcd,0x10017780),(0x1006edd8,0x100177a0),(0x1006ee4d,0x10017780),(0x1006ee58,0x100177a0),(0x10070394,0x1000e950),(0x100703f9,0x1000e9b0),(0x10070410,0x1000e9b0),(0x10070441,0x100c20c0),(0x10070454,0x1000e9b0),(0x1007046b,0x1000e9b0),(0x10070498,0x100c20c0),(0x100704ab,0x1000e9b0),(0x100704c2,0x1000e9b0),(0x100704eb,0x100c20c0),(0x100704f9,0x1000e950),(0x10070534,0x1000e9e0),(0x10070d2a,0x1016be90),(0x10070d99,0x10087da0),(0x10070e4e,0x10118590),(0x10070ed4,0x1008bc50)]:rel(a,t)
# Between entry gate and the three rechecks, the same operands are retained.
prefix=[t for a,t in sorted(ins.items())if 0x1007032b<=a<0x10070392]
assert not any(t.startswith('call ')for t in prefix)
assert [t for t in prefix if 'xmm'in t]==['ucomiss xmm1,xmm0']*3
# Enumerate UCOMISS outcomes: TEST AH,44 has odd parity only for ordered equality.
for name,zf,pf in [('less',0,0),('equal',1,0),('greater',0,0),('unordered',1,1)]:
 test=(zf<<6)|(pf<<2);parity_even=(test.bit_count()%2)==0
 entry_returns=parity_even
 if not entry_returns:
  assert name=='equal'
  assert not parity_even  # JNP on the recheck goes directly to 100704f7; CMOVP is false.
# No local direct branch from reachable remainder targets the dead weapon-idle interval.
for a,t in ins.items():
 if 0x10070310<=a<0x1007057d and not 0x10070392<=a<0x100704f7:
  m=re.fullmatch(r'j\w+ (0x[0-9a-f]+)',t)
  if m:assert not 0x10070392<=int(m[1],16)<0x100704f7
assert [t for a,t in sorted(ins.items())if 0x10070ed9<=a<0x10070ee1]==['pop edi','pop esi','mov esp,ebp','pop ebp','ret 0x10']
assert sum(t=='cvtdq2ps xmm0,xmm0'for a,t in ins.items()if 0x10070580<=a<0x100705eb)==4
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Book Simon combat: 15 C / 15 ASM / {rows} byte rows / 8 new cards; static only')

