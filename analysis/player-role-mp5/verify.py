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
c,ci,cn=module(e['client_support'],'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
assert e['primary']==['1005a2c0','1005a380','1005b2c0','1005bd30','1005bda0','1005bdf0'] and not e['target_executed']
assert len(e['source_c'])==7 and len(e['ranges'])==10 and len(e['client_support']['ranges'])==8
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def cat(a,t):assert ci[a]==t,(hex(a),ci.get(a),t)
def u(a,reader=raw):return struct.unpack('<I',reader(a,4))[0]
def st(a,reader=raw):
 n=0
 while reader(a+n,1)!=b'\0':n+=1;assert n<2048
 return reader(a,n).decode()
def branch(a,target,opcode=0xe8):assert raw(a,1)==bytes([opcode]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==target
for a,t in {
0x1005a2c4:'mov esi,DWORD PTR [ebp+0x8]',0x1005a2ca:'test esi,esi',0x1005a2ce:'call DWORD PTR ds:0x10222f9c',0x1005a2d8:'lea esi,[eax+0x80]',0x1005a2e1:'mov ecx,DWORD PTR [esi+0x20c]',0x1005a2eb:'mov eax,DWORD PTR [ecx+0x7c]',0x1005a2f0:'jne 0x1005a319',0x1005a2f2:'push 0xe0',0x1005a2f7:'push ecx',0x1005a2f8:'call DWORD PTR ds:0x10223044',0x1005a308:'mov DWORD PTR [eax],0x101b4614',0x1005a30e:'mov DWORD PTR [eax+0x4],esi',0x1005a314:'xor eax,eax',0x1005a316:'mov DWORD PTR [eax+0x4],esi',0x1005a31b:'ret',
0x1005a384:'mov esi,ecx',0x1005a386:'mov ecx,DWORD PTR ds:0x10222ee4',0x1005a38e:'je 0x1005a3ec',0x1005a392:'call DWORD PTR [eax+0x20]',0x1005a397:'je 0x1005a3ec',0x1005a399:'push 0x0',0x1005a39b:'push 0x5a',0x1005a39d:'mov ecx,DWORD PTR [ebp+0x8]',0x1005a3a0:'push 0x101af530',0x1005a3a5:'push 0x1e',0x1005a3a9:'call DWORD PTR [eax+0x94]',0x1005a3af:'cmp eax,0xffffffff',0x1005a3b2:'je 0x1005a3f5',0x1005a3b4:'mov eax,DWORD PTR [esi+0x4]',0x1005a3b7:'push 0x64',0x1005a3b9:'push 0x0',0x1005a3be:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1005a3c6:'mov DWORD PTR [esp],0x3f800000',0x1005a3cd:'push 0x101ab53c',0x1005a3d2:'push 0x3',0x1005a3d4:'push DWORD PTR [eax+0x20c]',0x1005a3e2:'mov eax,0x1',0x1005a3ec:'push 0x0',0x1005a3ee:'push 0x12c',0x1005a3f3:'jmp 0x1005a39d',0x1005a3f5:'xor eax,eax',0x1005a3f9:'ret 0x4',
0x1005b2c0:'push 0x101b4734',0x1005b2ca:'push 0x101ab53c',0x1005b2d4:'add esp,0x8',0x1005b2d7:'ret',
0x1005bd33:'mov eax,DWORD PTR [ebp+0x8]',0x1005bd38:'mov esi,ecx',0x1005bd3c:'je 0x1005bd57',0x1005bd3e:'mov eax,DWORD PTR [eax+0xc4]',0x1005bd44:'cmp eax,0x2',0x1005bd49:'cmp eax,0x3',0x1005bd4e:'cmp eax,0x4',0x1005bd53:'mov bl,0x1',0x1005bd57:'xor bl,bl',0x1005bd59:'mov ecx,DWORD PTR ds:0x10222ee4',0x1005bd61:'je 0x1005bd6c',0x1005bd68:'test al,al',0x1005bd6a:'jne 0x1005bd97',0x1005bd6e:'je 0x1005bd97',0x1005bd70:'mov ecx,DWORD PTR [esi+0x4]',0x1005bd73:'push 0x0',0x1005bd75:'lea eax,[ecx+0x50]',0x1005bd79:'lea eax,[ecx+0x8]',0x1005bd7d:'push 0x101b4750',0x1005bd8a:'test eax,eax',0x1005bd8c:'je 0x1005bd97',0x1005bd8e:'push esi',0x1005bd9a:'ret 0x4',
0x1005bda7:'mov esi,ecx',0x1005bdab:'je 0x1005bdea',0x1005bdad:'mov eax,DWORD PTR [eax+0xc4]',0x1005bdb4:'cmp eax,0x2',0x1005bdb9:'cmp eax,0x3',0x1005bdbe:'cmp eax,0x4',0x1005bdc3:'mov bl,0x1',0x1005bdc7:'xor bl,bl',0x1005bdc9:'mov ecx,DWORD PTR ds:0x10222ee4',0x1005bdd1:'je 0x1005bddc',0x1005bdd8:'test al,al',0x1005bdda:'jne 0x1005bde9',0x1005bdde:'je 0x1005bde9',0x1005bde0:'push esi',0x1005bdec:'ret 0x4',
0x1005bdf1:'mov esi,ecx',0x1005bdf5:'call DWORD PTR [eax+0x30]',0x1005bdfb:'push 0x101b4734',0x1005be00:'push DWORD PTR [eax+0x20c]',0x1005be06:'call DWORD PTR ds:0x10222f50',0x1005be0f:'mov ecx,esi',0x1005be11:'pop esi',
0x1001daf6:'mov ecx,DWORD PTR [ebp+0xc]',0x1001daf9:'mov eax,DWORD PTR [ecx+0x34]',0x1001dafc:'mov DWORD PTR [esi+0xc4],eax',0x1005a368:'mov DWORD PTR [eax],0x101b4288'
}.items():at(a,t)
for a,d in [(0x1005a3da,0x100fc9f0),(0x1005b2c5,0x10116990),(0x1005b2cf,0x10116a30),(0x1005bd63,0x100af7e0),(0x1005bd82,0x10017950),(0x1005bd8f,0x10119900),(0x1005bdd3,0x100af7e0),(0x1005bde1,0x10119900)]:branch(a,d)
for a,d in [(0x1005be12,0x1011f7d0),(0x1005c3a0,0x1005a2c0),(0x1005c3b0,0x1005a320)]:branch(a,d,0xe9)
for v,name,slots in [(0x101b4614,'.?AVCMP5Ammo@@',{0x2c:0x1005bdf0,0x30:0x1005b2c0,0x118:0x1005bd30,0x11c:0x1005a380}),(0x101b4288,'.?AVCMp5@@',{0x118:0x1005bda0})]:
 assert st(u(u(v-4)+12)+8)==name
 for off,d in slots.items():assert u(v+off)==d
for a,s in [(0x101af530,'mp5'),(0x101b4750,'ammo_glock'),(0x101b4734,'models/ammo/ammo_mp5.mdl'),(0x101ab53c,'weapons/item_get.wav')]:assert st(a)==s
# Verify named exports from PE tables, not merely the JSON labels.
ed=struct.unpack('<IIHHIIIIIII',raw(0x10208af0,40));ex={}
for i in range(ed[7]):
 name=st(0x10000000+u(0x10000000+ed[9]+4*i))
 if name in ['ammo_mp5','weapon_mp5']:
  ix=struct.unpack('<H',raw(0x10000000+ed[10]+2*i,2))[0];ex[name]=0x10000000+u(0x10000000+ed[8]+4*ix)
assert ex=={'ammo_mp5':0x1005c3a0,'weapon_mp5':0x1005c3b0}
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();body=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in body.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert [names[(a-0x10222f48)//4]for a in [0x10222f9c,0x10223044,0x10222f50]]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel']
for a,t in {
0x1006d402:'push 0x1006e210',0x1006d407:'push 0x1014eae4',0x1006d40c:'call DWORD PTR ds:0x101b264c',0x1006e216:'mov DWORD PTR ds:0x1054333c,0x0',0x1006e223:'call 0x1006f110',0x1006e22d:'mov ecx,0x1',0x1006e232:'cmovne ebx,ecx',0x1006e235:'call 0x1006f090',0x1006e23c:'jne 0x1006e260',0x1006e240:'jne 0x1006e249',0x1006e242:'mov ds:0x1054333c,eax',0x1006e251:'mov ecx,0x3',0x1006e256:'cmove eax,ecx',0x1006e264:'mov DWORD PTR ds:0x1054333c,0x1',0x1006e275:'mov DWORD PTR ds:0x1054333c,0x2',0x1006e27f:'call DWORD PTR ds:0x1013a314',0x1006e288:'je 0x1006e2d6',0x1006e28a:'call DWORD PTR ds:0x1013a314',0x1006e298:'call DWORD PTR [edx+0x8]',0x1006e29b:'mov edx,DWORD PTR [ebp-0x4]',0x1006e29e:'mov ecx,DWORD PTR [ebp-0x8]',0x1006e2a1:'call 0x100b5090',0x1006e2a6:'ucomisd xmm0,QWORD PTR ds:0x1014ed98',0x1006e2af:'test ah,0x44',0x1006e2b2:'jp 0x1006e2be',0x1006e2b4:'mov DWORD PTR ds:0x1054333c,0x4',0x1006e2be:'ucomisd xmm0,QWORD PTR ds:0x1014eda0',0x1006e2c7:'test ah,0x44',0x1006e2ca:'jp 0x1006e2d6',0x1006e2cc:'mov DWORD PTR ds:0x1054333c,0x4',
0x1007a286:'mov DWORD PTR ds:0x1054333c,0x0',0x1007a29b:'call 0x1006f110',0x1007a2a8:'call 0x1006f090',0x1007a423:'mov DWORD PTR ds:0x1054333c,0x1',0x1007a434:'mov DWORD PTR ds:0x1054333c,0x2',0x1007a440:'xor eax,eax',0x1007a44e:'mov ecx,0x3',0x1007a496:'mov DWORD PTR ds:0x1054333c,0x4',0x1007a4ae:'mov DWORD PTR ds:0x1054333c,0x4',0x1007a88b:'mov esi,DWORD PTR [ebp+0xc]',0x1007acaa:'mov eax,ds:0x1054333c',0x1007acaf:'mov DWORD PTR [esi+0x34],eax',0x1007accb:'mov eax,ds:0x1054333c',0x1007acd0:'mov DWORD PTR [esi+0x34],eax'
}.items():cat(a,t)
assert st(0x1014eae4,c)=='donatorcheck' and struct.unpack('<dd',c(0x1014ed98,16))==(268893370.0,268992206.0)
for start,group in [(0x1006f090,0x29d6ca),(0x1006f110,0x46ae0a)]:
 for off,t in {7:'mov ebx,DWORD PTR ds:0x1013a318',0x13:f'je {hex(start+0x5e)}',0x1b:'call DWORD PTR [edx+0x2c]',0x26:'call DWORD PTR [edx+0x2c]',0x2b:f'jle {hex(start+0x5e)}',0x2f:'test edi,edi',0x31:f'jle {hex(start+0x5e)}',0x33:'call ebx',0x35:'push esi',0x39:'push ecx',0x3e:'call DWORD PTR [edx+0x30]',0x44:'and eax,0xf00000',0x49:'cmp eax,0x700000',0x50:f'cmp DWORD PTR [ebp-0x8],{hex(group)}',0x5a:'cmp esi,edi',0x5c:f'jl {hex(start+0x33)}',0x60:'xor eax,eax',0x69:'mov eax,0x1'}.items():cat(start+off,t)
assert {x['slot']:x['name']for x in e['client_support']['imports']}=={'0x1013a314':'SteamUser','0x1013a318':'SteamFriends'}
# Check import name lookup independently through saved descriptor addresses and DLL bytes.
imports={}
for q in e['client_support']['raw']:
 if q['label']=='Steam import identity' and len(bytes.fromhex(q['bytes_hex']))==20:
  oft,_,_,_,ft=struct.unpack('<5I',c(int(q['address'],16),20));i=0
  while (rva:=u(0x10000000+(oft or ft)+4*i,c)):
   slot=0x10000000+ft+4*i
   if slot in [0x1013a314,0x1013a318]:imports[slot]=st(0x10000000+rva+2,c)
   i+=1
assert imports=={0x1013a314:'SteamUser',0x1013a318:'SteamFriends'}
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address']for q in notes}=={'0x'+a for a in e['primary']}
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS role-mp5: 6 new server bodies, 9 C / 18 ASM / {rows+cn} byte rows; RTTI/exports, role branches, ammo grant and client/server bridge verified. Static only.')

