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
assert e['primary']==['1005b400'] and not e['target_executed']
assert len(e['source_c'])==3 and len(e['ranges'])==5
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
branches={0x1005b41f:'ja 0x1005bb5a',0x1005b42c:'jne 0x1005bb5a',0x1005b439:'jne 0x1005bb5a',0x1005b44f:'jne 0x1005b4a7',0x1005b458:'jbe 0x1005bb5a',0x1005b465:'jne 0x1005b477',0x1005b4ae:'jg 0x1005b4eb',0x1005b4b7:'jne 0x1005b4c9',0x1005b4d0:'jbe 0x1005bb5a',0x1005b4e5:'je 0x1005b46f',0x1005b4e9:'jmp 0x1005b471',0x1005b6e5:'jne 0x1005b6ed',0x1005b820:'je 0x1005b82f',0x1005b82d:'jmp 0x1005b847',0x1005b87c:'je 0x1005b882',0x1005b880:'jmp 0x1005b893',0x1005ba2a:'jne 0x1005bac9',0x1005ba37:'je 0x1005bac9',0x1005ba51:'je 0x1005ba96',0x1005ba94:'jmp 0x1005bac9',0x1005bb43:'jg 0x1005bb5a'}
assert {a:t for a,t in ins.items()if 0x1005b400<=a<0x1005bb60 and t.startswith('j')}==branches
for a,d in [(0x1005b63f,0x1011cf70),(0x1005b6fa,0x10119320),(0x1005b7ca,0x100ea240),(0x1005b800,0x100f91b0),(0x1005b867,0x10119de0),(0x1005b8a3,0x100f2a50),(0x1005b8f2,0x10119320),(0x1005b91e,0x100dfea0),(0x1005b9f2,0x10088ca0),(0x1005ba1e,0x100f9100),(0x1005ba8c,0x100fc9f0),(0x1005bac1,0x10116a40),(0x100afd19,0x100fc6c0)]:rel(a,d)
anchors={
0x1005b41c:'comiss xmm0,xmm1',0x1005b425:'cmp DWORD PTR [edi+0x128],0x0',0x1005b432:'cmp DWORD PTR [edi+0x140],0x0',0x1005b448:'cmp DWORD PTR [eax+0x1c4],0x3',0x1005b451:'comiss xmm1,DWORD PTR [edi+0x1b0]',0x1005b45e:'cmp BYTE PTR [edi+0x178],0x0',0x1005b46b:'push 0x0',0x1005b46d:'push 0x1',0x1005b46f:'push 0x7',0x1005b471:'call DWORD PTR [eax+0x198]',0x1005b47b:'call DWORD PTR [eax+0x190]',0x1005b48d:'addsd xmm0,QWORD PTR ds:0x101a1e18',0x1005b499:'movss DWORD PTR [edi+0x1b0],xmm0',0x1005b4a6:'ret',0x1005b4a7:'cmp DWORD PTR [edi+0x1e4],0x0',0x1005b4b0:'cmp DWORD PTR [edi+0x1b8],0x0',0x1005b4bd:'call DWORD PTR [eax+0x1c0]',0x1005b4c8:'ret',0x1005b4c9:'comiss xmm1,DWORD PTR [edi+0x1b0]',0x1005b4d6:'cmp BYTE PTR [edi+0x178],0x0',0x1005b4e1:'push 0x0',0x1005b4e3:'push 0x1',0x1005b4e7:'push 0x14',
0x1005b51a:'mov eax,DWORD PTR [edi+0x4]',0x1005b521:'push 0x1',0x1005b573:'push DWORD PTR [edi+0x1f8]',0x1005b563:'addss xmm5,xmm1',0x1005b56f:'addss xmm4,xmm2',0x1005b579:'addss xmm6,xmm3',0x1005b57d:'addss xmm5,xmm7',0x1005b582:'addss xmm4,DWORD PTR [ebp-0x8]',0x1005b587:'addss xmm6,DWORD PTR [ebp-0x4]',0x1005b5c4:'addss xmm5,DWORD PTR [eax+0x8]',0x1005b5c9:'addss xmm4,DWORD PTR [eax+0xc]',0x1005b5f8:'addss xmm5,xmm3',0x1005b604:'addss xmm4,xmm1',0x1005b608:'addss xmm0,DWORD PTR [eax+0x10]',0x1005b60d:'addss xmm5,DWORD PTR [ebp-0x8]',0x1005b612:'addss xmm4,xmm6',0x1005b616:'addss xmm0,xmm2',0x1005b624:'addss xmm0,xmm7',0x1005b62d:'movss xmm0,DWORD PTR [eax+0x54]',0x1005b635:'movss DWORD PTR [esp],xmm0',0x1005b632:'lea eax,[ebp-0x14]',0x1005b63b:'lea eax,[ebp-0x20]',
0x1005b64d:'push DWORD PTR [eax+0x20c]',0x1005b653:'push 0x0',0x1005b655:'push DWORD PTR ds:0x10226660',0x1005b65b:'push 0x8',0x1005b65d:'call DWORD PTR ds:0x10223000',0x1005b663:'push 0x1',0x1005b665:'call DWORD PTR ds:0x10223008',0x1005b66b:'call DWORD PTR ds:0x10223004',0x1005b67a:'push DWORD PTR [eax+0x20c]',0x1005b680:'push 0x0',0x1005b682:'push DWORD PTR ds:0x10226490',0x1005b688:'push 0x1',0x1005b68a:'call DWORD PTR ds:0x10223000',0x1005b690:'mov eax,DWORD PTR [edi+0x4]',0x1005b699:'call DWORD PTR ds:0x10223064',0x1005b6a0:'call DWORD PTR ds:0x10223010',0x1005b6a6:'add esp,0x40',0x1005b6a9:'push 0x101ab5e4',0x1005b6ae:'call DWORD PTR ds:0x10223020',0x1005b6b4:'push 0x1',0x1005b6b6:'call DWORD PTR ds:0x10223008',0x1005b6bc:'push 0x101b44e4',0x1005b6c1:'call DWORD PTR ds:0x10223020',0x1005b6c7:'push 0x0',0x1005b6c9:'call DWORD PTR ds:0x10223010',0x1005b6d2:'call DWORD PTR ds:0x10223004',0x1005b6de:'cmp BYTE PTR [eax+0x21ea],0x0',0x1005b6e7:'dec DWORD PTR [edi+0x1e4]',0x1005b6ed:'mov esi,DWORD PTR [eax+0x2814]',0x1005b6f6:'add eax,0x74',0x1005b70e:'call DWORD PTR [eax+0x228]',
0x1005b726:'push 0x0',0x1005b741:'push 0x0',0x1005b747:'push 0x0',0x1005b749:'push DWORD PTR [edi+0x168]',0x1005b753:'addss xmm4,xmm1',0x1005b764:'addss xmm1,xmm2',0x1005b768:'addss xmm0,xmm3',0x1005b76c:'mov DWORD PTR [esp+0x4],0x0',0x1005b779:'mov DWORD PTR [esp],0x0',0x1005b78d:'lea eax,[ebp-0x38]',0x1005b791:'lea eax,[ecx+0x8]',0x1005b795:'movzx eax,WORD PTR ds:0x10231f50',0x1005b79d:'mov DWORD PTR [esp],0x0',0x1005b7a5:'push DWORD PTR [ecx+0x20c]',0x1005b7ad:'cmp esi,0x1',0x1005b7b0:'setne al',0x1005b7b4:'call DWORD PTR ds:0x10223134',0x1005b7c0:'add esp,0x30',0x1005b7c3:'push 0x0',0x1005b7c5:'push 0x101b45e8',0x1005b7d2:'mov DWORD PTR [esp+0x4],0x3f800000',0x1005b7da:'mov DWORD PTR [esp],0x3f800000',0x1005b7e1:'push 0x2',0x1005b7e3:'push 0xfffffffe',0x1005b7e5:'call DWORD PTR ds:0x102230b0',0x1005b7f1:'add esp,0x4',0x1005b7f8:'cvtdq2ps xmm0,xmm0',0x1005b7fb:'movss DWORD PTR [esp],xmm0',
0x1005b816:'test DWORD PTR [eax+0x1a8],0x4000',0x1005b84a:'add eax,0x8',0x1005b84d:'mov DWORD PTR [esp+0xc],0x40000000',0x1005b855:'movss DWORD PTR [esp+0x8],xmm1',0x1005b85b:'movss DWORD PTR [esp+0x4],xmm0',0x1005b861:'movss DWORD PTR [esp],xmm2',0x1005b86c:'mov esi,DWORD PTR [edi]',0x1005b871:'cmp BYTE PTR [edi+0x178],0x0',0x1005b878:'push 0x0',0x1005b87a:'push 0x1',0x1005b87e:'push 0xa',0x1005b882:'push 0x2',0x1005b884:'push 0x0',0x1005b886:'call DWORD PTR ds:0x102230b0',0x1005b88f:'add eax,0x4',0x1005b895:'call DWORD PTR [esi+0x198]',0x1005b8a1:'push 0x5',0x1005b8b1:'or DWORD PTR [eax+0x118],0x2',0x1005b8d0:'addss xmm2,DWORD PTR [eax+0x68]',0x1005b8d5:'addss xmm1,DWORD PTR [eax+0x78]',0x1005b8da:'addss xmm0,DWORD PTR [eax+0x7c]',0x1005b906:'call DWORD PTR [eax+0x228]',0x1005b916:'mov DWORD PTR [esp],0x3e31d0d4',0x1005b923:'movss xmm0,DWORD PTR [edi+0x198]',0x1005b92b:'addss xmm0,DWORD PTR [edi+0x19c]',0x1005b933:'movss xmm1,DWORD PTR ds:0x10226850',0x1005b93b:'movss DWORD PTR [edi+0x19c],xmm0',0x1005b955:'addsd xmm0,QWORD PTR ds:0x101a1e28',0x1005b961:'movss DWORD PTR [edi+0x1a0],xmm0',
0x1005b969:'push DWORD PTR [eax+0x2288]',0x1005b96f:'push DWORD PTR [eax+0x4]',0x1005b972:'cvttss2si eax,xmm1',0x1005b976:'push eax',0x1005b977:'mov eax,DWORD PTR [edi+0x18c]',0x1005b97d:'push 0x2',0x1005b97f:'push 0x3',0x1005b986:'mov DWORD PTR [esp+0xc],0x46000000',0x1005b993:'mov eax,DWORD PTR [edi+0x190]',0x1005b99c:'mov eax,DWORD PTR [edi+0x194]',0x1005b9a7:'movss xmm0,DWORD PTR [ebp-0x50]',0x1005b9b3:'movss xmm0,DWORD PTR [ebp-0x4c]',0x1005b9bd:'movss xmm0,DWORD PTR [ebp-0x48]',0x1005b9c9:'movss xmm0,DWORD PTR [ebp-0x5c]',0x1005b9ce:'push 0x1',0x1005b9d4:'movss xmm0,DWORD PTR [ebp-0x58]',0x1005b9de:'movss xmm0,DWORD PTR [ebp-0x54]',0x1005b9e8:'lea eax,[ebp-0x44]',0x1005b9eb:'mov ecx,DWORD PTR [edi+0x160]',0x1005b9f1:'push eax',0x1005ba03:'mov DWORD PTR [esp],0x3f800000',0x1005ba0e:'addss xmm0,DWORD PTR ds:0x101a1390',0x1005ba16:'movss DWORD PTR [edi+0x1d8],xmm0',
0x1005ba23:'cmp BYTE PTR [edi+0x1a5],0x0',0x1005ba30:'cmp DWORD PTR [edi+0x1a8],0x0',0x1005ba3d:'mov BYTE PTR [edi+0x1a5],0x1',0x1005ba44:'mov ecx,DWORD PTR ds:0x10222ee4',0x1005ba4a:'mov eax,DWORD PTR [ecx]',0x1005ba4c:'call DWORD PTR [eax+0x20]',0x1005ba4f:'test eax,eax',0x1005ba58:'push 0x64',0x1005ba5a:'push 0x0',0x1005ba65:'add eax,DWORD PTR [edi+0x1a8]',0x1005ba6b:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1005ba73:'mov DWORD PTR [esp],0x3f800000',0x1005ba81:'push 0x1',0x1005ba86:'push DWORD PTR [eax+0x20c]',0x1005ba91:'add esp,0x1c',0x1005ba9c:'push 0x1',0x1005ba9e:'push ecx',0x1005ba9f:'sub esp,0xc',0x1005baa4:'push esp',0x1005baa5:'call DWORD PTR [eax+0x104]',0x1005bab0:'push 0x1',0x1005bab2:'push 0x1',0x1005baba:'add eax,DWORD PTR [edi+0x1a8]',0x1005bac6:'add esp,0x20',0x1005bad7:'mov DWORD PTR [eax+0x2298],0x1',0x1005baf3:'addsd xmm0,QWORD PTR ds:0x101a1e10',0x1005baff:'movss DWORD PTR [eax+0x22a0],xmm0',0x1005bb07:'cmp DWORD PTR [edi+0x1e4],0x0',0x1005bb1a:'addsd xmm0,QWORD PTR ds:0x101aeca0',0x1005bb26:'movss DWORD PTR [edi+0x1cc],xmm0',0x1005bb37:'addss xmm0,xmm1',0x1005bb3b:'movss DWORD PTR [edi+0x1d0],xmm0',0x1005bb4e:'addss xmm0,xmm1',0x1005bb52:'movss DWORD PTR [edi+0x1cc],xmm0',0x1005bb5f:'ret',
0x10119320:'jmp DWORD PTR ds:0x10222f94',0x100dfeac:'mov ecx,DWORD PTR [edx+0x28]',0x100dfeb1:'mov ecx,DWORD PTR [edx+0x2c]',0x100dfeb7:'mov ecx,DWORD PTR [edx+0x30]',0x100dfebe:'ret 0x8',0x100afd14:'push 0x101ce070',0x100afd1e:'fstp DWORD PTR ds:0x10226850',0x100e681a:'push 0x1',0x100e681c:'push 0x101daf8c',0x100e6826:'call DWORD PTR ds:0x10223074',0x100e6833:'mov ds:0x10226660,eax'
}
for a,t in anchors.items():at(a,t)
assert all(t.split()[0] in ['mov','movss','cvtps2pd','addsd','cvtpd2ps','addss'] for a,t in ins.items()if 0x1005bb0e<=a<0x1005bb43), 'final clip comparison flags must survive until JG'
expected=[0.25,40.,200.,220.,20.,80.,32.,2.,struct.unpack('<f',struct.pack('<f',.1))[0],5.,.25,struct.unpack('<f',struct.pack('<f',.15))[0],.35,1.,.2,.06]
assert [q['value']for q in e['constants']]==expected
for q in e['constants']:assert struct.unpack('<'+q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]==q['value']
assert [q['value']for q in e['literals']]==['aurora/gunsmoke.aur','models/weapons/mp5/v_mp5.mdl','mp5_shoot','sk_cof_glock','KillWpnPart']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert string(0x1021d62c)=='.?AVCMp5@@'
for t in e['vtables']:
 for s in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(s['offset'],16),4))[0]==int(s['target'],16)
