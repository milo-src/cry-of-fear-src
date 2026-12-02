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
assert e['primary']=='1005c3a0 1005c3b0 1005c3c0 1005c420 1005c590 1005c5a0 1005c5f0 1005c760'.split() and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==13
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
for a,d in [(0x1005c3a0,0x1005a2c0),(0x1005c3b0,0x1005a320),(0x1005c760,0x1005c3c0)]:rel(a,d,0xe9)
for a,d in [(0x1005c461,0x1016b55e),(0x1005c50c,0x1016b55e),(0x1005c55c,0x1016b55e),(0x1005c5ab,0x10119fe0),(0x1005c614,0x101411d6),(0x1005c65e,0x10017950),(0x1005c67d,0x101411d6),(0x1005c6c5,0x10118460),(0x1005c6f8,0x10118460),(0x1005c70b,0x100e0310),(0x1005c71b,0x100dfe60),(0x1011846e,0x10118480)]:rel(a,d)
for a,t in {
0x1005c3c4:'mov esi,DWORD PTR [ebp+0x8]',0x1005c3ca:'test esi,esi',0x1005c3cc:'jne 0x1005c3e1',0x1005c3ce:'call DWORD PTR ds:0x10222f9c',0x1005c3d6:'je 0x1005c3de',0x1005c3d8:'lea esi,[eax+0x80]',0x1005c3e1:'mov ecx,DWORD PTR [esi+0x20c]',0x1005c3e9:'je 0x1005c3f2',0x1005c3eb:'mov eax,DWORD PTR [ecx+0x7c]',0x1005c3f0:'jne 0x1005c419',0x1005c3f2:'push 0xdc',0x1005c3f7:'push ecx',0x1005c3f8:'call DWORD PTR ds:0x10223044',0x1005c406:'je 0x1005c414',0x1005c408:'mov DWORD PTR [eax],0x101b4760',0x1005c40e:'mov DWORD PTR [eax+0x4],esi',0x1005c414:'xor eax,eax',0x1005c416:'mov DWORD PTR [eax+0x4],esi',0x1005c41b:'ret',
0x1005c426:'mov edi,DWORD PTR [ebp+0x8]',0x1005c42b:'mov edx,0x101b487c',0x1005c430:'mov esi,DWORD PTR [edi+0x4]',0x1005c45c:'jne 0x1005c489',0x1005c45e:'push DWORD PTR [edi+0x8]',0x1005c469:'movd xmm0,eax',0x1005c470:'cvtdq2ps xmm0,xmm0',0x1005c473:'movss DWORD PTR [eax+0x164],xmm0',0x1005c47b:'mov DWORD PTR [edi+0xc],0x1',0x1005c486:'ret 0x4',0x1005c489:'mov ecx,0x101a247c',0x1005c4b7:'jne 0x1005c4d6',0x1005c4b9:'push DWORD PTR [edi+0x8]',0x1005c4bc:'call DWORD PTR ds:0x10223054',0x1005c4c5:'mov DWORD PTR [ebx+0x18],eax',0x1005c4c8:'mov DWORD PTR [edi+0xc],0x1',0x1005c4d3:'ret 0x4',0x1005c4d6:'mov ecx,0x101a2488',0x1005c507:'jne 0x1005c525',0x1005c509:'push DWORD PTR [edi+0x8]',0x1005c514:'mov DWORD PTR [ebx+0x60],eax',0x1005c517:'mov DWORD PTR [edi+0xc],0x1',0x1005c522:'ret 0x4',0x1005c525:'mov eax,0x101a2490',0x1005c557:'jne 0x1005c575',0x1005c559:'push DWORD PTR [edi+0x8]',0x1005c564:'mov DWORD PTR [ebx+0x64],eax',0x1005c567:'mov DWORD PTR [edi+0xc],0x1',0x1005c572:'ret 0x4',0x1005c575:'mov DWORD PTR [edi+0xc],0x0',0x1005c580:'ret 0x4',
0x1005c590:'mov ecx,DWORD PTR [ecx+0x14]',0x1005c595:'je 0x1005c59c',0x1005c599:'call DWORD PTR [eax+0x40]',0x1005c59c:'xor eax,eax',0x1005c59e:'ret',0x1005c5a6:'add eax,0x8',0x1005c5a9:'push eax',0x1005c5aa:'push esi',0x1005c5b6:'mov DWORD PTR [eax+0x10c],0x0',0x1005c5c3:'mov DWORD PTR [eax+0x118],0x80',0x1005c5d0:'movq xmm0,QWORD PTR ds:0x10222f34',0x1005c5d9:'movq QWORD PTR [ecx+0x74],xmm0',0x1005c5de:'mov eax,ds:0x10222f3c',0x1005c5e3:'mov DWORD PTR [ecx+0x7c],eax',0x1005c5e6:'ret',
0x1005c5f4:'mov eax,ds:0x10222ee4',0x1005c5fe:'je 0x1005c74e',0x1005c605:'push 0x0',0x1005c607:'push 0x1021d66c',0x1005c60c:'push 0x1021d650',0x1005c611:'push 0x0',0x1005c613:'push eax',0x1005c619:'mov esi,eax',0x1005c620:'je 0x1005c74d',0x1005c626:'cmp BYTE PTR [esi+0xdc],0x0',0x1005c62d:'je 0x1005c74d',0x1005c636:'movss xmm0,DWORD PTR [ecx+0x164]',0x1005c63e:'ucomiss xmm0,DWORD PTR ds:0x101a1390',0x1005c645:'lahf',0x1005c646:'test ah,0x44',0x1005c649:'jp 0x1005c6f1',0x1005c64f:'push 0x0',0x1005c651:'lea eax,[ecx+0x50]',0x1005c655:'lea eax,[ecx+0x8]',0x1005c659:'push 0x101b4484',0x1005c668:'je 0x1005c74d',0x1005c66e:'push 0x0',0x1005c670:'push 0x1021d624',0x1005c675:'push 0x1021c59c',0x1005c67a:'push 0x0',0x1005c67c:'push eax',0x1005c687:'je 0x1005c74d',0x1005c68d:'cvttss2si ecx,DWORD PTR [esi+0xe0]',0x1005c695:'movss xmm1,DWORD PTR [esi+0xe4]',0x1005c69d:'xorps xmm0,xmm0',0x1005c6a0:'comiss xmm0,xmm1',0x1005c6a3:'mov DWORD PTR [eax+0x1e4],ecx',0x1005c6a9:'mov DWORD PTR [eax+0x1f4],0x0',0x1005c6b3:'movss DWORD PTR [ebp-0x4],xmm1',0x1005c6b8:'jae 0x1005c74d',0x1005c6be:'push 0x101a2130',0x1005c6c3:'push 0x0',0x1005c6cf:'je 0x1005c74d',0x1005c6d1:'cvttss2si ecx,DWORD PTR [ebp-0x4]',0x1005c6d8:'push 0x1',0x1005c6da:'push ecx',0x1005c6db:'push 0x101af530',0x1005c6e0:'push ecx',0x1005c6e1:'mov ecx,eax',0x1005c6e3:'call DWORD PTR [edx+0x94]',0x1005c6ee:'ret 0x10',0x1005c6f1:'push 0x101a2130',0x1005c6f6:'push 0x0',0x1005c6fd:'mov edi,eax',0x1005c704:'je 0x1005c74d',0x1005c707:'push 0x1b',0x1005c709:'mov ecx,edi',0x1005c710:'mov ebx,eax',0x1005c714:'je 0x1005c74c',0x1005c716:'push 0x101af530',0x1005c720:'movd xmm0,DWORD PTR [ebx+0x1e4]',0x1005c72b:'cvtdq2ps xmm0,xmm0',0x1005c72e:'mov ecx,DWORD PTR [edi+eax*4+0x2540]',0x1005c735:'movss DWORD PTR [esi+0xe0],xmm0',0x1005c741:'cvtdq2ps xmm0,xmm0',0x1005c744:'movss DWORD PTR [esi+0xe4],xmm0',0x1005c752:'ret 0x10',
0x10119feb:'call DWORD PTR [eax+0xd0]',0x10119ff6:'je 0x1011a00d',0x10119ffc:'movq QWORD PTR [esi+0x618],xmm0',0x1011a007:'mov DWORD PTR [esi+0x620],eax',0x1011a017:'call DWORD PTR ds:0x10222fb8',0x100e0316:'lea eax,[ecx+0x2514]',0x100e0334:'call DWORD PTR [eax+0x174]',0x100e033e:'cmp DWORD PTR [eax+0x168],edi',0x100e0344:'je 0x100e0361',0x100e0346:'mov esi,DWORD PTR [esi+0x164]',0x100e035a:'cmp ebx,0x6',0x100e0367:'ret 0x4',0x100dfe6c:'mov esi,0x1',0x100dfe71:'mov eax,DWORD PTR [esi*8+0x10231e08]',0x100dfe88:'je 0x100dfe97',0x100dfe8b:'cmp esi,0x20',0x100dfe91:'or eax,0xffffffff',0x10118466:'push 0x101a72fc',0x101184a3:'call DWORD PTR ds:0x10222f80',0x101184b0:'je 0x101184cc',0x101184b3:'call DWORD PTR ds:0x10223060',0x101184be:'je 0x101184cc',0x101184c0:'mov eax,DWORD PTR [esi+0x7c]',0x101184c5:'je 0x101184a0',0x101184ce:'xor eax,eax'
}.items():at(a,t)
# The four complete paired-byte comparisons, including case-sensitive branches and terminators.
for start,neq,eq,done,keyjne in [(0x1005c435,0x1005c455,0x1005c451,0x1005c45a,0x1005c45c),(0x1005c490,0x1005c4b0,0x1005c4ac,0x1005c4b5,0x1005c4b7),(0x1005c4e0,0x1005c500,0x1005c4fc,0x1005c505,0x1005c507),(0x1005c530,0x1005c550,0x1005c54c,0x1005c555,0x1005c557)]:
 at(start+4,'jne '+hex(neq));at(start+8,'je '+hex(eq));at(start+16,'jne '+hex(neq));at(start+26,'jne '+hex(start));at(eq,'xor eax,eax');at(eq+2,'jmp '+hex(done));at(neq,'sbb eax,eax');at(neq+2,'or eax,0x1');at(done,'test eax,eax')
