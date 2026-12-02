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

primary='10018500 10026b80 100269b0 100260f0 1011ee40 1011e7e0 10025f40 10025ef0 10025fc0 10026000 100269a0 10026ad0 10026ae0'.split()
ends='1001855c 10026b85 10026ac7 10026177 1011ee9f 1011e811 10025fb1 10025f35 10025ff2 100260ea 100269a3 10026ad3 10026b79'.split()
expected_ranges={a:(int(a,16),int(hi,16))for a,hi in zip(primary,ends)}
assert e['primary']==primary and len(e['source_c'])==20 and len(e['ranges'])==20 and not e['target_executed']
assert {f['entry'][2:]:(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in primary}==expected_ranges
# Authored instructions substantiate the C/native discrepancies and ABI.
points='''1001850e|call DWORD PTR ds:0x10222f9c
10018521|mov ecx,DWORD PTR [esi+0x20c]
1001852b|mov eax,DWORD PTR [ecx+0x7c]
10018530|jne 0x10018559
10018532|push 0x218
10018538|call DWORD PTR ds:0x10223044
10018546|je 0x10018554
10018548|mov DWORD PTR [eax],0x101a79e0
1001854e|mov DWORD PTR [eax+0x4],esi
10018554|xor eax,eax
10018556|mov DWORD PTR [eax+0x4],esi
100269b5|mov edx,0x101ab4a0
100269bd|sub edx,DWORD PTR [eax+0x98]
100269c6|mov DWORD PTR [eax],edx
100269ca|call DWORD PTR [eax+0x30]
100269cd|mov ecx,DWORD PTR [esi+0x170]
100269e7|push 0x101a9af4
100269f5|call DWORD PTR ds:0x10222f50
100269fb|mov edx,DWORD PTR [esi+0x4]
10026a01|mov DWORD PTR [esi+0x168],0x14
10026a0b|mov DWORD PTR [esi+0x158],0x0
10026a15|mov DWORD PTR [esi+0x15c],0x0
10026a1f|movss xmm0,DWORD PTR [edx+0x168]
10026a27|comiss xmm0,DWORD PTR ds:0x101a1370
10026a2e|jbe 0x10026a36
10026a30|cvttss2si eax,xmm0
10026a36|ucomiss xmm0,DWORD PTR ds:0x101a1f60
10026a3e|test ah,0x44
10026a41|jp 0x10026a4d
10026a43|mov DWORD PTR [esi+0x1e4],0xfffffd66
10026a4d|mov eax,0xd
10026a52|mov DWORD PTR [esi+0x1f4],eax
10026a58|cmp DWORD PTR [esi+0x110],0x0
10026a5f|mov BYTE PTR [esi+0x107],0x0
10026a66|jne 0x10026a88
10026a75|mov ecx,0x101ab4bc
10026a7a|sub ecx,DWORD PTR [eax+0x98]
10026a80|mov DWORD PTR [esi+0x110],ecx
10026a86|je 0x10026a70
10026a88|mov eax,DWORD PTR [esi+0x174]
10026a92|mov DWORD PTR [esi+0x110],eax
10026a98|mov DWORD PTR [edx+0x160],0x63
10026aa7|mov BYTE PTR [esi+0x13c],0x0
10026ab9|mov DWORD PTR [esi+0x10c],ecx
10026111|mov eax,DWORD PTR [esi+0x16c]
1002611c|je 0x10026127
10026127|mov eax,DWORD PTR [esi+0x170]
1002612f|je 0x1002613a
10026149|mov DWORD PTR [esi+0x1fc],eax
10025ef0|cmp DWORD PTR [ecx+0x1e4],0xfffffd66
10025efa|mov DWORD PTR [ecx+0x128],0x0
10025f04|mov DWORD PTR [ecx+0x140],0x0
10025f0e|jne 0x10025f1a
10025f10|mov DWORD PTR [ecx+0x1e4],0x0
10025f1a|push 0x0
10025f1c|push 0x0
10025f1e|push 0x101ab5d8
10025f23|push 0x0
10025f25|push 0x101a9af4
10025f2a|push 0x101ab4f4
10025f34|ret
10025f56|mov DWORD PTR [eax+0x18],edx
10025f59|mov DWORD PTR [eax+0x8],0x101ab5c4
10025f60|mov DWORD PTR [eax+0xc],0x82
10025f67|mov DWORD PTR [eax+0x10],0x0
10025f6e|mov DWORD PTR [eax+0x14],0xffffffff
10025f75|mov DWORD PTR [eax+0x1c],0xd
10025f7c|mov DWORD PTR [eax],0x4
10025f82|mov DWORD PTR [eax+0x4],0x2
10025f89|mov DWORD PTR [eax+0x24],0x0
10025f90|mov DWORD PTR [ecx+0x168],0x14
10025f9a|mov DWORD PTR [eax+0x20],0x14
10025fa1|mov DWORD PTR [eax+0x28],0x5
10025fa8|mov eax,0x1
10025fae|ret 0x4
10025fc3|push 0x0
10025fc5|push 0x1
10025fc7|push 0x3
10025fcb|call DWORD PTR [eax+0x198]
10025fda|addss xmm0,DWORD PTR ds:0x101a1390
10025fe2|mov eax,DWORD PTR [esi+0x160]
10025fe9|movss DWORD PTR [eax+0x308],xmm0
10025ff1|ret
10026003|cmp BYTE PTR [esi+0x1f8],0x0
1002600a|je 0x1002607a
1002600c|cmp DWORD PTR [esi+0x1f0],0x0
10026013|jne 0x1002607a
1002601d|call DWORD PTR [eax+0x198]
10026033|addss xmm0,DWORD PTR ds:0x101a1390
10026041|mov DWORD PTR [esp+0x4],0x3f4ccccd
10026049|mov BYTE PTR [esi+0x1f8],0x0
10026050|mov DWORD PTR [esp],0x3f800000
10026057|shufps xmm0,xmm0,0x0
1002605b|movups XMMWORD PTR [esi+0x1cc],xmm0
10026083|comiss xmm0,DWORD PTR [esi+0x100]
1002608a|jbe 0x100260e2
10026097|comiss xmm0,xmm1
1002609a|jbe 0x100260b3
1002609c|cvtps2pd xmm0,xmm0
1002609f|subsd xmm0,QWORD PTR ds:0x101a1e18
100260a7|cvtpd2ps xmm0,xmm0
100260ab|movss DWORD PTR [esi+0x118],xmm0
100260b3|comiss xmm1,xmm0
100260b6|jbe 0x100260c2
100260b8|mov DWORD PTR [esi+0x118],0x0
100260cb|cvtps2pd xmm0,xmm0
100260ce|addsd xmm0,QWORD PTR ds:0x101a1df8
100260d6|cvtpd2ps xmm0,xmm0
100260da|movss DWORD PTR [esi+0x100],xmm0
10026aed|mov DWORD PTR [esp],0x3db27eb6
10026af4|push eax
10026af5|mov ecx,DWORD PTR [esi+0x160]
10026b0d|comiss xmm0,DWORD PTR [eax]
10026b10|ja 0x10026b74
10026b12|cmp BYTE PTR [esi+0x1f8],0x0
10026b1b|cmp DWORD PTR [esi+0x128],0x0
10026b24|cmp DWORD PTR [esi+0x140],0x0
10026b37|call DWORD PTR [eax+0x198]
10026b46|push DWORD PTR [eax+0x21c]
10026b4c|mov eax,DWORD PTR [esi+0x4]
10026b4f|push DWORD PTR [eax+0x20c]
10026b55|call DWORD PTR ds:0x10223070
10026b5b|add esp,0x4
10026b5e|push eax
10026b69|add esp,0x8
10026b6c|fadd DWORD PTR [eax]
10026b6e|fstp DWORD PTR [esi+0x1d8]
1011ee52|jne 0x1011ee5a
1011ee57|ret 0x4
1011ee62|push 0x3
1011ee64|push 0x1021b5e0
1011ee69|mov edx,DWORD PTR [ecx+0x1d0]
1011ee76|push 0x101e67d0
1011ee7d|je 0x1011ee8f
1011ee81|mov ecx,edi
1011ee8c|ret 0x4
1011ee8f|add eax,DWORD PTR [ecx]
1011ee91|mov ecx,edi
1011ee9c|ret 0x4
1011e7f0|jne 0x1011e7f7
1011e7f4|ret 0x4
1011e7f7|mov ecx,DWORD PTR [ebp+0x8]
1011e7fa|push 0x3
1011e7fc|push 0x1021b5e0
1011e802|push 0x101e67d0
1011e80e|ret 0x4
100269a0|ret 0x0
10026ad0|ret 0x0
100dfebe|ret 0x8
1000f39a|mov eax,DWORD PTR [ebp+0xc]
1000f3a3|jge 0x1000f3d4
1000f3c4|divss xmm0,DWORD PTR [edx+ecx*1+0x20]
1000f3cf|fld DWORD PTR [ebp+0x8]'''
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
tails={0x10026b80:0x10018500,0x100260e5:0x1011d560,0x10026ac2:0x1011d150}
for a,d in tails.items():rel(a,d,0xe9)
calls={0x10025f2f:0x1011c1a0,0x10026072:0x100fc9f0,0x100260f8:0x10116990,0x10026102:0x10116990,0x1002610c:0x10116990,0x1002611f:0x10116940,0x10026132:0x10116940,0x1002613f:0x10116990,0x1002614f:0x10116a30,0x10026159:0x10116a30,0x10026163:0x10116a30,0x1002616d:0x10116a30,0x10026afb:0x100dfea0,0x10026b5f:0x1000f390,0x1011ee4b:0x1011ede0,0x1011ee84:0x1011adc0,0x1011ee94:0x1011adc0,0x1011e7e9:0x1011e7a0,0x1011e807:0x10117010}
direct={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in expected_ranges.values())};assert direct==calls
for a,d in calls.items():rel(a,d)
branches=0
for a,t in ins.items():
 m=re.fullmatch(r'j\w+ (0x[0-9a-f]+)',t)
 if m:
  owner=next(((lo,hi)for lo,hi in expected_ranges.values()if lo<=a<hi),None)
  if owner:
   target=int(m[1],16);assert owner[0]<=target<owner[1]and target in ins or tails.get(a)==target,(hex(a),t);branches+=1
