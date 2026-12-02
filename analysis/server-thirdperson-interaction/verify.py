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
assert e['primary']=='10027a20 10027ac0 10027b60 1007d860 1007db20 1007dbe0 1007dc10 1007dc50 1007dcb0 1007dd30 1007dfe0'.split()
assert len(e['source_c'])==len(e['ranges'])==19 and e['target_executed'] is False
# RTTI, concrete slots and native save descriptors; do not infer owner from sound names.
for v,col,td,name,slots in [(0x101abcbc,0x101f96d4,0x1021cc2c,'CThirdPersonInteraction',{0x2c:0x1007dd30,0x30:0x1007dbe0,0x38:0x1007dc50,0x3c:0x1007dc10,0x11c:0x1007d860}),(0x101aba74,0x101f9678,0x1021cc10,'CChainsawBoss',{0x11c:0x10027b60})]:
 assert struct.unpack('<I',raw(v-4,4))[0]==col
 assert struct.unpack('<5I',raw(col,20))[:4]==(0,0,0,td)
 label=('.?AV'+name+'@@').encode()+b'\0';assert raw(td+8,len(label))==label
 for off,d in slots.items():assert struct.unpack('<I',raw(v+off,4))[0]==d
fields=e['save_tables'][0]['fields'];assert len(e['save_tables'])==1 and e['save_tables'][0]['address']=='0x10212f90'
assert [(f['name'],f['offset'],f['type_id'])for f in fields]==[('m_pPlayer','0x36c',4),('m_pMonster','0x374',4),('m_bSpawnChainsawBlood','0x368',12)]
assert len(e['field_descriptors'])==5
for f in fields+e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']) and n==1 and flags==0
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert [(f['name'],f['offset'],f['type_id'])for f in e['field_descriptors']]==[('body','0x114',10),('message','0x1d8',1),('vuser2','0x274',7),('m_iDeathBits','0x5b4',10),('m_fSequenceLoops','0xfc',12)]
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];a=0x10000000+nr;name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name in [b'?NahThink@CThirdPersonInteraction@@QAEXXZ',b'third_person_interaction']:
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+fr),ordinal=ob+oi))
assert found==e['exports']==[dict(name='?NahThink@CThirdPersonInteraction@@QAEXXZ',entry='0x1007db20',ordinal=211),dict(name='third_person_interaction',entry='0x1007dfe0',ordinal=758)]
rel(0x1007dfe0,0x10027a20,0xe9)
for start,size,v in [(0x10027a20,0x37c,0x101abcbc),(0x100125e0,0x281c,0x101a4da8)]:
 for off,t in {0xe:'call DWORD PTR ds:0x10222f9c',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne '+hex(start+0x59),0x32:'push '+hex(size),0x38:'call DWORD PTR ds:0x10223044',0x48:'mov DWORD PTR [eax],'+hex(v),0x4e:'mov DWORD PTR [eax+0x4],esi',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(start+off,t)
expected_sounds=[['boss/sawer/sawer_attack1.wav','boss/sawer/sawer_attack2.wav'],['boss/sawer/chainsaw_attack.wav']]
for table,names in zip(e['sound_arrays'],expected_sounds):
 assert table['names']==names
 for i,(p,name)in enumerate(zip(table['pointers'],names)):
  a=int(p,16);assert struct.unpack('<I',raw(int(table['address'],16)+4*i,4))[0]==a and raw(a,len(name)+1)==name.encode()+b'\0'
for a,text in {0x101abf20:'third_person_interaction',0x101abf3c:'models/chainsawguy2.mdl',0x101abf54:'action',0x101abf74:'boss/sawer/chainsawed_player.wav',0x101bcb60:'CThirdPersonInteraction',0x101a988c:'%s has no sequence named:%f\n'}.items():assert raw(a,len(text)+1)==text.encode()+b'\0'
for a,value in {0x101a1dd8:0.5,0x101a1390:1.0,0x101a13cc:360.0,0x101a13c4:180.0}.items():assert struct.unpack('<f',raw(a,4))[0]==value
anchors={
# Sawer RNG and attack-event ABI, creation/configuration/second Spawn/removal.
0x10027ac1:'push 0x5',0x10027ac3:'push 0xfffffffb',0x10027ac7:'call DWORD PTR ds:0x102230b0',0x10027ad0:'add eax,0x64',0x10027ad9:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x10027ae1:'mov DWORD PTR [esp],0x3f800000',0x10027ae8:'push 0x1',0x10027aea:'push 0x0',0x10027aec:'call DWORD PTR ds:0x102230b0',0x10027af5:'mov eax,DWORD PTR [eax*4+0x10212010]',0x10027b00:'push 0x2',0x10027b11:'ret',
0x10027b70:'je 0x10027b8b',0x10027b75:'je 0x10027b8b',0x10027b7a:'je 0x10027b8b',0x10027b8b:'push 0x0',0x10027b8d:'push 0x0',0x10027b8f:'push 0x4',0x10027b91:'push 0x0',0x10027b96:'mov DWORD PTR [esp],0x428c0000',0x10027ba6:'je 0x10027c48',0x10027baf:'push DWORD PTR [ecx+0x20c]',0x10027bb8:'push 0x10222f34',0x10027bbe:'push 0x101abf20',0x10027bcf:'je 0x10027c95',0x10027be0:'push ebx',0x10027be1:'sub edx,DWORD PTR [ecx+0x98]',0x10027bea:'mov DWORD PTR [ecx+0xb8],edx',0x10027bfa:'sub ecx,DWORD PTR [eax+0x98]',0x10027c03:'mov DWORD PTR [eax+0x1d8],ecx',0x10027c14:'lea ecx,[eax+0x36c]',0x10027c1f:'push esi',0x10027c2b:'lea ecx,[eax+0x374]',0x10027c3a:'call DWORD PTR [eax+0x2c]',0x10027c3d:'push esi',0x10027c6d:'push 0x0',0x10027c6f:'push 0x0',0x10027c71:'call DWORD PTR ds:0x102230b0',0x10027c7a:'mov eax,DWORD PTR [eax*4+0x10212038]',0x10027c85:'push 0x1',0x10027c95:'push 0x1',0x10027c97:'push 0x0',0x10027c99:'call DWORD PTR ds:0x102230b0',0x10027ca4:'je 0x10027cad',0x10027cb1:'ret 0x4',
# Scene event dispatch and exact sound/zoom/shake/death data.
0x1007d86f:'je 0x1007d98c',0x1007d878:'je 0x1007d8a7',0x1007d87d:'je 0x1007d88d',0x1007d890:'mov BYTE PTR [edi+0x368],0x1',0x1007d899:'mov DWORD PTR [eax+0x114],0x1',0x1007d8a7:'lea ecx,[edi+0x36c]',0x1007d8b4:'je 0x1007db0c',0x1007d8bd:'push 0x64',0x1007d8bf:'push 0x0',0x1007d8c4:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1007d8cc:'mov DWORD PTR [esp],0x3f800000',0x1007d8d3:'push 0x101abf74',0x1007d8d8:'push 0x4',0x1007d8ee:'mov DWORD PTR [esp+0xc],0x41200000',0x1007d8f6:'mov DWORD PTR [esp+0x8],0x40000000',0x1007d8fe:'mov DWORD PTR [esp+0x4],0x41200000',0x1007d906:'mov DWORD PTR [esp],0x40a00000',0x1007d937:'push DWORD PTR ds:0x102265cc',0x1007d93d:'push 0x1',0x1007d948:'mov DWORD PTR [esp],0x428c0000',0x1007d955:'push 0x0',0x1007d95d:'push 0x0',0x1007d97e:'mov DWORD PTR [eax+0x274],0x42960000',0x1007d98d:'lea ebx,[edi+0x36c]',0x1007d99c:'je 0x1007db0b',0x1007d9b7:'mov BYTE PTR [eax+0x1f29],0x1',0x1007da9c:'mov DWORD PTR [eax+0x164],0x0',0x1007dabb:'push 0x1',0x1007dabd:'push DWORD PTR [edi+0x4]',0x1007dac0:'call DWORD PTR [edx+0x6c]',0x1007dac3:'cmp BYTE PTR [edi+0x368],0x0',0x1007daca:'je 0x1007db0b',0x1007dad1:'mov DWORD PTR [esp+0xc],0x41200000',0x1007dad9:'mov DWORD PTR [esp+0x8],0x3dcccccd',0x1007dae1:'mov DWORD PTR [esp+0x4],0x41200000',0x1007dae9:'mov DWORD PTR [esp],0x40a00000',0x1007db04:'mov BYTE PTR [edi+0x368],0x0',0x1007db0f:'ret 0x4',
# NahThink: base first, one latch, two attachments, 0.1 scheduler.
0x1007db2e:'cmp BYTE PTR [esi+0x368],0x0',0x1007db35:'je 0x1007dbbf',0x1007db45:'push 0x1',0x1007db5c:'push 0x50',0x1007db64:'push 0xf7',0x1007db6f:'push 0x10222f34',0x1007db87:'push 0x2',0x1007db9e:'push 0x50',0x1007dba6:'push 0xf7',0x1007dbb1:'push 0x10222f34',0x1007dbc4:'mov DWORD PTR [esp],0x3dcccccd',0x1007dbcb:'call DWORD PTR [eax+0x8]',
# Precache, inherited restore/save and owner fallback.
0x1007dbe3:'mov ecx,DWORD PTR [eax+0xb8]',0x1007dbeb:'je 0x1007dc01',0x1007dc20:'jne 0x1007dc27',0x1007dc2a:'push 0x3',0x1007dc2c:'push 0x10212f90',0x1007dc32:'push 0x101bcb60',0x1007dc3e:'ret 0x4',0x1007dc62:'jne 0x1007dc6a',0x1007dc72:'push 0x3',0x1007dc74:'push 0x10212f90',0x1007dc79:'mov edx,DWORD PTR [ecx+0x1d0]',0x1007dc86:'push 0x101bcb60',0x1007dc8d:'je 0x1007dc9f',0x1007dc9f:'add eax,DWORD PTR [ecx]',
# Sequence selection accepts index0, retains frame only for same looping sequence.
0x1007dcc1:'cmp eax,0xffffffff',0x1007dcc4:'jle 0x1007dcf6',0x1007dcc6:'cmp DWORD PTR [ecx+0x12c],eax',0x1007dccc:'jne 0x1007dcd7',0x1007dcce:'cmp DWORD PTR [esi+0xfc],0x0',0x1007dcd5:'jne 0x1007dce4',0x1007dcd7:'mov DWORD PTR [ecx+0x134],0x0',0x1007dce4:'mov DWORD PTR [ecx+0x12c],eax',0x1007dcfb:'push DWORD PTR [ebp+0x8]',0x1007dd07:'push 0x101a988c',0x1007dd0c:'push 0x2',0x1007dd1a:'mov DWORD PTR [eax+0x12c],0x0',
# Spawn hiding, midpoint inputs, one-step angle corrections, player path and scheduling order.
0x1007dd3b:'call DWORD PTR [eax+0x30]',0x1007dd49:'je 0x1007dd68',0x1007dd5f:'call DWORD PTR ds:0x10222f50',0x1007dd69:'lea ebx,[edi+0x36c]',0x1007dd85:'or DWORD PTR [eax+0x118],0x80',0x1007dd8f:'lea ecx,[edi+0x374]',0x1007ddac:'or DWORD PTR [eax+0x118],0x80',0x1007ddbf:'je 0x1007df97',0x1007ddd2:'je 0x1007df97',0x1007dde5:'mov esi,DWORD PTR [eax+0x4]',0x1007de42:'subss xmm2,DWORD PTR [ebp-0x8]',0x1007de47:'subss xmm1,DWORD PTR [ebp-0x10]',0x1007de4c:'subss xmm3,DWORD PTR [ebp-0x18]',0x1007de54:'movss xmm0,DWORD PTR ds:0x101a1dd8',0x1007de5c:'mulss xmm2,xmm0',0x1007de60:'mulss xmm1,xmm0',0x1007de64:'addss xmm2,DWORD PTR [eax+0xc]',0x1007de69:'mulss xmm3,xmm0',0x1007de6d:'addss xmm1,DWORD PTR [eax+0x10]',0x1007de72:'addss xmm3,DWORD PTR [eax+0x8]',0x1007de98:'addss xmm0,DWORD PTR ds:0x101a1390',0x1007deae:'call DWORD PTR ds:0x10222fb0',0x1007dee8:'addss xmm0,DWORD PTR ds:0x101a13c4',0x1007defd:'comiss xmm0,xmm2',0x1007df00:'jbe 0x1007df0e',0x1007df02:'subss xmm0,xmm2',0x1007df16:'comiss xmm0,xmm1',0x1007df19:'jbe 0x1007df24',0x1007df1b:'addss xmm1,xmm2',0x1007df2f:'call DWORD PTR [edx+0xd0]',0x1007df37:'je 0x1007df97',0x1007df5f:'or DWORD PTR [eax+0x1a8],0x80',0x1007df6e:'push 0x0',0x1007df75:'or DWORD PTR [eax+0x1a8],0x1000',0x1007df9c:'mov ecx,DWORD PTR [eax+0x1d8]',0x1007dfa4:'je 0x1007dfbb',0x1007dfc0:'mov DWORD PTR [esp],0x3dcccccd',0x1007dfc7:'call DWORD PTR [eax+0x8]',0x1007dfca:'mov DWORD PTR [edi+0x78],0x1007db20',
# Supporting handle, attachment and creation semantics.
0x10017ba9:'cmp edx,DWORD PTR [ecx+0x4]',0x100177a9:'mov eax,DWORD PTR [eax+0x7c]',0x10017756:'mov DWORD PTR [esi],ecx',0x1001775f:'mov DWORD PTR [esi+0x4],ecx',0x10017767:'mov DWORD PTR [esi],0x0',0x1001776d:'mov DWORD PTR [esi+0x4],0x0',0x1000e7d5:'call DWORD PTR ds:0x1022309c',0x1000e7df:'ret 0xc',0x10017989:'mov DWORD PTR [ecx+0x19c],eax',0x100179ca:'mov eax,esi',0x10119e5b:'test DWORD PTR [edi+0x1a8],0x200',0x10119ec8:'jbe 0x10119f3a'
}
for a,t in anchors.items():at(a,t)
calls=[(0x10027b08,0x100fc9f0),(0x10027b7f,0x100bf310),(0x10027b9d,0x10087950),(0x10027bc3,0x10017950),(0x10027c0c,0x10027a20),(0x10027c1a,0x10017740),(0x10027c23,0x10027a20),(0x10027c31,0x10017740),(0x10027c3e,0x10119900),(0x10027c8d,0x100fc9f0),(0x10027ca8,0x10027ac0),(0x1007d882,0x100bf310),(0x1007d8ad,0x10017780),(0x1007d8e0,0x100fc9f0),(0x1007d90d,0x100177a0),(0x1007d919,0x10119de0),(0x1007d927,0x100177a0),(0x1007d974,0x100177a0),(0x1007d995,0x10017780),(0x1007d9ad,0x100125e0),(0x1007da92,0x100177a0),(0x1007daa6,0x100177a0),(0x1007daaf,0x100125e0),(0x1007daf0,0x100177a0),(0x1007dafc,0x10119de0),(0x1007db29,0x100c0430),(0x1007db47,0x1000e7c0),(0x1007db75,0x10117770),(0x1007db89,0x1000e7c0),(0x1007dbb7,0x10117770),(0x1007dbfb,0x10116990),(0x1007dc19,0x100c19a0),(0x1007dc37,0x10117010),(0x1007dc5b,0x100c1ec0),(0x1007dc94,0x1011adc0),(0x1007dca4,0x1011adc0),(0x1007dcb9,0x1000e9b0),(0x1007dcec,0x1000e9e0),(0x1007de8b,0x10119fe0),(0x1007df4e,0x100f68a0),(0x1007df92,0x100f0ba0),(0x1007dfb6,0x1007dcb0),(0x100179c2,0x100167d0)]
for a,d in calls:rel(a,d)
# Four read/OR/write groups, each reading/writing separately resolved player instances.
for start,mask in [(0x1007d9be,1),(0x1007d9f3,2),(0x1007da28,4),(0x1007da5d,0x20)]:
 rel(start,0x100177a0);rel(start+9,0x100125e0)
 at(start+0x13,'mov esi,DWORD PTR [eax+0x5b4]');at(start+0x19,'or esi,'+hex(mask))
 rel(start+0x1c,0x100177a0);rel(start+0x25,0x100125e0)
 at(start+0x2f,'mov DWORD PTR [eax+0x5b4],esi')
# Independently reparse original model header/sequences/event records. Never execute it.
model=e['model_asset'];mb=Path(model['path']).read_bytes()
assert hashlib.sha256(mb).hexdigest()==model['sha256'] and len(mb)==model['size']==2699196
assert mb[:244]==bytes.fromhex(model['header_hex']) and mb[:8]==b'IDST\x0a\0\0\0'
assert struct.unpack_from('<i',mb,72)[0]==len(mb)
n,off=struct.unpack_from('<ii',mb,164);assert n==model['sequence_count']==2
assert struct.unpack_from('<i',mb,212)[0]==3
for i,q in enumerate(model['sequences']):
 a=off+176*i;r=mb[a:a+176];assert q['index']==i and q['offset']==a and bytes.fromhex(q['record_hex'])==r
 assert q['name']==r[:32].split(b'\0')[0].decode()==['action','action_idle'][i]
 assert struct.unpack_from('<fi',r,32)==(q['fps'],q['flags'])==(30.0,0)
 assert struct.unpack_from('<i',r,56)[0]==q['frames']==71
 ne,ei=struct.unpack_from('<ii',r,48);assert ne==len(q['events'])==[3,0][i]
 for j,ev in enumerate(q['events']):
  er=mb[ei+76*j:ei+76*(j+1)];assert bytes.fromhex(ev['record_hex'])==er and ev['index']==j and ev['offset']==ei+76*j
  assert struct.unpack_from('<iii',er)==(ev['frame'],ev['code'],ev['type'])==[(60,1,0),(8,2,0),(26,3,0)][j]
  assert er[12:].split(b'\0')[0].decode()==ev['options']=='1'
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==11 and {q['address'][2:]for q in cards}==set(e['primary']) and all(q['subsystem']=='monsters'for q in cards)
print(f'PASS ThirdPerson interaction: 11 primary / 19 C / 19 ASM / {rows} byte rows; two RTTI owners, EAT, 3 save+5 support fields, Sawer creator and double Spawn, scene events/think/save/restore, original model sequences and 3 events; runtime/cleanup/client/AI open')
