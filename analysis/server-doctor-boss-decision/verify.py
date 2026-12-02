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
assert e['primary']=='1002ca30 1002cf50 1002e8c0 1002eb40'.split()
assert len(e['source_c'])==len(e['ranges'])==4 and e['target_executed'] is False
assert e['exports']==[dict(name='?DecideWhatToDo@CDoctorBoss@@QAEXXZ',entry='0x1002ca30',ordinal=69)]
mapping=[('box1hide',2),('box1getup',6),('box1shoot',7),('box1getback',8),('box1runtobox2',9),('box2hide',10),('box2getup',11),('box2shoot',12),('box2getback',13),('box2runtobox1',14),('box2runtobox3',17),('box3hide',18),('box3getup',19),('box3shoot',20),('box3getback',21),('box3runtobox2',22),('box3runtobox4',23),('box4hide',24),('box4getup',25),('box4shoot',26),('box4getback',27),('box4runtobox3',32),('nothing',33)]
assert [(q['name'],q['activity'])for q in e['activity_mapping']]==mapping
# Full coverage of all 22 repeated comparison blocks, including every loader,
# conditional branch, result immediate, epilogue and alignment NOP.
template=bytes.fromhex('8a103a11751a84d274128a50013a5101750e83c00283c10284d275e433c0eb051bc083c80185c0750a')
assert len(template)==41
assert raw(0x1002cf50,8)==bytes.fromhex('558bec568b7508b9')
for i,q in enumerate(e['activity_mapping'][:22]):
 a=0x1002cf60+64*i;ptr=int(q['literal_address'],16);assert int(q['compare_start'],16)==a
 assert raw(a,41)==template
 assert raw(a+41,10)==b'\xb8'+struct.pack('<I',q['activity'])+bytes.fromhex('5e5dc20400')
 assert raw(ptr,len(q['name'])+1)==q['name'].encode()+b'\0'
 if i==0:assert raw(a-8,8)==struct.pack('<I',ptr)+bytes.fromhex('8bc66690')
 else:assert raw(a-13,13)==b'\xb9'+struct.pack('<I',ptr)+bytes.fromhex('8bc6660f1f440000')
