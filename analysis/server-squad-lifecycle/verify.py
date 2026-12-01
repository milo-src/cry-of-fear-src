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

assert e['primary']=='10100c20 10100ca0 10100ce0 10100d30 10100da0 10101130 10101170 101011d0 100d2bf0 100d2c00 100d2c50'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2104
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));assert ch[2]>0
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));assert raw(z[0]+8,4)==b'.?AV'
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for cls in ['CSquadMonster','CFlier']:
 for off,entry in [(0x1b8,0x10100c20),(0x1cc,0x10100ca0),(0x1ac,0x10100ce0),(0x194,0x101011d0),(0xfc,0x1000d4a0)]:assert vt[cls][off]==entry
assert vt['CSquadMonster'][0x38]==0x10101170 and vt['CSquadMonster'][0x3c]==0x10101130 and vt['CSquadMonster'][0x18c]==0x10100d30
assert vt['CFlier'][0x38]==0x10041b90 and vt['CFlier'][0x3c]==0x10041a40 and vt['CFlier'][0x18c]!=0x10100d30
fields=next(t['fields']for t in e['save_tables']if t['name']=='SQUAD')
assert [(f['type_id'],f['name'],v(f['offset']),f['count'],f['flags'])for f in fields]==[(4,'m_hSquadLeader',0x368,1,0),(4,'m_hSquadMember',0x370,4,0),(12,'m_fEnemyEluded',0x398,1,0),(15,'m_flLastEnemySightTime',0x394,1,0),(10,'m_iMySlot',0x39c,1,0)]
fields=next(t['fields']for t in e['save_tables']if t['name']=='ENTVARS')
for off,nm in [(0x8,'origin'),(0xc4,'absmin'),(0xd0,'absmax'),(0xf4,'size'),(0x1d0,'targetname')]:assert any(v(f['offset'])==off and f['name']==nm for f in fields)
assert struct.unpack('<5I',raw(0x10213718,20))==(0x102136d8,8,0x33c00,0x20,0x101bf0b8)
assert raw(0x101bf0b8,len(b'tlChaseEnemyFailed\0'))==b'tlChaseEnemyFailed\0'
assert struct.unpack('<16I',raw(0x102136d8,64))==(87,0,1,0x3e4ccccd,71,0,20,0,92,0,90,0x40000000,32,0,1,0x3f800000)
assert e['schedule_record']['words']==['0x102136d8','0x8','0x33c00','0x20','0x101bf0b8']
assert struct.unpack('<d',raw(0x101a1e88,8))[0]==1.5 and struct.unpack('<f',raw(0x101a13d0,4))[0]==-1.0 and raw(0x101a1370,4)==b'\0'*4
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
for addr,name in [(0x10222f70,'pfnVecToAngles'),(0x10222f94,'pfnMakeVectors'),(0x10222f8c,'pfnFindClientInPVS'),(0x10223060,'pfnEntOffsetOfPEntity')]:assert apis[addr]==name
anchors={0x10100c87:'c20400',0x10100c94:'c20400',0x10100cb6:'c7042400000043',0x10100cf8:'f7868001000000000100',0x10100d29:'e9921afcff',0x10100d36:'83f80d',0x10100d44:'b818372110',0x10100da9:'837d0800',0x10100dcf:'c20400',0x10100e14:'ff92fc000000',0x10100e67:'83c040',0x10100e8d:'f20f5905881e1a10',0x10100f7c:'83c028',0x10101016:'ff158c2f2210',0x10101026:'ff1560302210',0x10101033:'81c688000000',0x10101080:'6a00e819fdffffc3',0x101011d0:'e9ab070000',0x100d2bf0:'c74110000000008bc1c3',0x100d2c37:'c7411001000000',0x100d2c53:'83791000',0x100d2c8c:'7209'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
assert e['exact_le32_data_refs']['targets']['0x10100da0']==[] and e['exact_le32_data_refs']['targets']['0x10101080']==[]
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
assert found==scan['matches'] and any(x['address']=='0x10101082' and x['target']=='0x10100da0' for x in found)
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==11
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
