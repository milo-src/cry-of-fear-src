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
assert e['primary']==['1003dc60','1003e9f0'] and len(e['source_c'])==5 and len(e['ranges'])==5
for off,d in [(8,0x1011f680),(0x14c,0x1003dc60),(0x198,0x1011f5d0),(0x1a4,0x1003e9f0)]:assert struct.unpack('<I',raw(0x101a7bbc+off,4))[0]==d
for a,x in [(0x101a1e48,.5),(0x101a1e88,1.5)]:assert struct.unpack('<d',raw(a,8))[0]==x
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
anchors={0x1003dc63:'push 0x0',0x1003dc65:'push 0x1',0x1003dc6c:'cmp DWORD PTR [eax+0x248],0x1',0x1003dc73:'jne 0x1003dcd3',0x1003dc75:'push 0x7',0x1003dc77:'call DWORD PTR [edx+0x198]',0x1003dc82:'mov DWORD PTR [esp],0x3f666666',0x1003dc89:'call DWORD PTR [eax+0x8]',0x1003dc8c:'mov DWORD PTR [esi+0x78],0x1003f110',0x1003dc93:'mov BYTE PTR [esi+0x1f8],0x1',0x1003dca3:'addss xmm0,DWORD PTR ds:0x101a1390',0x1003dcb1:'movss DWORD PTR [eax+0x308],xmm0',0x1003dcb9:'movss DWORD PTR [esi+0x1d8],xmm0',0x1003dcc1:'movss DWORD PTR [esi+0x1d0],xmm0',0x1003dcc9:'movss DWORD PTR [esi+0x1cc],xmm0',0x1003dcd3:'push 0x6',0x1003dcee:'addsd xmm0,QWORD PTR ds:0x101a1e48',0x1003dcfa:'movss DWORD PTR [eax+0x308],xmm0',
0x1003ea04:'comiss xmm0,xmm1',0x1003ea07:'ja 0x1003eb00',0x1003ea15:'comiss xmm0,xmm1',0x1003ea18:'ja 0x1003eb00',0x1003ea1e:'cmp DWORD PTR [esi+0x128],0x0',0x1003ea2b:'cmp DWORD PTR [esi+0x140],0x0',0x1003ea3d:'cmp DWORD PTR [eax+0x248],0x0',0x1003ea44:'jle 0x1003eaae',0x1003ea4a:'push 0x7',0x1003ea4c:'call DWORD PTR [edx+0x198]',0x1003ea57:'mov DWORD PTR [esp],0x3f666666',0x1003ea5e:'call DWORD PTR [eax+0x8]',0x1003ea61:'mov DWORD PTR [esi+0x78],0x1003f110',0x1003ea7a:'mov BYTE PTR [esi+0x1f8],0x1',0x1003ea81:'addsd xmm0,QWORD PTR ds:0x101a1e88',0x1003ea8d:'movss DWORD PTR [esi+0x1d8],xmm0',0x1003ea95:'movss DWORD PTR [esi+0x1d0],xmm0',0x1003ea9d:'movss DWORD PTR [esi+0x1cc],xmm0',0x1003eaa5:'and DWORD PTR [eax+0x5d0],0xffffffef',0x1003eaaf:'mov DWORD PTR [esp],0x3f5c28f6',0x1003eab6:'call DWORD PTR [edx+0x8]',0x1003eac1:'push 0x3',0x1003eac3:'mov DWORD PTR [esi+0x78],0x1003dd10',0x1003eaca:'call DWORD PTR [eax+0x198]',0x1003eadc:'addsd xmm0,QWORD PTR ds:0x101a1e88',0x1003eb01:'ret',0x1003ee99:'movss xmm1,DWORD PTR [edx+0x168]'}
for a,t in anchors.items():at(a,t)
for lo,hi in [(0x1003dc60,0x1003dd03),(0x1003e9f0,0x1003eb02)]:
 body=[t for a,t in ins.items()if lo<=a<hi]
 assert not any(t.startswith('call 0x')for t in body)
 assert not any(x in t for t in body for x in ['+0x2540]','+0x1d4]'])
