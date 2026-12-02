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
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
assert e['primary']=='100af610 100c8a20 100f14c0'.split()
assert not e['target_executed'] and len(e['ranges'])==len(e['source_c'])==6
for r in e['rtti']:
 assert struct.unpack('<I',raw(int(r['vptr'],16)-4,4))[0]==int(r['col'],16)
 cf=struct.unpack('<IIIII',raw(int(r['col'],16),20));assert cf[3:]==(int(r['type'],16),int(r['hierarchy'],16));assert string(cf[3]+8)==r['name']
 hd=struct.unpack('<IIII',raw(cf[4],16));assert hd[2]==len(r['bases'])
 for i,q in enumerate(r['bases']):
  bd=struct.unpack('<I',raw(hd[3]+4*i,4))[0];assert bd==int(q['descriptor'],16)
  ty,n,m,p,v,flags=struct.unpack('<IIiiiI',raw(bd,24));assert string(ty+8)==q['name'];assert(m,p,v,flags)==(q['mdisp'],q['pdisp'],q['vdisp'],q['attributes'])==(0,-1,0,64)
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];base=struct.unpack_from('<I',blob,nt+52)[0]
sh=nt+24+struct.unpack_from('<H',blob,nt+20)[0]
secs=[struct.unpack_from('<8sIIIIIIHHI',blob,sh+40*i)for i in range(struct.unpack_from('<H',blob,nt+6)[0])]
assert [(q['address'],q['size'])for q in e['zero_fill_storage']]==[('0x10222f34',12)]
for q in e['zero_fill_storage']:
 a=int(q['address'],16);s=next(s for s in secs if base+s[2]<=a and a+q['size']<=base+s[2]+s[1]);assert a>=base+s[2]+s[3] and q['file_backed']is False
 assert (q['section']['virtual_size'],int(q['section']['rva'],16),q['section']['raw_size'],q['section']['raw_offset'])==(s[1],s[2],s[3],s[4])
