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

primary='10090880 10091240 100aa2d0 100aa5b0 10108130 10115e50 1009d900 1009df40 100a6b80 100a7990 10110c30 10113110'.split()
ends='100908dc 1009129c 100aa2d5 100aa5b5 1010818c 10115e55 1009d931 1009df68 100a6bba 100a7c12 10110c35 10113290'.split()
expected_ranges={a:(int(a,16),int(hi,16))for a,hi in zip(primary,ends)}
assert e['primary']==primary and len(e['source_c'])==18 and len(e['ranges'])==21 and not e['target_executed']
assert {f['entry'][2:]:(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in primary}==expected_ranges
# Authored native checkpoints, independent of the C text and metadata names.
points={
0x1009d905:'call DWORD PTR [eax+0x30]',0x1009d90b:'mov DWORD PTR [eax+0x10c],0x0',0x1009d918:'mov DWORD PTR [eax+0x118],0x80',0x1009d926:'mov DWORD PTR [eax+0x108],0x0',0x1009d930:'ret',
0x1009df43:'mov DWORD PTR [eax+0x10c],0x0',0x1009df50:'mov DWORD PTR [eax+0x118],0x80',0x1009df5d:'mov DWORD PTR [eax+0x108],0x0',0x1009df67:'ret',
0x100a6b91:'add eax,DWORD PTR [edx+0x1cc]',0x100a6b98:'push 0x0',0x100a6ba4:'je 0x100a6bb6',0x100a6ba6:'mov ecx,DWORD PTR [esi+0x4]',0x100a6ba9:'add ecx,0x8',0x100a6bac:'push ecx',0x100a6bad:'push eax',0x100a6bb7:'ret 0x10',
0x100a7997:'mov esi,DWORD PTR [ebp+0x8]',0x100a799b:'mov edi,ecx',0x100a799d:'test esi,esi',0x100a799f:'je 0x100a7c0a',0x100a79a8:'cmp DWORD PTR [eax+0x1cc],0x0',0x100a79af:'je 0x100a7c0a',0x100a79b5:'mov ecx,DWORD PTR [eax+0x1d8]',0x100a79bc:'xor ebx,ebx',0x100a79c0:'je 0x100a79db',0x100a79cf:'push eax',0x100a79d0:'push ebx',0x100a79d9:'mov ebx,eax',0x100a79dd:'mov ecx,esi',0x100a79df:'call DWORD PTR [edx+0xd0]',0x100a79e7:'je 0x100a7b3a',0x100a79ed:'push DWORD PTR [esi+0x4]',0x100a79f5:'mov esi,eax',0x100a79fc:'je 0x100a7b3a',0x100a7a05:'cmp DWORD PTR [edx+0x1d8],0x0',0x100a7a0c:'jne 0x100a7b3a',0x100a7a18:'mov edx,DWORD PTR [edx+0x1cc]',0x100a7a25:'push 0x0',0x100a7a33:'je 0x100a7c09',
0x100a7a5e:'call DWORD PTR [eax+0xd0]',0x100a7a6b:'je 0x100a7a78',0x100a7a70:'subss xmm0,DWORD PTR [eax+0xe4]',0x100a7a78:'addss xmm0,DWORD PTR ds:0x101a1390',0x100a7a80:'lea eax,[ebp-0xc]',0x100a7a83:'push eax',0x100a7a84:'push esi',0x100a7a97:'mov eax,DWORD PTR [ebp-0x4]',0x100a7a9d:'movq QWORD PTR [esi+0x618],xmm0',0x100a7aa5:'mov DWORD PTR [esi+0x620],eax',0x100a7ab3:'movq QWORD PTR [ecx+0x50],xmm0',0x100a7abb:'mov DWORD PTR [ecx+0x58],eax',0x100a7ac1:'movq xmm0,QWORD PTR ds:0x10222f34',0x100a7ac9:'movq QWORD PTR [ecx+0x2c],xmm0',0x100a7ad3:'mov DWORD PTR [ecx+0x34],eax',0x100a7ad9:'movq xmm0,QWORD PTR [ecx+0x2c]',0x100a7ade:'movq QWORD PTR [ecx+0x20],xmm0',0x100a7ae6:'mov DWORD PTR [ecx+0x28],eax',0x100a7aed:'call DWORD PTR [eax+0xd0]',0x100a7af5:'je 0x100a7b10',0x100a7afd:'mov eax,DWORD PTR [eax+0x54]',0x100a7b00:'mov DWORD PTR [ecx+0x78],eax',0x100a7b06:'mov DWORD PTR [eax+0xa0],0x1',0x100a7b15:'and DWORD PTR [eax+0x1a8],0xfffffdff',0x100a7b22:'mov DWORD PTR [eax+0xa0],0x1',0x100a7b2c:'mov BYTE PTR [esi+0x1ea4],0x0',0x100a7b37:'ret 0x10',
0x100a7b3d:'cmp DWORD PTR [ecx+0x1d8],0x0',0x100a7b44:'je 0x100a7c09',0x100a7b4a:'test ebx,ebx',0x100a7b4c:'je 0x100a7c09',0x100a7b57:'mov ecx,DWORD PTR [ecx+0x1cc]',0x100a7b64:'push 0x0',0x100a7b72:'je 0x100a7c09',0x100a7b7f:'push ebx',0x100a7b99:'addss xmm0,DWORD PTR ds:0x101a1390',0x100a7bb9:'movq QWORD PTR [ecx+0x50],xmm0',0x100a7bc1:'mov DWORD PTR [ecx+0x58],eax',0x100a7bc7:'movq xmm0,QWORD PTR ds:0x10222f34',0x100a7bcf:'movq QWORD PTR [ecx+0x2c],xmm0',0x100a7bd9:'mov DWORD PTR [ecx+0x34],eax',0x100a7bdf:'movq xmm0,QWORD PTR [ecx+0x2c]',0x100a7be4:'movq QWORD PTR [ecx+0x20],xmm0',0x100a7bec:'mov DWORD PTR [ecx+0x28],eax',0x100a7bf2:'and DWORD PTR [eax+0x1a8],0xfffffdff',0x100a7bff:'mov DWORD PTR [eax+0xa0],0x1',0x100a7c0f:'ret 0x10',
0x1011311d:'push esi',0x1011311e:'push DWORD PTR [edi+0x17c]',0x1011312e:'je 0x10113288',0x10113138:'call DWORD PTR [eax+0xd0]',0x10113140:'je 0x10113288',0x1011314a:'mov ecx,DWORD PTR [eax+0x1cc]',0x1011315c:'push 0x0',0x1011316a:'je 0x1011326b',0x10113195:'call DWORD PTR [eax+0xd0]',0x101131a2:'je 0x101131af',0x101131a7:'subss xmm0,DWORD PTR [eax+0xe4]',0x101131af:'addss xmm0,DWORD PTR ds:0x101a1390',0x101131ba:'push eax',0x101131bb:'push esi',0x101131ce:'mov eax,DWORD PTR [ebp-0x4]',0x101131d4:'movq QWORD PTR [esi+0x618],xmm0',0x101131dc:'mov DWORD PTR [esi+0x620],eax',0x101131ea:'movq QWORD PTR [ecx+0x50],xmm0',0x101131f2:'mov DWORD PTR [ecx+0x58],eax',0x101131f8:'movq xmm0,QWORD PTR ds:0x10222f34',0x10113200:'movq QWORD PTR [ecx+0x2c],xmm0',0x1011320a:'mov DWORD PTR [ecx+0x34],eax',0x10113210:'movq xmm0,QWORD PTR [ecx+0x2c]',0x10113215:'movq QWORD PTR [ecx+0x20],xmm0',0x1011321d:'mov DWORD PTR [ecx+0x28],eax',0x10113224:'call DWORD PTR [eax+0xd0]',0x1011322c:'je 0x10113251',0x10113239:'movq QWORD PTR [ecx+0x74],xmm0',0x10113241:'mov DWORD PTR [ecx+0x7c],eax',0x10113247:'mov DWORD PTR [eax+0xa0],0x1',0x10113254:'and DWORD PTR [eax+0x1a8],0xfffffdff',0x10113261:'mov DWORD PTR [eax+0xa0],0x1',0x1011326b:'mov eax,DWORD PTR [edi+0x4]',0x1011326f:'test BYTE PTR [eax+0x1a4],0x1',0x10113276:'je 0x10113288',0x10113278:'push edi',0x10113279:'mov DWORD PTR [edi+0x7c],0x0',0x1011328d:'ret 0x4',
0x10119feb:'call DWORD PTR [eax+0xd0]',0x10119ff6:'je 0x1011a00d',0x10119ffc:'movq QWORD PTR [esi+0x618],xmm0',0x1011a007:'mov DWORD PTR [esi+0x620],eax',0x1011a011:'push DWORD PTR [eax+0x20c]',0x1011a017:'call DWORD PTR ds:0x10222fb8',
0x100f603b:'cmp BYTE PTR [edi+0x1ea4],0x0',0x100f6042:'jne 0x100f64da',0x100f64dc:'xor eax,eax',0x100f64e2:'ret 0x10',0x1004c281:'call 0x10119680',0x1004c286:'mov esi,eax',0x1004c28b:'test esi,esi',0x1004c28d:'je 0x1004c32b',0x1004c29d:'mov BYTE PTR [esi+0x1ea4],0x1',
0x10119aa7:'or DWORD PTR [eax+0x1a8],0x40000000',0x10119ab4:'mov DWORD PTR [eax+0x1d0],0x0',0x10012612:'push 0x281c',0x10012628:'mov DWORD PTR [eax],0x101a4da8',
}
for a,t in points.items():at(a,t)
factory={0xa:'test esi,esi',0xc:'jne 0x100908a1',0xe:'call DWORD PTR ds:0x10222f9c',0x16:'je 0x1009089e',0x18:'lea esi,[eax+0x80]',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x29:'je 0x100908b2',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:'jne 0x100908d9',0x32:None,0x37:'push ecx',0x38:'call DWORD PTR ds:0x10223044',0x46:'je 0x100908d4',0x48:None,0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}
for base,vp,size in [(0x10090880,0x101c4894,0xdc),(0x10091240,0x101c5b50,0xdc),(0x10108130,0x101e4828,0x180)]:
 for off,t in factory.items():
  if t and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):op,d=t.split();t=op+' '+hex(int(d,16)+base-0x10090880)
  if t is None:t=f'push {hex(size)}' if off==0x32 else f'mov DWORD PTR [eax],{hex(vp)}'
  at(base+off,t)
 ref=raw(0x10090880,0x5c);cur=raw(base,0x5c)
 assert ref[:0x33]+ref[0x37:0x4a]+ref[0x4e:]==cur[:0x33]+cur[0x37:0x4a]+cur[0x4e:]