primary_ranges=[(int(q['start'],16),int(q['end_exclusive'],16))for q in e['ranges']if q['entry'][2:]in e['primary']]
assert len([t for a,t in ins.items()if any(lo<=a<hi for lo,hi in primary_ranges) and t.startswith('j')])==43
assert not any(re.search(r'\[ebp\+0x(?:8|c|10|14)\]',t)for a,t in ins.items()if 0x1005c5f0<=a<0x1005c753),'Use arguments are ignored'
assert all(t.startswith(('mov ','movss '))for a,t in ins.items()if 0x1005c6a3<=a<0x1005c6b8),'COMISS flags survive stores to JAE'
assert raw(0x1000db80,3)==bytes.fromhex('33 c0 c3') and raw(0x101a1390,4)==struct.pack('<f',1.)
assert [q['value']for q in e['literals']]==['type','movewith','skill','style','weapon_mp5','player','mp5','classname']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [q['name']for q in e['cast_types']]==['.?AVCGameRules@@','.?AVCHalfLifeRules@@','.?AVCBaseEntity@@','.?AVCMp5@@']
for q in e['cast_types']:assert string(int(q['address'],16)+8)==q['name']
table=e['vtables'][0];assert table['address']=='0x101b4760' and len(table['slots'])==0x11c//4
slots={int(s['offset'],16):int(s['target'],16)for s in table['slots']}
for off,target in slots.items():assert struct.unpack('<I',raw(0x101b4760+off,4))[0]==target
assert {o:slots[o]for o in [0x2c,0x34,0x38,0x3c,0x40,0xd0,0xe8]}=={0x2c:0x1005c5a0,0x34:0x1005c420,0x38:0x10018000,0x3c:0x10017f30,0x40:0x1005c590,0xd0:0x1000db80,0xe8:0x1005c5f0}
r=e['rtti'];assert r['name']=='.?AVCMP5ModeSaveRestoreMP5@@';assert string(int(r['type'],16)+8)==r['name'];assert [x['name']for x in r['bases']]==['.?AVCMP5ModeSaveRestoreMP5@@','.?AVCBaseEntity@@']
for q in r['bases']:
 ty,n,m,p,v,flags=struct.unpack('<IIiiiI',raw(int(q['descriptor'],16),24));assert string(ty+8)==q['name'];assert(m,p,v,flags)==(q['mdisp'],q['pdisp'],q['vdisp'],q['attributes'])==(0,-1,0,64)
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
for k,v in {('BASE',0x14):'m_pMoveWith',('BASE',0x18):'m_MoveWith',('BASE',0x60):'m_iLFlags',('BASE',0x64):'m_iStyle',('ENTVARS',0x164):'health',('ENTVARS',0x74):'v_angle',('ENTVARS',0x10c):'solid',('ENTVARS',0x118):'effects',('WEAPON',0x1e4):'m_iClip',('WEAPON',0x1f4):'m_iDefaultAmmo'}.items():assert fields[k]==v
# Independently check export ordinal/name/RVA bindings, not decompiler symbol labels.
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];base=struct.unpack_from('<I',blob,nt+52)[0];erv=struct.unpack_from('<I',blob,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];fr=struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if base+fr in [0x1005c3a0,0x1005c3b0,0x1005c760]:found[string(base+nr)]=(ob+oi,hex(base+fr))
assert found=={'ammo_mp5':(383,'0x1005c3a0'),'weapon_mp5':(827,'0x1005c3b0'),'cof_mp5modesaverestore':(474,'0x1005c760')}
assert found=={q['name']:(q['ordinal'],q['entry'])for q in e['exports']}
sh=nt+24+struct.unpack_from('<H',blob,nt+20)[0];ss=[struct.unpack_from('<8sIIIIIIHHI',blob,sh+40*i)for i in range(struct.unpack_from('<H',blob,nt+6)[0])]
gv=e['global_vector_storage'];assert gv['address']=='0x10222f34' and gv['size']==12 and gv['file_backed']is False
sect=next(s for s in ss if base+s[2]<=0x10222f34 and 0x10222f40<=base+s[2]+s[1]);assert 0x10222f34>=base+sect[2]+sect[3]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert [names[(a-0x10222f48)//4]for a in [0x10222f9c,0x10223044,0x10223054,0x10222fb8,0x10222f80,0x10223060]]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnAllocString','pfnSetOrigin','pfnFindEntityByString','pfnEntOffsetOfPEntity']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==8 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS MP5 mode persistence: 8 primary + 5 support C / 13 ASM / {rows} byte rows; 43 primary branches, 3 native exports, RTTI/slots/fields, type KeyValue, zero caps, Spawn, cache/restore ABI, NaN and missing-index paths verified. Static only.')
