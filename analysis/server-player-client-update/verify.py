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
for q in e['source_c']+e['support_documents']+e['prior_review_sources']:assert sha(R/q['path'])==q['sha256']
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
assert e['primary']=='100f6ca0 100e2f60 10117180'.split()
assert len(e['ranges'])==13 and len(e['source_c'])==12
assert sum(q['primary']for q in e['source_c'])==3
assert raw(0x100f7589,7)==bytes.fromhex(e['metadata_gap']['bytes_hex'])==bytes.fromhex('0f1f8000000000')
assert struct.unpack('<I',raw(0x101a5000,4))[0]==0x100f6ca0
# All native instructions are byte checked above; semantic anchors below include
# receivers, mutation order, branch targets, numeric conversion and callbacks.
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
   ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
def at(a,text):assert ins[a]==text,(hex(a),ins.get(a),text)
anchors={
0x100f6cae:'cmp DWORD PTR [ebx+0x24cc],0x0',0x100f6cb5:'je 0x100f787c',
0x100f6cc0:'mov DWORD PTR [ebx+0x24cc],0x0',0x100f6ccc:'mov DWORD PTR ds:0x10217fe4,0x0',
0x100f6cfc:'cmp DWORD PTR [ecx+0x24c],0x0',0x100f6d03:'jle 0x100f6dd9',0x100f6d09:'cmp BYTE PTR [eax+0xdd],0x1',
0x100f6d26:'movups XMMWORD PTR [ebx+0x3f4],xmm0',0x100f6d2d:'movups XMMWORD PTR [ebx+0x404],xmm0',
0x100f6e43:'mov ecx,esi',0x100f6e5d:'mov ecx,esi',0x100f6ec9:'mov ecx,esi',
0x100f6ed4:'push DWORD PTR ds:0x102266dc',0x100f6eda:'push 0x2',
0x100f6eac:'cvttss2si eax,DWORD PTR [eax+0x26c]',
0x100f6f33:'cmp edi,DWORD PTR [eax+0x90]',0x100f6f39:'jle 0x100f6e30',
0x100f70f3:'lea ecx,[ebx+0x388]',0x100f713a:'lea ecx,[ebx+0x388]',
0x100f716c:'lea ecx,[ebx+0x380]',0x100f71ab:'lea ecx,[ebx+0x380]',
0x100f71da:'lea esi,[ebx+0x7f8]',0x100f7293:'add esi,0x120',0x100f7299:'cmp edi,0x10',
0x100f72bd:'lea esi,[ebx+0x2348]',0x100f72e0:'cmp DWORD PTR [eax+0x248],0x0',
0x100f7317:'or DWORD PTR [eax+0x1a8],0x80',0x100f7324:'mov DWORD PTR [eax+0x170],0x0',
0x100f73ff:'lea ecx,[edi+0x2348]',0x100f740e:'lea ecx,[edi+0x2348]',
0x100f7423:'jne 0x100f747e',0x100f748a:'mov DWORD PTR [ebx+0x2348],eax',0x100f7495:'mov DWORD PTR [ebx+0x234c],eax',
0x100f74b7:'mov eax,DWORD PTR [edi+0x4]',0x100f74bf:'or DWORD PTR [eax+0x1a8],0x80',
0x100f74c9:'mov eax,DWORD PTR [edi+0x4]',0x100f74cc:'mov DWORD PTR [eax+0x170],0x0',
0x100f74e7:'or DWORD PTR [ebx+0x2500],0x8',0x100f7501:'mov DWORD PTR [ebx+0x1eb4],0x1',
0x100f751e:'or DWORD PTR [ebx+0x2500],0x10',0x100f744c:'cmp BYTE PTR [ebx+0x1e9c],0x0',
0x100f7474:'cmp edi,0x3',0x100f75a0:'cmp edi,0x6',0x100f75e2:'cmp esi,0x3',
0x100f76a4:'cmp DWORD PTR [ebx+0x24d0],0x0',0x100f76d8:'call DWORD PTR [eax+0x38]',0x100f76db:'mov DWORD PTR [ebx+0x24d0],0x1',
0x100f7776:'push DWORD PTR [ebx+0x604]',0x100f7782:'push DWORD PTR [ebx+0x600]',
0x100f78be:'mov DWORD PTR [ebx+0x2504],eax',0x100f794b:'mov DWORD PTR [ebx+0x1f18],eax',
0x100f7994:'mov DWORD PTR [ebx+0x628],ecx',0x100f79d8:'push 0xffffffff',0x100f79da:'call DWORD PTR ds:0x10223010',
0x100f7a48:'ucomiss xmm1,xmm0',0x100f7a4f:'jnp 0x100f7b01',0x100f7a5d:'maxss xmm1,xmm2',
0x100f7a66:'cvttss2si edi,xmm1',0x100f7af3:'cvttss2si eax,DWORD PTR [ecx+0x164]',0x100f7afb:'mov DWORD PTR [ebx+0x24f8],eax',
0x100f7b51:'mov DWORD PTR [ebx+0x5e4],eax',0x100f7b5d:'cmp eax,DWORD PTR [ebx+0x5e0]',0x100f7ba7:'mov DWORD PTR [ebx+0x5e8],eax',
0x100f7bcd:'mov DWORD PTR [ebx+0x24fc],eax',0x100f7bec:'cvttss2si eax,DWORD PTR [eax+0x1c0]',
0x100f7c1b:'jp 0x100f7c40',0x100f7c2c:'jp 0x100f7c40',0x100f7c59:'mov ecx,DWORD PTR [ecx+0x190]',
0x100f7c75:'call DWORD PTR [eax+0xfc]',0x100f7c7e:'movq xmm0,QWORD PTR [eax]',
0x100f7cbf:'and esi,0x774118',0x100f7d2e:'test BYTE PTR [ebx+0x30c],0x20',
0x100f7d6c:'mov DWORD PTR [ebx+0x24c8],eax',0x100f7d72:'and eax,0xffffc000',0x100f7d77:'mov DWORD PTR [ebx+0x30c],eax',
0x100f7d8f:'cmp DWORD PTR ds:0x10226698,0x0',0x100f7f45:'mov DWORD PTR [ebx+0x428],eax',
0x100f7f59:'jbe 0x100f80e3',0x100f7f6b:'jbe 0x100f8078',0x100f7f78:'jb 0x100f80e3',
0x100f7f94:'addss xmm0,DWORD PTR ds:0x101a1390',0x100f7f9c:'cvttss2si esi,xmm0',0x100f7fa0:'idiv esi',
0x100f8110:'call DWORD PTR ds:0x10223060',0x100f811b:'je 0x100f8290',0x100f816d:'test BYTE PTR [esi+0x224],0x1',
0x100f81c2:'mov DWORD PTR [ebx+0x2804],0x0',0x100f8318:'mov DWORD PTR [ebx+0x280c],0x0',
0x100f839b:'cmp edx,0x2',0x100f8428:'mov DWORD PTR [ebx+0x2330],0x0',
0x100f8442:'mov DWORD PTR [ebx+0x2810],0x1',0x100f8487:'and DWORD PTR [ebx+0x24d4],0xffffff3f',
0x100f849e:'mov DWORD PTR [ebx+0x22dc],0x1',0x100f84a8:'mov edi,0x10231890',0x100f8543:'add edi,0x2c',0x100f8546:'cmp edi,0x10231e10',
0x100f8566:'mov DWORD PTR [esp],0x40400000',0x100f856d:'push 0x2',0x100f8571:'call DWORD PTR [eax+0xe8]',
0x100f8577:'lea esi,[ebx+0x2514]',0x100f857d:'mov edi,0x6',0x100f858b:'call DWORD PTR [eax+0x170]',
0x100f85d7:'mov DWORD PTR [ebx+0x24d8],0x1',0x100f85e7:'mov DWORD PTR [ebx+0x2530],eax',0x100f85f3:'mov DWORD PTR [ebx+0x250c],eax',
0x100f8609:'jbe 0x100f8622',0x100f860b:'cvtps2pd xmm0,xmm0',0x100f860e:'addsd xmm0,QWORD PTR ds:0x101a1e10',0x100f8628:'ret'}
for a,x in anchors.items():at(a,x)
for a,t in [(0x100f6cd6,0x10118460),(0x100f6ce9,0x10090400),(0x100f7709,0x10101ff0),(0x100f77a8,0x10101ff0),(0x100f77b2,0x100e2f60),(0x100f730a,0x10117180),(0x100f7444,0x10117180),(0x100f74b2,0x10117180),(0x100f843d,0x100f1f30),(0x100f8554,0x100f1ec0)]:rel(a,'e8',t)
assert raw(0x101ddb00,16)==bytes([1])*16
assert len(range(0x10231890,0x10231e10,0x2c))==32
assert not any('0x10223000'in text for a,text in ins.items()if 0x100f8290<=a<0x100f830d)
expect(0x100e2f60,'c781d426000000000000 c681d826000000 c6815827000000 c3')
expect(0x10117184,'8b7d08 8bc7 85ff 750e 57 ff155c302210')
expect(0x1011719c,'8b707c 85f6 7460 8b06 8bce ff90d0000000')
expect(0x101171ca,'6aff ff1510302210 6aff ff1508302210 ff1504302210 ff7604');rel(0x101171e3,'e8',0x100125e0)
expect(0x101171f1,'ff750c ff1564302210 83c404 898638200000')
expect(0x10117204,'ff750c 57 ff15b8302210 83c408 5f5d c3')
# Check registration names and stores from a separate raw reader, not guessed IDs.
expected={'CurWeapon':3,'Health':3,'Damage':13,'Battery':2,'Train':1,'WeaponList':-1,'ResetHUD':1,'InitHUD':0,'GameTitle':1,'HideWeapon':1,'SetFOV':1,'RainData':16,'TabPanel':-1,'Blur':1,'HeadShield':-1,'BlackWhite':1,'PhoneOff':1,'DualWield':-1,'ModelAttach':-1,'BossBar':-1,'HealthCap':1,'DualAmmo':-1,'QSlotClear':2,'Boat':-1,'AddNote':-1,'AttachCam':-1,'BigPrick':1,'QSlotUpdate':2,'Clothes':7,'Timer':6,'TimerPlus':3,'InventChck':0,'DevDonator':2,'Syringe':2}
assert {q['name']:q['size']for q in e['messages']}==expected
for q in e['messages']:
 sa=int(q['size_push'],16);assert raw(sa,1)==b'\x6a';assert struct.unpack('<b',raw(sa+1,1))[0]==q['size']
 assert raw(int(q['name_push'],16),5)==b'\x68'+struct.pack('<I',int(q['name_va'],16))
 expect(int(q['registration_call'],16),'ff1574302210')
 assert raw(int(q['id_store'],16),5)==b'\xa3'+struct.pack('<I',int(q['global_address'],16))
 assert raw(int(q['name_va'],16),len(q['name'])+1)==q['name'].encode()+b'\0'
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==56
player={f['name']:f['offset']for f in e['save_tables'][0]['fields']}
assert player['m_hCurrentCamera']=='0x2348' and player['m_pBoat']=='0x380' and player['m_pAttachedCamera']=='0x388'
assert {'0x26d4','0x26d8','0x2758'}<=set(e['player_fields_without_descriptor'])
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert struct.unpack('<d',raw(0x101a1e10,8))[0]==0.2
api={q['address']:q['name']for q in e['api_slots']};assert api['0x102230b8']=='pfnSetView' and api['0x10223184']=='pfnGetPlayerAuthId' and api['0x10223060']=='pfnEntOffsetOfPEntity'
# Symbolic examples of the documented behavior, not target execution.
assert 99.5!=float(int(99.5))
assert (0x21&0xffffc000)!=0x21 # cache-before-mask permits a following damage delta
assert 2+4+3*2+1==expected['Damage'] and 2+6*2+2==expected['RainData']
for title,image,dirty,want in [(0,0,1,9),(1,0,2,3),(0,1,2,5),(1,1,3,15)]:
 assert (1|(2 if title else 0)|(4 if image else 0)|(8 if dirty!=2 else 0))==want
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==3 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS 12 C / 13 ASM / {rows} byte rows / {fields} fields / 34 message registrations / 3 cards; static only')

prior=json.loads((P/'prior-review.json').read_text(encoding='utf8'))
row=next(q for q in notes if q['address']=='0x100f6ca0')
assert set(prior['evidence_paths'])<=set(row['evidence_paths'])
