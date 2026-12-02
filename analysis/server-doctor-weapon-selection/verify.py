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
assert e['primary']=='1008fb00 1008fb60 1009cc90 1009cce0 100a3ad0 100a3b10 100aa280 100aa290'.split()
assert len(e['source_c'])==8 and len(e['ranges'])==9 and e['target_executed'] is False
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];a=0x10000000+nr;name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name in [b'cof_doctorweaponset',b'cof_doctorweapontrigger']:
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+fr),ordinal=ob+oi))
assert found==e['exports']==[dict(name='cof_doctorweaponset',entry='0x100aa280',ordinal=436),dict(name='cof_doctorweapontrigger',entry='0x100aa290',ordinal=437)]
for v,col,td,name,spawn,use in [(0x101c77c0,0x101fe2a4,0x1021e74c,'CCoFDoctorWeaponSet',0x1009cc90,0x100a3ad0),(0x101c78e0,0x101fe2f4,0x1021e770,'CCoFDoctorWeaponTrigger',0x1009cce0,0x100a3b10)]:
 assert struct.unpack('<I',raw(v-4,4))[0]==col
 assert struct.unpack('<5I',raw(col,20))[:4]==(0,0,0,td)
 label=('.?AV'+name+'@@\0').encode();assert raw(td+8,len(label))==label
 for off,d in {0x2c:spawn,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0xe8:use,0x118:0x1000e1e0}.items():assert struct.unpack('<I',raw(v+off,4))[0]==d
assert len(e['field_descriptors'])==4
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {(f['name'],f['offset'])for f in e['field_descriptors']}=={('v_angle','0x74'),('target','0x1cc'),('message','0x1d8'),('iuser1','0x248')}
rel(0x100aa280,0x1008fb00,0xe9);rel(0x100aa290,0x1008fb60,0xe9)
for start,v in [(0x1008fb00,0x101c77c0),(0x1008fb60,0x101c78e0)]:
 for off,t in {0xe:'call DWORD PTR ds:0x10222f9c',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne '+hex(start+0x59),0x32:'push 0xdc',0x38:'call DWORD PTR ds:0x10223044',0x48:'mov DWORD PTR [eax],'+hex(v),0x4e:'mov DWORD PTR [eax+0x4],esi',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(start+off,t)
assert raw(0x1008fb60,0x5c)==raw(0x1008fb00,0x4a)+struct.pack('<I',0x101c78e0)+raw(0x1008fb00+0x4e,0xe)
for start in [0x1009cc90,0x1009cce0]:
 for off,t in {3:'mov eax,DWORD PTR [esi+0x4]',6:'add eax,0x8',9:'push eax',10:'push esi',0x13:'add esp,0x8',0x16:'mov DWORD PTR [eax+0x10c],0x0',0x23:'mov DWORD PTR [eax+0x118],0x80',0x30:'movq xmm0,QWORD PTR ds:0x10222f34',0x39:'movq QWORD PTR [ecx+0x74],xmm0',0x3e:'mov eax,ds:0x10222f3c',0x43:'mov DWORD PTR [ecx+0x7c],eax',0x46:'ret'}.items():at(start+off,t)
 rel(start+0xb,0x10119fe0)
anchors={0x100a3ad3:'cmp DWORD PTR [ebp+0x8],0x0',0x100a3ada:'je 0x100a3b0b',0x100a3adc:'push 0x101a2130',0x100a3aed:'je 0x100a3b0b',0x100a3aef:'push DWORD PTR [eax+0x4]',0x100a3af2:'mov esi,DWORD PTR [esi+0x4]',0x100a3afd:'lea ecx,[eax+0x5b0]',0x100a3b03:'mov eax,DWORD PTR [esi+0x248]',0x100a3b09:'mov DWORD PTR [ecx],eax',0x100a3b0d:'ret 0x10',
0x100a3b13:'cmp DWORD PTR [ebp+0x8],0x0',0x100a3b1a:'je 0x100a3b88',0x100a3b1d:'push 0x101a2130',0x100a3b29:'mov edi,eax',0x100a3b30:'je 0x100a3b87',0x100a3b32:'push DWORD PTR [edi+0x4]',0x100a3b3d:'mov eax,DWORD PTR [eax+0x5b0]',0x100a3b43:'cmp eax,0x1',0x100a3b46:'jne 0x100a3b53',0x100a3b48:'mov eax,DWORD PTR [esi+0x4]',0x100a3b4b:'mov ecx,DWORD PTR [eax+0x1cc]',0x100a3b51:'jmp 0x100a3b61',0x100a3b53:'cmp eax,0x2',0x100a3b56:'jne 0x100a3b87',0x100a3b5b:'mov ecx,DWORD PTR [eax+0x1d8]',0x100a3b63:'je 0x100a3b87',0x100a3b6b:'mov DWORD PTR [esp],0x0',0x100a3b72:'push 0x3',0x100a3b74:'mov eax,DWORD PTR [eax+0x98]',0x100a3b7a:'push esi',0x100a3b7b:'add eax,ecx',0x100a3b7d:'push edi',0x100a3b7e:'push eax',0x100a3b84:'add esp,0x14',0x100a3b8a:'ret 0x10'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x100a3ae3,0x10118460),(0x100a3af5,0x100125e0),(0x100a3b24,0x10118460),(0x100a3b35,0x100125e0),(0x100a3b7f,0x10101ff0)]:rel(a,d)
assert [q['name']for q in e['skill_links']]==['sk_doctor_health','sk_doctor_p345','sk_doctor_revolver']
for i,q in enumerate(e['skill_links']):
 start=0x100afb41+16*i;dst=0x102267d0+4*i
 assert (q['push'],q['call'],q['store'],q['destination'])==(hex(start),hex(start+5),hex(start+10),hex(dst))
 at(start,'push '+q['literal']);rel(start+5,0x100fc6c0);at(start+10,'fstp DWORD PTR ds:'+hex(dst))
 assert raw(int(q['literal'],16),len(q['name'])+1)==q['name'].encode()+b'\0'
