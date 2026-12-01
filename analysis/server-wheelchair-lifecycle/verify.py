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
for r in e['source_c']+e['ranges']+e['support_documents']+[e['index'],e['api_binding']['header'],e['const_header'],e['usermessage_registry'],e['baseline_report']]:assert h((R/r['path']).read_bytes())==r['sha256']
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
assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==0x10223060)=='pfnEntOffsetOfPEntity'
assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==0x10223064)=='pfnIndexOfEdict'
for f in e['explicit_strings']:assert raw(v(f['address']),len(f['text_latin1'])+1)==f['text_latin1'].encode('latin1')+b'\0'


assert e['primary']=='10018800 100876a0 10086c90 10086ae0 10086b50 10086b10 100861e0'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2202
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));names=[]
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));a=z[0]+8;n=0
  while raw(a+n,1)!=b'\0':n+=1
  names.append(raw(a,n).decode());assert z[2]==0
 assert names==['.?AVCWheelchair@@','.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for off,entry in [(0x2c,0x10086c90),(0x30,0x10086ae0),(0x38,0x10086b50),(0x3c,0x10086b10),(0x50,0x100861e0),(0x13c,0x100c0200),(0xd0,0x1000db80)]:assert vt['CWheelchair'][off]==entry
assert len(vt['CWheelchair'])==145
for off,nm in [(0x8,'origin'),(0x5c,'avelocity'),(0x74,'v_angle'),(0x108,'movetype'),(0x10c,'solid'),(0x11c,'gravity'),(0x120,'friction'),(0x164,'health'),(0x1b4,'max_health'),(0x1d0,'targetname')]:
 assert any(v(f['offset'])==off and f['name']==nm for t in e['save_tables']if t['name']=='ENTVARS'for f in t['fields'])
fields=next(t['fields']for t in e['save_tables']if t['name']=='WHEELCHAIR')
assert [(f['type_id'],f['name'],v(f['offset']),f['count'],f['flags'])for f in fields]==[(15,'wheelchairtime1',0x36c,1,0),(15,'wheelchairtime2',0x370,1,0),(15,'wheelchairtime3',0x374,1,0),(15,'wheelchairtime4',0x378,1,0),(12,'m_bDead',0x368,1,0)]
assert e['serializer_sizes']['sizes']==list(struct.unpack('<18I',raw(0x1021b140,72))) and e['serializer_sizes']['sizes'][12]==e['serializer_sizes']['sizes'][15]==4
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
for addr,name in [(0x10222f9c,'pfnCreateEntity'),(0x10223044,'pfnPvAllocEntPrivateData'),(0x10222fb8,'pfnSetOrigin'),(0x10222f50,'pfnSetModel'),(0x10222f5c,'pfnSetSize'),(0x10222fc4,'pfnTraceLine')]:assert apis[addr]==name
assert e['exports']==[dict(name='wheelchair',entry='0x100876a0',ordinal=842,name_index=841)]
q=raw(0x100876a0,5);assert q[0]==0xe9 and 0x100876a5+struct.unpack('<i',q[1:])[0]==0x10018800
assert raw(0x101aa610,5)==b'idle\0' and struct.unpack('<f',raw(0x101afed4,4))[0]==1024.
anchors={0x10018832:'6888030000',0x10018848:'c700dc7f1a10',0x10018854:'33c0897004',0x10086dd1:'c7868000000040760810',0x10086ddb:'c7862402000000000000',0x10086de5:'c7860403000040030000',0x10086def:'c780640100000000c842',0x10086e01:'c7861c030000f7000000',0x100c0340:'c7868000000040070c10',0x100861e0:'8b8950030000b80b00000085c90f45c1c3'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),(hex(a),raw(a,len(bytes.fromhex(q))).hex(),q)
# The exact branchless classifier, callback-overwrite and source allocation path cannot silently drift.
assert {r['entry']:v(r['end_exclusive'])-v(r['start'])for r in e['ranges']if r['entry'][2:]in e['primary']}=={'0x10018800':92,'0x100876a0':5,'0x10086c90':384,'0x10086ae0':44,'0x10086b50':95,'0x10086b10':49,'0x100861e0':17}

import subprocess,shutil
scan=e['direct_edge_scan'];listing=subprocess.check_output([shutil.which('objdump'),*scan['command'][1:]],text=True);assert h(listing.encode())==scan['listing_sha256']
targets={v(a)for a in scan['targets']};found=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if not m:continue
 a=v(m[1]);q=bytes.fromhex(m[2]);target=v(m[4])
 if target in targets and len(q)==5 and q[0]in(0xe8,0xe9):
  assert raw(a,5)==q and(a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==target
  found.append(dict(address=hex(a),target=hex(target),mnemonic=m[3],bytes_hex=q.hex()))
assert found==scan['matches']
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==7
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
