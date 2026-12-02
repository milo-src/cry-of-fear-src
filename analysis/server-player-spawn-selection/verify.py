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
 return raw(a,n).decode()
assert e['primary']=='100df180 100a4d80 100aa1d0 100aa1e0 100aa1f0 100aa200 10102fc0 10102fb0 1008f920 101019d0 1009ca80 1009d3e0 10102290 10090280 100aa540'.split()
assert not e['target_executed'] and len(e['ranges'])==len(e['source_c'])==22
assert sum('scope'in q for q in e['ranges'])==1
# Semantic checkpoints supplement full byte-range validation; not an emulator.
expected={
0x100df1a9:'je 0x100df3c7',0x100df1b1:'call DWORD PTR [eax+0x20]',0x100df1bb:'je 0x100df33c',0x100df1c9:'cmp DWORD PTR [eax+0x90],ecx',0x100df1e6:'cmp DWORD PTR [ebp+0x8],eax',0x100df1f5:'cmp eax,0x3',0x100df1f8:'ja 0x100df325',0x100df201:'jmp DWORD PTR [eax*4+0x100df67c]',
0x100df223:'cmp DWORD PTR [eax+0x248],0x0',0x100df22a:'je 0x100df66d',0x100df273:'cmp DWORD PTR [eax+0x248],0x0',0x100df27a:'je 0x100df66d',0x100df2c3:'cmp DWORD PTR [eax+0x248],0x0',0x100df2ca:'je 0x100df66d',0x100df303:'cmp DWORD PTR [ecx+0x248],0x0',0x100df30a:'je 0x100df44e',0x100df330:'cmp ecx,DWORD PTR [eax+0x90]',0x100df336:'jle 0x100df1d5',
0x100df34c:'call DWORD PTR [eax+0x2c]',0x100df351:'je 0x100df45b',0x100df35c:'push DWORD PTR ds:0x10226714',0x100df389:'jne 0x100df641',0x100df394:'push DWORD PTR ds:0x10226714',0x100df3c1:'jne 0x100df641',
0x100df3cc:'mov ecx,DWORD PTR [eax+0x10]',0x100df3d1:'je 0x100df611',0x100df3d7:'mov edx,DWORD PTR [eax+0x98]',0x100df3ed:'je 0x100df611',0x100df429:'jne 0x100df641',0x100df42f:'push 0x101db550',0x100df434:'push 0x4',0x100df436:'call DWORD PTR ds:0x1022303c',0x100df43c:'push 0x0',0x100df43e:'call DWORD PTR ds:0x10223068',0x100df44d:'ret',0x100df44e:'mov eax,DWORD PTR [ecx+0x20c]',0x100df45a:'ret',
0x100df46b:'call DWORD PTR [eax+0x24]',0x100df470:'je 0x100df3c7',0x100df476:'mov esi,DWORD PTR ds:0x10226714',0x100df47c:'push 0x5',0x100df47e:'push 0x1',0x100df480:'call DWORD PTR ds:0x102230b0',0x100df49b:'dec edi',0x100df4a3:'jg 0x100df490',0x100df4d4:'mov edi,esi',0x100df4e8:'je 0x100df528',
0x100df4f7:'ucomiss xmm0,xmm1',0x100df4fa:'lahf',0x100df4fb:'test ah,0x44',0x100df4fe:'jp 0x100df641',0x100df509:'ucomiss xmm0,xmm1',0x100df50d:'test ah,0x44',0x100df510:'jp 0x100df641',0x100df51b:'ucomiss xmm0,xmm1',0x100df51f:'test ah,0x44',0x100df522:'jp 0x100df641',0x100df538:'cmp esi,edi',0x100df53a:'jne 0x100df4d6',0x100df561:'je 0x100df3c7',
0x100df56e:'mov DWORD PTR [esp],0x43000000',0x100df594:'call DWORD PTR [edx+0xd0]',0x100df5a1:'mov ecx,DWORD PTR [ebp-0xc]',0x100df5a4:'cmp DWORD PTR [eax+0x20c],ecx',0x100df5aa:'je 0x100df5f1',0x100df5ae:'call DWORD PTR ds:0x10223068',0x100df5bb:'xor ebx,ebx',0x100df5bf:'lea ebx,[eax+0x80]',0x100df5c7:'call DWORD PTR ds:0x10223068',0x100df5d4:'xor ecx,ecx',0x100df5d8:'lea ecx,[eax+0x80]',0x100df5e0:'push 0x0',0x100df5e3:'mov DWORD PTR [esp],0x43960000',0x100df5ea:'push ebx',0x100df5eb:'push ecx',0x100df5ee:'call DWORD PTR [eax+0x64]',0x100df5f8:'mov DWORD PTR [esp],0x43000000',0x100df600:'push edi',0x100df60d:'jne 0x100df590',0x100df60f:'jmp 0x100df641',
0x100df624:'je 0x100df42f',0x100df635:'je 0x100df641',0x100df638:'call DWORD PTR ds:0x10223060',0x100df644:'mov eax,DWORD PTR [eax+0x20c]',0x100df64c:'je 0x100df42f',0x100df653:'call DWORD PTR ds:0x10223060',0x100df65e:'je 0x100df42f',0x100df664:'mov DWORD PTR ds:0x10226714,esi',0x100df66d:'mov eax,DWORD PTR [eax+0x20c]',0x100df679:'ret',
0x100a4d86:'mov ecx,DWORD PTR [eax+0x1d8]',0x100a4d8e:'je 0x100a505e',0x100a4db1:'je 0x100a505d',0x100a4dbd:'mov ecx,DWORD PTR [ecx+0x248]',0x100a4dc3:'mov DWORD PTR [edx+0x248],ecx',0x100a4dcc:'test BYTE PTR [ecx+0x1a4],0x1',0x100a4dd3:'je 0x100a505d',0x100a505f:'ret 0x10',
0x10102296:'push DWORD PTR [ebp+0x8]',0x10102299:'push DWORD PTR [eax+0x1d4]',0x101022a7:'neg eax',0x101022a9:'sbb eax,eax',0x101022ab:'and eax,0x2',0x101022af:'ret 0x4',0x10120f30:'mov DWORD PTR ds:0x10226714,0x0',
0x10119688:'jle 0x101196af',0x1011968f:'cmp ecx,DWORD PTR [eax+0x90]',0x10119695:'jg 0x101196af',0x10119698:'call DWORD PTR ds:0x10223068',0x101196a5:'cmp DWORD PTR [eax],0x0',0x101196a8:'jne 0x101196af',0x101196aa:'mov eax,DWORD PTR [eax+0x7c]',
0x10119feb:'call DWORD PTR [eax+0xd0]',0x10119ff6:'je 0x1011a00d',0x10119ffc:'movq QWORD PTR [esi+0x618],xmm0',0x1011a007:'mov DWORD PTR [esi+0x620],eax',0x1011a017:'call DWORD PTR ds:0x10222fb8',0x1010238e:'call DWORD PTR ds:0x10223054',0x1010239a:'mov DWORD PTR [ecx+0x1d4],eax',0x101023a1:'mov DWORD PTR [esi+0xc],0x1'
}
calls={0x100df1d6:0x10119680,0x100df20e:0x10118460,0x100df236:0x10118460,0x100df24f:0x10118460,0x100df286:0x10118460,0x100df29f:0x10118460,0x100df2d6:0x10118460,0x100df2ee:0x10118460,0x100df316:0x10118460,0x100df362:0x10118460,0x100df39a:0x10118460,0x100df3f6:0x10118590,0x100df496:0x10118460,0x100df4ca:0x10118460,0x100df4de:0x100e4ef0,0x100df52e:0x10118460,0x100df578:0x101186b0,0x100df601:0x101186b0,0x100df618:0x10118460,0x100a4da5:0x10118590,0x1010229f:0x10119060,0x101023b0:0x1000dba0}
exports={0x100aa1d0:0x1008f920,0x100aa1e0:0x1008f920,0x100aa1f0:0x1008f920,0x100aa200:0x1008f920,0x100aa540:0x10090280,0x10102fb0:0x101019d0,0x10102fc0:0x10047fd0}
for a,d in exports.items():rel(a,d,0xe9)
for n,a in enumerate([0x100a4e00,0x100a4ea1,0x100a4f42,0x100a4fe3],1):
 end=a+0x7a
 for off,t in {4:f'jne {a+0x20:#x}',8:f'je {a+0x1c:#x}',0x10:f'jne {a+0x20:#x}',0x1a:f'jne {a:#x}',0x1e:f'jmp {a+0x25:#x}',0x27:f'jne {end:#x}',0x29:f'push {n:#x}',0x37:f'je {end:#x}',0x3d:'call DWORD PTR [edx+0xd0]',0x45:f'je {end:#x}',0x5d:'movq xmm0,QWORD PTR [eax+0x50]',0x62:'movq QWORD PTR [ecx+0x50],xmm0',0x67:'mov eax,DWORD PTR [eax+0x58]',0x6a:'mov DWORD PTR [ecx+0x58],eax',0x70:'mov DWORD PTR [eax+0xa0],0x1'}.items():expected[a+off]=t
 calls[a+0x2b]=0x10119680;calls[a+0x4f]=0x10119fe0
 for off,t in {-0x1f:'mov ecx,DWORD PTR [eax+0x20c]',-0x13:'neg ecx',-0x11:'sbb ecx,ecx',-0xf:'and ecx,eax',-8:'mov ecx,DWORD PTR [ecx]'}.items():expected[a+off]=t
