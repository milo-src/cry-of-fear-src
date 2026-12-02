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

assert len(e['source_c'])==len(e['ranges'])==11
assert e['primary']=='100b4aa0 100129d0 100132a0 10013520 100135a0 100135c0 100155b0 10015600'.split()
def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
for a,h in {
0x100b4aa0:'558bec8b450cb990000000568b750857bf482f2210f3a55fa3883122105e5dc20800',
0x100129dc:'c7442404cdcc8c3fc704240000003fff15b4302210',
0x100129fa:'d95dfcf30f108078010000f30f1145f8f30f10807c010000f30f1145f4f30f1080800100008b06518bcef30f1145f0ff90fc000000',
0x10012a2f:'f30f1045fc8bc8f30f104df88b4508f30f59c85ef30f5809f30f1108',
0x10012a4b:'f30f104df4f30f59c8f30f584904f30f114804',
0x10012a5e:'f30f104df0f30f59c8f30f584908f30f1148088be55dc20800',
0x100132a0:'8b8150030000c3',0x10013520:'33c0c3',0x100135a0:'b801000000c3',
0x100135c0:'a188312210f30f100033c00f2f81f02400000f93c0c3',
0x100155b0:'a188312210f30f1000f30f5c0590131a10f30f1181f0240000c3',
0x10015600:'a188312210f30f1000f30f5805f41e1a10f30f1181f0240000c3',
0x1000d4a3:'8b4904f30f100dd81d1a108b4508',
0x1000d4b1:'f30f1081d0000000f30f5881c4000000f30f59c1f30f1100',
0x1000d4c9:'f30f1081d4000000f30f5881c8000000f30f59c1f30f114004',
0x1000d4e2:'f30f1081d8000000f30f5881cc000000f30f59c1f30f1140085dc20400',
0x10119825:'ff90d400000085c07464',0x10089df5:'ff90140200008bd885db745e',
}.items():at(a,h)
ranges={q['entry']:q for q in e['ranges']}
assert int(ranges['0x100b4aa0']['end_exclusive'],16)-0x100b4aa0==34
fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==5 and {(f['name'],f['offset'],f['type_id'])for f in fields}=={('m_iClass','0x350',10),('m_tSneaking','0x24f0',15),('view_ofs','0x178',7),('absmin','0xc4',8),('absmax','0xd0',8)}
assert {int(q['address'],16):q['value']for q in e['constants']}=={0x101a1dd8:0.5,0x101a1390:1.0,0x101a1ef4:30.0}
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert len(e['vtables'])==3;vts={}
for v in e['vtables']:
 assert all(q['mdisp']==0 for q in v['bases'])
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
 vts[v['rtti']]={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
for off,dst in {0xac:0x100155b0,0xb0:0x10015600,0xb8:0x100135c0,0xd4:0x100135a0,0xfc:0x1000d4a0,0x108:0x100129d0,0x214:0x10013520}.items():assert vts['.?AVCBasePlayer@@'][off]==dst
assert vts['.?AVCSquadMonster@@'][0x50]==0x100132a0 and vts['.?AVCSquadMonster@@'][0x214]==0x10013520
assert vts['.?AVCGenericMonster@@'][0x214]==0x100b0690
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
assert len(e['exports'])==1;q=e['exports'][0];assert q['name']=='GiveFnptrsToDll'
i=q['name_index'];assert 0<=i<nn
oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index']==0 and oi+ob==q['ordinal']==1
assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==0x100b4aa0
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert e['engine_api_prefix']==[dict(index=i,address=hex(0x10222f48+4*i),name=n)for i,n in enumerate(names[:144])]
assert e['engine_api_prefix'][-1]==dict(index=143,address='0x10223184',name='pfnGetPlayerAuthId')
assert e['api_slots']==[dict(address='0x102230b4',slot=(0x102230b4-0x10222f48)//4,name='pfnRandomFloat')]
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 11 C / 11 ASM / {rows} byte rows / 5 save fields / 3 RTTI owners / 1 PE export / 8 cards; static only')

