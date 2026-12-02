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
assert e['primary']==['1005a550','1005a820','1005bc60','1005c240'] and not e['target_executed']
assert len(e['source_c'])==4 and len(e['ranges'])==8
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
def seq(lo,hi):return [t for a,t in sorted(ins.items())if lo<=a<hi]
# Both independently read MP5 prefixes: exact duplicated key lookup/conversion/empty branches.
for delta in [0,0x2d0]:
 for a,t in {
  0x1005a55a:'mov esi,ecx',0x1005a562:'add eax,DWORD PTR [esi+0x110]',0x1005a568:'mov ecx,DWORD PTR [esi+0x160]',
  0x1005a56f:'push 0x101aec48',0x1005a5a3:'push 0x101aec48',0x1005a5d4:'push 0x101aec5c',0x1005a604:'push 0x101aec5c',0x1005a635:'push 0x101aec6c',0x1005a665:'push 0x101aec6c',0x1005a696:'push 0x101aec7c',0x1005a6c6:'push 0x101aec7c',
  0x1005a5b3:'fstp DWORD PTR [esi+0x17c]',0x1005a614:'fstp DWORD PTR [esi+0x180]',0x1005a675:'fstp DWORD PTR [esi+0x184]',0x1005a6d9:'mov DWORD PTR [esi+0x188],eax'
 }.items():at(a+delta,t)
 for a,end in [(0x1005a589,0x1005a5bc),(0x1005a5ea,0x1005a61d),(0x1005a64b,0x1005a67e),(0x1005a6ac,0x1005a6df)]:at(a+delta,f'je {hex(end+delta)}')
 for a,d in [(a,0x100dff70)for a in [0x1005a574,0x1005a5a8,0x1005a5d9,0x1005a609,0x1005a63a,0x1005a66a,0x1005a69b,0x1005a6cb]]+[(a,0x1016f5ec)for a in [0x1005a5ae,0x1005a60f,0x1005a670]]+[(0x1005a6d1,0x1016b55e)]:rel(a+delta,d)
 prefix=seq(0x1005a550+delta,0x1005a6df+delta)
 assert prefix.count('mov ecx,DWORD PTR [esi+0x160]')==8
 assert prefix.count('add eax,DWORD PTR [esi+0x110]')==8
 assert prefix.count('sub eax,edx')==4 and prefix.count('test cl,cl')==4
# Message entry points, payload accesses and recipient reloads.
for start,end in [(0x1005a6df,0x1005a786),(0x1005a9af,0x1005aa6c)]:
 x=seq(start,end)
 assert x.count('push DWORD PTR [eax+0x20c]')==2
 assert [t for t in x if t.startswith('call ')]==[
  'call DWORD PTR ds:0x10223000',*['call DWORD PTR ds:0x1022301c']*3,*['call DWORD PTR ds:0x10223008']*2,'call DWORD PTR ds:0x10223004',
  'call DWORD PTR ds:0x10223000','call DWORD PTR ds:0x1022301c',*['call DWORD PTR ds:0x10223008']*2,'call DWORD PTR ds:0x10223004']
 assert [t for t in x if t.startswith('push DWORD PTR ds:')]==['push DWORD PTR ds:0x10226668','push DWORD PTR ds:0x102265cc']
 assert x.count('mov DWORD PTR [esp],0x43af0000')==1