for a,vptr in [(0x1008f920,0x101c9d28),(0x10090280,0x101c9bc8),(0x101019d0,0x101df30c),(0x10047fd0,0x101a249c)]:
 for off,t in {0xc:f'jne {a+0x21:#x}',0xe:'call DWORD PTR ds:0x10222f9c',0x16:f'je {a+0x1e:#x}',0x21:'mov ecx,DWORD PTR [esi+0x20c]',0x29:f'je {a+0x32:#x}',0x2b:'mov eax,DWORD PTR [ecx+0x7c]',0x30:f'jne {a+0x59:#x}',0x32:'push 0xdc',0x38:'call DWORD PTR ds:0x10223044',0x46:f'je {a+0x54:#x}',0x48:f'mov DWORD PTR [eax],{vptr:#x}',0x4e:'mov DWORD PTR [eax+0x4],esi',0x53:'ret',0x54:'xor eax,eax',0x56:'mov DWORD PTR [eax+0x4],esi',0x5b:'ret'}.items():expected[a+off]=t
for a in [0x1009ca80,0x1009d3e0]:
 calls[a+0xb]=0x10119fe0
 for off,t in {6:'add eax,0x8',0x16:'mov DWORD PTR [eax+0x10c],0x0',0x23:'mov DWORD PTR [eax+0x118],0x80',0x30:'movq xmm0,QWORD PTR ds:0x10222f34',0x39:'movq QWORD PTR [ecx+0x74],xmm0',0x3e:'mov eax,ds:0x10222f3c',0x43:'mov DWORD PTR [ecx+0x7c],eax',0x46:'ret'}.items():expected[a+off]=t
