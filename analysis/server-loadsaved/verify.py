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

def expect(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,op,target):
 bs=bytes.fromhex(op);assert raw(a,len(bs))==bs
 assert a+len(bs)+4+struct.unpack('<i',raw(a+len(bs),4))[0]==target
assert e['primary']=='100da140 100e5310 100e6af0 100e8ca0 100f17e0 100f1990 100f8ec0 100fa180 10119c50 1011a180 1011a1d0'.split()
assert len(e['ranges'])==len(e['source_c'])==22
expect(0x100da172,'68e4000000 51 ff1544302210')
expect(0x100da188,'c70068c11d10 897004 5e5d c3 33c0 897004')
rel(0x100fa180,'e9',0x100da140)
for a in [0x100e5351,0x100e53ad,0x100e540c,0x100e543d]:rel(a,'e8',0x1016f5ec)
rel(0x100e542e,'e8',0x1000aba0);rel(0x100e545c,'e8',0x1000dba0)
expect(0x100e5365,'f30f1180dc010000 c7460c01000000')
expect(0x100e53c1,'f30f1180e0010000 c7460c01000000')
expect(0x100e5414,'d99bdc000000 c7460c01000000')
expect(0x100e5445,'d99be0000000 c7460c01000000')
expect(0x100e6af5,'f30f104014 0f2e0570131a10 9f f6c444 7a0c 6890841a10 ff15e42f2210 59 c3')
rel(0x100e8cb8,'e8',0x1011a1d0)
expect(0x100e8cc8,'f30f5c86dc000000 0f2f0570131a10 7616')
expect(0x100e8ce3,'ff5008 c74678f06a0e10 5e c3')
rel(0x100e8cf2,'e9',0x100e6af0)
rel(0x100f17e9,'e8',0x10017f30)
expect(0x100f17ee,'85c0 7505 5e5d c20400')
expect(0x100f17fa,'6a02 68188e2110 56 6884c21d10')
rel(0x100f1807,'e8',0x10117010);expect(0x100f180c,'5e5d c20400')
rel(0x100f199b,'e8',0x10018000)
expect(0x100f19a0,'85c0 7506 5f5e5d c20400')
expect(0x100f19b9,'8b91d0010000')
expect(0x100f19cb,'85d2 7410 03c2')
expect(0x100f19df,'0301')
for a in [0x100f19d4,0x100f19e4]:rel(a,'e8',0x1011adc0)
expect(0x100f8ec3,'6a01 8b5604 f30f2c8250010000')
rel(0x100f8ef6,'e8',0x10119c50)
expect(0x100f8f0f,'ff5008 c74678a08c0e10 5e c21000')
rel(0x10119c7c,'e8',0x10119cc0)
expect(0x10119c8e,'39b090000000 7c21')
rel(0x10119c97,'e8',0x10119680);rel(0x10119ca1,'e8',0x10119d40)
expect(0x10119caf,'3bb090000000 7edf')
expect(0x1011a187,'85f6 743b 8b06 8bce ff90d4000000 85c0 742d')
expect(0x1011a1a2,'6a00 ff358c642210 6a01 ff1500302210')
expect(0x1011a1b5,'ff1520302210 83c414 5e5d ff2504302210')
rel(0x1011a1f1,'e8',0x10119680);rel(0x1011a1ff,'e8',0x1011a180)
expect(0x1011a1f9,'85c0 740a')
expect(0x1011a20d,'3bb090000000 7edb')
expect(0x100e606d,'6aff 681cab1d10 a3dc642210 ff1574302210')
expect(0x100e6086,'a38c642210')
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
  fields[(t['name'],f['name'])]=(off,ty,n,flags)
assert len(fields)==10
assert fields[('REVERT','m_messageTime')]==(0xdc,0,1,0)
assert fields[('REVERT','m_loadTime')]==(0xe0,0,1,0)
assert fields[('BASE','m_pfnThink')]==(0x78,11,1,0)
assert fields[('ENTVARS','targetname')]==(0x1d0,1,1,1)
v=e['vtables'][0];assert v['rtti']=='.?AVCRevertSaved@@'
for s in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(s['offset'],16),4))[0]==int(s['target'],16)
slots={int(s['offset'],16):int(s['target'],16)for s in v['slots']}
for k,a in {4:0x10017110,8:0x1000e1f0,0x2c:0x10102c40,0x34:0x100e5310,0x38:0x100f1990,0x3c:0x100f17e0,0xe8:0x100f8ec0}.items():assert slots[k]==a
assert [(q['name'],q['ordinal'],int(q['target'],16))for q in e['exports']]==[('?LoadThink@CRevertSaved@@QAEXXZ',169,0x100e6af0),('?MessageThink@CRevertSaved@@QAEXXZ',197,0x100e8ca0),('player_loadsaved',731,0x100fa180)]
for q in e['exports']:
 assert base+struct.unpack('<I',raw(int(q['eat_slot'],16),4))[0]==int(q['target'],16)
 assert struct.unpack('<H',raw(int(q['ordinal_slot'],16),2))[0]==q['index']
 assert base+struct.unpack('<I',raw(int(q['name_slot'],16),4))[0]==int(q['name_va'],16)
 assert raw(int(q['name_va'],16),len(q['name'])+1)==q['name'].encode()+b'\0'
assert [q['text']for q in e['literals']]==['duration','holdtime','messagetime','loadtime','CRevertSaved','reload\n','HudText']
expect(0x101a1370,'00000000')
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
table=header[header.index('typedef struct enginefuncs_s'):];table=table[:table.index('} enginefuncs_t;')]
names=re.findall(r'\(\*\s*(\w+)\s*\)',re.sub(r'/\*.*?\*/|//[^\n]*','',table,flags=re.S))
for q in e['api_slots']:assert int(q['address'],16)==0x10222f48+4*q['slot'] and names[q['slot']]==q['name']
assert re.search(r'#define\s+FFADE_OUT\s+0x0001\b',(R/'external/hlsdk-portable/engine/shake.h').read_text())
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert [q['address']for q in notes]==['0x'+a for a in e['primary']]
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS 22 C / 22 ASM / {rows} byte rows / 10 save fields / 1 RTTI owner / 3 PE exports / 11 cards; static only')

