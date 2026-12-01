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
for f in e['explicit_strings']:assert raw(v(f['address']),len(f['text_latin1'])+1)==f['text_latin1'].encode('latin1')+b'\0'

assert e['primary']=='100127c0 10013c40 10013fb0 10013fe0 10014060 100147f0 10014870 10014a60 100151d0 10015c00 10015cc0 10015e30 10015ee0 100164b0 100167b0'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2104
assert [r['entry'][2:]for r in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in r['block']for r in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for r in refs:
  t=(R/r['path']).read_text(encoding='utf8');assert h((R/r['path']).read_bytes())==r['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==r['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];typ=struct.unpack('<5I',raw(col,20))[3];name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(typ+8,len(name))==name
assert len(e['vtables'])==1 and e['vtables'][0]['name']=='CMomentaryRotButton'
for off,target in {4:0x10017110,8:0x1000e1f0,0xc:0x100171b0,0x10:0x1000d3b0,0x2c:0x100151d0,0x30:0x1000df90,0x34:0x10013c40,0x38:0x10014a60,0x3c:0x100147f0,0x40:0x10013fb0,0xd0:0x1000db80,0xe8:0x100164b0}.items():assert struct.unpack('<I',raw(0x101a5a6c+off,4))[0]==target
expected=[('m_lastUsed','0x180',10),('m_direction','0x184',10),('m_returnSpeed','0x188',0),('m_start','0x18c',7),('m_end','0x198',7),('m_sounds','0x1a4',10)]
f=next(t['fields']for t in e['save_tables']if t['name']=='MOMENTARY_BUTTON');assert [(x['name'],x['offset'],x['type_id'])for x in f]==expected and all(x['count']==1 and x['flags']==0 for x in f)
for cls,off,name in [('ENTVARS','0xac','ideal_yaw'),('ENTVARS','0x5c','avelocity'),('ENTVARS','0x100','ltime'),('BASE','0x58','m_fNextThink'),('BASE','0x5c','m_fPevNextThink'),('DELAY','0xe4','m_hActivator'),('TOGGLE','0x108','m_flMoveDistance'),('TOGGLE','0x17c','m_sMaster')]:assert any(f['offset']==off and f['name']==name for t in e['save_tables']if t['name']==cls for f in t['fields'])
for slot,name in [(70,'pfnEntOffsetOfPEntity'),(71,'pfnIndexOfEdict')]:assert e['api_binding']['slots'][slot]['name']==name
assert e['api_binding']['slots'][70]['address']=='0x10223060'
anchors={0x100127f2:'68a8010000',0x10012808:'c7006c5a1a10',0x10012814:'33c0897004',0x10013c89:'d99b88010000',0x10013cd8:'8983a4010000',0x10013fca:'83f0ff83e001c1e004',0x10014025:'c7467870480110',0x10014036:'c78684010000ffffffff',0x1001535a:'c7878001000000000000',0x10015211:'0f2fcb766f',0x10015c42:'ff1560302210',0x10015cdf:'f7d8',0x10015cea:'c7868001000001000000',0x10015db3:'0f2fc1760c',0x10015dc4:'0f5ac1',0x10015dc7:'f20f5805f81d1a10',0x10015dcf:'660f5ac0',0x10015e20:'c74678e03f0110',0x10015e7a:'c7467800000000',0x10015f21:'6a025757',0x10015f25:'ff92e8000000',0x100164fb:'f30f1180ac000000',0x10016595:'c21000',0x10015f52:'c20400',0x10015cb6:'c20800'}
for a,q in anchors.items():
 q=bytes.fromhex(q);assert raw(a,len(q))==q,(hex(a),raw(a,len(q)).hex(),q.hex())
for a,d in [(0x10013c81,0x1016f5ec),(0x10013cd0,0x1016b55e),(0x10013d24,0x1011a6c0),(0x10013d3d,0x10102480),(0x10014093,0x100fc9f0),(0x100147f9,0x10102890),(0x10014817,0x10117010),(0x10014a6b,0x10102b20),(0x10014aa4,0x1011adc0),(0x10014ab4,0x1011adc0),(0x1001488b,0x10101dc0),(0x100148b2,0x10015c00),(0x100148cd,0x10015ee0),(0x100151dd,0x10101e00),(0x1001530e,0x10119fe0),(0x10015c26,0x101184e0),(0x10015c9e,0x10015cc0),(0x10015ca8,0x10015e30),(0x10015d99,0x10014060),(0x10015e75,0x10017ad0),(0x10015f04,0x10118590),(0x100164b9,0x10102320),(0x10016513,0x10015c00),(0x1001658b,0x10015ee0)]:assert raw(a,1)==b'\xe8'and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
assert raw(0x100167b0,1)==b'\xe9'and 0x100167b5+struct.unpack('<i',raw(0x100167b1,4))[0]==0x100127c0
assert [(f['name'],f['entry'])for f in e['exports']]==[('?Off@CMomentaryRotButton@@QAEXXZ','0x10013fe0'),('?Return@CMomentaryRotButton@@QAEXXZ','0x10014870'),('momentary_rot_button','0x100167b0')]
assert struct.unpack('<I',raw(0x101a13e0,4))[0]==0x80000000
assert struct.unpack('<d',raw(0x101a1df8,8))[0]==0.1
assert raw(0x101e54c8,7)==b'target\0'
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];c=(O/'contract.md').read_text(encoding='utf8')
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary'])and len(notes)==15
for n in notes:
 assert n['subsystem']=='entity-core'and all(x in c for x in n['details_ru'])
 for path in n['evidence_paths']:assert (R/path).is_file()
assert not any('bad)' in (R/r['path']).read_text()for r in e['ranges'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards')
