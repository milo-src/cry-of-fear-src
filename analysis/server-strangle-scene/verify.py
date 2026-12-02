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

assert e['primary']==['100766f0','10076750','10076790','100767d0','10076830','10076880','10076d10','10076f70']
assert len(e['source_c'])==9 and len(e['ranges'])==9 and e['target_executed'] is False
u=lambda a:struct.unpack('<I',raw(a,4))[0]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields[f['table'],off]=(f['name'],ty)
assert len(fields)==18
for key,value in {('ENTVARS',0x164):('health',0),('ENTVARS',0x184):('button',10),('ENTVARS',0x19c):('owner',6),('ENTVARS',0x1b8):('teleport_time',15),('ENTVARS',0x1cc):('target',1),('ENTVARS',0x1d8):('message',1),('ENTVARS',0x248):('iuser1',10),('PLAYER',0x43c):('m_bLowHealth',12),('PLAYER',0x5ac):('pDeathScene',3),('PLAYER',0x60c):('m_iHealthCap',10),('BASE',0x78):('m_pfnThink',11)}.items():assert fields[key]==value
assert len(e['save_tables'])==1
t=e['save_tables'][0];assert t['name']=='CCoFStrangle' and t['address']=='0x10212df8'
assert [(f['name'],f['offset'],f['type_id'],f['count'])for f in t['fields']]==[('m_pPlayer','0xdc',3,1),('m_pBossEnt','0xe0',4,1)]
for i,f in enumerate(t['fields']):
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(0x10212df8+16*i,16));assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),1,0);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert u(0x101baec4)==0x101fbf74 and struct.unpack('<IIIII',raw(0x101fbf74,20))[:4]==(0,0,0,0x1021db18)
rtti=b'.?AVCCoFStrangle@@\0';assert raw(0x1021db20,len(rtti))==rtti
slots={4:0x10017110,8:0x1000e1f0,0x2c:0x10076830,0x30:0x10076750,0x34:0x1000dba0,0x38:0x100767d0,0x3c:0x10076790,0xe8:0x10076d10}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,target in slots.items():assert u(0x101baec8+off)==target
assert e['exports']==[dict(name='?StrangleThink@CCoFStrangle@@AAEXXZ',entry='0x10076880',ordinal=299),dict(name='cof_strangle',entry='0x10076f70',ordinal=503)]
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
for q in e['exports']:
 assert 0x10000000+u(0x10000000+funcs+4*(q['ordinal']-ob))==int(q['entry'],16)
 hits=[]
 for i in range(nn):
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0]
  if oi+ob==q['ordinal']:
   a=0x10000000+u(0x10000000+names+4*i);assert raw(a,len(q['name'])+1)==q['name'].encode()+b'\0';hits.append(i)
 assert len(hits)==1
