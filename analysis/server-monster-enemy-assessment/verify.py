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

assert e['primary']=='100bd100 100bda50 10013ef0 10013550'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2131
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));assert ch[2]>0
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));assert raw(z[0]+8,4)==b'.?AV'
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for cls in ['CGenericMonster','CBasePlayer','CSquadMonster']:
 for off,entry in [(0x78,0x10013ef0),(0x114,0x100882c0),(0x154,0x100880a0),(0x1d4,0x100bda50)]:assert vt[cls][off]==entry
assert vt['CGenericMonster'][0x1b8]==vt['CBasePlayer'][0x1b8]==0x100bd100 and vt['CSquadMonster'][0x1b8]==0x10100c20
assert vt['CGenericMonster'][0xbc]==vt['CSquadMonster'][0xbc]==0x10013550 and vt['CBasePlayer'][0xbc]==0x10013560
assert vt['CGenericMonster'][0x228]==vt['CSquadMonster'][0x228]==0x100beef0 and vt['CBasePlayer'][0x228]==0x100e01e0
fields=next(t['fields']for t in e['save_tables']if t['name']=='MONSTER')
for off,nm in [(0x180,'m_afConditions'),(0x184,'m_hEnemy'),(0x2f4,'m_vecEnemyLKP'),(0x304,'m_afCapability'),(0x328,'m_flDistTooFar'),(0x338,'m_HackedGunPos')]:assert any(v(f['offset'])==off and f['name']==nm for f in fields)
fields=next(t['fields']for t in e['save_tables']if t['name']=='ENTVARS')
for off,nm in [(0x8,'origin'),(0x20,'velocity'),(0xf4,'size'),(0x174,'deadflag')]:assert any(v(f['offset'])==off and f['name']==nm for f in fields)
for addr,value in [(0x101b1630,36.),(0x101a1390,1.),(0x101a1384,256.),(0x101a1f14,80.)]:assert struct.unpack('<f',raw(addr,4))[0]==value
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==0.5
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
assert apis[0x10222fc4]=='pfnTraceLine' and apis[0x102230b4]=='pfnRandomFloat'
anchors={0x100bd111:'c744241400000000',0x100bd11c:'81a780010000ffbff7ff',0x100bd140:'0f44d0',0x100bd15b:'0d00001000',0x100bd160:'83e0cf',0x100bd174:'f7870403000000000100',0x100bd19c:'ff9028020000',0x100bd208:'f6c444',0x100bd28c:'f20f590d481e1a10',0x100bd2d5:'0f2fc1',0x100bd2de:'774a',0x100bd31e:'f30f5d4c2420',0x100bd369:'57',0x100bd3cd:'c70424cdcc4cbd',0x100bd459:'0f2fc1',0x100bd45c:'7221',0x100bd499:'0f42c8',0x100bd4cf:'83bfb802000002',0x100bd4e2:'83fb08',0x100bd4f3:'817e0482000000',0x100bd558:'7716',0x100bd581:'c20400',0x10013ef0:'8bc1c3',0x10013553:'33c083b974010000020f95c0c3',0x100bda50:'8b8180010000a810740a84c07806b801000000c333c0c3'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),(hex(a),raw(a,len(bytes.fromhex(q))).hex())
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
assert found==scan['matches'] and len(found)==1 and found[0]['address']=='0x10100c33'
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==4
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
