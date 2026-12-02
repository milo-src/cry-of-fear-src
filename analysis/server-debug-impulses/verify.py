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
assert e['primary']=='100dfb80 100dc0d0 100df6e0 100d9f00 100f4a00 100f4cc0 10116860'.split()
assert len(e['ranges'])==len(e['source_c'])==18
assert sum(q['primary']for q in e['source_c'])==7
# Fullupdate: exact native stores, not an inferred whole-player reset.
expect(0x100dfb80,'a188312210 ba48b91d10 2b9098000000 8189d4240000c0000000 8b01 899128060000')
reset=[(0x24f8,-1),(0x428,-1),(0x24fc,-1),(0x5e4,-2),(0x5e8,-2),(0x24d8,0),(0x22dc,0),(0x24cc,1),(0x1f18,-1),(0x5d4,-1)]
for i,(off,value)in enumerate(reset):assert raw(0x100dfba2+i*10,10)==b'\xc7\x81'+struct.pack('<Ii',off,value)
expect(0x100dfc06,'ffa058020000')
expect(0x100193d6,'687c861a10 57');rel(0x100193dc,'e8',0x1000aba0)
expect(0x100193e4,'85c0 7421 53');rel(0x100193e9,'e8',0x100125e0)
expect(0x100193f1,'8bc8');rel(0x100193f3,'e8',0x100dfb80)
expect(0x100e2ea4,'8bcf');rel(0x100e2ea6,'e8',0x100dfb80)
# Guards and actual 127-entry byte switch table; only 14 nondefault cases.
for at in [0x100dc11b,0x100dc14f,0x100dc187,0x100dc1b9]:rel(at,'0f84',0x100dc74f)
expect(0x100dc1bf,'83bfa01e000000');rel(0x100dc1c6,'0f85',0x100dc74f)
expect(0x100dc1cc,'8b4508 83c0b4 83f87e');rel(0x100dc1d5,'0f87',0x100dc74f)
expect(0x100dc1db,'0fb68094c70d10 56 ff248558c70d10')
cases={76:0x100dc1ea,90:0x100dc2a3,91:0x100dc2d7,92:0x100dc30b,103:0x100dc33f,104:0x100dc372,105:0x100dc385,106:0x100dc3d3,107:0x100dc4b9,195:0x100dc594,196:0x100dc5b7,197:0x100dc5da,199:0x100dc5fd,202:0x100dc648}
assert len(e['impulse_cases'])==127
for q in e['impulse_cases']:
 n=raw(0x100dc794+q['impulse']-76,1)[0];assert n==q['selector']
 target=struct.unpack('<I',raw(0x100dc758+n*4,4))[0];assert target==int(q['target'],16)==cases.get(q['impulse'],0x100dc74e)
expect(0x100dc1ea,'833d9864221000 7523');expect(0x100dc1fa,'c7059864221001000000 ff153c302210')
expect(0x100dc219,'f30f104878');rel(0x100dc235,'e8',0x10119320)
expect(0x100dc24a,'6a00');expect(0x100dc25b,'8d4150');rel(0x100dc292,'e8',0x10017950)
# Missing arguments in C recovered from three distinct native FireTargets calls.
for branch_start,mode,call in [(0x100dc2a3,3,0x100dc2c6),(0x100dc2d7,1,0x100dc2fa),(0x100dc30b,0,0x100dc32e)]:
 expect(branch_start,'68d4b61c10 ff1530302210 83c404 85c0')
 assert raw(call-5,5)==bytes([0x6a,mode,0x57,0x57,0x50])
 expect(call-13,'51 c7042400000000');rel(call,'e8',0x10101ff0)
expect(0x100dc33f,'57');rel(0x100dc340,'e8',0x100df6e0)
expect(0x100dc350,'8b10 8bc8 ff5278 85c0');expect(0x100dc35f,'8b10 8bc8 ff92b4010000')
expect(0x100dc372,'b978222310');rel(0x100dc377,'e8',0x10120620)
expect(0x100dc385,'83bfe824000000 7421');expect(0x100dc39e,'33c0 8987e8240000')
expect(0x100dc3bf,'b801000000 8987e8240000')
expect(0x100dc3d3,'57');rel(0x100dc3d4,'e8',0x100df6e0)
expect(0x100dc3ec,'8b5604 8b8998000000 030a');expect(0x100dc40b,'8b88d0010000 85c9 7420')
expect(0x100dc448,'8b88b8000000');expect(0x100dc46d,'8b4804 85c9 741e')
expect(0x100dc492,'8b06 8bce ff505c 50');rel(0x100dc49a,'e8',0x10116860)
expect(0x100dc4b9,'6a00 ff1568302210');rel(0x100dc553,'e8',0x1011a800)
expect(0x100dc558,'8b45e0 85c0 0f45f0 8d45e8 50 8d45f4 50 56 ff15d82f2210')
# Check no hidden MakeVectors call in the texture branch's full byte interval.
texture=raw(0x100dc4b9,0x100dc594-0x100dc4b9)
for i in range(len(texture)-4):
 if texture[i]==0xe8:assert 0x100dc4b9+i+5+struct.unpack_from('<i',texture,i+1)[0]!=0x10119320
