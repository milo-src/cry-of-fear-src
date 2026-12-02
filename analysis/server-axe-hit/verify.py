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
assert struct.unpack('<f',raw(0x101ab670,4))[0]==40.
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
rv=struct.unpack_from('<I',b,nt+120)[0];x=struct.unpack('<IIHHIIIIIII',raw(base+rv,40));ob,nf,nn,funcs,names,ords=x[5:]
found=[];name=b'?MeleeHitThinkAxe@CBasePlayer@@QAEXXZ'
for i in range(nn):
 nm=base+struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];entry=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if entry==0x100e6bc0:
  assert raw(nm,len(name)+1)==name+b'\0';found.append(dict(name=name.decode(),entry=hex(entry),ordinal=ob+oi))
assert found==e['exports']==[dict(name=name.decode(),entry='0x100e6bc0',ordinal=178)]
anchors={
0x100e6be1:'call DWORD PTR [eax+0x228]',0x100e6bec:'movss xmm0,DWORD PTR ds:0x101ab670',0x100e6c0b:'mulss xmm1,xmm0',0x100e6c13:'mulss xmm2,xmm0',0x100e6c17:'mulss xmm3,xmm0',0x100e6c49:'push 0x0',0x100e6c65:'comiss xmm0,xmm1',0x100e6c68:'jb 0x100e6d31',
0x100e6c7e:'push 0x3',0x100e6c80:'push 0x0',0x100e6c97:'comiss xmm0,DWORD PTR [ebp-0x58]',0x100e6c9b:'jbe 0x100e6e89',0x100e6ca9:'call DWORD PTR ds:0x1022305c',0x100e6cbf:'call DWORD PTR [eax+0xc0]',0x100e6cc7:'je 0x100e6d14',
0x100e6cd8:'mov DWORD PTR [ebp-0x24],0x41800000',0x100e6ce3:'mov DWORD PTR [ebp-0x20],0x41800000',0x100e6cee:'mov DWORD PTR [ebp-0x1c],0x41900000',0x100e6cf9:'mov DWORD PTR [ebp-0x30],0xc1800000',0x100e6d01:'mov DWORD PTR [ebp-0x2c],0xc1800000',0x100e6d08:'mov DWORD PTR [ebp-0x28],0xc1900000',0x100e6d14:'movq xmm0,QWORD PTR [ebp-0x54]',0x100e6d24:'movq QWORD PTR [ebp-0x18],xmm0',
0x100e6d31:'comiss xmm1,xmm0',0x100e6d34:'jbe 0x100e6e89',0x100e6d42:'call DWORD PTR ds:0x1022305c',0x100e6d4d:'je 0x100e6df0',0x100e6d58:'je 0x100e6df0',0x100e6d6c:'push 0x4001000',0x100e6d72:'sub esp,0xc',0x100e6d7a:'push ecx',0x100e6d7b:'mov DWORD PTR [ecx],eax',0x100e6d80:'mov DWORD PTR [ecx+0x4],eax',0x100e6d86:'mov DWORD PTR [ecx+0x8],eax',0x100e6d8b:'movss xmm0,DWORD PTR ds:0x10226740',0x100e6d95:'movss DWORD PTR [esp],xmm0',0x100e6d9a:'push DWORD PTR [esi+0x4]',0x100e6d9d:'call DWORD PTR [eax+0x60]',
0x100e6da0:'mov eax,DWORD PTR [esi+0x4]',0x100e6da3:'push eax',0x100e6da4:'push eax',0x100e6db1:'call DWORD PTR [eax+0x50]',0x100e6db6:'je 0x100e6df0',0x100e6dbc:'call DWORD PTR [eax+0x50]',0x100e6dbf:'cmp eax,0x1',0x100e6dc2:'je 0x100e6df0',
0x100e6dc4:'push 0xa',0x100e6dc6:'push 0xfffffff6',0x100e6dc8:'call DWORD PTR ds:0x102230b0',0x100e6dd1:'add eax,0x64',0x100e6dd5:'push 0x0',0x100e6dda:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x100e6de2:'mov DWORD PTR [esp],0x3f800000',0x100e6de9:'push 0x101aa3bc',0x100e6dee:'jmp 0x100e6e48',
0x100e6df9:'mov DWORD PTR [esp+0xc],0x40000000',0x100e6e01:'mov DWORD PTR [esp+0x8],0x3e19999a',0x100e6e09:'mov DWORD PTR [esp+0x4],0x3e800000',0x100e6e11:'mov DWORD PTR [esp],0x40000000',0x100e6e1e:'push 0xa',0x100e6e20:'push 0xfffffff6',0x100e6e22:'call DWORD PTR ds:0x102230b0',0x100e6e28:'add esp,0x1c',0x100e6e2b:'add eax,0x64',0x100e6e2f:'push 0x0',0x100e6e34:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x100e6e3c:'mov DWORD PTR [esp],0x3f800000',0x100e6e43:'push 0x101aa3a4',0x100e6e4b:'push 0x1',
0x100e6e5b:'add esp,0xc',0x100e6e61:'mov DWORD PTR [esp+0xc],0x40000000',0x100e6e69:'mov DWORD PTR [esp+0x8],0x3dcccccd',0x100e6e71:'mov DWORD PTR [esp+0x4],0x3e800000',0x100e6e79:'mov DWORD PTR [esp],0x40000000',0x100af898:'push 0x101cda5c',0x100af8a2:'fstp DWORD PTR ds:0x10226740',
}
for a,t in anchors.items():at(a,t)
calls=[(0x100e6bd1,0x10119320),(0x100e6c50,0x1011a800),(0x100e6c87,0x1011a7e0),(0x100e6d0f,0x100df820),(0x100e6d5e,0x1011c070),(0x100e6da5,0x1011b8f0),(0x100e6e19,0x10119de0),(0x100e6e53,0x100fc9f0),(0x100e6e81,0x10119de0),(0x100af89d,0x100fc6c0)]
for a,d in calls:rel(a,d)
body={a:t for a,t in ins.items()if 0x100e6bc0<=a<=0x100e6e8e}
assert [a for a,t in body.items()if t=='ret']==[0x100e6e8e]
assert not any('0x21f0'in t or '+0x78]'in t or '+0x252c]'in t for t in body.values())
assert {a for a,t in body.items()if t.startswith('call 0x')}=={a for a,d in calls if a!=0x100af89d}
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x100e6bc0'
prior=(P/'prior-review.txt').read_text(encoding='utf8')
assert all(p in notes[0]['evidence_paths']for p in re.findall(r'^  Основание: (.+)$',prior,re.M))
assert notes[0]['confidence']=='high'
print(f'PASS Axe hit: 6 C / 7 ASM / {rows} byte rows; 1 refined card, no new REVIEW; exact trace40/damage/RNG/effects ABI')
