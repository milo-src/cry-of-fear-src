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
assert e['primary']==['1005bf40','1005c0c0','1005c1b0'] and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==7
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def seq(lo,hi):return [t for a,t in sorted(ins.items())if lo<=a<hi]
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
for a,t in {
# Begin: scheduler, callback, animation, RNG and exact effects ABI.
0x1005bf47:'mov esi,ecx',0x1005bf4a:'mov DWORD PTR [esp],0x40800000',0x1005bf53:'call DWORD PTR [eax+0x8]',0x1005bf5a:'push 0x0',0x1005bf5c:'push 0x1',0x1005bf5e:'push 0xc',0x1005bf60:'mov DWORD PTR [esi+0x78],0x1005c1b0',0x1005bf67:'call DWORD PTR [eax+0x198]',0x1005bf6d:'push 0xf',0x1005bf6f:'push 0xa',0x1005bf71:'mov DWORD PTR [esi+0x148],0x0',0x1005bf7b:'call DWORD PTR ds:0x102230b0',0x1005bf81:'mov DWORD PTR [esi+0x144],eax',0x1005bf87:'mov eax,DWORD PTR [esi+0x160]',
0x1005bf8d:'mov DWORD PTR [esp+0x4],0x447a0000',0x1005bf95:'mov DWORD PTR [esp],0x40000000',0x1005bfa2:'add eax,0x8',0x1005bfa5:'mov DWORD PTR [esp+0x4],0x42c80000',0x1005bfad:'mov DWORD PTR [esp],0x41400000',0x1005bfb4:'push eax',0x1005bfba:'add esp,0x14',0x1005bfbd:'mov DWORD PTR [ebp-0xc],0x437f0000',0x1005bfc4:'lea eax,[ebp-0xc]',0x1005bfc7:'mov DWORD PTR [ebp-0x8],0x0',0x1005bfce:'mov DWORD PTR [ebp-0x4],0x0',0x1005bfd5:'push 0x0',0x1005bfd7:'push 0x7d',0x1005bfdc:'mov DWORD PTR [esp+0x4],0x0',0x1005bfe4:'mov DWORD PTR [esp],0x40000000',0x1005bfeb:'push eax',0x1005bfec:'push DWORD PTR [esi+0x160]',0x1005bff7:'mov eax,DWORD PTR [esi+0x160]',0x1005bffd:'add esp,0x18',
0x1005c000:'mov ecx,0x101aeab4',0x1005c008:'push 0x0',0x1005c00a:'mov DWORD PTR [eax+0x260],0x41200000',0x1005c019:'sub ecx,DWORD PTR [eax+0x98]',0x1005c01f:'push ecx',0x1005c020:'mov ecx,DWORD PTR [esi+0x160]',0x1005c02b:'push 0x2',0x1005c02d:'push 0x0',0x1005c02f:'call DWORD PTR ds:0x102230b0',0x1005c038:'sub eax,0x0',0x1005c03b:'je 0x1005c080',0x1005c03d:'sub eax,0x1',0x1005c040:'je 0x1005c063',0x1005c042:'sub eax,0x1',0x1005c045:'jne 0x1005c0b4',
0x1005c047:'push 0x64',0x1005c049:'push eax',0x1005c04d:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1005c055:'mov DWORD PTR [esp],0x3f800000',0x1005c05c:'push 0x101aeb0c',0x1005c063:'push 0x64',0x1005c065:'push 0x0',0x1005c06a:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1005c072:'mov DWORD PTR [esp],0x3f800000',0x1005c079:'push 0x101aeae4',0x1005c080:'push 0x64',0x1005c082:'push 0x0',0x1005c087:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1005c08f:'mov DWORD PTR [esp],0x3f800000',0x1005c096:'push 0x101aeabc',0x1005c09b:'mov eax,DWORD PTR [esi+0x160]',0x1005c0a1:'push 0x2',0x1005c0a6:'push DWORD PTR [eax+0x20c]',0x1005c0b1:'add esp,0x1c',0x1005c0b8:'ret',
# Cancel: fields cleared before Fade, ordered equality only and separate time reads.
0x1005c0c7:'push 0x0',0x1005c0c9:'push 0xff',0x1005c0d1:'mov DWORD PTR [ebp-0xc],0x43000000',0x1005c0da:'mov DWORD PTR [ebp-0x8],0x43000000',0x1005c0e1:'lea eax,[ebp-0xc]',0x1005c0e4:'mov DWORD PTR [ebp-0x4],0x43000000',0x1005c0eb:'mov DWORD PTR [esp+0x4],0x0',0x1005c0f3:'mov DWORD PTR [esp],0x3f000000',0x1005c0fa:'push eax',0x1005c0fb:'push DWORD PTR [esi+0x160]',0x1005c101:'mov DWORD PTR [esi+0x78],0x0',0x1005c108:'mov DWORD PTR [esi+0x148],0x0',0x1005c112:'mov DWORD PTR [esi+0x140],0x0',0x1005c121:'mov eax,DWORD PTR [esi+0x160]',0x1005c127:'add esp,0x18',0x1005c12d:'movss xmm0,DWORD PTR [ecx+0x260]',0x1005c135:'ucomiss xmm0,DWORD PTR ds:0x101a1ee0',0x1005c13c:'lahf',0x1005c13d:'test ah,0x44',0x1005c140:'jp 0x1005c14c',0x1005c142:'mov DWORD PTR [ecx+0x260],0x0',0x1005c150:'push 0x0',0x1005c152:'push 0x1',0x1005c154:'push 0x0',0x1005c156:'call DWORD PTR [eax+0x198]',
0x1005c15c:'mov eax,ds:0x10223188',0x1005c161:'movss xmm0,DWORD PTR [eax]',0x1005c165:'addss xmm0,DWORD PTR ds:0x101a1390',0x1005c16d:'mov eax,DWORD PTR [esi+0x160]',0x1005c173:'movss DWORD PTR [eax+0x308],xmm0',0x1005c17b:'mov eax,ds:0x10223188',0x1005c180:'movss xmm0,DWORD PTR [eax]',0x1005c184:'addss xmm0,DWORD PTR ds:0x101a1390',0x1005c18c:'movss DWORD PTR [esi+0x1d8],xmm0',0x1005c194:'movss DWORD PTR [esi+0x1d0],xmm0',0x1005c19c:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005c1a8:'ret',
# Shot: nonzero (including negatives), two death arguments, hidden output/8-DWORD SFX.
0x1005c1b1:'mov esi,ecx',0x1005c1b3:'cmp DWORD PTR [esi+0x1e4],0x0',0x1005c1ba:'je 0x1005c207',0x1005c1bc:'mov eax,DWORD PTR [esi+0x160]',0x1005c1c2:'push 0x1',0x1005c1c7:'mov DWORD PTR [eax+0x164],0x0',0x1005c1d1:'mov ecx,DWORD PTR [esi+0x160]',0x1005c1d9:'push DWORD PTR [ecx+0x4]',0x1005c1dc:'call DWORD PTR [eax+0x6c]',0x1005c1df:'mov ecx,DWORD PTR [esi+0x160]',0x1005c1e5:'push 0x1',0x1005c1e7:'push ecx',0x1005c1e8:'sub esp,0xc',0x1005c1ed:'push esp',0x1005c1ee:'call DWORD PTR [eax+0x104]',0x1005c1f4:'push 0x1',0x1005c1f6:'push 0x0',0x1005c1f8:'push 0x101b4460',0x1005c202:'add esp,0x20',0x1005c206:'ret',
0x1005c209:'call DWORD PTR [eax+0x190]',0x1005c20f:'mov eax,ds:0x10223188',0x1005c214:'mov ecx,esi',0x1005c216:'movss xmm0,DWORD PTR [eax]',0x1005c21a:'mov eax,DWORD PTR [esi]',0x1005c21c:'cvtps2pd xmm0,xmm0',0x1005c21f:'addsd xmm0,QWORD PTR ds:0x101a1e18',0x1005c227:'cvtpd2ps xmm0,xmm0',0x1005c22b:'movss DWORD PTR [esi+0x1b0],xmm0',0x1005c233:'pop esi',0x1005c234:'jmp DWORD PTR [eax+0x17c]'
}.items():at(a,t)
for a,d in [(0x1005bfb5,0x10119de0),(0x1005bff2,0x10119c00),(0x1005c026,0x100f3d90),(0x1005c0ac,0x100fc9f0),(0x1005c11c,0x10119c00),(0x1005c1fd,0x10116a40),(0x1011f686,0x1011ab20),(0x1011e4df,0x100fc9f0)]:rel(a,d)
assert {a:t for a,t in ins.items()if 0x1005bf40<=a<0x1005c23a and t.startswith('j')and not t.startswith('jmp')}=={0x1005c03b:'je 0x1005c080',0x1005c040:'je 0x1005c063',0x1005c045:'jne 0x1005c0b4',0x1005c140:'jp 0x1005c14c',0x1005c1ba:'je 0x1005c207'}
# Native no-write claims concern primary bodies, not arbitrary callees.
prim=[t for a,t in ins.items()if 0x1005bf40<=a<0x1005c23a]
assert not any(re.match(r'(?:mov|inc|dec|add|sub).*\[esi\+0x(?:58|144|1e4|1d4)\],',t)for t in seq(0x1005c0c0,0x1005c1a9))
assert not any(re.match(r'(?:mov|inc|dec|add|sub).*\[esi\+0x1e4\],',t)for t in prim)
for a,t in {0x1011ab25:'fld DWORD PTR [eax]',0x1011ab27:'ret',0x1011f68b:'fadd DWORD PTR [ebp+0x8]',0x1011f691:'fstp DWORD PTR [ebp+0x8]',0x1011f699:'movss DWORD PTR [esi+0x58],xmm0',0x1011f69e:'movss DWORD PTR [eax+0x104],xmm0',0x1011f6a8:'ret 0x4',0x1011e4aa:'cmp DWORD PTR [esi+0x1b4],0x0',0x1011e4b7:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1011e4bf:'mov DWORD PTR [esp],0x3f4ccccd',0x1011e4c9:'je 0x1011e4d2',0x1011e4cb:'push 0x101ad0f8',0x1011e4d2:'push 0x101ad118',0x1011e4d7:'push 0x0',0x1011e4d9:'push DWORD PTR [eax+0x20c]',0x1011e4e7:'xor eax,eax',0x1011e4e9:'mov DWORD PTR [esi+0x1b4],eax',0x1000d5a6:'mov eax,DWORD PTR [ebp+0x8]',0x1000d5df:'ret 0x4'}.items():at(a,t)
assert [t for t in seq(0x1000d5a9,0x1000d5de)]==['movss xmm0,DWORD PTR [ecx+0x178]','addss xmm0,DWORD PTR [ecx+0x8]','movss DWORD PTR [eax],xmm0','movss xmm0,DWORD PTR [ecx+0x17c]','addss xmm0,DWORD PTR [ecx+0xc]','movss DWORD PTR [eax+0x4],xmm0','movss xmm0,DWORD PTR [ecx+0x180]','addss xmm0,DWORD PTR [ecx+0x10]','movss DWORD PTR [eax+0x8],xmm0']
expected_slots=[{8:0x1011f680,0x178:0x1005bf40,0x17c:0x1005c0c0,0x190:0x1011e4a0,0x198:0x1011f5d0},{0x6c:0x100e59f0,0x104:0x1000d5a0}]
for v,expect in zip(e['vtables'],expected_slots):
 assert {int(s['offset'],16):int(s['target'],16)for s in v['slots']}==expect
 for off,target in expect.items():assert struct.unpack('<I',raw(int(v['address'],16)+off,4))[0]==target
