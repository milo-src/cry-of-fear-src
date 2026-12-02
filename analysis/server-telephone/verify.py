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
for q in e['source_c']+e['support_documents']+[e['caller_source'],e['registration_source']]:assert sha(R/q['path'])==q['sha256']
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

assert len(e['primary'])==12 and len(e['source_c'])==17 and len(e['ranges'])==19
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x10018652:'push 0xe4',0x10018668:'mov DWORD PTR [eax],0x101a8224',0x10018674:'xor eax,eax',0x10018676:'mov DWORD PTR [eax+0x4],esi',
0x1007cdb5:'call DWORD PTR [eax+0x30]',0x1007cdbb:'mov DWORD PTR [eax+0x10c],0x0',0x1007cdc8:'mov DWORD PTR [eax+0x118],0x80',0x1007cdd6:'mov DWORD PTR [eax+0x108],0x0',
0x1007cc6a:'push 0x1',0x1007cc6c:'push 0x10212f50',0x1007cc72:'push 0x101bc568',0x1007cd72:'push 0x1',0x1007cd74:'push 0x10212f50',
0x1007cf7c:'je 0x1007d01a',0x1007cf86:'call DWORD PTR [eax+0xd0]',0x1007cf97:'movss xmm0,DWORD PTR [eax+0x164]',0x1007cfaa:'jp 0x1007d01a',0x1007cfbb:'je 0x1007d01a',
0x1007cfbd:'push edi',0x1007cfbe:'lea ecx,[esi+0x368]',0x1007cfc9:'push esi',0x1007cfca:'lea ecx,[edi+0xdc]',0x1007cfee:'push 0x1',0x1007cff0:'call DWORD PTR ds:0x10223008',0x1007cff9:'mov ecx,DWORD PTR [eax+0x1d8]',0x1007d01d:'ret 0x10',
0x1007cdf5:'mov DWORD PTR [esp],0x40e00000',0x1007cdff:'mov DWORD PTR [eax+0x164],0x3f800000',0x1007ce0b:'mov DWORD PTR [esi+0x78],0x1007cc90',0x1007ce12:'call DWORD PTR [eax+0x8]',
0x1007ce39:'push 0x3',0x1007ce72:'je 0x1007cead',0x1007ce89:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1007ce91:'mov DWORD PTR [esp],0x3f800000',0x1007ce98:'push 0x101bc5bc',0x1007ce9d:'push 0x0',
0x1007ceb5:'mov DWORD PTR [esp],0x40e00000',0x1007cebe:'mov DWORD PTR [esi+0x78],0x1007d020',0x1007cec5:'call DWORD PTR [eax+0x8]',0x1007ceec:'push 0x3',0x1007cf25:'je 0x1007cf60',
0x1007cf4b:'push 0x101bc5bc',0x1007d031:'je 0x1007d082',0x1007d038:'mov DWORD PTR [esi+0x78],0x1007cba0',0x1007d03f:'mov DWORD PTR [esp],0x40c33333',0x1007d046:'call DWORD PTR [eax+0x8]',0x1007d06d:'push 0x101bc61c',
0x1007cbb1:'je 0x1007cc05',0x1007cbd7:'push 0x2',0x1007cbe2:'mov ecx,DWORD PTR [eax+0x1d8]',0x1007cbff:'jmp DWORD PTR ds:0x10223004',
0x1007cca1:'je 0x1007cd17',0x1007ccc7:'push 0x0',0x1007ccf3:'push 0x0',0x1007cd0c:'lea ecx,[eax+0x368]',0x1007cd1a:'mov ecx,DWORD PTR [eax+0x1cc]',0x1007cd22:'je 0x1007cd46',0x1007cd2a:'mov DWORD PTR [esp],0x0',0x1007cd31:'push 0x3',0x1007cd39:'push esi',0x1007cd3c:'push esi',
0x1001c754:'lea esi,[eax+0x368]',0x1001c763:'je 0x1001cc40',0x1001c7b7:'lea esi,[eax+0x368]',0x1001c7c6:'je 0x1001cc40',
0x1000e1fa:'push 0x0',0x1000e202:'call DWORD PTR [eax+0x4]',0x1000e206:'ret 0x4',
0x100e672a:'push 0xffffffff',0x100e672c:'push 0x101daf04',0x100e6736:'call DWORD PTR ds:0x10223074',0x100e673f:'mov ds:0x1022662c,eax',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,t in [(0x1007cc59,0x10017f30),(0x1007cc77,0x10117010),(0x1007cd5b,0x10018000),(0x1007cd94,0x1011adc0),(0x1007cda4,0x1011adc0),(0x1007cfaf,0x100125e0),(0x1007cfc4,0x10017740),(0x1007cfd0,0x10017740),(0x1007ce1b,0x100177a0),(0x1007ce6b,0x10017780),(0x1007cea5,0x100fc9f0),(0x1007cece,0x100177a0),(0x1007cf1e,0x10017780),(0x1007cf58,0x100fc9f0),(0x1007d02a,0x10017780),(0x1007d07a,0x100fc9f0),(0x1007cbaa,0x10017780),(0x1007cc9a,0x10017780),(0x1007cd04,0x100125e0),(0x1007cd12,0x10017740),(0x1007cd3e,0x10101ff0),(0x1001c774,0x10018620),(0x1001c77e,0x1007cdf0),(0x1001c7d7,0x10018620),(0x1001c7e1,0x1007ceb0)]:rel(a,'e8',t)
for a in [0x1007cc15,0x1007cc1f,0x1007cc29,0x1007cc33,0x1007cc3d,0x1007cc47]:rel(a,'e8',0x10116a30)
rel(0x1007d090,'e9',0x10018620)
assert e['message']==dict(name='Telephone',name_va='0x101daf04',size=-1,id_global='0x1022662c')
assert raw(0x101daf04,10)==b'Telephone\0'
for t in e['vtables']:
 for q in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
