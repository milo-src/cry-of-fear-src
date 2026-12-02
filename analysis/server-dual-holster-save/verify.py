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
assert e['primary']=='10032b30 1011ea20 1011f1a0 10018d30'.split() and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==9
for off,dest in [(8,0x1011f680),(0x38,0x1011f1a0),(0x3c,0x1011ea20),(0x148,0x10018d30),(0x14c,0x10032b30),(0x198,0x1011f5d0)]:
 assert struct.unpack('<I',raw(0x101ad704+off,4))[0]==dest
assert raw(0x10018d30,6)==bytes.fromhex('b8 01 00 00 00 c3')
assert raw(0x101e67f4,12)==b'CDualWeapon\0'
expected=[(0x208,1,'m_sLeftHandWeaponModel'),(0x20c,0,'m_ShotDelayL'),(0x210,10,'m_iDamageL'),(0x214,0,'m_ShotDelayR'),(0x218,10,'m_iDamageR'),(0x200,10,'m_iRightWeaponID'),(0x204,10,'m_iLeftWeaponID')]
assert [(int(f['offset'],16),f['type_id'],f['name'])for f in e['save_tables'][0]['fields']]==expected
coverage=set()
for table,n in zip(e['save_tables'],[7,27]):
 assert len(table['fields'])==n
 for i,f in enumerate(table['fields']):
  a=int(table['address'],16)+16*i;ty,nm,off,count,flags=struct.unpack('<IIIhH',raw(a,16))
  assert (ty,off,count,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
  assert count==1 and flags==0
  coverage.update(range(off,off+(12 if ty==7 else 4)))
assert not coverage.intersection(set(range(0x1f8,0x200))|set(range(0x21c,0x220)))
for a,x in [(0x101a1e48,.5),(0x101a1e78,1),(0x101a1e88,1.5)]:assert struct.unpack('<d',raw(a,8))[0]==x
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1
def mapping(table,n,remap):
 targets=struct.unpack('<'+str(n)+'I',raw(table,4*n));return [targets[x]for x in raw(remap,21)]
aux={1:0x10032b4e,2:0x10032b75,3:0x10032b52,6:0x10032b6d,7:0x10032b52,10:0x10032b71,12:0x10032b4e,16:0x10032b95,19:0x10032b69,21:0x10032b4e}
main={1:0x10032bc5,2:0x10032d2e,3:0x10032bd0,6:0x10032c0a,7:0x10032bd0,10:0x10032d26,12:0x10032bc5,13:0x10032c15,16:0x10032d4f,19:0x10032bff,21:0x10032bc5}
assert mapping(0x10032da4,8,0x10032dc4)==[aux.get(i,0x10032ba7)for i in range(1,22)]
assert mapping(0x10032ddc,9,0x10032e00)==[main.get(i,0x10032d5f)for i in range(1,22)]
anchors={
0x10032b34:'mov eax,DWORD PTR [esi+0x204]',0x10032b3e:'ja 0x10032ba7',0x10032b4e:'push 0x2',0x10032b58:'mov eax,DWORD PTR [ecx+0x5dc]',0x10032b5e:'neg eax',0x10032b60:'sbb eax,eax',0x10032b62:'add eax,0x9',
0x10032b69:'push 0x3',0x10032b6d:'push 0x7',0x10032b71:'push 0x4',0x10032b7b:'mov eax,DWORD PTR [ecx+0x1e98]',0x10032b84:'je 0x10032b90',0x10032b89:'jne 0x10032ba7',0x10032b8b:'push 0x9',0x10032b90:'push 0x3',0x10032b95:'push 0x12',0x10032b9d:'mov ecx,0x102118c0',
0x10032ba7:'mov eax,DWORD PTR [esi+0x200]',0x10032bb1:'ja 0x10032d5f',0x10032bc5:'push 0x0',0x10032bc7:'push 0x1',0x10032bc9:'push 0x2',0x10032bde:'mov eax,DWORD PTR [esi+0x160]',0x10032be4:'cmp DWORD PTR [eax+0x5e0],0x0',0x10032beb:'je 0x10032bf6',0x10032bed:'push 0x8',0x10032bf6:'push 0x9',0x10032c03:'push 0x3',0x10032c0e:'push 0x7',
0x10032c15:'mov ecx,DWORD PTR [esi+0x160]',0x10032c1b:'push 0xd',0x10032c2e:'je 0x10032cb8',0x10032c37:'cmp DWORD PTR [eax+0x248],0x1',0x10032c3e:'jne 0x10032caf',0x10032c48:'push 0x8',0x10032c4a:'call DWORD PTR [eax+0x198]',0x10032c55:'mov DWORD PTR [esp],0x3f666666',0x10032c5c:'call DWORD PTR [eax+0x8]',0x10032c67:'mov DWORD PTR [esi+0x78],0x10036100',0x10032c6e:'mov BYTE PTR [edi+0x1f8],0x1',0x10032c7e:'addss xmm0,DWORD PTR ds:0x101a1390',0x10032c8c:'movss DWORD PTR [eax+0x308],xmm0',0x10032c94:'movss DWORD PTR [esi+0x1d8],xmm0',0x10032c9c:'movss DWORD PTR [esi+0x1d0],xmm0',0x10032ca4:'movss DWORD PTR [esi+0x1cc],xmm0',
0x10032cac:'mov eax,DWORD PTR [edi+0x4]',0x10032caf:'cmp DWORD PTR [eax+0x248],0x0',0x10032cb6:'jne 0x10032cf6',0x10032cc0:'push 0x6',0x10032cc2:'call DWORD PTR [eax+0x198]',0x10032ce2:'addsd xmm0,xmm1',0x10032cea:'movss DWORD PTR [eax+0x308],xmm0',0x10032cf4:'je 0x10032d5f',0x10032cf6:'mov eax,DWORD PTR [edi+0x4]',0x10032cf9:'cmp DWORD PTR [eax+0x248],0x2',0x10032d00:'jne 0x10032d5f',0x10032d14:'addsd xmm0,xmm1',0x10032d1c:'movss DWORD PTR [eax+0x308],xmm0',
0x10032d2a:'push 0x4',0x10032d34:'mov eax,DWORD PTR [eax+0x1e98]',0x10032d3d:'je 0x10032bff',0x10032d43:'sub eax,0x1',0x10032d46:'jne 0x10032d5f',0x10032d48:'push eax',0x10032d49:'push 0x1',0x10032d4b:'push 0x9',0x10032d53:'push 0x12',0x10032d59:'call DWORD PTR [eax+0x198]',
0x10032d5f:'mov eax,ds:0x10223188',0x10032d65:'movss xmm0,DWORD PTR [eax]',0x10032d6c:'addsd xmm0,QWORD PTR ds:0x101a1e88',0x10032d78:'movss DWORD PTR ds:0x102119b0,xmm0',0x10032d80:'movss xmm0,DWORD PTR [eax]',0x10032d84:'mov eax,DWORD PTR [esi+0x160]',0x10032d8e:'addsd xmm0,QWORD PTR ds:0x101a1e78',0x10032d9a:'movss DWORD PTR [eax+0x308],xmm0',0x10032da2:'ret',
0x1011ea24:'push DWORD PTR [ebp+0x8]',0x1011ea27:'mov esi,ecx',0x1011ea2e:'test eax,eax',0x1011ea30:'jne 0x1011ea37',0x1011ea34:'ret 0x4',0x1011ea37:'mov ecx,DWORD PTR [ebp+0x8]',0x1011ea3a:'push 0x7',0x1011ea3c:'push 0x1021b610',0x1011ea41:'push esi',0x1011ea42:'push 0x101e67f4',0x1011ea4e:'ret 0x4',
0x1011f1a5:'mov edi,DWORD PTR [ebp+0x8]',0x1011f1a8:'mov esi,ecx',0x1011f1aa:'push edi',0x1011f1b0:'test eax,eax',0x1011f1b2:'jne 0x1011f1ba',0x1011f1b7:'ret 0x4',0x1011f1c2:'push 0x7',0x1011f1c4:'push 0x1021b610',0x1011f1c9:'mov edx,DWORD PTR [ecx+0x1d0]',0x1011f1cf:'mov eax,DWORD PTR [eax+0x98]',0x1011f1d5:'push esi',0x1011f1d6:'push 0x101e67f4',0x1011f1dd:'je 0x1011f1ef',0x1011f1df:'add eax,edx',0x1011f1e1:'mov ecx,edi',0x1011f1e3:'push eax',0x1011f1ec:'ret 0x4',0x1011f1ef:'add eax,DWORD PTR [ecx]',0x1011f1f1:'mov ecx,edi',0x1011f1f3:'push eax',0x1011f1fc:'ret 0x4',
0x1011f68b:'fadd DWORD PTR [ebp+0x8]',0x1011f691:'fstp DWORD PTR [ebp+0x8]',0x1011f699:'movss DWORD PTR [esi+0x58],xmm0',0x1011f69e:'movss DWORD PTR [eax+0x104],xmm0',0x1011f6a8:'ret 0x4',0x1011f632:'ret 0xc',
}
for a,t in anchors.items():at(a,t)
calls=[(0x10032ba2,0x10038f10),(0x10032c1d,0x100e0310),(0x1011ea29,0x1011e7a0),(0x1011ea47,0x10117010),(0x1011f1ab,0x1011ede0),(0x1011f1e4,0x1011adc0),(0x1011f1f4,0x1011adc0)]
for a,d in calls:rel(a,d)
for entry in e['primary']:
 q=next(q for q in e['ranges']if q['entry']=='0x'+entry);lo,hi=int(q['start'],16),int(q['end_exclusive'],16)
 assert [(a,int(t[5:],16))for a,t in ins.items()if lo<=a<hi and t.startswith('call 0x')]==[(a,d)for a,d in calls if lo<=a<hi]
holster={a:t for a,t in ins.items()if 0x10032b30<=a<0x10032da3}
assert [a for a,t in holster.items()if t.startswith('ret')]==[0x10032da2]
assert not any(f'0x{x:x}'in t for t in holster.values()for x in [0x102119d8,0x102119dc,0x102119d0,0x102119a8,0x102119cc])
assert [a for a,t in holster.items()if 'DWORD PTR [esi+0x78]'in t]==[0x10032c67]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==4 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS dual holster/save: 9 C / 9 ASM / {rows} byte rows; 4 new cards, two ID switches, flare scheduler and final overwrite, 7+27 descriptors, wrapper ABI/returns')
