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
assert e['primary']=='1008fc20 1009ce00 100a3d10 100aa2c0'.split()
assert len(e['source_c'])==len(e['ranges'])==6 and e['target_executed'] is False
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];a=0x10000000+nr;name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name==b'cof_entityrestore':
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+fr),ordinal=ob+oi))
assert found==e['exports']==[dict(name='cof_entityrestore',entry='0x100aa2c0',ordinal=440)]
assert struct.unpack('<I',raw(0x101c7f08,4))[0]==0x101fe440
assert struct.unpack('<5I',raw(0x101fe440,20))[:4]==(0,0,0,0x1021e7f4)
label=b'.?AVCCoFEntityRestore@@\0';assert raw(0x1021e7fc,len(label))==label
for off,d in {0x2c:0x1009ce00,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0xe8:0x100a3d10}.items():assert struct.unpack('<I',raw(0x101c7f0c+off,4))[0]==d
assert len(e['field_descriptors'])==7
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {(f['name'],f['offset'])for f in e['field_descriptors']}=={('v_angle','0x74'),('impulse','0x188'),('owner','0x19c'),('armorvalue','0x1c0'),('message','0x1d8'),('m_iId','0x168'),('m_iClip','0x1e4')}
rel(0x100aa2c0,0x1008fc20,0xe9)
anchors={
0x1008fc2e:'call DWORD PTR ds:0x10222f9c',0x1008fc38:'lea esi,[eax+0x80]',0x1008fc41:'mov ecx,DWORD PTR [esi+0x20c]',0x1008fc4b:'mov eax,DWORD PTR [ecx+0x7c]',0x1008fc50:'jne 0x1008fc79',0x1008fc52:'push 0xdc',0x1008fc58:'call DWORD PTR ds:0x10223044',0x1008fc68:'mov DWORD PTR [eax],0x101c7f0c',0x1008fc6e:'mov DWORD PTR [eax+0x4],esi',0x1008fc74:'xor eax,eax',0x1008fc76:'mov DWORD PTR [eax+0x4],esi',
0x1009ce06:'add eax,0x8',0x1009ce09:'push eax',0x1009ce0a:'push esi',0x1009ce16:'mov DWORD PTR [eax+0x10c],0x0',0x1009ce23:'mov DWORD PTR [eax+0x118],0x80',0x1009ce30:'movq xmm0,QWORD PTR ds:0x10222f34',0x1009ce39:'movq QWORD PTR [ecx+0x74],xmm0',0x1009ce43:'mov DWORD PTR [ecx+0x7c],eax',
0x100a3d21:'je 0x100a4006',0x100a3d27:'push DWORD PTR [eax+0x4]',0x100a3d37:'je 0x100a4006',0x100a3d3f:'lea esi,[eax+0x1cdc]',0x100a3d45:'lea ebx,[eax+0x1a80]',0x100a3d4e:'cmp DWORD PTR [eax+0x188],0x0',0x100a3d55:'je 0x100a3e88',0x100a3d5b:'mov DWORD PTR [ebp-0x4],0x32',0x100a3d62:'cmp DWORD PTR [esi-0x330],0x0',0x100a3d69:'je 0x100a3e41',0x100a3d75:'mov ecx,0x101ae8cc',0x100a3d84:'cmp dl,BYTE PTR [ecx]',0x100a3d8f:'cmp dl,BYTE PTR [ecx+0x1]',0x100a3da9:'jne 0x100a3dd7',0x100a3dab:'push eax',0x100a3db2:'push DWORD PTR [eax+0x20c]',0x100a3db8:'push 0x10222f34',0x100a3dbd:'push ebx',0x100a3dbe:'push DWORD PTR [esi-0x330]',0x100a3dc4:'push 0x101ae8cc',0x100a3dd4:'add esp,0x18',0x100a3de1:'push 0x101a8790',0x100a3df1:'je 0x100a3e41',0x100a3df9:'push DWORD PTR [eax+0x20c]',0x100a3e04:'push 0x10222f34',0x100a3e09:'push ebx',0x100a3e10:'add eax,DWORD PTR [esi]',0x100a3e18:'add esp,0x10',0x100a3e1d:'je 0x100a3e41',0x100a3e22:'mov ecx,DWORD PTR [esi-0x330]',0x100a3e28:'mov DWORD PTR [edx+0x1d8],ecx',0x100a3e2e:'mov ecx,DWORD PTR [esi+0xcc]',0x100a3e34:'mov edx,DWORD PTR [eax]',0x100a3e36:'mov DWORD PTR [eax+0x1e4],ecx',0x100a3e3c:'mov ecx,eax',0x100a3e3e:'call DWORD PTR [edx+0x2c]',
0x100a3e41:'mov DWORD PTR [esi-0x330],0x0',0x100a3e4b:'movq xmm0,QWORD PTR ds:0x10222f34',0x100a3e53:'movq QWORD PTR [ebx],xmm0',0x100a3e5c:'mov DWORD PTR [ebx+0x8],eax',0x100a3e5f:'add ebx,0xc',0x100a3e62:'mov DWORD PTR [esi],0x0',0x100a3e68:'mov DWORD PTR [esi+0xcc],0x0',0x100a3e72:'add esi,0x4',0x100a3e75:'sub DWORD PTR [ebp-0x4],0x1',0x100a3e79:'jne 0x100a3d62',0x100a3e85:'ret 0x10',
0x100a3e8c:'mov edi,0x32',0x100a3e91:'mov DWORD PTR [ecx-0x330],0x0',0x100a3e9b:'lea ecx,[ecx+0x4]',0x100a3e9e:'movq xmm0,QWORD PTR ds:0x10222f34',0x100a3ea6:'lea edx,[edx+0xc]',0x100a3ea9:'movq QWORD PTR [edx-0xc],xmm0',0x100a3eb3:'mov DWORD PTR [edx-0x4],eax',0x100a3eb6:'mov DWORD PTR [ecx-0x4],0x0',0x100a3ebd:'mov DWORD PTR [ecx+0xc8],0x0',0x100a3eca:'jne 0x100a3e91',0x100a3ecc:'push 0x1',0x100a3ece:'call DWORD PTR ds:0x10223068',0x100a3ed6:'mov ecx,0x1',0x100a3eeb:'cmp DWORD PTR [eax+0x94],ecx',0x100a3ef1:'jle 0x100a4004',0x100a3f02:'je 0x100a3fee',0x100a3f08:'cmp DWORD PTR [edi],0x0',0x100a3f0b:'jne 0x100a3fee',0x100a3f17:'cmp edi,DWORD PTR [eax+0x20c]',0x100a3f1d:'je 0x100a3fe9',0x100a3f23:'movss xmm0,DWORD PTR [edi+0x240]',0x100a3f2b:'ucomiss xmm0,xmm1',0x100a3f2e:'lahf',0x100a3f2f:'test ah,0x44',0x100a3f32:'jp 0x100a3fe9',0x100a3f38:'cmp ecx,0x32',0x100a3f3b:'jg 0x100a3fe9',0x100a3f41:'mov ecx,DWORD PTR [edi+0x7c]',0x100a3f49:'je 0x100a3fe6',
0x100a3f57:'mov eax,DWORD PTR [eax+0x1d8]',0x100a3f5d:'mov DWORD PTR [esi-0x330],eax',0x100a3f66:'movq xmm0,QWORD PTR [eax+0x8]',0x100a3f6b:'movq QWORD PTR [ebx],xmm0',0x100a3f72:'mov DWORD PTR [ebx+0x8],eax',0x100a3f78:'mov eax,DWORD PTR [eax]',0x100a3f7a:'mov DWORD PTR [esi],eax',0x100a3f97:'je 0x100a3fc2',0x100a3f9c:'mov ecx,DWORD PTR [eax+0x1e4]',0x100a3fa4:'jne 0x100a3fba',0x100a3fa6:'imul eax,DWORD PTR [eax+0x168],0x2c',0x100a3fad:'cmp DWORD PTR [eax+0x102318a4],ecx',0x100a3fb3:'je 0x100a3fba',0x100a3fb5:'mov ecx,0xfffffd66',0x100a3fba:'mov DWORD PTR [esi+0xcc],ecx',0x100a3fc2:'mov DWORD PTR [esi+0xcc],0x0',0x100a3fcc:'mov ecx,DWORD PTR [ebp+0x8]',0x100a3fcf:'add esi,0x4',0x100a3fda:'inc ecx',0x100a3fde:'add ebx,0xc',0x100a3fe6:'mov ecx,DWORD PTR [ebp+0x8]',0x100a3fe9:'mov eax,ds:0x10223188',0x100a3fee:'inc edx',0x100a3fef:'add edi,0x32c',0x100a3ff8:'cmp edx,DWORD PTR [eax+0x94]',0x100a3ffe:'jl 0x100a3f00',0x100a400a:'ret 0x10',
0x10017963:'call DWORD PTR ds:0x10222fa4',0x10017973:'call DWORD PTR ds:0x10223060',0x10017980:'mov esi,DWORD PTR [esi+0x7c]',0x10017989:'mov DWORD PTR [ecx+0x19c],eax',0x100179ca:'mov eax,esi',0x100179df:'xor eax,eax',0x10017a03:'call DWORD PTR ds:0x10222fa4',0x10017a13:'call DWORD PTR ds:0x10223060',0x10017a20:'mov esi,DWORD PTR [esi+0x7c]',0x10017a29:'mov DWORD PTR [ecx+0x19c],eax',0x10017a35:'mov DWORD PTR [ecx+0x1d8],eax',0x10017a40:'je 0x10017a4b',0x10017a45:'mov DWORD PTR [eax+0xb8],ecx',0x10017a86:'mov eax,esi',0x10017a9b:'xor eax,eax'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1009ce0b,0x10119fe0),(0x100a3d2a,0x100125e0),(0x100a3dc9,0x100179f0),(0x100a3de7,0x1013f5f0),(0x100a3e13,0x10017950),(0x100a3f8d,0x1013f5f0),(0x100179c2,0x100167d0),(0x10017a7e,0x100167d0)]:rel(a,d)
assert struct.unpack('<f',raw(0x101a9734,4))[0]==666.0
assert raw(0x101ae8cc,9)==b'item_key\0' and raw(0x101a8790,8)==b'weapon_\0'
assert 0x1cdc-0x330==0x19ac and 0x1cdc+0xcc==0x1da8 and struct.unpack('<i',struct.pack('<I',0xfffffd66))[0]==-666
# LAHF/TEST44/JP: only ordered equality survives, including masked NaN rejection.
for label,ah,accepted in [('less',1,False),('equal',0x40,True),('greater',0,False),('unordered',0x45,False)]:
 jump=((ah&0x44).bit_count()%2==0);assert (not jump)==accepted,label
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==4 and {q['address'][2:]for q in cards}==set(e['primary']) and all(q['subsystem']=='saving'for q in cards)
print(f'PASS EntityRestore: 4 primary / 6 C / 6 ASM / {rows} byte rows; RTTI/EAT/factory, 7 descriptors, 50-slot cache/edict scan, ordered marker666, clip sentinel, destructive restore and extra Spawn; source/map/save/runtime boundaries remain')