assert e['vtables'][0]['slots'][:2]==[dict(offset='0x4',target='0x10017110'),dict(offset='0x8',target='0x1000e1f0')]
assert e['rtti'][0]['decorated_name']=='.?AVCCofTelephone@@'
fields=0
for tab in e['save_tables']:
 for f in tab['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==5
assert [(f['name'],f['offset'],f['type_id'])for f in e['save_tables'][1]['fields']]==[('health','0x164',0),('frags','0x168',0),('armortype','0x1bc',0),('armorvalue','0x1c0',0)]
assert [(f['name'],f['offset'],f['type_id'])for f in e['save_tables'][0]['fields']]==[('m_pPlayer','0xdc',4)]
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode('cp1251')+b'\0'
ex=base+struct.unpack_from('<I',b,nt+24+96)[0];nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20);found={}
for ix in range(nn):
 oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];target=base+struct.unpack('<I',raw(base+ft+oi*4,4))[0]
 if target not in [int(a,16)for a in e['primary']]:continue
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0];n=0
 while raw(va+n,1)!=b'\0':n+=1
 found[raw(va,n).decode()]=hex(target)
assert found=={q['name']:q['target']for q in e['exports']} and len(found)==4
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];new={q['address'][2:]for q in notes if q['address'][2:]in e['primary']};assert new==set(e['primary'])and len(notes)==17
original=json.loads((R/'analysis/server-telescope-checkbrush/notes.json').read_text(encoding='utf8'))['functions'];old={r['address']:r for r in original}
def correct(t):
 return re.sub(r'armorvalue|armortype',lambda m:('health'if m[0].lower()=='armorvalue'else'frags').capitalize()if m[0][0].isupper()else('health'if m[0].lower()=='armorvalue'else'frags'),t,flags=re.I)
updates=[q for q in notes if q['address'][2:]not in new]
assert len(updates)==5
for q in updates:
 r=old[q['address']];assert q['summary_ru']==correct(r['summary_ru'])and q['details_ru'][1:]==[correct(t)for t in r['details_ru']]
 assert all(p in q['evidence_paths']for p in r['evidence_paths'])and q['proposed_name']==r['proposed_name']
print(f'PASS 17 C / 19 ASM / {rows} byte rows / 5 fields / 12 new cards and 5 field-name corrections; static only')
