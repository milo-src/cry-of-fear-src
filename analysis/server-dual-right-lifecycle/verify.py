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
assert e['primary']=='10038d60 10038e60 10038e70 10038eb0 10038f90'.split() and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==8
assert e['exports']==[]
assert struct.unpack('<I',raw(0x102118c0,4))[0]==0x101a5f74
for off,dest in [(0x14,0x10017210),(0x2c,0x10038f90),(0x30,0x10038e60),(0x38,0x10038eb0),(0x3c,0x10038e70)]:
 assert struct.unpack('<I',raw(0x101a5f74+off,4))[0]==dest
for slot in e['vtables'][0]['slots']:
 assert struct.unpack('<I',raw(0x101a5f74+int(slot['offset'],16),4))[0]==int(slot['target'],16)
expected=[
 (0xf0,15,'m_flNextIdleTime'),(0xf4,15,'m_flPrimaryAttackDelay'),(0xf8,15,'m_flSecondaryAttackDelay'),
 (0x128,1,'m_sModel'),(0x12c,10,'m_iIdleAnimation'),(0x10c,12,'m_bShotLooping'),
 (0x104,17,'shoot_loop_sound'),(0x108,17,'shoot_loop_sound_end'),(0x110,10,'m_iSprintState'),
 (0xe0,10,'dualbody'),(0x118,10,'m_iThinkState'),(0x11c,15,'m_flThinkDecay'),(0x114,10,'m_iWeaponMode'),
 (0x130,10,'m_iIdleAnimation2'),(0x120,15,'m_fIdleAnimation1Time'),(0x124,15,'m_fIdleAnimation2Time'),
 (0xe4,10,'m_iID'),(0xec,15,'m_fEmptyClickTime')]
assert [(int(f['offset'],16),f['type_id'],f['name'])for f in e['save_tables'][0]['fields']]==expected
sizes=struct.unpack('<18I',raw(0x1021b140,72));coverage=set()
for table,n in zip(e['save_tables'],[18,22]):
 assert len(table['fields'])==n
 for i,f in enumerate(table['fields']):
  a=int(table['address'],16)+16*i;ty,nm,off,count,flags=struct.unpack('<IIIhH',raw(a,16))
  assert (ty,off,count,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
  assert count==1 and flags==0
  coverage.update(range(off,off+sizes[ty]*count))
assert all(sizes[ty]==4 for _,ty,_ in expected)
assert not coverage.intersection(set(range(0xe8,0xec))|set(range(0xfc,0x104)))
for index,off,name in [(27,0x10c,'solid'),(28,0x108,'movetype')]:
 ty,nm,dest,count,flags=struct.unpack('<IIIhH',raw(0x1021aae0+16*index,16))
 assert (ty,dest,count,flags)==(10,off,1,0) and raw(nm,len(name)+1)==name.encode()+b'\0'
assert raw(0x101ae218,17)==b'CDualWeaponRight\0'
assert raw(0x10038e60,3)==b'\xc2\x00\x00'
anchors={
 0x10038d64:'mov esi,DWORD PTR [ebp+0x8]',0x10038d6c:'jne 0x10038d81',0x10038d6e:'call DWORD PTR ds:0x10222f9c',
 0x10038d76:'je 0x10038d7e',0x10038d78:'lea esi,[eax+0x80]',0x10038d81:'mov ecx,DWORD PTR [esi+0x20c]',
 0x10038d89:'je 0x10038d92',0x10038d8b:'mov eax,DWORD PTR [ecx+0x7c]',0x10038d90:'jne 0x10038db9',
 0x10038d92:'push 0x134',0x10038d97:'push ecx',0x10038d98:'call DWORD PTR ds:0x10223044',
 0x10038d9e:'add esp,0x8',0x10038da6:'je 0x10038db4',0x10038da8:'mov DWORD PTR [eax],0x101a5f74',
 0x10038dae:'mov DWORD PTR [eax+0x4],esi',0x10038db3:'ret',0x10038db4:'xor eax,eax',0x10038db6:'mov DWORD PTR [eax+0x4],esi',0x10038dbb:'ret',
 0x10038e74:'push DWORD PTR [ebp+0x8]',0x10038e77:'mov esi,ecx',0x10038e7e:'test eax,eax',0x10038e80:'jne 0x10038e87',0x10038e84:'ret 0x4',
 0x10038e87:'mov ecx,DWORD PTR [ebp+0x8]',0x10038e8a:'push 0x12',0x10038e8c:'push 0x10212128',0x10038e91:'push esi',0x10038e92:'push 0x101ae218',0x10038e9e:'ret 0x4',
 0x10038eb5:'mov edi,DWORD PTR [ebp+0x8]',0x10038eb8:'mov esi,ecx',0x10038eba:'push edi',0x10038ec0:'test eax,eax',0x10038ec2:'jne 0x10038eca',0x10038ec7:'ret 0x4',
 0x10038eca:'mov ecx,DWORD PTR [esi+0x4]',0x10038ecd:'mov eax,ds:0x10223188',0x10038ed2:'push 0x12',0x10038ed4:'push 0x10212128',0x10038ed9:'mov edx,DWORD PTR [ecx+0x1d0]',
 0x10038edf:'mov eax,DWORD PTR [eax+0x98]',0x10038ee5:'push esi',0x10038ee6:'push 0x101ae218',0x10038eed:'je 0x10038eff',0x10038eef:'add eax,edx',
 0x10038ef1:'mov ecx,edi',0x10038ef3:'push eax',0x10038efc:'ret 0x4',0x10038eff:'add eax,DWORD PTR [ecx]',0x10038f01:'mov ecx,edi',0x10038f03:'push eax',0x10038f0c:'ret 0x4',
 0x10038f95:'call DWORD PTR [eax+0x30]',0x10038f98:'mov eax,DWORD PTR [esi+0x4]',0x10038f9b:'mov DWORD PTR [eax+0x10c],0x0',0x10038fa5:'mov eax,DWORD PTR [esi+0x4]',0x10038fa9:'mov DWORD PTR [eax+0x108],0x0',0x10038fb3:'ret',
 0x10018009:'call DWORD PTR [eax+0x14]',0x10018020:'je 0x10018067',0x10018068:'xor eax,eax',
 0x10017f4e:'je 0x10017f67',0x10017f53:'push 0x16',0x10017f55:'push 0x10211760',0x10017ff1:'mov eax,esi',
 0x10017229:'subss xmm0,xmm1',0x1001722d:'addss xmm0,DWORD PTR [ecx+0x58]',0x10017232:'movss DWORD PTR [ecx+0x58],xmm0',0x1001723d:'mov DWORD PTR [ecx+0x5c],eax',
}
for a,t in anchors.items():at(a,t)
calls=[(0x10038e79,0x10017f30),(0x10038e97,0x10117010),(0x10038ebb,0x10018000),(0x10038ef4,0x1011adc0),(0x10038f04,0x1011adc0)]
for a,d in calls:rel(a,d)
for entry in e['primary']:
 q=next(q for q in e['ranges']if q['entry']=='0x'+entry);lo,hi=int(q['start'],16),int(q['end_exclusive'],16)
 assert [(a,int(t[5:],16))for a,t in ins.items()if lo<=a<hi and t.startswith('call 0x')]==[(a,d)for a,d in calls if lo<=a<hi]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==5 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS right lifecycle: 8 C / 8 ASM / {rows} byte rows; 5 new cards, vtable, 18 right + 22 base descriptors, factory failure, ABI/return flow and Spawn')
