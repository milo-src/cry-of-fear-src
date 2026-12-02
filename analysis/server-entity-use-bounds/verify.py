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

assert len(e['source_c'])==len(e['ranges'])==17
assert e['primary']=='10017720 10017730 10017aa0 10017ab0 10017ac0 10017d80 10017e10 10018070 100180e0'.split()
ranges={int(q['entry'],16):q for q in e['ranges']}
def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def whole(a,h):
 at(a,h);assert int(ranges[a]['start'],16)==a and int(ranges[a]['end_exclusive'],16)==a+len(bytes.fromhex(h))
for a,d in [(0x10017720,0x10116080),(0x10017730,0x10116080),(0x10017aa0,0x101028e0)]:
 whole(a,(b'\xe9'+struct.pack('<i',d-a-5)).hex())
whole(0x10116080,'c20000')
for a,d in [(0x10017ab0,0x1011c5e0),(0x10017ac0,0x1011c7d0)]:
 whole(a,'558becff7508e8'+struct.pack('<i',d-(a+11)).hex()+'5dc21000')
whole(0x10017e10,'8b41048b80a80100002500000080c3')
whole(0x10018070,'558bec8b4508890185c074068b50048951045dc20400')
# Six ordered-greater rejection edges. NaN/unordered does not satisfy JA.
expected=bytes.fromhex('558bec8b45088b49048b4004')
for i in range(6):
 src=0x80 if i<3 else 0x81;dst=0x81 if i<3 else 0x80;j=i%3
 expected+=bytes.fromhex('f30f10')+bytes([src])+struct.pack('<I',0xc4+4*j)
 expected+=bytes.fromhex('0f2f')+bytes([dst])+struct.pack('<I',0xd0+4*j)
 branch=0x10017d80+len(expected);expected+=bytes([0x77,0x10017dfb-(branch+2)])
expected+=bytes.fromhex('b8010000005dc2040033c05dc20400')
whole(0x10017d80,expected.hex());assert len(expected)==129
whole(0x100180e0,'56578bf98b4704ffb00c020000ff15703022108bf083c40485f67513685c611a106a01ff153c30221083c4085f5ec38b57048d466c698a2c010000b0000000038ea800000003c1508d466003c15052e8fc1e100083c40c5f5ec3')
at(0x1011a030,'558becff75108b4508ff750cffb00c020000ff155c2f221083c40c5dc3')
at(0x101028e3,'e8680300008b46040f57c0f30f1088640100000f2fc8761d')
at(0x10102918,'ffb00c020000ff15a02f221083c4045ec3')
at(0x1010ba4f,'578bcee829c3f0ff85c0751b')
at(0x1010a0a9,'8b4104837804007415e859ddf0ff8b8de0efffff85c0750681ce00000010')
at(0x10061327,'8bcfc7800c01000002000000e8a86dfbff')
# Ammo adapter does not bypass the target's button/iuser4 gate.
at(0x1011c611,'8b4e0483b95402000001741d8b4a048b81840100000b82b42200000b82b0220000a8200f84810100008b068bce57ff901c010000')
fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert {(f['name'],f['offset'],f['type_id'],f['flags'])for f in fields}=={('absmin','0xc4',8,0),('absmax','0xd0',8,0),('mins','0xdc',7,1),('maxs','0xe8',7,1),('sequence','0x12c',10,0),('flags','0x1a8',0,0)}
assert len(fields)==6
assert e['literals']==[dict(address='0x101a615c',text='Unable to fetch model pointer!\n')]
literal=b'Unable to fetch model pointer!\n\0';assert raw(0x101a615c,len(literal))==literal
# Derive the relevant model layout from the pinned SDK declarations; no host pointer sizes.
header=(R/'external/hlsdk-portable/engine/studio.h').read_text(encoding='utf8')
header=re.sub(r'/\*.*?\*/|//[^\n]*','',header,flags=re.S)
def layout(name):
 body=re.search(r'typedef\s+struct\s*\{([^{}]*)\}\s*'+name+r'\s*;',header,re.S)[1]
 offset=0;found={}
 for decl in body.split(';'):
  decl=decl.strip()
  if not decl:continue
  m=re.fullmatch(r'(int|float|char|vec3_t)\s+(\w+)(?:\[(\d+)\])?',decl);assert m,decl
  ty,n,count=m.groups();align=1 if ty=='char' else 4;offset=(offset+align-1)//align*align
  found[n]=offset;offset+=dict(int=4,float=4,char=1,vec3_t=12)[ty]*int(count or 1)
 return (offset+3)//4*4,found
_,hdr=layout('studiohdr_t');size,seq=layout('mstudioseqdesc_t')
assert hdr['seqindex']==0xa8 and size==0xb0 and seq['bbmin']==0x60 and seq['bbmax']==0x6c
const=(R/'external/hlsdk-portable/common/const.h').read_text(encoding='utf8')
assert re.search(r'#define\s+FL_DORMANT\s+\(1<<31\)',const) and re.search(r'#define\s+FL_KILLME\s+\(1<<30\)',const)
mapping={'?DeadRemoveThink@CBaseEntity@@QAEXXZ':(68,0x10017aa0),'?DefaultUse@CBasePlayerAmmo@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(72,0x10017ab0),'?DefaultUse@CBasePlayerItem@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(73,0x10017ac0)}
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
assert {q['name']for q in e['exports']}==set(mapping)
for q in e['exports']:
 expected=mapping[q['name']];i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']==expected[0]
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==expected[1]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnSetSize','pfnAlertMessage','pfnGetModelPtr']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==9 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 17 C / 17 ASM / {rows} byte rows / 6 save fields / 3 PE exports / 9 cards; static only')

