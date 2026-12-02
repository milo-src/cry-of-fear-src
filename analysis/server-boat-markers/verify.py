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
  assert '.byte' not in p.read_text() and '(bad)' not in p.read_text(),p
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
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode('cp1251')

assert e['primary']=='10021b80 10021be0 10023290 100232e0 100235f0 10023600'.split()
assert not e['target_executed'] and len(e['source_c'])==8 and len(e['ranges'])==8
factory={0x4:'mov esi,DWORD PTR [ebp+0x8]',0xa:'test esi,esi',0xc:'jne 0x10021ba1',0xe:'call DWORD PTR ds:0x10222f9c',0x14:'test eax,eax',0x16:'je 0x10021b9e',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x27:'test ecx,ecx',0x29:'je 0x10021bb2',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x2e:'test eax,eax',0x30:'jne 0x10021bd9',0x32:'push 0xdc',0x37:'push ecx',0x38:'call DWORD PTR ds:0x10223044',0x3e:'add esp,0x8',0x44:'test eax,eax',0x46:'je 0x10021bd4',0x48:'mov DWORD PTR [eax],0x101aa860',0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}
checks=0
for base,vp in [(0x10021b80,0x101aa860),(0x10021be0,0x101aa740)]:
 for off,t in factory.items():
  if re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):op,d=t.split();t=op+' '+hex(int(d,16)+base-0x10021b80)
  if off==0x48:t=f'mov DWORD PTR [eax],{hex(vp)}'
  at(base+off,t);checks+=1
first=raw(0x10021b80,0x5c);second=raw(0x10021be0,0x5c)
assert first[:0x4a]+first[0x4e:]==second[:0x4a]+second[0x4e:]
spawn={1:'mov esi,ecx',3:'mov eax,DWORD PTR [esi+0x4]',6:'add eax,0x8',9:'push eax',0xa:'push esi',0xb:'call 0x10119fe0',0x10:'mov eax,DWORD PTR [esi+0x4]',0x13:'add esp,0x8',0x16:'mov DWORD PTR [eax+0x10c],0x0',0x20:'mov eax,DWORD PTR [esi+0x4]',0x23:'mov DWORD PTR [eax+0x118],0x80',0x2d:'mov ecx,DWORD PTR [esi+0x4]',0x30:'movq xmm0,QWORD PTR ds:0x10222f34',0x38:'pop esi',0x39:'movq QWORD PTR [ecx+0x74],xmm0',0x3e:'mov eax,ds:0x10222f3c',0x43:'mov DWORD PTR [ecx+0x7c],eax',0x46:'ret'}
for base in [0x10023290,0x100232e0]:
 for off,t in spawn.items():at(base+off,t);checks+=1
 rel(base+0xb,0x10119fe0)
first=raw(0x10023290,0x47);second=raw(0x100232e0,0x47)
assert first[:0xc]+first[0x10:]==second[:0xc]+second[0x10:]
rel(0x100235f0,0x10021b80,0xe9);rel(0x10023600,0x10021be0,0xe9)
assert {f['entry']:int(f['end_exclusive'],16)-int(f['start'],16)for f in e['ranges']if f['entry']in ['0x100235f0','0x10023600']}=={'0x100235f0':5,'0x10023600':5}
at(0x1000db80,'xor eax,eax');at(0x1000db82,'ret')
at(0x10119feb,'call DWORD PTR [eax+0xd0]');at(0x10119ff4,'test eax,eax');at(0x10119ff6,'je 0x1011a00d');at(0x1011a017,'call DWORD PTR ds:0x10222fb8');checks+=6
primary_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in primary_ranges)}=={0x1002329b:0x10119fe0,0x100232eb:0x10119fe0}
for ix,(vp,col,ty,name,spawnfn)in enumerate([(0x101aa860,0x101f9464,0x1021cb64,'.?AVCBoatExitSpot@@',0x10023290),(0x101aa740,0x101f9414,0x1021cb48,'.?AVCBoatHideSpot@@',0x100232e0)]):
 assert struct.unpack('<I',raw(vp-4,4))[0]==col and struct.unpack('<5I',raw(col,20))[3]==ty and string(ty+8)==name
 slots={4:0x10017110,8:0x1000e1f0,0x2c:spawnfn,0x30:0x1000df90,0x38:0x10018000,0x3c:0x10017f30,0xd0:0x1000db80}
 assert int(e['vtables'][ix]['address'],16)==vp
 assert {int(f['offset'],16):int(f['target'],16)for f in e['vtables'][ix]['slots']}==slots
 for off,t in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==t
expected_fields=[('origin',8,8,1,0),('angles',7,0x50,1,0),('v_angle',7,0x74,1,0),('solid',10,0x10c,1,0),('effects',10,0x118,1,0),('message',1,0x1d8,1,0),('iuser1',10,0x248,1,0),('iuser2',10,0x24c,1,0),('iuser3',10,0x250,1,0),('iuser4',10,0x254,1,0)]
observed=[]
for f in e['save_tables'][0]['fields']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));observed.append((string(nm),ty,off,n,flags))
 assert observed[-1]==(f['name'],f['type_id'],int(f['offset'],16),f['count'],f['flags'])
assert observed==expected_fields
# Independently parse export directory and resolve names/ordinals, not merely metadata.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0]
erv=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 name=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0])
 if name in ['boat_exit','boat_hide_spot']:
  oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];found[name]=(ob+oi,ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0])
assert found=={'boat_exit':(393,0x100235f0),'boat_hide_spot':(394,0x10023600)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
sh=nt+24+struct.unpack_from('<H',b,nt+20)[0];sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
a=0x10222f34;s=next(q for q in sections if q[2]<=a-ib<q[2]+q[1]);assert s[3]<=a-ib-s[2] and a-ib-s[2]+12<=s[1]
assert e['shared_vector']['pe_zero_fill']is True and e['shared_vector']['runtime_constancy_proved']is False
assert e['shared_vector']['section']['raw_size']==s[3] and int(e['shared_vector']['section']['rva'],16)==s[2]
assert not any(int(q['address'],16)<=a<int(q['address'],16)+len(bytes.fromhex(q['bytes_hex']))for q in e['raw'])
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==6
assert {q['address'][2:]for q in notes}==set(e['primary'])
for q in notes:assert all((R/f).is_file()for f in q['evidence_paths'])
print(f'PASS boat markers: 6 new/8 C/8 ASM/{rows} byte rows; {checks} instruction checkpoints,2 primary direct calls,2 export tail jumps,14 vslots,10 fields; shared vector BSS not immutable')
