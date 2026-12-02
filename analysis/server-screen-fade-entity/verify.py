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

primary='10091cc0 10094cb0 10097500 1009ea40 100a13e0 100a96e0 100aa6f0'.split()
ends=[0x10091d1c,0x10094cb7,0x100975d4,0x1009ea7f,0x100a141e,0x100a97db,0x100aa6f5]
assert e['primary']==primary and len(e['source_c'])==17 and len(e['ranges'])==17 and not e['target_executed']
for a,end in zip(primary,ends):
 q=next(q for q in e['ranges']if q['entry']=='0x'+a);assert(int(q['start'],16),int(q['end_exclusive'],16))==(int(a,16),end)
a=raw(0x10091cc0,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0xe0 and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101c19bc
assert struct.unpack('<I',raw(0x101c19b8,4))[0]==0x101fce78
assert struct.unpack('<5I',raw(0x101fce78,20))[3]==0x1021dfe4 and string(0x1021dfec)=='.?AVCFade@@'
slots={4:0x10017110,8:0x1000e1f0,0x2c:0x1009ea40,0x30:0x1000df90,0x34:0x10097500,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1000df40,0x58:0x1000d9d0,0x5c:0x10094cb0,0xe0:0x100a13e0,0xe4:0x1000e2b0,0xe8:0x100a96e0}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101c19bc+off,4))[0]==dst
points="""10094cb0|mov eax,DWORD PTR [ecx+0xdc]
10094cb6|ret
1009750b|mov esi,0x101c19a4
10097554|movss DWORD PTR [eax+0x1dc],xmm0
1009755c|mov DWORD PTR [edi+0xc],0x1
1009756a|mov eax,0x101c1ad8
100975af|movss DWORD PTR [eax+0x1e0],xmm0
100975b7|mov DWORD PTR [edi+0xc],0x1
1009ea43|mov DWORD PTR [eax+0x10c],0x0
1009ea50|mov DWORD PTR [eax+0x108],0x0
1009ea5d|mov DWORD PTR [eax+0x118],0x0
1009ea6a|mov DWORD PTR [eax+0x134],0x0
1009ea74|mov DWORD PTR [ecx+0xdc],0x0
100a13e0|cmp DWORD PTR [ecx+0xdc],0x1
100a13e7|jne 0x100a1413
100a13ec|mov DWORD PTR [ecx+0xdc],0x2
100a13f6|test BYTE PTR [edx+0x1a4],0x8
100a13fd|jne 0x100a141d
100a1401|movss xmm0,DWORD PTR [edx+0x1e0]
100a140f|call DWORD PTR [eax+0x8]
100a1413|mov DWORD PTR [ecx+0xdc],0x0
100a96ef|mov DWORD PTR [esi+0xdc],0x1
100a96f9|movss xmm0,DWORD PTR [eax+0x1dc]
100a9706|call DWORD PTR [edx+0x8]
100a9709|mov edi,DWORD PTR [esi+0x4]
100a9714|not ecx
100a9718|and ecx,0x1
100a971d|or edx,0x2
100a9720|and al,0x2
100a9724|cmove edx,ecx
100a9729|or ecx,0x4
100a972c|and al,0x8
100a972e|cmove ecx,edx
100a9734|test bl,0x4
100a9737|je 0x100a9789
100a9739|mov edi,DWORD PTR [ebp+0x8]
100a973e|mov eax,DWORD PTR [edi]
100a9740|call DWORD PTR [eax+0xd4]
100a9748|je 0x100a97c0
100a974a|mov ecx,DWORD PTR [esi+0x4]
100a9750|cvttss2si eax,DWORD PTR [ecx+0x150]
100a977e|push edi
100a9789|cvttss2si eax,DWORD PTR [edi+0x150]
100a97c1|mov DWORD PTR [esp],0x0
100a97c8|mov ecx,esi
100a97ca|push 0x3
100a97cc|push esi
100a97d8|ret 0x10
10102aa0|push DWORD PTR [ebp+0xc]
10102aa9|push ecx
10102aaa|push DWORD PTR [ebp+0x8]
10119c8e|cmp DWORD PTR [eax+0x90],esi
10119caf|cmp esi,DWORD PTR [eax+0x90]
10119cd8|call 0x101166d0
10119d00|call 0x101166d0
10119d1a|cvttss2si eax,DWORD PTR [ecx]
10119d1e|mov BYTE PTR [edx+0xc],al
10119d31|mov al,BYTE PTR [ebp+0x18]
10119d34|mov BYTE PTR [edx+0xf],al
10119d47|test esi,esi
10119d53|call DWORD PTR [eax+0xd4]
10119d68|push DWORD PTR ds:0x10226720
10119d6e|push 0x1
10119d70|call DWORD PTR ds:0x10223000
10119d7e|call DWORD PTR ds:0x10223010
10119d8a|call DWORD PTR ds:0x10223010
10119d93|call DWORD PTR ds:0x10223010
10119d9e|call DWORD PTR ds:0x10223008
10119da9|call DWORD PTR ds:0x10223008
10119db4|call DWORD PTR ds:0x10223008
10119dbf|call DWORD PTR ds:0x10223008
10119dca|jmp DWORD PTR ds:0x10223004
101166da|mulss xmm0,DWORD PTR [ebp+0xc]
101166df|cvttss2si ecx,xmm0
101166e5|cmovns eax,ecx
101166e8|mov ecx,0xffff
101166ef|cmovg eax,ecx
1000d9d2|call DWORD PTR [eax+0x5c]
1000e202|call DWORD PTR [eax+0x4]"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x10097541:0x1016f5ec,0x1009759c:0x1016f5ec,0x100975c8:0x1000dba0,0x100a977f:0x10119c00,0x100a97b8:0x10119c50,0x100a97cd:0x10102a80}
for a,d in calls.items():rel(a,d)
rel(0x100aa6f0,0x10091cc0,0xe9)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x100aa6f0;branches+=1
assert {int(q['address'],16):q['value']for q in e['literals']}=={0x101c19a4:'duration',0x101c1ad8:'holdtime'}
assert string(0x101c19a4)=='duration' and string(0x101c1ad8)=='holdtime'
assert raw(0x10119ccb+4,4)==struct.pack('<f',4096.0)
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
header=(R/'external/hlsdk-portable/common/const.h').read_text()
assert re.search(r'#define\s+SOLID_NOT\s+0\b',header)
assert re.search(r'#define\s+EF_NODRAW\s+128\b',header)
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'env_fade':(543,0x100aa6f0)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
doc=e['map_followup'];blob=Path(doc['binary_path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==doc['file_sha256']
assert struct.unpack_from('<i',blob,0)[0]==30
off,n=struct.unpack_from('<ii',blob,4);assert(off,n)==(doc['entity_lump_offset'],doc['entity_lump_size']);lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256']
# Independent token walk rather than the capture's block regex.
tokens=list(re.finditer(rb'"([^"\r\n]*)"|[{}]',lump));parsed=[];i=0
while i<len(tokens):
 start=tokens[i];assert start[0]==b'{';i+=1;pairs=[]
 while tokens[i][0]!=b'}':
  k,v=tokens[i],tokens[i+1];assert k[1]is not None and v[1]is not None;pairs.append([k[1].decode('cp1251'),v[1].decode('cp1251')]);i+=2
 end=tokens[i];i+=1;parsed.append(dict(index=len(parsed),lump_offset=start.start(),text=lump[start.start():end.end()].decode('cp1251'),pairs=pairs))
assert doc['matches']==[parsed[i]for i in [325,326,329,330,339,349,350]]
entities=[dict(x['pairs'])for x in parsed]
want={325:('fadeintowin','4',None,None,'255 255 255'),326:('fadeinfromwin','1',None,'1','255 255 255'),329:('fadeintowin2','4','2','8','255 255 255'),349:('fadeintowin22','3','666','8','0 0 0'),350:('fadefromcre2','1',None,'1','0 0 0')}
for i,(name,d,h,sf,c) in want.items():
 q=entities[i];assert (q['classname'],q['targetname'],q['duration'],q.get('holdtime'),q.get('spawnflags'),q['rendercolor'],q['renderamt'])==('env_fade',name,d,h,sf,c,'255')
 assert [k for k,x in enumerate(entities)if x.get('targetname')==name]==[i]
assert entities[339]==dict(origin='314 83 195',iuser1='20',message='/txtfiles/man_conclusion.txt',targetname='scrolltext',classname='cof_credits')
assert entities[330]==dict(origin='318 21 165',message='cof_manhunt_campaign',targetname='trigger_stats',spawnflags='1',classname='cof_coop_stats')
# Numerical examples follow the checked MULSS/CVTTSS2SI/clamp sequence above.
def word(x):
 f=struct.unpack('<f',struct.pack('<f',float(x)*4096.0))[0];return max(0,min(65535,int(f)))
assert [word(x)for x in [0,1,2,3,4,666]]==[0,4096,8192,12288,16384,65535]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==7 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS fade entity:7 new,17 C/17 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,6 direct calls,1 tail,13 virtual slots,6 API slots,2 literals,1 export,7 BSP snippets; static only')
