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
assert e['primary']==['1002d800'] and len(e['source_c'])==len(e['ranges'])==1 and not e['exports'] and not e['target_executed']
assert (e['ranges'][0]['start'],e['ranges'][0]['end_exclusive'])==('0x1002d800','0x1002e76c')
for off,d in [(4,0x10017110),(8,0x1000e1f0),(0x134,0x1002d800),(0x224,0x100c2150),(0x228,0x100beef0)]:assert struct.unpack('<I',raw(0x101acc64+off,4))[0]==d
for off,d in [(0x100,0x1000d5f0),(0xd0,0x100135b0)]:assert struct.unpack('<I',raw(0x101a4da8+off,4))[0]==d
switches={0x1002e76c:[0x1002deec,0x1002e56a,0x1002def6,0x1002e571],0x1002e77c:[0x1002deec,0x1002e56a,0x1002def6,0x1002e571],0x1002e78c:[0x1002e5d8,0x1002e5f3,0x1002e60e,0x1002e629]}
for a,x in switches.items():assert list(struct.unpack('<4I',raw(a,16)))==x
for a,v in [(0x101a9724,5.0),(0x101a1ea0,3.0),(0x101a13cc,360.0),(0x101a13c4,180.0),(0x101a13d4,-180.0)]:assert struct.unpack('<f',raw(a,4))[0]==v
anchors={
0x1002d80d:'cmp BYTE PTR [edi+0x36c],0x0',0x1002d814:'jne 0x1002e766',0x1002d81a:'cmp DWORD PTR [edi+0x39c],0x0',0x1002d821:'jne 0x1002d8a0',0x1002d834:'je 0x1002e757',0x1002d845:'mov eax,DWORD PTR [eax+0x5b0]',0x1002d84d:'jle 0x1002e757',0x1002d853:'mov DWORD PTR [edi+0x39c],eax',0x1002d861:'mov DWORD PTR [eax+0x114],0x0',0x1002d871:'mov DWORD PTR [edi+0x398],0x8',0x1002d887:'mov DWORD PTR [eax+0x114],0x1',0x1002d891:'mov DWORD PTR [edi+0x398],0x6',0x1002d89b:'jmp 0x1002e757',0x1002d8a1:'mov DWORD PTR [esp],0x0',0x1002d8af:'fstp st(0)',
0x1002d8b6:'cmp DWORD PTR [edi+0x368],0x0',0x1002d8bf:'lea ecx,[edi+0x18c]',0x1002d8ce:'lea ecx,[edi+0x18c]',0x1002d8d9:'cmp eax,DWORD PTR [edi+0x368]',0x1002d8e1:'push DWORD PTR [edi+0x368]',0x1002d8e7:'lea ecx,[edi+0x18c]',0x1002d8f2:'lea ecx,[edi+0x184]',0x1002d901:'lea ecx,[edi+0x184]',0x1002d90c:'cmp eax,DWORD PTR [edi+0x368]',0x1002d914:'push DWORD PTR [edi+0x368]',0x1002d91a:'lea ecx,[edi+0x184]',
0x1002d925:'cmp BYTE PTR [edi+0x384],0x0',0x1002d92c:'je 0x1002daca',0x1002d93b:'comiss xmm0,DWORD PTR [edi+0x378]',0x1002d942:'jbe 0x1002daca',0x1002d948:'mov esi,DWORD PTR [edi+0x214]',0x1002d9cc:'jne 0x1002daca',0x1002d9dc:'push 0x9',0x1002d9ec:'je 0x1002da60',0x1002d9f1:'jne 0x1002daca',0x1002da04:'addss xmm0,DWORD PTR ds:0x101a9724',0x1002da0f:'mov BYTE PTR [edi+0x384],0x0',0x1002da16:'movss DWORD PTR [edi+0x388],xmm0',0x1002da54:'mov DWORD PTR [edi+0x398],0x6',0x1002da6d:'addss xmm0,DWORD PTR ds:0x101a1ea0',0x1002da78:'mov BYTE PTR [edi+0x384],0x0',0x1002da7f:'movss DWORD PTR [edi+0x388],xmm0',0x1002dabd:'mov DWORD PTR [edi+0x398],0x8',
0x1002daca:'cmp DWORD PTR [edi+0x3a0],0x1',0x1002dad1:'jne 0x1002e649',0x1002dad7:'mov esi,DWORD PTR [edi+0x214]',0x1002db1b:'jne 0x1002e5af',0x1002db2a:'comiss xmm0,DWORD PTR [edi+0x380]',0x1002db31:'jbe 0x1002e5af',0x1002db37:'cmp DWORD PTR [edi+0x368],0x0',0x1002db3e:'je 0x1002e5af',0x1002db51:'push 0x9',0x1002db61:'je 0x1002df00',0x1002db6a:'jne 0x1002e5af',
0x1002db76:'lea eax,[ebp-0x100]',0x1002db7c:'push eax',0x1002db83:'push DWORD PTR [eax+0x20c]',0x1002db8b:'push 0x0',0x1002db8d:'push edx',0x1002db8e:'call DWORD PTR [eax+0x100]',0x1002db94:'push eax',0x1002db95:'lea eax,[ebp-0x18]',0x1002db98:'push eax',0x1002db9e:'mov ecx,DWORD PTR [ebp-0xd0]',0x1002dba4:'add esp,0x14',0x1002dba9:'je 0x1002e5af',0x1002dbaf:'mov ecx,DWORD PTR [ecx+0x7c]',0x1002dbb4:'je 0x1002e5af',0x1002dbbc:'call DWORD PTR [eax+0xd0]',0x1002dbc4:'je 0x1002e5af',0x1002dbd1:'jle 0x1002de38',0x1002dbf7:'fadd DWORD PTR [eax]',0x1002dbf9:'dec DWORD PTR [edi+0x398]',0x1002dbff:'mov eax,DWORD PTR [edi+0x39c]',0x1002dc05:'fstp DWORD PTR [edi+0x380]',0x1002dc0e:'jne 0x1002e2c8',
0x1002df06:'lea eax,[ebp-0x100]',0x1002df0c:'push eax',0x1002df13:'push DWORD PTR [eax+0x20c]',0x1002df1b:'push 0x0',0x1002df1d:'push edx',0x1002df1e:'call DWORD PTR [eax+0x100]',0x1002df24:'push eax',0x1002df25:'lea eax,[ebp-0x18]',0x1002df28:'push eax',0x1002df2e:'mov ecx,DWORD PTR [ebp-0xd0]',0x1002df34:'add esp,0x14',0x1002df39:'je 0x1002e5af',0x1002df3f:'mov ecx,DWORD PTR [ecx+0x7c]',0x1002df44:'je 0x1002e5af',0x1002df4c:'call DWORD PTR [eax+0xd0]',0x1002df54:'je 0x1002e5af',0x1002df61:'jle 0x1002e4ba',0x1002df87:'fadd DWORD PTR [eax]',0x1002df89:'dec DWORD PTR [edi+0x398]',0x1002df8f:'mov eax,DWORD PTR [edi+0x39c]',0x1002df95:'fstp DWORD PTR [edi+0x380]',0x1002df9e:'jne 0x1002e2c8',
0x1002ded5:'mov BYTE PTR [edi+0x384],0x1',0x1002dedf:'ja 0x1002e5af',0x1002dee5:'jmp DWORD PTR [eax*4+0x1002e76c]',0x1002e557:'mov BYTE PTR [edi+0x384],0x1',0x1002e561:'ja 0x1002e5af',0x1002e563:'jmp DWORD PTR [eax*4+0x1002e77c]',0x1002e580:'mov DWORD PTR [edi+0x3a0],0x0',0x1002e5a7:'fadd DWORD PTR [eax]',0x1002e5a9:'fstp DWORD PTR [edi+0x37c]',
0x1002e1cc:'mov eax,DWORD PTR [ebp-0x8c]',0x1002e1d7:'jne 0x1002e1e7',0x1002e1da:'call DWORD PTR ds:0x1022305c',0x1002e1e5:'je 0x1002e21a',0x1002e1e7:'mov ecx,DWORD PTR [eax+0x7c]',0x1002e1f0:'call DWORD PTR [eax+0xd0]',0x1002e1f8:'je 0x1002e21a',0x1002e1fa:'mov ecx,DWORD PTR [edi+0x368]',0x1002e200:'movss xmm0,DWORD PTR ds:0x102267d4',0x1002e20b:'push 0x2',0x1002e215:'push eax',0x1002e216:'push eax',0x1002e217:'call DWORD PTR [edx+0x64]',0x1002e2c2:'mov eax,DWORD PTR [edi+0x39c]',0x1002e2c8:'cmp eax,0x2',0x1002e2cb:'jne 0x1002e5af',
0x1002e3bf:'mov eax,DWORD PTR [ebp-0x8c]',0x1002e3ca:'jne 0x1002e3da',0x1002e3cd:'call DWORD PTR ds:0x1022305c',0x1002e3d8:'je 0x1002e40d',0x1002e3da:'mov ecx,DWORD PTR [eax+0x7c]',0x1002e3e3:'call DWORD PTR [eax+0xd0]',0x1002e3eb:'je 0x1002e40d',0x1002e3ed:'mov ecx,DWORD PTR [edi+0x368]',0x1002e3f3:'movss xmm0,DWORD PTR ds:0x102267d8',0x1002e3fe:'push 0x2',0x1002e408:'push eax',0x1002e409:'push eax',0x1002e40a:'call DWORD PTR [edx+0x64]',
0x1002e5b8:'comiss xmm0,DWORD PTR [edi+0x378]',0x1002e5bf:'jbe 0x1002e649',0x1002e5cf:'ja 0x1002e649',0x1002e5d1:'jmp DWORD PTR [eax*4+0x1002e78c]',0x1002e649:'cmp DWORD PTR [edi+0x368],0x0',0x1002e650:'jne 0x1002e697',0x1002e66b:'call DWORD PTR [edx+0xd0]',0x1002e673:'je 0x1002e68a',0x1002e680:'test eax,eax',0x1002e682:'je 0x1002e68a',0x1002e684:'mov DWORD PTR [edi+0x368],eax',0x1002e691:'je 0x1002e757',
0x1002e697:'cmp BYTE PTR ds:0x10226477,0x0',0x1002e69e:'jne 0x1002e744',0x1002e6d2:'subss xmm2,DWORD PTR [edx+0x8]',0x1002e6d7:'subss xmm1,DWORD PTR [edx+0xc]',0x1002e6dc:'subss xmm0,DWORD PTR [edx+0x10]',0x1002e707:'subss xmm1,DWORD PTR [eax+0x54]',0x1002e70c:'comiss xmm1,DWORD PTR ds:0x101a13c4',0x1002e713:'jbe 0x1002e719',0x1002e715:'subss xmm1,xmm2',0x1002e721:'comiss xmm0,xmm1',0x1002e724:'jbe 0x1002e72a',0x1002e726:'addss xmm1,xmm2',0x1002e739:'cmp BYTE PTR ds:0x10226477,0x0',0x1002e742:'je 0x1002e757',0x1002e745:'mov DWORD PTR [esp],0x0',0x1002e75c:'mov DWORD PTR [esp],0x3d4ccccd',0x1002e763:'call DWORD PTR [eax+0x8]',0x1002e76b:'ret'}
for a,t in anchors.items():at(a,t)
calls={0x10118460:[0x1002d82a,0x1002e659],0x100125e0:[0x1002d83d,0x1002e678],0x1000eda0:[0x1002d8a8],0x1002ca30:[0x1002d8b1],0x10017780:[0x1002d8c5,0x1002d8f8],0x10017790:[0x1002d8d4,0x1002d907],0x10017740:[0x1002d8ed,0x1002d920],0x1000e850:[0x1002d9de,0x1002db53],0x1011a800:[0x1002db99,0x1002df29,0x1002e1c7,0x1002e3ba],0x10119320:[0x1002dc1b,0x1002dfab,0x1002e2d8,0x1002e6ab],0x1000e7c0:[0x1002dc52,0x1002dfe2,0x1002e30f],0x1011cf70:[0x1002dd8f,0x1002e11c],0x1002e8c0:[0x1002e578,0x1002e644],0x100c2760:[0x1002e6ef],0x1000eb70:[0x1002e734,0x1002e750]}
for dest,sites in calls.items():
 assert [a for a,t in ins.items()if t=='call '+hex(dest)]==sites
 for a in sites:rel(a,dest)
