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
for r in e['rtti']:
 assert struct.unpack('<I',raw(int(r['vptr'],16)-4,4))[0]==int(r['col'],16)
 cf=struct.unpack('<IIIII',raw(int(r['col'],16),20));assert cf[3:]==(int(r['type'],16),int(r['hierarchy'],16));assert string(cf[3]+8)==r['name']
 hd=struct.unpack('<IIII',raw(cf[4],16));assert hd[2]==len(r['bases'])
 for i,q in enumerate(r['bases']):
  bd=struct.unpack('<I',raw(hd[3]+4*i,4))[0];assert bd==int(q['descriptor'],16)
  ty,n,m,p,v,flags=struct.unpack('<IIiiiI',raw(bd,24));assert string(ty+8)==q['name'];assert(m,p,v,flags)==(q['mdisp'],q['pdisp'],q['vdisp'],q['attributes'])==(0,-1,0,64)
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
assert e['primary']=='100f1940 100f0520 100dd970 100f6950 100db090 100db0a0 100f6510 100df690 100f5eb0'.split()
assert not e['target_executed'] and len(e['ranges'])==len(e['source_c'])==12
expected={
0x100f1944:'push DWORD PTR [ebp+0x8]',0x100f1950:'jne 0x100f1957',0x100f1954:'ret 0x4',0x100f1957:'mov ecx,DWORD PTR [ebp+0x8]',0x100f195a:'push 0xcf',0x100f195f:'push 0x10217fe8',0x100f1964:'push esi',0x100f1965:'push 0x101db5e4',0x100f196a:'push 0x101db5ec',0x100f1974:'mov DWORD PTR [esi+0x4c8],0x0',0x100f1980:'ret 0x4',
0x100f0520:'cmp DWORD PTR ds:0x102238b0,0x0',0x100f052a:'je 0x100f055a',0x100f052c:'cmp DWORD PTR ds:0x102238b4,0x0',0x100f0533:'jne 0x100f055a',0x100f0535:'mov ecx,0x102238b0',0x100f0541:'jne 0x100f054a',0x100f0543:'push 0x101db5ac',0x100f0548:'jmp 0x100f054f',0x100f054a:'push 0x101db5cc',0x100f054f:'push 0x1',0x100f0551:'call DWORD PTR ds:0x1022303c',0x100f055a:'mov eax,DWORD PTR [esi+0x4]',0x100f05cb:'movss xmm0,DWORD PTR ds:0x102268b0',0x100f05d3:'movss DWORD PTR [eax+0x214],xmm0',0x100f05fb:'cmp DWORD PTR ds:0x10217fe4,0x0',0x100f0602:'je 0x100f060e',0x100f060f:'ret',
0x100f6955:'cmp BYTE PTR [edx+0x1ea4],0x0',0x100f695c:'jne 0x100f6a09',0x100f6965:'movss xmm0,DWORD PTR [eax+0x170]',0x100f696d:'ucomiss xmm0,DWORD PTR ds:0x101a1370',0x100f6974:'lahf',0x100f6975:'test ah,0x44',0x100f6978:'jnp 0x100f6a09',0x100f697e:'mov ecx,DWORD PTR [ebp+0x1c]',0x100f6981:'mov eax,DWORD PTR [ecx+0x34]',0x100f6984:'mov DWORD PTR [edx+0x21c],eax',0x100f698a:'mov eax,DWORD PTR [ecx+0x34]',0x100f698d:'dec eax',0x100f698e:'cmp eax,0x8',0x100f6991:'ja 0x100f69ef',0x100f6993:'jmp DWORD PTR [eax*4+0x100f6a10]',0x100f69ef:'movss xmm0,DWORD PTR [ebp+0xc]',0x100f69f4:'push DWORD PTR [ebp+0x20]',0x100f69f8:'movss DWORD PTR [esp],xmm0',0x100f69fd:'push edx',0x100f69fe:'push DWORD PTR [ebp+0x8]',0x100f6a06:'add esp,0x10',0x100f6a0a:'ret 0x1c',
0x100db0ae:'push DWORD PTR [eax+0x20c]',0x100db0b4:'call DWORD PTR ds:0x10223064',0x100db0c0:'mov esi,0x1',0x100db0ca:'cmp DWORD PTR [edx+0x90],esi',0x100db0d0:'jl 0x100db120',0x100db0e0:'je 0x100db111',0x100db0e2:'cmp esi,ebx',0x100db0e4:'je 0x100db111',0x100db0e6:'mov ecx,DWORD PTR ds:0x10222ee4',0x100db0ee:'je 0x100db111',0x100db0f2:'push edi',0x100db0f3:'push DWORD PTR [ebp-0x4]',0x100db0f6:'call DWORD PTR [eax+0xd0]',0x100db0fc:'cmp eax,0x1',0x100db0ff:'jne 0x100db111',0x100db101:'push DWORD PTR [ebp+0xc]',0x100db106:'mov ecx,edi',0x100db108:'push DWORD PTR [ebp+0x8]',0x100db10b:'call DWORD PTR [eax+0x84]',0x100db117:'cmp esi,DWORD PTR [eax+0x90]',0x100db11d:'jle 0x100db0d3',0x100db125:'ret 0x8',
0x100db090:'ret 0x8',0x100dd970:'mov eax,0x2',0x100dd975:'ret',0x100f6510:'cmp DWORD PTR [ecx+0x4],0x0',0x100f6514:'mov eax,0x101a2496',0x100f6519:'je 0x100f6521',0x100f651b:'lea eax,[ecx+0x2668]',0x100f6521:'ret',0x100df690:'or DWORD PTR [ecx+0x22e4],0x4',0x100df697:'mov eax,0x1',0x100df69c:'ret',
0x100db136:'cmp eax,0xffffffff',0x100db13b:'or eax,eax',0x100db141:'mov eax,DWORD PTR [ecx+eax*4+0x2540]',0x100dfe6c:'mov esi,0x1',0x100dfe71:'mov eax,DWORD PTR [esi*8+0x10231e08]',0x100dfe8b:'cmp esi,0x20',0x100dfe8e:'jl 0x100dfe71',0x100dfe91:'or eax,0xffffffff',0x1011b64e:'or DWORD PTR ds:0x10231f3c,eax',0x1011b654:'cmp esi,DWORD PTR ds:0x10231f34',0x1011b65f:'push eax',0x1011b660:'push eax',0x1011b669:'mov DWORD PTR ds:0x10231f34,esi',0x1011b66f:'addss xmm0,DWORD PTR [ebp+0x10]',0x1011b68a:'addss xmm0,DWORD PTR [ebp+0x10]'
}
for a,off,bits in [(0x100f055d,0x24a0,0x447a0000),(0x100f0567,0x24a8,1000),(0x100f0571,0x30c,0),(0x100f057b,0x24c8,0xffffffff),(0x100f0585,0x1f18,0xffffffff),(0x100f058f,0x24fc,0xffffffff),(0x100f0599,0x24d4,0xc0),(0x100f05a3,0x2318,0x40a00000),(0x100f05ad,0x2320,0x40a00000),(0x100f05b7,0x2330,2),(0x100f05c1,0x2810,0),(0x100f05e2,0x24f4,5),(0x100f05f1,0x280c,1),(0x100f0604,0x24cc,1)]:expected[a]=f'mov DWORD PTR [esi+{off:#x}],{bits:#x}'
for a,g in [(0x100f699a,0x10226898),(0x100f69a9,0x1022689c),(0x100f69b8,0x102268a0),(0x100f69c7,0x102268a8),(0x100f69d6,0x102268a4)]:
 expected[a]=f'movss xmm0,DWORD PTR ds:{g:#x}';expected[a+8]='mulss xmm0,DWORD PTR [ebp+0xc]';expected[a+13]='jmp 0x100f69f4'