at(0x1002d4d3,'mov eax,0x101a8bf0');assert raw(0x101a8bf0,8)==b'nothing\0'
tail={0x1002d4d8:'mov cl,BYTE PTR [esi]',0x1002d4da:'cmp cl,BYTE PTR [eax]',0x1002d4dc:'jne 0x1002d507',0x1002d4de:'test cl,cl',0x1002d4e0:'je 0x1002d4f4',0x1002d4e2:'mov cl,BYTE PTR [esi+0x1]',0x1002d4e5:'cmp cl,BYTE PTR [eax+0x1]',0x1002d4e8:'jne 0x1002d507',0x1002d4ea:'add esi,0x2',0x1002d4ed:'add eax,0x2',0x1002d4f0:'test cl,cl',0x1002d4f2:'jne 0x1002d4d8',0x1002d4f4:'xor ecx,ecx',0x1002d4f6:'xor eax,eax',0x1002d4f8:'test ecx,ecx',0x1002d4fa:'mov edx,0x21',0x1002d500:'cmove eax,edx',0x1002d504:'ret 0x4',0x1002d507:'sbb ecx,ecx',0x1002d509:'mov edx,0x21',0x1002d50e:'or ecx,0x1',0x1002d511:'xor eax,eax',0x1002d513:'test ecx,ecx',0x1002d516:'cmove eax,edx',0x1002d51a:'ret 0x4'}
for a,t in tail.items():at(a,t)
tables={0x1002cf10:[0x1002cb0a,0x1002cb11,0x1002cb18,0x1002cb1f],0x1002cf20:[0x1002cdb5,0x1002cdd0,0x1002ce07,0x1002ce97],0x1002cf30:[0x1002cc1d,0x1002cc5f,0x1002cca1,0x1002cce3],0x1002cf40:[0x1002cd59,0x1002cd70,0x1002cd87,0x1002cd9e],0x1002ec38:[0x1002ebad,0x1002ebb4,0x1002ebbb,0x1002ebc2]}
for a,values in tables.items():assert list(struct.unpack('<4I',raw(a,16)))==values
for off,d in [(0x64,0x1002eb40),(0x16c,0x100155d0),(0x1b0,0x100c1f50)]:assert struct.unpack('<I',raw(0x101acc64+off,4))[0]==d
assert struct.unpack('<d',raw(0x101a1df8,8))[0]==0.1
anchors={
0x1002ca38:'movss xmm1,DWORD PTR [eax]',0x1002ca44:'comiss xmm0,xmm1',0x1002ca47:'ja 0x1002cf0b',0x1002ca4d:'cmp BYTE PTR [esi+0x384],0x0',0x1002ca54:'jne 0x1002cf0b',0x1002ca62:'comiss xmm0,xmm1',0x1002ca65:'ja 0x1002cf0b',0x1002ca6c:'push 0x2',0x1002ca6e:'push 0x0',0x1002ca70:'call DWORD PTR ds:0x102230b0',0x1002ca76:'push 0x3',0x1002ca78:'push 0x1',0x1002ca7c:'call DWORD PTR ds:0x102230b0',0x1002ca8c:'cmove edi,ecx',0x1002ca8f:'cmp BYTE PTR [esi+0x3a4],0x0',0x1002ca98:'cmp edi,ecx',0x1002ca9f:'call DWORD PTR ds:0x102230b0',0x1002caaa:'je 0x1002cab8',0x1002caac:'mov BYTE PTR [esi+0x3a4],0x0',0x1002cab3:'mov edi,0x2',0x1002cabe:'cmp eax,0x2',0x1002cac1:'jne 0x1002cb60',0x1002cad8:'comiss xmm0,xmm1',0x1002cadb:'jbe 0x1002caf7',0x1002caed:'movss DWORD PTR [esi+0x37c],xmm0',0x1002cb01:'ja 0x1002cb2b',0x1002cb03:'jmp DWORD PTR [eax*4+0x1002cf10]',0x1002cb2e:'mov DWORD PTR [esi+0x3a0],0x0',
0x1002cb60:'test edi,edi',0x1002cb62:'jne 0x1002cb75',0x1002cb64:'test eax,eax',0x1002cb66:'jne 0x1002cb75',0x1002cb6d:'inc eax',0x1002cb6e:'mov ds:0x10222e14,eax',0x1002cb7b:'cmp eax,0x3',0x1002cb7e:'jl 0x1002cbd3',0x1002cb85:'mov ebx,0x2',0x1002cb9d:'movss DWORD PTR [esi+0x37c],xmm0',0x1002cba5:'mov DWORD PTR ds:0x10222e14,0x0',0x1002cbaf:'cmp DWORD PTR [esi+0x3a0],0x2',0x1002cbb6:'je 0x1002cf09',0x1002cbc6:'ja 0x1002cf09',0x1002cbcc:'jmp DWORD PTR [eax*4+0x1002cf20]',
0x1002cbda:'je 0x1002cbee',0x1002cbdf:'je 0x1002cd25',0x1002cbe8:'je 0x1002cbaf',0x1002cbed:'ret',0x1002cbf7:'je 0x1002ced7',0x1002cc00:'jne 0x1002cd25',0x1002cc10:'ja 0x1002cd25',0x1002cc16:'jmp DWORD PTR [eax*4+0x1002cf30]',0x1002cd30:'je 0x1002cd40',0x1002cd35:'jne 0x1002cbaf',0x1002cd3b:'jmp 0x1002cc33',0x1002cd4c:'ja 0x1002cbaf',0x1002cd52:'jmp DWORD PTR [eax*4+0x1002cf40]',
0x1002cdc1:'mov DWORD PTR [esi+0x370],0x2',0x1002cdd4:'call DWORD PTR ds:0x102230b0',0x1002cddf:'cmp eax,0x1',0x1002cde2:'jne 0x1002cdfd',0x1002cdee:'mov DWORD PTR [esi+0x370],0x1',0x1002ce0b:'call DWORD PTR ds:0x102230b0',0x1002ce16:'cmp eax,0x1',0x1002ce19:'jne 0x1002ce59',0x1002ce25:'mov DWORD PTR [esi+0x3a0],ebx',0x1002ce2b:'mov DWORD PTR [esi+0x370],0x2',0x1002ce63:'mov DWORD PTR [esi+0x3a0],ebx',0x1002ce69:'mov DWORD PTR [esi+0x370],0x4',0x1002cea3:'mov DWORD PTR [esi+0x370],0x3',0x1002cead:'mov DWORD PTR [esi+0x3a0],ebx',0x1002cef9:'mov DWORD PTR [esi+0x3a0],0x0',
0x1002e8c9:'call DWORD PTR [eax+0x16c]',0x1002e8d9:'mov esi,DWORD PTR [ebx]',0x1002e8e2:'push eax',0x1002e8e5:'call DWORD PTR [esi+0x1b0]',0x1002e8f5:'push eax',0x1002e8f9:'push DWORD PTR [eax+0x20c]',0x1002e8ff:'call DWORD PTR ds:0x10223070',0x1002e905:'add esp,0x4',0x1002e908:'push eax',0x1002e913:'add esp,0x8',0x1002e916:'fadd DWORD PTR [eax]',0x1002e919:'fstp DWORD PTR [ebx+0x378]',0x1002e921:'ret 0x4',
0x1002eb4b:'cmp eax,0x4',0x1002eb4e:'jle 0x1002eb77',0x1002eb74:'ret 0x10',0x1002eb7a:'cmp DWORD PTR [eax+0x24c],0x1',0x1002eb81:'jne 0x1002ec2e',0x1002eb87:'mov DWORD PTR [eax+0x24c],0x0',0x1002eb91:'cmp DWORD PTR [esi+0x3a0],0x1',0x1002eb98:'jne 0x1002ec00',0x1002eba4:'ja 0x1002ec00',0x1002eba6:'jmp DWORD PTR [eax*4+0x1002ec38]',0x1002ebd1:'mov DWORD PTR [esi+0x3a0],0x0',0x1002ebfa:'fstp DWORD PTR [esi+0x37c]',0x1002ec1a:'mov BYTE PTR [esi+0x3a4],0x1',0x1002ec2b:'ret 0x10',0x1002ec2e:'xor eax,eax',0x1002ec32:'ret 0x10'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x1002e8d1,0x100c1a70),(0x1002e8dd,0x1002cf50),(0x1002e8f0,0x1000e9b0),(0x1002e909,0x1000f390),(0x1002eb46,0x1002d690),(0x1002eb52,0x1002d530),(0x1002eb6d,0x1008bc50),(0x1002ebc9,0x1002e8c0),(0x1002ec02,0x1002d530),(0x1002ec24,0x1008bc50)]:rel(a,d)
for a in [0x1002cae1,0x1002cb91,0x1002ce43,0x1002ce81,0x1002cec1]:at(a,'addsd xmm0,QWORD PTR ds:0x101a1df8')
for a in [0x1002cb47,0x1002cc45,0x1002cc87,0x1002ccc9,0x1002cd0b,0x1002cee9,0x1002ebea]:
 at(a,'call DWORD PTR ds:0x102230b4');at(a-7,'mov DWORD PTR [esp],0x3f800000');at(a-15,'mov DWORD PTR [esp+0x4],0x40200000')
