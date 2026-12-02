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
assert len(e['primary'])==8 and len(e['source_c'])==12 and len(e['ranges'])==12
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,t,op=b'\xe8'):assert raw(a,1)==op and a+5+struct.unpack('<i',raw(a+1,4))[0]==t,(hex(a),hex(t))
for v in e['vtables']:
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}
assert {k:slots[k]for k in [0x2c,0x30,0x38,0x3c,0xe8,0x13c,0x1c0]}=={0x2c:0x10070660,0x30:0x10070000,0x38:0x100702b0,0x3c:0x10070270,0xe8:0x10070f00,0x13c:0x100c0200,0x1c0:0x100705f0}
expected=[('m_flNextShootTime',0x378,15),('m_flSequenceTimeOverride',0x374,15),('m_iBulletsLoaded',0x37c,10),('m_iAimState',0x380,10),('m_iWeapon',0x384,10),('pPlayer',0x38c,3),('m_iDamageToHide',0x368,10)]
assert len(e['save_tables'])==1 and len(e['save_tables'][0]['fields'])==7
for i,(name,offset,ty)in enumerate(expected):
 t,nm,off,n,flags=struct.unpack('<IIIhH',raw(0x10212c60+16*i,16));assert(t,off,n,flags)==(ty,offset,1,0)
 assert raw(nm,len(name)+1)==name.encode()+b'\0'
 assert e['save_tables'][0]['fields'][i]==dict(type_id=ty,name=name,offset=hex(offset),count=1,flags=0)
assert e['exports']==[dict(name='monster_booksimon',entry='0x100710d0',ordinal=669)]
rel(0x100710d0,0x1006ed20,b'\xe9')
for t in e['weapon_switches']:
 assert list(struct.unpack('<4I',raw(int(t['address'],16),16)))==t['targets']==[0x10070934,0x10070978,0x10070956,0x1007099a]