expected[0x100f69e5]='movss xmm0,DWORD PTR ds:0x10226898';expected[0x100f69ed]='jmp 0x100f69f4'
for a,t in expected.items():at(a,t)
calls={0x100f1949:0x100c1ec0,0x100f196f:0x1011adc0,0x100f053a:0x100ccde0,0x100f05db:0x100e5fc0,0x100f05ec:0x100f5eb0,0x100f6a01:0x1011b640,0x100db0d4:0x10119680,0x100dfe7e:0x1017bcbb,0x1011b661:0x1011b8f0}
for a,d in calls.items():rel(a,d)
lookups=[0x100f5eb8,0x100f5ed3,0x100f5eee,0x100f5f09,0x100f5f24,0x100f5f3f,0x100f5f5a,0x100f5f75,0x100f5f90,0x100f5fab,0x100f5fc6,0x100f5fe1,0x100f5ffc,0x100f6017]
pushes=[0x100f5eb1,0x100f5ec8,0x100f5ee3,0x100f5efe,0x100f5f19,0x100f5f34,0x100f5f4f,0x100f5f6a,0x100f5f85,0x100f5fa0,0x100f5fbb,0x100f5fd6,0x100f5ff1,0x100f600c]
stores=[0x100f5ecd,0x100f5ee8,0x100f5f03,0x100f5f1e,0x100f5f39,0x100f5f54,0x100f5f6f,0x100f5f8a,0x100f5fa5,0x100f5fc0,0x100f5fdb,0x100f5ff6,0x100f6011,0x100f6027]
assert [(q['name'],int(q['player_offset'],16))for q in e['ammo_cache']]==list(zip(['9mm','357','ARgrenades','bolts','дробовика','rockets','uranium','Hornets','aps','barret','ak','asval','rpk','groza'],[0x8c,0x90,0xa8,0x94,0x98,0x9c,0xa0,0xa4,0xac,0xb0,0xb4,0xb8,0xbc,0xc0]))
for q,a,push,st in zip(e['ammo_cache'],lookups,pushes,stores):
 ptr=int(q['address'],16);assert string(ptr)==q['name'];at(push,f'push {ptr:#x}');rel(a,0x100dfe60);at(a+8,'mov ecx,esi');at(a+10,'push eax');rel(a+11,0x100db130);at(st,f"mov DWORD PTR [esi+{q['player_offset']}],eax")
