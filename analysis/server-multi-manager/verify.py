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

primary='10107c50 1010a2f0 1010c620 1010da80 1010e190 1010e9a0 1010f630 1010fd90 10110980 10115b00 10115d60'.split()
ends=[0x10107cac,0x1010a3fc,0x1010c930,0x1010e189,0x1010e561,0x1010e9af,0x1010f661,0x1010fdef,0x10110a83,0x10115b26,0x10115d65]
assert e['primary']==primary and len(e['source_c'])==25 and len(e['ranges'])==25 and not e['target_executed']
for a,end in zip(primary,ends):
 q=next(q for q in e['ranges']if q['entry']=='0x'+a);assert(int(q['start'],16),int(q['end_exclusive'],16))==(int(a,16),end)
a=raw(0x10107c50,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0x190 and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101e08e4
assert struct.unpack('<I',raw(0x101e08e0,4))[0]==0x102014ac
assert struct.unpack('<5I',raw(0x102014ac,20))[3]==0x1021f8fc and string(0x1021f904)=='.?AVCMultiManager@@'
slots={4:0x10017110,8:0x1000e1f0,0xc:0x100171b0,0x10:0x1000d3b0,0x2c:0x10110980,0x30:0x1000df90,0x34:0x1010c620,0x38:0x1010fd90,0x3c:0x1010f630,0x40:0x1010e9a0,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x1000e2e0}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101e08e4+off,4))[0]==dst
points="""1010a308|mov ecx,0xab
1010a313|mov edx,DWORD PTR [edi+0x20c]
1010a319|rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1010a31e|mov DWORD PTR [ecx+0x20c],edx
1010a32a|or DWORD PTR [eax+0x1a4],0x80000000
1010a33a|mov DWORD PTR [ebx+0xe0],eax
1010a348|je 0x1010a353
1010a34d|mov DWORD PTR [eax+0x1d0],edx
1010a359|mov DWORD PTR [ebx+0x18c],eax
1010a365|mov DWORD PTR [ebx+0x178],eax
1010a371|mov DWORD PTR [ebx+0x16c],eax
1010a37d|mov DWORD PTR [ebx+0x170],eax
1010a38e|movups XMMWORD PTR [ebx+0xec],xmm0
1010a3f0|movups XMMWORD PTR [ebx+0x15c],xmm0
1010c679|fstp DWORD PTR [esi+0x16c]
1010c6d4|fstp DWORD PTR [esi+0x170]
1010c735|mov DWORD PTR [esi+0x174],eax
1010c773|mov DWORD PTR [esi+0x17c],eax
1010c7b1|mov DWORD PTR [esi+0x180],eax
1010c7ee|mov DWORD PTR [esi+0x178],eax
1010c828|dec eax
1010c82c|cmp eax,0x3
1010c82f|ja 0x1010c86b
1010c831|jmp DWORD PTR [eax*4+0x1010c930]
1010c83b|or DWORD PTR [eax+0x1a4],0x40000000
1010c847|mov DWORD PTR [esi+0x18c],0x1
1010c853|mov DWORD PTR [esi+0x18c],0x0
1010c85f|mov DWORD PTR [esi+0x18c],0x4
1010c86b|mov DWORD PTR [esi+0x18c],0x3
1010c878|or DWORD PTR [eax+0x1a4],0x20000000
1010c8a2|cmp eax,0x10
1010c8a5|jge 0x1010c916
1010c8c7|mov DWORD PTR [esi+ecx*4+0xec],eax
1010c8ed|movss DWORD PTR [esi+eax*4+0x12c],xmm0
1010c8f6|inc DWORD PTR [esi+0xe0]
1010c8fc|mov DWORD PTR [edi+0xc],0x1
1010c919|inc eax
1010c91b|mov DWORD PTR [esi+0xe0],eax
1010da8b|cmp DWORD PTR [esi+0x178],0x0
1010db3f|call DWORD PTR [eax+0x8]
1010db42|mov eax,DWORD PTR [esi+0x58]
1010db45|mov DWORD PTR [esi+0xe8],eax
1010db4b|mov DWORD PTR [esi+0xdc],0x1
1010db88|mov DWORD PTR [esi+0xdc],0x0
1010dbd0|mov DWORD PTR [esi+0x78],0x101028e0
1010dbd7|mov DWORD PTR [esp],0x3dcccccd
1010dbe1|mov DWORD PTR [esi+0x80],0x0
1010dc20|ucomiss xmm2,xmm1
1010dc27|jp 0x1010dc9f
1010dc29|lea eax,[edx-0x1]
1010dc2d|push 0x0
1010dc2f|call DWORD PTR ds:0x102230b0
1010dc75|mov DWORD PTR [esp],0x0
1010dc7c|lea ecx,[esi+0x184]
1010dc82|push DWORD PTR [esi+0x18c]
1010dc88|push esi
1010dcaf|call DWORD PTR ds:0x102230b4
1010dce9|comiss xmm0,xmm1
1010dcf1|jae 0x1010dd02
1010dd96|push 0x64
1010dd98|push 0x0
1010dd9a|call DWORD PTR ds:0x102230b0
1010ddaf|comiss xmm1,xmm0
1010ddb2|jb 0x1010de25
1010de3c|cmp eax,0x3
1010de9c|mov DWORD PTR [esp],0x0
1010dea5|push DWORD PTR [esi+0x18c]
1010deab|push esi
1010df00|subss xmm0,xmm2
1010df16|comiss xmm0,DWORD PTR [eax]
1010df19|jb 0x1010df23
1010df51|mov DWORD PTR [esi+0xe4],0x0
1010dff6|call DWORD PTR [eax+0x8]
1010e002|addss xmm0,DWORD PTR [esi+0xe8]
1010e017|mov DWORD PTR [esi+0xdc],0x0
1010e02f|mov DWORD PTR [esi+0x78],0x0
1010e036|mov DWORD PTR [esi+0x80],0x1010e190
1010e07d|mov DWORD PTR [esp],0x3dcccccd
1010e0c3|mov DWORD PTR [esi+0xe4],ecx
1010e0d3|movss xmm0,DWORD PTR [esi+ecx*4+0x12c]
1010e0dc|addss xmm0,xmm2
1010e0e8|call DWORD PTR [eax+0x10]
1010e105|comiss xmm0,DWORD PTR [edi+0x40]
1010e109|jb 0x1010e182
1010e148|lea ecx,[esi+0x184]
1010e14e|push DWORD PTR [esi+0x18c]
1010e154|push esi
1010e173|inc ebx
1010e17a|cmp ebx,DWORD PTR [esi+0xe0]
1010e1bb|cmp ebx,0x1
1010e1ed|mov DWORD PTR [esi+0xdc],0x0
1010e205|mov DWORD PTR [esi+0x78],0x0
1010e24d|mov DWORD PTR [esp],0x3dcccccd
1010e2c9|test ebx,ebx
1010e301|push edi
1010e302|push DWORD PTR [esi+0x174]
1010e360|js 0x1010e3f7
1010e366|and eax,0x1
1010e3b4|push ebx
1010e3b5|push DWORD PTR [ebp+0xc]
1010e3b8|push DWORD PTR [ebp+0x8]
1010e3db|push 0x3
1010e3e3|push esi
1010e3e6|push edi
1010e3f8|lea ecx,[esi+0x184]
1010e419|mov DWORD PTR [esi+0xe4],0x0
1010e43c|call DWORD PTR ds:0x102230b4
1010e497|movss DWORD PTR [esi+0xe8],xmm0
1010e4b7|addss xmm1,xmm0
1010e4d0|mov DWORD PTR [esi+0x18c],ebx
1010e4e8|cmove eax,edx
1010e4ee|mov DWORD PTR [esi+0x80],eax
1010e4f4|jbe 0x1010e54c
1010e542|call DWORD PTR [eax+0x8]
1010e9a0|mov ecx,DWORD PTR [ecx+0x14]
1010e9a9|call DWORD PTR [eax+0x40]
1010e9ac|xor eax,eax
1010f640|jne 0x1010f647
1010f64a|push 0xe
1010f64c|push 0x1021a600
1010f652|push 0x101e0a00
1010fdb2|push 0xe
1010fdb4|push 0x1021a600
1010fdb9|mov edx,DWORD PTR [ecx+0x1d0]
1010fdc6|push 0x101e0a00
1010fdcd|je 0x1010fddf
1010fddf|add eax,DWORD PTR [ecx]
10110986|mov DWORD PTR [eax+0x10c],0x0
10110996|mov DWORD PTR [edi+0x80],0x1010e190
101109a0|mov DWORD PTR [edi+0x78],0x1010da80
101109de|mov DWORD PTR [edi+0xe0],0x10
101109fc|mov DWORD PTR [edi+0x18c],0x3
10110a29|comiss xmm0,xmm1
10110a2c|jbe 0x10110a48
10110a34|mov DWORD PTR [edx-0x40],eax
10110a40|mov DWORD PTR [edx-0x44],ecx
10110a68|mov DWORD PTR [edi+0x78],0x10115b00
10110a6f|mov DWORD PTR [edi+0x80],0x0
10115b0a|push 0x3
10115b0c|push ecx
10115b0d|push ecx
10115b1f|call DWORD PTR [eax+0xe8]
1000e2e3|mov eax,DWORD PTR [ecx+0x80]
1000e2eb|je 0x1000e303
1000e2fe|push DWORD PTR [ebp+0x8]
1000e301|call eax
1000d3ba|push 0x0
1000d3c2|call DWORD PTR [eax+0xc]
100171ca|movss DWORD PTR [eax+0x104],xmm0
1011a777|cmp al,0x23
10017ba9|cmp edx,DWORD PTR [ecx+0x4]
10102191|call DWORD PTR [eax+0xe8]
1010219b|push esi
1010219c|call 0x10118500
101021a8|jne 0x10102140"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
groups={
0x10107c50:[0x1010a2fe],
0x1016f5ec:[0x1010c671,0x1010c6cc,0x1010c8d1],
0x1013dbb3:[0x1010c68e,0x1010c6e9,0x1010c74a,0x1010c788,0x1010c7c6,0x1010c803,0x1010c891,0x1010c90b,0x1010c925],
0x1000aba0:[0x1010c75b,0x1010c799,0x1010c7d7,0x1010c814],
0x1016b55e:[0x1010c7e6,0x1010c823],0x1011a760:[0x1010c8af],
0x10017790:[0x1010dc89,0x1010dd51,0x1010de09,0x1010deac,0x1010e155],
0x10101ff0:[0x1010dc90,0x1010dd6a,0x1010de1d,0x1010dec0,0x1010e169,0x1010e3e8],
0x10119060:[0x1010e308],0x1010a2f0:[0x1010e371],0x1010e190:[0x1010e3bb],0x10017740:[0x1010e3fe],0x1010da80:[0x1010e555],
0x10017f30:[0x1010f639],0x10117010:[0x1010f657],0x10018000:[0x1010fd9b],0x1011adc0:[0x1010fdd4,0x1010fde4],0x100c4850:[0x10110a79]}
calls={a:dst for dst,aa in groups.items()for a in aa}
for a,d in calls.items():rel(a,d)
rel(0x10115d60,0x10107c50,0xe9)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x10115d60;branches+=1
want=[(10,'m_cTargets',0xe0,1),(10,'m_index',0xe4,1),(10,'m_iState',0xdc,1),(10,'m_iMode',0x178,1),(15,'m_startTime',0xe8,1),(10,'m_triggerType',0x18c,1),(1,'m_iTargetName',0xec,16),(0,'m_flTargetDelay',0x12c,16),(1,'m_sMaster',0x174,1),(4,'m_hActivator',0x184,1),(0,'m_flWait',0x16c,1),(0,'m_flMaxWait',0x170,1),(1,'m_iszThreadName',0x17c,1),(1,'m_iszLocusThread',0x180,1)]
assert len(e['save_tables'])==1 and len(e['save_tables'][0]['fields'])==14
for i,(ty,nm,off,n) in enumerate(want):
 a=0x1021a600+16*i;t,p,o,c,f=struct.unpack('<IIIhH',raw(a,16));assert(t,string(p),o,c,f)==(ty,nm,off,n,0)
 q=e['save_tables'][0]['fields'][i];assert(q['type_id'],q['name'],int(q['offset'],16),q['count'],q['flags'])==(ty,nm,off,n,0)
literals={0x101d7e30:'wait',0x101e0a10:'maxwait',0x101e0a18:'mode',0x101a52a0:'master',0x101e00dc:'m_iszThreadName',0x101e00ec:'m_iszLocusThread',0x101d3f38:'triggerstate',0x101e0a00:'CMultiManager'}
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
for a,t in literals.items():assert string(a)==t
sw=[0x1010c847,0x1010c853,0x1010c85f,0x1010c838]
assert list(struct.unpack('<4I',raw(0x1010c930,16)))==sw
assert e['switch_tables']==[dict(address='0x1010c930',targets=list(map(hex,sw)))]
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x1022303c:'pfnAlertMessage',0x10223054:'pfnAllocString',0x102230b0:'pfnRandomLong',0x102230b4:'pfnRandomFloat',}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
assert re.search(r'#define\s+SOLID_NOT\s+0\b',header)
assert re.search(r'#define\s+EF_NODRAW\s+128\b',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'multi_manager':(720,0x10115d60),'?ManagerThink@CMultiManager@@QAEXXZ':(173,0x1010da80),'?ManagerUse@CMultiManager@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(174,0x1010e190),'?UseThink@CMultiManager@@QAEXXZ':(355,0x10115b00)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
mapdoc=json.loads((R/'analysis/server-credits-lifecycle/evidence.json').read_text(encoding='utf8'))['map_followup'];blob=Path(mapdoc['binary_path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==mapdoc['file_sha256']
off,n=struct.unpack_from('<ii',blob,4);assert hashlib.sha256(blob[off:off+n]).hexdigest()==mapdoc['entity_lump_sha256']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==11 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS multi-manager:11 new,25 C/25 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,{len(calls)} direct calls,1 tail,13 virtual slots,6 API slots,14 save fields,8 literals,4 switch targets,4 exports; original cabin map hash unchanged; static only')
