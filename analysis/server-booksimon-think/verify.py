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
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d):
 assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,'call '+hex(d))
assert struct.unpack('<I',raw(0x101b9480+0x134,4))[0]==0x1006f070
ty,nm,off,n,fl=struct.unpack('<IIIhH',raw(0x10218a28,16))
assert (ty,off,n,fl)==(4,0x390,1,0) and raw(nm,14)==b'm_pWheelchair\0'
for a,x in [(0x101b9810,35.),(0x101b1630,36.),(0x101afed4,1024.),(0x101a1390,1.),(0x101a13c4,180.),(0x101a13cc,360.),(0x101a13d4,-180.)]:assert struct.unpack('<f',raw(a,4))[0]==x
for a,x in [(0x101b9400,.6),(0x101b9808,.09)]:assert struct.unpack('<d',raw(a,8))[0]==x
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
anchors={
0x1006f084:'test BYTE PTR [eax+0x118],0x80',0x1006f08b:'jne 0x1006ffdc',0x1006f0a3:'jp 0x1006f473',0x1006f0cf:'jbe 0x1006f470',0x1006f0d5:'mov esi,0x1',0x1006f0fd:'call DWORD PTR [edx+0xbc]',0x1006f10c:'call DWORD PTR [eax+0x154]',0x1006f11b:'call DWORD PTR [eax+0x114]',
0x1006f373:'push DWORD PTR ds:0x1022655c',0x1006f379:'push 0x5',0x1006f3b7:'push 0xa',0x1006f3bf:'push 0x5',0x1006f3c7:'push 0x1e',0x1006f34c:'fstp DWORD PTR [ebx+0x378]',
0x1006f485:'jnp 0x1006f61d',0x1006f4a3:'cmp BYTE PTR [ebx+0x370],0x0',0x1006f4ac:'cmp BYTE PTR [ebx+0x371],0x0',0x1006f4bf:'mov BYTE PTR [ebx+0x371],0x0',0x1006f4f0:'xor esi,esi',0x1006f4f6:'add ecx,0x390',0x1006f557:'cvttss2si esi,xmm0',
0x1006f55b:'cmp DWORD PTR [ebx+0x37c],0x0',0x1006f568:'jg 0x1006f56f',0x1006f56a:'cmp DWORD PTR [ecx],0x1',0x1006f575:'cmp eax,DWORD PTR [ebx+0x36c]',0x1006f57b:'jl 0x1006f587',0x1006f587:'cmp DWORD PTR [ebx+0x380],0x1',0x1006f59c:'jle 0x1006f61a',0x1006f5a1:'cmp esi,DWORD PTR [eax+0x24c]',0x1006f5a7:'jg 0x1006f61a',0x1006f5af:'mov DWORD PTR [ecx],0x3',
0x1006f604:'fstp DWORD PTR [esp+0x28]',0x1006f60e:'addss xmm0,DWORD PTR [eax]',0x1006f612:'movss DWORD PTR [ebx+0x374],xmm0',0x1006f63b:'cmp eax,0x3',0x1006f650:'jbe 0x1006f740',0x1006f665:'ret',0x1006f666:'cmp eax,0x2',0x1006f67b:'jge 0x1006f740',0x1006f6c5:'jbe 0x1006f73d',0x1006f6f5:'jbe 0x1006f73d',0x1006f725:'jbe 0x1006f73d',0x1006f72e:'mov DWORD PTR [ebx+0x380],0x1',0x1006f743:'mov BYTE PTR [ebx+0x370],0x0',0x1006f75f:'cmp DWORD PTR [ebx+0x380],0x1',
0x1006f7b6:'mov DWORD PTR [ebx+0x38c],eax',0x1006f7bc:'jmp 0x1006feeb',0x1006f7c1:'add ecx,0x390',0x1006f836:'push 0x0',0x1006f855:'mov esi,DWORD PTR [esi+0x7c]',0x1006f871:'cmp esi,eax',0x1006f873:'jne 0x1006fee8',0x1006f882:'mov BYTE PTR [ebx+0x370],0x1',0x1006f899:'jbe 0x1006fee8',0x1006f8a6:'jle 0x1006fee8',0x1006f927:'call DWORD PTR [edx+0x108]',
0x1006f9d4:'push DWORD PTR ds:0x10226608',0x1006f9da:'push 0x1',0x1006f9f2:'call DWORD PTR ds:0x10223010',0x1006f9f8:'push 0x1',0x1006fa12:'je 0x1006fd4e',0x1006fa1b:'je 0x1006fbbb',0x1006fa24:'jne 0x1006fee8',0x1006fa3b:'mov BYTE PTR [ebx+0x371],0x1',0x1006fa66:'dec DWORD PTR [ebx+0x37c]',
0x1006fba2:'addsd xmm0,QWORD PTR ds:0x101b9808',0x1006fc85:'fstp QWORD PTR [esp+0x18]',0x1006fc93:'dec DWORD PTR [ebx+0x37c]',0x1006fca4:'addsd xmm0,QWORD PTR ds:0x101b9400',0x1006fcac:'addsd xmm0,QWORD PTR [esp+0x24]',
0x1006fe2a:'dec DWORD PTR [ebx+0x37c]',0x1006fe3c:'fadd DWORD PTR [esp+0x20]',0x1006fe42:'fstp DWORD PTR [ebx+0x378]',0x1006fe9e:'mov DWORD PTR [esi+0x78],0x101028e0',
0x1006fefd:'jnp 0x1006ffdc',0x1006ff11:'add ecx,0x390',0x1006ffad:'comiss xmm1,DWORD PTR ds:0x101a13c4',0x1006ffb4:'jbe 0x1006ffba',0x1006ffb6:'subss xmm1,xmm2',0x1006ffc5:'jbe 0x1006ffcb',0x1006ffc7:'addss xmm1,xmm2',0x1006ffd3:'push 0x2',0x1006ffda:'fstp st(0)',0x1006ffe9:'ret',
0x100c2793:'fld DWORD PTR [eax+0x54]',0x100c2797:'ret 0xc',0x10017ed8:'mov DWORD PTR [ecx+0x8],0x3f800000',0x10017799:'mov eax,DWORD PTR [eax+0x7c]',0x1000e823:'ret 0x4',0x1000e7df:'ret 0xc',0x1000eba0:'ret 0x8',
}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1006f0e7,0x10119680),(0x1006f261,0x10017e70),(0x1006f5d9,0x100c20c0),(0x1006f5f7,0x1000f390),(0x1006f657,0x10119900),(0x1006f738,0x100c20c0),(0x1006f77c,0x10118460),(0x1006f7a3,0x100125e0),(0x1006f83e,0x1011a800),(0x1006f86c,0x10017790),(0x1006f9be,0x10017e70),(0x1006ff8e,0x100c2760),(0x1006ffd5,0x1000eb70),(0x1006ffde,0x100c0430)]:rel(a,d)
# Verify literal bullet arguments at their native stack producers, not inferred weapon conventions.
for start,count_at,call,spread_at,count,tracer,damage,bits in [
 (0x1006f29a,0x1006f304,0x1006f30b,0x1006f2b2,5,10,1,0x3d32aae3),
 (0x1006fb22,0x1006fb75,0x1006fb91,0x1006fb3a,1,1,1,0x3db280f1),
 (0x1006fbf1,0x1006fc44,0x1006fc60,0x1006fc09,5,4,1,0x3d0ef34d),
 (0x1006fd84,0x1006fdd7,0x1006fdf3,0x1006fd9c,5,10,2,0x3d32aae3)]:
 for delta,x in [(0,0),(2,damage),(4,tracer),(6,9)]:at(start+delta,'push '+hex(x))
 at(count_at,'push '+hex(count));rel(call,0x100884f0)
 for delta,operand in [(0,'[eax]'),(6,'[eax+0x4]'),(13,'[eax+0x8]')]:at(spread_at+delta,'mov DWORD PTR '+operand+','+hex(bits))