pr=[(int(q['start'],16),int(q['end_exclusive'],16))for q in e['ranges']if q['entry'][2:]in e['primary']]
branches={a:t for a,t in ins.items()if any(lo<=a<hi for lo,hi in pr)and t.startswith('j')}
assert set(branches)<=set(expected),set(branches)-set(expected)
assert e['hitgroup_switch']==[hex(x)for x in struct.unpack('<9I',raw(0x100f6a10,36))]==['0x100f699a','0x100f69a9','0x100f69b8','0x100f69c7','0x100f69c7','0x100f69d6','0x100f69d6','0x100f69e5','0x100f69e5']
assert raw(0x101a1370,4)==b'\0'*4
assert {k:((f&0x44).bit_count()%2==1)for k,f in [('zero',0x40),('less',1),('greater',0),('NaN',0x45)]}=={'zero':True,'less':False,'greater':False,'NaN':False}
assert [q['value']for q in e['literals']]==['**Graph pointers were not set!\n','**Graph Pointers Set!\n','PLAYER','cPLAYER','']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
t=e['vtables'][0];assert t['address']=='0x101a4da8'
slots={int(s['offset'],16):int(s['target'],16)for s in t['slots']};assert slots=={0x30:0x100f0520,0x38:0x100f1940,0x50:0x100dd970,0x60:0x100f6950,0x84:0x100db090,0x88:0x100db0a0,0xd8:0x100f6510,0xf8:0x100df690}
for o,a in slots.items():assert struct.unpack('<I',raw(0x101a4da8+o,4))[0]==a
assert [r['name']for r in e['rtti']]==['.?AVCBasePlayer@@']
assert [x['name']for x in e['rtti'][0]['bases']]==['.?AVCBasePlayer@@','.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
assert fields=={('ENTVARS',0x170):'takedamage',('MONSTER',0x21c):'m_LastHitGroup',('MONSTER',0x30c):'m_bitsDamageType',**{('PLAYER',k):v for k,v in {0x22e4:'m_afPhysicsFlags',0x2540:'m_rgAmmo',0x24d4:'m_iTrain',0x24c8:'m_bitsHUDDamage',0x24cc:'m_fInitHUD',0x2318:'m_fMp3FadeTime',0x2320:'m_fMp3FadeInTime',0x1ea4:'b_GoingThroughADoor',0x4c8:'m_iPlayerSaveLock'}.items()}}
assert all(struct.unpack('<IIIhH',raw(0x10217fe8+16*i,16))[2]!=0x2314 for i in range(207))
# EAX survives the post-writer store and epilogue, unlike the void pseudocode.
assert raw(0x100f1974,15)==bytes.fromhex('c786c8040000000000005e5dc20400')
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for addr,name in {0x10223064:'pfnIndexOfEdict',0x1022303c:'pfnAlertMessage'}.items():assert names[(addr-0x10222f48)//4]==name
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==9 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS player state hooks: 9 primary + 3 support bodies; 12 C /12 ASM /{rows} byte rows; all {len(branches)} primary branches; Save EAX/clear ordering, Precache stores, 14 ammo mirrors, 9-way hitgroup formulas, team forwarding and tiny virtual hooks verified. Static only.')