vp=0x101a79e0;assert struct.unpack('<I',raw(vp-4,4))[0]==0x101f8ff4
assert struct.unpack('<5I',raw(0x101f8ff4,20))[3]==0x1021c9fc and string(0x1021ca04)=='.?AVCBrowningWheelchair@@'
slots={0x2c:0x100269b0,0x30:0x100260f0,0x38:0x1011ee40,0x3c:0x1011e7e0,0x13c:0x10025f40,0x144:0x10025ef0,0x14c:0x10025fc0,0x158:0x10026000,0x198:0x1011f5d0,0x1a4:0x10026180,0x1a8:0x100269a0,0x1ac:0x10026ad0,0x1c0:0x10026880,0x1c4:0x10026ae0}
assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}==slots
for off,d in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==d
expected=[('m_bWaitingToRedeploy',12,0x1f8),('m_vAimingVector',7,0x200),('m_vEndVector',7,0x20c)]
for i,(name,ty,off)in enumerate(expected):
 a=0x1021b5e0+16*i;t,nm,o,n,flags=struct.unpack('<IIIhH',raw(a,16));assert(t,o,n,flags)==(ty,off,1,0)and string(nm)==name
 assert e['save_tables'][0]['fields'][i]==dict(record_va=hex(a),name=name,type_id=ty,offset=hex(off),count=1,flags=0)
constants=[(0x101a1370,'f',0),(0x101a1390,'f',1),(0x101a1f60,'f',-2),(0x101a1e18,'d',.25),(0x101a1df8,'d',.1)]
for a,fmt,value in constants:assert struct.unpack('<'+fmt,raw(a,struct.calcsize('<'+fmt)))[0]==value
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert string(0x101ab5c4)=='пистолета Браунинг' and string(0x101ab4bc)=='inventoryitems/weapons/weapon_browning_wheelchair.txt'
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10223070:'pfnGetModelPtr'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'weapon_browning_wheelchair':(814,0x10026b80)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==13 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS wheelchair-browning:13 complete saved C,20 C/20 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,{len(direct)} direct calls,3 tails,4 API slots,3 native fields,1 export; static only')

