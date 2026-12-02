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
primary='1007b7b0 1007b810 1007b870 1007b8d0 1007b8e0 1007b8f0 1007b910 1007b970 1007be10 1007be20 1007bf90 1007c000 1007c0a0 1007c1f0 1007c230 1007c380 1007c3d0 10119240 1011a860'.split()
assert e['primary']==primary and len(e['source_c'])==23 and len(e['ranges'])==23 and e['target_executed'] is False
u=lambda a:struct.unpack('<I',raw(a,4))[0]
assert u(0x101bbf70)==0x101fc17c
assert struct.unpack('<5I',raw(0x101fc17c,20))[:4]==(0,0,0,0x1021dbc0)
assert raw(0x1021dbc8,len(b'.?AVCTaller@@\0'))==b'.?AVCTaller@@\0'
slots={0x2c:0x1007c230,0x30:0x1007c000,0x38:0x100c1ec0,0x3c:0x100c19a0,0x50:0x1007b8f0,0x60:0x1008c4d0,0x64:0x1007c380,0x6c:0x1007be20,0xbc:0x10013550,0xd0:0x1000db80,0x11c:0x1007b970,0x134:0x100c0430,0x13c:0x100c0200,0x144:0x100876d0,0x170:0x1007b8d0,0x174:0x1007b8e0,0x1b0:0x1007c0a0,0x1c0:0x1007c1f0,0x1dc:0x1007be10,0x22c:0x1007b910,0x230:0x1007b810,0x238:0x1007bf90}
for off,d in slots.items():assert u(0x101bbf74+off)==d
assert len(e['field_descriptors'])==23
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']) and n==1 and flags==(1 if f['table']=='ENTVARS' and f['name']=='size' else 0)
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
 fields[(f['table'],off)]=f['name']
for table,off,name in [('ENTVARS',0x68,'punchangle'),('ENTVARS',0x260,'fuser3'),('ENTVARS',0x280,'vuser3'),('MONSTER',0x184,'m_hEnemy'),('MONSTER',0x214,'m_Activity'),('MONSTER',0x218,'m_IdealActivity'),('PLAYER',0x50c,'m_bWaitingToFall'),('PLAYER',0x5b4,'m_iDeathBits')]:assert fields[(table,off)]==name
assert not any((t,off)in fields for t,off in [('PLAYER',0x3a8),('PLAYER',0x4f4),('PLAYER',0x500)])
soundnames=['taller_pain.wav','taller_alert.wav','taller_pain.wav','taller_player_punch.wav','taller_wall_punch.wav','taller_swing.wav','taller_die.wav']
for q,a,name in zip(e['sound_arrays'],range(0x10212ef4,0x10212f10,4),soundnames,strict=True):
 assert q['address']==hex(a) and q['pointers']==[hex(u(a))] and q['names']==['taller/'+name]
 assert raw(u(a),len('taller/'+name)+1)==('taller/'+name).encode()+b'\0'
