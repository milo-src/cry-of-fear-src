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
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert e['primary']=='10036100 10031bb0 100e2530'.split() and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==7
assert {(q['entry'],q['name'],q['ordinal'])for q in e['exports']}=={('0x10031bb0','?FlareRedeploy@CDualWeapon@@QAEXXZ',129),('0x10036100','?ThrowRemove@CDualWeapon@@QAEXXZ',328)}
for off,dest in [(8,0x1011f680),(0x160,0x1011dfd0),(0x198,0x1011f5d0)]:assert struct.unpack('<I',raw(0x101ad704+off,4))[0]==dest
for a,x in [(0x101a1e88,1.5),(0x101ae0b8,.86)]:assert struct.unpack('<d',raw(a,8))[0]==x
for i,off,name in [(45,0x160,'renderfx'),(65,0x1b8,'teleport_time'),(85,0x208,'radsuit_finished'),(86,0x248,'iuser1')]:
 ty,nm,dest,count,flags=struct.unpack('<IIIhH',raw(0x1021aae0+16*i,16));assert off==dest and raw(nm,len(name)+1)==name.encode()+b'\0'
for ptr,name in [(0x101a8ab8,'weapon_flare'),(0x101ade50,'weapon_mobile'),(0x101daf1c,'QSlotClear'),(0x101daf8c,'KillWpnPart')]:assert raw(ptr,len(name)+1)==name.encode()+b'\0'
anchors={
0x10036111:'je 0x10036535',0x10036118:'push 0xd',0x10036123:'je 0x10036534',0x1003613b:'push DWORD PTR ds:0x10226660',0x10036141:'push 0x8',0x10036149:'push 0x0',0x1003615d:'mov DWORD PTR [eax+0x248],0x0',
0x1003616d:'mov eax,DWORD PTR [ebx+0x1dc]',0x10036173:'cmp DWORD PTR [edi+eax*4+0x2540],0x1',0x1003617b:'jl 0x100361dd',0x1003617d:'cmp BYTE PTR [ebx+0x1fa],0x0',0x10036184:'jne 0x10036533',0x1003618f:'mov DWORD PTR [esi+0x78],0x10031bb0',0x10036196:'mov DWORD PTR [esp],0x3f000000',0x1003619d:'call DWORD PTR [eax+0x8]',0x100361b4:'addsd xmm0,QWORD PTR ds:0x101a1e88',0x100361c0:'movss DWORD PTR [eax+0x308],xmm0',0x100361c8:'movss DWORD PTR [esi+0x1d8],xmm0',0x100361d0:'movss DWORD PTR [esi+0x1d0],xmm0',
0x100361dd:'mov eax,DWORD PTR [edi+0x2534]',0x100361e5:'je 0x10036273',0x100361ee:'mov edx,0x101a8ab8',0x100361f3:'mov ecx,DWORD PTR [eax+0x20c]',0x10036203:'and ecx,eax',0x1003620a:'mov ecx,DWORD PTR [ecx]',0x10036239:'jne 0x10036268',0x1003623b:'mov eax,DWORD PTR [esi+0x204]',0x10036243:'je 0x10036268',0x10036245:'cmp eax,0xd',0x10036248:'je 0x10036268',0x1003624b:'mov ecx,edi',0x1003625c:'mov DWORD PTR [edi+0x2534],eax',0x10036268:'push 0x1',0x1003626a:'mov ecx,edi',
0x10036273:'push 0x101ade50',0x10036287:'je 0x10036295',0x10036289:'push 0x101ade50',0x1003629c:'je 0x100362a9',0x1003629e:'mov ecx,DWORD PTR [esi+0x160]',0x100362b1:'je 0x1003651f',
0x100362ba:'lea edx,[edi+0x204c]',0x100362fe:'jne 0x1003635c',0x10036303:'mov BYTE PTR [eax],0x0',0x10036317:'push DWORD PTR ds:0x10226634',0x10036325:'push 0x1',0x1003632d:'push 0x0',0x10036344:'mov DWORD PTR [eax+0x3dc],0x0',0x10036359:'mov DWORD PTR [ebp-0x4],eax',
0x10036361:'lea ecx,[edi+0x20cc]',0x1003639a:'jne 0x100363f8',0x1003639f:'mov BYTE PTR [eax],0x0',0x100363b3:'push DWORD PTR ds:0x10226634',0x100363c1:'push 0x2',0x100363c9:'push 0x0',0x100363e0:'mov DWORD PTR [eax+0x3e0],0x0',0x100363f5:'mov DWORD PTR [ebp-0x4],eax',
0x100363fd:'lea ecx,[edi+0x214c]',0x10036437:'jne 0x1003648d',0x1003643c:'mov BYTE PTR [eax],0x0',0x10036450:'push DWORD PTR ds:0x10226634',0x1003645e:'push 0x3',0x10036466:'push 0x0',0x1003647d:'mov DWORD PTR [eax+0x3e4],0x0',
0x10036490:'mov eax,DWORD PTR [ebx+0x168]',0x1003649e:'btr ecx,eax',0x100364a1:'mov DWORD PTR [edx+0x16c],ecx',0x100364b8:'add eax,DWORD PTR [ebx+0x110]',0x100364ca:'push ebx',0x100364cd:'call DWORD PTR [eax+0x90]',0x100364de:'mov eax,DWORD PTR [esi+0x168]',0x100364ea:'btr ecx,eax',0x100364ed:'mov DWORD PTR [edx+0x16c],ecx',0x10036504:'add eax,DWORD PTR [esi+0x110]',0x10036516:'push esi',0x10036519:'call DWORD PTR [eax+0x90]',0x10036521:'mov ecx,ebx',0x10036523:'call DWORD PTR [eax+0x160]',0x1003652b:'mov ecx,esi',0x1003652d:'call DWORD PTR [eax+0x160]',
0x10031bbb:'je 0x10031c99',0x10031bcd:'je 0x10031c98',0x10031be4:'push DWORD PTR ds:0x10226660',0x10031bea:'push 0x8',0x10031bf2:'push 0x1',0x10031c11:'and DWORD PTR [eax+0x5d0],0xffffffef',0x10031c1b:'mov BYTE PTR [edi+0x1fa],0x0',0x10031c22:'mov BYTE PTR [edi+0x1f8],0x0',0x10031c29:'mov DWORD PTR [eax+0x160],0x0',0x10031c36:'mov DWORD PTR [eax+0x248],0x0',0x10031c43:'mov DWORD PTR [eax+0x1b8],0x0',0x10031c50:'mov DWORD PTR [eax+0x208],0x0',0x10031c5c:'call DWORD PTR [eax+0x198]',0x10031c74:'addsd xmm0,QWORD PTR ds:0x101ae0b8',0x10031c80:'movss DWORD PTR [eax+0x308],xmm0',0x10031c88:'movss DWORD PTR [esi+0x1d8],xmm0',0x10031c90:'movss DWORD PTR [esi+0x1d0],xmm0',
0x100e2530:'xor eax,eax',0x100e2532:'add ecx,0x2514',0x100e2538:'mov edx,DWORD PTR [ecx]',0x100e253c:'je 0x100e2547',0x100e253e:'cmp DWORD PTR [edx+0x168],0x11',0x100e2545:'jne 0x100e2553',0x100e2547:'inc eax',0x100e2548:'add ecx,0x4',0x100e254b:'cmp eax,0x6',0x100e254e:'jl 0x100e2538',0x100e2550:'xor eax,eax',0x100e2552:'ret',0x100e2553:'mov eax,0x1',0x100e2558:'ret',
0x100e6751:'push 0x2',0x100e6753:'push 0x101daf1c',0x100e675d:'call DWORD PTR ds:0x10223074',0x100e676a:'mov ds:0x10226634,eax',0x100e681a:'push 0x1',0x100e681c:'push 0x101daf8c',0x100e6826:'call DWORD PTR ds:0x10223074',0x100e6833:'mov ds:0x10226660,eax',
}
for a,t in anchors.items():at(a,t)
calls=[(0x1003611a,0x100e0310),(0x1003624d,0x100e0310),(0x1003626c,0x100f1c20),(0x1003627a,0x100e2380),(0x1003628e,0x100f1a50),(0x10036295,0x100e2530),(0x100362a4,0x100f1df0),(0x100364bf,0x100e2240),(0x1003650b,0x100e2240),(0x10031bc4,0x100e0310)]
for a,d in calls:rel(a,d)
for entry in e['primary']:
 q=next(q for q in e['ranges']if q['entry']=='0x'+entry);lo,hi=int(q['start'],16),int(q['end_exclusive'],16)
 body={a:t for a,t in ins.items()if lo<=a<hi}
 assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==[(a,d)for a,d in calls if lo<=a<hi]
 assert not any('0x102119d8'in t or '0x102119dc'in t for t in body.values())
 if entry in ['10031bb0','10036100']:assert not any('[esi+0x1cc]'in t or '[esi+0x1d4]'in t for t in body.values())