assert [t['address']for t in e['weapon_switches']]==['0x10070c0c','0x10070c1c']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert struct.unpack('<f',raw(0x101a1370,4))[0]==0.
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel','pfnCVarGetFloat','pfnMessageBegin','pfnWriteByte','pfnWriteShort','pfnWriteString','pfnMessageEnd','pfnPEntityOfEntIndex','pfnGetModelPtr']
anchors={
0x1006ed2e:'call DWORD PTR ds:0x10222f9c',0x1006ed36:'je 0x1006ed3e',0x1006ed38:'lea esi,[eax+0x80]',0x1006ed41:'mov ecx,DWORD PTR [esi+0x20c]',0x1006ed4b:'mov eax,DWORD PTR [ecx+0x7c]',0x1006ed50:'jne 0x1006ed79',0x1006ed52:'push 0x390',0x1006ed58:'call DWORD PTR ds:0x10223044',0x1006ed66:'je 0x1006ed74',0x1006ed68:'mov DWORD PTR [eax],0x101b9480',0x1006ed6e:'mov DWORD PTR [eax+0x4],esi',0x1006ed74:'xor eax,eax',0x1006ed76:'mov DWORD PTR [eax+0x4],esi',
0x10070003:'mov ecx,DWORD PTR [eax+0xb8]',0x1007000b:'je 0x1007002e',0x1007002e:'mov eax,0x101aaf68',
0x10070280:'jne 0x10070287',0x10070284:'ret 0x4',0x10070287:'mov ecx,DWORD PTR [ebp+0x8]',0x1007028a:'push 0x7',0x1007028c:'push 0x10212c60',0x10070292:'push 0x101b96c4',0x1007029e:'ret 0x4',0x100702c2:'jne 0x100702ca',0x100702d9:'mov edx,DWORD PTR [ecx+0x1d0]',0x100702ed:'je 0x100702ff',0x100702ff:'add eax,DWORD PTR [ecx]',0x1007030c:'ret 0x4',
0x1007060d:'jnp 0x10070625',0x10070619:'movss DWORD PTR [edx+0xb0],xmm0',0x10070625:'push 0x101aaf1c',0x10070636:'fstp DWORD PTR [ebp-0x4]',0x10070639:'cvttss2si ecx,DWORD PTR [ebp-0x4]',0x10070643:'cvtdq2ps xmm0,xmm0',0x10070646:'movss DWORD PTR [eax+0xb0],xmm0',
0x1007066d:'call DWORD PTR [eax+0x30]',0x10070698:'call DWORD PTR ds:0x10222f50',0x100706a1:'push 0x101aaf80',0x100706ac:'fstp DWORD PTR [ebp-0x4]',0x100706af:'cvttss2si eax,DWORD PTR [ebp-0x4]',0x100706b4:'mov DWORD PTR [ebp-0x8],0x42900000',0x100706c6:'neg eax',0x100706ff:'mov DWORD PTR [eax+0x10c],0x3',0x1007070c:'mov DWORD PTR [eax+0x108],0x4',0x10070719:'mov DWORD PTR [esi+0x31c],0xf7',0x10070732:'jp 0x10070741',0x10070734:'mov DWORD PTR [ecx+0x164],0x42c80000',0x10070744:'mov DWORD PTR [ebp-0x14],0x41e00000',0x10070751:'movq QWORD PTR [ecx+0x178],xmm0',0x10070759:'mov DWORD PTR [ecx+0x180],eax',0x10070762:'mov DWORD PTR [esi+0x208],0x3f000000',0x1007076c:'mov DWORD PTR [esi+0x224],0x0',0x10070776:'mov DWORD PTR [esi+0x304],0x340',0x1007078f:'jp 0x100708a7',0x10070795:'cmp DWORD PTR ds:0x10222f14,0x0',0x1007079c:'mov BYTE PTR ds:0x10222f24,0x1',0x100707a3:'mov DWORD PTR ds:0x10222f20,0x1',0x100707ad:'je 0x100707e1',0x100707b7:'call DWORD PTR [eax+0x20]',0x100707c2:'push DWORD PTR ds:0x102266d8',0x100707c8:'push 0x2',0x100707d0:'push 0x1',
0x1007082c:'mov DWORD PTR [esp+0x4],0x0',0x10070834:'mov DWORD PTR [esp],0x40000000',0x1007084d:'push DWORD PTR ds:0x1022667c',0x1007085b:'push 0x0',0x10070863:'push 0x0',0x10070879:'mov ecx,0x101b96d0',0x10070884:'mov DWORD PTR [esp],0x3f800000',0x1007088b:'push 0x1',0x1007088e:'mov ecx,ebx',0x100708a1:'jle 0x100707f7',0x100708aa:'mov DWORD PTR [esi+0x36c],0x3c',0x100708b4:'mov eax,DWORD PTR [ecx+0x254]',0x100708ba:'mov DWORD PTR [esi+0x384],eax',0x100708d3:'jnp 0x10070909',0x100708de:'mov DWORD PTR [ecx+0x24c],0x32',0x1007090f:'mov DWORD PTR [esi+0x384],0x0',0x10070902:'jmp DWORD PTR [eax*4+0x10070c0c]',0x1007092d:'jmp DWORD PTR [eax*4+0x10070c1c]',0x100709be:'mov DWORD PTR [esi+0x388],0x0',0x100709c8:'call DWORD PTR [eax+0x13c]',0x100709e3:'jp 0x100709f6',0x100709e5:'mov DWORD PTR [esi+0x36c],0x12c',0x10070a03:'movss DWORD PTR [ecx+0x164],xmm0',0x10070a19:'movss DWORD PTR [eax+0x1b4],xmm0',0x10070a33:'jnp 0x10070a48',0x10070a35:'cmp DWORD PTR [esi+0x380],0x0',0x10070a3e:'or DWORD PTR [ecx+0x118],0x80',
0x10070a52:'je 0x10070c03',0x10070a5a:'call DWORD PTR [eax+0x20]',0x10070a63:'call DWORD PTR ds:0x10223068',0x10070a77:'mov edi,DWORD PTR [ecx+0x94]',0x10070a81:'cmp DWORD PTR [eax],0x0',0x10070a86:'mov ecx,DWORD PTR [eax+0x7c]',0x10070a8d:'cmp BYTE PTR [ecx+0xa],0x0',0x10070a94:'add eax,0x32c',0x10070a9b:'jl 0x10070a81',0x10070ab1:'call DWORD PTR [eax+0x20]',0x10070abe:'jne 0x10070c03',0x10070ac4:'mov BYTE PTR [esi+0xa],0x1',0x10070af7:'call DWORD PTR [edx+0xd0]',0x10070b1a:'mov BYTE PTR [edi+0x5f4],0x1',0x10070b51:'cvttss2si eax,DWORD PTR [eax+0x1b4]',0x10070b62:'cvttss2si eax,DWORD PTR [eax+0x164]',0x10070b73:'mov eax,DWORD PTR [eax+0x1d0]',0x10070b79:'mov DWORD PTR [edi+0x608],eax',0x10070b8a:'push DWORD PTR ds:0x10226620',0x10070bd0:'push DWORD PTR [edi+0x604]',0x10070bdc:'push DWORD PTR [edi+0x600]',0x10070bfd:'jle 0x10070ae0',
0x10070f03:'cmp DWORD PTR [ebp+0x8],0x0',0x10070f0a:'je 0x100710c9',0x10070f13:'and DWORD PTR [eax+0x118],0xffffff7f',0x10070f20:'mov DWORD PTR [esi+0x380],0x2',0x10070f3d:'jp 0x10071060',0x10070f4b:'mov BYTE PTR [esi+0xa],0x1',0x10070f65:'call DWORD PTR [edx+0xd0]',0x10070ff8:'push DWORD PTR ds:0x10226620',0x1007103e:'push DWORD PTR [edi+0x604]',0x1007104a:'push DWORD PTR [edi+0x600]',0x10071069:'je 0x10071083',0x1007106e:'je 0x1007107c',0x10071073:'jne 0x1007108f',0x10071075:'push 0x101b9764',0x1007107c:'push 0x101b9748',0x10071083:'push 0x101b9728',0x10071092:'push DWORD PTR [eax+0x12c]',0x10071098:'push DWORD PTR [eax+0x20c]',0x1007109e:'call DWORD PTR ds:0x10223070',0x100710a4:'add esp,0x4',0x100710a7:'push eax',0x100710b2:'add esp,0x8',0x100710b5:'fstp DWORD PTR [ebp+0x8]',0x100710bc:'addss xmm0,DWORD PTR [ebp+0x8]',0x100710c1:'movss DWORD PTR [esi+0x374],xmm0',0x100710cb:'ret 0x10',
0x1000f39d:'cmp eax,DWORD PTR [ecx+0xa4]',0x1000f3a3:'jge 0x1000f3d4',0x1000f3ab:'imul eax,eax,0xb0',0x1000f3b7:'cmp eax,0x1',0x1000f3ba:'jle 0x1000f3d4',0x1000f3c4:'divss xmm0,DWORD PTR [edx+ecx*1+0x20]',
}
for a,t in anchors.items():at(a,t)
for a,t in [(0x1007001b,0x10116990),(0x10070025,0x10116990),(0x10070034,0x10116990),(0x1007003e,0x10116990),(0x10070279,0x100c19a0),(0x10070297,0x10117010),(0x100702bb,0x100c1ec0),(0x100702f4,0x1011adc0),(0x10070304,0x1011adc0),(0x100706f1,0x1011a030),(0x100707f8,0x10119680),(0x1007083d,0x10119c00),(0x10070890,0x100ea5c0),(0x10070ae1,0x10119680),(0x10070b08,0x100125e0),(0x10070f4f,0x10118460),(0x10070f76,0x100125e0),(0x1007108a,0x100c20c0),(0x100710a8,0x1000f390)]:rel(a,t)
for lo,hi,bullets,groups in [(0x10070934,0x10070954,5,[1,0,0,1]),(0x10070978,0x10070998,15,[3,0,0,1]),(0x10070956,0x10070976,30,[2,0,1,1]),(0x1007099a,0x100709ba,0xffffffff,[4,0,0,1])]:
 seq=[t for a,t in sorted(ins.items())if lo<=a<hi]
 assert [t for t in seq if t.startswith('push ')]==[f'push {v:#x}'for v in groups]
 assert f'mov DWORD PTR [esi+0x37c],{bullets:#x}'in seq
 assert seq.count('call 0x1000eb40')==2
# Each BossBar sends byte/strings/current-short/max-short in that order.
for lo,hi in [(0x10070b92,0x10070bf1),(0x10071000,0x1007105f)]:
 assert [t for a,t in sorted(ins.items())if lo<=a<hi and t.startswith('call ')]==[f'call DWORD PTR ds:{v:#x}'for v in [0x10223000,0x10223008,0x10223020,0x10223020,0x10223010,0x10223010,0x10223004]]
# EAX from serializer is untouched until return; these are status-returning wrappers.
for lo,hi in [(0x1007029c,0x100702a1),(0x100702f9,0x100702ff),(0x10070309,0x1007030f)]:
 assert all(t.startswith(('pop ','ret '))for a,t in ins.items()if lo<=a<hi)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Book Simon: 12 C / 12 ASM / {rows} byte rows / 7 descriptors / 8 new cards; static only')

