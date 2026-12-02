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
assert e['primary']=='1008fe60 1009d020 100a42c0 100aa3d0'.split()
assert len(e['source_c'])==len(e['ranges'])==5 and e['target_executed'] is False
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];a=0x10000000+nr;name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name==b'cof_killplayer':
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+fr),ordinal=ob+oi))
assert found==e['exports']==[dict(name='cof_killplayer',entry='0x100aa3d0',ordinal=459)]
assert struct.unpack('<I',raw(0x101c769c,4))[0]==0x101fe254
assert struct.unpack('<5I',raw(0x101fe254,20))[:4]==(0,0,0,0x1021e72c)
label=b'.?AVCCoFKillPlayer@@\0';assert raw(0x1021e734,len(label))==label
for off,d in {0x2c:0x1009d020,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0xe8:0x100a42c0}.items():assert struct.unpack('<I',raw(0x101c76a0+off,4))[0]==d
assert struct.unpack('<I',raw(0x101a4da8+0x6c,4))[0]==0x100e59f0
expected={'0x74':('v_angle',7),'0x164':('health',0),'0x1a4':('spawnflags',10),'0x5b4':('m_iDeathBits',10)}
assert len(e['field_descriptors'])==4
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
 assert(f['name'],ty)==expected[f['offset']] and n==1 and flags==0
rel(0x100aa3d0,0x1008fe60,0xe9)
start=0x1008fe60
for off,t in {0xe:'call DWORD PTR ds:0x10222f9c',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne '+hex(start+0x59),0x32:'push 0xdc',0x38:'call DWORD PTR ds:0x10223044',0x48:'mov DWORD PTR [eax],0x101c76a0',0x4e:'mov DWORD PTR [eax+0x4],esi',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(start+off,t)
anchors={0x1009d026:'add eax,0x8',0x1009d029:'push eax',0x1009d02a:'push esi',0x1009d036:'mov DWORD PTR [eax+0x10c],0x0',0x1009d043:'mov DWORD PTR [eax+0x118],0x80',0x1009d050:'movq xmm0,QWORD PTR ds:0x10222f34',0x1009d059:'movq QWORD PTR [ecx+0x74],xmm0',0x1009d05e:'mov eax,ds:0x10222f3c',0x1009d063:'mov DWORD PTR [ecx+0x7c],eax',0x1009d066:'ret',
0x100a42c3:'cmp DWORD PTR [ebp+0x8],0x0',0x100a42ca:'je 0x100a4396',0x100a42d6:'mov edi,0x1',0x100a42db:'cmp DWORD PTR [eax+0x90],edi',0x100a42e1:'jl 0x100a4395',0x100a42e7:'push edi',0x100a42ed:'mov ecx,eax',0x100a42f2:'test ecx,ecx',0x100a42f4:'je 0x100a4383',0x100a42fa:'mov eax,DWORD PTR [esi+0x4]',0x100a436c:'mov eax,DWORD PTR [ecx+0x4]',0x100a436f:'push 0x1',0x100a4371:'mov DWORD PTR [eax+0x164],0x0',0x100a437b:'mov eax,DWORD PTR [ecx]',0x100a437d:'push DWORD PTR [ecx+0x4]',0x100a4380:'call DWORD PTR [eax+0x6c]',0x100a4383:'mov eax,ds:0x10223188',0x100a4388:'inc edi',0x100a4389:'cmp edi,DWORD PTR [eax+0x90]',0x100a438f:'jle 0x100a42e7',0x100a4398:'ret 0x10',
0x10119688:'jle 0x101196af',0x1011968f:'cmp ecx,DWORD PTR [eax+0x90]',0x10119695:'jg 0x101196af',0x10119698:'call DWORD PTR ds:0x10223068',0x101196a3:'je 0x101196af',0x101196a5:'cmp DWORD PTR [eax],0x0',0x101196a8:'jne 0x101196af',0x101196aa:'mov eax,DWORD PTR [eax+0x7c]',0x101196af:'xor eax,eax'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1009d02b,0x10119fe0),(0x100a42e8,0x10119680)]:rel(a,d)
for i in range(6):
 a=0x100a42fd+19*i;mask=1<<i
 at(a,'test BYTE PTR [eax+0x1a4],'+hex(mask))
 at(a+7,'je '+hex(a+(19 if i<5 else 16)))
 at(a+9,'or DWORD PTR [ecx+0x5b4],'+hex(mask))
 if i<5:at(a+16,'mov eax,DWORD PTR [esi+0x4]')