for a in [0x1002cb55,0x1002cc53,0x1002cc95,0x1002ccd7,0x1002cd19,0x1002cef7,0x1002ebf8]:at(a,'fadd DWORD PTR [eax]')
# Match each native case label against the preserved literal and actual call.
labels={q['value']:int(q['address'],16)for q in e['literals']}
for table,suffix in [(0x1002cf10,'hide'),(0x1002cf30,'getback'),(0x1002cf40,'getup'),(0x1002ec38,'getback')]:
 for i,a in enumerate(tables[table],1):at(a,'push '+hex(labels[f'box{i}{suffix}']))
for a,name in [(0x1002cdb5,'box1runtobox2'),(0x1002cde4,'box2runtobox1'),(0x1002cdfd,'box2runtobox3'),(0x1002ce1b,'box3runtobox2'),(0x1002ce59,'box3runtobox4'),(0x1002ce97,'box4runtobox3')]:at(a,'push '+hex(labels[name]))
for a in [0x1002cb26,0x1002cc24,0x1002cc66,0x1002cca8,0x1002ccea,0x1002cd60,0x1002cd77,0x1002cd8e,0x1002cda5,0x1002cdbc,0x1002cde9,0x1002ce20,0x1002ce5e,0x1002ce9e]:rel(a,0x1002e8c0)
for a in [0x1002cd65,0x1002cd7c,0x1002cd93,0x1002cdaa]:at(a,'mov DWORD PTR [esi+0x3a0],edi')
m=e['model_asset'];mb=Path(m['path']).read_bytes()
assert hashlib.sha256(mb).hexdigest()==m['sha256']=='6c973d98a8213a9e9816c3332311dedf76555f46030284babe3b167ef4f05002'
assert len(mb)==m['size']==1077944 and mb[:244].hex()==m['header_hex'] and mb[:8]==b'IDST\x0a\0\0\0'
n,offset=struct.unpack_from('<ii',mb,164);assert n==26==m['sequence_count']==len(m['sequences'])
for i,q in enumerate(m['sequences']):
 a=offset+i*176;r=mb[a:a+176];assert q['index']==i and q['offset']==a and q['record_hex']==r.hex()
 assert q['name']==r[:32].split(b'\0')[0].decode();assert(q['fps'],q['flags'],q['activity'],q['weight'],q['frames'])==(struct.unpack_from('<f',r,32)[0],*struct.unpack_from('<iii',r,36),struct.unpack_from('<i',r,56)[0])
for i,(name,activity)in enumerate(mapping,1):
 q=m['sequences'][i];assert(q['name'],q['activity'],q['weight'],q['fps'])==(name,activity,1,30.0)
 assert q['frames']==(16 if name in ['box1getup','box1getback','box3getup','box3getback']else 2 if name=='nothing'else 31)
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(cards)==4 and {q['address'][2:]for q in cards}==set(e['primary'])
print(f'PASS DoctorBoss decision: 4 C / 4 ASM / {rows} byte rows; 22 complete normalized strcmp blocks plus final mapping, 23 activity/model matches, 26 model records, 5 switches, native timer/RNG/damage/stack paths; Think still open')
