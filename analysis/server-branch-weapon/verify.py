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

primary='100253f0 10025450 10025550 10025610 10025670 100256e0 10025af0 10025b80 10025cc0 10025d70 10025d80 10025e50 10025ee0'.split()
assert e['primary']==primary and len(e['source_c'])==17 and len(e['ranges'])==17 and not e['target_executed']
ends=[0x1002544c,0x10025549,0x10025603,0x10025670,0x100256d1,0x10025aeb,0x10025b7b,0x10025cb7,0x10025d69,0x10025d76,0x10025e4d,0x10025edc,0x10025ee5]
for a,end in zip(primary,ends):
 q=[q for q in e['ranges']if q['entry']=='0x'+a];assert len(q)==1
 assert (int(q[0]['start'],16),int(q[0]['end_exclusive'],16))==(int(a,16),end)
 c=(R/next(q['path']for q in e['source_c']if q['entry']=='0x'+a)).read_text(encoding='utf8')
 assert f'// range: 0x{a}-0x{end-1:x} inclusive'in c
assert struct.unpack('<I',raw(0x10025423,4))[0]==0x200
assert struct.unpack('<I',raw(0x1002543a,4))[0]==0x101ab174
assert struct.unpack('<I',raw(0x101ab170,4))[0]==0x101f95c0
assert struct.unpack('<5I',raw(0x101f95c0,20))[3]==0x1021cbe0 and string(0x1021cbe8)=='.?AVCBranch@@'
assert e['rtti']==[dict(vptr='0x101ab174',col='0x101f95c0',type='0x1021cbe0',name='.?AVCBranch@@')]
slots={0x2c:0x10025d80,0x30:0x10025af0,0x38:0x1011ede0,0x3c:0x1011e7a0,0x13c:0x10025610,0x144:0x10025450,0x14c:0x10025670,0x158:0x100256e0,0x198:0x1011f5d0,0x1a4:0x10025b80,0x1a8:0x10025cc0,0x1c4:0x10025e50,0x1cc:0x10025d70,0x1d4:0x10025550}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101ab174+off,4))[0]==dst
assert struct.unpack('<II',raw(0x101a4dac,8))==(0x10017110,0x1000e1f0)
points="""100253fe|call DWORD PTR ds:0x10222f9c
10025411|mov ecx,DWORD PTR [esi+0x20c]
1002541b|mov eax,DWORD PTR [ecx+0x7c]
10025420|jne 0x10025449
10025428|call DWORD PTR ds:0x10223044
10025438|mov DWORD PTR [eax],0x101ab174
1002543e|mov DWORD PTR [eax+0x4],esi
10025444|xor eax,eax
10025446|mov DWORD PTR [eax+0x4],esi
1002545f|cmp BYTE PTR [edx+eax*1+0x3f4],0x0
10025471|je 0x100254f8
10025479|call DWORD PTR [eax+0x20]
1002547e|jne 0x100254c7
100254a3|push 0x2
100254b0|push 0x0
100254b2|push 0x0
100254b4|push 0x101ab460
100254b9|push DWORD PTR [esi+0x160]
100254d3|call DWORD PTR [eax+0x20]
100254d8|je 0x100254f8
100254e3|push 0x1
100254e5|push 0x101ab434
1002550d|cmp BYTE PTR [eax+ecx*1+0x3f4],0x0
10025515|jne 0x10025534
10025517|push 0xe
1002551e|mov BYTE PTR [eax+ecx*1+0x3f4],0x1
10025534|push 0x1
10025567|ja 0x10025601
10025578|ja 0x10025601
10025589|ja 0x10025601
1002558b|cmp DWORD PTR [esi+0x128],0x0
10025594|cmp DWORD PTR [esi+0x140],0x0
1002559d|push 0x257
100255ad|cmp eax,0x32
100255b2|push 0x2
100255d5|push 0xb
100255e7|push 0xa
100255f9|push 0x9
10025626|mov DWORD PTR [eax+0x18],ecx
10025629|mov DWORD PTR [eax+0x8],0x0
10025630|mov DWORD PTR [eax+0xc],0xffffffff
10025637|mov DWORD PTR [eax+0x10],0x0
1002563e|mov DWORD PTR [eax+0x14],0xffffffff
10025645|mov DWORD PTR [eax+0x1c],0xffffffff
1002564c|mov DWORD PTR [eax],0x2
10025652|mov DWORD PTR [eax+0x4],0x0
10025659|mov DWORD PTR [eax+0x20],0x10
10025660|mov DWORD PTR [eax+0x28],0x1
10025667|mov eax,0x1
1002566d|ret 0x4
1002567b|push 0x2
100256b4|fadd DWORD PTR [eax]
100256bd|fstp DWORD PTR [ebp-0x4]
100256c5|movss DWORD PTR [eax+0x308],xmm0
10025700|mulss xmm0,xmm0
10025704|mulss xmm1,xmm1
10025708|addss xmm0,xmm1
1002570f|cvtps2pd xmm0,xmm0
10025716|ja 0x1002571e
10025718|sqrtsd xmm0,xmm0
10025723|cmp DWORD PTR [esi+0x1f0],0x0
1002572a|cvtsd2ss xmm0,xmm0
1002572e|movss DWORD PTR [esp+0xc],xmm0
1002573a|cmp DWORD PTR [esi+0x140],0x0
10025747|cmp DWORD PTR [esi+0x128],0x2
10025764|jbe 0x10025ade
10025779|je 0x1002580b
10025781|jne 0x10025883
1002578c|push 0xc
10025790|mov DWORD PTR [esi+0x128],0x5
100257cc|fstp DWORD PTR [esp+0x10]
100257dd|mulsd xmm1,QWORD PTR ds:0x101a1e48
100257e8|addsd xmm1,xmm0
100257ec|cvtpd2ps xmm0,xmm1
100257f0|movss DWORD PTR [esi+0x1cc],xmm0
10025801|movss DWORD PTR [esi+0x12c],xmm2
1002580b|cmp ecx,0x5
10025818|push 0xd
10025859|addss xmm0,DWORD PTR [eax]
1002586e|mov DWORD PTR [esi+0x128],0x0
10025878|movss DWORD PTR [esi+0x1d8],xmm1
1002588f|jbe 0x1002593e
1002589e|test DWORD PTR [eax+0x1a8],0x40000
100258b4|cmp eax,0x5
100258bd|cmp eax,0x1
100258ca|push 0x5
100258cc|mov DWORD PTR [esi+0x128],0x1
10025918|addss xmm0,DWORD PTR [eax]
1002591c|movss DWORD PTR [esi+0x1cc],xmm0
10025924|xorps xmm0,xmm0
10025930|movss DWORD PTR [esi+0x12c],xmm1
10025949|test DWORD PTR [edx+0x1a8],0x40000
1002595c|jbe 0x10025a28
1002598a|jbe 0x10025a28
1002599a|mulss xmm0,xmm0
1002599e|mulss xmm1,xmm1
100259a2|addss xmm0,xmm1
100259b0|ja 0x100259b8
100259b2|sqrtsd xmm0,xmm0
100259c4|ucomiss xmm0,xmm1
100259c7|lahf
100259c8|test ah,0x44
100259cb|jnp 0x10025a2b
100259d5|push 0x6
10025a0c|mov edi,DWORD PTR [esi+0x160]
10025a20|movss DWORD PTR [esi+0x12c],xmm0
10025a28|xorps xmm1,xmm1
10025a2e|test DWORD PTR [eax+0x1a8],0x40000
10025a38|je 0x10025a45
10025a3a|comiss xmm1,DWORD PTR [esp+0xc]
10025a3f|jb 0x10025ade
10025a55|jbe 0x10025ade
10025a61|cmp eax,0x5
10025a66|cmp eax,0x1
10025a73|push 0x7
10025abb|movss DWORD PTR [esi+0x1cc],xmm0
10025acc|mov DWORD PTR [esi+0x128],0x0
10025ad6|movss DWORD PTR [esi+0x1d8],xmm1
10025b25|mov eax,DWORD PTR [esi+0x16c]
10025b3b|mov eax,DWORD PTR [esi+0x170]
10025b68|call DWORD PTR [eax+0x20]
10025b93|ja 0x10025cb5
10025b99|cmp DWORD PTR [esi+0x128],0x0
10025ba6|cmp DWORD PTR [esi+0x140],0x0
10025bc3|je 0x10025bd1
10025bc8|jne 0x10025c38
10025bcd|push 0x4
10025bd5|push 0x3
10025be8|mov DWORD PTR [esp],0x3ebd70a4
10025bf1|call DWORD PTR [eax+0x8]
10025bfa|mov DWORD PTR [eax+0x78],0x100e6e90
10025c30|fadd DWORD PTR [eax]
10025c32|fstp DWORD PTR [esi+0x1cc]
10025c40|push 0x101ab480
10025c69|push 0x101ab3f0
10025c6e|push 0x1
10025cad|fadd DWORD PTR [eax]
10025caf|fstp DWORD PTR [esi+0x1d8]
10025cd7|ja 0x10025d67
10025ce8|ja 0x10025d67
10025cea|cmp DWORD PTR [esi+0x128],0x0
10025cf3|cmp DWORD PTR [esi+0x140],0x0
10025d03|mov DWORD PTR [esp],0x3e99999a
10025d0c|call DWORD PTR [eax+0x8]
10025d1c|mov DWORD PTR [eax+0x78],0x100f9790
10025d17|push 0x101ab490
10025d36|push 0x8
10025d47|addss xmm0,DWORD PTR ds:0x101a1390
10025d4f|movss DWORD PTR [esi+0x1d8],xmm0
10025d57|movss DWORD PTR [esi+0x1d0],xmm0
10025d5f|movss DWORD PTR [esi+0x1cc],xmm0
10025d70|mov eax,0x1
10025d75|ret
10025d96|mov DWORD PTR [eax],edx
10025d9a|call DWORD PTR [eax+0x30]
10025da3|mov DWORD PTR [esi+0x168],0x10
10025dd8|mov DWORD PTR [esi+0x1e4],0xffffffff
10025de9|cmp DWORD PTR [esi+0x110],0x0
10025e05|mov ecx,0x101ab380
10025e0a|sub ecx,DWORD PTR [eax+0x98]
10025e10|mov DWORD PTR [esi+0x110],ecx
10025e16|je 0x10025e00
10025e18|mov eax,DWORD PTR [esi+0x174]
10025e22|mov DWORD PTR [esi+0x110],eax
10025e2b|mov ecx,0x101ab35c
10025e30|mov DWORD PTR [eax+0x160],0x63
10025e45|mov DWORD PTR [esi+0x10c],ecx
10025e6b|ja 0x10025ed7
10025e81|ja 0x10025ed7
10025e8e|ja 0x10025ed7
10025e98|push 0x0
10025ecf|fadd DWORD PTR [eax]
10025ed1|fstp DWORD PTR [esi+0x1d8]
100f5da0|xor eax,eax
100f5da2|cmp BYTE PTR [ecx+0x3aa],al
100f5da8|setne al
1000e202|call DWORD PTR [eax+0x4]
1000e206|ret 0x4"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x100254ab:0x100fc9f0,0x100254bf:0x10119810,0x100254f1:0x1011c1a0,0x1002552d:0x1011c1a0,0x10025542:0x1011c1a0,0x100256a7:0x1000f390,0x1002571e:0x1016be90,0x1002576c:0x100f5da0,0x100257c2:0x1000f390,0x10025842:0x1000f390,0x100258fe:0x1000f390,0x100259b8:0x1016be90,0x100259ff:0x1000f390,0x10025a9d:0x1000f390,0x10025ae0:0x1011d560,0x10025af8:0x10116990,0x10025b02:0x10116990,0x10025b0c:0x10116990,0x10025b16:0x10116a30,0x10025b20:0x10116a30,0x10025b33:0x10116940,0x10025b47:0x10116940,0x10025b54:0x10116a30,0x10025b74:0x10116990,0x10025c23:0x1000f390,0x10025c45:0x100ea240,0x10025c76:0x100fc9f0,0x10025ca0:0x1000f390,0x10025d29:0x100ea240,0x10025de4:0x1011d150,0x10025e57:0x1011ab20,0x10025ec2:0x1000f390}
for a,d in calls.items():rel(a,d)
rel(0x10025ee0,0x100253f0,0xe9)
primary_ins={a:t for a,t in ins.items()if any(int(start,16)<=a<end for start,end in zip(primary,ends))}
assert {a:int(t[7:],16)for a,t in primary_ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x10025ee0;branches+=1
# All nine duration calls retain sequence as arg2 across the one-arg engine call.
duration=[a for a,t in primary_ins.items()if t=='call DWORD PTR ds:0x10223070'];assert len(duration)==9
for a in duration:
 at(a-15,'push DWORD PTR [eax+0x21c]');at(a-9,'mov eax,DWORD PTR [esi+0x4]');at(a-6,'push DWORD PTR [eax+0x20c]')
 at(a+6,'add esp,0x4');at(a+9,'push eax');rel(a+10,0x1000f390)
assert not any('[eax+0x24]'in t for a,t in primary_ins.items()if 0x10025610<=a<0x10025670)
assert not any(re.search(r'\[esi\+0x(?:128|140)\]',t)for a,t in primary_ins.items()if 0x10025450<=a<0x10025549)
assert raw(0x10025d70,6)==bytes.fromhex('b801000000c3')
literals={0x101ab34c:'weapon_branch',0x101ab35c:'models/weapons/branch/w_branch.mdl',0x101ab380:'inventoryitems/weapons/weapon_branch.txt',0x101ab3ac:'models/weapons/branch/v_branch.mdl',0x101ab3d0:'weapons/branch/branch_hit.wav',0x101ab3f0:'weapons/branch/branch_swing.wav',0x101ab410:'weapons/branch/branch_first_get.wav',0x101ab434:'police/models/weapons/branch/p_branch.mdl',0x101ab460:'Думаю, это лучше, чем ничего...',0x101ab480:'branch_attack',0x101ab490:'branch_melee',0x101a9af4:'models/null.mdl',0x101a9b48:'crowbar'}
for a,t in literals.items():assert string(a)==t
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.0 and struct.unpack('<d',raw(0x101a1e48,8))[0]==0.5
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10223070:'pfnGetModelPtr',0x102230b0:'pfnRandomLong'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
assert {t for t in primary_ins.values()if t.startswith('call DWORD PTR ds:')}=={'call DWORD PTR ds:'+hex(a)for a in apis}
header=(R/'external/hlsdk-portable/dlls/weapons.h').read_text();part=header[header.index('typedef struct'):header.index('} ItemInfo;')]
fields=re.findall(r'(?:int|(?:const\s+)?char\s*\*)\s*(\w+)\s*;',part)
assert fields[-11:]==['iSlot','iPosition','pszAmmo1','iMaxAmmo1','pszAmmo2','iMaxAmmo2','pszName','iMaxClip','iId','iFlags','iWeight'],fields
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'weapon_branch':(813,0x10025ee0)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==13 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS branch-weapon:13 complete new C,17 source C/17 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,{len(calls)} direct calls,1 tail,14 virtual slots,5 API slots,9 duration ABI sequences,1 export; static only')
