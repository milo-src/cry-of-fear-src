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
for r in e['source_c']+e['ranges']+e['support_documents']+[e['index'],e['api_binding']['header'],e['baseline_report'],e['const_header'],e['usermessage_registry']]:assert h((R/r['path']).read_bytes())==r['sha256']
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
assert e['primary']=='10086370 10086200 10087640 10086eb0 100f9ae0 10087370 10086850'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2202
assert [r['entry'][2:]for r in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in r['block']for r in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for r in refs:
  t=(R/r['path']).read_text(encoding='utf8');assert h((R/r['path']).read_bytes())==r['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==r['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16))
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));assert raw(x[0]+8,4)==b'.?AV'
assert [t['name']for t in e['vtables']]==['CWheelchair','CBasePlayer']
for off,fn in {8:0x1000e1f0,0xc:0x100171b0,0x10:0x1000d3b0,0x64:0x10086eb0,0x6c:0x10086850,0x134:0x100c0430}.items():assert struct.unpack('<I',raw(0x101a7fdc+off,4))[0]==fn
assert struct.unpack('<I',raw(0x101a8220,4))[0]==0x101f915c
assert struct.unpack('<I',raw(0x101a4da8+0x22c,4))[0]==0x100ddc60
assert raw(0x10086850,3)==bytes.fromhex('c20800')
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in {'origin':8,'velocity':0x20,'angles':0x50,'avelocity':0x5c,'v_angle':0x74,'health':0x164,'frags':0x168,'fuser1':0x258,'fuser2':0x25c,'fuser3':0x260,'fuser4':0x264}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
for nm,off in {'m_iHideHUD':0x2500,'m_pWheelchair':0x390,'m_iDualWeaponLeftAmmo':0x5dc,'m_iDualWeaponRightAmmo':0x5e0,'m_iDeathBits':0x5b4}.items():assert v(fields['PLAYER'][nm]['offset'])==off
assert v(fields['MONSTER']['m_iClass']['offset'])==0x350
assert v(fields['ENTVARS']['skin']['offset'])==0x110 and v(fields['ENTVARS']['body']['offset'])==0x114
assert v(fields['WHEELCHAIR']['m_bDead']['offset'])==0x368 and fields['WHEELCHAIR']['m_bDead']['type_id']==12
assert struct.unpack('<I',raw(0x1021b140+12*4,4))[0]==4
for i in range(1,5):assert fields['WHEELCHAIR']['wheelchairtime'+str(i)]['type_id']==15 and v(fields['WHEELCHAIR']['wheelchairtime'+str(i)]['offset'])==0x368+i*4
for a,expected in [(0x101a1d94,b'chr\0'),(0x101be9f4,b'1\0'),(0x101be950,b'2\0'),(0x101aa610,b'idle\0'),(0x101a72fc,b'classname\0')]:assert raw(a,len(expected))==expected
assert struct.unpack('<d',raw(0x101a1df8,8))[0]==0.1
assert struct.unpack('<f',raw(0x101a1380,4))[0]==2.0
assert struct.unpack('<f',raw(0x101b1630,4))[0]==36.0
for a,nm in [(0x10223128,'pfnSetPhysicsKeyValue'),(0x10222fb0,'pfnDropToFloor'),(0x10222f94,'pfnMakeVectors'),(0x10223064,'pfnIndexOfEdict'),(0x10223060,'pfnEntOffsetOfPEntity'),(0x10223010,'pfnWriteShort'),(0x10223008,'pfnWriteByte')]:assert next(f['name']for f in e['api_binding']['slots']if v(f['address'])==a)==nm
anchors={
 '10086370':['call   0x100dd990','call   0x100f0ba0','call   0x100f2e10','call   0x10118460','call   0x10017740','call   DWORD PTR ds:0x10223128','call   0x10119c00','call   0x100e0a80','mov    DWORD PTR [esi+0x78],0x10001160','call   DWORD PTR [eax+0x10]'],
 '10086200':['cmp    BYTE PTR [esi+0x368],0x0','call   0x10086c10','call   0x100deff0','call   0x10017740','mov    DWORD PTR [esi+0x78],0x10087370','call   DWORD PTR [eax+0x8]'],
 '10087640':['call   DWORD PTR [eax+0xd0]','call   0x100125e0','call   0x100deff0','call   0x10086370','ret    0x10'],
 '10086eb0':['comiss xmm0,xmm2','setae  bl','call   0x1008bc50','call   DWORD PTR [eax+0x22c]','mov    DWORD PTR [eax+0x78],0x100f9ae0','mov    BYTE PTR [esi+0x368],0x1','mov    DWORD PTR [esi+0x350],0x7','call   0x100e9eb0','ret    0x10'],
 '100f9ae0':['call   DWORD PTR [eax+0x20]','push   0x23','call   DWORD PTR [eax+0x8]'],
 '10087370':['call   DWORD PTR ds:0x10222fb0','call   0x10119320','call   0x1016be90','sqrtsd','call   0x1000e9b0','call   0x10086c10'],
 '100171b0':['movss  DWORD PTR [eax+0x104],xmm0','call   0x10018090','call   0x100c4880'],
 '100125e0':['push   0x281c','mov    DWORD PTR [eax],0x101a4da8','mov    DWORD PTR [eax+0x4],esi'],
 '100e4360':['mov    BYTE PTR [esi+0x1ef8],0x0']}
for entry,need in anchors.items():
 t=(O/(entry+'-0.asm')).read_text();assert all(x in t for x in need),(entry,[x for x in need if x not in t])
t=(O/'10086370-0.asm').read_text();assert t.count('call   0x100e0a80')==4
t=(O/'10086eb0-0.asm').read_text();assert t.index('call   DWORD PTR [eax+0x8]')<t.index('mov    DWORD PTR [eax+0x78],0x100f9ae0')<t.index('mov    BYTE PTR [esi+0x368],0x1')
t=(O/'10087370-0.asm').read_text();assert 'call   DWORD PTR [eax+0x8]'not in t and '0x264]'not in t
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==7 and [n['address'][2:]for n in notes]==e['primary']
for n in notes:
 assert n['subsystem']=='monsters'and n['summary_ru']in contract and all(d in contract for d in n['details_ru'])
 assert all((R/p).is_file()for p in n['evidence_paths'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards')

