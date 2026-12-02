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
assert e['primary']==['1005a320','1005a400','1005a490','1005a510','1005be20','1005c300'] and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==6
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
for a,t in {
0x1005a324:'mov esi,DWORD PTR [ebp+0x8]',0x1005a32c:'jne 0x1005a341',0x1005a32e:'call DWORD PTR ds:0x10222f9c',0x1005a338:'lea esi,[eax+0x80]',0x1005a341:'mov ecx,DWORD PTR [esi+0x20c]',0x1005a34b:'mov eax,DWORD PTR [ecx+0x7c]',0x1005a350:'jne 0x1005a379',0x1005a352:'push 0x1fc',0x1005a358:'call DWORD PTR ds:0x10223044',0x1005a368:'mov DWORD PTR [eax],0x101b4288',0x1005a36e:'mov DWORD PTR [eax+0x4],esi',0x1005a374:'xor eax,eax',0x1005a376:'mov DWORD PTR [eax+0x4],esi',0x1005a37b:'ret',
0x1005a401:'mov esi,ecx',0x1005a403:'xor eax,eax',0x1005a405:'cmp DWORD PTR [esi+0x140],0x29a',0x1005a40f:'mov DWORD PTR [esi+0x128],0x0',0x1005a419:'sete al',0x1005a41c:'cmp DWORD PTR [esi+0x1e4],0xfffffd66',0x1005a426:'mov DWORD PTR [esi+0x140],eax',0x1005a42c:'jne 0x1005a438',0x1005a42e:'mov DWORD PTR [esi+0x1e4],0x0',0x1005a440:'je 0x1005a469',0x1005a444:'call DWORD PTR [eax+0x20]',0x1005a449:'je 0x1005a469',0x1005a467:'pop esi',0x1005a468:'ret',0x1005a485:'pop esi',0x1005a486:'ret',
0x1005a493:'mov eax,DWORD PTR [ecx+0x4]',0x1005a496:'mov edx,DWORD PTR [eax]',0x1005a49d:'add edx,DWORD PTR [eax+0x98]',0x1005a4a3:'mov eax,DWORD PTR [ebp+0x8]',0x1005a4e0:'mov DWORD PTR [ecx+0x168],0x1b',0x1005a4f8:'mov eax,0x1',0x1005a4fe:'ret 0x4',
0x1005a513:'push 0x0',0x1005a515:'push 0x1',0x1005a517:'push 0x13',0x1005a51b:'call DWORD PTR [eax+0x198]',0x1005a526:'movss xmm0,DWORD PTR [eax]',0x1005a52a:'addss xmm0,DWORD PTR ds:0x101a1390',0x1005a532:'mov eax,DWORD PTR [esi+0x160]',0x1005a539:'movss DWORD PTR [eax+0x308],xmm0',0x1005a541:'ret',
0x1005be25:'mov edx,0x101b4484',0x1005be2d:'sub edx,DWORD PTR [eax+0x98]',0x1005be36:'mov DWORD PTR [eax],edx',0x1005be3a:'call DWORD PTR [eax+0x30]',0x1005be3d:'mov ecx,DWORD PTR [esi+0x170]',0x1005be45:'je 0x1005be57',0x1005be52:'add eax,ecx',0x1005be54:'push eax',0x1005be57:'push 0x101b4490',0x1005be5f:'push DWORD PTR [eax+0x20c]',0x1005be65:'call DWORD PTR ds:0x10222f50',0x1005be6b:'mov edx,DWORD PTR [esi+0x4]',0x1005be71:'mov DWORD PTR [esi+0x168],0x1b',0x1005be7b:'mov DWORD PTR [esi+0x158],0xe',0x1005be85:'mov DWORD PTR [esi+0x15c],0xe',0x1005be8f:'movss xmm0,DWORD PTR [edx+0x168]',0x1005be97:'comiss xmm0,DWORD PTR ds:0x101a1370',0x1005be9e:'jbe 0x1005bea6',0x1005bea0:'cvttss2si eax,xmm0',0x1005bea6:'ucomiss xmm0,DWORD PTR ds:0x101a1f60',0x1005beae:'test ah,0x44',0x1005beb1:'jp 0x1005bebd',0x1005beb3:'mov DWORD PTR [esi+0x1e4],0xfffffd66',0x1005bebd:'mov eax,0x12c',0x1005bec2:'mov DWORD PTR [esi+0x1f4],eax',0x1005bec8:'cmp DWORD PTR [esi+0x110],0x0',0x1005becf:'mov DWORD PTR [esi+0x198],0x3eb33333',0x1005bed9:'jne 0x1005bef8',0x1005bee5:'mov ecx,0x101b44b0',0x1005beea:'sub ecx,DWORD PTR [eax+0x98]',0x1005bef0:'mov DWORD PTR [esi+0x110],ecx',0x1005bef6:'je 0x1005bee0',0x1005bef8:'mov eax,DWORD PTR [esi+0x174]',0x1005bf00:'je 0x1005bf08',0x1005bf02:'mov DWORD PTR [esi+0x110],eax',0x1005bf08:'mov DWORD PTR [edx+0x160],0x63',0x1005bf12:'mov ecx,0x101b4490',0x1005bf17:'mov BYTE PTR [esi+0x13c],0x1',0x1005bf23:'sub ecx,DWORD PTR [eax+0x98]',0x1005bf29:'mov DWORD PTR [esi+0x10c],ecx',0x1005bf2f:'mov ecx,esi',0x1005bf31:'pop esi',
0x1005c306:'lea eax,[ebp-0xc]',0x1005c30d:'mov DWORD PTR [esp],0x3db27eb6',0x1005c314:'push eax',0x1005c315:'mov ecx,DWORD PTR [esi+0x160]',0x1005c325:'movss xmm0,DWORD PTR [esi+0x1d8]',0x1005c32d:'comiss xmm0,DWORD PTR [eax]',0x1005c330:'ja 0x1005c38b',0x1005c332:'cmp DWORD PTR [esi+0x128],0x0',0x1005c339:'jne 0x1005c38b',0x1005c33b:'cmp BYTE PTR [esi+0x178],0x0',0x1005c342:'jne 0x1005c354',0x1005c348:'push 0x0',0x1005c34a:'push 0x1',0x1005c34c:'push 0x1',0x1005c34e:'call DWORD PTR [eax+0x198]',0x1005c354:'mov eax,DWORD PTR [esi+0x160]',0x1005c35a:'mov eax,DWORD PTR [eax+0x4]',0x1005c35d:'push DWORD PTR [eax+0x21c]',0x1005c363:'mov eax,DWORD PTR [esi+0x4]',0x1005c366:'push DWORD PTR [eax+0x20c]',0x1005c36c:'call DWORD PTR ds:0x10223070',0x1005c372:'add esp,0x4',0x1005c375:'push eax',0x1005c380:'add esp,0x8',0x1005c383:'fadd DWORD PTR [eax]',0x1005c385:'fstp DWORD PTR [esi+0x1d8]',0x1005c38f:'ret'
}.items():at(a,t)
for lo,hi,pmodel in [(0x1005a44b,0x1005a462,0x101b4584),(0x1005a469,0x1005a480,0x101a9af4)]:
 pushes=[t for a,t in ins.items()if lo<=a<hi and t.startswith('push ')]
 assert pushes==['push 0x0','push 0x0','push 0x101ab5d8','push 0x0',f'push {hex(pmodel)}','push 0x101b44e4']