for lo,hi,api in [(0x10036133,0x1003615a,[0x10223000,0x10223008,0x10223004]),(0x10031bdc,0x10031c03,[0x10223000,0x10223008,0x10223004])]+[(lo,hi,[0x10223000,0x10223008,0x10223008,0x10223004])for lo,hi in [(0x1003630f,0x1003633e),(0x100363ab,0x100363da),(0x10036448,0x10036477)]]:
 assert [int(t.rsplit(':',1)[1],16)for a,t in ins.items()if lo<=a<hi and t.startswith('call DWORD PTR ds:')]==api
for start in [0x100362d7,0x10036373,0x10036410]:
 for off,t in {0:'mov dl,BYTE PTR [ecx]',2:'cmp dl,BYTE PTR [eax]',6:'test dl,dl',10:'mov dl,BYTE PTR [ecx+0x1]',13:'cmp dl,BYTE PTR [eax+0x1]',18:'add ecx,0x2',21:'add eax,0x2',24:'test dl,dl',26:'jne '+hex(start)}.items():at(start+off,t)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==3 and {q['address'][2:]for q in notes}==set(e['primary'])
archive=(P/'prior-review.txt').read_text(encoding='utf8');assert set(re.findall(r'^\[REVIEW (.+)\]',archive,re.M))=={'server:0x10036100','server:0x10031bb0'}
for q in notes:
 if q['address']!='0x100e2530':
  old=re.search(r'^\[REVIEW server:'+q['address']+r'\]\n(.*?)^\[/REVIEW\]',archive,re.M|re.S)[1]
  assert set(re.findall(r'^  Основание: (.+)$',old,re.M))<=set(q['evidence_paths'])
print(f'PASS dual flare cleanup: 7 C / 7 ASM / {rows} byte rows; 2 refinements + 1 new, export binding, selection/quick slots/unlink order, redeploy deadlines and six-head predicate')
