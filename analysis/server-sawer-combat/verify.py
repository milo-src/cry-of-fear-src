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
assert e['primary']=='100279c0 10027a80 10027b20 10027b30 10027b40 10027cc0 10027d30 10027ec0 10027f70 10027f80 10028070 100280b0 10028210 10028440 10028910 10087940 1008ac70 1011f900'.split()
assert len(e['source_c'])==22 and len(e['ranges'])==24 and e['target_executed'] is False
assert struct.unpack('<I',raw(0x101aba70,4))[0]==0x101f9678
assert struct.unpack('<5I',raw(0x101f9678,20))[:4]==(0,0,0,0x1021cc10)
assert raw(0x1021cc18,len(b'.?AVCChainsawBoss@@\0'))==b'.?AVCChainsawBoss@@\0'
for off,d in {0x2c:0x100280b0,0x30:0x10027f80,0x34:0x100bf970,0x38:0x100c1ec0,0x3c:0x100c19a0,0x50:0x10027b40,0x60:0x10028440,0x64:0x10028210,0x6c:0x10027d30,0x70:0x10012910,0x74:0x1008c7e0,0xbc:0x10013550,0x11c:0x10027b60,0x134:0x10027ec0,0x13c:0x100c0200,0x144:0x100876d0,0x16c:0x100155d0,0x170:0x10027b20,0x174:0x10027b30,0x1b0:0x100c1f50,0x1c0:0x10028070,0x1dc:0x10027cc0,0x230:0x10027a80,0x238:0x10027f70}.items():assert struct.unpack('<I',raw(0x101aba74+off,4))[0]==d
assert len(e['field_descriptors'])==17
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']) and n==1 and flags==0
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {f['offset']:f['name']for f in e['field_descriptors']}=={'0xb0':'yaw_speed','0x110':'skin','0x114':'body','0x164':'health','0x170':'takedamage','0x178':'view_ofs','0x350':'m_iClass','0x208':'m_flFieldOfView','0x214':'m_Activity','0x218':'m_IdealActivity','0x21c':'m_LastHitGroup','0x224':'m_MonsterState','0x228':'m_IdealMonsterState','0x180':'m_afConditions','0x2ec':'m_afMemory','0x304':'m_afCapability','0x1fc':'m_bWaitingToDie'}
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];a=0x10000000+nr;name=bytearray()
 while raw(a,1)!=b'\0':name+=raw(a,1);a+=1
 if name==b'monster_bosschainsaw':
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+oi*4,4))[0]
  found.append(dict(name=name.decode(),entry=hex(0x10000000+fr),ordinal=ob+oi))