for a,d in [(0x1005a462,0x1011c1a0),(0x1005a480,0x1011c1a0),(0x1005c31b,0x100dfea0),(0x1005c376,0x1000f390)]:rel(a,d)
rel(0x1005bf32,0x1011d150,0xe9)
# The complete 44-byte ItemInfo layout, with every field store checked.
expected={0:4,4:0,8:0x101af530,12:300,16:0,20:0xffffffff,24:'edx',28:30,32:27,36:0,40:5};actual={}
for a,t in ins.items():
 if 0x1005a490<=a<0x1005a501 and(m:=re.fullmatch(r'mov DWORD PTR \[eax(?:\+(0x[0-9a-f]+))?\],(.+)',t)):
  actual[int(m[1]or'0',16)]=m[2]if m[2]=='edx'else int(m[2],16)
assert actual==expected
h=(R/'external/hlsdk-portable/dlls/weapons.h').read_text();part=h[:h.index('} ItemInfo;')];part=part[part.rfind('{')+1:]
assert re.findall(r'(?:int|const char\s*\*)\s*(\w+)\s*;',part)==['iSlot','iPosition','pszAmmo1','iMaxAmmo1','pszAmmo2','iMaxAmmo2','pszName','iMaxClip','iId','iFlags','iWeight']
slots={int(q['offset'],16):int(q['target'],16)for q in e['vtables'][0]['slots']}
assert slots=={0x2c:0x1005be20,0x30:0x1005b2e0,0x13c:0x1005a490,0x144:0x1005a400,0x14c:0x1005a510,0x198:0x1011f5d0,0x1c4:0x1005c300}
for o,t in slots.items():assert struct.unpack('<I',raw(0x101b4288+o,4))[0]==t
assert string(0x1021d62c)=='.?AVCMp5@@'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
assert fields[('MONSTER',0x308)]=='m_flNextAttack' and fields[('ITEM',0x13c)]=='m_bCanSuicide'
assert fields[('ITEM',0x128)]=='m_iSprintState' and fields[('ITEM',0x140)]=='m_iSuicideState'
assert fields[('WEAPON',0x1d8)]=='m_flTimeWeaponIdle' and fields[('WEAPON',0x1f4)]=='m_iDefaultAmmo'
assert [(f['name'],f['offset'])for f in e['field_descriptors']if f['table']=='ITEM'and int(f['offset'],16)==0x158]==[('m_iSprintIdleAnim1','0x158')]*2
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [struct.unpack('<f',raw(a,4))[0]for a in [0x101a1370,0x101a1390,0x101a1f60]]==[0,1,-2]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert [names[(a-0x10222f48)//4]for a in [0x10222f9c,0x10223044,0x10222f50,0x10223070]]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel','pfnGetModelPtr']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address']for q in notes}=={'0x'+a for a in e['primary']}
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS MP5 lifecycle: 6 C / 6 ASM / {rows} byte rows; RTTI/fields, ItemInfo44, model/state/clip branches, native FP and idle ABI verified. Static only.')