assert {s['offset']:s['target']for s in e['vtables'][0]['slots']}=={'0x190':'0x1011e4a0','0x198':'0x1011f5d0','0x1a4':'0x1005b400','0x1c0':'0x1005bb60'}
assert {s['offset']:s['target']for s in e['vtables'][1]['slots']}=={'0x104':'0x1000d5a0','0x228':'0x100e01e0'}
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
for k,v in {('WEAPON',0x18c):'m_AccuracyVector',('WEAPON',0x198):'m_flKickPerShot',('WEAPON',0x19c):'m_flCurrentKick',('WEAPON',0x1a0):'m_flNextKickReductionTime',('PLAYER',0x21ea):'m_bInfiniteAmmo',('PLAYER',0x2814):'m_iViewValue',('PLAYER',0x2298):'m_iExtraSoundTypes',('ENTVARS',0x280):'vuser3',('ENTVARS',0x68):'punchangle',('ENTVARS',0x74):'v_angle',('ENTVARS',0x1c4):'waterlevel'}.items():assert fields[k]==v
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert [names[(a-0x10222f48)//4]for a in [0x10222f94,0x10223000,0x10223004,0x10223008,0x10223010,0x10223020,0x10223064,0x10223074,0x102230b0,0x10223134]]==['pfnMakeVectors','pfnMessageBegin','pfnMessageEnd','pfnWriteByte','pfnWriteShort','pfnWriteString','pfnIndexOfEdict','pfnRegUserMsg','pfnRandomLong','pfnPlaybackEvent']
assert sha(R/e['prior_reviews']['path'])==e['prior_reviews']['sha256']
prior=json.loads((P/'prior-reviews.json').read_text(encoding='utf8'));notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==1 and notes[0]['address']=='0x1005b400' and set(prior)=={'server:0x1005b400'}
assert set(re.findall(r'^  Основание: (.+)$',prior['server:0x1005b400'],re.M))<=set(notes[0]['evidence_paths'])
assert all((R/p).is_file()for p in notes[0]['evidence_paths'])
print(f'PASS MP5 primary: 1 expanded primary + 2 small support C / 5 ASM including 2 producer slices / {rows} byte rows; all 21 branches, effect order/ABI, vectors, bullet/recoil/audio/deadlines, descriptors and old refs verified. Static only; no new reviews counted.')
