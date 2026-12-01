from pathlib import Path
import json,hashlib,struct,re
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent;e=json.loads((O/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes();h=lambda v:hashlib.sha256(v).hexdigest();v=lambda x:int(x,16)
assert h(b)==e['sha256'] and not e['target_executed']
nt=struct.unpack_from('<I',b,60)[0];opt=nt+24;base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in sections:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for r in e['source_c']+e['ranges']+e['support_documents']+e['bounded_callers']+[e['index'],e['api_binding']['header'],e['baseline_report'],e['const_header'],e['usermessage_registry']]:assert h((R/r['path']).read_bytes())==r['sha256']
rows=0
for r in e['ranges']:
 a,end=v(r['start']),v(r['end_exclusive']);pos=a
 assert h(raw(a,end-a))==r['binary_range_sha256']
 for line in (R/r['path']).read_text().splitlines():
  m=re.match(r'^([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=v(m[1]);q=bytes.fromhex(m[2]);assert pos==at and raw(at,len(q))==q;pos+=len(q);rows+=1
 assert pos==end
for r in e['raw']:
 q=bytes.fromhex(r['bytes_hex']);assert raw(v(r['address']),len(q))==q and h(q)==r['sha256'];assert b[v(r['file_offset']):v(r['file_offset'])+len(q)]==q
for t in e['save_tables']:
 for i,f in enumerate(t['fields']):
  ty,nm,off,c,fl=struct.unpack('<IIIhh',raw(v(t['address'])+16*i,16));assert (ty,off,c,fl)==(f['type_id'],v(f['offset']),f['count'],f['flags']);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
for t in e['vtables']:
 for f in t['slots']:assert struct.unpack('<I',raw(v(t['address'])+v(f['offset']),4))[0]==v(f['target'])
erv=struct.unpack_from('<I',b,opt+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40))
for f in e['exports']:
 i=f['name_index'];nm=base+struct.unpack('<I',raw(base+ex[9]+4*i,4))[0];ix=struct.unpack('<H',raw(base+ex[10]+2*i,2))[0];entry=base+struct.unpack('<I',raw(base+ex[8]+4*ix,4))[0]
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0' and ex[5]+ix==f['ordinal'] and entry==v(f['entry'])
for target,expected in e['exact_le32_data_refs']['targets'].items():
 found=[]
 for s in e['exact_le32_data_refs']['sections']:
  d=b[s['raw_offset']:s['raw_offset']+s['raw_size']];assert h(d)==s['sha256'];at=0
  while True:
   at=d.find(struct.pack('<I',v(target)),at)
   if at<0:break
   found.append(hex(base+v(s['rva'])+at));at+=1
 assert found==expected


header=(R/e['api_binding']['header']['path']).read_text()
names=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
for f in e['api_binding']['slots']:assert names[f['slot']]==f['name'] and v(f['address'])==v(e['api_binding']['base'])+4*f['slot']
checks='10061de0 10062090 10062340 100625f0 100628a0'.split();uses='100630a0 10063110 10063180 100631f0 10063260'.split()
assert e['primary']==checks+uses and e['accounting']==dict(new_primary=checks+uses,updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2231
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in x['block']for x in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for x in refs:
  t=(R/x['path']).read_text(encoding='utf8');assert h((R/x['path']).read_bytes())==x['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==x['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16))
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));assert raw(x[0]+8,4)==b'.?AV'
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in {'iuser1':0x248,'iuser2':0x24c,'iuser3':0x250,'target':0x1cc,'nextthink':0x104,'ltime':0x100,'movetype':0x108,'solid':0x10c,'sequence':0x12c,'frame':0x134,'animtime':0x138,'framerate':0x13c}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
for nm,off in {'m_flFrameRate':0xec,'m_flGroundSpeed':0xf0,'m_flLastEventCheck':0xf4,'m_fSequenceFinished':0xf8,'m_fSequenceLoops':0xfc}.items():assert v(fields['ANIMATING'][nm]['offset'])==off
assert not any(f['offset']=='0x378'for f in fields['PLAYER'].values())
assert raw(0x10014b30,3)==bytes.fromhex('c20000')
for i,t in enumerate(e['vtables']):
 slots={v(s['offset']):v(s['target'])for s in t['slots']}
 assert slots[0xe8]==v(uses[i]) and slots[4]==0x10017110 and slots[8]==0x1000e1f0 and slots[0x1c0]==0x10014b30
 assert slots[0x2c]==0x10062bf0+i*0xf0 and slots[0x30]==0x10062ba0+i*0x10
 assert e['exact_le32_data_refs']['targets']['0x'+uses[i]]==[hex(v(t['address'])+0xe8)]
 assert not e['exact_le32_data_refs']['targets']['0x'+checks[i]]
 assert any(x['entry']=='0x'+checks[i]and x['name']=='?BarCheck@'+t['name']+'@@QAEXXZ'for x in e['exports'])