for a in [0x1002dc2b,0x1002dfbb,0x1002e2e8]:at(a,'call DWORD PTR [eax+0x228]')
for a in [0x1002dc3d,0x1002dfcd,0x1002e2fa]:at(a,'call DWORD PTR [eax+0x224]')
for a in [0x1002dc50,0x1002dfe0,0x1002e30d]:at(a,'push 0x1')
for a in [0x1002dded,0x1002e17a,0x1002e36d]:at(a,'push edx');at(a+1,'call DWORD PTR [eax+0x100]')
# Every sound call has a preserved literal and the same seven-argument ABI.
sound_sites=[0x1002da4f,0x1002dab8,0x1002de7b,0x1002dec6,0x1002e252,0x1002e445,0x1002e4fd,0x1002e548]
assert [a for a,t in ins.items()if t=='call 0x101182b0']==sound_sites
for a in sound_sites:rel(a,0x101182b0);at(a-2,'push eax');at(a-1,'push esi')
labels={q['value']:int(q['address'],16)for q in e['literals']}
for a,name in [(0x1002da48,'doc_ai/revolver_reload.wav'),(0x1002dab1,'doc_ai/p345_reload.wav'),(0x1002de74,'weapons/weapon_fire_empty.wav'),(0x1002debf,'weapons/weapon_fire_empty_noclick.wav'),(0x1002e24b,'weapons/p345/p345_fire.wav'),(0x1002e43e,'weapons/revolver/revolver_fire.wav'),(0x1002e4f6,'weapons/weapon_fire_empty.wav'),(0x1002e541,'weapons/weapon_fire_empty_noclick.wav')]:at(a,'push '+hex(labels[name]))
for a,name in [(0x1002d950,'box1hide'),(0x1002d95e,'box2hide'),(0x1002d96e,'box3hide'),(0x1002d97e,'box4hide'),(0x1002d98e,'box1getback'),(0x1002d99e,'box2getback'),(0x1002d9ae,'box3getback'),(0x1002d9be,'box4getback')]:at(a,'push '+hex(labels[name]))
for table,suffix in [(0x1002e76c,'getback'),(0x1002e77c,'getback'),(0x1002e78c,'shoot')]:
 for i,a in enumerate(switches[table],1):at(a,'push '+hex(labels[f'box{i}{suffix}']))
