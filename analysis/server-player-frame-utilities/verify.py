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
assert e['primary']=='100e2a30 100e3010 100e4bf0 100e4e50 100e4ef0 100e5000 100e52a0 100d9f60 100f4a90 100fa150'.split()
assert not e['target_executed'] and len(e['source_c'])==len(e['ranges'])==16
assert sum(q.get('scope','').startswith('bounded caller')for q in e['ranges'])==4
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
for a,d in [(0x100dc091,0x100e4e50),(0x100dc0a1,0x100e4e50),(0x100dc0b0,0x100af7e0),(0x100e4f1a,0x101186b0),(0x100e4f52,0x101186b0),(0x100e52de,0x1016b55e),(0x100e52fc,0x100bf970),(0x100f4a98,0x10116990),(0x100f4b01,0x1000e9b0),(0x1001b7e3,0x1000aba0),(0x1001b7f8,0x1016b55e),(0x1001b802,0x100125e0),(0x1001b80c,0x100e3010),(0x100df4ca,0x10118460),(0x100df4de,0x100e4ef0),(0x100f0215,0x100e5000),(0x100e08d5,0x100e4bf0),(0x100e08e1,0x100e4bf0)]:rel(a,d)
rel(0x100fa150,0x100d9f60,0xe9)
expected={
0x100e2a36:'push DWORD PTR [eax+0x20c]',0x100e2a3c:'call DWORD PTR ds:0x10222f84',0x100e2a42:'add eax,DWORD PTR [esi+0x229c]',0x100e2a4b:'mov ecx,0xff',0x100e2a50:'cmp eax,ecx',0x100e2a52:'cmovg eax,ecx',0x100e2a56:'ret',0x100e3010:'ret 0x4',
0x100e4bf3:'mov eax,DWORD PTR [ebp+0x8]',0x100e4bf6:'dec eax',0x100e4bf7:'cmp eax,0xc',0x100e4bfa:'ja 0x100e4c10',0x100e4bfc:'movzx eax,BYTE PTR [eax+0x100e4c20]',0x100e4c03:'jmp DWORD PTR [eax*4+0x100e4c18]',0x100e4c0a:'mov al,0x1',0x100e4c0d:'ret 0x4',0x100e4c10:'xor al,al',0x100e4c13:'ret 0x4',
0x100e4e59:'mov edi,DWORD PTR ds:0x101a11ac',0x100e4e5f:'call edi',0x100e4e63:'je 0x100e4eb4',0x100e4e65:'call edi',0x100e4e6b:'call DWORD PTR [edx+0x2c]',0x100e4e70:'jle 0x100e4eb4',0x100e4e72:'xor esi,esi',0x100e4e74:'call edi',0x100e4e7a:'call DWORD PTR [edx+0x2c]',0x100e4e7f:'jle 0x100e4eb4',0x100e4e81:'mov ebx,DWORD PTR [ebp+0x8]',0x100e4e84:'call edi',0x100e4e86:'push esi',0x100e4e87:'lea ecx,[ebp-0x8]',0x100e4e8a:'push ecx',0x100e4e8d:'mov ecx,eax',0x100e4e8f:'call DWORD PTR [edx+0x30]',0x100e4e92:'mov eax,DWORD PTR [ebp-0x4]',0x100e4e95:'and eax,0xf00000',0x100e4e9a:'cmp eax,0x700000',0x100e4e9f:'jne 0x100e4ea6',0x100e4ea1:'cmp DWORD PTR [ebp-0x8],ebx',0x100e4ea4:'je 0x100e4ebf',0x100e4ea6:'inc esi',0x100e4ea7:'call edi',0x100e4ead:'call DWORD PTR [edx+0x2c]',0x100e4eb0:'cmp esi,eax',0x100e4eb2:'jl 0x100e4e84',0x100e4eb6:'xor al,al',0x100e4ebc:'ret 0x4',0x100e4ec1:'mov al,0x1',0x100e4ec7:'ret 0x4',
0x100e4ef4:'mov ebx,DWORD PTR [ebp+0xc]',0x100e4ef7:'mov ecx,ebx',0x100e4efb:'mov edi,DWORD PTR [ebp+0x8]',0x100e4f00:'push edi',0x100e4f01:'call DWORD PTR [eax+0x58]',0x100e4f04:'cmp eax,0x2',0x100e4f07:'jne 0x100e4f6a',0x100e4f09:'mov eax,DWORD PTR [ebx+0x4]',0x100e4f0d:'add eax,0x8',0x100e4f10:'mov DWORD PTR [esp],0x43000000',0x100e4f17:'push eax',0x100e4f18:'push 0x0',0x100e4f21:'add esp,0xc',0x100e4f26:'je 0x100e4f60',0x100e4f32:'mov ecx,esi',0x100e4f34:'call DWORD PTR [edx+0xd0]',0x100e4f3c:'je 0x100e4f42',0x100e4f3e:'cmp esi,edi',0x100e4f40:'jne 0x100e4f6a',0x100e4f42:'mov eax,DWORD PTR [ebx+0x4]',0x100e4f46:'add eax,0x8',0x100e4f49:'mov DWORD PTR [esp],0x43000000',0x100e4f50:'push eax',0x100e4f51:'push esi',0x100e4f5e:'jne 0x100e4f30',0x100e4f62:'mov eax,0x1',0x100e4f69:'ret',0x100e4f6c:'xor eax,eax',0x100e4f70:'ret',
0x100e5005:'movss xmm0,DWORD PTR [ecx+0x308]',0x100e500d:'comiss xmm0,DWORD PTR [eax]',0x100e5010:'ja 0x100e5024',0x100e5012:'mov ecx,DWORD PTR [ecx+0x252c]',0x100e501a:'je 0x100e5024',0x100e501e:'jmp DWORD PTR [eax+0x154]',0x100e5024:'ret',
0x100e52a4:'mov esi,DWORD PTR [ebp+0x8]',0x100e52a7:'mov edx,0x101dbfac',0x100e52ad:'mov edi,ecx',0x100e52af:'mov eax,DWORD PTR [esi+0x4]',0x100e52b6:'jne 0x100e52d2',0x100e52ba:'je 0x100e52ce',0x100e52c2:'jne 0x100e52d2',0x100e52c4:'add eax,0x2',0x100e52c7:'add edx,0x2',0x100e52cc:'jne 0x100e52b2',0x100e52ce:'xor eax,eax',0x100e52d0:'jmp 0x100e52d7',0x100e52d2:'sbb eax,eax',0x100e52d4:'or eax,0x1',0x100e52d9:'jne 0x100e52f9',0x100e52db:'push DWORD PTR [esi+0x8]',0x100e52e6:'mov DWORD PTR [edi+0x368],eax',0x100e52ec:'mov DWORD PTR [esi+0xc],0x1',0x100e52f6:'ret 0x4',0x100e52f9:'push esi',0x100e52fa:'mov ecx,edi',0x100e5304:'ret 0x4',
0x100d9f6c:'jne 0x100d9f81',0x100d9f6e:'call DWORD PTR ds:0x10222f9c',0x100d9f76:'je 0x100d9f7e',0x100d9f78:'lea esi,[eax+0x80]',0x100d9f81:'mov ecx,DWORD PTR [esi+0x20c]',0x100d9f89:'je 0x100d9f92',0x100d9f8b:'mov eax,DWORD PTR [ecx+0x7c]',0x100d9f90:'jne 0x100d9fb9',0x100d9f92:'push 0x36c',0x100d9f98:'call DWORD PTR ds:0x10223044',0x100d9fa6:'je 0x100d9fb4',0x100d9fa8:'mov DWORD PTR [eax],0x101dbd68',0x100d9fae:'mov DWORD PTR [eax+0x4],esi',0x100d9fb4:'xor eax,eax',0x100d9fb6:'mov DWORD PTR [eax+0x4],esi',0x100d9fbb:'ret',
0x100f4a91:'push 0x101a8464',0x100f4aa0:'push 0x101a8464',0x100f4aab:'call DWORD PTR ds:0x10222f50',0x100f4ab9:'mov DWORD PTR [eax+0x118],0x0',0x100f4ac6:'mov DWORD PTR [eax+0xb0],0x41000000',0x100f4ad3:'mov DWORD PTR [eax+0x12c],0x0',0x100f4ae0:'mov DWORD PTR [eax+0x114],0x1',0x100f4aea:'mov eax,DWORD PTR [esi+0x368]',0x100f4af0:'mov DWORD PTR [esi+0x31c],0xf7',0x100f4afa:'push DWORD PTR [eax*4+0x10218cd8]',0x100f4b09:'mov DWORD PTR [ecx+0x12c],eax',0x100f4b12:'cmp DWORD PTR [eax+0x12c],0xffffffff',0x100f4b19:'jne 0x100f4b3b',0x100f4b1b:'push 0x101dbfb4',0x100f4b20:'push 0x1',0x100f4b22:'call DWORD PTR ds:0x1022303c',0x100f4b2e:'mov DWORD PTR [eax+0x12c],0x0',0x100f4b3b:'mov DWORD PTR [eax+0x164],0x41000000',0x100f4b45:'mov ecx,esi',0x100f4b49:'pop esi',0x100f4b4a:'jmp DWORD PTR [eax+0x140]',
0x101186b8:'je 0x101186c5',0x101186bd:'mov eax,DWORD PTR [eax+0x20c]',0x101186c3:'jmp 0x101186c7',0x101186c5:'xor eax,eax',0x101186c7:'movss xmm0,DWORD PTR [ebp+0x10]',0x101186ce:'movss DWORD PTR [esp],xmm0',0x101186d3:'push DWORD PTR [ebp+0xc]',0x101186d6:'push eax',0x101186d7:'call DWORD PTR ds:0x10222f88',0x101186e4:'je 0x101186fa',0x101186e7:'call DWORD PTR ds:0x10223060',0x101186f2:'je 0x101186fa',0x101186f4:'mov eax,DWORD PTR [esi+0x7c]',0x101186f9:'ret',0x101186fa:'xor eax,eax',
0x100dc083:'cmp DWORD PTR [ebp+0x8],0x1b',0x100dc08c:'push 0x46ae0a',0x100dc096:'test al,al',0x100dc09a:'push 0xbaa96',0x100dc0a6:'test al,al',0x100dc0b5:'test al,al',0x100dc0be:'mov al,0x1',
0x1001b7dd:'push 0x101a8b88',0x1001b7ef:'push 0x1',0x1001b7f1:'call DWORD PTR ds:0x10223094',0x1001b800:'push eax',0x1001b801:'push ebx',0x1001b807:'add esp,0x4',0x1001b80a:'mov ecx,eax',0x100df4c4:'push 0x101db538',0x100df4da:'push esi',0x100df4db:'push DWORD PTR [ebp+0x8]',0x100df4e3:'add esp,0x8',0x100f0213:'mov ecx,esi',0x100e08da:'test al,al',0x100e08e6:'test al,al',0x100e08f2:'push 0x101adcb8'
}
for a,t in expected.items():at(a,t)
pr=[(int(q['start'],16),int(q['end_exclusive'],16))for q in e['ranges']if q['entry'][2:]in e['primary']]
branches={a:t for a,t in ins.items()if any(lo<=a<hi for lo,hi in pr)and t.startswith('j')}
assert set(branches)<=set(expected)|{0x100fa150},set(branches)-set(expected)-{0x100fa150}
assert raw(0x100e3010,3)==b'\xc2\x04\x00'
sw=e['id_switch'];assert(sw['index_base'],sw['index_max'])==(1,13)
assert sw['selectors']==list(raw(0x100e4c20,13))==[0,0,1,1,1,1,1,1,1,0,1,1,0]
assert sw['targets']==[hex(x)for x in struct.unpack('<II',raw(0x100e4c18,8))]==['0x100e4c0a','0x100e4c10']
assert [i+1 for i,x in enumerate(sw['selectors'])if x==0]==[1,2,10,13]
assert [q['value']for q in e['pose_names']]==['deadback','deadsitting','deadstomach','deadtable']
for i,q in enumerate(e['pose_names']):assert q['index']==i and struct.unpack('<I',raw(0x10218cd8+4*i,4))[0]==int(q['address'],16) and string(int(q['address'],16))==q['value']
assert [q['value']for q in e['literals']]==['pose','inventorycheck','weapon_dualweapon','info_player_deathmatch','models/player.mdl','Dead hevsuit with bad pose\n']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
tables={}
for t in e['vtables']:
 addr=int(t['address'],16);slots={int(s['offset'],16):int(s['target'],16)for s in t['slots']};tables[addr]=slots
 for off,target in slots.items():assert struct.unpack('<I',raw(addr+off,4))[0]==target
