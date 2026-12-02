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
assert e['primary']=='10031020 100358c0 10035d60 10034460'.split() and not e['target_executed']
for off,dest in [(0x2c,0x10035d60),(0x30,0x10034460),(0x144,0x10031020)]:assert struct.unpack('<I',raw(0x101ad704+off,4))[0]==dest
for a,x in [(0x101a1e78,1),(0x101ae0b0,.83),(0x101a1e48,.5),(0x101a1e58,.7),(0x101ab018,6.9)]:assert struct.unpack('<d',raw(a,8))[0]==x
def mapping(table,n,indices,count):
 t=struct.unpack('<'+str(n)+'I',raw(table,n*4));return [t[i]for i in raw(indices,count)]
expected_right={1:0x100310e2,2:0x1003125d,3:0x10031154,6:0x100311b9,7:0x10031154,10:0x10031242,12:0x10031334,13:0x100311d4,16:0x1003113c,19:0x10031196,21:0x10031196}
assert mapping(0x1003174c,10,0x10031774,21)==[expected_right.get(i,0x10031395)for i in range(1,22)]
expected_main={2:0x10031718,3:0x100316d5,7:0x100316d5,10:0x1003170b,12:0x100316f1,13:0x100313d6,16:0x100316b1,19:0x100316f1,21:0x100316f1}
assert mapping(0x1003178c,8,0x100317ac,20)==[expected_main.get(i,0x100316fe)for i in range(2,22)]
sentinel={1,2,5,6,10,12,13,16}
first={3:0x100358dc,7:0x10035938,14:0x10035a55,19:0x100359f8,21:0x10035998}
second={3:0x10035ae3,7:0x10035b48,14:0x10035c05,19:0x10035ba8,21:0x10035b48}
assert list(struct.unpack('<21I',raw(0x10035cc4,84)))==[first.get(i,0x10035ab5 if i in sentinel else 0x10035ac5)for i in range(1,22)]
assert mapping(0x10035d18,6,0x10035d30,21)==[second.get(i,0x10035c65 if i in sentinel else 0x10035c75)for i in range(1,22)]
# Every unrolled inventory loop: original item traversal, returned weapon match, no early hit exit.
for index,base in enumerate([0x100358f0,0x10035950,0x100359b0,0x10035a10,0x10035a70,0x10035b00,0x10035b60,0x10035bc0,0x10035c20]):
 wid,ammo=(0x204,0x5dc)if index<5 else(0x200,0x5e0)
 for off,t in {0:'mov eax,DWORD PTR [edi]',2:'mov ecx,edi',4:'call DWORD PTR [eax+0x174]',10:'test eax,eax',12:'je '+hex(base+0x2e),14:'mov ecx,DWORD PTR [eax+0x168]',20:f'cmp ecx,DWORD PTR [esi+{wid:#x}]',26:'jne '+hex(base+0x2e),28:'mov ecx,DWORD PTR [esi+0x160]',34:'mov eax,DWORD PTR [eax+0x1e4]',40:f'mov DWORD PTR [ecx+{ammo:#x}],eax',46:'mov edi,DWORD PTR [edi+0x164]',52:'test edi,edi',54:'jne '+hex(base),56:'add ebx,0x4',59:'cmp ebx,0x252c'}.items():at(base+off,t)