# Only these three ammo writes occur in the body; normal mode has no decrement/refill.
ammo_writes=[(a,t)for a,t in ins.items()if 0x1006f070<=a<=0x1006ffe9 and re.match(r'(mov|inc|dec|add|sub) DWORD PTR \[ebx\+0x37c\]',t)]
assert ammo_writes==[(a,'dec DWORD PTR [ebx+0x37c]')for a in [0x1006fa66,0x1006fc93,0x1006fe2a]]
# Both exits identified; hidden custom path calls base, removal path does not.
assert [a for a,t in ins.items()if 0x1006f070<=a<=0x1006ffe9 and t=='ret']==[0x1006f665,0x1006ffe9]
assert [t for a,t in ins.items()if 0x1006f65c<=a<=0x1006f665]==['add esp,0x4','pop edi','pop esi','pop ebx','mov esp,ebp','pop ebp','ret']
for name,zf,pf in [('less',0,0),('equal',1,0),('greater',0,0),('unordered',1,1)]:
 parity_even=(((zf<<6)|(pf<<2)).bit_count()%2)==0
 assert parity_even==(name!='equal')  # JP chooses nonzero/unordered; JNP ordered-zero only.
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert [q['address']for q in notes]==['0x1006f070']
print(f'PASS Book Simon Think: 7 C / 7 ASM / {rows} byte rows / 1 new card; native wheelchair descriptor and four bullet sites; static only')