assert tables=={0x101a4da8:{0x10c:0x100e2a30},0x101dbd68:{0x2c:0x100f4a90,0x30:0x1000df90,0x34:0x100e52a0,0x38:0x100c1ec0,0x3c:0x100c19a0,0x58:0x1000d9d0,0x5c:0x101022c0,0x140:0x100c0370}}
assert [r['name']for r in e['rtti']]==['.?AVCBasePlayer@@','.?AVCDeadHEV@@']
for r in e['rtti']:
 assert [q['name']for q in r['bases']]==[r['name'],'.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
 assert struct.unpack('<I',raw(int(r['vptr'],16)-4,4))[0]==int(r['col'],16)
 cf=struct.unpack('<IIIII',raw(int(r['col'],16),20));assert cf[3:]==(int(r['type'],16),int(r['hierarchy'],16));assert string(cf[3]+8)==r['name']
 hd=struct.unpack('<IIII',raw(cf[4],16));assert hd[2]==len(r['bases'])
 for i,q in enumerate(r['bases']):
  bd=struct.unpack('<I',raw(hd[3]+4*i,4))[0];assert bd==int(q['descriptor'],16)
  ty,n,m,p,v,flags=struct.unpack('<IIiiiI',raw(bd,24));assert string(ty+8)==q['name'];assert(m,p,v,flags)==(q['mdisp'],q['pdisp'],q['vdisp'],q['attributes'])==(0,-1,0,64)
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
assert fields=={('ENTVARS',0x8):'origin',('ENTVARS',0xb0):'yaw_speed',('ENTVARS',0x114):'body',('ENTVARS',0x118):'effects',('ENTVARS',0x12c):'sequence',('ENTVARS',0x164):'health',('MONSTER',0x308):'m_flNextAttack',('MONSTER',0x31c):'m_bloodColor',('PLAYER',0x252c):'m_pActiveItem',('PLAYER',0x229c):'m_iWeaponFlash'}
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];base=struct.unpack_from('<I',blob,nt+52)[0]
ir,isz=struct.unpack_from('<II',blob,nt+128);found=[]
for i in range(isz//20):
 desc=struct.unpack('<IIIII',raw(base+ir+20*i,20))
 if not any(desc):break
 oft,stamp,chain,nm,iat=desc;j=0
 while True:
  val=struct.unpack('<I',raw(base+(oft or iat)+4*j,4))[0]
  if val==0:break
  if base+iat+4*j==0x101a11ac:found.append(dict(iat='0x101a11ac',library=string(base+nm),name=string(base+val+2)))
  j+=1
assert e['imports']==found==[dict(iat='0x101a11ac',library='steam_api.dll',name='SteamFriends')]
erv=struct.unpack_from('<I',blob,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];fr=struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if f'{base+fr:08x}'in e['primary']:found[string(base+nr)]=(ob+oi,hex(base+fr))
assert found=={'monster_hevsuit_dead':(691,'0x100fa150')}=={q['name']:(q['ordinal'],q['entry'])for q in e['exports']}
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for addr,name in {0x10222f84:'pfnGetEntityIllum',0x10222f88:'pfnFindEntityInSphere',0x10223060:'pfnEntOffsetOfPEntity',0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x1022303c:'pfnAlertMessage',0x10223094:'pfnCmd_Argv'}.items():assert names[(addr-0x10222f48)//4]==name
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==10 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS player utilities/dead HEV: 10 primary + 2 support bodies + 4 caller windows; 16 C /16 ASM /{rows} byte rows; {len(branches)} primary branches; AL returns, dynamic Steam count, spawn-state sphere iterator, preframe gate, illumination clamp, pose table, factory/export/RTTI verified. Static only.')
