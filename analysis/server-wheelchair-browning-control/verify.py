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

assert e['primary']==['10018440'] and len(e['source_c'])==9 and len(e['ranges'])==9 and not e['target_executed']
ranges={(q['entry'],q['start'],q['end_exclusive'])for q in e['ranges']}
assert ('0x10018440','0x10018440','0x1001849c')in ranges
assert ('0x10018d60','0x1001ab68','0x1001aea1')in ranges
assert ('0x10026180','0x10026640','0x10026790')in ranges
# Both full factories differ only in allocation size/vptr immediate.
a=raw(0x10018440,92);b=raw(0x10018500,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0x1f8 and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101a7804
assert struct.unpack('<I',raw(0x101a7800,4))[0]==0x101f8eb0
assert struct.unpack('<5I',raw(0x101f8eb0,20))[3]==0x1021c98c and string(0x1021c994)=='.?AVCBasePlayerWeapon@@'
points='''1001844e|call DWORD PTR ds:0x10222f9c
10018461|mov ecx,DWORD PTR [esi+0x20c]
1001846b|mov eax,DWORD PTR [ecx+0x7c]
10018470|jne 0x10018499
10018478|call DWORD PTR ds:0x10223044
10018488|mov DWORD PTR [eax],0x101a7804
1001848e|mov DWORD PTR [eax+0x4],esi
10018494|xor eax,eax
10018496|mov DWORD PTR [eax+0x4],esi
1001ab68|push 0x101a8a68
1001ab78|je 0x1001ac6a
1001aba3|cmp DWORD PTR [eax+0x168],0x14
1001abc5|call DWORD PTR ds:0x10223094
1001abd5|call DWORD PTR ds:0x10223094
1001abe5|call DWORD PTR ds:0x10223094
1001ac11|cvtdq2ps xmm0,xmm0
1001ac14|movss DWORD PTR [eax+0x20c],xmm0
1001ac2e|cvtdq2ps xmm0,xmm0
1001ac31|movss DWORD PTR [eax+0x210],xmm0
1001ac4e|cvtdq2ps xmm0,xmm0
1001ac51|movss DWORD PTR [eax+0x214],xmm0
1001ac6a|push 0x101a8a7c
1001ac7a|je 0x1001ae22
1001aca7|cmp DWORD PTR [eax+0x168],0x14
1001acd2|jne 0x1001cc40
1001acdc|call DWORD PTR [edx+0x1d0]
1001ace2|push eax
1001acfd|movss DWORD PTR [esp],xmm0
1001ad0c|je 0x1001cc40
1001ad12|cmp DWORD PTR [esi+0x1e4],0x0
1001ad22|cmp DWORD PTR [eax+0x10231890],0x0
1001ad32|cmp DWORD PTR [eax+0x102318a4],0xffffffff
1001ad3f|call DWORD PTR [eax+0x168]
1001ad45|cmp DWORD PTR [ebx+eax*4+0x2540],0x0
1001ad4f|mov DWORD PTR [esi+0x1b8],0x1
1001adaa|movss DWORD PTR [eax+0x200],xmm0
1001adc7|movss DWORD PTR [eax+0x204],xmm0
1001ade9|movss DWORD PTR [eax+0x208],xmm0
1001adf6|mov eax,DWORD PTR [esi+0x252c]
1001ae0b|call DWORD PTR [edx+0x1a4]
1001ae22|push 0x101a8a8c
1001ae32|je 0x1001aea1
1001ae55|cmp DWORD PTR [ecx+0x168],0x14
1001ae75|mov eax,DWORD PTR [esi+0x252c]
1001ae8a|call DWORD PTR [edx+0x1c0]
1002664f|call DWORD PTR [eax+0x228]
10026672|add ecx,0x390
100266a1|je 0x1002671f
100266c2|movss xmm0,DWORD PTR ds:0x101ab664
100266cd|addss xmm3,xmm0
100266d1|addss xmm2,xmm0
100266d5|addss xmm1,xmm0
100266f0|mov eax,DWORD PTR [edx+0x74]
100266f5|mov eax,DWORD PTR [edx+0x78]
100266fb|mov eax,DWORD PTR [edx+0x7c]
10026703|mov eax,DWORD PTR [esi+0x200]
1002670b|mov eax,DWORD PTR [esi+0x204]
10026714|mov eax,DWORD PTR [esi+0x208]
1002671d|jmp 0x1002677f
10026762|movss xmm0,DWORD PTR [ebp-0x44]
1002677f|mov ecx,DWORD PTR [esi+0x160]
10026898|jle 0x1002699c
100268ae|ja 0x1002699c
100268bd|je 0x1002699c
100268c6|jg 0x1002699c
100268d3|jne 0x1002699c
100268de|sub eax,DWORD PTR [esi+0x1e4]
100268e6|jge 0x100268f0
100268ea|je 0x1002699c
100268f0|mov DWORD PTR [esi+0x138],0x0
100268fa|mov DWORD PTR [esi+0x128],0x2
1002691d|push 0x101ab654
10026945|mov DWORD PTR [esp],0x40400000
10026952|mov DWORD PTR [esi+0x1e4],0x0
1002696e|mov BYTE PTR [esi+0x1f8],0x1
1011c59b|ret 0x14
1011c59f|push DWORD PTR [ebp+0xc]
1011c5a4|call 0x10120210
1011c5c8|mov DWORD PTR [ebx+0x1f0],0x1
1011c5d9|ret 0x14
1011bfc3|movss xmm0,DWORD PTR [ebp+0xc]
1011bfca|comiss xmm0,DWORD PTR [ebp+0x8]
1011bfce|setae al
10026003|cmp BYTE PTR [esi+0x1f8],0x0
1002600c|cmp DWORD PTR [esi+0x1f0],0x0
10026049|mov BYTE PTR [esi+0x1f8],0x0
1002605b|movups XMMWORD PTR [esi+0x1cc],xmm0
100260e5|jmp 0x1011d560'''
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x1001ab6e:0x1000aba0,0x1001abb3:0x10018440,0x1001ac02:0x10018500,0x1001ac25:0x10018500,0x1001ac42:0x10018500,0x1001acb7:0x10018440,0x1001accb:0x100e4ed0,0x1001ad02:0x1011bfc0,0x1001ad98:0x10018500,0x1001adbb:0x10018500,0x1001add8:0x10018500,0x1001adf1:0x100f5eb0,0x1001adff:0x10018500,0x1001ae65:0x10018440,0x1001ae7e:0x10018500,0x10026678:0x10017780,0x1002678b:0x10088ca0,0x1002695c:0x1011c560}
for a,d in calls.items():rel(a,d)
assert [a for a,t in ins.items()if 0x1001ab68<=a<0x1001aea1 and t=='call 0x10018500']==[0x1001ac02,0x1001ac25,0x1001ac42,0x1001ad98,0x1001adbb,0x1001add8,0x1001adff,0x1001ae7e]
# This helper never reads stack arguments 3..5 despite RET14.
assert not any(re.search(r'\[ebp\+0x(?:10|14|18)\]',t)for a,t in ins.items()if 0x1011c560<=a<0x1011c5dc)
assert not any('[ebp+0x10]'in t for a,t in ins.items()if 0x1011bfc0<=a<0x1011bfd3)
for address,value in [(0x101a8a68,'wheelchairendvec'),(0x101a8a7c,'wheelchairfire1'),(0x101a8a8c,'wheelchairreload')]:assert string(address)==value
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x10018440'
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS browning-control:1 complete new C,9 source C/9 ASM/{rows} byte rows,{len(points)} checkpoints,{len(calls)} selected calls,3 command branches; partial dispatcher/shot evidence, static only')

