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


assert e['primary']=='100865c0 10086e10 10086e60'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2218
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));names=[]
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));a=z[0]+8;n=0
  while raw(a+n,1)!=b'\0':n+=1
  names.append(raw(a,n).decode());assert z[2]==0
 expected=['.?AVCWheelchair@@','.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@'] if t['name']=='CWheelchair' else ['.?AV'+t['name']+'@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
 assert names==expected
for nm,spawn in [('CWheelchairExitSpot',0x10086e10),('CWheelchairHideSpot',0x10086e60)]:
 assert len(vt[nm])==71 and vt[nm][0x2c]==spawn and vt[nm][0xd0]==0x1000db80
assert vt['CWheelchair'][4]==0x10017110 and vt['CWheelchair'][8]==0x1000e1f0
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in [('classname',0),('origin',8),('avelocity',0x5c),('v_angle',0x74),('solid',0x10c),('effects',0x118)]:assert v(fields['ENTVARS'][nm]['offset'])==off
assert v(fields['BASE']['m_pfnThink']['offset'])==0x78
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x10222f88,'pfnFindEntityInSphere'),(0x10223060,'pfnEntOffsetOfPEntity'),(0x10222fb8,'pfnSetOrigin'),(0x10222f9c,'pfnCreateEntity'),(0x10223044,'pfnPvAllocEntPrivateData'),(0x10223000,'pfnMessageBegin'),(0x10223010,'pfnWriteShort'),(0x10223008,'pfnWriteByte')]:assert apis[a]==n
assert e['exports']==[dict(name='wheelchair_exit',entry='0x100876b0',ordinal=843,name_index=842),dict(name='wheelchair_hide_spot',entry='0x100876c0',ordinal=844,name_index=843)]
for src,dst in [(0x100876b0,0x10086120),(0x100876c0,0x10086180)]:
 q=raw(src,5);assert q[0]==0xe9 and src+5+struct.unpack('<i',q[1:])[0]==dst
assert raw(0x101be8c0,16)==b'wheelchair_exit\0'
assert e['exact_le32_data_refs']['targets']=={'0x100865c0':[],'0x10086e10':['0x101beb48'],'0x10086e60':['0x101bea28']}
assert not e['direct_edge_scan']['matches']
anchors={0x100865c9:'83be8403000000',0x100865d6:'83be7c03000000',0x100865eb:'c7042400009643',0x10086658:'8945f4',0x10086664:'89be7c030000',0x1008668c:'c7467800620810',0x10086693:'c704240000803f',0x1008669a:'ff5008',0x10086152:'68dc000000',0x10086168:'c7001ceb1b10',0x100861b2:'68dc000000',0x100861c8:'c700fce91b10',0x10086e26:'c7800c01000000000000',0x10086e33:'c7801801000080000000',0x10086e49:'660fd64174',0x10086e53:'89417c',0x10086e76:'c7800c01000000000000',0x10086e83:'c7801801000080000000',0x10086e99:'660fd64174',0x10086ea3:'89417c'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),(hex(a),raw(a,len(bytes.fromhex(q))).hex(),q)
assert {r['entry']:v(r['end_exclusive'])-v(r['start'])for r in e['ranges']if r['entry'][2:]in e['primary']}=={'0x100865c0':261,'0x10086e10':71,'0x10086e60':71}
for x in e['shared_vector_storage']:assert not x['raw_backed'] and x['section_delta']>x['raw_size']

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
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==3
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
