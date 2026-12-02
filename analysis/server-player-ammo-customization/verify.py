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
assert e['primary']=='100f1df0 100f1ec0 100f2d00 100f2df0 100dff60 1001d830 1001e6e0'.split()
assert len(e['ranges'])==len(e['source_c'])==16
assert sum(q['primary']for q in e['source_c'])==7
# Native ammo cache ordering, sign gate, current-value reread, exact engine writer widths.
expect(0x100f1ec5,'33ff 8db340250000')
expect(0x100f1ed0,'8b06 3b8680000000 7441 898680000000 85c0 7906 c70600000000')
expect(0x100f1eea,'8b4304 ffb00c020000 6a00 ff35e8642210 6a01 ff1500302210')
expect(0x100f1f03,'57 ff1508302210 ff36 ff1510302210 83c418 ff1504302210')
expect(0x100f1f1b,'47 83c604 83ff20 7cac 5f5e5b c3')
expect(0x100e6280,'6a03 6854ac1d10 a320672210 ff1574302210 6aff a3e8642210')
expect(0x100f8552,'8bcb');rel(0x100f8554,'e8',0x100f1ec0)
expect(0x100f8571,'ff90e8000000 8db314250000 bf06000000')
# Six lists, exact case-sensitive exclusion, 1..count RNG arguments, raw scaled index.
expect(0x100f1df7,'8bc1 b906000000')
expect(0x100f1e05,'0514250000');expect(0x100f1e16,'a188312210 8b9898000000')
expect(0x100f1e21,'8b4604 b9e49a1a10 8b00 03c3')
expect(0x100f1e30,'8a10 3a11 751a 84d2 7412 8a5001 3a5101 750e 83c002 83c102 84d2 75e4')
expect(0x100f1e55,'8bb664010000 8d4701 85c9 0f44c7 8bf8 85f6 75b8')
expect(0x100f1e6f,'83c004 83e901 8945fc 894df8 7593 85ff 742e 57 6a01 ff15b0302210')
expect(0x100f1e8a,'8b75f4 83c408 8bb48614250000 85f6 7414 8b06 8bce ff9044010000 8b06 8bce ff9050010000')
expect(0x100f1eaf,'5f5e5b 8be5 5d c3')
for at in [0x10032f87,0x1003629e,0x1003f20d]:expect(at,'8b8e60010000');rel(at+6,'e8',0x100f1df0)
for at in [0x10036295,0x1003f204]:rel(at,'e8',0x100e2530);expect(at+5,'85c0 740b')
# Both exact host_framerate branches, no floating comparison of member.
expect(0x100f2d00,'83b91828000000 51 7516 c7042400000000 6848811c10 ff1534302210 83c408 c3')
expect(0x100f2d20,'c704240ad7a33b 6848811c10 ff1534302210 83c408 c3')
expect(0x100f4686,'8bcf');rel(0x100f4688,'e8',0x100f2d00)
assert abs(struct.unpack('<f',bytes.fromhex('0ad7a33b'))[0]-.005)<1e-9
# Setter unsigned range test and raw getter, including callee stack cleanup.
expect(0x100f2df0,'55 8bec 8b5508 56 83ceff 8d42ff 83f806 0f47d6 899160260000 5e5d c20400')
expect(0x100dff60,'8b8160260000 c3')
expect(0x100f66ce,'8bb89c010000 85ff 7410 8b4f7c 85c9 7409');rel(0x100f66df,'e8',0x100dff60)
expect(0x100f6765,'83fbff 7516');expect(0x100f679b,'8d43ff 660f6ec8')
expect(0x100f67b0,'0f2fd1');expect(0x100f67be,'f30f118134010000 7209')
# Engine callbacks: actual DLL table bindings and native Spawn dispatch.
assert [(q['slot'],q['name'],q['target'])for q in e['dll_callbacks']]==[(18,'pfnClientPutInServer','0x1001d830'),(29,'pfnPlayerCustomization','0x1001e6e0')]
for q in e['dll_callbacks']:assert struct.unpack('<I',raw(int(q['address'],16),4))[0]==int(q['target'],16)
expect(0x100183db,'817d0c8c000000');expect(0x100183e5,'b932000000 bef8192110 f3a5')
expect(0x1001d833,'8b4508 83e880 56 50');rel(0x1001d83b,'e8',0x100125e0)
expect(0x1001d840,'83c404 8bf0 8bce 6aff');rel(0x1001d849,'e8',0x100f2df0)
expect(0x1001d84e,'8b16 8bce ff522c 8b4604 5e 83881801000020 5d c3')
assert struct.unpack('<I',raw(0x101a4da8+0x2c,4))[0]==0x100f4090
assert struct.unpack('<I',raw(0x101a4da8+0x258,4))[0]==0x100f6ca0
expect(0x10012612,'681c280000 51 ff1544302210');expect(0x10012628,'c700a84d1a10 897004');expect(0x10012634,'33c0 897004')
expect(0x1001e6e3,'8b4508 85c0 7456 8b487c 85c9 744f 8b450c 85c0 7515')
expect(0x1001e70d,'8b5044 85d2 7817 83fa02 7e10 83fa03 750d ffb094000000');rel(0x1001e724,'e8',0x100f2df0)
expect(0x1001e729,'5dc3')
for at,literal in [(0x1001e6f8,0x101a9644),(0x1001e72b,0x101a9670),(0x1001e740,0x101a9618)]:
 assert raw(at,7)==b'\xc7\x45\x0c'+struct.pack('<I',literal)
 expect(at+7,'c7450801000000 5d ff253c302210')