for a,t in {
0x100766fc:'jne 0x10076711',0x100766fe:'call DWORD PTR ds:0x10222f9c',0x10076706:'je 0x1007670e',0x10076708:'lea esi,[eax+0x80]',0x10076711:'mov ecx,DWORD PTR [esi+0x20c]',0x10076720:'jne 0x10076749',0x10076722:'push 0xe8',0x10076728:'call DWORD PTR ds:0x10223044',0x10076738:'mov DWORD PTR [eax],0x101baec8',0x1007673e:'mov DWORD PTR [eax+0x4],esi',0x10076744:'xor eax,eax',0x10076746:'mov DWORD PTR [eax+0x4],esi',
0x100767a0:'jne 0x100767a7',0x100767a4:'ret 0x4',0x100767a7:'mov ecx,DWORD PTR [ebp+0x8]',0x100767aa:'push 0x2',0x100767ac:'push 0x10212df8',0x100767b1:'push esi',0x100767b2:'push 0x101bafe4',0x100767be:'ret 0x4',0x100767e2:'jne 0x100767ea',0x100767e7:'ret 0x4',0x100767f2:'push 0x2',0x100767f4:'push 0x10212df8',0x100767f9:'mov edx,DWORD PTR [ecx+0x1d0]',0x1007680d:'je 0x1007681f',0x10076811:'mov ecx,edi',0x1007681f:'add eax,DWORD PTR [ecx]',0x10076821:'mov ecx,edi',0x1007682c:'ret 0x4',
0x10076835:'call DWORD PTR [eax+0x30]',0x1007683b:'add eax,0x8',0x1007683e:'push eax',0x1007683f:'push esi',0x1007684b:'mov DWORD PTR [eax+0x10c],0x0',0x10076858:'mov DWORD PTR [eax+0x118],0x80',0x10076865:'movq xmm0,QWORD PTR ds:0x10222f34',0x1007686e:'movq QWORD PTR [ecx+0x74],xmm0',0x10076873:'mov eax,ds:0x10222f3c',0x10076878:'mov DWORD PTR [ecx+0x7c],eax',
0x10076d16:'cmp DWORD PTR [ebp+0x8],0x0',0x10076d1d:'je 0x10076f60',0x10076d24:'push 0x101a2130',0x10076d29:'push 0x0',0x10076d47:'lea ecx,[ebx+0xe0]',0x10076d54:'jne 0x10076d8b',0x10076d59:'mov ecx,DWORD PTR [ecx+0x1d8]',0x10076d61:'je 0x10076d8b',0x10076d7d:'je 0x10076d8b',0x10076d80:'lea ecx,[ebx+0xe0]',0x10076d8d:'je 0x10076f5e',0x10076d93:'cmp BYTE PTR [edi+0x43c],0x0',0x10076d9a:'mov BYTE PTR [edi+0x435],0x1',0x10076da1:'je 0x10076dc6',0x10076dab:'mov BYTE PTR [edi+0x43c],0x0',0x10076dbd:'call DWORD PTR ds:0x10223128',0x10076dc6:'push 0x0',0x10076dca:'mov DWORD PTR [ebx+0xdc],edi',0x10076de1:'lea eax,[ecx+0x50]',0x10076de5:'lea eax,[ecx+0x8]',0x10076de9:'push 0x101b1c68',0x10076df6:'mov DWORD PTR [edi+0x5ac],eax',0x10076dfe:'je 0x10076f48',0x10076e35:'push 0x101bb0e0',0x10076e43:'call DWORD PTR ds:0x10222f50',0x10076e4c:'lea ecx,[edi+0x388]',0x10076e52:'push DWORD PTR [edi+0x5ac]',0x10076e76:'push 0x101bb104',0x10076e91:'push 0x101bb120',0x10076ea6:'push DWORD PTR ds:0x1022664c',0x10076eae:'call DWORD PTR ds:0x10223000',0x10076eb7:'lea ecx,[edi+0x388]',0x10076ed2:'call DWORD PTR ds:0x10223010',0x10076ed8:'push 0x0',0x10076eda:'call DWORD PTR ds:0x10223008',0x10076ee3:'call DWORD PTR ds:0x10223004',0x10076eef:'push 0x101bb120',0x10076efd:'call DWORD PTR ds:0x10223070',0x10076f03:'add esp,0x4',0x10076f06:'push eax',0x10076f14:'fadd DWORD PTR [eax]',0x10076f21:'movss DWORD PTR [eax+0x1b8],xmm0',0x10076f2c:'mov DWORD PTR [eax+0x248],0x1',0x10076f42:'mov DWORD PTR [ecx+0x19c],eax',0x10076f4d:'mov DWORD PTR [ebx+0x78],0x10076880',0x10076f54:'mov DWORD PTR [esp],0x3dcccccd',0x10076f5b:'call DWORD PTR [eax+0x8]',0x10076f64:'ret 0x10',
0x10076895:'comiss xmm0,DWORD PTR [eax+0x1b8]',0x1007689c:'jbe 0x10076cef',0x100768aa:'je 0x10076934',0x100768b8:'je 0x10076934',0x100768ba:'cmp DWORD PTR [eax+0x248],0x1',0x100768c1:'jne 0x10076934',0x100768c3:'push 0x101baff4',0x100768e7:'call DWORD PTR ds:0x10223070',0x10076914:'movss DWORD PTR [eax+0x1b8],xmm0',0x1007691f:'mov DWORD PTR [eax+0x248],0x2',0x1007692b:'call DWORD PTR [eax+0x8]',0x10076938:'je 0x100769ad',0x1007693a:'cmp DWORD PTR [eax+0x248],0x2',0x10076943:'mov DWORD PTR [edx+0x60c],0x0',0x1007695e:'push DWORD PTR ds:0x1022661c',0x10076966:'call DWORD PTR ds:0x10223000',0x10076972:'push DWORD PTR [eax+0x60c]',0x10076978:'call DWORD PTR ds:0x10223008',0x10076981:'call DWORD PTR ds:0x10223004',0x1007698d:'mov DWORD PTR [eax+0x21d4],0x64',0x1007699a:'mov DWORD PTR [eax+0x248],0x3',0x100769ad:'cmp DWORD PTR [ecx+0x248],0x3',0x100769b4:'jne 0x10076cef',0x100769c2:'je 0x10076cef',0x100769d0:'je 0x10076cef',0x100769da:'comiss xmm0,DWORD PTR [ecx+0x1b8]',0x100769e1:'jbe 0x100769f5',0x100769e3:'push 0x101bb004',0x100769fe:'test DWORD PTR [eax+0x184],0x801',0x10076a08:'je 0x10076cef',0x10076a0e:'push 0x2',0x10076a10:'push 0x0',0x10076a12:'call DWORD PTR ds:0x102230b0',0x10076a1e:'je 0x10076b3e',0x10076a27:'je 0x10076ab7',0x10076a30:'jne 0x10076bce',0x10076bc6:'movss DWORD PTR [eax+0x1b8],xmm0',0x10076bce:'lea ecx,[esi+0xe0]',0x10076bdb:'je 0x10076cef',0x10076be1:'lea ecx,[esi+0xe0]',0x10076bf2:'push 0x0',0x10076bfa:'mov DWORD PTR [esp],0x41c80000',0x10076c01:'push ecx',0x10076c02:'push ecx',0x10076c03:'mov ecx,eax',0x10076c05:'call DWORD PTR [edx+0x64]',0x10076c11:'movss xmm0,DWORD PTR [eax+0x164]',0x10076c19:'subss xmm0,DWORD PTR ds:0x101bb130',0x10076c21:'movss DWORD PTR [eax+0x164],xmm0',0x10076c3a:'comiss xmm0,DWORD PTR [eax+0x164]',0x10076c41:'jb 0x10076cef',0x10076c4a:'cmp DWORD PTR [eax+0x1cc],0x0',0x10076c51:'je 0x10076cef',0x10076c5d:'push 0x101bb0b0',0x10076c7f:'mov DWORD PTR [eax+0x164],0x3f800000',0x10076c96:'push 0x101bb0c0',0x10076cbe:'push 0x3',0x10076cc0:'push eax',0x10076cc1:'push eax',0x10076ccd:'add eax,DWORD PTR [ecx+0x1cc]',0x10076cda:'mov DWORD PTR [esi+0x78],0x0',0x10076cee:'ret',0x10076cf4:'mov DWORD PTR [esp],0x0',0x10076cfb:'call DWORD PTR [eax+0x8]',
0x100e66f4:'push 0x1',0x100e66f6:'push 0x101daee0',0x100e6700:'call DWORD PTR ds:0x10223074',0x100e670d:'mov ds:0x1022661c,eax'
}.items():at(a,t)
rel(0x10076f70,0x100766f0,0xe9)
for a,d in {0x10076755:0x10116990,0x1007675f:0x10116a30,0x10076769:0x10116a30,0x10076773:0x10116a30,0x1007677d:0x10116a30,0x10076787:0x10116a30,0x10076799:0x10017f30,0x100767b7:0x10117010,0x100767db:0x10018000,0x10076814:0x1011adc0,0x10076824:0x1011adc0,0x10076840:0x10119fe0,0x10076d2b:0x10118460,0x10076d3c:0x100125e0,0x10076d4d:0x10017780,0x10076d73:0x10118590,0x10076d86:0x10017740,0x10076dd0:0x100deff0,0x10076dee:0x10017950,0x10076e2a:0x10119fe0,0x10076e58:0x10017740,0x10076e83:0x100fc9f0,0x10076e96:0x100c20c0,0x10076ebd:0x100177a0,0x10076f07:0x1000f3e0,0x100768c8:0x100c20c0,0x100768f1:0x1000f3e0,0x100769ea:0x100c20c0,0x10076a5c:0x100fc9f0,0x10076a75:0x100c20c0,0x10076a9e:0x1000f3e0,0x10076ae3:0x100fc9f0,0x10076afc:0x100c20c0,0x10076b25:0x1000f3e0,0x10076b6a:0x100fc9f0,0x10076b83:0x100c20c0,0x10076bac:0x1000f3e0,0x10076bd4:0x10017780,0x10076be7:0x100177a0,0x10076c62:0x100c20c0,0x10076ca6:0x100fc9f0,0x10076cd4:0x10101ff0,0x10076ce1:0x10119900}.items():rel(a,d)
assert struct.unpack('<f',raw(0x101bb130,4))[0]==25 and struct.unpack('<f',raw(0x101a1390,4))[0]==1
api=(R/'external/hlsdk-portable/engine/eiface.h').read_text();names=re.findall(r'\(\s*\*\s*(pfn\w+)\s*\)',api[api.index('typedef struct enginefuncs_s'):api.index('} enginefuncs_t')])
for va,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10222f50:'pfnSetModel',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x10223064:'pfnIndexOfEdict',0x10223070:'pfnGetModelPtr',0x10223074:'pfnRegUserMsg',0x102230b0:'pfnRandomLong',0x10223128:'pfnSetPhysicsKeyValue'}.items():assert names[(va-0x10222f48)//4]==name
hdr=(R/'external/hlsdk-portable/common/const.h').read_text();assert re.search(r'#define IN_ATTACK\s+\(1<<0\)',hdr) and re.search(r'#define IN_ATTACK2\s+\(1<<11\)',hdr)
# Independent original model record checks, including event payloads and bones.
m=e['model_asset'];mb=Path(m['path']).read_bytes();assert hashlib.sha256(mb).hexdigest()==m['sha256'] and len(mb)==m['size']==3525408
assert mb[:244].hex()==m['header_hex'] and mb[:8]==b'IDST\x0a\0\0\0'
n,so=struct.unpack_from('<ii',mb,164);assert n==m['sequence_count']==7
expected=[('strangle_idle',100,1),('strangle_death',150,0),('strangle_start1',400,0),('strangle_start2',329,0),('strangle_strangle1',131,0),('strangle_strangle2',131,0),('strangle_strangle3',131,0)]
for i,q in enumerate(m['sequences']):
 a=so+176*i;r=mb[a:a+176];assert q['offset']==a and q['record_hex']==r.hex();assert q['name']==r[:32].split(b'\0')[0].decode()==expected[i][0]
 assert q['fps']==struct.unpack_from('<f',r,32)[0]==30 and q['frames']==struct.unpack_from('<i',r,56)[0]==expected[i][1] and q['flags']==struct.unpack_from('<i',r,36)[0]==expected[i][2]
 ne,eo=struct.unpack_from('<ii',r,48);assert len(q['events'])==ne
 for j,ev in enumerate(q['events']):
  a=eo+j*76;rr=mb[a:a+76];assert ev['offset']==a and ev['record_hex']==rr.hex() and (ev['frame'],ev['code'],ev['type'])==struct.unpack_from('<iii',rr) and ev['options']==rr[12:].split(b'\0')[0].decode()
 assert [(ev['frame'],ev['code'],ev['options'])for ev in q['events']]==({2:[(152,1021,'1'),(223,1021,'2')],3:[(28,1021,'3'),(108,1021,'4')]}.get(i,[]))
na,ao=struct.unpack_from('<ii',mb,212);nb,bo=struct.unpack_from('<ii',mb,140);assert na==m['attachment_count']==len(m['attachments'])==4
for i,q in enumerate(m['attachments']):
 a=ao+i*88;r=mb[a:a+88];bone=struct.unpack_from('<i',r,36)[0];assert q['offset']==a and q['record_hex']==r.hex() and q['bone']==bone and 0<=bone<nb
 assert q['origin']==list(struct.unpack_from('<3f',r,40))==[[0,0,0],[0,10,0],[0,0,36],[-10,0,0]][i]
 br=mb[bo+bone*112:bo+(bone+1)*112];assert q['bone_offset']==bo+bone*112 and q['bone_record_hex']==br.hex() and q['bone_name']==br[:32].split(b'\0')[0].decode()==('camera_body' if i==2 else 'camera_eye')
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==8 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all(r['module']=='server' and r['confidence']=='high' and all((R/f).is_file()for f in r['evidence_paths'])for r in notes)
print(f'PASS Strangle: 8 primary / 9 C / 9 ASM / {rows} byte rows; RTTI/exports/18 native fields/2 save fields, Use ordering, three-stage Think/damage/termination, HealthCap wire, original 7 sequences/4 events/4 attachments. Static only; input producer/map cleanup/runtime open.')