assert found==e['exports']==[dict(name='monster_bosschainsaw',entry='0x10028910',ordinal=671)]
rel(0x10028910,0x100279c0,0xe9)
for off,t in {0xe:'call DWORD PTR ds:0x10222f9c',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne 0x10027a19',0x32:'push 0x380',0x38:'call DWORD PTR ds:0x10223044',0x48:'mov DWORD PTR [eax],0x101aba74',0x4e:'mov DWORD PTR [eax+0x4],esi',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(0x100279c0+off,t)
for a,ret in [(0x10027b20,8),(0x10027b30,8),(0x1008ac70,4)]:at(a,'xor eax,eax');at(a+2,'ret '+hex(ret))
for a in [0x10027f70,0x10087940]:at(a,'ret 0x0');assert raw(a,3)==b'\xc2\0\0'
# Native jump-table boundaries: unknown groups bypass the normal group-zero branch.
expected_map=[0]*8+[1,2]+[0]*10
assert list(raw(0x100288e8,20))==e['hitgroup_dispatch']['index_bytes']==expected_map
assert [hex(x)for x in struct.unpack('<3I',raw(0x100288dc,12))]==e['hitgroup_dispatch']['targets']==['0x100285b1','0x10028638','0x10028640']
assert [hex(x)for x in struct.unpack('<4I',raw(0x100288fc,16))]==e['difficulty_dispatch']==['0x10028708','0x10028783','0x1002878c','0x1002878c']
assert [len(t['names'])for t in e['sound_arrays']]==[2,3,2,3,1]
for table in e['sound_arrays']:
 for i,(p,name)in enumerate(zip(table['pointers'],table['names'])):
  a=int(p,16);assert struct.unpack('<I',raw(int(table['address'],16)+4*i,4))[0]==a and raw(a,len(name)+1)==name.encode()+b'\0'
for a,text in {0x101abf00:'boss/sawer/chainsaw_loop.wav',0x101abf5c:'models/chainsawguy.mdl',0x101abf74:'boss/sawer/chainsawed_player.wav',0x101abf3c:'models/chainsawguy2.mdl',0x101abf98:'boss/sawer/eye_open.wav',0x101aaf1c:'cof_monsterhumanyawspeed',0x101cdee0:'sk_chainsawboss_health',0x101ce118:'sk_monster_head'}.items():assert raw(a,len(text)+1)==text.encode()+b'\0'
for a,x in {0x101a1380:2.0,0x101a1f20:120.0,0x101a1dd8:0.5,0x101a1390:1.0,0x101ab020:-99.0,0x101a1ea0:3.0}.items():assert struct.unpack('<f',raw(a,4))[0]==x
assert struct.unpack('<d',raw(0x101a1378,8))[0]==0.3
anchors={
# Loop sound/classifier/condition timing.
0x10027a81:'push 0x9',0x10027a83:'push 0x0',0x10027a87:'call DWORD PTR ds:0x102230b0',0x10027a93:'push 0x64',0x10027a95:'push 0x0',0x10027a9a:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x10027aa2:'mov DWORD PTR [esp],0x3f800000',0x10027aa9:'push 0x101abf00',0x10027aae:'push 0x0',0x10027b40:'mov ecx,DWORD PTR [ecx+0x350]',0x10027b46:'mov eax,0x7',0x10027b4d:'cmovne eax,ecx',0x10027cd0:'cmp eax,0x1e',0x10027ce3:'comiss xmm0,DWORD PTR [ecx]',0x10027ce6:'jb 0x10027cee',0x10027ce8:'or edx,0x300',0x10027cf2:'cmp eax,0x1a',0x10027d02:'comiss xmm0,DWORD PTR [esi+0x378]',0x10027d09:'jbe 0x10027cf0',0x10027d0b:'addss xmm0,DWORD PTR ds:0x101a1380',0x10027d13:'movss DWORD PTR [esi+0x378],xmm0',
# Killed first-entry gates and callback ordering.
0x10027d36:'test BYTE PTR [esi+0x2ec],0x80',0x10027d3d:'je 0x10027d5b',0x10027d49:'je 0x10027ebb',0x10027d69:'call DWORD PTR ds:0x1022305c',0x10027d82:'call DWORD PTR [eax+0xd0]',0x10027d8c:'test DWORD PTR [esi+0x200],0x4000000',0x10027d98:'inc DWORD PTR [edi+0x670]',0x10027da0:'inc DWORD PTR [edi+0x674]',0x10027dc5:'push 0x20',0x10027dca:'mov DWORD PTR [esp+0x4],0x0',0x10027dd2:'mov DWORD PTR [esp],0x0',0x10027dd9:'push 0x101abf00',0x10027dde:'push 0x0',0x10027df1:'or DWORD PTR [esi+0x2ec],0x80',0x10027e11:'push 0x101a4068',0x10027e16:'push 0x1',0x10027e29:'or DWORD PTR [esi+0x180],0x100',0x10027e33:'mov DWORD PTR [esi+0x228],0x8',0x10027e3d:'mov eax,DWORD PTR [eax+0x19c]',0x10027e61:'call DWORD PTR [eax+0x54]',0x10027e70:'jne 0x10027d4f',0x10027e79:'test BYTE PTR [eax+0x1a8],0x20',0x10027e86:'mov DWORD PTR [esi+0x7c],0x0',0x10027e8d:'call DWORD PTR [eax+0x144]',0x10027e9e:'comiss xmm0,DWORD PTR [eax+0x164]',0x10027ea5:'jbe 0x10027eb1',0x10027ea7:'mov DWORD PTR [eax+0x164],0x0',0x10027eb1:'mov DWORD PTR [esi+0x228],0x8',0x10027ebd:'ret 0x8',
# Think and yaw conversion.
0x10027ec0:'cmp BYTE PTR [ecx+0x368],0x0',0x10027ed2:'comiss xmm0,DWORD PTR [ecx+0x36c]',0x10027ed9:'jbe 0x10027eef',0x10027ede:'mov DWORD PTR [eax+0x114],0x1',0x10027ee8:'mov BYTE PTR [ecx+0x368],0x1',0x10027eef:'cmp DWORD PTR [ecx+0x214],0x19',0x10027f04:'mov DWORD PTR [eax+0x110],0x0',0x10027f11:'cmp DWORD PTR [edx+0x110],0x1',0x10027f2d:'jnp 0x10027f3c',0x10027f2f:'mov DWORD PTR [edx+0xb0],0x0',0x10027f3d:'cmp DWORD PTR [edx+0x110],0x0',0x10027f59:'jnp 0x10027f65',0x10027f5b:'mov DWORD PTR [edx+0xb0],0x42f00000',0x10028075:'push 0x101aaf1c',0x1002807c:'call DWORD PTR ds:0x1022302c',0x10028082:'fstp DWORD PTR [ebp-0x4]',0x10028085:'cvttss2si eax,DWORD PTR [ebp-0x4]',0x10028094:'cvtdq2ps xmm0,xmm0',0x10028098:'movss DWORD PTR [eax+0xb0],xmm0',
# Model and sound precache loops.
0x10027f8b:'je 0x10027f9c',0x10027f9c:'mov eax,0x101abf5c',0x10027fb0:'push DWORD PTR [esi+0x1021202c]',0x10027fc1:'cmp esi,0xc',0x10027fc6:'push DWORD PTR ds:0x10212038',0x10027fe0:'push DWORD PTR [esi+0x10212010]',0x10027ff1:'cmp esi,0x8',0x10028000:'push DWORD PTR [esi+0x10212018]',0x10028011:'cmp esi,0xc',0x10028020:'push DWORD PTR [esi+0x10212024]',0x10028031:'cmp esi,0x8',0x10028036:'push 0x101abf74',0x10028040:'push 0x101abf3c',0x1002804a:'push 0x101abf00',0x10028054:'push 0x101abf98',
# Spawn exact bounds, zero-only HP, base init before extras.
0x100280ce:'call DWORD PTR [eax+0x30]',0x100280ee:'push 0x101abf5c',0x100280f9:'call DWORD PTR ds:0x10222f50',0x10028102:'mov DWORD PTR [ebp-0xc],0x41800000',0x1002810c:'mov DWORD PTR [ebp-0x8],0x41800000',0x10028116:'mov DWORD PTR [ebp-0x4],0x42c80000',0x1002811d:'mov DWORD PTR [ebp-0x18],0xc1800000',0x10028128:'mov DWORD PTR [ebp-0x14],0xc1800000',0x10028137:'mov DWORD PTR [ebp-0x10],0x0',0x1002814d:'mov DWORD PTR [eax+0x10c],0x3',0x1002815a:'mov DWORD PTR [eax+0x108],0x4',0x10028167:'mov DWORD PTR [esi+0x31c],0xf7',0x10028180:'jp 0x10028195',0x10028182:'movss xmm0,DWORD PTR ds:0x10226734',0x100281a0:'mov DWORD PTR [ebp-0x10],0x41e00000',0x100281b4:'mov DWORD PTR [esi+0x208],0x3f000000',0x100281be:'mov DWORD PTR [esi+0x224],0x0',0x100281c8:'mov DWORD PTR [esi+0x304],0x7c0',0x100281d2:'call DWORD PTR [eax+0x13c]',0x100281d8:'mov DWORD PTR [esi+0x37c],0x0',0x100281eb:'addss xmm0,DWORD PTR ds:0x101a1380',0x100281f3:'mov BYTE PTR [esi+0x368],0x0',0x100281fa:'movss DWORD PTR [esi+0x36c],xmm0',
# TakeDamage: exact bits, force before reduction, ordered lethal transition.
0x10028219:'cmp DWORD PTR [ebp+0x14],0x2',0x10028223:'jne 0x100283aa',0x10028246:'addss xmm0,DWORD PTR [ecx+0xc4]',0x10028253:'mulss xmm0,xmm1',0x10028257:'subss xmm4,xmm0',0x100282a5:'addss xmm1,xmm0',0x100282b6:'addss xmm1,xmm0',0x100282e7:'jp 0x100282f9',0x100282ef:'movss xmm1,DWORD PTR ds:0x101a1390',0x10028301:'divss xmm0,xmm2',0x1002835a:'fstp DWORD PTR [esp+0xc]',0x1002838a:'mulsd xmm0,QWORD PTR ds:0x101a1378',0x1002839c:'movq QWORD PTR [ecx+0x20],xmm1',0x100283a1:'mov DWORD PTR [ecx+0x28],eax',0x100283aa:'cmp DWORD PTR [eax+0x110],0x1',0x100283b3:'xorps xmm0,xmm0',0x100283d3:'cmp BYTE PTR [esi+0x1fc],0x0',0x100283e0:'call DWORD PTR [eax+0x238]',0x100283ef:'comiss xmm0,DWORD PTR [eax+0x164]',0x100283f6:'jb 0x1002841b',0x100283fc:'call DWORD PTR [eax+0x16c]',0x1002840d:'push 0x1a',0x1002840f:'call DWORD PTR [eax+0x1b0]',0x10028435:'ret 0x10',
# TraceAttack geometry, switch and per-hit integer accumulation.
0x10028478:'and eax,0x4000000',0x10028483:'addss xmm0,xmm0',0x1002849c:'call DWORD PTR [eax+0xd0]',0x10028519:'jp 0x10028523',0x1002852b:'divss xmm0,xmm1',0x10028559:'comiss xmm2,xmm1',0x1002855c:'jbe 0x1002857a',0x1002855e:'cmp DWORD PTR [esi+0x214],0x19',0x10028567:'cmp DWORD PTR [esp+0x1c],0x0',0x1002856e:'mov DWORD PTR [edi+0x34],0x9',0x1002858c:'jnp 0x100288d0',0x10028595:'mov DWORD PTR [esi+0x21c],eax',0x1002859e:'cmp eax,0x13',0x100285a1:'ja 0x10028622',0x100285a3:'movzx eax,BYTE PTR [eax+0x100288e8]',0x100285aa:'jmp DWORD PTR [eax*4+0x100288dc]',0x100285ba:'movd xmm0,DWORD PTR [esi+0x37c]',0x100285c2:'cvtdq2ps xmm0,xmm0',0x100285c5:'addss xmm0,DWORD PTR [esp+0x10]',0x100285cb:'cvttss2si eax,xmm0',0x100285cf:'mov DWORD PTR [esi+0x37c],eax',0x100285f0:'mov DWORD PTR [esp],0x40000000',0x100285f7:'call DWORD PTR [eax+0x70]',0x10028619:'movss DWORD PTR [esp+0x30],xmm0',0x10028622:'mov eax,ds:0x10222efc',0x1002862b:'ja 0x10028800',0x10028631:'jmp DWORD PTR [eax*4+0x100288fc]',0x10028638:'movss DWORD PTR [esp+0x10],xmm2',0x10028640:'cmp DWORD PTR [esi+0x214],0x19',0x10028647:'jne 0x100285ba',0x1002864d:'cmp DWORD PTR [edx+0x110],0x1',0x10028654:'jne 0x100285d5',0x1002865a:'push 0x9',0x1002865c:'push 0x0',0x10028668:'lea ebx,[eax+0x5f]',0x10028674:'cmp eax,0x2',0x10028677:'jge 0x100286b6',0x1002868e:'push 0x1',0x10028690:'push 0x0',0x1002869b:'mov eax,DWORD PTR [eax*4+0x10212024]',0x100286bc:'movss xmm0,DWORD PTR ds:0x10226884',0x100286c6:'movss DWORD PTR [esp+0x1c],xmm0',0x100286e6:'push 0xc3',
# Thresholds, activity and distinct reset/sound ordering.
0x10028708:'cmp DWORD PTR [esi+0x37c],0x32',0x1002870f:'jl 0x10028800',0x10028715:'cmp DWORD PTR [esi+0x214],0x19',0x1002871c:'je 0x10028800',0x10028727:'mov DWORD PTR [eax+0x110],0x1',0x10028744:'push 0x19',0x10028746:'call DWORD PTR [eax+0x1b0]',0x10028756:'mov DWORD PTR [esi+0x37c],0x0',0x1002876f:'push 0x101abf98',0x10028783:'cmp DWORD PTR [esi+0x37c],0x46',0x1002878c:'cmp DWORD PTR [esi+0x37c],0x78',0x10028793:'jl 0x10028800',0x1002879c:'je 0x10028800',0x100287a3:'mov DWORD PTR [eax+0x110],0x1',0x100287c0:'push 0x19',0x100287e1:'push 0x101abf98',0x100287f3:'mov DWORD PTR [esi+0x37c],0x0',
# Final effects and accumulator gates. TraceBleed receives all six slots.
0x10028803:'cmp ebx,0x2',0x10028806:'je 0x1002881f',0x1002880b:'cmp DWORD PTR [eax+0x110],0x1',0x10028817:'movss DWORD PTR [esp+0x10],xmm1',0x10028830:'mulss xmm0,DWORD PTR ds:0x101a1ea0',0x10028853:'call DWORD PTR [eax+0x70]',0x1002887a:'push ebx',0x1002887b:'push edi',0x1002889e:'movss xmm0,DWORD PTR [esp+0x28]',0x100288a9:'call DWORD PTR [eax+0x74]',0x100288ac:'cmp ebx,0x2',0x100288af:'je 0x100288b7',0x100288b1:'cmp DWORD PTR [edi+0x34],0x9',0x100288b5:'jne 0x100288d0',0x100288bd:'push ebx',0x100288c4:'push esi',0x100288c5:'push DWORD PTR [ebp+0x8]',0x100288d6:'ret 0x1c',
# Blood wrapper, skill writes and supporting accumulator.
0x1011f903:'movss xmm0,DWORD PTR [ebp+0x1c]',0x1011f911:'movss xmm0,DWORD PTR [ebp+0x20]',0x1011f91b:'movss xmm0,DWORD PTR [ebp+0x24]',0x1011f925:'cvttss2si eax,DWORD PTR [ebp+0x18]',0x1011f92b:'push DWORD PTR [ebp+0x14]',0x1011f92e:'lea eax,[ebp+0x8]',0x1011f931:'push 0x10222f28',0x1011f940:'ret',0x100afbdb:'fstp DWORD PTR ds:0x10226734',0x100afdd1:'fstp DWORD PTR ds:0x10226884',0x100afe84:'fstp DWORD PTR ds:0x10226884',0x1011b64e:'or DWORD PTR ds:0x10231f3c,eax',0x1011b65a:'je 0x1011b682',0x1011b669:'mov DWORD PTR ds:0x10231f34,esi'
}
for a,t in anchors.items():at(a,t)
calls=[(0x10027ab6,0x100fc9f0),(0x10027cc3,0x100bf880),(0x10027d42,0x1008ac70),(0x10027d51,0x10087940),(0x10027dba,0x100befc0),(0x10027de6,0x100fc9f0),(0x10027e1e,0x100fc9f0),(0x10027e69,0x1008ac70),(0x10027fa3,0x10116990),(0x10027fb6,0x10116a30),(0x10027fcc,0x10116a30),(0x10027fe6,0x10116a30),(0x10028006,0x10116a30),(0x10028026,0x10116a30),(0x1002803b,0x10116a30),(0x10028045,0x10116990),(0x1002804f,0x10116a30),(0x10028059,0x10116a30),(0x1002813e,0x1011a030),(0x10028341,0x10087da0),(0x10028404,0x100c1a70),(0x1002842c,0x1008bc50),(0x100284b1,0x10119320),(0x10028611,0x1011f900),(0x100286ae,0x100fc9f0),(0x100286fe,0x1011f900),(0x1002873b,0x100c1a70),(0x1002877c,0x100fc9f0),(0x100287b7,0x100c1a70),(0x100287ee,0x100fc9f0),(0x1002886d,0x1011f900),(0x100288c8,0x1011b640),(0x1011f937,0x10117770),(0x100afbd6,0x100fc6c0),(0x100afdcc,0x100fc6c0),(0x100afe7f,0x100fc6c0)]
for a,d in calls:rel(a,d)
rel(0x10027f65,0x100c0430,0xe9)
# Reparse model descriptors and every retained event/hitbox from the original asset.
m=e['model_asset'];mb=Path(m['path']).read_bytes()
assert hashlib.sha256(mb).hexdigest()==m['sha256']=='c561ed38050f476dca8a383a48fa0e742474ba055246b266ba2cac247561a6c0'
assert len(mb)==m['size']==1313068 and mb[:244]==bytes.fromhex(m['header_hex']) and mb[:8]==b'IDST\x0a\0\0\0'
assert struct.unpack_from('<i',mb,72)[0]==len(mb)
n,off=struct.unpack_from('<ii',mb,164);assert n==m['sequence_count']==len(m['sequences'])==10
names=['idle','turnleft','turnright','flinch','attack1','attack2','attack3','walk','run','hurt']
acts=[1,15,16,26,30,30,30,3,3,25];fps=[30,36,28,36,30,38,34,45,55,30];frames=[101,21,21,21,51,61,51,41,31,181]
expected_events={4:[(25,1,'')],5:[(26,1,'')],6:[(28,1,'')],7:[(10,1004,'common/npc_step1.wav'),(30,1004,'common/npc_step1.wav')],8:[(7,1004,'common/npc_step1.wav'),(22,1004,'common/npc_step1.wav')],9:[(179,1021,'0')]}
for i,q in enumerate(m['sequences']):
 a=off+176*i;r=mb[a:a+176];assert q['index']==i and q['offset']==a and bytes.fromhex(q['record_hex'])==r
 assert r[:32].split(b'\0')[0].decode()==q['name']==names[i]
 assert struct.unpack_from('<fiii',r,32)==(q['fps'],q['flags'],q['activity'],q['weight'])==(fps[i],int(i in[0,7,8]),acts[i],1)
 assert struct.unpack_from('<i',r,56)[0]==q['frames']==frames[i]
 ne,ei=struct.unpack_from('<ii',r,48);assert ne==len(q['events'])==len(expected_events.get(i,[]))
 for j,ev in enumerate(q['events']):
  er=mb[ei+76*j:ei+76*(j+1)];assert bytes.fromhex(ev['record_hex'])==er and ev['index']==j and ev['offset']==ei+76*j
  assert struct.unpack_from('<iii',er)==(ev['frame'],ev['code'],ev['type'])
  assert er[12:].split(b'\0')[0].decode()==ev['options']
  assert(ev['frame'],ev['code'],ev['options'])==expected_events[i][j]
nh,ho=struct.unpack_from('<ii',mb,156);assert nh==len(m['hitboxes'])==23
for i,q in enumerate(m['hitboxes']):
 r=mb[ho+32*i:ho+32*(i+1)];assert q['index']==i and q['offset']==ho+32*i and bytes.fromhex(q['record_hex'])==r
 assert struct.unpack_from('<ii',r)==(q['bone'],q['group'])
assert [(q['index'],q['bone'],q['group'])for q in m['hitboxes']if q['group']in[8,9]]==[(21,22,8),(22,23,9)]
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==18 and {q['address'][2:]for q in cards}==set(e['primary']) and all(q['subsystem']=='monsters'for q in cards)
print(f'PASS Sawer combat: 18 primary / 22 C / 24 ASM / {rows} byte rows; RTTI/EAT, 17 fields, native hitgroup/difficulty tables, skill writes, lifecycle/death/TraceAttack/TakeDamage, 10 model sequences/8 events/23 hitboxes; inherited AI/persistence/runtime open')