assert u(0x10212ef4)==u(0x10212efc)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 a=0x10000000+u(0x10000000+names+4*i);name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name==b'monster_taller':
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+u(0x10000000+funcs+oi*4)),ordinal=ob+oi))
assert found==e['exports']==[dict(name='monster_taller',entry='0x1007c3d0',ordinal=708)]
rel(0x1007c3d0,0x1007b7b0,0xe9)
# Factory ABI and failure behavior, not decompiler's apparent void return.
for off,t in {0xe:'call DWORD PTR ds:0x10222f9c',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne 0x1007b809',0x32:'push 0x36c',0x38:'call DWORD PTR ds:0x10223044',0x48:'mov DWORD PTR [eax],0x101bbf74',0x4e:'mov DWORD PTR [eax+0x4],esi',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(0x1007b7b0+off,t)
for a in [0x1007b8d0,0x1007b8e0]:at(a,'xor eax,eax');at(a+2,'ret 0x8')
at(0x1007b8f0,'mov ecx,DWORD PTR [ecx+0x350]');at(0x1007b8f6,'mov eax,0x7');at(0x1007b8fd,'cmovne eax,ecx')
rel(0x1007be10,0x100bf880);at(0x1007be15,'or eax,0x300');at(0x1007be1a,'ret')
# Sound call arguments include a second RandomLong(0,0), even for a single sample.
for start,slot,lo,hi,add in [(0x1007b810,0x10212ef8,0,9,95),(0x1007b870,0x10212ef4,-5,5,100),(0x1007b910,0x10212f0c,-5,5,100)]:
 at(start+1,'push '+hex(hi));at(start+3,'push '+hex(lo&0xffffffff));at(start+7,'call DWORD PTR ds:0x102230b0')
 at(start+0x10,'add eax,'+hex(add));at(start+0x28,'push 0x0');at(start+0x2a,'push 0x0');at(start+0x2c,'call DWORD PTR ds:0x102230b0')
 at(start+0x35,'mov eax,DWORD PTR [eax*4+'+hex(slot)+']');at(start+0x40,'push 0x2');rel(start+0x48,0x100fc9f0)
for a,t in {
0x1007bf98:'call DWORD PTR ds:0x102230b0',0x1007bf9e:'push 0x5',0x1007bfa0:'push 0x0',0x1007bfa2:'lea esi,[eax+0x5f]',0x1007bfa5:'call DWORD PTR ds:0x102230b0',0x1007bfae:'cmp eax,0x2',0x1007bfb1:'jge 0x1007bff0',0x1007bfcc:'call DWORD PTR ds:0x102230b0',0x1007bfd5:'mov eax,DWORD PTR [eax*4+0x10212efc]',0x1007bfe0:'push 0x2',
0x1007b983:'sub eax,0x1',0x1007b986:'je 0x1007bbd3',0x1007b98f:'je 0x1007b9c9',0x1007b994:'je 0x1007b9a7',0x1007b9a4:'ret 0x4',0x1007b9bd:'push 0x101bc1d0',0x1007b9c2:'push 0x4',
0x1007b9f1:'movss xmm1,DWORD PTR [ecx+0xfc]',0x1007ba04:'mulsd xmm1,QWORD PTR ds:0x101a1e18',0x1007ba0c:'addsd xmm1,xmm0',0x1007ba10:'cvtpd2ps xmm4,xmm1',0x1007ba14:'movss xmm1,DWORD PTR ds:0x101a13c0',0x1007ba5e:'push DWORD PTR [ecx+0x20c]',0x1007ba64:'push 0x3',0x1007ba66:'push 0x0',
0x1007ba72:'mov ecx,DWORD PTR ds:0x10222ee4',0x1007ba81:'call DWORD PTR [eax+0x20]',0x1007ba92:'cmp DWORD PTR [eax+0x90],edi',0x1007bab3:'call DWORD PTR [edx+0xbc]',0x1007bac7:'push DWORD PTR [eax+0x20c]',0x1007bad0:'push 0x3',0x1007badc:'mov eax,DWORD PTR [ebp-0x58]',0x1007bae2:'mov ecx,DWORD PTR [ebp-0x20]',0x1007bae5:'test eax,eax',0x1007bae7:'cmovne ecx,eax',0x1007baea:'mov DWORD PTR [ebp-0x20],ecx',0x1007baf3:'cmp edi,DWORD PTR [eax+0x90]',0x1007baf9:'jle 0x1007baa0',
0x1007bb00:'je 0x1007be05',0x1007bb06:'mov esi,DWORD PTR [esi+0x7c]',0x1007bb0d:'call DWORD PTR [eax+0xd0]',0x1007bb2b:'or DWORD PTR [edx+0x5b4],0x6',0x1007bb32:'mov BYTE PTR [edx+0x3a8],0x1',0x1007bb39:'push 0x1',0x1007bb3b:'mov DWORD PTR [ecx+0x164],0x0',0x1007bb49:'push DWORD PTR [edx+0x4]',0x1007bb4c:'call DWORD PTR [eax+0x6c]',0x1007bb74:'push 0x101bc1b8',0x1007bb79:'push 0x1',0x1007bbaf:'mov eax,DWORD PTR [eax*4+0x10212f04]',0x1007bbb7:'push 0x0',
0x1007bbd3:'cvttss2si eax,DWORD PTR ds:0x102267c0',0x1007bbdb:'push 0x0',0x1007bbdd:'push 0x1',0x1007bbdf:'push 0x80',0x1007bbe4:'push eax',0x1007bbe8:'mov DWORD PTR [esp],0x42b40000',0x1007bbf8:'je 0x1007bda3',0x1007bc02:'call DWORD PTR [edx+0xd0]',0x1007bc34:'movss xmm4,DWORD PTR ds:0x101a972c',0x1007bc3c:'movss xmm2,DWORD PTR ds:0x101a1f28',0x1007bc4e:'mov DWORD PTR [eax+0x68],0x40a00000',0x1007bc60:'mov DWORD PTR [esp],0xc1200000',0x1007bc6c:'addss xmm0,DWORD PTR ds:0x101a1380',0x1007bc86:'movss xmm0,DWORD PTR [eax+0x34]',0x1007bc99:'mulss xmm0,xmm2',0x1007bc9d:'addss xmm5,DWORD PTR [ecx+0x20]',0x1007bcaf:'addss xmm5,xmm0',0x1007bcd5:'movq QWORD PTR [ecx+0x20],xmm5',0x1007bce7:'mov BYTE PTR [edi+0x50c],0x1',0x1007bcfa:'mov DWORD PTR [edi+0x4f4],eax',0x1007bd00:'mov BYTE PTR [edi+0x500],0x0',
0x1007bd0b:'call DWORD PTR [eax+0x50]',0x1007bd10:'je 0x1007bd56',0x1007bd16:'call DWORD PTR [eax+0x50]',0x1007bd19:'cmp eax,0x1',0x1007bd4d:'mov eax,DWORD PTR [eax*4+0x10212f00]',0x1007bd85:'mov eax,DWORD PTR [eax*4+0x10212f04]',0x1007bdd5:'mov eax,DWORD PTR [eax*4+0x10212f08]',0x1007bddd:'mov eax,DWORD PTR [ebx+0x4]',0x1007bde0:'push 0x1',0x1007bdf1:'call DWORD PTR ds:0x102230b0',0x1007bdfa:'test eax,eax',0x1007bdfc:'je 0x1007be05',0x1007be0b:'ret 0x4',
0x1007be26:'test BYTE PTR [esi+0x2ec],0x80',0x1007be4e:'mov eax,DWORD PTR [eax+0x20c]',0x1007be72:'call DWORD PTR [eax+0xd0]',0x1007be7c:'test DWORD PTR [esi+0x200],0x4000000',0x1007be88:'inc DWORD PTR [edi+0x670]',0x1007be90:'inc DWORD PTR [edi+0x674]',0x1007beb3:'or DWORD PTR [esi+0x2ec],0x80',0x1007bed3:'push 0x101a4068',0x1007bed8:'push 0x1',0x1007beeb:'or DWORD PTR [esi+0x180],0x100',0x1007bef5:'mov DWORD PTR [esi+0x228],0x8',0x1007beff:'mov eax,DWORD PTR [eax+0x19c]',0x1007bf23:'call DWORD PTR [eax+0x54]',0x1007bf3b:'test BYTE PTR [eax+0x1a8],0x20',0x1007bf48:'mov DWORD PTR [esi+0x7c],0x0',0x1007bf4f:'call DWORD PTR [eax+0x144]',0x1007bf60:'comiss xmm0,DWORD PTR [eax+0x164]',0x1007bf67:'jbe 0x1007bf73',0x1007bf69:'mov DWORD PTR [eax+0x164],0x0',0x1007bf7f:'ret 0x8',
0x1007c0b1:'call DWORD PTR ds:0x10223070',0x1007c0bf:'sub eax,0x1e',0x1007c0d0:'lea ecx,[esi+0x184]',0x1007c0ee:'call DWORD PTR [edx+0xd0]',0x1007c109:'movss xmm0,DWORD PTR [eax+0x260]',0x1007c111:'ucomiss xmm0,xmm1',0x1007c115:'test ah,0x44',0x1007c118:'jp 0x1007c134',0x1007c128:'test DWORD PTR [eax+0x1a8],0x4000',0x1007c140:'call DWORD PTR [eax+0x20]',0x1007c152:'mov eax,0x1f',0x1007c159:'mov eax,0x1e',0x1007c169:'mov DWORD PTR [esi+0x214],ebx',0x1007c16f:'cmp eax,0xffffffff',0x1007c172:'jle 0x1007c1b0',0x1007c174:'cmp DWORD PTR [ecx+0x12c],eax',0x1007c17c:'cmp DWORD PTR [esi+0xfc],0x0',0x1007c185:'mov DWORD PTR [ecx+0x134],0x0',0x1007c192:'mov DWORD PTR [ecx+0x12c],eax',0x1007c1a3:'call DWORD PTR [eax+0x1c0]',0x1007c1ad:'ret 0x4',0x1007c1bf:'push 0x101aaefc',0x1007c1d4:'mov DWORD PTR [eax+0x12c],0x0',
0x1007c202:'fstp DWORD PTR [ebp-0x4]',0x1007c205:'cvttss2si eax,DWORD PTR [ebp-0x4]',0x1007c214:'cvtdq2ps xmm0,xmm0',0x1007c218:'movss DWORD PTR [eax+0xb0],xmm0',
0x1007c24e:'call DWORD PTR [eax+0x30]',0x1007c287:'call DWORD PTR ds:0x1022302c',0x1007c290:'cvttss2si eax,DWORD PTR [ebp-0x4]',0x1007c295:'mov DWORD PTR [ebp-0x8],0x43280000',0x1007c2a3:'add eax,eax',0x1007c2a9:'neg eax',0x1007c2ab:'cvtdq2ps xmm0,xmm0',0x1007c2ea:'mov DWORD PTR [eax+0x10c],0x3',0x1007c2f7:'mov DWORD PTR [eax+0x108],0x4',0x1007c304:'mov DWORD PTR [esi+0x31c],0xf7',0x1007c316:'ucomiss xmm0,xmm1',0x1007c31d:'jp 0x1007c332',0x1007c31f:'movss xmm0,DWORD PTR ds:0x102267bc',0x1007c351:'mov DWORD PTR [esi+0x208],0x3f000000',0x1007c35b:'mov DWORD PTR [esi+0x224],0x0',0x1007c365:'mov DWORD PTR [esi+0x304],0x340',0x1007c36f:'call DWORD PTR [eax+0x13c]',
0x1007c388:'call DWORD PTR [eax+0xbc]',0x1007c392:'cmp BYTE PTR [esi+0x1fc],0x0',0x1007c39f:'call DWORD PTR [eax+0x238]',0x1007c3a5:'push DWORD PTR [ebp+0x14]',0x1007c3a8:'movss xmm0,DWORD PTR [ebp+0x10]',0x1007c3b5:'push DWORD PTR [ebp+0xc]',0x1007c3b8:'push DWORD PTR [ebp+0x8]',0x1007c3c2:'ret 0x10',
0x1011926e:'xorps xmm0,XMMWORD PTR ds:0x101a13e0',0x1011927b:'call DWORD PTR ds:0x10222f94',0x10119291:'ret',0x10119320:'jmp DWORD PTR ds:0x10222f94',0x1011a7e3:'xor eax,eax',0x1011a7e5:'cmp DWORD PTR [ebp+0x10],0x1',0x1011a7e9:'sete al',0x1011a7ec:'mov DWORD PTR [ebp+0x10],eax',0x1011a7f0:'jmp DWORD PTR ds:0x10222fd0',0x1011a860:'jmp DWORD PTR ds:0x10222fd4'
}.items():at(a,t)
for a,d in {0x1007b999:0x100bf310,0x1007b9d0:0x10119240,0x1007ba6d:0x1011a7e0,0x1007baa1:0x10119680,0x1007bad7:0x1011a860,0x1007bb1a:0x100125e0,0x1007bbc2:0x100fc9f0,0x1007bbef:0x10087950,0x1007bc13:0x100125e0,0x1007bc2c:0x10119320,0x1007bcee:0x100f91b0,0x1007bd9b:0x100fc9f0,0x1007bde8:0x100fc9f0,0x1007be00:0x1007b870,0x1007be32:0x1008ac70,0x1007be41:0x10087940,0x1007beaa:0x100befc0,0x1007bee0:0x100fc9f0,0x1007bf2b:0x1008ac70,0x1007bfe8:0x100fc9f0,0x1007c0d6:0x10017780,0x1007c0e5:0x100177a0,0x1007c0fe:0x100177a0,0x1007c120:0x100177a0,0x1007c14d:0x100177a0,0x1007c161:0x1000e950,0x1007c19a:0x1000e9e0,0x1007c2db:0x1011a030,0x1007c3bb:0x1008bc50,0x10119289:0x1013dbb3,0x100afa63:0x100fc6c0,0x100afa73:0x100fc6c0}.items():rel(a,d)
assert raw(0x1008ac70,5)==bytes.fromhex('33c0c20400') and raw(0x10087940,3)==bytes.fromhex('c20000')
for a,expected in [(0x101a972c,250.),(0x101a1f28,200.),(0x101a1380,2.),(0x101a13c0,90.),(0x101ab020,-99.),(0x101a1eec,20.)]:assert struct.unpack('<f',raw(a,4))[0]==expected
assert struct.unpack('<d',raw(0x101a1e18,8))[0]==.25 and u(0x101a13e0)==0x80000000
at(0x100afa5e,'push 0x101cdcec');at(0x100afa68,'fstp DWORD PTR ds:0x102267bc')
at(0x100afa6e,'push 0x101cdd00');at(0x100afa78,'fstp DWORD PTR ds:0x102267c0')
for a,text in [(0x101cdcec,'sk_taller_health'),(0x101cdd00,'sk_taller_dmg_punch'),(0x101aaf80,'cof_monsterhumanscale'),(0x101aaf1c,'cof_monsterhumanyawspeed')]:assert raw(a,len(text)+1)==text.encode()+b'\0'
# Precache has ten sound requests, including both pain pointer entries.
rel(0x1007c022,0x10116990)
for a,slot in [(0x1007c027,0x10212f00),(0x1007c032,0x10212f04),(0x1007c03d,0x10212f08),(0x1007c048,0x10212ef4),(0x1007c053,0x10212ef8),(0x1007c05e,0x10212efc),(0x1007c069,0x10212f0c)]:
 at(a,'push DWORD PTR ds:'+hex(slot));rel(a+6,0x10116a30)
for a,pointer,text in [(0x1007c074,0x101bc1b8,'taller/taller_stamp.wav'),(0x1007c07e,0x101bc1fc,'taller/taller_player_impact.wav'),(0x1007c088,0x101bc1d0,'taller/taller_step.wav')]:
 at(a,'push '+hex(pointer));rel(a+5,0x10116a30);assert raw(pointer,len(text)+1)==text.encode()+b'\0'
# Supporting view impulse preserves the distinction between local vuser3 and event branch.
for a,t in {0x100f91c5:'call DWORD PTR [eax+0x20]',0x100f9204:'movzx eax,WORD PTR ds:0x10231f44',0x100f9222:'push 0x10',0x100f9224:'call DWORD PTR ds:0x10223134',0x100f9251:'subss xmm0,xmm1',0x100f9255:'movss DWORD PTR [eax+0x280],xmm0',0x100f926e:'movss DWORD PTR [eax+0x284],xmm0',0x100f9287:'movss DWORD PTR [eax+0x288],xmm0',0x100f9292:'ret 0xc'}.items():at(a,t)
model=e['model_asset'];mb=Path(model['path']).read_bytes()
assert len(mb)==model['size']==515280 and hashlib.sha256(mb).hexdigest()==model['sha256']=='dbbbf958ef055a55054359882750b2ea3dfadf945e349f54c6b0d5344f6bfb05'
assert mb[:244].hex()==model['header_hex'] and mb[:8]==b'IDST\x0a\0\0\0'
n,off=struct.unpack_from('<ii',mb,164);assert n==model['sequence_count']==len(model['sequences'])==8
expected=[('idle',1,4,30.,61,1,[]),('attack',30,1,30.,51,0,[(10,1,'')]),('stamp',31,1,30.,61,0,[(32,2,'')]),('walk',3,1,40.,61,1,[(1,3,''),(30,3,'')]),('turnleft',15,1,30.,31,0,[]),('turnright',16,1,30.,31,0,[]),('death',36,1,30.,31,0,[(20,2001,'')]),('flinch',26,1,30.,31,0,[])]
events=0
for i,(q,want)in enumerate(zip(model['sequences'],expected,strict=True)):
 a=off+176*i;r=mb[a:a+176];assert q['index']==i and q['offset']==a and bytes.fromhex(q['record_hex'])==r
 name=r[:32].split(b'\0')[0].decode();fps,flags,act,weight,ne,ei,frames=struct.unpack_from('<fiiiiii',r,32)
 got=[];assert len(q['events'])==ne
 for j,ev in enumerate(q['events']):
  er=mb[ei+76*j:ei+76*(j+1)];f,c,t=struct.unpack_from('<iii',er);opts=er[12:].split(b'\0')[0].decode()
  assert ev==dict(index=j,offset=ei+76*j,record_hex=er.hex(),frame=f,code=c,type=t,options=opts) and t==0
  got.append((f,c,opts));events+=1
 assert (name,act,weight,fps,frames,flags,got)==want
 assert (q['name'],q['activity'],q['weight'],q['fps'],q['frames'],q['flags'])==want[:6]
assert events==5
nh,ho=struct.unpack_from('<ii',mb,156);assert nh==len(model['hitboxes'])==21
for i,q in enumerate(model['hitboxes']):
 a=ho+32*i;r=mb[a:a+32];bone,group=struct.unpack_from('<ii',r)
 assert q==dict(index=i,offset=a,record_hex=r.hex(),bone=bone,group=group)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==19 and {r['address'][2:]for r in notes}==set(primary)
assert all(r['module']=='server' and r['confidence']=='high' and r['summary_ru'] and r['details_ru'] and all((R/f).is_file()for f in r['evidence_paths'])for r in notes)
print(f'PASS Taller: 19 primary / 23 C / 23 ASM / {rows} byte rows; RTTI/EAT, 23 fields, event1 knockdown/event2 death, last-hit loop, activity selection, lifecycle, 8 sequences/5 events/21 hitboxes. Static only; inherited AI/player reset/runtime remain open.')