for a,t in expected.items():at(a,t)
for a,d in calls.items():rel(a,d)
# Explicit x86 flag truth table: NaN is accepted, not rejected.
assert {kind:((flags&0x44).bit_count()%2==0)for kind,flags in [('equal',0x40),('less',1),('greater',0),('unordered',0x45)]}=={'equal':False,'less':True,'greater':True,'unordered':True}
assert e['spawn_index_switch']==[hex(x)for x in struct.unpack('<4I',raw(0x100df67c,16))]==['0x100df208','0x100df249','0x100df299','0x100df2e6']
assert [q['value']for q in e['literals']]==['cof_coop_spawn1','cof_coop_spawn2','cof_coop_spawn3','cof_coop_spawn4','info_player_coop','info_player_start','info_player_deathmatch','PutClientInServer: no info_player_start on level','master']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
tables={}
for t in e['vtables']:
 addr=int(t['address'],16);slots={int(s['offset'],16):int(s['target'],16)for s in t['slots']};tables[addr]=slots
 for off,target in slots.items():assert struct.unpack('<I',raw(addr+off,4))[0]==target
common={0x38:0x10018000,0x3c:0x10017f30,0x5c:0x1000d9e0}
assert tables=={0x101c9bc8:{**common,0x2c:0x1009d3e0,0x34:0x1000dba0,0x58:0x1000d9d0,0xe8:0x100a4d80},0x101c9d28:{**common,0x2c:0x1009ca80,0x34:0x1000dba0,0x58:0x1000d9d0,0xe8:0x1000e2e0},0x101df30c:{**common,0x2c:0x10102c40,0x34:0x10102350,0x58:0x10102290,0xe8:0x1000e2e0},0x101a249c:{**common,0x2c:0x10102c40,0x34:0x1000dba0,0x58:0x1000d9d0,0xe8:0x1000e2e0}}
assert [r['name']for r in e['rtti']]==['.?AVCCoFSpawnPointOnOff@@','.?AVCCoFCoopSpawn@@','.?AVCBaseDMStart@@','.?AVCPointEntity@@']
for r in e['rtti']:
 assert [q['name']for q in r['bases']]==([r['name']]+(['.?AVCPointEntity@@']if r['name']!='.?AVCPointEntity@@' else[])+['.?AVCBaseEntity@@'])
 assert struct.unpack('<I',raw(int(r['vptr'],16)-4,4))[0]==int(r['col'],16)
 cf=struct.unpack('<IIIII',raw(int(r['col'],16),20));assert cf[3:]==(int(r['type'],16),int(r['hierarchy'],16));assert string(cf[3]+8)==r['name']
 hd=struct.unpack('<IIII',raw(cf[4],16));assert hd[2]==len(r['bases'])
 for i,q in enumerate(r['bases']):
  bd=struct.unpack('<I',raw(hd[3]+4*i,4))[0];assert bd==int(q['descriptor'],16)
  ty,n,m,p,v,flags=struct.unpack('<IIiiiI',raw(bd,24));assert string(ty+8)==q['name'];assert(m,p,v,flags)==(q['mdisp'],q['pdisp'],q['vdisp'],q['attributes'])==(0,-1,0,64)
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
assert fields=={('ENTVARS',k):v for k,v in {8:'origin',0x50:'angles',0x74:'v_angle',0xa0:'fixangle',0x10c:'solid',0x118:'effects',0x1a4:'spawnflags',0x1d4:'netname',0x1d8:'message',0x248:'iuser1'}.items()}
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];base=struct.unpack_from('<I',blob,nt+52)[0]
sh=nt+24+struct.unpack_from('<H',blob,nt+20)[0]
secs=[struct.unpack_from('<8sIIIIIIHHI',blob,sh+40*i)for i in range(struct.unpack_from('<H',blob,nt+6)[0])]
assert [(q['address'],q['size'])for q in e['zero_fill_storage']]==[('0x10222f34',12),('0x10226714',4)]
for q in e['zero_fill_storage']:
 a=int(q['address'],16);s=next(s for s in secs if base+s[2]<=a and a+q['size']<=base+s[2]+s[1]);assert a>=base+s[2]+s[3] and q['file_backed']is False
 assert (q['section']['virtual_size'],int(q['section']['rva'],16),q['section']['raw_size'],q['section']['raw_offset'])==(s[1],s[2],s[3],s[4])
