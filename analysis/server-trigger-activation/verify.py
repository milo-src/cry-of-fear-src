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
 return raw(a,n).decode('cp1251')

primary='1010d050 10108bc0 1010a4c0 1010e840 1010e870 10109c40 10110f40 10110cf0 10111000 10108250 10108610 101086d0 10115e80 10115f40 10115f50 1010cf70 1010f040'.split()
ends='1010d18d 10108d80 1010a5ec 1010e864 1010e878 10109d0f 10110f76 10110d18 1011100f 101082ac 1010866c 1010872c 10115e85 10115f45 10115f55 1010cfdc 1010f062'.split()
expected_ranges={a:(int(a,16),int(hi,16))for a,hi in zip(primary,ends)}
assert e['primary']==primary and len(e['source_c'])==26 and len(e['ranges'])==27 and not e['target_executed']
assert {f['entry'][2:]:(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in primary}==expected_ranges
# Audited opcode checkpoints, not merely assertions against decompiler text.
points={
0x1010d057:'mov edx,0x101c0f00',0x1010d060:'mov esi,DWORD PTR [ebx+0x4]',0x1010d08c:'jne 0x1010d0ba',0x1010d08e:'push DWORD PTR [ebx+0x8]',0x1010d091:'call 0x1016f5ec',0x1010d09c:'fstp DWORD PTR [ebp+0x8]',0x1010d0a5:'movss DWORD PTR [eax+0x1e4],xmm0',0x1010d0ae:'mov DWORD PTR [ebx+0xc],0x1',0x1010d0b7:'ret 0x4',0x1010d0ba:'mov ecx,0x101e1894',0x1010d0e8:'jne 0x1010d109',0x1010d0ed:'call 0x1016b55e',0x1010d0f5:'or DWORD PTR [edi+0x178],eax',0x1010d109:'mov eax,0x101e18a0',0x1010d137:'jne 0x1010d17e',0x1010d13c:'call 0x1016b55e',0x1010d144:'sub eax,0x1',0x1010d147:'je 0x1010d15c',0x1010d149:'sub eax,0x1',0x1010d14c:'je 0x1010d166',0x1010d150:'mov DWORD PTR [ebx+0xc],0x1',0x1010d15c:'or DWORD PTR [edi+0x178],0x2000',0x1010d166:'or DWORD PTR [edi+0x178],0x1000',0x1010d172:'mov DWORD PTR [ebx+0xc],0x1',0x1010d17e:'push ebx',0x1010d17f:'mov ecx,edi',0x1010d181:'call 0x10102480',0x1010d18a:'ret 0x4',
0x10109c45:'mov esi,DWORD PTR [ecx+0x4]',0x10109c49:'cmp DWORD PTR [esi+0x248],0x0',0x10109c50:'jne 0x10109d06',0x10109c56:'mov ecx,DWORD PTR [esi+0x1d4]',0x10109c5e:'jne 0x10109cc1',0x10109c63:'mov eax,DWORD PTR [ecx+0x1a8]',0x10109c69:'test al,0x8',0x10109c6b:'je 0x10109c81',0x10109c73:'shr eax,1',0x10109c76:'not eax',0x10109c79:'and eax,0x1',0x10109c81:'test al,0x20',0x10109c83:'je 0x10109c95',0x10109c8d:'and eax,0x1',0x10109c95:'push 0x101e1760',0x10109c9b:'call 0x1000aaf0',0x10109cab:'je 0x10109cb7',0x10109caf:'and eax,0x4',0x10109cb9:'and eax,0x8',0x10109cc9:'mov edi,DWORD PTR [eax+0x98]',0x10109ccf:'lea ebx,[ecx+edi*1]',0x10109cd4:'call 0x1000aaf0',0x10109cde:'jne 0x10109cfa',0x10109ce0:'mov eax,DWORD PTR [esi+0x1d0]',0x10109ce8:'je 0x10109d06',0x10109cee:'call 0x1000aba0',0x10109cf8:'je 0x10109d06',0x10109cfc:'mov eax,0x1',0x10109d08:'xor eax,eax',0x10109d0c:'ret 0x4',
0x10108bcc:'movss xmm0,DWORD PTR [edi+0x58]',0x10108bd1:'comiss xmm0,DWORD PTR [eax]',0x10108bd4:'ja 0x10108d79',0x10108bdf:'push DWORD PTR [edi+0x17c]',0x10108be5:'call 0x10119060',0x10108bef:'je 0x10108d78',0x10108bfa:'mov ecx,0x101e1ecc',0x10108c3a:'jne 0x10108c9d',0x10108c3c:'mov eax,DWORD PTR [esi+0x194]',0x10108c44:'je 0x10108d77',0x10108c4a:'mov eax,DWORD PTR [eax+0x80]',0x10108c50:'mov ecx,0x101a2130',0x10108c7f:'jne 0x10108d77',0x10108c88:'movss xmm0,DWORD PTR [eax+0x24]',0x10108c8d:'addss xmm0,DWORD PTR ds:0x101a1390',0x10108c95:'movss DWORD PTR [eax+0x24],xmm0',0x10108c9d:'mov eax,DWORD PTR [esi+0x1ec]',0x10108ca5:'je 0x10108cd1',0x10108caa:'push 0x64',0x10108cac:'push 0x0',0x10108cb1:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x10108cb9:'mov DWORD PTR [esp],0x3f800000',0x10108cc1:'push 0x2',0x10108cc3:'push DWORD PTR [esi+0x20c]',0x10108cc9:'call 0x100fc9f0',0x10108cd1:'push ebx',0x10108cd2:'lea ecx,[edi+0xe4]',0x10108cd8:'call 0x10017740',0x10108cde:'mov DWORD PTR [esp],0x0',0x10108ce5:'lea ecx,[edi+0xe4]',0x10108ceb:'push 0x3',0x10108ced:'call 0x10017790',0x10108cf2:'push eax',0x10108cf3:'mov ecx,edi',0x10108cf5:'call 0x10102930',0x10108cfd:'cmp DWORD PTR [eax+0x1d8],0x0',0x10108d06:'mov eax,DWORD PTR [ebx]',0x10108d08:'mov ecx,ebx',0x10108d0a:'call DWORD PTR [eax+0xd0]',0x10108d12:'je 0x10108d32',0x10108d17:'push ebx',0x10108d18:'mov ecx,DWORD PTR [eax+0x1d8]',0x10108d29:'push ecx',0x10108d2a:'call 0x1011a180',0x10108d32:'movss xmm0,DWORD PTR [edi+0x10c]',0x10108d3d:'comiss xmm0,xmm1',0x10108d45:'jbe 0x10108d5f',0x10108d47:'mov DWORD PTR [edi+0x78],0x1010e870',0x10108d4e:'movss DWORD PTR [esp],xmm0',0x10108d53:'call DWORD PTR [eax+0x8]',0x10108d5f:'mov DWORD PTR [edi+0x7c],0x0',0x10108d66:'mov DWORD PTR [esp],0x3dcccccd',0x10108d6d:'call DWORD PTR [eax+0x8]',0x10108d70:'mov DWORD PTR [edi+0x78],0x101028e0',0x10108d7d:'ret 0x4',
0x1010e84a:'push DWORD PTR [edi+0x4]',0x1010e84d:'call 0x10109c40',0x1010e852:'test eax,eax',0x1010e854:'je 0x1010e85e',0x1010e856:'push edi',0x1010e857:'mov ecx,esi',0x1010e859:'call 0x10108bc0',0x1010e861:'ret 0x4',0x1010e870:'mov DWORD PTR [ecx+0x78],0x0',0x1010e877:'ret',
0x10110f43:'movss xmm0,DWORD PTR [esi+0x10c]',0x10110f4b:'ucomiss xmm0,DWORD PTR ds:0x101a1370',0x10110f56:'jp 0x10110f62',0x10110f58:'mov DWORD PTR [esi+0x10c],0x3e4ccccd',0x10110f62:'call 0x1010ba80',0x10110f69:'mov ecx,esi',0x10110f6b:'mov DWORD PTR [esi+0x7c],0x1010e840',0x10110f72:'pop esi',0x10110f73:'jmp DWORD PTR [eax+0x30]',0x10111000:'mov DWORD PTR [ecx+0x10c],0xbf800000',
0x1010f043:'mov ecx,DWORD PTR [eax+0x1ec]',0x1010f04b:'je 0x1010f061',0x1010f052:'mov eax,DWORD PTR [eax+0x98]',0x1010f058:'add eax,ecx',0x1010f05a:'push eax',0x1010f05b:'call 0x10116a30',0x1010f060:'pop ecx',0x1010f061:'ret',0x10116a34:'jmp DWORD PTR ds:0x10222f4c',
0x1010cf77:'mov edx,0x101e2398',0x1010cfa9:'jne 0x1010cfce',0x1010cfab:'push DWORD PTR [esi+0x8]',0x1010cfae:'call 0x1016f5ec',0x1010cfb6:'call 0x1013df50',0x1010cfbb:'mov DWORD PTR [edi+0x14c],eax',0x1010cfc2:'mov DWORD PTR [esi+0xc],0x1',0x1010cfcb:'ret 0x4',0x1010cfd1:'call 0x10102480',0x1010cfd9:'ret 0x4',0x1013df50:'cmp DWORD PTR ds:0x102328ec,0x2',0x1013df57:'jl 0x1013df61',0x1013df5c:'fisttp DWORD PTR [esp]',0x1013df9c:'shr eax,cl',0x1013df9e:'xor eax,edx',0x1013dfa0:'sub eax,edx',0x1013dfc6:'mov eax,0x80000000',
0x10110cf0:'cmp DWORD PTR [ecx+0x14c],0x0',0x10110cf7:'mov DWORD PTR [ecx+0x10c],0xbf800000',0x10110d01:'mov DWORD PTR [ecx+0x80],0x1010a4c0',0x10110d0b:'jne 0x10110d17',0x10110d0d:'mov DWORD PTR [ecx+0x14c],0x2',0x10110d17:'ret',
0x1010a4ca:'dec DWORD PTR [esi+0x14c]',0x1010a4d0:'lea ecx,[esi+0xe4]',0x1010a4d6:'call 0x10017740',0x1010a4db:'cmp DWORD PTR [esi+0x14c],0x0',0x1010a4e2:'jl 0x1010a5e6',0x1010a4ee:'call 0x100177a0',0x1010a4f3:'mov edx,0x101a2130',0x1010a4f8:'mov ecx,DWORD PTR [eax+0x4]',0x1010a534:'test BYTE PTR [eax+0x1a4],0x1',0x1010a546:'mov eax,DWORD PTR [esi+0x14c]',0x1010a54e:'je 0x1010a5bf',0x1010a552:'je 0x1010a5e6',0x1010a558:'sub eax,0x1',0x1010a55b:'je 0x1010a5a9',0x1010a55d:'sub eax,0x1',0x1010a560:'je 0x1010a593',0x1010a562:'sub eax,0x1',0x1010a565:'je 0x1010a57d',0x1010a567:'push 0x101e23e8',0x1010a56c:'push 0x1',0x1010a56e:'call DWORD PTR ds:0x1022303c',0x1010a57d:'push 0x101e23d0',0x1010a593:'push 0x101e23b8',0x1010a5a9:'push 0x101e23a0',0x1010a5c1:'je 0x1010a5d3',0x1010a5c3:'push 0x101e2400',0x1010a5ca:'call DWORD PTR ds:0x1022303c',0x1010a5d3:'lea ecx,[esi+0xe4]',0x1010a5d9:'call 0x10017790',0x1010a5de:'push eax',0x1010a5df:'mov ecx,esi',0x1010a5e1:'call 0x10108bc0',0x1010a5e9:'ret 0x10',
}
for a,t in points.items():at(a,t)
factory={0xa:'test esi,esi',0xc:'jne 0x10108271',0xe:'call DWORD PTR ds:0x10222f9c',0x16:'je 0x1010826e',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x29:'je 0x10108282',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne 0x101082a9',0x32:'push 0x180',0x37:'push ecx',0x38:'call DWORD PTR ds:0x10223044',0x46:'je 0x101082a4',0x48:None,0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}
for base,vp in [(0x10108250,0x101e2278),(0x10108610,0x101e1dac),(0x101086d0,0x101e1ee0)]:
 for off,t in factory.items():
  if t and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):op,d=t.split();t=op+' '+hex(int(d,16)+base-0x10108250)
  at(base+off,t or f'mov DWORD PTR [eax],{hex(vp)}')
 ref=raw(0x10108430,0x5c);cur=raw(base,0x5c);assert ref[:0x4a]+ref[0x4e:]==cur[:0x4a]+cur[0x4e:]
tails={0x10115e80:0x10108250,0x10115f40:0x10108610,0x10115f50:0x101086d0,0x1011100a:0x10110f40}
for a,d in tails.items():rel(a,d,0xe9)
expected_calls={0x1010d091:0x1016f5ec,0x1010d0ed:0x1016b55e,0x1010d13c:0x1016b55e,0x1010d181:0x10102480,0x10108be5:0x10119060,0x10108cc9:0x100fc9f0,0x10108cd8:0x10017740,0x10108ced:0x10017790,0x10108cf5:0x10102930,0x10108d2a:0x1011a180,0x1010a4d6:0x10017740,0x1010a4ee:0x100177a0,0x1010a5d9:0x10017790,0x1010a5e1:0x10108bc0,0x1010e84d:0x10109c40,0x1010e859:0x10108bc0,0x10109c9b:0x1000aaf0,0x10109cd4:0x1000aaf0,0x10109cee:0x1000aba0,0x10110f62:0x1010ba80,0x1010cfae:0x1016f5ec,0x1010cfb6:0x1013df50,0x1010cfd1:0x10102480,0x1010f05b:0x10116a30}
direct={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in expected_ranges.values())};assert direct==expected_calls
for a,d in direct.items():rel(a,d)
# Every primary direct jump stays in its own body except the four explicit tails.
branches=0
for a,t in ins.items():
 m=re.fullmatch(r'j\w+ (0x[0-9a-f]+)',t)
 if m:
  owner=next(((lo,hi)for lo,hi in expected_ranges.values()if lo<=a<hi),None)
  if owner:
   target=int(m[1],16);assert owner[0]<=target<owner[1]and target in ins or tails.get(a)==target,(hex(a),t);branches+=1
