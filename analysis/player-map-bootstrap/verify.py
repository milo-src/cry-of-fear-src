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
assert e['primary']==['100f1f30'] and not e['target_executed']
assert len(e['source_c'])==3 and len(e['ranges'])==4
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
body=[(a,t)for a,t in sorted(ins.items())if 0x100f1f30<=a<0x100f2a4f];assert len(body)==904
for a,t in {
0x100f1f38:'push 0x1',0x100f1f3a:'mov ebx,ecx',0x100f1f3c:'call DWORD PTR ds:0x10223068',0x100f1f47:'mov DWORD PTR [ebp-0x8],edi',0x100f1f4c:'je 0x100f2a49',
0x100f1f53:'push 0x101ca414',0x100f1f73:'cmp DWORD PTR [ecx+0x24c],0x0',0x100f1f7a:'jne 0x100f1f92',0x100f1f7f:'mov DWORD PTR [esp],0x0',0x100f1f86:'mov ecx,esi',0x100f1f88:'push 0x3',0x100f1f8a:'push ebx',0x100f1f8b:'push ebx',0x100f1f8c:'call DWORD PTR [eax+0xe8]',0x100f1f92:'movaps xmm0,XMMWORD PTR ds:0x101ddb00',0x100f1f9e:'movups XMMWORD PTR [ebx+0x3f4],xmm0',0x100f1fa6:'movups XMMWORD PTR [ebx+0x404],xmm0',0x100f1fb9:'jne 0x100f1f70',
0x100f1fbb:'mov ecx,DWORD PTR ds:0x10222ee4',0x100f1fc3:'je 0x100f2019',0x100f1fc7:'call DWORD PTR [eax+0x20]',0x100f1fcc:'je 0x100f2019',0x100f1fce:'push 0x101db8c4',0x100f1fe6:'cmp DWORD PTR [ecx+0x248],0x0',0x100f1fed:'je 0x100f2005',0x100f1ff2:'mov DWORD PTR [esp],0x44268000',0x100f1ff9:'mov ecx,esi',0x100f1ffb:'push 0x3',0x100f1ffd:'push ebx',0x100f1ffe:'push ebx',0x100f1fff:'call DWORD PTR [eax+0xe8]',0x100f2017:'jne 0x100f1fe3',
0x100f2019:'push 0x101db8d8',0x100f2033:'mov DWORD PTR [esp],0x0',0x100f203a:'mov ecx,esi',0x100f203c:'push 0x3',0x100f203e:'push ebx',0x100f203f:'push ebx',0x100f2040:'call DWORD PTR [edx+0xe8]',0x100f2058:'jne 0x100f2030',
0x100f205a:'push 0x101db8e4',0x100f2070:'push 0x21',0x100f2072:'mov ecx,ebx',0x100f2079:'or DWORD PTR [ebx+0x2500],0x8',0x100f2080:'mov ecx,ebx',0x100f2082:'push 0x0',0x100f209b:'jne 0x100f2070',
0x100f20a2:'push 0x101a8bd4',0x100f20a7:'mov ecx,DWORD PTR [eax+0x98]',0x100f20ad:'add ecx,DWORD PTR [eax+0xc]',0x100f20bb:'jne 0x100f20fd',0x100f20c2:'mov edx,0x101db8f8',0x100f20cd:'add ecx,DWORD PTR [eax+0xc]',0x100f20d0:'mov al,BYTE PTR [ecx]',0x100f20d2:'cmp al,BYTE PTR [edx]',0x100f20d6:'test al,al',0x100f20da:'mov al,BYTE PTR [ecx+0x1]',0x100f20dd:'cmp al,BYTE PTR [edx+0x1]',0x100f20ea:'jne 0x100f20d0',0x100f20ec:'xor eax,eax',0x100f20f7:'jne 0x100f24df',
0x100f20fd:'xor esi,esi',0x100f2110:'mov eax,0x1',0x100f2117:'cmovne esi,eax',0x100f211c:'mov DWORD PTR [ebp-0x4],esi',0x100f2476:'xor edi,edi',0x100f247e:'xor esi,esi',0x100f2485:'test al,al',0x100f2489:'mov eax,0x1',0x100f2491:'cmovne esi,eax',0x100f2499:'test al,al',0x100f249b:'mov eax,0x1',0x100f24a0:'cmovne edi,eax',0x100f24a6:'push DWORD PTR [eax+0x20c]',0x100f24ac:'push 0x0',0x100f24ae:'push DWORD PTR ds:0x102266a0',0x100f24b4:'push 0x1',0x100f24bc:'push DWORD PTR [ebp-0x4]',0x100f24c5:'push esi',0x100f24cc:'push edi',0x100f24dc:'mov edi,DWORD PTR [ebp-0x8]',
0x100f24df:'push 0x101db908',0x100f24f4:'push 0xbc',0x100f24f9:'mov ecx,ebx',0x100f2500:'or DWORD PTR [ebx+0x2500],0x8',0x100f2507:'mov ecx,ebx',0x100f2509:'push 0x0',0x100f2522:'jne 0x100f24f4',0x100f2524:'push 0x101db918',0x100f2538:'je 0x100f2907',0x100f2540:'xor esi,esi',0x100f2555:'mov eax,0x1',0x100f255c:'cmovne esi,eax',0x100f25b4:'mov ecx,0x1',0x100f25b9:'test al,al',0x100f25bc:'mov eax,0x0',0x100f25c1:'cmovne eax,ecx',0x100f25ca:'mov DWORD PTR [ebp-0x4],eax',0x100f25d2:'test al,al',0x100f25d4:'mov ecx,0x1',0x100f25db:'mov eax,0x0',0x100f25e0:'cmovne eax,ecx',0x100f25e9:'mov DWORD PTR [ebp-0xc],eax',
0x100f2899:'push DWORD PTR [eax+0x20c]',0x100f289f:'push 0x0',0x100f28a1:'push DWORD PTR ds:0x102266a0',0x100f28a7:'push 0x1',0x100f28af:'push esi',0x100f28b6:'mov eax,DWORD PTR [ebp-0x4]',0x100f28b9:'push eax',0x100f28c0:'mov eax,DWORD PTR [ebp-0xc]',0x100f28c3:'push eax',0x100f28d3:'push 0x20',0x100f28d5:'mov ecx,ebx',0x100f28dc:'or DWORD PTR [ebx+0x2500],0x8',0x100f28e3:'mov ecx,ebx',0x100f28e5:'push 0x0',0x100f28fe:'jne 0x100f2540',0x100f2904:'mov edi,DWORD PTR [ebp-0x8]',
0x100f2907:'push 0x101db930',0x100f2923:'push DWORD PTR [ecx+0x20c]',0x100f2929:'push 0x0',0x100f292b:'push DWORD PTR ds:0x102265d4',0x100f2931:'push 0x1',0x100f2939:'push 0x1',0x100f2941:'push 0x101a8bf0',0x100f2964:'jne 0x100f2920',0x100f2966:'push 0x101a8be0',0x100f2983:'push DWORD PTR [ecx+0x20c]',0x100f2989:'push 0x0',0x100f298b:'push DWORD PTR ds:0x102265d8',0x100f2991:'push 0x1',0x100f29b1:'jne 0x100f2980',
0x100f29b3:'mov eax,ds:0x10223188',0x100f29b8:'mov esi,0x1',0x100f29bd:'cmp DWORD PTR [eax+0x94],esi',0x100f29c3:'jle 0x100f29ee',0x100f29c5:'cmp DWORD PTR [edi],0x0',0x100f29c8:'jne 0x100f29df',0x100f29ca:'mov ecx,DWORD PTR [edi+0x7c]',0x100f29cf:'je 0x100f29df',0x100f29d1:'mov eax,DWORD PTR [ecx]',0x100f29d3:'push ebx',0x100f29d4:'call DWORD PTR [eax+0x118]',0x100f29da:'mov eax,ds:0x10223188',0x100f29e0:'add edi,0x32c',0x100f29e6:'cmp esi,DWORD PTR [eax+0x94]',0x100f29ec:'jl 0x100f29c5',
0x100f29ee:'cmp DWORD PTR [ebx+0x5ec],0x0',0x100f29fb:'je 0x100f2a26',0x100f29fd:'mov DWORD PTR [esp],0x3f000000',0x100f2a04:'call DWORD PTR [eax+0x8]',0x100f2a08:'mov DWORD PTR [esp],0x3f800000',0x100f2a0f:'push 0x101db940',0x100f2a14:'mov DWORD PTR [ebx+0x78],0x100ea1f0',0x100f2a1b:'call DWORD PTR ds:0x10223034',0x100f2a26:'mov DWORD PTR [ebx+0x78],0x0',0x100f2a2d:'mov DWORD PTR [esp],0x0',0x100f2a34:'call DWORD PTR [eax+0x8]',0x100f2a37:'push 0x0',0x100f2a39:'push 0x2',0x100f2a3b:'push 0x101b5fb0',0x100f2a40:'push ebx',0x100f2a4e:'ret',
0x100f8432:'cmp DWORD PTR [ebx+0x2810],0x0',0x100f8439:'jne 0x100f844c',0x100f843b:'mov ecx,ebx',0x100f8442:'mov DWORD PTR [ebx+0x2810],0x1',
0x100ea1f3:'mov ecx,DWORD PTR [esi+0x5ec]',0x100ea1fb:'je 0x100ea23e',0x100ea202:'push 0x64',0x100ea204:'push 0x0',0x100ea20f:'add eax,ecx',0x100ea211:'mov DWORD PTR [esp+0x4],0x0',0x100ea219:'mov DWORD PTR [esp],0x3f800000',0x100ea224:'push 0x0',0x100ea226:'push DWORD PTR [eax+0x20c]',0x100ea234:'mov DWORD PTR [esi+0x5ec],0x0',0x100f4056:'push DWORD PTR [eax+0x20c]',0x100f405c:'push 0x0',0x100f405e:'push DWORD PTR ds:0x10226580',0x100f4064:'push 0x1',0x100f406c:'push DWORD PTR [ebp+0x8]',0x100f4075:'push 0x0',0x100f4087:'ret 0x4'
}.items():at(a,t)
for a,d in [(0x100f20b1,0x1013f5f0),(0x100f2074,0x100f4050),(0x100f2084,0x100deff0),(0x100f24fb,0x100f4050),(0x100f250b,0x100deff0),(0x100f28d7,0x100f4050),(0x100f28e7,0x100deff0),(0x100f2a41,0x10119810),(0x100f843d,0x100f1f30),(0x100ea22c,0x100fc9f0)]:rel(a,d)
# All 68 unlock calls, not just a sample: arguments, ordering, AL checks and gated mask ORs.
calls=[(i,a)for i,(a,t)in enumerate(body)if t=='call 0x100dd000'];assert len(calls)==68
expected=[('mask',i)for i in range(32)]+[('flag47',0),('flag48',0)]+[('mask',i)for i in range(5)]+[('flag47',1),('flag48',1)]+[('mask',i)for i in range(5,32)]
for ordinal,((ix,a),(kind,k))in enumerate(zip(calls,expected)):
 rel(a,0x100dd000)
 recent=[t[5:]for _,t in body[max(0,ix-14):ix]if t.startswith('push ')][-3:]
 if kind=='mask':
  mask=1<<k;want=['esi','esi','0x1']if k==0 else ['0x0','0x0',hex(mask)]
  assert recent==want,(ordinal,hex(a),recent,want)
  after=body[ix+1:ix+9];assert any(t=='test al,al'for _,t in after)
  if k:
   target=next(addr for addr,t in after if t==f'or esi,{hex(mask)}')
   jmp=next(int(t[3:],16)for addr,t in after if t.startswith('je '));assert jmp>target
  else:assert any(t=='cmovne esi,eax'for _,t in after)
 else:
  wants={('flag47',0):['edi','0x1','edi'],('flag48',0):['eax','edi','edi'],('flag47',1):['0x0','0x1','0x0'],('flag48',1):['ecx','0x0','0x0']}
  assert recent==wants[(kind,k)],(hex(a),recent)