expected={
0x100af617:'mov esi,DWORD PTR [ebp+0x8]',0x100af61b:'push esi',0x100af623:'add esp,0x4',0x100af628:'jne 0x100af633',0x100af62a:'xor ecx,ecx',0x100af631:'jmp 0x100af63b',0x100af633:'lea ecx,[edx+0x80]',0x100af63b:'movss xmm2,DWORD PTR [ecx+0x8]',0x100af640:'xorps xmm0,xmm0',0x100af648:'addss xmm2,xmm0',0x100af64c:'addss xmm1,xmm0',0x100af658:'addss xmm0,DWORD PTR ds:0x101a1390',0x100af663:'movq QWORD PTR [ecx+0x8],xmm2',0x100af670:'mov DWORD PTR [ecx+0x10],eax',0x100af67e:'movq QWORD PTR [ecx+0x74],xmm0',0x100af688:'mov DWORD PTR [ecx+0x7c],eax',0x100af696:'movq QWORD PTR [ecx+0x20],xmm0',0x100af6a0:'mov DWORD PTR [ecx+0x28],eax',0x100af6aa:'cmove edi,eax',0x100af6ad:'movq xmm0,QWORD PTR [edi+0x50]',0x100af6b2:'movq QWORD PTR [ecx+0x50],xmm0',0x100af6ba:'mov DWORD PTR [ecx+0x58],eax',0x100af6c9:'movq QWORD PTR [ecx+0x68],xmm0',0x100af6d3:'mov DWORD PTR [ecx+0x70],eax',0x100af6d9:'mov DWORD PTR [eax+0xa0],0x1',0x100af6eb:'movq QWORD PTR [esi+0x618],xmm0',0x100af6f6:'mov DWORD PTR [esi+0x620],eax',0x100af6fc:'mov eax,edx',0x100af702:'ret 0x4',
0x100c8a29:'push ebx',0x100c8a2a:'mov esi,ecx',0x100c8a37:'call DWORD PTR [edx+0x20]',0x100c8a3c:'je 0x100c8a6a',0x100c8a3e:'mov ecx,DWORD PTR [edi+0x24c]',0x100c8a46:'je 0x100c8a6a',0x100c8a4e:'mov DWORD PTR [esp],0x0',0x100c8a55:'push 0x3',0x100c8a5d:'push ebx',0x100c8a60:'push ebx',0x100c8a61:'push eax',0x100c8a67:'add esp,0x14',0x100c8a6a:'mov eax,edi',0x100c8a70:'ret 0x4',
0x100f14cb:'push esi',0x100f14cc:'mov edi,ecx',0x100f14d5:'jne 0x100f14df',0x100f14dc:'ret 0x4',0x100f14e0:'push 0xcf',0x100f14e5:'push 0x10217fe8',0x100f14ea:'push edi',0x100f14eb:'push 0x101db5e4',0x100f14f0:'mov ecx,esi',0x100f14fd:'mov ebx,eax',0x100f14ff:'mov ecx,DWORD PTR [ecx+0x9c]',0x100f1505:'cmp DWORD PTR [ecx+0x52c],0x0',0x100f150c:'jne 0x100f15b3',0x100f1512:'add ecx,0x530',0x100f1519:'push 0x101db5f4',0x100f151e:'push 0x1',0x100f1520:'call DWORD PTR ds:0x1022303c',0x100f1526:'push edi',0x100f152e:'add esp,0x10',0x100f1533:'jne 0x100f153e',0x100f1535:'xor ecx,ecx',0x100f153c:'jmp 0x100f1546',0x100f153e:'lea ecx,[edx+0x80]',0x100f1546:'movss xmm2,DWORD PTR [ecx+0x8]',0x100f1553:'addss xmm2,xmm0',0x100f1557:'addss xmm1,xmm0',0x100f1560:'addss xmm0,DWORD PTR ds:0x101a1390',0x100f156e:'movq QWORD PTR [ecx+0x8],xmm2',0x100f157b:'mov DWORD PTR [ecx+0x10],eax',0x100f1585:'cmove esi,eax',0x100f158d:'movq QWORD PTR [ecx+0x50],xmm0',0x100f1595:'mov DWORD PTR [ecx+0x58],eax',0x100f15a0:'movq QWORD PTR [edi+0x618],xmm0',0x100f15ab:'mov DWORD PTR [edi+0x620],eax',0x100f15b1:'jmp 0x100f15b6',
0x100f15b6:'mov DWORD PTR [ecx+0x7c],0x0',0x100f15c0:'movq xmm0,QWORD PTR [ecx+0x74]',0x100f15c5:'movq QWORD PTR [ecx+0x50],xmm0',0x100f15cd:'mov DWORD PTR [ecx+0x58],eax',0x100f15d3:'mov DWORD PTR [eax+0xa0],0x1',0x100f15e0:'mov DWORD PTR [edi+0x31c],0xf7',0x100f15ea:'mov eax,DWORD PTR [eax+0xb4]',0x100f15f0:'mov ds:0x10222ef8,eax',0x100f15f8:'test DWORD PTR [eax+0x1a8],0x4000',0x100f1602:'je 0x100f1637',0x100f160e:'push ecx',0x100f1635:'jmp 0x100f1668',0x100f1641:'push ecx',0x100f1668:'push ecx',0x100f1669:'push eax',
0x100f1675:'push 0x101be9f4',0x100f167a:'push 0x101db584',0x100f1685:'call DWORD PTR ds:0x10223128',0x100f1691:'cmp DWORD PTR [edi+0x24ec],0x0',0x100f169e:'je 0x100f16a7',0x100f16a5:'jmp 0x100f16ac',0x100f16ac:'push 0x101a1d74',0x100f16b2:'call DWORD PTR ds:0x10223128',0x100f16c3:'je 0x100f16fb',0x100f16c7:'call DWORD PTR [eax+0x20]',0x100f16cc:'jne 0x100f16fb',0x100f16ce:'cmp BYTE PTR [edi+0x43c],0x0',0x100f16de:'jne 0x100f16e7',0x100f16e5:'jmp 0x100f16ec',0x100f16ec:'push 0x101a1470',0x100f16f2:'call DWORD PTR ds:0x10223128',
0x100f16fe:'push 0x101cb728',0x100f1709:'call DWORD PTR ds:0x10223030',0x100f1710:'push 0x101a1c8c',0x100f1716:'call DWORD PTR ds:0x10223128',0x100f171f:'push 0x101cb740',0x100f172a:'call DWORD PTR ds:0x10223030',0x100f1731:'push 0x101a1c90',0x100f1737:'call DWORD PTR ds:0x10223128',0x100f1740:'push 0x101cb754',0x100f174b:'call DWORD PTR ds:0x10223030',0x100f1752:'push 0x101a1c94',0x100f1758:'call DWORD PTR ds:0x10223128',0x100f175e:'add esp,0x30',0x100f1763:'push DWORD PTR [edi+0x2334]',
0x100f176e:'mov eax,DWORD PTR [edi+0x2310]',0x100f1776:'je 0x100f178a',0x100f1779:'mov DWORD PTR [esp],0x3f800000',0x100f1782:'push 0x1',0x100f1784:'push eax',0x100f1798:'movss DWORD PTR ds:0x10226478,xmm0',0x100f17a0:'call DWORD PTR ds:0x1022302c',0x100f17a6:'mov eax,ds:0x10223188',0x100f17ae:'fstp DWORD PTR ds:0x10231f64',0x100f17b4:'mov BYTE PTR ds:0x10226476,0x1',0x100f17bb:'movss xmm0,DWORD PTR [eax]',0x100f17bf:'mov eax,ebx',0x100f17c2:'movss DWORD PTR [edi+0x614],xmm0',0x100f17ca:'movss DWORD PTR [edi+0x438],xmm0',0x100f17d7:'ret 0x4',
0x1011a033:'push DWORD PTR [ebp+0x10]',0x1011a039:'push DWORD PTR [ebp+0xc]',0x1011a03c:'push DWORD PTR [eax+0x20c]',0x1011a042:'call DWORD PTR ds:0x10222f5c',0x100f39f9:'push 0xa',0x100f39fd:'mov DWORD PTR [esi+0x2334],eax',0x100f3a0f:'push 0x101a1d78',0x100f3a1a:'call DWORD PTR ds:0x10223128',0x100ea5cf:'mov DWORD PTR [ecx+0x2310],eax',0x100ea5d5:'setne al',0x100ea5d8:'mov BYTE PTR [ecx+0x231c],al',0x100ea5de:'movss DWORD PTR [ecx+0x2320],xmm0',0x100ea5e6:'mov DWORD PTR [ecx+0x2314],0x1',0x100ea5f1:'ret 0xc'
}
for a,stackoff,bits in [(0x100f1607,-12,0x41800000),(0x100f160f,-8,0x41800000),(0x100f1619,-4,0x41900000),(0x100f1620,-24,0xc1800000),(0x100f1627,-20,0xc1800000),(0x100f162e,-16,0xc1900000),(0x100f163a,-24,0x41800000),(0x100f1642,-20,0x41800000),(0x100f164c,-16,0x42100000),(0x100f1653,-12,0xc1800000),(0x100f165a,-8,0xc1800000),(0x100f1661,-4,0xc2100000)]:expected[a]=f'mov DWORD PTR [ebp-{abs(stackoff):#x}],{bits:#x}'
for a,t in expected.items():at(a,t)
calls={0x100af61c:0x100df180,0x100c8a2c:0x100af610,0x100c8a62:0x10101ff0,0x100f14ce:0x100c19a0,0x100f14f2:0x10117010,0x100f1527:0x100df180,0x100f166a:0x1011a030,0x100f1769:0x100f39e0,0x100f1785:0x100ea5c0,0x100f3a03:0x1017c488,0x100f3a29:0x1013dbb3}
for a,d in calls.items():rel(a,d)
pr=[(int(q['start'],16),int(q['end_exclusive'],16))for q in e['ranges']if q['entry'][2:]in e['primary']]
branches={a:t for a,t in ins.items()if any(lo<=a<hi for lo,hi in pr)and t.startswith('j')}
assert set(branches)<=set(expected),set(branches)-set(expected)
assert [q['value']for q in e['literals']]==['PLAYER','No Landmark:%s\n','hl','1','0','slj','low','cof_walksteptime','cof_runsteptime','cof_sprintsteptime','asd','bsd','csd','jh','sv_cheats']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert struct.unpack('<f',raw(0x101a1390,4))[0]==e['origin_z_increment']['value']==1.0
tables={}
for t in e['vtables']:
 a=int(t['address'],16);slots={int(s['offset'],16):int(s['target'],16)for s in t['slots']};tables[a]=slots
 for off,target in slots.items():assert struct.unpack('<I',raw(a+off,4))[0]==target
