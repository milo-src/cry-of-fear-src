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
slots={int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}
for off,d in slots.items():assert struct.unpack('<I',raw(0x101b9818+off,4))[0]==d
assert {o:slots[o]for o in [0x2c,0x30,0x13c,0x144,0x14c,0x158,0x198,0x1a4,0x1c4,0x1cc]}==dict(zip([0x2c,0x30,0x13c,0x144,0x14c,0x158,0x198,0x1a4,0x1c4,0x1cc],[0x100717b0,0x10071640,0x100711a0,0x10071140,0x10071200,0x10071240,0x1011f5d0,0x100716e0,0x100718a0,0x100717a0]))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert struct.unpack('<d',raw(0x101b9b68,8))[0]==2.66
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==.5
assert struct.unpack('<f',raw(0x101a1ed8,4))[0]==8.
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
rv=struct.unpack_from('<I',b,nt+120)[0];x=struct.unpack('<IIHHIIIIIII',raw(base+rv,40));ob,nf,nn,funcs,names,ords=x[5:]
found=[]
for i in range(nn):
 nm=base+struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];entry=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if entry==0x10071940:
  assert raw(nm,len(b'weapon_sledgehammer\0'))==b'weapon_sledgehammer\0';found.append(dict(name='weapon_sledgehammer',entry=hex(entry),ordinal=ob+oi))
