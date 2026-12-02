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
assert e['primary']==['1005b2e0','1005bb60'] and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==5
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def seq(lo,hi):return [t for a,t in sorted(ins.items())if lo<=a<hi]
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
for a,lit,call,dest in [(0x1005b2e1,0x101b44e4,0x1005b2e8,0x10116990),(0x1005b2ed,0x101b4490,0x1005b2f2,0x10116990),(0x1005b2f7,0x101a9af4,0x1005b2fc,0x10116990),(0x1005b32a,0x101ab528,0x1005b32f,0x10116990),(0x1005b334,0x101aec10,0x1005b33f,0x10116990),(0x1005b344,0x101ab53c,0x1005b349,0x10116a30),(0x1005b34e,0x101b4504,0x1005b353,0x10116a30),(0x1005b358,0x101b4528,0x1005b35d,0x10116a30),(0x1005b362,0x101b454c,0x1005b367,0x10116a30),(0x1005b36c,0x101b4568,0x1005b371,0x10116a30),(0x1005b38c,0x101b4584,0x1005b391,0x10116990)]:at(a,f'push {hex(lit)}');rel(call,dest)
for a,t in {
0x1005b301:'mov eax,DWORD PTR [esi+0x16c]',0x1005b30a:'test eax,eax',0x1005b30c:'je 0x1005b317',0x1005b30e:'push eax',0x1005b317:'mov eax,DWORD PTR [esi+0x170]',0x1005b31d:'test eax,eax',0x1005b31f:'je 0x1005b32a',0x1005b321:'push eax',0x1005b339:'mov DWORD PTR [esi+0x1f8],eax',0x1005b376:'mov ecx,DWORD PTR ds:0x10222ee4',0x1005b37f:'test ecx,ecx',0x1005b381:'je 0x1005b399',0x1005b385:'call DWORD PTR [eax+0x20]',0x1005b388:'test eax,eax',0x1005b38a:'je 0x1005b399',
0x1005b399:'mov eax,ds:0x10223188',0x1005b39e:'mov edx,0x101b45a8',0x1005b3a3:'mov ecx,0x101b45c8',0x1005b3a8:'sub edx,DWORD PTR [eax+0x98]',0x1005b3ae:'mov DWORD PTR [esi+0x1a8],edx',0x1005b3b4:'mov eax,ds:0x10223188',0x1005b3b9:'sub ecx,DWORD PTR [eax+0x98]',0x1005b3bf:'mov DWORD PTR [esi+0x1ac],ecx',0x1005b3c5:'test edx,edx',0x1005b3c7:'je 0x1005b3e5',0x1005b3ce:'mov eax,DWORD PTR [eax+0x98]',0x1005b3d4:'add eax,edx',0x1005b3d6:'push eax',0x1005b3dc:'mov ecx,DWORD PTR [esi+0x1ac]',0x1005b3e6:'test ecx,ecx',0x1005b3e8:'je 0x1005b3fe',0x1005b3ef:'mov eax,DWORD PTR [eax+0x98]',0x1005b3f5:'add eax,ecx',0x1005b3f7:'push eax',0x1005b3fe:'ret',
0x1005bb63:'mov edx,DWORD PTR [esi+0x1dc]',0x1005bb69:'mov eax,DWORD PTR [esi+0x160]',0x1005bb6f:'mov ecx,DWORD PTR [eax+edx*4+0x2540]',0x1005bb76:'test ecx,ecx',0x1005bb78:'jle 0x1005bc55',0x1005bb83:'movss xmm0,DWORD PTR [esi+0x1cc]',0x1005bb8b:'comiss xmm0,DWORD PTR [eax]',0x1005bb8e:'ja 0x1005bc55',0x1005bb94:'mov eax,DWORD PTR [esi+0x128]',0x1005bb9a:'cmp eax,0x1',0x1005bb9d:'je 0x1005bc55',0x1005bba3:'cmp eax,0x2',0x1005bba6:'jg 0x1005bc55',0x1005bbac:'cmp DWORD PTR [esi+0x140],0x0',0x1005bbb3:'jne 0x1005bc55',0x1005bbb9:'mov edx,DWORD PTR [esi+0x1e4]',0x1005bbbf:'mov eax,0x1e',0x1005bbc4:'sub eax,edx',0x1005bbc6:'cmp eax,ecx',0x1005bbc8:'jge 0x1005bbd2',0x1005bbca:'test eax,eax',0x1005bbcc:'je 0x1005bc55',0x1005bbd2:'cmp BYTE PTR [esi+0x1a4],0x0',0x1005bbd9:'jne 0x1005bc55',0x1005bbdb:'cmp BYTE PTR [esi+0x178],0x0',0x1005bbe2:'je 0x1005bbed',0x1005bbe4:'mov BYTE PTR [esi+0x1a4],0x1',0x1005bbec:'ret',0x1005bbed:'mov DWORD PTR [esi+0x138],0x0',0x1005bbf7:'mov DWORD PTR [esi+0x128],0x2',0x1005bc01:'mov DWORD PTR [esi+0x1e4],0x0',
0x1005bc0b:'push 0x0',0x1005bc0d:'push 0x0',0x1005bc10:'mov DWORD PTR [esp],0x40400000',0x1005bc17:'mov ecx,esi',0x1005bc19:'test edx,edx',0x1005bc1b:'je 0x1005bc3a',0x1005bc1d:'push 0x2',0x1005bc1f:'push 0x1e',0x1005bc26:'mov ecx,DWORD PTR [esi+0x160]',0x1005bc2c:'push 0x0',0x1005bc2e:'push 0x101b45f4',0x1005bc39:'ret',0x1005bc3a:'push 0x3',0x1005bc3c:'push 0x1e',0x1005bc43:'mov ecx,DWORD PTR [esi+0x160]',0x1005bc49:'push 0x0',0x1005bc4b:'push 0x101b4600',0x1005bc56:'ret',
0x10116948:'mov eax,DWORD PTR [eax+0x98]',0x1011694e:'add eax,DWORD PTR [ebp+0x8]',0x10116951:'mov DWORD PTR [ebp+0x8],eax',0x10116997:'test esi,esi',0x10116999:'je 0x101169c9',0x1011699d:'test al,al',0x1011699f:'je 0x101169c9',0x101169a1:'cmp al,0x2a',0x101169a3:'je 0x101169d9',0x101169a5:'push 0x0',0x101169a7:'push esi',0x101169a8:'call DWORD PTR ds:0x102230c4',0x101169b1:'test eax,eax',0x101169b3:'je 0x101169d9',0x101169b5:'push eax',0x101169b6:'call DWORD PTR ds:0x102230c8',0x101169bc:'push esi',0x101169bd:'call DWORD PTR ds:0x10222f48',0x101169c9:'push 0x101e573c',0x101169ce:'push 0x1',0x101169d0:'call DWORD PTR ds:0x1022303c',0x101169d9:'xor eax,eax',0x10116a34:'jmp DWORD PTR ds:0x10222f4c'
}.items():at(a,t)
for a,d in [(0x1005b30f,0x10116940),(0x1005b322,0x10116940),(0x1005b3d7,0x10116a30),(0x1005b3f8,0x10116a30),(0x1005bc21,0x1011c560),(0x1005bc3e,0x1011c560),(0x1005bc33,0x100ea240),(0x1005bc50,0x100ea240)]:rel(a,d)
rel(0x10116955,0x10116990,0xe9)
assert len([t for t in seq(0x1005bb60,0x1005bc57)if t.startswith('j')])==10
assert raw(0x1001f050,3)==bytes.fromhex(e['predicate_zero_bytes'])==bytes.fromhex('33 c0 c3')
slots={int(s['offset'],16):int(s['target'],16)for s in e['vtables'][0]['slots']};assert slots=={0x30:0x1005b2e0,0x198:0x1011f5d0,0x1c0:0x1005bb60,0x1d0:0x1001f050}
for off,target in slots.items():assert struct.unpack('<I',raw(0x101b4288+off,4))[0]==target
assert string(0x1021d62c)=='.?AVCMp5@@'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
for key,name in {('ITEM',0x138):'m_fReloadSpeed',('WEAPON',0x16c):'custom_v_model',('WEAPON',0x170):'custom_w_model',('WEAPON',0x1a8):'shoot_loop_sound',('WEAPON',0x1ac):'shoot_loop_sound_end',('WEAPON',0x1a4):'m_bWaitingToReloadIronsights',('WEAPON',0x1dc):'m_iPrimaryAmmoType',('WEAPON',0x1e4):'m_iClip'}.items():assert fields[key]==name
assert [q['value']for q in e['literals']]==['models/weapons/mp5/v_mp5.mdl','models/weapons/mp5/w_mp5.mdl','models/null.mdl','models/shell.mdl','models/w_9mmclip.mdl','weapons/item_get.wav','weapons/mp5/mp5_charger_back.wav','weapons/mp5/mp5_charger_forward.wav','weapons/mp5/mp5_magin.wav','weapons/mp5/mp5_magout.wav','police/models/weapons/tmp/p_tmp.mdl','weapons/mp5/mp5_shoot_loop.wav','weapons/mp5/mp5_shoot_end.wav','mp5_reload','mp5_reloadempty','Warning: modelname not specified\n']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))];assert [names[(a-0x10222f48)//4]for a in [0x10222f48,0x10222f4c,0x102230c4,0x102230c8,0x1022303c]]==['pfnPrecacheModel','pfnPrecacheSound','pfnLoadFileForMe','pfnFreeFile','pfnAlertMessage']
assert sha(R/e['prior_reviews']['path'])==e['prior_reviews']['sha256']
prior=json.loads((P/'prior-reviews.json').read_text(encoding='utf8'));notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {q['address']for q in notes}=={'0x'+a for a in e['primary']} and set(prior)=={'server:0x'+a for a in e['primary']}
for q in notes:
 assert all((R/p).is_file()for p in q['evidence_paths'])
 assert set(re.findall(r'^  Основание: (.+)$',prior['server:'+q['address']],re.M))<=set(q['evidence_paths'])
print(f'PASS MP5 precache/reload: 2 expanded primary + 3 support C / 5 ASM / {rows} byte rows; exact resource order/wrappers, signed reload gates, state/clip writes, full helper arguments, native fields and legacy provenance verified. Static only; no new reviews counted.')
