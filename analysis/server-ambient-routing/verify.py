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

assert e['target_executed'] is False
assert e['primary']==['101004a0','100fc710','100fed00','1001e990','101182b0']
assert len(e['source_c'])==len(e['ranges'])==11
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[5,92,188,44,220]
v,=e['vtables'];assert v['address']=='0x101de4fc' and v['rtti']=='.?AVCAmbientGeneric@@'
assert [q['name']for q in v['bases']]==['.?AVCAmbientGeneric@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101de4fc+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in {4:0x10017110,8:0x1000e1f0,0x2c:0x100fe830,0x30:0x100fd680,0x34:0x100fcef0,0x38:0x100fe6b0,0x3c:0x100fddf0,0x40:0x100fd650,0xe0:0x1000e2a0,0xe8:0x1000e2e0}.items():assert struct.unpack('<I',raw(0x101de4fc+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101de4f8,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
t,=e['save_tables'];assert t['name']=='ENTVARS_SELECTED'
expected={'origin':(8,8),'spawnflags':(10,0x1a4),'message':(1,0x1d8)}
assert {f['name']for f in t['fields']}==set(expected)
for f in t['fields']:
 ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off)==expected[f['name']] and n==f['count']==1 and flags==f['flags']==0
 assert (ty,off)==(f['type_id'],int(f['offset'],16))
 assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {q['value']for q in e['literals']}=={'player/morphine_dream.wav','suitvolume'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
for a,x in [(0x101a46f0,.01),(0x101a1df0,.05),(0x101a1e18,.25)]:assert raw(a,8)==struct.pack('<d',x)
# Exact factory structure, routes, conversion precision, callbacks and sentence-failure behavior.
anchors={
 0x100fc710:'558bec568b7508',0x100fc71e:'ff159c2f2210',0x100fc724:'85c074068db080000000897508',
 0x100fc731:'8b8e0c02000085c974078b417c85c07527',0x100fc742:'685401000051ff1544302210',
 0x100fc754:'85c0740cc700fce41d108970045e5dc333c08970045e5dc3',
 0x100fed0c:'8bbad8010000',0x100fed18:'f682a4010000407434',0x100fed21:'6a01ff1568302210',
 0x100fed30:'50ff155c302210',0x100fed3e:'8b407c8b400457ffb00c020000',
 0x100fed55:'ffb61c010000',0x100fed63:'6800010000',0x100fed71:'660f6e862c010000f30fe6c0',
 0x100fed7d:'f20f5905f0461a10660f5ac0',0x100fed8e:'57ffb650010000ffb64c010000',
 0x100feda8:'c7467870d80f10c70424cdcccc3dff5008',
 0x1001e993:'6a646a2083ec08c744240400000000c7042400000000',0x1001e9a9:'ff7510ff750cff7508',
 0x101182cc:'f30f1007f30f1145d0',0x101182d5:'f30f104704f30f1145d4',0x101182df:'f30f104708f30f1145d8',
 0x101182e9:'85f67461803e21755c',0x101182f2:'8d45dc5056',0x101182ff:'85c07830',
 0x10118324:'508d45d05053ff15c02f2210',0x10118333:'5756',0x1011836f:'565053ff15c02f2210',
 0x100fca11:'81fe8c8e1a107416',0x100fca95:'8d87880000005056',
 0x100fcb31:'660f2f05f01d1a107623',0x100fcb51:'6a06ff7508',0x1000e1fa:'6a0051f30f110424ff5004'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100fed4b:0x100fcaf0,0x100fed9b:0x100fc9f0,0x1001e9b2:0x100fc9f0,
 0x101182f7:0x100fe300,0x10118335:0x1011a220,0x100fca9d:0x1011a220,0x100fcb56:0x100fc9f0}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
assert raw(0x101004a0,1)==b'\xe9' and 0x101004a5+struct.unpack('<i',raw(0x101004a1,4))[0]==0x100fc710
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
expected_ex={'ambient_generic':(378,0x101004a0),'?StartPlayFrom@CAmbientGeneric@@QAEXXZ':(293,0x100fed00)}
assert {q['name']for q in e['exports']}==set(expected_ex)
for q in e['exports']:
 i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']==expected_ex[q['name']][0]
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==expected_ex[q['name']][1]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==5 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 11 C / 11 ASM / {rows} byte rows / 3 ENTVARS fields / 2 PE exports / 5 cards; static only')