for a in [0x1002d955,0x1002d965,0x1002d975,0x1002d985,0x1002d995,0x1002d9a5,0x1002d9b5,0x1002d9c5,0x1002dae4,0x1002daf4,0x1002db04,0x1002db14,0x1002e5df,0x1002e5fa,0x1002e615,0x1002e630]:rel(a,0x1002cf50)
# Reload wait does not globally gate shooting; all own-field stores are audited.
assert not any(re.match(r'(?:mov|inc|dec|and|or) (?:BYTE|DWORD) PTR \[[^]]+\+0x24c\],',t)for t in ins.values())
assert [a for a,t in ins.items()if t=='fstp DWORD PTR [edi+0x380]']==[0x1002dc05,0x1002df95]
assert [a for a,t in ins.items()if 'PTR [edi+0x398]'in t and t.startswith('dec ')]==[0x1002dbf9,0x1002df89]
for a in [0x1002dbe9,0x1002df79]:at(a,'call DWORD PTR ds:0x102230b4');at(a-7,'mov DWORD PTR [esp],0x3f000000');at(a-15,'mov DWORD PTR [esp+0x4],0x3fc00000')
jitter=[0x1002dda6,0x1002ddbe,0x1002ddd6,0x1002e133,0x1002e14b,0x1002e163,0x1002e326,0x1002e33e,0x1002e356]
for a in jitter:at(a,'call DWORD PTR ds:0x102230b4');at(a-7,'mov DWORD PTR [esp],0x40000000');at(a-15,'mov DWORD PTR [esp+0x4],0x41200000')
for a in [0x1002dc69,0x1002dff9]:at(a-7,'mov DWORD PTR [esp],0xc2200000');at(a-15,'mov DWORD PTR [esp+0x4],0x42200000')
for a in [0x1002dca4,0x1002e034]:at(a,'call DWORD PTR ds:0x102230b4')
for a in [0x1002dcdf,0x1002e06f]:at(a,'call DWORD PTR ds:0x102230b4')
# Two message sequences have exactly three coordinates and BYTE 10,5,30.
for begin,coords,bytes_,end in [(0x1002e268,[0x1002e27b,0x1002e28b,0x1002e29b],[0x1002e2a3,0x1002e2ab,0x1002e2b3],0x1002e2bc),(0x1002e45b,[0x1002e46e,0x1002e47e,0x1002e48e],[0x1002e496,0x1002e49e,0x1002e4a6],0x1002e4af)]:
 at(begin,'call DWORD PTR ds:0x10223000');at(begin-2,'push 0x5');at(begin-8,'push DWORD PTR ds:0x1022655c')
 for a in coords:at(a,'call DWORD PTR ds:0x1022301c')
 for a,val in zip(bytes_,[10,5,30]):at(a-2,'push '+hex(val));at(a,'call DWORD PTR ds:0x10223008')
 at(end,'call DWORD PTR ds:0x10223004')
# Original asset read-only replay; it is context, not a rendered/runtime test.
m=e['model_asset'];mb=Path(m['path']).read_bytes();assert hashlib.sha256(mb).hexdigest()==m['sha256']=='6c973d98a8213a9e9816c3332311dedf76555f46030284babe3b167ef4f05002'
assert len(mb)==m['size'] and mb[:244].hex()==m['header_hex']
n,offset=struct.unpack_from('<ii',mb,164);assert n==26==len(m['sequences'])
for i,q in enumerate(m['sequences']):assert q['index']==i and q['offset']==offset+i*176 and mb[q['offset']:q['offset']+176].hex()==q['record_hex']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(cards)==1 and cards[0]['address']=='0x1002d800'
print(f'PASS DoctorBoss Think: complete 1 C / 1 ASM / {rows} byte rows; 3 switches, selector/init, strict reload/fire timers, pretrace stack ABI, stored-target damage, messages, camera controller and scheduling; runtime/lifecycle remain open')