# BSP evidence verified from the actual original files, without executing or rewriting them.
assert len(e['map_evidence'])==2
maps={}
for doc in e['map_evidence']:
 p=Path(doc['file']);blob=p.read_bytes();assert hashlib.sha256(blob).hexdigest()==doc['sha256']
 ver,off,n=struct.unpack_from('<iii',blob);assert(ver,off,n)==(doc['version'],doc['entity_lump_offset'],doc['entity_lump_length']) and ver==30
 lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256']
 records={}
 for r in doc['records']:
  q=bytes.fromhex(r['raw_hex']);assert blob[r['file_offset']:r['file_offset']+len(q)]==q
  assert r['file_offset']==off+r['lump_offset'] and lump[r['lump_offset']:r['lump_offset']+len(q)]==q
  # Independent line-wise decoder for these simple records; rejects unexpected syntax.
  lines=q.decode('cp1251').splitlines();assert lines[0]=='{' and lines[-1]=='}';pairs=[]
  for line in lines[1:-1]:
   m=re.fullmatch(r'"([^"\r\n]*)" "([^"\r\n]*)"',line);assert m,line;pairs.append(list(m.groups()))
  assert pairs==r['pairs'];records[r['record_ordinal']]=dict(pairs)
 maps[p.stem]=records
assert set(maps)=={'c_asylum1','c_attic'} and [len(maps[k])for k in ['c_asylum1','c_attic']]==[2,10]
for mapname,ordinal,classname,targetname,fields in [
 ('c_asylum1',745,'cof_doctorweaponset','thisisp345',{'iuser1':'1'}),('c_asylum1',746,'cof_doctorweaponset','thisrevolver',{'iuser1':'2'}),
 ('c_attic',238,'cof_doctorweaponset','dochasrevolver',{'iuser1':'2'}),('c_attic',239,'cof_doctorweaponset','dochasp345',{'iuser1':'1'}),
 ('c_attic',240,'cof_doctorweapontrigger','docweaponsec',{'target':'dochasp345','message':'dochasrevolver'}),('c_attic',241,'cof_doctorweapontrigger','whatweapon',{'target':'spawnp345','message':'spawnrevolver'}),('c_attic',114,'cof_doctorweapontrigger','triggerdocbody',{'message':'diedoc_bodym'}),
 ('c_attic',232,'monster_doctorboss','doctorboss',{'target':'multidscene','sequence':'10','TriggerCondition':'4','TriggerTarget':'multidscene'})]:
 d=maps[mapname][ordinal];assert d['classname']==classname and d['targetname']==targetname and all(d[k]==v for k,v in fields.items())
assert 'target' not in maps['c_attic'][114]
for i,box in enumerate([3,4,2,1]):
 d=maps['c_attic'][225+i];assert(d['classname'],d['targetname'],d['iuser1'],d['model'])==('cof_doctorshoot','toncedeath',str(box),'*'+str(35+i))
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary'])
assert all(q['subsystem']=='monsters'for q in cards)
print(f'PASS Doctor selection: 8 C / 9 ASM / {rows} byte rows; 2 RTTI/vtables/exports, four-argument Use, first-player selector and five-argument target routing, native fields, 3 skill writes and 12 records in 2 original BSPs; runtime/persistence open')
