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



assert e['primary']=='10089690 10089c80'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2231
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));names=[]
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));a=z[0]+8;n=0
  while raw(a+n,1)!=b'\0':n+=1
  names.append(raw(a,n).decode());assert z[2]==0
 assert names[0]=='.?AV'+t['name']+'@@'
 if t['name']!='CHalfLifeMultiplay':assert '.?AVCBaseMonster@@'in names and names[-1]=='.?AVCBaseEntity@@'
 else:assert names==['.?AVCHalfLifeMultiplay@@','.?AVCGameRules@@']
for nm in ['CGenericMonster','CBasePlayer','CBookSimon']:
 assert vt[nm][0x20c]==0x10089690 and vt[nm][0xfc]==0x1000d4a0
assert vt['CBookSimon'][0xbc]==0x10013550 and vt['CBasePlayer'][0xd0]==0x100135b0 and vt['CHalfLifeMultiplay'][0x20]==0x100c90b0
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in [('angles',0x50),('health',0x164),('max_health',0x1b4),('deadflag',0x174),('targetname',0x1d0),('body',0x114),('skin',0x110)]:assert v(fields['ENTVARS'][nm]['offset'])==off
for table,nm,off in [('BASE','m_bIsBoss',0xa),('MONSTER','m_Activity',0x214),('MONSTER','m_IdealActivity',0x218),('MONSTER','m_LastHitGroup',0x21c),('PLAYER','m_bBossHealthBar',0x5f4),('PLAYER','m_sBossBarEmpty',0x5f8),('PLAYER','m_sBossBarFull',0x5fc),('PLAYER','m_iBossMaxHealth',0x600),('PLAYER','m_iBossCurrentHealth',0x604),('PLAYER','m_sBossName',0x608)]:assert v(fields[table][nm]['offset'])==off
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x10223068,'pfnPEntityOfEntIndex'),(0x10223060,'pfnEntOffsetOfPEntity'),(0x10222fd0,'pfnTraceHull'),(0x10223000,'pfnMessageBegin'),(0x10223008,'pfnWriteByte'),(0x10223010,'pfnWriteShort'),(0x10223020,'pfnWriteString')]:assert apis[a]==n
assert e['exports']==[]
assert struct.unpack('<8I',raw(0x10089d0c,32))==tuple(map(v,e['flinch_jump_table']['targets']))
assert list(raw(0x10089d2c,19))==e['flinch_jump_table']['hitgroups1to19']==[0,7,1,2,3,4,5,6,6,2,2,3,3,4,4,5,5,2,3]
for a,val in [(0x101a1378,.3),(0x101bef60,-.3)]:assert struct.unpack('<d',raw(a,8))[0]==val
for a,val in [(0x101a1390,1.),(0x101a13d0,-1.),(0x101a1f04,64.)]:assert struct.unpack('<f',raw(a,4))[0]==val
anchors={0x1008969f:'83b87401000000',0x100896a8:'8b8318020000',0x100896bf:'c6430a00',0x10089782:'0f48c1',0x10089894:'807e0a00',0x100899e4:'ff90fc000000',0x10089a60:'8b831c020000',0x10089a66:'f30f5cc8',0x10089b10:'0f43f0',0x10089be3:'6a036a00',0x10089bfc:'0f2e0590131a10',0x10089c03:'9ff6c4447b05',0x10089c5e:'83bf1401000000',0x10089c65:'b815000000',0x10089c9a:'83f8127738',0x10089d02:'b83b000000'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),(hex(a),q)
for a,d in [(0x10089ad3,0x1000e950),(0x10089b16,0x1000e950),(0x10089cdf,0x1000e950),(0x10089ced,0x1000e950),(0x10089bef,0x1011a7e0),(0x10089a05,0x10119320),(0x10089c8b,0x10119320)]:
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==d
assert {r['entry']:v(r['end_exclusive'])-v(r['start'])for r in e['ranges']if r['entry'][2:]in e['primary']}=={'0x10089690':1510,'0x10089c80':137}
for x in e['mutable_attack_direction']:assert not x['raw_backed'] and x['section_delta']>x['raw_size']
assert [(x['address'],x['target'])for x in e['direct_edge_scan']['matches']]==[('0x1000cbfd','0x10089c80'),('0x1000cc0d','0x10089c80')]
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
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==2
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