for at in [0x100dc5a6,0x100dc5c9,0x100dc5ec]:rel(at,'e8',0x10017950)
expect(0x100dc600,'b9b0382210 6a07 83c008 50');rel(0x100dc60b,'e8',0x100ccea0)
expect(0x100dc627,'b9b0382210 6a07 50');rel(0x100dc62f,'e8',0x100ccea0)
expect(0x100dc634,'50 b9b0382210');rel(0x100dc63a,'e8',0x100cf190)
rel(0x100dc64f,'e8',0x10119320);rel(0x100dc720,'e8',0x1011a800)
expect(0x100dc72d,'0f2e0590131a10 9f f6c444 7b14 6a00');rel(0x100dc73c,'e8',0x100d9f00)
expect(0x100dc741,'83c404 8bc8 ff7704');rel(0x100dc749,'e8',0x100f4a00)
expect(0x100dc74e,'5e5f5b 8be5 5d c20400')
# Cdecl trace helper: distinct engine entity OFFSET API, secondary reload/fallback.
expect(0x100df6e7,'8b7508 8b4604 83c074 50');rel(0x100df6f1,'e8',0x10119320)
expect(0x100df6fe,'f30f1015b8541d10');assert struct.unpack('<f',raw(0x101d54b8,4))[0]==8192
expect(0x100df76c,'6a00');rel(0x100df7c0,'e8',0x1011a800)
expect(0x100df7cd,'0f2e0590131a10 5e 9f f6c444 7b31 8b45e0 85c0 742a 50 ff1560302210')
expect(0x100df7ec,'85c0 741c 8b45e0 85c0 750e 50 ff155c302210 83c404 85c0 7407 8b407c 8be5 5d c3 33c0 8be5 5d c3')
# Blood factory, callback-based Think vs CSprayCan's virtual override.
expect(0x100d9f0e,'ff159c2f2210');expect(0x100d9f32,'68dc000000 51 ff1544302210')
expect(0x100d9f48,'c70034b71d10 897004 5e5d c3 33c0 897004 5e5d c3')
for v in e['vtables']:
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
blood,player=e['vtables'];assert blood['rtti']=='.?AVCBloodSplat@@' and player['rtti']=='.?AVCBasePlayer@@'
assert [q['name']for q in blood['bases']]==['.?AVCBloodSplat@@','.?AVCBaseEntity@@']
assert struct.unpack('<I',raw(0x101db734+0xe0,4))[0]==0x1000e2a0
assert struct.unpack('<I',raw(0x101a4da8+0x258,4))[0]==0x100f6ca0
expect(0x1000e2a0,'8b4178 85c0 7402 ffe0 c3')
expect(0x100f4a19,'f30f58d0');expect(0x100f4a20,'f30f58c8');expect(0x100f4a29,'f30f580528971a10')
expect(0x100f4a47,'f30f7e4274 660fd64150 8b427c 894158')
expect(0x100f4a5a,'8b820c020000 51 c70424cdcccc3d 89819c010000')
expect(0x100f4a72,'c74678c04c0f10 ff5008 5e 8be5 5d c20400')
expect(0x100f4cc6,'833dec2e221001 56 8bf1 747e')
rel(0x100f4cd9,'e8',0x10119320);expect(0x100f4d30,'ffb19c010000 6a01 50 52');rel(0x100f4d3a,'e8',0x1011a800)
expect(0x100f4d42,'68f7000000 50');rel(0x100f4d48,'e8',0x10117700)
expect(0x100f4d50,'8b06 51 8bce c74678e0281010 c70424cdcccc3d ff5008 5e 8be5 5d c3')
expect(0x10102918,'ffb00c020000 ff15a02f2210')
# Static state labels; jump destinations differ from physical string order.
expect(0x10116863,'8b4508 83f804 772a ff24859c681110')
assert [q['label']for q in e['state_cases']]==['OFF','TURN ON','ON','TURN OFF','IN USE']
for q in e['state_cases']:
 t=int(q['target'],16);assert struct.unpack('<I',raw(0x1011689c+q['state']*4,4))[0]==t
 assert raw(t,1)==b'\xb8' and raw(t+5,2)==b'\x5d\xc3'
 ptr=struct.unpack('<I',raw(t+1,4))[0];assert raw(ptr,len(q['label'])+1)==q['label'].encode()+b'\0'
expect(0x10116895,'b8c8581e10 5d c3')
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert [(f['offset'],f['name'])for f in e['save_tables'][0]['fields']]==[('0x24d4','m_iTrain'),('0x24cc','m_fInitHUD')]
all_offsets=[struct.unpack('<IIIhH',raw(0x10217fe8+16*i,16))[2]for i in range(207)]
assert all(off not in all_offsets for off in [0x628,0x24f8,0x428,0x24fc,0x5e4,0x5e8,0x24d8,0x22dc,0x1f18,0x5d4,0x24e8,0x1ea0])
for q in e['float_literals']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
for lit in e['literals']:assert raw(int(lit['address'],16),len(lit['text'])+1)==lit['text'].encode()+b'\0'
assert next(q['name']for q in e['api_slots']if q['address']=='0x10223060')=='pfnEntOffsetOfPEntity'
# Symbolic control cases only; no target execution claimed.
for n in [-2147483648,-1,0,75,76,90,202,203,2147483647]:
 inside=((n-76)&0xffffffff)<=126;assert inside==(76<=n<=202)
for relation,zf,pf in [('less',0,0),('equal',1,0),('greater',0,0),('unordered',1,1)]:
 assert ((((zf<<6)|(pf<<2)).bit_count()%2)==1)==(relation=='equal')
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {n['address'][2:]for n in notes}==set(e['primary']) and len(notes)==7
assert fields==12
print(f'PASS 18 C / 18 ASM / {rows} byte rows / {fields} fields / 127 impulse entries / 7 cards; static only')