# Native API order for each packet's payload.
for lo,hi,apis in [(0x100f24b6,0x100f24dc,[0x10223000,0x10223014,0x10223008,0x10223008,0x10223004]),(0x100f28a9,0x100f28d3,[0x10223000,0x10223014,0x10223008,0x10223008,0x10223004]),(0x100f2933,0x100f2952,[0x10223000,0x10223008,0x10223020,0x10223004]),(0x100f2993,0x100f299f,[0x10223000,0x10223004]),(0x100f4066,0x100f4086,[0x10223000,0x10223008,0x10223008,0x10223004])]:
 actual=[int(m[1],16)for a,t in ins.items()if lo<=a<hi and(m:=re.fullmatch(r'call DWORD PTR ds:(0x[0-9a-f]+)',t))];assert actual==apis,(hex(lo),actual)
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert string(0x101b5fb0)==' ' and raw(0x101ddb00,16)==b'\x01'*16
assert struct.unpack('<f',bytes.fromhex('00802644'))[0]==666.0
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f
assert fields[('PLAYER',0x3f4)]['name']=='m_bFirstDeploy' and fields[('PLAYER',0x3f4)]['count']==33
assert fields[('PLAYER',0x5ec)]['name']=='g_iDoorSound' and fields[('PLAYER',0x5ec)]['type_id']==1
assert fields[('PLAYER',0x2500)]['name']=='m_iHideHUD'
assert fields[('ENTVARS',0x248)]['name']=='iuser1' and fields[('ENTVARS',0x24c)]['name']=='iuser2'
stores=[t for _,t in body if re.match(r'(?:movups|mov|or) (?:XMMWORD|DWORD) PTR \[ebx\+',t)]
assert stores==['movups XMMWORD PTR [ebx+0x3f4],xmm0','movups XMMWORD PTR [ebx+0x404],xmm0','or DWORD PTR [ebx+0x2500],0x8','or DWORD PTR [ebx+0x2500],0x8','or DWORD PTR [ebx+0x2500],0x8','mov DWORD PTR [ebx+0x78],0x100ea1f0','mov DWORD PTR [ebx+0x78],0x0']
assert not any(re.match(r'mov (?:DWORD PTR )?ds:',t)for _,t in body)
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();bodyh=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in bodyh.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert [names[(a-0x10222f48)//4]for a in [0x10223068,0x10223000,0x10223004,0x10223008,0x10223014,0x10223020,0x10223034]]==['pfnPEntityOfEntIndex','pfnMessageBegin','pfnMessageEnd','pfnWriteByte','pfnWriteLong','pfnWriteString','pfnCVarSetFloat']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x100f1f30'
assert all((R/p).is_file()for p in notes[0]['evidence_paths'])
print(f'PASS map-bootstrap: 1 expanded full body (904 instructions), 3 C + prior duplicate C / 4 ASM / {rows} byte rows; 68 unlock queries, menus, Use/player118 dispatch, 32-of-33 fill and door tail verified. Static only.')

