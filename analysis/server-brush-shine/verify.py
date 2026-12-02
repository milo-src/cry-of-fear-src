from pathlib import Path
import json,re,struct,hashlib
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert hashlib.sha256(b).hexdigest()==e['sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
ss=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in ss:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for q in e['source_c']+e['support_documents']:assert sha(R/q['path'])==q['sha256']
rows=0
for q in e['ranges']:
 p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
 assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
 for line in p.read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bs))==bs;pos+=len(bs);rows+=1
 assert pos==hi
for q in e['raw']:
 bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs

assert len(e['source_c'])==len(e['ranges'])==19
assert e['primary']=='10012540 1000fce0 1000fec0 10010150 100116d0 10011f70 10010930 10010940 10010950 10010970 10010240 100102d0'.split()
def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def branch(a,target,opcode):
 assert raw(a,1)==bytes([opcode]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
for a,h in {
0x1000fcee:'ff159c2f2210',0x1000fd01:'8b8e0c02000085c974078b417c85c07527',
0x1000fd12:'68dc00000051ff1544302210',0x1000fd28:'c7006c3c1a108970045e5dc333c08970045e5dc3',
0x1000fec0:'568bf1',0x1000fec8:'56',0x1000fece:'83c4045ec3',
0x10010150:'8b490483b9d8010000007435',0x1001015c:'f30f1081500100000f2e0570131a109ff6c4447b20',
0x10010176:'f30f10000f5ac0f20f5805881e1a10660f5ac0f30f118104010000c3',
0x100116d7:'c7800c01000000000000',0x100116fc:'ff15502f2210',
0x10011705:'81881801000080000000',0x10011717:'8b80980000000381d801000050',
0x10011f70:'566a006a00ff35c06422108bf16a00ff1500302210',
0x10011f85:'8b4604f30f2c804801000050ff1508302210',
0x10011f97:'8b4604f30f2c805001000050ff1508302210',
0x10011faf:'f30f1080c4000000f30f580580131a10',
0x10011fcd:'f30f1080d0000000f30f5c0580131a10',
0x10011feb:'f30f1080c8000000f30f580580131a10',
0x10012009:'f30f1080d4000000f30f5c0580131a10',
0x10012027:'f30f1080cc000000f30f580580131a10',
0x10012042:'a1883122108b4e048b80980000000381d801000050ff152030221083c4085eff2504302210',
0x100e6124:'6aff687cab1d10a3bc642210ff15743022106aff6888ab1d10a3c0642210',
0x10010240:'8b4104ba02000000f30f1080340100000f2e0570131a109f33c9f6c4440f4aca8bc1c3',
0x100102d0:'c20400',
0x100c47f6:'81486000080000',0x100c48b6:'81486080000000833d8c312210007409',
0x100c3e62:'257fffffff894660a900080000741125fff7ffff8bce8946608b06ff10',
}.items():at(a,h)
for a in [0x10010930,0x10010940,0x10010950,0x10010970]:at(a,'8b491485c974058b01ff504033c0c3')
for a in [0x10011fc4,0x10011fe2,0x10012000,0x1001201e,0x1001203c]:at(a,'ff151c302210')
for a,d,o in [(0x10012540,0x1000fce0,0xe9),(0x1000fec3,0x10017250,0xe8),(0x1000fec9,0x100c47f0,0xe8),(0x10011724,0x10116990,0xe8),(0x100c4801,0x100c48b0,0xe9),(0x100c48ca,0x100c3e50,0xe9),(0x100c48d3,0x100c44e0,0xe9)]:branch(a,d,o)
expected={0x101a1370:('float',0.0),0x101a1380:('float',2.0),0x101a1e88:('double',1.5)}
assert {int(q['address'],16):(q['kind'],q['value'])for q in e['constants']}==expected
for a,(kind,value)in expected.items():assert struct.unpack('<f'if kind=='float'else'<d',raw(a,4 if kind=='float'else 8))[0]==value
assert e['literals']==[dict(address='0x101dab7c',value='AddShine')]
assert raw(0x101dab7c,9)==b'AddShine\0'
fields=e['save_tables'][0]['fields'];assert len(fields)==10
for f in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {(f['name'],f['offset'],f['type_id'])for f in fields}>={('message','0x1d8',1),('scale','0x148',0),('renderamt','0x150',0),('absmin','0xc4',8),('absmax','0xd0',8),('nextthink','0x104',15)}
assert len(e['vtables'])==7
vts={}
for v in e['vtables']:
 assert all(q['mdisp']==0 for q in v['bases'])
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
 vts[v['rtti']]={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
for name,target in [('CFuncIllusionary',0x10010930),('CFuncRotating',0x10010940),('CFuncShine',0x10010950),('CFuncWall',0x10010970),('CFuncWallToggle',0x10010970),('CFuncConveyor',0x10010970),('CFuncMonsterClip',0x10010970)]:assert vts['.?AV'+name+'@@'][0x40]==target
for name in ['CFuncWall','CFuncConveyor','CFuncMonsterClip']:assert vts['.?AV'+name+'@@'][0x5c]==0x10010240
assert vts['.?AVCFuncWallToggle@@'][0x5c]==0x10010270
assert vts['.?AVCFuncIllusionary@@'][0x11c]==0x100102d0
for off,dst in {0:0x10010150,0x2c:0x100116d0,0x44:0x1000fec0,0xe0:0x10011f70}.items():assert vts['.?AVCFuncShine@@'][off]==dst
# Re-enumerate aligned pointer words; this scan does not identify all callers.
refs=[]
for s in ss:
 name=s[0].rstrip(b'\0').decode()
 if name not in ['.rdata','.data']:continue
 data=b[s[4]:s[4]+s[3]]
 refs +=[dict(address=hex(base+s[2]+i),section=name)for i in range(0,len(data)-3,4)if data[i:i+4]==struct.pack('<I',0x100102d0)]
assert refs==e['stub_references'] and any(q['address']=='0x101a3c5c'for q in refs)
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
ex={'func_shine':(593,0x10012540),'?Think@CFuncShine@@UAEXXZ':(321,0x10011f70)}
assert {q['name']for q in e['exports']}==set(ex)
for q in e['exports']:
 i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']==ex[q['name']][0]
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==ex[q['name']][1]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel','pfnMessageBegin','pfnWriteByte','pfnWriteCoord','pfnWriteString','pfnMessageEnd','pfnRegUserMsg']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==12 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 19 C / 19 ASM / {rows} byte rows / 10 save fields / 7 RTTI owners / 2 PE exports / 12 cards; static only')

