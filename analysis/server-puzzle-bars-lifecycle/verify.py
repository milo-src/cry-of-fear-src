from pathlib import Path
import json,hashlib,struct,re,subprocess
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
factories='10061c00 10061c60 10061cc0 10061d20 10061d80'.split();precache='10062ba0 10062bb0 10062bc0 10062bd0 10062be0'.split();spawns='10062bf0 10062ce0 10062dd0 10062ec0 10062fb0'.split();exports='100632d0 100632e0 100632f0 10063300 10063310'.split()
primary=factories+precache+spawns+exports
assert e['primary']==primary and e['accounting']==dict(new_primary=primary,updated_existing=[])
assert len(json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8')))==2261
assert [x['entry'][2:]for x in e['pending_checks']]==primary and all('[REVIEW server:'not in x['block']for x in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for x in refs:
  t=(R/x['path']).read_text(encoding='utf8');assert h((R/x['path']).read_bytes())==x['sha256'] and len(re.findall(r'FUN_'+key[2:]+r'\(',t))==x['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16));chain=[]
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));a=x[0]+8;n=0
  while raw(a+n,1)!=b'\0':n+=1
  chain.append(raw(a,n).decode())
 assert chain==['.?AV'+t['name']+'@@','.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in {'solid':0x10c,'movetype':0x108,'iuser1':0x248,'iuser2':0x24c,'iuser3':0x250,'sequence':0x12c,'frame':0x134,'animtime':0x138,'framerate':0x13c,'classname':0,'targetname':0x1d0}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
for nm,off in {'m_bloodColor':0x31c,'m_MonsterState':0x224,'m_Activity':0x214,'m_afConditions':0x180}.items():assert v(fields['MONSTER'][nm]['offset'])==off
for nm,off in {'m_fSequenceLoops':0xfc,'m_fSequenceFinished':0xf8,'m_flLastEventCheck':0xf4,'m_flFrameRate':0xec,'m_flGroundSpeed':0xf0}.items():assert v(fields['ANIMATING'][nm]['offset'])==off
def asm(a):return(O/(a+'-0.asm')).read_text()
def anchors(a,strings):
 t=asm(a);assert all(s in t for s in strings),(a,[s for s in strings if s not in t]);return t
def edge(a,d):
 q=raw(a,5);assert q[0]in(0xe8,0xe9)and(a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==d
for i,table in enumerate(e['vtables']):
 fa,pr,sp=map(v,[factories[i],precache[i],spawns[i]]);tab=v(table['address']);sl={v(x['offset']):v(x['target'])for x in table['slots']}
 assert sl[0x2c]==sp and sl[0x30]==pr and sl[0x38]==0x100c1ec0 and sl[0x3c]==0x100c19a0 and sl[0x1c0]==0x10014b30
 assert raw(fa+0x32,5)==bytes.fromhex('6868030000') and raw(fa+0x48,6)==b'\xc7\x00'+struct.pack('<I',tab)
 assert raw(fa+0x54,8)==bytes.fromhex('33c08970045e5dc3')
 anchors(factories[i],['call   DWORD PTR ds:0x10222f9c','mov    ecx,DWORD PTR [esi+0x20c]','mov    eax,DWORD PTR [ecx+0x7c]','call   DWORD PTR ds:0x10223044'])
 assert raw(pr,5)==bytes.fromhex('68c8631b10')and raw(pr+10,2)==bytes.fromhex('59c3');edge(pr+5,0x10116990)
 t=anchors(spawns[i],['call   DWORD PTR [eax+0x30]','push   0x101b63c8','call   DWORD PTR ds:0x10222f50','call   0x1011a030','mov    DWORD PTR [eax+0x10c],0x0','mov    DWORD PTR [eax+0x108],0x8','mov    DWORD PTR [esi+0x31c],0xffffffff','mov    DWORD PTR [esi+0x224],0x0','mov    DWORD PTR [eax+0x248],0x0','mov    DWORD PTR [eax+0x24c],0x0','cmp    DWORD PTR [eax+0x250],0x0','push   0x101b63f0','push   0x101b63f8'])
 assert t.count('call   0x100c20c0')==2
 seq=['call   DWORD PTR [eax+0x30]','call   DWORD PTR ds:0x10222f50','call   0x1011a030','mov    DWORD PTR [eax+0x10c],0x0','mov    DWORD PTR [eax+0x108],0x8','mov    DWORD PTR [esi+0x31c],0xffffffff','mov    DWORD PTR [esi+0x224],0x0','mov    DWORD PTR [eax+0x248],0x0','mov    DWORD PTR [eax+0x24c],0x0','cmp    DWORD PTR [eax+0x250],0x0']
 assert [t.index(x)for x in seq]==sorted(t.index(x)for x in seq)
 assert t.index('mov    DWORD PTR [eax+0x248],0x1')<t.index('call   0x100c20c0')<t.index('push   0x101b63f8')<t.rindex('call   0x100c20c0')<t.rindex('mov    DWORD PTR [eax+0x248],0x0')
 for off,q in [(0x25,'c745f400008040'),(0x30,'c745f800008040'),(0x3b,'c745fc00000042'),(0x42,'c745e8000080c0'),(0x49,'c745ec000080c0'),(0x50,'c745f000000000')]:assert raw(sp+off,len(bytes.fromhex(q)))==bytes.fromhex(q)
 for a,n in [(fa,92),(pr,12),(sp,234)]:
  rng=next(r for r in e['ranges']if v(r['entry'])==a);assert v(rng['end_exclusive'])-v(rng['start'])==n and raw(a+n-1,1)==b'\xc3'
 # Five independent normalized-body checks retain every byte except relocation-sensitive call immediates.
 q=bytearray(raw(sp,234));baseq=bytearray(raw(v(spawns[0]),234))
 for off in [0x58,0xc5,0xd4]:q[off:off+4]=b'\0'*4;baseq[off:off+4]=b'\0'*4
 assert q==baseq
for a,d,name in [('100632d0','10061d80','cof_puzzlebar'),('100632e0','10061c00','cof_puzzlebar2'),('100632f0','10061c60','cof_puzzlebar3'),('10063300','10061cc0','cof_puzzlebar4'),('10063310','10061d20','cof_puzzlebar5')]:
 edge(v(a),v(d));assert raw(v(a),1)==b'\xe9'and any(f['name']==name and f['entry']=='0x'+a for f in e['exports'])
 rng=next(r for r in e['ranges']if r['entry']=='0x'+a);assert v(rng['end_exclusive'])-v(rng['start'])==5
assert len(e['exports'])==5
for a,s in {0x101b63c8:'models/props/inomhusd/puzzle_bar.mdl',0x101b63f0:'closed',0x101b63f8:'opened',0x101a988c:'%s has no sequence named:%f\n',0x101e573c:'Warning: modelname not specified\n'}.items():assert raw(a,len(s)+1)==s.encode()+b'\0'
assert raw(0x10014b30,3)==bytes.fromhex('c20000')
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x102230c4,'pfnLoadFileForMe'),(0x102230c8,'pfnFreeFile'),(0x10222f48,'pfnPrecacheModel'),(0x10222f50,'pfnSetModel'),(0x10222f5c,'pfnSetSize')]:assert apis[a]==n
t=anchors('10116990',['test   esi,esi','test   al,al','cmp    al,0x2a','call   DWORD PTR ds:0x102230c4','call   DWORD PTR ds:0x102230c8','call   DWORD PTR ds:0x10222f48']);assert t.index('call   DWORD PTR ds:0x102230c4')<t.index('call   DWORD PTR ds:0x102230c8')<t.index('call   DWORD PTR ds:0x10222f48')
listing=subprocess.check_output([e['objdump'],'-d','-M','intel','-j','.text',e['binary']],text=True);edges=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in primary:
  a=v(m[1]);q=bytes.fromhex(m[2])
  if len(q)==5 and q[0]in(0xe8,0xe9):edge(a,v(m[4]));edges.append(dict(address=hex(a),target='0x'+m[4],bytes_hex=q.hex()))
assert edges==e['native_direct_callers']
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert [n['address'][2:]for n in notes]==primary and len(notes)==20
for n in notes:
 assert n['module']=='server'and n['subsystem']=='puzzles'and all(d in contract for d in n['details_ru'])
 for p in n['evidence_paths']:assert(R/p).is_file()
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(notes),'cards')
