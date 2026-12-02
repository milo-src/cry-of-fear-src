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
assert e['primary']=='1005c770 1005c7d0 1005c830 1005c850 1005c860 1005c880 1005c890 1005c910 1005c9a0 1005ca00 1005ca80 1005cb20 1005cb30 100e4f80'.split()
assert not e['target_executed'] and len(e['source_c'])==len(e['ranges'])==23
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
for a,d in [(0x1005cb20,0x1005c770),(0x1005cb30,0x1005c7d0)]:rel(a,d,0xe9)
for a,d in [(0x1005c839,0x1005ca00),(0x1005c865,0x10116990),(0x1005c86f,0x10119790),(0x1005c885,0x10116990),(0x1005c899,0x1000e9b0),(0x1005c8cc,0x1000e9e0),(0x1005c967,0x1011a030),(0x1005c983,0x1005c890),(0x1005ca1e,0x10117f60),(0x1005ca3d,0x10117f60),(0x1005ca57,0x1005c890),(0x1005ca63,0x10118460),(0x1005ca93,0x1000e850),(0x100e4f9b,0x10017780),(0x10017780,0x10017ba0),(0x1000e9c6,0x1000f530),(0x1000f558,0x1017bcbb),(0x1000ea04,0x1000f290),(0x1000ea0e,0x1000e8b0)]:rel(a,d)
# The two constructors have matching branches but distinct allocation/vptr values.
for start,size,vptr in [(0x1005c770,0x100,0x101b4888),(0x1005c7d0,0xdc,0x101b49ac)]:
 for off,t in {4:'mov esi,DWORD PTR [ebp+0x8]',0xa:'test esi,esi',0xc:'jne '+hex(start+0x21),0xe:'call DWORD PTR ds:0x10222f9c',0x16:'je '+hex(start+0x1e),0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x29:'je '+hex(start+0x32),0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne '+hex(start+0x59),0x32:'push '+hex(size),0x37:'push ecx',0x38:'call DWORD PTR ds:0x10223044',0x46:'je '+hex(start+0x54),0x48:'mov DWORD PTR [eax],'+hex(vptr),0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():at(start+off,t)
expected={
0x1005c833:'cmp DWORD PTR [ebp+0x8],0x0',0x1005c837:'je 0x1005c83e',0x1005c83f:'ret 0x10',0x1005c850:'ret 0x4',
0x1005c860:'push 0x101b4ae4',0x1005c86a:'push 0x101b4b00',0x1005c874:'add esp,0x8',0x1005c880:'push 0x101b4ac8',0x1005c88a:'pop ecx',
0x1005c8a1:'cmp eax,0xffffffff',0x1005c8a4:'jle 0x1005c8d6',0x1005c8a6:'cmp DWORD PTR [ecx+0x12c],eax',0x1005c8ac:'jne 0x1005c8b7',0x1005c8ae:'cmp DWORD PTR [esi+0xfc],0x0',0x1005c8b5:'jne 0x1005c8c4',0x1005c8b7:'mov DWORD PTR [ecx+0x134],0x0',0x1005c8c4:'mov DWORD PTR [ecx+0x12c],eax',0x1005c8d3:'ret 0x4',0x1005c8db:'push DWORD PTR [ebp+0x8]',0x1005c8de:'mov eax,DWORD PTR [eax+0x98]',0x1005c8e4:'add eax,DWORD PTR [ecx]',0x1005c8e6:'push eax',0x1005c8e7:'push 0x101a988c',0x1005c8ec:'push 0x2',0x1005c8ee:'call DWORD PTR ds:0x1022303c',0x1005c8f7:'add esp,0x10',0x1005c8fa:'mov DWORD PTR [eax+0x12c],0x0',0x1005c906:'ret 0x4',
0x1005c91b:'call DWORD PTR [eax+0x30]',0x1005c921:'push 0x101b4ae4',0x1005c92c:'call DWORD PTR ds:0x10222f50',0x1005c935:'mov DWORD PTR [ebp-0xc],0x41800000',0x1005c940:'mov DWORD PTR [ebp-0x8],0x41800000',0x1005c94b:'mov DWORD PTR [ebp-0x4],0x42100000',0x1005c952:'mov DWORD PTR [ebp-0x18],0xc1800000',0x1005c959:'mov DWORD PTR [ebp-0x14],0xc1800000',0x1005c960:'mov DWORD PTR [ebp-0x10],0xc2100000',0x1005c96f:'add esp,0x14',0x1005c974:'push 0x101aa610',0x1005c979:'mov DWORD PTR [eax+0x10c],0x0',0x1005c988:'mov DWORD PTR [esi+0x80],0x1005c830',
0x1005c9a5:'call DWORD PTR [eax+0x30]',0x1005c9ab:'push 0x101b4ac8',0x1005c9b0:'mov DWORD PTR [eax+0x10c],0x0',0x1005c9bd:'mov DWORD PTR [eax+0x108],0x0',0x1005c9ca:'mov DWORD PTR [eax+0x118],0x0',0x1005c9d7:'mov DWORD PTR [eax+0x134],0x0',0x1005c9ea:'call DWORD PTR ds:0x10222f50',
0x1005ca06:'cmp DWORD PTR [eax+0x1d0],0x0',0x1005ca0d:'jne 0x1005ca28',0x1005ca17:'push 0x101b4b0c',0x1005ca1c:'push 0x4',0x1005ca23:'add esp,0x18',0x1005ca28:'mov ecx,DWORD PTR [eax+0x1d8]',0x1005ca30:'jne 0x1005ca47',0x1005ca36:'push 0x101b4b3c',0x1005ca3b:'push 0x4',0x1005ca42:'add esp,0x18',0x1005ca4c:'mov eax,DWORD PTR [eax+0x98]',0x1005ca52:'add eax,ecx',0x1005ca54:'mov ecx,esi',0x1005ca5c:'push 0x101a2130',0x1005ca61:'push 0x0',0x1005ca6d:'je 0x1005ca75',0x1005ca6f:'mov DWORD PTR [eax+0x2510],esi',
0x1005ca87:'lea eax,[ebp-0x18]',0x1005ca8c:'push eax',0x1005ca8d:'lea eax,[ebp-0xc]',0x1005ca90:'push eax',0x1005ca91:'push 0x2',0x1005ca9e:'movss xmm0,DWORD PTR [ebp-0xc]',0x1005caa3:'movss DWORD PTR [eax+0x258],xmm0',0x1005caae:'movss xmm0,DWORD PTR [ebp-0x8]',0x1005cab3:'movss DWORD PTR [eax+0x25c],xmm0',0x1005cabe:'movss xmm0,DWORD PTR [ebp-0x4]',0x1005cac3:'movss DWORD PTR [eax+0x260],xmm0',0x1005cad6:'cvtps2pd xmm0,xmm0',0x1005cad9:'movsd QWORD PTR [esp+0x10],xmm0',0x1005cae7:'cvtps2pd xmm0,xmm0',0x1005caea:'movsd QWORD PTR [esp+0x8],xmm0',0x1005caf8:'cvtps2pd xmm0,xmm0',0x1005cafb:'movsd QWORD PTR [esp],xmm0',0x1005cb00:'push 0x101b4b5c',0x1005cb05:'push 0x1',0x1005cb07:'call DWORD PTR ds:0x1022303c',0x1005cb0d:'add esp,0x20',
0x100e4f83:'mov ecx,DWORD PTR [esi+0x2510]',0x100e4f8b:'je 0x100e4f95',0x100e4f8f:'call DWORD PTR [eax+0xe0]',0x100e4f95:'lea ecx,[esi+0x24dc]',0x100e4fa2:'jne 0x100e4ff9',0x100e4fa4:'cmp DWORD PTR [esi+0x230c],eax',0x100e4faa:'jne 0x100e4ff9',0x100e4fb1:'movss xmm0,DWORD PTR [esi+0x308]',0x100e4fb9:'comiss xmm0,DWORD PTR [eax]',0x100e4fbc:'ja 0x100e4ff9',0x100e4fc2:'call DWORD PTR [eax+0x25c]',0x100e4fc8:'mov ecx,DWORD PTR [esi+0x252c]',0x100e4fd0:'je 0x100e4ff9',0x100e4fd2:'cmp DWORD PTR [ecx+0x160],0x0',0x100e4fd9:'jne 0x100e4ff0',0x100e4fdb:'mov DWORD PTR [ecx+0x160],esi',0x100e4fe1:'mov ecx,DWORD PTR [esi+0x252c]',0x100e4fe7:'cmp DWORD PTR [ecx+0x160],0x0',0x100e4fee:'je 0x100e4ff9',0x100e4ff2:'pop esi',0x100e4ff3:'jmp DWORD PTR [eax+0x158]',
0x1000e853:'push DWORD PTR [ebp+0x10]',0x1000e859:'push DWORD PTR [ebp+0xc]',0x1000e85c:'push DWORD PTR [ebp+0x8]',0x1000e85f:'push DWORD PTR [eax+0x20c]',0x1000e865:'call DWORD PTR ds:0x1022307c',0x1000e86f:'ret 0xc',0x1000e9bc:'call DWORD PTR ds:0x10223070',0x1000f539:'jne 0x1000f540',0x1000f53b:'xor eax,eax',0x1000f53f:'ret',0x1000f542:'mov edi,DWORD PTR [ebx+0xa8]',0x1000f552:'jle 0x1000f573',0x1000f562:'je 0x1000f57b',0x1000f565:'add edi,0xb0',0x1000f571:'jl 0x1000f554',0x1000f575:'or eax,0xffffffff',0x1000f57c:'mov eax,esi',
0x1000ea16:'and eax,0x1',0x1000ea19:'mov DWORD PTR [esi+0xfc],eax',0x1000ea26:'mov DWORD PTR [ecx+0x138],eax',0x1000ea2f:'mov DWORD PTR [eax+0x13c],0x3f800000',0x1000ea39:'mov DWORD PTR [esi+0xf8],0x0',0x1000ea4a:'mov DWORD PTR [esi+0xf4],eax',
0x10017ba4:'je 0x10017bae',0x10017ba6:'mov edx,DWORD PTR [eax+0x4]',0x10017ba9:'cmp edx,DWORD PTR [ecx+0x4]',0x10017bac:'je 0x10017bb0',0x10017bae:'xor eax,eax',0x10017785:'neg eax',0x10017787:'sbb eax,eax',0x10017789:'neg eax',
0x1000e2e3:'mov eax,DWORD PTR [ecx+0x80]',0x1000e2eb:'je 0x1000e303',0x1000e2ed:'movss xmm0,DWORD PTR [ebp+0x14]',0x1000e2f8:'push DWORD PTR [ebp+0x10]',0x1000e2fb:'push DWORD PTR [ebp+0xc]',0x1000e2fe:'push DWORD PTR [ebp+0x8]',0x1000e301:'call eax',0x1000e304:'ret 0x10',
0x1011979c:'sub ecx,DWORD PTR [eax+0x98]',0x101197a3:'call DWORD PTR ds:0x10222fa4',0x101197b0:'je 0x101197f1',0x101197b3:'call DWORD PTR ds:0x10223060',0x101197be:'je 0x101197f1',0x101197c0:'mov eax,DWORD PTR [esi+0x28c]',0x101197c8:'jne 0x101197d8',0x101197cb:'call DWORD PTR ds:0x1022305c',0x101197d6:'je 0x101197e4',0x101197d8:'mov ecx,DWORD PTR [eax+0x7c]',0x101197dd:'je 0x101197e4',0x101197e1:'call DWORD PTR [eax+0x30]',0x101197e5:'call DWORD PTR ds:0x10222fa0',0x101197f1:'push 0x101e5844',0x101197f6:'push 0x1',0x101197f8:'call DWORD PTR ds:0x1022303c'
}
for a,t in expected.items():at(a,t)
for a in [0x1005ca0f,0x1005ca11,0x1005ca13,0x1005ca15]:at(a,'push 0x0')
for a in [0x1005ca32,0x1005ca33,0x1005ca34,0x1005ca35]:at(a,'push ecx')
primary_ranges=[(int(q['start'],16),int(q['end_exclusive'],16))for q in e['ranges']if q['entry'][2:]in e['primary']]
branches={a:t for a,t in ins.items()if any(lo<=a<hi for lo,hi in primary_ranges) and t.startswith('j')}
covered=set(expected)|{st+o for st in [0x1005c770,0x1005c7d0]for o in [0xc,0x16,0x29,0x30,0x46]}|{0x1005cb20,0x1005cb30}
assert set(branches)<=covered,branches.keys()-covered
assert not any(re.search(r'\[ebp\+0x(?:c|10|14)\]',t)for a,t in ins.items()if 0x1005c830<=a<0x1005c842)
assert raw(0x1005c850,3)==b'\xc2\x04\x00'
assert [q['value']for q in e['literals']]==['models/camera_player.mdl','view_point','models/tape_recorder.mdl','NULL Ent in UTIL_PrecacheOther\n','%s has no sequence named:%f\n','idle',"Add a name to this entity or I'll knock you out",'Error: Specify an animation!','X: %f - Y: %f - Z: %f\n','player']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
tables={}
for t in e['vtables']:
 addr=int(t['address'],16);slots={int(s['offset'],16):int(s['target'],16)for s in t['slots']};tables[addr]=slots
 for off,target in slots.items():assert struct.unpack('<I',raw(addr+off,4))[0]==target
assert len(tables[0x101b4888])==72 and len(tables[0x101b49ac])==71
for addr,wanted in {0x101b4888:{0x2c:0x1005c910,0x30:0x1005c860,0x34:0x101023c0,0x38:0x1000eaa0,0x3c:0x1000ea60,0xe0:0x1005ca80,0xe8:0x1000e2e0,0x11c:0x1005c850},0x101b49ac:{0x2c:0x1005c9a0,0x30:0x1005c880,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0xe0:0x1000e2a0,0xe8:0x1000e2e0},0x101a4da8:{0x25c:0x100e2a60}}.items():
 assert all(tables[addr][off]==target for off,target in wanted.items())
assert [r['name']for r in e['rtti']]==['.?AVCRealCamera@@','.?AVCViewPoint@@']
assert [[q['name']for q in r['bases']]for r in e['rtti']]==[['.?AVCRealCamera@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@'],['.?AVCViewPoint@@','.?AVCBaseEntity@@']]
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
for k,v in {('BASE',0x80):'m_pfnUse',('PLAYER',0x2510):'m_pCamera',('PLAYER',0x24dc):'m_pTank',('PLAYER',0x230c):'m_pSpecTank',('PLAYER',0x252c):'m_pActiveItem',('MONSTER',0x308):'m_flNextAttack',('ITEM',0x160):'m_pPlayer',('ENTVARS',0x258):'fuser1',('ENTVARS',0x25c):'fuser2',('ENTVARS',0x260):'fuser3',('ANIMATING',0xfc):'m_fSequenceLoops'}.items():assert fields[k]==v
assert len([f for f in e['field_descriptors']if f['table']=='ANIMATING'])==5
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];base=struct.unpack_from('<I',blob,nt+52)[0];erv=struct.unpack_from('<I',blob,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];fr=struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if f'{base+fr:08x}'in e['primary']:found[string(base+nr)]=(ob+oi,hex(base+fr))
assert found=={'?CameraUse@CRealCamera@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(46,'0x1005c830'),'?Think@CRealCamera@@UAEXXZ':(322,'0x1005ca80'),'real_camera':(736,'0x1005cb20'),'view_point':(805,'0x1005cb30')}
assert found=={q['name']:(q['ordinal'],q['entry'])for q in e['exports']}
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for addr,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10222f5c:'pfnSetSize',0x1022307c:'pfnGetBonePosition',0x10223070:'pfnGetModelPtr',0x1022303c:'pfnAlertMessage',0x10222fa4:'pfnCreateNamedEntity',0x10223060:'pfnEntOffsetOfPEntity',0x1022305c:'pfnPEntityOfEntOffset',0x10222fa0:'pfnRemoveEntity'}.items():assert names[(addr-0x10222f48)//4]==name
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==14 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS real camera: 14 primary + 9 support C / 23 ASM / {rows} byte rows; {len(branches)} primary branches; 4 PE exports, RTTI/slots/fields, first-player binding, bone outputs, sequence reset, variadic ABI and player gates verified. Static only.')
