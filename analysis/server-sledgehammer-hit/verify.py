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
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert struct.unpack('<I',raw(0x101a4da8+0x228,4))[0]==0x100e01e0
assert struct.unpack('<f',raw(0x101a9728,4))[0]==32.
assert struct.unpack('<f',raw(0x101a1ed8,4))[0]==8.
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
rv=struct.unpack_from('<I',b,nt+120)[0];x=struct.unpack('<IIHHIIIIIII',raw(base+rv,40));ob,nf,nn,funcs,names,ords=x[5:]
found=[];name=b'?MeleeHitThinkSledgeHammer@CBasePlayer@@QAEXXZ'
for i in range(nn):
 nm=base+struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];entry=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if entry==0x100e7da0:
  assert raw(nm,len(name)+1)==name+b'\0';found.append(dict(name=name.decode(),entry=hex(entry),ordinal=ob+oi))
assert found==e['exports']==[dict(name=name.decode(),entry='0x100e7da0',ordinal=189)]
anchors={
0x100e7dc6:'call DWORD PTR [eax+0x228]',0x100e7df0:'mulss xmm1,xmm0',0x100e7df8:'mulss xmm2,xmm0',0x100e7dfc:'mulss xmm3,xmm0',0x100e7e2e:'push 0x0',
0x100e7e3a:'add esp,0x8',0x100e7e3f:'mov DWORD PTR [esp+0x8],0x41000000',0x100e7e47:'mov DWORD PTR [esp+0x4],0x3f800000',0x100e7e4f:'mov DWORD PTR [esp],0xc0800000',
0x100e7e5b:'movss xmm0,DWORD PTR [esi+0x21f0]',0x100e7e63:'subss xmm0,DWORD PTR ds:0x101a1ed8',0x100e7e73:'movss DWORD PTR [esi+0x21f0],xmm0',0x100e7e80:'comiss xmm0,xmm1',0x100e7e83:'jb 0x100e7f4c',
0x100e7e99:'push 0x3',0x100e7e9b:'push 0x0',0x100e7eb2:'comiss xmm0,DWORD PTR [ebp-0x58]',0x100e7eb6:'jbe 0x100e80a0',0x100e7ec4:'call DWORD PTR ds:0x1022305c',0x100e7eda:'call DWORD PTR [eax+0xc0]',0x100e7ee2:'je 0x100e7f2f',
0x100e7ef3:'mov DWORD PTR [ebp-0x24],0x41800000',0x100e7efe:'mov DWORD PTR [ebp-0x20],0x41800000',0x100e7f09:'mov DWORD PTR [ebp-0x1c],0x41900000',0x100e7f14:'mov DWORD PTR [ebp-0x30],0xc1800000',0x100e7f1c:'mov DWORD PTR [ebp-0x2c],0xc1800000',0x100e7f23:'mov DWORD PTR [ebp-0x28],0xc1900000',
0x100e7f2f:'movq xmm0,QWORD PTR [ebp-0x54]',0x100e7f3f:'movq QWORD PTR [ebp-0x18],xmm0',0x100e7f4c:'comiss xmm1,xmm0',0x100e7f4f:'jbe 0x100e80a0',0x100e7f5d:'call DWORD PTR ds:0x1022305c',0x100e7f68:'je 0x100e8041',0x100e7f73:'je 0x100e8041',
0x100e7f87:'push 0xd001000',0x100e7f8d:'sub esp,0xc',0x100e7f95:'push ecx',0x100e7f96:'mov DWORD PTR [ecx],eax',0x100e7f9b:'mov DWORD PTR [ecx+0x4],eax',0x100e7fa1:'mov DWORD PTR [ecx+0x8],eax',0x100e7fa6:'movss xmm0,DWORD PTR ds:0x1022684c',0x100e7fb0:'movss DWORD PTR [esp],xmm0',0x100e7fb5:'push DWORD PTR [esi+0x4]',0x100e7fb8:'call DWORD PTR [eax+0x60]',
0x100e7fbb:'mov eax,DWORD PTR [esi+0x4]',0x100e7fbe:'push eax',0x100e7fbf:'push eax',0x100e7fcc:'call DWORD PTR [eax+0x50]',0x100e7fd1:'je 0x100e8041',0x100e7fd7:'call DWORD PTR [eax+0x50]',0x100e7fda:'cmp eax,0x1',0x100e7fdd:'je 0x100e8041',
0x100e7fe2:'push 0x64',0x100e7fe4:'push 0x0',0x100e7fe9:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x100e7ff1:'mov DWORD PTR [esp],0x3f800000',0x100e7ff8:'push 0x101aaf38',0x100e7ffd:'push 0x1',
0x100e8013:'mov DWORD PTR [esp+0xc],0x40000000',0x100e801b:'mov DWORD PTR [esp+0x8],0x3dcccccd',0x100e8023:'mov DWORD PTR [esp+0x4],0x3f000000',0x100e802b:'mov DWORD PTR [esp],0x41000000',
0x100e804a:'mov DWORD PTR [esp+0xc],0x40000000',0x100e8052:'mov DWORD PTR [esp+0x8],0x3dcccccd',0x100e805a:'mov DWORD PTR [esp+0x4],0x3f000000',0x100e8062:'mov DWORD PTR [esp],0x41000000',
0x100e8075:'push 0x64',0x100e8077:'push 0x0',0x100e807c:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x100e8084:'mov DWORD PTR [esp],0x3f800000',0x100e808b:'push 0x101b9b24',0x100e8090:'push 0x1',
0x100afcd4:'push 0x101ce030',0x100afcde:'fstp DWORD PTR ds:0x1022684c',0x100e0228:'ret 0x4',0x1011a810:'jmp DWORD PTR ds:0x10222fc4',0x1011a7f0:'jmp DWORD PTR ds:0x10222fd0',0x1011b919:'call DWORD PTR [eax+0x64]',
}
for a,t in anchors.items():at(a,t)
calls=[(0x100e7daa,0x100f5db0),(0x100e7db6,0x10119320),(0x100e7e35,0x1011a800),(0x100e7e56,0x100f91b0),(0x100e7ea2,0x1011a7e0),(0x100e7f2a,0x100df820),(0x100e7f79,0x1011c070),(0x100e7fc0,0x1011b8f0),(0x100e8005,0x100fc9f0),(0x100e8033,0x10119de0),(0x100e806a,0x10119de0),(0x100e8098,0x100fc9f0),(0x100afcd9,0x100fc6c0)]
for a,d in calls:rel(a,d)
body={a:t for a,t in ins.items()if 0x100e7da0<=a<=0x100e80a5}
assert [a for a,t in body.items()if t=='ret']==[0x100e8040,0x100e80a5]
assert [a for a,t in body.items()if '0x21f0'in t]==[0x100e7e5b,0x100e7e73]
assert not any('+0x78]'in t or '+0x252c]'in t for t in body.values())
assert {a for a,t in body.items()if t.startswith('call 0x')}=={a for a,d in calls if a!=0x100afcd9}
assert 0x100e7e35 < 0x100e7e56 < 0x100e7e73 < 0x100e7e83
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x100e7da0'
prior=(P/'prior-review.txt').read_text(encoding='utf8')
assert all(p in notes[0]['evidence_paths']for p in re.findall(r'^  Основание: (.+)$',prior,re.M))
assert notes[0]['confidence']=='high'
print(f'PASS SledgeHammer hit: 6 C / 7 ASM / {rows} byte rows; 1 refined card, no new REVIEW; exact debit/trace/damage/effects ABI')
