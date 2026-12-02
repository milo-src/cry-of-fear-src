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
assert e['primary']=='1008fbc0 1009cdb0 100a3c80 100aa2b0'.split()
assert len(e['source_c'])==len(e['ranges'])==6 and e['target_executed'] is False
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];a=0x10000000+nr;name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name==b'cof_ending':
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+fr),ordinal=ob+oi))
assert found==e['exports']==[dict(name='cof_ending',entry='0x100aa2b0',ordinal=439)]
assert struct.unpack('<I',raw(0x101c8bbc,4))[0]==0x101fe7a0
assert struct.unpack('<5I',raw(0x101fe7a0,20))[:4]==(0,0,0,0x1021e95c)
label=b'.?AVCCoFEnding@@\0';assert raw(0x1021e964,len(label))==label
for off,d in {0x2c:0x1009cdb0,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0xe8:0x100a3c80}.items():assert struct.unpack('<I',raw(0x101c8bc0+off,4))[0]==d
assert len(e['field_descriptors'])==5
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
expected={'0x4cd':'m_b_Ending_RoofBossKilled','0x4ce':'m_b_Ending_GivenP345','0x4cf':'m_b_Ending_DeliveredPackage'}
for f in e['field_descriptors']:
 if f['offset']in expected:assert(f['name'],f['type_id'],f['count'],f['flags'])==(expected[f['offset']],12,1,0)
rel(0x100aa2b0,0x1008fbc0,0xe9)
for start,size,v in [(0x1008fbc0,0xdc,0x101c8bc0),(0x100125e0,0x281c,0x101a4da8)]:
 for off,t in {0xe:'call DWORD PTR ds:0x10222f9c',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne '+hex(start+0x59),0x32:'push '+hex(size),0x38:'call DWORD PTR ds:0x10223044',0x48:'mov DWORD PTR [eax],'+hex(v),0x4e:'mov DWORD PTR [eax+0x4],esi',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(start+off,t)
anchors={0x1009cdb6:'add eax,0x8',0x1009cdb9:'push eax',0x1009cdba:'push esi',0x1009cdc6:'mov DWORD PTR [eax+0x10c],0x0',0x1009cdd3:'mov DWORD PTR [eax+0x118],0x80',0x1009cde0:'movq xmm0,QWORD PTR ds:0x10222f34',0x1009cde9:'movq QWORD PTR [ecx+0x74],xmm0',0x1009cdf3:'mov DWORD PTR [ecx+0x7c],eax',0x1009cdf6:'ret',
0x100a3c83:'cmp DWORD PTR [ebp+0x8],0x0',0x100a3c8a:'je 0x100a3cfc',0x100a3c92:'mov esi,0x1',0x100a3c97:'cmp DWORD PTR [eax+0x90],esi',0x100a3c9d:'jl 0x100a3cfb',0x100a3ca0:'push esi',0x100a3cab:'je 0x100a3ced',0x100a3cad:'push DWORD PTR [eax+0x4]',0x100a3cba:'je 0x100a3ced',0x100a3cbc:'mov ecx,DWORD PTR [edi+0x4]',0x100a3cbf:'mov ecx,DWORD PTR [ecx+0x248]',0x100a3cc5:'sub ecx,0x0',0x100a3cc8:'je 0x100a3ce6',0x100a3cca:'sub ecx,0x1',0x100a3ccd:'je 0x100a3cdd',0x100a3ccf:'sub ecx,0x1',0x100a3cd2:'jne 0x100a3ced',0x100a3cd4:'mov BYTE PTR [eax+0x4cf],0x1',0x100a3cdd:'mov BYTE PTR [eax+0x4ce],0x1',0x100a3ce6:'mov BYTE PTR [eax+0x4cd],0x1',0x100a3ced:'mov eax,ds:0x10223188',0x100a3cf2:'inc esi',0x100a3cf3:'cmp esi,DWORD PTR [eax+0x90]',0x100a3cf9:'jle 0x100a3ca0',0x100a3cfe:'ret 0x10',
0x10119688:'jle 0x101196af',0x1011968f:'cmp ecx,DWORD PTR [eax+0x90]',0x10119695:'jg 0x101196af',0x10119698:'call DWORD PTR ds:0x10223068',0x101196a3:'je 0x101196af',0x101196a5:'cmp DWORD PTR [eax],0x0',0x101196a8:'jne 0x101196af',0x101196aa:'mov eax,DWORD PTR [eax+0x7c]',0x101196af:'xor eax,eax'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1009cdbb,0x10119fe0),(0x100a3ca1,0x10119680),(0x100a3cb0,0x100125e0)]:rel(a,d)
# Verify selected authored records from the actual original BSP files.
assert len(e['map_evidence'])==3;maps={}
for doc in e['map_evidence']:
 p=Path(doc['file']);blob=p.read_bytes();assert hashlib.sha256(blob).hexdigest()==doc['sha256']
 ver,off,n=struct.unpack_from('<iii',blob);assert(ver,off,n)==(doc['version'],doc['entity_lump_offset'],doc['entity_lump_length']) and ver==30
 lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256'];records={}
 for r in doc['records']:
  q=bytes.fromhex(r['raw_hex']);assert blob[r['file_offset']:r['file_offset']+len(q)]==q
  assert r['file_offset']==off+r['lump_offset'] and lump[r['lump_offset']:r['lump_offset']+len(q)]==q
  lines=q.decode('cp1251').splitlines();assert lines[0]=='{' and lines[-1]=='}';pairs=[]
  for line in lines[1:-1]:
   m=re.fullmatch(r'"([^"\r\n]*)" "([^"\r\n]*)"',line);assert m,line;pairs.append(list(m.groups()))
  assert pairs==r['pairs'];records[r['record_ordinal']]=dict(pairs)
 maps[p.stem]=records
assert set(maps)=={'c_asylum1','c_hamn3','c_roofs2'} and all(len(rs)==2 for rs in maps.values())
for mapname,ordinal,selector in [('c_asylum1',771,'1'),('c_hamn3',307,'2'),('c_roofs2',329,None)]:
 d=maps[mapname][ordinal];assert d['classname']=='cof_ending' and d['targetname']=='endingtrigger'
 if selector is None:assert 'iuser1'not in d
 else:assert d['iuser1']==selector
for mapname,ordinal,name in [('c_asylum1',395,'multits4'),('c_hamn3',308,'multiposten'),('c_roofs2',275,'multikill')]:
 d=maps[mapname][ordinal];assert(d['classname'],d['targetname'],d['endingtrigger'])==('multi_manager',name,'0')
assert maps['c_asylum1'][395]['thisisp345']=='0' and maps['c_roofs2'][275]['multikill2']=='0.5'
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==4 and {q['address'][2:]for q in cards}==set(e['primary']) and all(q['subsystem']=='saving'for q in cards)
print(f'PASS Ending flags: 4 primary / 6 C / 6 ASM / {rows} byte rows; RTTI/EAT/factory, 5 descriptors, Use broadcast/selector rereads/byte stores, client-slot helpers, 6 authored records in 3 BSPs; reset/save/dispatch/runtime open')
