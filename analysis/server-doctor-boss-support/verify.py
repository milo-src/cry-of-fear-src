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
assert e['primary']=='1002c950 1002d520 1002d530 1002d690 1002d760 1002d770 1002e7a0 1002ed50'.split()
assert len(e['source_c'])==len(e['ranges'])==11 and e['target_executed'] is False
assert e['exports']==[dict(name='monster_doctorboss',entry='0x1002ed50',ordinal=684)]
# Independently decode the actual PE EAT, rather than trusting its saved description.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
export_rva=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+export_rva,40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0]
 name=bytearray();a=0x10000000+nr
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name==b'monster_doctorboss':
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0]
  found.append((ob+oi,0x10000000+struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]))
assert found==[(684,0x1002ed50)]
assert struct.unpack('<I',raw(0x101acc60,4))[0]==0x101f9930
assert struct.unpack('<5I',raw(0x101f9930,20))[:4]==(0,0,0,0x1021cd00)
assert raw(0x1021cd08,18)==b'.?AVCDoctorBoss@@\0'
for off,d in [(0x30,0x1002e7a0),(0x34,0x1002d760),(0x64,0x1002eb40),(0x6c,0x1002d770),(0x11c,0x1002d520)]:assert struct.unpack('<I',raw(0x101acc64+off,4))[0]==d
rel(0x1002ed50,0x1002c950,0xe9)
for a,d in [(0x1002d524,0x100bf310),(0x1002d764,0x100bf970)]:
 assert raw(a-4,4)==bytes.fromhex('558bec5d');rel(a,d,0xe9)
anchors={
0x1002c95e:'call DWORD PTR ds:0x10222f9c',0x1002c966:'je 0x1002c96e',0x1002c968:'lea esi,[eax+0x80]',0x1002c971:'mov ecx,DWORD PTR [esi+0x20c]',0x1002c97b:'mov eax,DWORD PTR [ecx+0x7c]',0x1002c980:'jne 0x1002c9a9',0x1002c982:'push 0x3a8',0x1002c988:'call DWORD PTR ds:0x10223044',0x1002c996:'je 0x1002c9a4',0x1002c998:'mov DWORD PTR [eax],0x101acc64',0x1002c99e:'mov DWORD PTR [eax+0x4],esi',0x1002c9a4:'xor eax,eax',0x1002c9a6:'mov DWORD PTR [eax+0x4],esi',
0x1002d53f:'comiss xmm0,DWORD PTR [edx+0x264]',0x1002d546:'jbe 0x1002d66f',0x1002d54c:'push 0x7',0x1002d54e:'push 0x1',0x1002d550:'call DWORD PTR ds:0x102230b0',0x1002d556:'dec eax',0x1002d55a:'cmp eax,0x6',0x1002d55d:'ja 0x1002d64c',0x1002d563:'jmp DWORD PTR [eax*4+0x1002d674]',0x1002d63c:'push 0x2',0x1002d63e:'push DWORD PTR [eax+0x20c]',0x1002d64c:'mov eax,ds:0x10223188',0x1002d651:'movss xmm0,DWORD PTR [eax]',0x1002d655:'mov eax,DWORD PTR [esi+0x4]',0x1002d658:'cvtps2pd xmm0,xmm0',0x1002d65b:'addsd xmm0,QWORD PTR ds:0x101a1e48',0x1002d663:'cvtpd2ps xmm0,xmm0',0x1002d667:'movss DWORD PTR [eax+0x264],xmm0',
0x1002d699:'mov edi,DWORD PTR [esi+0x214]',0x1002d74c:'xor ecx,ecx',0x1002d74e:'mov edx,0x8',0x1002d753:'cmp edi,eax',0x1002d756:'cmove ecx,edx',0x1002d759:'mov eax,ecx',
0x1002d776:'mov BYTE PTR [esi+0x36c],0x1',0x1002d77d:'cmp DWORD PTR [eax+0x1cc],0x0',0x1002d784:'je 0x1002d7d4',0x1002d798:'test edi,edi',0x1002d79a:'je 0x1002d7d3',0x1002d7a0:'call DWORD PTR [edx+0xd0]',0x1002d7a8:'je 0x1002d7d3',0x1002d7aa:'mov eax,DWORD PTR [esi+0x4]',0x1002d7ae:'mov DWORD PTR [esp],0x0',0x1002d7b5:'push 0x3',0x1002d7b7:'mov ecx,DWORD PTR [eax+0x1cc]',0x1002d7c2:'push edi',0x1002d7c3:'push edi',0x1002d7c4:'add ecx,DWORD PTR [eax+0x98]',0x1002d7cA:'push ecx',0x1002d7d4:'push esi',0x1002d7de:'ret 0x8',
0x1002e7a6:'mov ecx,DWORD PTR [eax+0xb8]',0x1002e7ae:'je 0x1002e7bf',0x1002e7b5:'mov eax,DWORD PTR [eax+0x98]',0x1002e7bb:'add eax,ecx',0x1002e7bf:'mov eax,0x101ad054',0x1002e7d9:'mov DWORD PTR [esi+0x38c],eax',0x1002e83e:'add esp,0x30',0x1002e842:'ret',0x10116a34:'jmp DWORD PTR ds:0x10222f4c'}
for a,t in anchors.items():at(a,t)
rel(0x1002d644,0x100fc9f0)
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==0.5
jt=struct.unpack('<7I',raw(0x1002d674,28))
assert jt==(0x1002d56a,0x1002d58a,0x1002d5aa,0x1002d5c7,0x1002d5e4,0x1002d601,0x1002d61e)
for start in jt:
 at(start,'push 0x64');at(start+2,'push 0x0');at(start+4,'sub esp,0x8')
 at(start+7,'mov DWORD PTR [esp+0x4],0x3f4ccccd');at(start+15,'mov DWORD PTR [esp],0x3f800000')