assert seq(0x1005a701,0x1005a738).count('mov DWORD PTR [esp],0x0')==3
assert seq(0x1005a701,0x1005a738).count('push 0x0')==2
for a,t in {
0x1005a9ce:'movss xmm0,DWORD PTR [esi+0x17c]',0x1005a9e4:'movss xmm0,DWORD PTR [esi+0x180]',0x1005a9f7:'movss xmm0,DWORD PTR [esi+0x184]',0x1005aa0a:'push DWORD PTR [esi+0x188]',0x1005aa16:'push 0x1',
0x1005a78e:'push 0x0',0x1005a790:'push 0x1',0x1005a792:'push 0xb',0x1005a797:'mov DWORD PTR [eax+0x274],0x42b40000',0x1005a7a3:'call DWORD PTR [eax+0x198]',0x1005a7a9:'mov BYTE PTR [esi+0x178],0x0',
0x1005aa74:'movd xmm0,DWORD PTR [esi+0x188]',0x1005aa7c:'cvtdq2ps xmm0,xmm0',0x1005aa7f:'push 0x0',0x1005aa84:'push 0x1',0x1005aa86:'push 0x8',0x1005aa88:'movss DWORD PTR [eax+0x274],xmm0',0x1005aa92:'call DWORD PTR [eax+0x198]',0x1005aa98:'mov BYTE PTR [esi+0x178],0x1'
}.items():at(a,t)
for start,end,delta in [(0x1005a7b0,0x1005a81c,0),(0x1005aa9f,0x1005ab0b,0x2ef)]:
 for a,t in {0x1005a7b5:'movss xmm0,DWORD PTR [eax]',0x1005a7b9:'mov eax,DWORD PTR [esi+0x160]',0x1005a7bf:'cvtps2pd xmm0,xmm0',0x1005a7c2:'addsd xmm0,QWORD PTR ds:0x101a1378',0x1005a7ca:'cvtpd2ps xmm0,xmm0',0x1005a7ce:'movss DWORD PTR [esi+0x1d4],xmm0',0x1005a7d6:'movss DWORD PTR [esi+0x1d0],xmm0',0x1005a7de:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005a7e9:'push DWORD PTR [eax+0x21c]',0x1005a7ef:'mov eax,DWORD PTR [esi+0x4]',0x1005a7f2:'push DWORD PTR [eax+0x20c]',0x1005a7f8:'call DWORD PTR ds:0x10223070',0x1005a7fe:'add esp,0x4',0x1005a801:'push eax',0x1005a80c:'add esp,0x8',0x1005a80f:'fadd DWORD PTR [eax]',0x1005a811:'fstp DWORD PTR [esi+0x1d8]',0x1005a81b:'ret'}.items():at(a+delta,t)
 rel(0x1005a802+delta,0x1000f390)
# Melee gates and all side effects.
for a,t in {
0x1005bc68:'movss xmm1,DWORD PTR [eax]',0x1005bc6c:'movss xmm0,DWORD PTR [esi+0x1cc]',0x1005bc74:'comiss xmm0,xmm1',0x1005bc77:'ja 0x1005bd1f',0x1005bc7d:'movss xmm0,DWORD PTR [esi+0x1d0]',0x1005bc85:'comiss xmm0,xmm1',0x1005bc88:'ja 0x1005bd1f',0x1005bc8e:'cmp DWORD PTR [esi+0x128],0x0',0x1005bc95:'jne 0x1005bd1f',0x1005bc9b:'cmp DWORD PTR [esi+0x140],0x0',0x1005bca2:'jne 0x1005bd1f',0x1005bca4:'cmp BYTE PTR [esi+0x178],0x0',0x1005bcab:'jne 0x1005bd1f',
0x1005bcad:'mov ecx,DWORD PTR [esi+0x160]',0x1005bcb4:'mov DWORD PTR [esp],0x3e99999a',0x1005bcbd:'call DWORD PTR [eax+0x8]',0x1005bcc0:'mov eax,DWORD PTR [esi+0x160]',0x1005bcc6:'push 0x0',0x1005bcc8:'push 0x101b44d8',0x1005bccd:'mov DWORD PTR [eax+0x78],0x100f9790',0x1005bcd4:'mov ecx,DWORD PTR [esi+0x160]',0x1005bce1:'mov ecx,esi',0x1005bce3:'push 0x0',0x1005bce5:'push 0x1',0x1005bce7:'push 0x12',0x1005bce9:'call DWORD PTR [eax+0x198]',
0x1005bcf4:'movss xmm0,DWORD PTR [eax]',0x1005bcf8:'cvtps2pd xmm0,xmm0',0x1005bcfb:'addsd xmm0,QWORD PTR ds:0x101a1e80',0x1005bd03:'cvtpd2ps xmm0,xmm0',0x1005bd07:'movss DWORD PTR [esi+0x1d8],xmm0',0x1005bd0f:'movss DWORD PTR [esi+0x1d0],xmm0',0x1005bd17:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005bd20:'ret',
# Pressed-edge aim: ordered-zero cvar, all nonzero/NaN, pre-callback byte normalization.
0x1005c24c:'movss xmm1,DWORD PTR [eax]',0x1005c250:'movss xmm0,DWORD PTR [esi+0x1cc]',0x1005c258:'comiss xmm0,xmm1',0x1005c25b:'ja 0x1005c2f6',0x1005c261:'movss xmm0,DWORD PTR [esi+0x1d0]',0x1005c269:'comiss xmm0,xmm1',0x1005c26c:'ja 0x1005c2f6',0x1005c272:'movss xmm0,DWORD PTR [esi+0x1d4]',0x1005c27a:'comiss xmm0,xmm1',0x1005c27d:'ja 0x1005c2f6',0x1005c27f:'cmp DWORD PTR [esi+0x128],0x0',0x1005c286:'jne 0x1005c2f6',0x1005c288:'cmp DWORD PTR [esi+0x140],0x0',0x1005c28f:'jne 0x1005c2f6',0x1005c297:'test BYTE PTR [eax+0x22b0],0x40',0x1005c29e:'je 0x1005c2f6',0x1005c2a0:'push 0x101aec8c',0x1005c2a5:'call DWORD PTR ds:0x1022302c',0x1005c2ab:'fstp DWORD PTR [ebp-0x4]',0x1005c2b6:'ucomiss xmm0,DWORD PTR ds:0x101a1370',0x1005c2bd:'lahf',0x1005c2be:'test ah,0x44',0x1005c2c1:'jp 0x1005c2cc',0x1005c2c3:'cmp BYTE PTR [esi+0x178],0x0',0x1005c2ca:'jne 0x1005c2f6',0x1005c2cc:'mov cl,BYTE PTR [esi+0x178]',0x1005c2d2:'test cl,cl',0x1005c2d4:'sete al',0x1005c2d7:'test cl,cl',0x1005c2d9:'mov BYTE PTR [esi+0x178],al',0x1005c2e3:'jne 0x1005c2f0',0x1005c2e5:'call DWORD PTR [eax+0x12c]',0x1005c2f0:'call DWORD PTR [eax+0x130]',0x1005c2fa:'ret'
}.items():at(a,t)
rel(0x1005bcda,0x100ea240)
# LAHF/test parity truth table, including the unordered case often lost by decompilation.
for relation,ah,expected in [('less',1,True),('equal',0x40,False),('greater',0,True),('unordered',0x45,True)]:
 jp=bin(ah&0x44).count('1')%2==0;assert jp==expected
