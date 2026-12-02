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
assert e['primary']==['100a43a0','100a4670','1009f4a0','100f5d50']
assert len(e['source_c'])==9 and len(e['ranges'])==10 and e['target_executed'] is False
u=lambda a:struct.unpack('<I',raw(a,4))[0]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields[(f['table'],off)]=(f['name'],ty)
assert len(fields)==18
for key,val in {('ENTVARS',0x160):('renderfx',10),('ENTVARS',0x254):('iuser4',10),('ENTVARS',0x268):('vuser1',7),('ENTVARS',0x274):('vuser2',7),('ENTVARS',0x298):('euser1',6),('PLAYER',0x388):('m_pAttachedCamera',4),('PLAYER',0x390):('m_pWheelchair',4),('PLAYER',0x5ac):('pDeathScene',3),('PLAYER',0x2500):('m_iHideHUD',10),('PLAYER',0x1eb4):('m_DrawBars',10)}.items():assert fields[key]==val
table=e['save_tables'][0];assert table['name']=='CCoFMDLCutscene' and table['address']=='0x10213d30'
assert [(f['name'],f['offset'],f['type_id'],f['count'])for f in table['fields']]==[('m_iNumAnimations','0x3ec',10,1),('m_cAnimation','0x368',1,33),('m_iCurrentAnimation','0x3f0',10,1)]
for i,f in enumerate(table['fields']):
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(0x10213d30+16*i,16));assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
for t in e['vtables']:
 vt=int(t['address'],16);col=int(t['col'],16);td=int(t['type_descriptor'],16)
 assert u(vt-4)==col and struct.unpack('<IIIII',raw(col,20))[:4]==(0,0,0,td)
 name='.?AV'+t['name']+'@@';assert raw(td+8,len(name)+1)==name.encode()+b'\0'
 for q in t['slots']:assert u(vt+int(q['offset'],16))==int(q['target'],16)
assert u(0x101c7b20+0xe8)==0x100a43a0 and u(0x101c7c7c+0xe8)==0x100a4670
assert e['exports']==[dict(name='?StartNextAnimation@CCoFMDLCutscene@@AAEXXZ',entry='0x1009f4a0',ordinal=290)]
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
assert 0x10000000+u(0x10000000+funcs+4*(290-ob))==0x1009f4a0
found=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0]
 if oi+ob==290:
  a=0x10000000+u(0x10000000+names+4*i);name=e['exports'][0]['name'];assert raw(a,len(name)+1)==name.encode()+b'\0';found.append(i)
