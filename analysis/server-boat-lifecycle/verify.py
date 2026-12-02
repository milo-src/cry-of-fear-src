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

assert e['primary']=='10022c30 10022ff0 10023030 10023070 100230d0 100231b0'.split()
assert not e['target_executed'] and len(e['source_c'])==14 and len(e['ranges'])==14
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec("""
10022c33 mov eax,DWORD PTR [ebp+0x8]
10022c37 mov esi,ecx
10022c39 cmp DWORD PTR [eax],0x3
10022c3c jne 0x10022cbd
10022c3e push 0x2
10022c40 push 0x0
10022c42 call DWORD PTR ds:0x102230b0
10022c4b sub eax,0x0
10022c4e je 0x10022c8f
10022c50 sub eax,0x1
10022c53 je 0x10022c72
10022c55 sub eax,0x1
10022c58 jne 0x10022cbd
10022c5a push 0x64
10022c5c push eax
10022c60 mov DWORD PTR [esp+0x4],eax
10022c64 mov DWORD PTR [esp],0x3f800000
10022c6b push 0x101aa67c
10022c72 push 0x64
10022c74 push 0x0
10022c79 mov DWORD PTR [esp+0x4],0x0
10022c81 mov DWORD PTR [esp],0x3f800000
10022c88 push 0x101aa668
10022c8f push 0x64
10022c91 push 0x0
10022c96 mov DWORD PTR [esp+0x4],0x0
10022c9e mov DWORD PTR [esp],0x3f800000
10022ca5 push 0x101aa654
10022caa mov eax,DWORD PTR [esi+0x4]
10022cad push 0x2
10022caf push DWORD PTR [eax+0x20c]
10022cba add esp,0x1c
10022cbf ret 0x4
10022ff0 push 0x101aa6c0
10022ffa push 0x101aa654
10023004 push 0x101aa668
1002300e push 0x101aa67c
10023018 push 0x101aa6d0
10023022 add esp,0x14
10023025 ret
10023034 push DWORD PTR [ebp+0x8]
10023037 mov esi,ecx
1002303e test eax,eax
10023040 jne 0x10023047
10023044 ret 0x4
10023047 mov ecx,DWORD PTR [ebp+0x8]
1002304a push 0x4
1002304c push 0x10211fc0
10023051 push esi
10023052 push 0x101aa5fc
1002305e ret 0x4
10023075 mov edi,DWORD PTR [ebp+0x8]
10023078 mov esi,ecx
1002307a push edi
10023080 test eax,eax
10023082 jne 0x1002308a
10023087 ret 0x4
1002308a mov ecx,DWORD PTR [esi+0x4]
1002308d mov eax,ds:0x10223188
10023092 push 0x4
10023094 push 0x10211fc0
10023099 mov edx,DWORD PTR [ecx+0x1d0]
1002309f mov eax,DWORD PTR [eax+0x98]
100230a5 push esi
100230a6 push 0x101aa5fc
100230ab test edx,edx
100230ad je 0x100230bf
100230af add eax,edx
100230b1 mov ecx,edi
100230b3 push eax
100230bc ret 0x4
100230bf add eax,DWORD PTR [ecx]
100230c1 mov ecx,edi
100230c3 push eax
100230cc ret 0x4
100230d2 mov edi,ecx
100230d4 mov eax,DWORD PTR [edi+0x4]
100230d7 push DWORD PTR [eax+0x20c]
100230dd call DWORD PTR ds:0x10223070
100230e3 mov esi,eax
100230e8 test esi,esi
100230ea jne 0x100230ff
100230ec push 0x101a615c
100230f1 push 0x1
100230f3 call DWORD PTR ds:0x1022303c
100230fe ret
100230ff mov edx,DWORD PTR [edi+0x4]
10023102 lea eax,[esi+0x6c]
10023105 imul ecx,DWORD PTR [edx+0x12c],0xb0
1002310f add ecx,DWORD PTR [esi+0xa8]
10023115 add eax,ecx
10023117 push eax
10023118 lea eax,[esi+0x60]
1002311b add eax,ecx
1002311d push eax
1002311e push edx
10023124 add esp,0xc
10023129 ret
100231b7 mov esi,ecx
100231bb call DWORD PTR [eax+0x30]
100231c1 push 0x101aa6c0
100231c6 push DWORD PTR [eax+0x20c]
100231cc call DWORD PTR ds:0x10222f50
100231d2 mov eax,DWORD PTR [esi+0x4]
100231d5 add eax,0x8
100231d8 push eax
100231d9 push esi
100231e2 mov DWORD PTR [ebp-0xc],0x41c80000
100231e9 mov DWORD PTR [ebp-0x8],0x41c80000
100231f0 mov DWORD PTR [ebp-0x4],0x42600000
100231f7 mov DWORD PTR [eax+0x108],0x5
10023204 mov DWORD PTR [ebp-0x18],0xc1c80000
1002320b mov DWORD PTR [ebp-0x14],0xc1c80000
10023212 mov DWORD PTR [ebp-0x10],0xc1000000
10023219 mov DWORD PTR [eax+0x10c],0x3
10023223 lea eax,[ebp-0xc]
10023226 push eax
10023227 lea eax,[ebp-0x18]
1002322a push eax
1002322b push DWORD PTR [esi+0x4]
1002323b mov DWORD PTR [eax+0x120],0x3fc00000
10023248 push 0x101aa610
1002324d mov DWORD PTR [eax+0x11c],0x3f4ccccd
1002325a mov DWORD PTR [eax+0x114],0x1
1002326e mov DWORD PTR [esi+0x80],0x10022690
10023278 mov DWORD PTR [esi+0x78],0x10021c40
1002327f mov DWORD PTR [esp],0x0
10023286 call DWORD PTR [eax+0x8]
1002328d ret
10116997 test esi,esi
10116999 je 0x101169c9
1011699d test al,al
1011699f je 0x101169c9
101169a1 cmp al,0x2a
101169a3 je 0x101169d9
101169a5 push 0x0
101169a7 push esi
101169a8 call DWORD PTR ds:0x102230c4
101169b1 test eax,eax
101169b3 je 0x101169d9
101169b6 call DWORD PTR ds:0x102230c8
101169bd call DWORD PTR ds:0x10222f48
101169c9 push 0x101e573c
101169d0 call DWORD PTR ds:0x1022303c
101169d9 xor eax,eax
10116a34 jmp DWORD PTR ds:0x10222f4c
1011a033 push DWORD PTR [ebp+0x10]
1011a036 mov eax,DWORD PTR [ebp+0x8]
1011a039 push DWORD PTR [ebp+0xc]
1011a03c push DWORD PTR [eax+0x20c]
1011a042 call DWORD PTR ds:0x10222f5c
100fca00 cmp BYTE PTR ds:0x10226489,0x0
100fca11 cmp esi,0x101a8e8c
100fca1e cvtps2pd xmm0,xmm0
100fca21 mulsd xmm0,QWORD PTR ds:0x101a1e18
100fca29 cvtpd2ps xmm1,xmm0
100fca3d cmp BYTE PTR [esi],0x21
100fca40 jne 0x100fcab5
100fcad3 call DWORD PTR ds:0x10222fbc
1000ea6e test eax,eax
1000ea70 jne 0x1000ea77
1000ea7a push 0x5
1000ea7c push 0x10211178
1000ea82 push 0x101a2e38
1000ea8e ret 0x4
1000eab0 test eax,eax
1000eab2 jne 0x1000eaba
1000eac2 push 0x5
1000eac4 push 0x10211178
1000ead6 push 0x101a2e38
""")
for a,t in expected.items():at(a,t)
direct={0x10022cb5:0x100fc9f0,0x10022ff5:0x10116990,0x10022fff:0x10116a30,0x10023009:0x10116a30,0x10023013:0x10116a30,0x1002301d:0x10116a30,0x10023039:0x1000ea60,0x10023057:0x10117010,0x1002307b:0x1000eaa0,0x100230b4:0x1011adc0,0x100230c4:0x1011adc0,0x1002311f:0x1011a030,0x100231da:0x10119fe0,0x1002322e:0x1011a030,0x10023264:0x10023130}
for a,d in direct.items():rel(a,d);at(a,f'call {hex(d)}')
primary_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in primary_ranges)}==direct
for a,d in {0x1000ea69:0x10102850,0x1000ea87:0x10117010,0x1000eaab:0x10102ac0,0x1000eae4:0x1011adc0,0x1000eaf4:0x1011adc0}.items():rel(a,d)
literals={0x101aa5fc:'CBoat',0x101aa610:'idle',0x101aa654:'boat/row_boat1.wav',0x101aa668:'boat/row_boat2.wav',0x101aa67c:'boat/row_boat3.wav',0x101aa6c0:'models/boat.mdl',0x101aa6d0:'boat/boat_idle.wav',0x101a615c:'Unable to fetch model pointer!\n',0x101e573c:'Warning: modelname not specified\n',0x101a8e8c:'player/morphine_dream.wav'}
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
for a,t in literals.items():assert string(a)==t
slots={4:0x10017110,8:0x1000e1f0,0x2c:0x100231b0,0x30:0x10022ff0,0x38:0x10023070,0x3c:0x10023030,0x11c:0x10022c30}
assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}==slots
for off,target in slots.items():assert struct.unpack('<I',raw(0x101a7eb8+off,4))[0]==target
assert 0x100230d0 not in struct.unpack('<74I',raw(0x101a7eb8,0x128))
assert struct.unpack('<I',raw(0x101a7eb4,4))[0]==0x101f90ac
assert struct.unpack('<5I',raw(0x101f90ac,20))[3]==0x1021ca38 and string(0x1021ca40)=='.?AVCBoat@@'
expected_fields={
 'CBoat':[(f'boattime{i+1}',15,0x100+4*i,1,0)for i in range(4)],
 'CBaseAnimating':[('m_flFrameRate',0,0xec,1,0),('m_flGroundSpeed',0,0xf0,1,0),('m_flLastEventCheck',15,0xf4,1,0),('m_fSequenceFinished',12,0xf8,1,0),('m_fSequenceLoops',12,0xfc,1,0)],
 'ENTVARS':[('classname',1,0,1,0),('origin',8,8,1,0),('solid',10,0x10c,1,0),('movetype',10,0x108,1,0),('body',10,0x114,1,0),('gravity',0,0x11c,1,0),('friction',0,0x120,1,0),('sequence',10,0x12c,1,0),('targetname',1,0x1d0,1,1)]}
fields=0
for table in e['save_tables']:
 observed=[]
 for f in table['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));observed.append((string(nm),ty,off,n,flags));fields+=1
  assert observed[-1]==(f['name'],f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert observed==expected_fields[table['name']]
assert fields==18 and struct.unpack('<d',raw(0x101a1e18,8))[0]==0.25
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==6
assert {q['address'][2:]for q in notes}==set(e['primary'])
for q in notes:
 assert q['confidence']==('medium'if q['address']=='0x100230d0'else'high')
 assert all((R/f).is_file()for f in q['evidence_paths'])
print(f'PASS CBoat lifecycle: 6 new/14 C/14 ASM/{rows} byte rows; {len(expected)} instruction checkpoints,15 primary direct calls,7 vslots,18 native fields; static only')