anchors={
0x10035d65:'mov edx,0x101adcb8',0x10035d6d:'sub edx,DWORD PTR [eax+0x98]',0x10035d76:'mov DWORD PTR [eax],edx',0x10035d7a:'call DWORD PTR [eax+0x30]',0x10035d80:'push 0x101a9af4',0x10035d8b:'call DWORD PTR ds:0x10222f50',0x10035d91:'mov DWORD PTR [esi+0x168],0xf',0x10035d9e:'mov BYTE PTR [esi+0x107],0x1',0x10035daa:'mov BYTE PTR [esi+0x13c],0x1',0x10035dbc:'mov DWORD PTR [esi+0x10c],ecx',0x10035dc5:'mov DWORD PTR [esi+0x1f8],0x0',0x10035dcf:'mov eax,DWORD PTR [ecx+0x248]',0x10035dd5:'mov DWORD PTR [esi+0x204],eax',0x10035ddb:'mov eax,DWORD PTR [ecx+0x24c]',0x10035de3:'mov DWORD PTR [esi+0x200],eax',
0x10034461:'push 0x101ab528',0x1003446d:'add esp,0x4',0x10034470:'mov DWORD PTR [esi+0x21c],eax',0x10034477:'ret',0x101169a8:'call DWORD PTR ds:0x102230c4',0x101169b6:'call DWORD PTR ds:0x102230c8',0x101169bd:'call DWORD PTR ds:0x10222f48',
0x10031023:'cmp DWORD PTR [esi+0x1e4],0xfffffd66',0x1003102d:'mov DWORD PTR [esi+0x1f8],0x0',0x10031037:'jne 0x10031043',0x10031039:'mov DWORD PTR [esi+0x1e4],0x0',0x10031045:'cmp DWORD PTR [esi+0x140],0x29a',0x10031057:'sete al',0x1003105a:'mov DWORD PTR [esi+0x140],eax',0x10031060:'cvttss2si eax,DWORD PTR ds:0x10226850',0x10031068:'mov DWORD PTR [esi+0x210],eax',0x1003106e:'cvttss2si eax,DWORD PTR ds:0x10226850',0x10031076:'mov DWORD PTR [esi+0x218],eax',0x100afd14:'push 0x101ce070',0x100afd1e:'fstp DWORD PTR ds:0x10226850',
0x1003108d:'mov ecx,0x102118c0',0x100310a5:'mov DWORD PTR ds:0x102119d0,0x0',0x100310b5:'mov DWORD PTR [esi+0x128],0x0',0x100310bf:'mov ds:0x102119a4,eax',0x100310c4:'mov eax,DWORD PTR [esi+0x204]',0x100310ce:'ja 0x10031395',0x10031182:'mov eax,DWORD PTR [ecx+0x5dc]',0x10031188:'neg eax',0x1003118a:'sbb eax,eax',0x1003118c:'add eax,0x7',0x10031264:'cmp eax,0x1',0x1003127b:'cmovg eax,ecx',0x10031288:'mov ds:0x102119d4,eax',0x10031299:'jne 0x100312e9',0x1003129b:'push 0x2',0x100312e3:'mov eax,DWORD PTR [esi+0x160]',0x100312e9:'cmp DWORD PTR [eax+0x1e98],0x1',0x100312f0:'jne 0x10031395',0x100312f6:'push 0x7',0x100313b6:'mov DWORD PTR [esi+0x208],eax',0x100313bc:'lea eax,[ecx-0x2]',0x100313bf:'cmp eax,0x13',0x100313c2:'ja 0x100316fe',
0x100313dd:'push 0xd',0x100313e8:'je 0x100316a4',0x100313f1:'cmp DWORD PTR [ecx+0x248],0x1',0x100313f8:'jne 0x100316a4',0x10031406:'je 0x1003167a',0x10031613:'push 0x64',0x10031615:'push 0x0',0x1003161d:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x10031625:'mov DWORD PTR [esp],0x3e99999a',0x1003162c:'push 0x101a8ac8',0x10031631:'push 0x1',0x1003164d:'addsd xmm0,QWORD PTR ds:0x101ab018',0x10031659:'movss DWORD PTR [edi+0x1fc],xmm0',0x1003166d:'test al,0x10',0x1003166f:'jne 0x1003167a',0x10031671:'or eax,0x10',0x10031674:'mov DWORD PTR [ecx+0x5d0],eax',
0x1003167a:'push 0x0',0x1003167c:'push 0x0',0x1003167e:'push 0x101ab5d8',0x10031683:'push 0x1',0x10031685:'push 0x101a9af4',0x1003168a:'push 0x0',0x1003168c:'push DWORD PTR [esi+0x200]',0x100316ad:'push 0x0',0x100316ba:'push 0x10',0x100316bc:'push 0x101a9af4',0x100316c1:'push 0x0',0x100316c3:'push ecx',0x100316e4:'cmp DWORD PTR [eax+0x5e0],0x0',0x100316eb:'je 0x10031735',0x100316ed:'push 0x6',0x100316fa:'push 0x1',0x10031707:'push 0x6',0x10031714:'push 0x0',0x10031727:'je 0x10031739',0x1003172c:'jne 0x100316fe',0x10031735:'push 0x7',0x10031742:'push 0x2',
0x100358cf:'ja 0x10035ac5',0x10035abb:'mov DWORD PTR [eax+0x5dc],0xffffffff',0x10035acf:'ja 0x10035c75',0x10035c6b:'mov DWORD PTR [eax+0x5e0],0xffffffff',0x10035c86:'push DWORD PTR ds:0x10226624',0x10035c8c:'push 0x1',0x10035c8e:'call DWORD PTR ds:0x10223000',0x10035c9a:'push DWORD PTR [eax+0x5dc]',0x10035ca0:'call DWORD PTR ds:0x10223014',0x10035cac:'push DWORD PTR [eax+0x5e0]',0x10035cb2:'call DWORD PTR ds:0x10223014',0x10035cbe:'jmp DWORD PTR ds:0x10223004',
}
for a,t in anchors.items():at(a,t)
# Right idle fields: each branch preserves every field not explicitly written.
stores={0x100310e2:(0x102119e0,0x3f800000),0x100310ec:(0x102119ec,0),0x1003113c:(0x102119ec,15),0x10031146:(0x102119e0,0x41700000),0x10031154:(0x102119ec,0),0x1003115e:(0x102119f0,1),0x10031168:(0x102119e0,0x40a00000),0x10031172:(0x102119e4,0x40a00000),0x10031196:(0x102119f0,0),0x100311a0:(0x102119e0,0x40a00000),0x100311aa:(0x102119e4,0x40a00000),0x100311b9:(0x102119ec,5),0x100311c3:(0x102119e0,0x40a33333),0x100311d6:(0x102119ec,2),0x100311e5:(0x102119f0,5),0x100311ef:(0x102119e0,0x40400000),0x100311f9:(0x102119e4,0x40400000),0x10031242:(0x102119ec,2),0x1003124c:(0x102119e0,0x40a00000),0x10031267:(0x102119ec,0),0x10031271:(0x102119f0,5),0x1003127e:(0x102119e0,0x40d51eb8),0x10031336:(0x102119ec,0),0x10031345:(0x102119e0,0x3f99999a)}
for a,(dest,value) in stores.items():assert raw(a,10)==b'\xc7\x05'+struct.pack('<II',dest,value)
for a,constant in [(0x10031114,0x101a1e78),(0x1003112f,0x101a1e78),(0x1003121a,0x101ae0b0),(0x10031235,0x101ae0b0),(0x100312b4,0x101a1e48),(0x100312cf,0x101a1e48),(0x1003130f,0x101a1e48),(0x1003132a,0x101a1e48),(0x10031366,0x101a1e58),(0x10031381,0x101a1e58)]:at(a,f'addsd xmm0,QWORD PTR ds:{constant:#x}')
# Four distinct Particle messages; per-message model lookup is not cached.
for lo,hi,pathpush,pathptr,attachment in [(0x1003140c,0x10031487,0x1003143b,0x101aaf98,0),(0x10031487,0x10031508,0x100314bc,0x101aafac,0),(0x10031508,0x10031589,0x1003153d,0x101aafc4,0),(0x10031589,0x1003160d,0x100315be,0x101aafdc,2)]:
 seq=[int(t.rsplit(':',1)[1],16)for a,t in ins.items()if lo<=a<hi and t.startswith('call DWORD PTR ds:')]
 assert seq==[0x10223000,0x10223064,0x10223010,0x10223020,0x10223008,0x10223020,0x10223010,0x10223004]
 at(pathpush,f'push {pathptr:#x}')
 assert sum(t=='mov ecx,DWORD PTR [edi+0x16c]'for a,t in ins.items()if lo<=a<hi)==1
 assert any(t==f'push {attachment:#x}'for a,t in ins.items()if pathpush<a<hi)
calls=[(0x1003107c,0x10031f00),(0x10031099,0x10038f40),(0x100310a0,0x100358c0),(0x10031103,0x10038f10),(0x10031209,0x10038f10),(0x100312a3,0x10038f10),(0x100312fe,0x10038f10),(0x10031355,0x10038f10),(0x1003139f,0x10031f00),(0x100313df,0x100e0310),(0x10031639,0x100fc9f0),(0x10031694,0x10031f00),(0x1003169c,0x1011c1a0),(0x100316c6,0x10031f00),(0x100316ce,0x1011c1a0)]
for a,d in calls+[(0x10034468,0x10116990),(0x100afd19,0x100fc6c0)]:rel(a,d)
rel(0x10035dea,0x1011d150,0xe9)
body={a:t for a,t in ins.items()if 0x10031020<=a<0x10031749}
assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
assert [a for a,t in body.items()if t=='ret']==[0x100316a3,0x100316d4]
assert not any('0x102119d8' in t or '[esi+0x78]' in t for t in body.values())
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==4 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Dual deploy: 10 C / 11 ASM / {rows} byte rows; 4 new cards; entvars IDs, Glock skill ints, two ammo passes, right tables, flare and deploy return')
