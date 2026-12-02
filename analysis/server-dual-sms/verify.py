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
assert e['primary']==['100334f0'] and not e['target_executed']
assert struct.unpack('<8I',raw(0x100337e8,32))==(0x10033618,0x10033618,0x10033557,0x10033577,0x1003359b,0x100335bd,0x100335d8,0x100335f8)
suffixes=[(0x101adb4c,'/txtfiles/phone_messages.txt',29),(0x101adb6c,'/txtfiles/languages/dutch/phone_messages.txt',45),(0x101adb9c,'/txtfiles/languages/french/phone_messages.txt',46),(0x101adbcc,'/txtfiles/languages/german/phone_messages.txt',46),(0x101adbfc,'/txtfiles/languages/norwegian/phone_messages.txt',49),(0x101adc30,'/txtfiles/languages/spanish/phone_messages.txt',47),(0x101adc60,'/txtfiles/languages/swedish/phone_messages.txt',47)]
for a,s,n in suffixes:
 assert raw(a,n)==s.encode()+b'\0',(hex(a),raw(a,n),s)
# Explicit branch/call/ABI anchors, not a claim of runtime or CRT equivalence.
anchors={
0x1003351e:'lea eax,[ebp-0x110]',0x10033524:'push eax',0x10033525:'call DWORD PTR ds:0x102230d4',0x1003352b:'push 0x101a8bbc',0x10033530:'call DWORD PTR ds:0x1022302c',0x10033536:'fstp DWORD PTR [ebp-0x244]',0x1003353c:'cvttss2si eax,DWORD PTR [ebp-0x244]',0x10033547:'cmp eax,0x7',0x1003354a:'ja 0x10033618',0x10033550:'jmp DWORD PTR [eax*4+0x100337e8]',
0x10033568:'mov ecx,0xb',0x1003356d:'mov esi,0x101adb6c',0x10033572:'jmp 0x10033632',0x10033588:'mov ecx,0xb',0x1003358d:'mov esi,0x101adb9c',0x10033594:'movs WORD PTR es:[edi],WORD PTR ds:[esi]',0x10033596:'jmp 0x10033635',0x100335aa:'mov ecx,0xb',0x100335af:'mov esi,0x101adbcc',0x100335b6:'movs WORD PTR es:[edi],WORD PTR ds:[esi]',0x100335b8:'jmp 0x10033635',0x100335cc:'mov ecx,0xc',0x100335d1:'mov esi,0x101adbfc',0x100335d6:'jmp 0x10033632',0x100335e8:'mov ecx,0xb',0x100335ed:'mov esi,0x101adc30',0x100335f4:'movs WORD PTR es:[edi],WORD PTR ds:[esi]',0x100335f6:'jmp 0x10033634',0x10033608:'mov ecx,0xb',0x1003360d:'mov esi,0x101adc60',0x10033614:'movs WORD PTR es:[edi],WORD PTR ds:[esi]',0x10033616:'jmp 0x10033634',0x10033628:'mov ecx,0x7',0x1003362d:'mov esi,0x101adb4c',0x10033632:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',0x10033634:'movs BYTE PTR es:[edi],BYTE PTR ds:[esi]',
0x10033635:'push 0x1',0x10033637:'push 0x40',0x10033639:'push 0x1',0x10033642:'lea ecx,[ebp-0x2fc]',0x10033654:'mov DWORD PTR [ebp-0x214],0xf',0x10033679:'mov ebx,DWORD PTR [ebp+0x8]',0x1003368d:'inc ebx',0x1003368e:'mov DWORD PTR [ebp-0x218],0x1',0x10033699:'mov BYTE PTR [ebp-0x228],bl',0x1003369f:'mov edi,0x1',0x100336a4:'mov BYTE PTR [ebp-0x227],0x0',
0x100336b8:'test BYTE PTR [ecx+eax*1+0xc],0x6',0x100336bd:'jne 0x10033757',0x100336c3:'cmp edi,ebx',0x100336c5:'jne 0x10033730',0x100336c7:'mov esi,DWORD PTR [ebp-0x218]',0x100336cd:'cmp esi,0xfe',0x100336d3:'jbe 0x100336ee',0x100336d5:'push 0x0',0x100336d7:'push 0x0',0x100336d9:'push 0x0',0x100336db:'push 0x0',0x100336dd:'push 0x101adc90',0x100336e2:'push 0x4',0x100336e9:'add esp,0x18',0x100336ec:'jmp 0x10033731',
0x100336ee:'cmp DWORD PTR [ebp-0x214],0x10',0x100336f5:'lea ecx,[ebp-0x228]',0x100336fb:'lea edx,[ebp-0x210]',0x10033701:'cmovae ecx,DWORD PTR [ebp-0x228]',0x10033710:'mov al,BYTE PTR [ecx]',0x10033715:'mov BYTE PTR [edx+ecx*1-0x1],al',0x10033719:'test al,al',0x1003371b:'jne 0x10033710',0x1003371d:'cmp esi,0x100',0x10033723:'jae 0x100337e1',0x10033729:'mov BYTE PTR [ebp+esi*1-0x210],al',0x10033730:'inc edi',0x1003374c:'test BYTE PTR [ecx+eax*1+0xc],0x6',0x10033751:'je 0x100336c3',
0x10033757:'mov eax,ds:0x10223188',0x1003375c:'mov esi,0x1',0x10033761:'cmp DWORD PTR [eax+0x90],esi',0x10033767:'jl 0x1003379f',0x10033779:'test eax,eax',0x1003377b:'je 0x10033791',0x1003377d:'push 0x0',0x1003377f:'push 0x1',0x10033781:'lea ecx,[ebp-0x210]',0x10033787:'push ecx',0x10033788:'push eax',0x1003378e:'add esp,0x10',0x10033791:'mov eax,ds:0x10223188',0x10033796:'inc esi',0x10033797:'cmp esi,DWORD PTR [eax+0x90]',0x1003379d:'jle 0x10033770',
0x1003379f:'mov eax,DWORD PTR [ebp-0x214]',0x100337a5:'cmp eax,0x10',0x100337a8:'jb 0x100337ba',0x100337aa:'inc eax',0x100337ab:'push eax',0x100337ac:'push DWORD PTR [ebp-0x228]',0x100337ba:'lea ecx,[ebp-0x2fc]',0x100337c8:'mov DWORD PTR fs:0x0,ecx',0x100337e0:'ret',
0x1005373e:'mov eax,DWORD PTR [ebp-0x248]',0x10053744:'cmp BYTE PTR [eax+0x1f9],0x0',0x1005374b:'jne 0x1005378f',
0x10119688:'jle 0x101196af',0x1011968f:'cmp ecx,DWORD PTR [eax+0x90]',0x10119695:'jg 0x101196af',0x10119698:'call DWORD PTR ds:0x10223068',0x101196a3:'je 0x101196af',0x101196a5:'cmp DWORD PTR [eax],0x0',0x101196a8:'jne 0x101196af',0x101196aa:'mov eax,DWORD PTR [eax+0x7c]',
0x10119813:'cmp BYTE PTR [ebp+0x14],0x0',0x10119817:'jne 0x10119865',0x1011981f:'je 0x10119893',0x10119825:'call DWORD PTR [eax+0xd4]',0x1011982d:'je 0x10119893',0x10119832:'push DWORD PTR [eax+0x20c]',0x10119838:'push 0x0',0x1011983a:'push DWORD PTR ds:0x10226568',0x10119840:'push 0x8',0x10119842:'call DWORD PTR ds:0x10223000',0x10119848:'push DWORD PTR [ebp+0x10]',0x1011984b:'call DWORD PTR ds:0x10223008',0x10119851:'push DWORD PTR [ebp+0xc]',0x10119854:'call DWORD PTR ds:0x10223020',0x1011985f:'jmp DWORD PTR ds:0x10223004',
0x10117f67:'push DWORD PTR ds:0x1022651c',0x10117f6d:'push 0x2',0x10117f6f:'call DWORD PTR ds:0x10223000',0x10117f75:'push DWORD PTR [ebp+0x8]',0x10117f78:'call DWORD PTR ds:0x10223008',0x10117f7e:'push DWORD PTR [ebp+0xc]',0x10117f81:'call DWORD PTR ds:0x10223020',0x10117f8f:'je 0x10117f9b',0x10117fa0:'je 0x10117fac',0x10117fb1:'je 0x10117fbd',0x10117fc2:'je 0x10117fce',0x10117fcf:'jmp DWORD PTR ds:0x10223004',
}
for a,t in anchors.items():at(a,t)
calls=[(0x10033648,0x1002f8d0),(0x100336ab,0x1002f550),(0x100336e4,0x10117f60),(0x1003373f,0x1002f550),(0x10033771,0x10119680),(0x10033789,0x10119810),(0x100337b2,0x1002f290),(0x100337c0,0x100308f0),(0x100337d8,0x1013dbb3),(0x100337e1,0x1013dd48)]
for a,d in calls:rel(a,d)
body={a:t for a,t in ins.items()if 0x100334f0<=a<0x100337e6}
assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
assert [a for a,t in body.items()if t=='ret']==[0x100337e0]
assert not any('0x1f9' in t for t in body.values())
assert [(a,t)for a,t in body.items()if t.startswith('call DWORD PTR')]==[(0x10033525,'call DWORD PTR ds:0x102230d4'),(0x10033530,'call DWORD PTR ds:0x1022302c')]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Dual SMS: 5 C / 5 ASM / {rows} byte rows; 1 new card; language, line selection, oversize counter bug, unconditional fanout and mobile gate difference')