# Check original authored records, including ordinals and exact raw text.
assert len(e['map_evidence'])==12;maps={};count=0
for doc in e['map_evidence']:
 p=Path(doc['file']);blob=p.read_bytes();assert hashlib.sha256(blob).hexdigest()==doc['sha256']
 ver,off,n=struct.unpack_from('<iii',blob);assert(ver,off,n)==(doc['version'],doc['entity_lump_offset'],doc['entity_lump_length']) and ver==30
 lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256'];records={}
 parsed=list(re.finditer(rb'\{[^{}]*\}',lump))
 for r in doc['records']:
  q=bytes.fromhex(r['raw_hex']);assert blob[r['file_offset']:r['file_offset']+len(q)]==q
  assert r['file_offset']==off+r['lump_offset'] and parsed[r['record_ordinal']][0]==q and parsed[r['record_ordinal']].start()==r['lump_offset']
  lines=q.decode('cp1251').splitlines();assert lines[0]=='{' and lines[-1]=='}';pairs=[]
  for line in lines[1:-1]:
   m=re.fullmatch(r'"([^"\r\n]*)" "([^"\r\n]*)"',line);assert m,line;pairs.append(list(m.groups()))
  assert pairs==r['pairs'];records[r['record_ordinal']]=dict(pairs);count+=1
 maps[p.stem]=records
assert count==27
specs=[('c_attic',108,'deathuknow','39'),('c_doc_hallo_e3',491,'killmeplsnoa','35'),('c_ending1b',174,'fuckingdie','39'),('c_ending2b',174,'fuckingdie','39'),('c_ending3b',174,'fuckingdie','39'),('c_ending5',157,'killmefuck','6'),('c_hallo_cofbrony',44,'killhim',None),('c_hallo_theevina',268,'kill_player',None),('c_hole5',125,'die',None),('c_rumpel2',54,'playerdeath','2'),('c_subwaysick1',292,'fuckingdie','39'),('c_the_stairway5',137,'hangkill',None)]
for name,ordinal,target,flags in specs:
 d=maps[name][ordinal];assert (d['classname'],d['targetname'])==('cof_killplayer',target)
 if flags is None:assert 'spawnflags'not in d
 else:assert d['spawnflags']==flags
for name,ordinal,target,delay in [('c_attic',111,'deathuknow','1.02'),('c_doc_hallo_e3',490,'killmeplsnoa','3'),('c_hallo_cofbrony',49,'killhim','0'),('c_hallo_theevina',270,'kill_player','5'),('c_rumpel2',53,'playerdeath','7')]:assert maps[name][ordinal]['classname']=='multi_manager'and maps[name][ordinal][target]==delay
for name,ordinal,target in [('c_ending1b',173,'fuckingdie'),('c_ending2b',173,'fuckingdie'),('c_ending3b',173,'fuckingdie'),('c_ending5',156,'killmefuck'),('c_hole5',45,'die'),('c_hole5',130,'die'),('c_subwaysick1',291,'fuckingdie'),('c_the_stairway5',148,'hangkill'),('c_the_stairway5',152,'hangkill')]:assert(maps[name][ordinal]['classname'],maps[name][ordinal]['target'])==('trigger_once',target)
assert maps['c_hole5'][45]['delay']=='1'and maps['c_hole5'][130]['delay']=='0.2'
for i in [148,152]:assert maps['c_the_stairway5'][i]['movewith']=='hangar1_buttrain'
assert maps['c_ending5'][235]['classname']=='env_fade'and maps['c_ending5'][235]['targetname']=='killmefuck'and maps['c_ending5'][235]['duration']=='0,1'
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==4 and {q['address'][2:]for q in cards}==set(e['primary']) and all(q['subsystem']=='player'for q in cards)
print(f'PASS Scripted player kill: 4 primary / 5 C / 5 ASM / {rows} byte rows; RTTI/EAT, 4 descriptors, six OR gates and direct Killed ABI, 27 authored records in 12 BSPs; runtime/other flag writers and consumers open')