erv=struct.unpack_from('<I',blob,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={};all_names=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];fr=struct.unpack('<I',raw(base+funcs+oi*4,4))[0];name=string(base+nr);all_names.append(name)
 if f'{base+fr:08x}'in e['primary']:found[name]=(ob+oi,hex(base+fr))
assert found=={**{f'cof_coop_spawn{i+1}':(423+i,hex(0x100aa1d0+16*i))for i in range(4)},'cof_spawnpointonoff':(498,'0x100aa540'),'info_player_deathmatch':(629,'0x10102fb0'),'info_player_start':(630,'0x10102fc0')}=={q['name']:(q['ordinal'],q['entry'])for q in e['exports']}
assert 'info_player_coop' not in all_names and e['info_player_coop_named_export_present']is False
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0];names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for addr,name in {0x10222f80:'pfnFindEntityByString',0x10222f88:'pfnFindEntityInSphere',0x10223060:'pfnEntOffsetOfPEntity',0x10223068:'pfnPEntityOfEntIndex',0x102230b0:'pfnRandomLong',0x10222fb8:'pfnSetOrigin',0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x1022303c:'pfnAlertMessage',0x10223054:'pfnAllocString'}.items():assert names[(addr-0x10222f48)//4]==name
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==15 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS spawn selection/control: 15 primary + 6 support bodies + 1 bounded reset; 22 C /22 ASM /{rows} byte rows; {len(expected)} instruction checkpoints, {len(calls)} direct calls, 7 export jumps; numbered coop, cache/fallback, NaN parity, DM damage ordering, controller state/teleport, RTTI/slots/fields verified. Static only.')