assert not e['native_direct_callers']
for a,s in {0x101a86a4:'cof_puzzlebar',0x101a86b4:'cof_puzzlebar2',0x101a86d0:'cof_puzzlebar3',0x101a86ec:'cof_puzzlebar4',0x101b6410:'cof_puzzlebar5',0x101a2130:'player',0x101b6420:'cof_puzzlebarbutton',0x101a72fc:'classname',0x101b6400:'close',0x101b6408:'open',0x101b63f0:'closed',0x101b63f8:'opened',0x101b63c8:'models/props/inomhusd/puzzle_bar.mdl',0x101dad7c:'Puzzlebar',0x101daecc:'ModelAttach'}.items():assert raw(a,len(s)+1)==s.encode()+b'\0'
for a,nm in [(0x1022309c,'pfnGetAttachment'),(0x10223000,'pfnMessageBegin'),(0x10223004,'pfnMessageEnd'),(0x10223008,'pfnWriteByte'),(0x10223010,'pfnWriteShort'),(0x1022301c,'pfnWriteCoord'),(0x10222f80,'pfnFindEntityByString'),(0x10223060,'pfnEntOffsetOfPEntity'),(0x10223064,'pfnIndexOfEdict'),(0x102230b8,'pfnSetView'),(0x10223074,'pfnRegUserMsg')]:assert next(f['name']for f in e['api_binding']['slots']if v(f['address'])==a)==nm
def asm(a):return (O/(a+'-0.asm')).read_text()
def anchors(a,ss):
 t=asm(a);assert all(x in t for x in ss),(a,[x for x in ss if x not in t]);return t
for a in checks:
 t=asm(a);rng=next(r for r in e['ranges']if r['entry']=='0x'+a);assert v(rng['end_exclusive'])-v(rng['start'])==685 and raw(v(rng['end_exclusive'])-1,1)==b'\xc3'
 seq=['push   0x'+x for x in ['101a86a4','101a86b4','101a86d0','101a86ec','101b6410','101a2130','101b6420']];assert [t.index(x)for x in seq]==sorted(t.index(x)for x in seq)
 assert t.count('call   0x10118460')==7 and t.count('call   0x1000e7c0')==5 and t.count('call   0x1011a290')==5
 assert t.count('cmp    DWORD PTR [eax+0x248],0x0')==5 and t.count('cmp    DWORD PTR [eax+0x24c],0x0')==5
 assert t.count('mov    DWORD PTR [eax+0x24c],0x0')==5 and t.count('lea    ecx,[eax+0x378]')==2
 assert t.count('call   0x100125e0')==2 and t.count('call   0x10017740')==2
 anchors(a,['mov    ebx,ecx','mov    ecx,DWORD PTR [eax+0x1cc]','push   ebx','push   esi','push   0x3','mov    DWORD PTR [esp],0x0','call   0x10101ff0','mov    DWORD PTR [eax+0x248],0x1','call   0x10117180','push   DWORD PTR ds:0x10226594','call   DWORD PTR ds:0x10223008'])
 assert t.index('call   0x10017740')<t.index(seq[-1])<t.index('call   0x10101ff0')<t.index('mov    DWORD PTR [eax+0x248],0x1')<t.index('call   0x10117180')<t.index('push   DWORD PTR ds:0x10226594')<t.rindex('call   0x10017740')
 assert 'call   DWORD PTR [eax+0x8]'not in t and '[esi+0x78]'not in t
 # Decode actual ordered E8 call targets for each entire 685-byte body from its disassembly.
 calls=[]
 for line in t.splitlines():
  m=re.match(r'^([0-9a-f]{8}):\s+(e8(?: [0-9a-f]{2}){4})\s+call\s+0x([0-9a-f]+)',line)
  if m:
   at=v(m[1]);q=bytes.fromhex(m[2]);target=at+5+struct.unpack('<i',q[1:])[0];assert target==v(m[3]);calls.append(target)
 assert calls==[0x10118460,0x1000e7c0,0x1011a290]*5+[0x10118460,0x100125e0,0x10017740,0x10118460,0x10101ff0,0x10117180,0x100125e0,0x10017740]