assert string(0x1021d62c)=='.?AVCMp5@@'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
for key,name in {('BASE',0x58):'m_fNextThink',('BASE',0x78):'m_pfnThink',('ITEM',0x140):'m_iSuicideState',('ITEM',0x144):'m_iSuicideButtonsNeeded',('ITEM',0x148):'m_iSuicideButtonsPressed',('WEAPON',0x1b0):'m_fEmptyClickTime',('WEAPON',0x1e4):'m_iClip',('MONSTER',0x308):'m_flNextAttack',('ENTVARS',0x164):'health',('ENTVARS',0x260):'fuser3'}.items():assert fields[key]==name
assert [q['value']for q in e['literals']]==['suicide',*['player/Vocal/Suicide/suicide_panic'+str(i)+'.wav'for i in [1,2,3]],'weapons_new/mp5/mp5_shoot_end.wav','weapons/weapon_fire_empty.wav','weapons/weapon_fire_empty_noclick.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]for q in e['constants']]==[10,1,0.25]
x=e['exports'][0];assert len(e['exports'])==1 and x['ordinal']==307 and x['name']=='?SuicideShot@CMp5@@QAEXXZ' and x['address']=='0x1005c1b0'
ed=raw(int(x['export_directory'],16),40);ob,nf,nn,ft,nt,ot=struct.unpack_from('<6I',ed,16)
ix=struct.unpack('<H',raw(int(x['ordinal_index_va'],16),2))[0];assert ob+ix==307 and ix<nf
assert int(x['eat_va'],16)==0x10000000+ft+4*ix and 0x10000000+struct.unpack('<I',raw(int(x['eat_va'],16),4))[0]==0x1005c1b0
assert string(0x10000000+struct.unpack('<I',raw(int(x['name_pointer_va'],16),4))[0])==x['name']
assert (int(x['ordinal_index_va'],16)-0x10000000-ot)//2==(int(x['name_pointer_va'],16)-0x10000000-nt)//4<nn
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))];assert names[(0x102230b0-0x10222f48)//4]=='pfnRandomLong'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address']for q in notes}=={'0x'+a for a in e['primary']}
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS MP5 scripted: 3 primary + 4 support C / 7 ASM / {rows} byte rows; EAT307/RTTI, scheduler/effects/hint/audio ABI, exact-float cancel, death/vector/8-DWORD PlaySFX and empty tail-call verified. Static only.')
