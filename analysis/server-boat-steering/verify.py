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

assert e['primary']=='100184a0 10023340 10023490'.split()
assert not e['target_executed'] and len(e['source_c'])==11 and len(e['ranges'])==14
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
100184a4 mov esi,DWORD PTR [ebp+0x8]
100184aa test esi,esi
100184ac jne 0x100184c1
100184ae call DWORD PTR ds:0x10222f9c
100184b6 je 0x100184be
100184b8 lea esi,[eax+0x80]
100184c1 mov ecx,DWORD PTR [esi+0x20c]
100184c9 je 0x100184d2
100184cb mov eax,DWORD PTR [ecx+0x7c]
100184d0 jne 0x100184f9
100184d2 push 0x11c
100184d8 call DWORD PTR ds:0x10223044
100184e6 je 0x100184f4
100184e8 mov DWORD PTR [eax],0x101a7eb8
100184ee mov DWORD PTR [eax+0x4],esi
100184f3 ret
100184f4 xor eax,eax
100184f6 mov DWORD PTR [eax+0x4],esi
100184fb ret
10023364 cvtps2pd xmm0,xmm0
10023367 addsd xmm0,QWORD PTR ds:0x101a1e18
1002336f cvtpd2ps xmm0,xmm0
10023373 movss DWORD PTR [eax+0x60],xmm0
10023385 mulss xmm0,xmm0
10023389 mulss xmm1,xmm1
1002338d addss xmm1,xmm0
10023396 mulss xmm0,xmm0
1002339a addss xmm1,xmm0
1002339e cvtps2pd xmm0,xmm1
100233a4 ucomisd xmm1,xmm0
100233a8 ja 0x100233b0
100233aa sqrtsd xmm0,xmm0
100233b5 movss xmm4,DWORD PTR ds:0x101a1eec
100233c0 cvtsd2ss xmm2,xmm0
100233c9 jbe 0x10023431
100233d7 movss xmm2,DWORD PTR ds:0x101a1390
100233ec divss xmm0,xmm2
100233f0 movss xmm1,DWORD PTR [edi+0x5c]
100233f5 movss xmm3,DWORD PTR [edi+0x60]
100233fa movss xmm2,DWORD PTR [edi+0x64]
1002340b mulss xmm1,xmm4
1002340f mulss xmm3,xmm4
10023413 mulss xmm2,xmm4
1002341a movq QWORD PTR [edi+0x5c],xmm1
10023429 mov DWORD PTR [edi+0x64],eax
10023431 cmp DWORD PTR [edi+0x248],0x0
10023438 jne 0x10023449
1002343a push 0x101aa634
10023455 addsd xmm0,QWORD PTR ds:0x101a1e10
10023461 movss DWORD PTR [esi+0x108],xmm0
1002346f cmp eax,0x1
10023472 je 0x10023483
10023474 cmp eax,0x5
10023477 je 0x10023483
10023479 mov DWORD PTR [ecx+0x24c],0x1
10023488 ret
100234b4 cvtps2pd xmm0,xmm0
100234b7 subsd xmm0,QWORD PTR ds:0x101a1e18
100234bf cvtpd2ps xmm0,xmm0
100234c3 movss DWORD PTR [eax+0x60],xmm0
100234d5 mulss xmm0,xmm0
100234d9 mulss xmm1,xmm1
100234dd addss xmm1,xmm0
100234e6 mulss xmm0,xmm0
100234ea addss xmm1,xmm0
100234ee cvtps2pd xmm0,xmm1
100234f4 ucomisd xmm1,xmm0
100234f8 ja 0x10023500
100234fa sqrtsd xmm0,xmm0
10023505 movss xmm4,DWORD PTR ds:0x101a1eec
10023510 cvtsd2ss xmm2,xmm0
10023519 jbe 0x10023581
1002353c divss xmm0,xmm2
1002356a movq QWORD PTR [edi+0x5c],xmm1
10023579 mov DWORD PTR [edi+0x64],eax
10023581 cmp DWORD PTR [edi+0x248],0x0
10023588 jne 0x10023599
1002358a push 0x101aa644
100235a5 addsd xmm0,QWORD PTR ds:0x101a1e10
100235b1 movss DWORD PTR [esi+0x108],xmm0
100235bf cmp eax,0x2
100235c2 je 0x100235d3
100235c4 cmp eax,0x5
100235c7 je 0x100235d3
100235c9 mov DWORD PTR [ecx+0x24c],0x2
100235d8 ret
10017785 neg eax
10017787 sbb eax,eax
10017789 neg eax
100177a5 test eax,eax
100177a7 je 0x100177ad
100177a9 mov eax,DWORD PTR [eax+0x7c]
10017ba0 mov eax,DWORD PTR [ecx]
10017ba4 je 0x10017bae
10017ba6 mov edx,DWORD PTR [eax+0x4]
10017ba9 cmp edx,DWORD PTR [ecx+0x4]
10017bac je 0x10017bb0
10017bae xor eax,eax
1000abd2 sete al
1000abe0 sete al
10018d75 mov esi,DWORD PTR [ebp+0x8]
10018d79 push 0x0
10018d81 call DWORD PTR ds:0x10223094
10018d87 mov edi,eax
100190af lea ebx,[esi+0x80]
1001cc50 ret
''')
direct={0x10023354:0x10119320,0x100233b0:0x1016be90,0x10023441:0x10023130,0x100234a4:0x10119320,0x10023500:0x1016be90,0x10023591:0x10023130}
for a,d in direct.items():rel(a,d);at(a,f'call {hex(d)}')
for a,t in expected.items():at(a,t)
primary_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in primary_ranges)}==direct
# Five native command blocks have equal length, but distinct literal and callee bindings.
commands=[(0x1001bdd5,0x101a8c24,'boatdisembark',0x10022b20),(0x1001be38,0x101a8c34,'boatup',0x10022e60),(0x1001be9b,0x101a8c3c,'boatdown',0x10022cd0),(0x1001befe,0x101a8c48,'boatleft',0x10023340),(0x1001bf61,0x101a8c54,'boatright',0x10023490)]
command_checkpoints=0
for base,lit,name,target in commands:
 assert string(lit)==name
 checks={0:f'push {hex(lit)}',5:'push edi',0x10:f'je {hex(base+0x63)}',0x12:'push ebx',0x1d:'je 0x1001cc40',0x23:'lea esi,[eax+0x380]',0x32:'je 0x1001cc40',0x3f:'mov eax,DWORD PTR [eax+0x4]',0x4b:'mov ecx,eax',0x62:'ret'}
 for off,t in checks.items():at(base+off,t);command_checkpoints+=1
 for off,d in [(6,0x1000aba0),(0x13,0x100125e0),(0x2b,0x10017780),(0x3a,0x100177a0),(0x43,0x100184a0),(0x4d,target)]:rel(base+off,d);at(base+off,f'call {hex(d)}');command_checkpoints+=1
for a,d in [(0x10017780,0x10017ba0),(0x100177a0,0x10017ba0),(0x1001cc48,0x1013dbb3)]:rel(a,d)
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,fl=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert (ty,off,n,fl,string(nm))==(f['type_id'],int(f['offset'],16),f['count'],f['flags'],f['name']);fields[f['name']]=(off,ty)
assert fields=={'m_pBoat':(0x380,4),'angles':(0x50,7),'avelocity':(0x5c,7),'iuser1':(0x248,10),'iuser2':(0x24c,10)}
vp=0x101a7eb8;col=struct.unpack('<I',raw(vp-4,4))[0];typ=struct.unpack('<I',raw(col+12,4))[0];assert string(typ+8)=='.?AVCBoat@@'
for x in e['vtables'][0]['slots']:assert struct.unpack('<I',raw(vp+int(x['offset'],16),4))[0]==int(x['target'],16)
for x in e['literals']:assert string(int(x['address'],16))==x['value']
assert string(0x101aa634)=='row_left_for' and string(0x101aa644)=='row_right_for'
ce={0x101a1e18:('d',.25),0x101a1e10:('d',.2),0x101a1eec:('f',20),0x101a1390:('f',1)}
assert len(e['constants'])==4
for x in e['constants']:
 a=int(x['address'],16);fmt,value=ce[a];bs=raw(a,struct.calcsize(fmt));assert x['format']==fmt and bs==struct.pack('<'+fmt,value) and x['value']==value
assert e['exports']==[]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert [n['address'][2:]for n in notes]==e['primary']
for n in notes:assert all((R/p).is_file()for p in n['evidence_paths'])
print(f'PASS CBoat steering:3 new full bodies;10 full C+1 bounded dispatcher C/14 ASM/{rows} byte rows;{len(expected)} instruction checkpoints+{command_checkpoints} command checks,6 primary direct calls,5 native fields,4 FP constants. Whole ClientCommand/client/runtime remain open.')