assert not any('+0x308]'in t for a,t in ins.items()if 0x1003e9f0<=a<0x1003eb02)
assert [(x['name'],x['offset'])for x in e['field_correction']]==[('health','0x164'),('frags','0x168')]
for f in e['field_correction']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record'],16),16));assert off==int(f['offset'],16)and ty==0 and n==1 and flags==0
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
# Separate module mapping, no confusion between identically based server/client images.
cr,ci,crows=module(e['client_support'],'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
assert cr(0x1004d1d8+50,1)==b'\x0a' and struct.unpack('<I',cr(0x1004d194+40,4))[0]==0x1004cfc2
for a,t in {0x1004c713:'mov ecx,DWORD PTR [ebx+0x4]',0x1004c716:'add ecx,0xffffec77',0x1004c71c:'cmp ecx,0x5d',0x1004c71f:'ja 0x1004d17e',0x1004c725:'movzx ecx,BYTE PTR [ecx+0x1004d1d8]',0x1004c72c:'jmp DWORD PTR [ecx*4+0x1004d194]',0x1004cfc2:'cvttss2si eax,DWORD PTR [edi+0xb74]',0x1004cfcb:'cvttss2si eax,DWORD PTR [edi+0xb70]',0x1004cfd4:'cvttss2si eax,DWORD PTR [edi+0xb6c]',0x1004cfdd:'lea eax,[ebp-0x44]',0x1004cfe0:'push 0x10149770',0x1004cfe6:'call 0x1000c900',0x1004cfef:'call DWORD PTR ds:0x101b2654',0x1004cff5:'add esp,0x18',0x1004d008:'ret'}.items():assert ci[a]==t,(hex(a),ci.get(a),t)
assert cr(0x10149770,20)==b'throwflare %i %i %i\0'
case=[t for a,t in ci.items()if 0x1004cfc2<=a<0x1004d009];assert not any(t.startswith(('j','cmp','test'))for t in case)
# Native model records, independently decoded from source bytes and pinned SDK layouts.
asset=e['model_asset'];mb=Path(asset['path']).read_bytes();assert hashlib.sha256(mb).hexdigest()==asset['sha256'] and len(mb)==asset['size']
assert mb[:244].hex()==asset['header_hex'] and mb[:8]==b'IDST\x0a\0\0\0'
header=(R/'external/hlsdk-portable/engine/studio.h').read_text(encoding='utf8');header=re.sub(r'/\*.*?\*/|//[^\n]*','',header,flags=re.S)
def layout(name):
 body=re.search(r'typedef\s+struct\s*\{([^{}]*)\}\s*'+name+r'\s*;',header,re.S)[1];offset=0;fields={}
 for decl in body.split(';'):
  if not decl.strip():continue
  m=re.fullmatch(r'(int|float|char|vec3_t)\s+(\w+)(?:\[(\d+)\])?',decl.strip());assert m,decl
  ty,n,c=m.groups();align=1 if ty=='char' else 4;offset=(offset+align-1)//align*align;fields[n]=offset;offset+=dict(int=4,float=4,char=1,vec3_t=12)[ty]*int(c or 1)
 return (offset+3)//4*4,fields
hs,h=layout('studiohdr_t');ss,s=layout('mstudioseqdesc_t');assert hs==244 and ss==176 and h['numseq']==164 and h['seqindex']==168 and s['eventindex']==52
n,idx=struct.unpack_from('<ii',mb,164);assert n==asset['sequence_count']==len(asset['sequences'])==32
events=[]
for q in asset['sequences']:
 off=idx+q['index']*ss;assert off==q['offset']and mb[off:off+ss].hex()==q['record_hex']
 assert mb[off:off+32].split(b'\0')[0].decode()==q['name'];assert struct.unpack_from('<f',mb,off+32)[0]==q['fps'];ne,ei,nf=struct.unpack_from('<iii',mb,off+48);assert nf==q['frames']and ne==len(q['events'])
 for j,ev in enumerate(q['events']):
  eo=ei+j*76;assert eo==ev['offset']and mb[eo:eo+76].hex()==ev['record_hex'];assert struct.unpack_from('<iii',mb,eo)==(ev['frame'],ev['event'],ev['type'])
  assert mb[eo+12:eo+76].split(b'\0')[0].decode()==ev['options'];events.append((q['index'],ev['frame'],ev['event'],ev['type'],ev['options']))
assert events==[(3,11,5050,0,'1'),(7,15,5051,0,'1'),(8,15,5051,0,'1')]
for ix in [7,8]:q=asset['sequences'][ix];assert q['fps']==30. and q['frames']==25
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {(q['module'],q['address'])for q in cards}=={('server','0x1003dc60'),('server','0x1003e9f0'),('server','0x1003ee20'),('client','0x1004c6c0')}
for module,addr,name in [('client','0x1004c6c0','prior-client-review.txt'),('server','0x1003ee20','prior-spawn-review.txt')]:
 old=(P/name).read_text(encoding='utf8');card=next(q for q in cards if q['module']==module and q['address']==addr)
 assert set(re.findall(r'^  Основание: (.+)$',old,re.M))<=set(card['evidence_paths'])
print(f'PASS flare animation bridge: 5 server C / 5 ASM / {rows} rows; 1 client C / 3 ASM / {crows} rows; 32 model sequences, 3 events; 2 new + 2 refined, native frags correction')