tails={0x100aa2d0:0x10090880,0x100aa5b0:0x10091240,0x10115e50:0x10108130,0x10110c30:0x1010ba80}
for a,d in tails.items():rel(a,d,0xe9)
expected_calls={0x100a6b9a:0x10118590,0x100a6bae:0x10119fe0,0x100a79d1:0x10118590,0x100a79f0:0x100125e0,0x100a7a27:0x10118590,0x100a7a8a:0x10119fe0,0x100a7b66:0x10118590,0x100a7ba6:0x10119fe0,0x10113124:0x10119060,0x1011315e:0x10118590,0x101131c1:0x10119fe0,0x10113280:0x10119900}
direct={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in expected_ranges.values())}
assert direct==expected_calls
for a,d in direct.items():rel(a,d)
branches=0
for a,t in ins.items():
 m=re.fullmatch(r'j\w+ (0x[0-9a-f]+)',t)
 if m:
  owner=next(((lo,hi)for lo,hi in expected_ranges.values()if lo<=a<hi),None)
  if owner:
   target=int(m[1],16);assert owner[0]<=target<owner[1]and target in ins or tails.get(a)==target,(hex(a),t);branches+=1
# Direct IsPlayer calls and their absence in the named branch are significant.
assert [a for a,t in ins.items()if 0x100a7990<=a<0x100a7c12 and '+0xd0]' in t]==[0x100a79df,0x100a7a5e,0x100a7aed]
assert [a for a,t in ins.items()if 0x10113110<=a<0x10113290 and '+0xd0]' in t]==[0x10113138,0x10113195,0x10113224]
rt=[(0x101c4894,0x101fd95c,0x1021e3c8,'CCofEntTeleport',0x1009d900,0x100a6b80),(0x101c5b50,0x101fdcf0,0x1021e510,'CCofTeleport',0x1009df40,0x100a7990),(0x101e4828,0x102022f0,0x1021fe24,'CTriggerCofTeleport',0x10110c30,0x1000e2e0)]
for ix,(vp,col,ty,name,spawn,use)in enumerate(rt):
 assert struct.unpack('<I',raw(vp-4,4))[0]==col and struct.unpack('<5I',raw(col,20))[3]==ty and string(ty+8)=='.?AV'+name+'@@'
 slots={4:0x10017110,8:0x1000e1f0,0x2c:spawn,0x30:0x1000df90,0xe0:0x1000e2a0,0xe8:use}
 slots.update({0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df20,0xe4:0x1000e2b0}if ix<2 else{0x34:0x10102480,0x38:0x10102b20,0x3c:0x10102890,0x40:0x1010e940,0xe4:0x10113110})
 assert {int(q['offset'],16):int(q['target'],16)for q in e['vtables'][ix]['slots']}==slots
 for off,d in slots.items():assert struct.unpack('<I',raw(vp+off,4))[0]==d
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[t['name'],f['name']]=(ty,off,flags)
assert fields=={('TOGGLE','m_sMaster'):(1,0x17c,0),('ENTVARS','origin'):(8,8,0),('ENTVARS','velocity'):(7,0x20,0),('ENTVARS','basevelocity'):(7,0x2c,0),('ENTVARS','angles'):(7,0x50,0),('ENTVARS','v_angle'):(7,0x74,0),('ENTVARS','fixangle'):(0,0xa0,0),('ENTVARS','mins'):(7,0xdc,1),('ENTVARS','movetype'):(10,0x108,0),('ENTVARS','solid'):(10,0x10c,0),('ENTVARS','effects'):(10,0x118,0),('ENTVARS','spawnflags'):(10,0x1a4,0),('ENTVARS','flags'):(0,0x1a8,0),('ENTVARS','target'):(1,0x1cc,1),('ENTVARS','message'):(1,0x1d8,0)}
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222fb8:'pfnSetOrigin'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000') and raw(0x100b4ab0,7)==bytes.fromhex('bf482f2210f3a5')
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'cof_entteleport':(441,0x100aa2d0),'cof_teleport':(507,0x100aa5b0),'trigger_cofteleport':(773,0x10115e50)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==12 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS cof-teleport:12 complete saved C,18 C/21 ASM/{rows} byte rows,{len(points)+3*len(factory)} checkpoints,{branches} primary branches,{len(direct)} direct calls,4 tails,3 API slots,15 native fields,3 exports; static only')