literals={0x101c0f00:'damage',0x101e1894:'damagetype',0x101e18a0:'cangib',0x101e1760:'func_pushable',0x101e1ecc:'trigger_secret',0x101a2130:'player',0x101e23e8:'There are more to go...',0x101e23d0:'Only 3 more to go...',0x101e23b8:'Only 2 more to go...',0x101e23a0:'Only 1 more to go...',0x101e2400:'Sequence completed!',0x101e2398:'count'}
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
for a,s in literals.items():assert string(a)==s
rt=[(0x101e1774,0x102016e8,0x1021f9c8,'CTriggerHurt',0x10110de0,0x1000df90,0x1010d050),(0x101e2278,0x10201a10,0x1021fae0,'CTriggerCounter',0x10110cf0,0x1010f040,0x1010cf70),(0x101e1dac,0x102018a8,0x1021fa68,'CTriggerMultiple',0x10110f40,0x1010f040,0x10102480),(0x101e1ee0,0x10201904,0x1021fa88,'CTriggerOnce',0x10111000,0x1010f040,0x10102480)]
for ix,(vp,col,ty,name,spawn,prec,kv)in enumerate(rt):
 assert struct.unpack('<I',raw(vp-4,4))[0]==col and struct.unpack('<5I',raw(col,20))[3]==ty and string(ty+8)=='.?AV'+name+'@@'
 slots={4:0x10017110,8:0x1000e1f0,0x2c:spawn,0x30:prec,0x34:kv,0x38:0x10102b20,0x3c:0x10102890,0x40:0x1010e940}
 assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][ix]['slots']}==slots
 for off,d in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==d
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[t['name'],f['name']]=(ty,off)
assert fields=={('TOGGLE','m_flWait'):(0,0x10c),('TOGGLE','m_cTriggersLeft'):(10,0x14c),('TOGGLE','m_sMaster'):(1,0x17c),('TOGGLE','m_bitsDamageInflict'):(10,0x178),('BASE','m_fNextThink'):(15,0x58),('ENTVARS','classname'):(1,0),('ENTVARS','enemy'):(6,0x194),('ENTVARS','spawnflags'):(10,0x1a4),('ENTVARS','flags'):(0,0x1a8),('ENTVARS','targetname'):(1,0x1d0),('ENTVARS','netname'):(1,0x1d4),('ENTVARS','message'):(1,0x1d8),('ENTVARS','dmg'):(0,0x1e4),('ENTVARS','noise'):(17,0x1ec),('ENTVARS','iuser1'):(10,0x248)}
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f4c:'pfnPrecacheSound',0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x1022303c:'pfnAlertMessage'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000') and raw(0x100b4ab0,7)==bytes.fromhex('bf482f2210f3a5')
assert struct.unpack('<f',raw(0x101a1370,4))[0]==0 and struct.unpack('<f',raw(0x101a1390,4))[0]==1
sdk=(R/'external/hlsdk-portable/dlls/cbase.h').read_text();assert re.search(r'DMG_NEVERGIB\s+\(1 << 12\)',sdk)and re.search(r'DMG_ALWAYSGIB\s+\(1 << 13\)',sdk)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'trigger_counter':(776,0x10115e80),'trigger_multiple':(790,0x10115f40),'trigger_once':(791,0x10115f50),'?CounterUse@CTriggerCounter@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(61,0x1010a4c0),'?MultiTouch@CTriggerMultiple@@QAEXPAVCBaseEntity@@@Z':(207,0x1010e840),'?MultiWaitOver@CTriggerMultiple@@QAEXXZ':(208,0x1010e870)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==17 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS trigger-activation:17 complete saved C,26 C/27 ASM/{rows} byte rows,{len(points)+3*len(factory)} checkpoints,{branches} primary branches,24 direct calls,4 tails,4 API slots,15 native fields,6 exports; static only')