assert len(found)==1
for a,t in {
0x100a43d0:'push ecx',0x100a43d1:'push esi',0x100a43dc:'push 0x0',0x100a43e6:'or DWORD PTR [eax+0x1a8],0x80',0x100a4411:'mov DWORD PTR [edi+0x5ac],eax',0x100a4419:'je 0x100a44e9',0x100a4474:'cmp DWORD PTR [eax+0x248],0x1',0x100a447b:'cmove ecx,edx',0x100a44a6:'push DWORD PTR ds:0x1022664c',0x100a44d2:'call DWORD PTR ds:0x10223010',0x100a44d8:'push 0x0',0x100a44ee:'ret 0x10',
0x100a4676:'cmp DWORD PTR [ebp+0x8],0x0',0x100a4686:'cmp DWORD PTR [eax+0xb8],0x0',0x100a46e2:'cmp DWORD PTR [edx+0x254],0x1',0x100a46e9:'je 0x100a491f',0x100a47c8:'mov DWORD PTR [edi+0x5ac],eax',0x100a47d0:'je 0x100a48ed',0x100a47e6:'mov DWORD PTR [eax+0x298],ecx',0x100a4802:'mov DWORD PTR [eax+0x254],ecx',0x100a4826:'mov DWORD PTR [ecx+0x160],eax',0x100a4908:'mov edi,DWORD PTR [ebp-0x4]',0x100a4914:'mov DWORD PTR [edx+0x19c],eax',0x100a49cc:'je 0x100a4adb',0x100a49e2:'mov DWORD PTR [eax+0x298],ecx',0x100a4ad5:'mov DWORD PTR [ecx+0x19c],eax',0x100a4ae0:'mov DWORD PTR [esp],0x0',0x100a4ae7:'call DWORD PTR [eax+0x8]',0x100a4aea:'mov DWORD PTR [ebx+0x78],0x1009f4a0',0x100a4af7:'ret 0x10',
0x1009f506:'cmp DWORD PTR [ecx+0x5ac],0x0',0x1009f51f:'jle 0x1009f7d5',0x1009f528:'test BYTE PTR [eax+0x1a4],0x10',0x1009f56e:'mov DWORD PTR [esi+0x5ac],0x0',0x1009f57d:'and DWORD PTR [esi+0x2500],0xfffffffe',0x1009f584:'mov BYTE PTR [esi+0x3c8],0x0',0x1009f5e9:'push DWORD PTR [esi+0x5ac]',0x1009f63f:'mov DWORD PTR [esp],0x42480000',0x1009f668:'mov DWORD PTR [eax+0x274],0x42b40000',0x1009f6a5:'push 0x3',0x1009f6cc:'mov DWORD PTR [ebx+0x5ac],0x0',0x1009f747:'push DWORD PTR [ebx+0x5ac]',0x1009f79d:'mov DWORD PTR [esp],0x42480000',0x1009f7c6:'mov DWORD PTR [eax+0x274],0x42b40000',
0x1009f81d:'movss xmm0,DWORD PTR [eax+0x268]',0x1009f825:'ucomiss xmm0,xmm1',0x1009f829:'test ah,0x44',0x1009f837:'jnp 0x1009f864',0x1009f83f:'mov ecx,0x101c7ed0',0x1009f86a:'mov ecx,0x101c7ef0',0x1009f899:'cmp DWORD PTR [edi+0x3f0],0x1',0x1009f8b0:'addss xmm0,DWORD PTR ds:0x101afebc',0x1009f8b8:'movss DWORD PTR [eax+0x10],xmm0',0x1009f8d2:'mov ecx,DWORD PTR [edi+eax*4+0x368]',0x1009f909:'cmp esi,DWORD PTR [edi+0x3ec]',0x1009f922:'mov esi,DWORD PTR [ebp-0x4]',0x1009fa37:'mov eax,DWORD PTR [esi+0x5ac]',0x1009fa46:'call DWORD PTR ds:0x10223070',0x1009fa55:'fstp DWORD PTR [ebp-0x4]',0x1009fa63:'ucomiss xmm0,xmm1',0x1009fa67:'test ah,0x44',0x1009fa6a:'jnp 0x1009fa86',0x1009fa76:'call DWORD PTR [eax+0x8]',0x1009fa79:'inc DWORD PTR [edi+0x3f0]',0x1009fa96:'inc DWORD PTR [edi+0x3f0]',
0x100f5d54:'lea ecx,[esi+0x390]',0x100f5d61:'je 0x100f5d9d',0x100f5d84:'push 0x101be9f4',0x100f5d89:'push 0x101a1d94',0x100f5d94:'call DWORD PTR ds:0x10223128',0x100f5d9f:'ret',
0x10119909:'je 0x10119abe',0x10119ac0:'ret',0x10017767:'mov DWORD PTR [esi],0x0',0x1001776d:'mov DWORD PTR [esi+0x4],0x0',0x100deffe:'or DWORD PTR [eax+0x1a8],0x1000',0x100df022:'and DWORD PTR [eax+0x1a8],0xffffefff',
0x100e65e0:'push 0xffffffff',0x100e65e2:'push 0x101dae3c',0x100e65ec:'call DWORD PTR ds:0x10223074',0x100e65f9:'mov ds:0x102265cc,eax',0x100e67bd:'push 0xffffffff',0x100e67bf:'push 0x101daf58',0x100e67c9:'call DWORD PTR ds:0x10223074',0x100e67d2:'mov ds:0x1022664c,eax'
}.items():at(a,t)
for a,d in {0x100a43b8:0x100125e0,0x100a43d2:0x10119fe0,0x100a43de:0x100deff0,0x100a4409:0x10017950,0x100a4485:0x100c20c0,0x100a469a:0x10118460,0x100a46ae:0x100125e0,0x100a4711:0x10119680,0x100a4725:0x100f5d50,0x100a4921:0x100f5d50,0x100a47c0:0x10017950,0x100a49bc:0x10017950,0x1009f5ef:0x10119900,0x1009f74d:0x10119900,0x1009f6b2:0x10101ff0,0x1009f8eb:0x100c20c0,0x1009fa11:0x100c20c0,0x1009fa50:0x1000f3e0,0x100f5d5a:0x10017780,0x100f5d69:0x100177a0,0x100f5d72:0x10018800,0x100f5d7c:0x10086200}.items():rel(a,d)
for a,s in [(0x101dae3c,'CameraZoom'),(0x101daf58,'AttachCam'),(0x101a1d94,'chr'),(0x101be9f4,'1')]:assert raw(a,len(s)+1)==s.encode()+b'\0'
assert struct.unpack('<f',raw(0x101afebc,4))[0]==48.0
api=(R/'external/hlsdk-portable/engine/eiface.h').read_text()
names=re.findall(r'\(\s*\*\s*(pfn\w+)\s*\)',api[api.index('typedef struct enginefuncs_s'):api.index('} enginefuncs_t')])
assert names[120]=='pfnSetPhysicsKeyValue' and 0x10222f48+120*4==0x10223128
assert names[92]=='pfnSetView' and names[46]=='pfnMessageBegin' and names[50]=='pfnWriteShort' and names[53]=='pfnWriteCoord'
# UCOMISS + LAHF + TEST AH,44h + JNP: zero is odd parity, unordered is even.
for ah,branch in [(0x40,True),(0,False),(0x44,False)]:assert (((ah&0x44).bit_count()%2)==1)==branch
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {r['address'][2:]for r in notes}==set(e['primary']) and len(notes)==4
assert all(r['module']=='server' and r['confidence']=='high' and all((R/f).is_file()for f in r['evidence_paths'])for r in notes)
print(f'PASS camera cutscene: 4 new; 9 C / 10 ASM / {rows} byte rows; RTTI, 18 native fields, 3 save descriptors, export, message registration/payloads, original NULL removal order, duration FP branches and chr=1 verified. Controller lifecycle, camera consumers and runtime remain open.')