for a in uses:
 t=anchors(a,['cmp    DWORD PTR [eax+0x248],0x0','push   0x101b6400','push   0x101b6408','mov    DWORD PTR [eax+0x248],0x1','mov    DWORD PTR [eax+0x248],0x0','mov    DWORD PTR [eax+0x24c],0x1','call   DWORD PTR [eax+0x8]','mov    DWORD PTR [esp],0x3f800000','mov    DWORD PTR [esi+0x78],0x100628a0','ret    0x10'])
 assert t.count('call   0x100c20c0')==2 and 'mov    DWORD PTR [eax+0x24c],0x0'not in t
 assert t.index('call   DWORD PTR [eax+0x8]')<t.index('mov    DWORD PTR [esi+0x78],0x100628a0')
 assert '[ebp+'not in t and '[esp+'not in t
 rng=next(r for r in e['ranges']if r['entry']=='0x'+a);assert v(rng['end_exclusive'])-v(rng['start'])==102 and raw(v(rng['end_exclusive'])-3,3)==bytes.fromhex('c21000')
anchors('1011a290',['push   0x17','push   0x4','push   0x9','call   DWORD PTR ds:0x10223000','jmp    DWORD PTR ds:0x10223004'])
assert asm('1011a290').count('call   DWORD PTR ds:0x1022301c')==3
assert next(f['name']for f in e['api_binding']['slots']if f['address']=='0x1022305c')=='pfnPEntityOfEntOffset'
anchors('10117180',['call   DWORD PTR [eax+0xd0]','push   DWORD PTR ds:0x10226618','call   DWORD PTR ds:0x10223010','call   DWORD PTR ds:0x10223008','mov    DWORD PTR [esi+0x2038],eax','call   DWORD PTR ds:0x102230b8'])
anchors('100c20c0',['call   0x1000e9b0','cmp    eax,0xffffffff','cmp    DWORD PTR [esi+0xfc],0x0','call   0x1000e9e0','call   DWORD PTR [eax+0x1c0]','push   0x101a988c','ret    0x4'])
anchors('10017740',['mov    DWORD PTR [esi],0x0','mov    DWORD PTR [esi+0x4],0x0','ret    0x4'])
for filename,addr,sizearg,straddr,store in [('registry-100e6484.asm',0x100e6484,'0x1','0x101dad7c','0x10226594'),('registry-100e66d5.asm',0x100e66d5,'0xffffffff','0x101daecc','0x10226618')]:
 t=(O/filename).read_text();assert 'push   '+sizearg in t and 'push   '+straddr in t and 'mov    ds:'+store+',eax'in t
 assert t.index('push   '+straddr)<t.index('call   DWORD PTR ds:0x10223074')<t.index('mov    ds:'+store+',eax')
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==10 and [n['address'][2:]for n in notes]==e['primary']
for n in notes:
 assert n['subsystem']=='puzzles'and n['summary_ru']in contract and all(d in contract for d in n['details_ru']);assert all((R/p).is_file()for p in n['evidence_paths'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards')