assert {q['address']:q['name']for q in e['api_slots']}['0x102230b0']=='pfnRandomLong'
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
player_offsets=[struct.unpack('<IIIhH',raw(0x10217fe8+16*i,16))[2]for i in range(207)]
assert 0x2660 not in player_offsets and 0x25c0 not in player_offsets
for lit in e['literals']:assert raw(int(lit['address'],16),len(lit['text'])+1)==lit['text'].encode()+b'\0'
# Separate 32-bit SDK layout calculation; this is an ABI match, not recovered debug types.
import ctypes as c
class Resource(c.Structure):
 _fields_=[('filename',c.c_char*64),('type',c.c_int32),('index',c.c_int32),('size',c.c_int32),('flags',c.c_uint8),('md5',c.c_uint8*16),('playernum',c.c_uint8),('reserved',c.c_uint8*32),('next',c.c_uint32),('prev',c.c_uint32)]
class Custom(c.Structure):
 _fields_=[('inuse',c.c_int32),('resource',Resource),('translated',c.c_int32),('userdata1',c.c_int32),('userdata2',c.c_int32),('info',c.c_uint32),('buffer',c.c_uint32),('next',c.c_uint32)]
assert c.sizeof(Resource)==0x88 and Custom.resource.offset+Resource.type.offset==0x44 and Custom.userdata2.offset==0x94
# Symbolic examples are branch-model checks only; no target or emulation is run.
def one_ammo(current,cache):
 if current==cache:return current,cache,None
 before=current
 current=0 if current<0 else current
 return current,before,current
assert one_ammo(-2,5)==(0,-2,0)
assert one_ammo(0,-2)==(0,0,0) and one_ammo(0,0)==(0,0,None)
assert one_ammo(-2,-2)==(-2,-2,None) and one_ammo(70000,0)==(70000,70000,70000)
def frames(n):return n if ((n-1)&0xffffffff)<=6 else -1
assert [frames(x)for x in [-2147483648,-1,0,1,7,8,2147483647]]==[-1,-1,-1,1,7,-1,-1]
assert 0x2514+4*6==0x252c and 0x2514+4*8==0x2534
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {n['address'][2:]for n in notes}==set(e['primary']) and len(notes)==7
assert fields==11
print(f'PASS 16 C / 16 ASM / {rows} byte rows / {fields} fields / 2 DLL callbacks / 7 cards; static only')