for a,t in {0x100e65e0:'push 0xffffffff',0x100e65e2:'push 0x101dae3c',0x100e65ec:'call DWORD PTR ds:0x10223074',0x100e65f9:'mov ds:0x102265cc,eax',0x100e6843:'push 0xffffffff',0x100e6845:'push 0x101dafa4',0x100e684a:'call DWORD PTR ds:0x10223074',0x100e6857:'mov ds:0x10226668,eax',0x1000e1fa:'push 0x0',0x1000e202:'call DWORD PTR [eax+0x4]',0x1000e206:'ret 0x4',0x1016f5f1:'push 0x0',0x1016f5f3:'push DWORD PTR [ebp+0x8]',0x1016f5fe:'ret'}.items():at(a,t)
rel(0x1016f5f6,0x1016da44)
expected_slots=[{0x12c:0x1005a820,0x130:0x1005a550,0x198:0x1011f5d0,0x1a8:0x1005bc60,0x1ac:0x1005c240},{4:0x10017110,8:0x1000e1f0}]
for v,expect in zip(e['vtables'],expected_slots):
 assert {int(s['offset'],16):int(s['target'],16)for s in v['slots']}==expect
 for off,target in expect.items():assert struct.unpack('<I',raw(int(v['address'],16)+off,4))[0]==target
assert string(0x1021d62c)=='.?AVCMp5@@'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
for key,name in {( 'ENTVARS',0x274):'vuser2',('PLAYER',0x22b0):'m_afButtonPressed',('ITEM',0x128):'m_iSprintState',('ITEM',0x140):'m_iSuicideState',('WEAPON',0x178):'m_bIronSights',('WEAPON',0x17c):'m_fIronSightsForward',('WEAPON',0x180):'m_fIronSightsRight',('WEAPON',0x184):'m_fIronSightsUp',('WEAPON',0x188):'m_iIronSightsZoom',('WEAPON',0x1cc):'m_flNextPrimaryAttack',('WEAPON',0x1d0):'m_flNextSecondaryAttack',('WEAPON',0x1d4):'m_flNextTertiaryAttack',('WEAPON',0x1d8):'m_flTimeWeaponIdle'}.items():assert fields[key]==name
assert [q['value']for q in e['literals']]==['ironsight_forward','ironsight_right','ironsight_up','ironsight_zoom','ironsights_toggle','mp5_melee','CameraZoom','IronSights']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]for q in e['constants']]==[0,0.3,1.25]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert [names[(a-0x10222f48)//4]for a in [0x10223000,0x10223004,0x10223008,0x1022301c,0x1022302c,0x10223070,0x10223074]]==['pfnMessageBegin','pfnMessageEnd','pfnWriteByte','pfnWriteCoord','pfnCVarGetFloat','pfnGetModelPtr','pfnRegUserMsg']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address']for q in notes}=={'0x'+a for a in e['primary']}
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS MP5 aim/melee: 4 C / 8 ASM / {rows} byte rows; lookup, wire, vuser2, double/x87 timers, pressed-edge/NaN and deferred melee ABI verified. Static only.')