assert tables=={0x101de3b0:{0x20:0x100fc430,0x60:0x100af610},0x101d608c:{0x20:0x100c90b0,0x60:0x100c8a20},0x101a4da8:{0x3c:0x100f14c0}}
assert [r['name']for r in e['rtti']]==['.?AVCHalfLifeRules@@','.?AVCHalfLifeMultiplay@@','.?AVCBasePlayer@@']
assert [[x['name']for x in r['bases']]for r in e['rtti']]==[['.?AVCHalfLifeRules@@','.?AVCGameRules@@'],['.?AVCHalfLifeMultiplay@@','.?AVCGameRules@@'],['.?AVCBasePlayer@@','.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']]
assert fields=={**{('ENTVARS',k):v for k,v in {8:'origin',0x20:'velocity',0x50:'angles',0x68:'punchangle',0x74:'v_angle',0xa0:'fixangle',0xb4:'modelindex',0x1cc:'target',0x1a8:'flags'}.items()},('MONSTER',0x31c):'m_bloodColor',**{('PLAYER',k):v for k,v in {0x24ec:'m_fLongJump',0x2310:'m_strCurrentMp3',0x2318:'m_fMp3FadeTime',0x231c:'m_bMp3ShouldLoop',0x2320:'m_fMp3FadeInTime',0x2334:'m_iJumpHeight',0x618:'m_vPreviousOrigin',0x614:'m_flNextDistanceCheckTime',0x43c:'m_bLowHealth',0x438:'m_flNextTimeTakenCheck'}.items()}}
pt=e['player_reader_table'];assert pt==dict(address='0x10217fe8',count=207,record_size=16,has_pending2314=False)
assert all(struct.unpack('<IIIhH',raw(0x10217fe8+16*i,16))[2]!=0x2314 for i in range(207))
# Cross-check SDK 32-bit save metadata offsets independently of field names in prose.
assert 11*4+16*(32+32+4+3*4)==0x52c and 0x52c+4==0x530
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for addr,name in {0x10222f5c:'pfnSetSize',0x1022303c:'pfnAlertMessage',0x10223128:'pfnSetPhysicsKeyValue',0x10223030:'pfnCVarGetString',0x1022302c:'pfnCVarGetFloat'}.items():assert names[(addr-0x10222f48)//4]==name
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==3 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS player placement/Restore: 3 primary + 3 support bodies; 6 C /6 ASM /{rows} byte rows; all {len(branches)} primary branches; {len(expected)} instruction checkpoints; rules/member ABI, no-landmark overwrite, hull, physics/music and reader result side effects verified. Static only.')