labels={q['value']:int(q['address'],16)for q in e['literals']}
for i,start in enumerate(jt,1):at(start+22,'push '+hex(labels[f'doc_ai/ouch{i}.wav']))
for i,(push,call) in enumerate([(0x1002d694,0x1002d69f),(0x1002d6b0,0x1002d6b7),(0x1002d6c8,0x1002d6cf),(0x1002d6e0,0x1002d6e7),(0x1002d6f8,0x1002d6ff),(0x1002d710,0x1002d717),(0x1002d728,0x1002d72f),(0x1002d740,0x1002d747)]):
 name=f'box{i%4+1}'+('shoot'if i<4 else 'getup');at(push,'push '+hex(labels[name]));rel(call,0x1002cf50)
 if i<7:at(call+5,'cmp edi,eax');at(call+10,'mov eax,'+hex(i+1))
for a,d in [(0x1002d78e,0x10118460),(0x1002d7cb,0x10101ff0),(0x1002d7d5,0x10119900),(0x1002e7c5,0x10116990),(0x1002e7cf,0x10116990),(0x1002eb46,0x1002d690),(0x1002eb52,0x1002d530),(0x1002ec02,0x1002d530)]:rel(a,d)
sound_calls=[0x1002e7df,0x1002e7e9,0x1002e7f3,0x1002e7fd,0x1002e807,0x1002e811,0x1002e81b,0x1002e825,0x1002e82f,0x1002e839]
names=[f'doc_ai/ouch{i}.wav'for i in range(1,8)]+['doc_ai/p345_reload.wav','doc_ai/revolver_reload.wav','weapons/explode5.wav']
for i,(a,name)in enumerate(zip(sound_calls,names)):
 rel(a,0x10116a30);at(a-(11 if i==0 else 5),'push '+hex(labels[name]))
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary'])
assert all(q['subsystem']=='monsters'for q in cards)
print(f'PASS DoctorBoss support: 8 primary / 11 C / 11 ASM / {rows} byte rows; PE export/factory/RTTI/vslots, pain switch, activity snapshot, target/removal ABI, resource order; main AI/damage policy remains open')