assert found==e['exports']==[dict(name='weapon_sledgehammer',entry='0x10071940',ordinal=835)]
anchors={
0x10071112:'push 0x1f8',0x10071110:'jne 0x10071139',0x10071128:'mov DWORD PTR [eax],0x101b9818',0x1007112e:'mov DWORD PTR [eax+0x4],esi',0x10071134:'xor eax,eax',0x10071136:'mov DWORD PTR [eax+0x4],esi',
0x10071143:'mov DWORD PTR [esi+0x128],0x0',0x10071155:'je 0x1007117e',0x10071159:'call DWORD PTR [eax+0x20]',0x1007115e:'je 0x1007117e',0x1007116b:'push 0x101b9a94',0x10071189:'push 0x101a9af4',
0x100711b6:'mov DWORD PTR [eax+0x18],ecx',0x100711b9:'mov DWORD PTR [eax+0x8],0x0',0x100711c0:'mov DWORD PTR [eax+0xc],0xffffffff',0x100711c7:'mov DWORD PTR [eax+0x10],0x0',0x100711ce:'mov DWORD PTR [eax+0x14],0xffffffff',0x100711d5:'mov DWORD PTR [eax+0x1c],0xffffffff',0x100711dc:'mov DWORD PTR [eax],0x2',0x100711e2:'mov DWORD PTR [eax+0x4],0x0',0x100711e9:'mov DWORD PTR [eax+0x20],0x12',0x100711f0:'mov DWORD PTR [eax+0x28],0x1',0x100711fd:'ret 0x4',
0x10071207:'push 0x3',0x1007120b:'call DWORD PTR [eax+0x198]',0x1007121a:'addss xmm0,DWORD PTR ds:0x101a1390',0x10071229:'movss DWORD PTR [eax+0x308],xmm0',
0x10071283:'cmp DWORD PTR [esi+0x1f0],0x0',0x10071294:'jne 0x10071630',0x1007129a:'cmp DWORD PTR [esi+0x128],0x2',0x100712b7:'jbe 0x10071630',0x100712bd:'mov ecx,edi',0x100712d4:'jne 0x100713d6',0x100712e3:'mov DWORD PTR [esi+0x128],0x5',0x10071330:'mulsd xmm1,QWORD PTR ds:0x101a1e48',0x10071343:'movss DWORD PTR [esi+0x1cc],xmm0',0x10071354:'movss DWORD PTR [esi+0x12c],xmm2',0x1007135e:'cmp ecx,0x5',0x100713c1:'mov DWORD PTR [esi+0x128],0x0',0x100713cb:'movss DWORD PTR [esi+0x1d8],xmm1',
0x100713e2:'jbe 0x100714a8',0x100713f1:'test DWORD PTR [eax+0x1a8],0x40000',0x1007140a:'je 0x100714a8',0x10071413:'je 0x100714a8',0x10071423:'mov DWORD PTR [esi+0x128],0x1',0x10071473:'mulsd xmm1,QWORD PTR ds:0x101a1e48',0x100714b3:'test DWORD PTR [edx+0x1a8],0x40000',0x100714c6:'jbe 0x10071592',0x100714de:'jne 0x10071592',0x100714f4:'jbe 0x10071592',0x10071535:'jnp 0x10071595',0x1007153f:'push 0x5',0x1007158a:'movss DWORD PTR [esi+0x12c],xmm0',0x100715a9:'jb 0x10071630',0x100715bf:'jbe 0x10071630',0x100715d9:'push 0x6',0x1007161e:'mov DWORD PTR [esi+0x128],0x0',0x10071628:'movss DWORD PTR [esi+0x1cc],xmm0',
0x100716f3:'ja 0x10071799',0x10071707:'comiss xmm0,DWORD PTR [ecx+0x21f0]',0x1007170e:'ja 0x10071799',0x10071714:'cmp DWORD PTR [esi+0x128],0x0',0x1007171f:'push 0x101b9b50',0x10071733:'call DWORD PTR [eax+0x198]',0x10071740:'mov DWORD PTR [esp],0x3f800000',0x10071749:'call DWORD PTR [eax+0x8]',0x10071752:'mov DWORD PTR [eax+0x78],0x100e7da0',0x10071765:'addsd xmm0,QWORD PTR ds:0x101b9b68',0x10071785:'addsd xmm0,QWORD PTR ds:0x101b9b68',
0x100717ca:'call DWORD PTR [eax+0x30]',0x100717d3:'mov DWORD PTR [esi+0x168],0x12',0x10071808:'mov DWORD PTR [esi+0x1e4],0xffffffff',0x10071819:'cmp DWORD PTR [esi+0x110],0x0',0x1007183a:'sub ecx,DWORD PTR [eax+0x98]',0x10071840:'mov DWORD PTR [esi+0x110],ecx',0x10071846:'je 0x10071830',0x10071852:'mov DWORD PTR [esi+0x110],eax',0x10071860:'mov DWORD PTR [eax+0x160],0x63',0x1007186a:'mov DWORD PTR [esi+0x158],0x5',0x10071874:'mov DWORD PTR [esi+0x15c],0x29a',0x10071889:'mov DWORD PTR [esi+0x10c],ecx',
0x100718bb:'ja 0x10071930',0x100718d1:'ja 0x10071930',0x100718de:'ja 0x10071930',0x100718e0:'cmp DWORD PTR [esi+0x128],0x0',0x100718f1:'push 0x2',0x10071928:'fadd DWORD PTR [eax]',0x1007192a:'fstp DWORD PTR [esi+0x1d8]',
0x1000f398:'je 0x1000f3d4',0x1000f3a3:'jge 0x1000f3d4',0x1000f3ba:'jle 0x1000f3d4',0x1000f3c4:'divss xmm0,DWORD PTR [edx+ecx*1+0x20]',0x100f5da2:'cmp BYTE PTR [ecx+0x3aa],al',0x1011ab25:'fld DWORD PTR [eax]',
}
for a,t in anchors.items():at(a,t)
for a,d in [(0x10071177,0x1011c1a0),(0x10071195,0x1011c1a0),(0x100712bf,0x100f5da0),(0x10071315,0x1000f390),(0x10071395,0x1000f390),(0x10071455,0x1000f390),(0x10071569,0x1000f390),(0x10071603,0x1000f390),(0x10071632,0x1011d560),(0x10071724,0x100ea240),(0x10071814,0x1011d150),(0x100718a7,0x1011ab20),(0x1007191b,0x1000f390)]:rel(a,d)
rel(0x10071940,0x100710e0,0xe9)
assert raw(0x100717a0,6)==bytes.fromhex('b8 01 00 00 00 c3')
# Only output fields in the literal body; iFlags+24 remains caller-owned.
assert not any('[eax+0x24]'in t for a,t in ins.items()if 0x100711a0<=a<0x10071200)
# Native caller does not debit stamina or cancel pending player Think on Holster.
assert [t for a,t in ins.items()if 0x100716e0<=a<=0x1007179a and '0x21f0'in t]==['comiss xmm0,DWORD PTR [ecx+0x21f0]']
assert not any('+0x78]'in t for a,t in ins.items()if 0x10071200<=a<=0x10071231)
assert [a for a,t in ins.items()if 0x10071240<=a<=0x1007163c and t=='ret']==[0x1007163c]
# JA rejects only ordered greater; JBE rejects less/equal/unordered.
for outcome,cf,zf in [('less',1,0),('equal',0,1),('greater',0,0),('unordered',1,1)]:
 assert ((not cf)and(not zf))==(outcome=='greater')
 assert bool(cf or zf)==(outcome!='greater')
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS SledgeHammer: 14 C / 14 ASM / {rows} byte rows / 11 new cards; lifecycle, motion, primary and idle; hit callback remains partial')

