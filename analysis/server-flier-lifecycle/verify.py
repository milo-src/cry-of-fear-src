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
for t in e['sound_tables']:
 ptr=list(struct.unpack('<'+'I'*len(t['pointers']),raw(v(t['address']),4*len(t['pointers']))));assert ptr==[v(x)for x in t['pointers']]
 for a,name in zip(ptr,t['strings']):assert raw(a,len(name)+1)==name.encode()+b'\0'
assert e['primary']=='10040330 10042550 10041ec0 10041910 10041a40 10041b90 10040770 10040e70 10040780 100418a0 10040390 10042320'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2131
assert [r['entry'][2:]for r in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in r['block']for r in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for r in refs:
  t=(R/r['path']).read_text(encoding='utf8');assert h((R/r['path']).read_bytes())==r['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==r['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];typ=struct.unpack('<5I',raw(col,20))[3];name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(typ+8,len(name))==name
assert len(e['vtables'])==1 and e['vtables'][0]['name']=='CFlier'
for off,a in {0x2c:0x10041ec0,0x30:0x10041910,0x38:0x10041b90,0x3c:0x10041a40,0x50:0x10040770,0x13c:0x100c0200,0x168:0x10013510,0x16c:0x10042320,0x1f4:0x10040e70,0x22c:0x10040780,0x230:0x10040390,0x238:0x100418a0}.items():assert struct.unpack('<I',raw(0x101afb7c+off,4))[0]==a
f=next(t['fields']for t in e['save_tables']if t['name']=='FLIER');assert f==[dict(type_id=15,name='m_flNextSpitTime',offset='0x3bc',count=1,flags=0)]
for cls,off,name,ty in [('ENTVARS','0x1d0','targetname',1),('ENTVARS','0x160','renderfx',10),('ENTVARS','0x164','health',0),('ENTVARS','0x178','view_ofs',7),('MONSTER','0x208','m_flFieldOfView',0),('MONSTER','0x218','m_IdealActivity',10),('MONSTER','0x224','m_MonsterState',10),('MONSTER','0x31c','m_bloodColor',10)]:assert any(f['offset']==off and f['name']==name and f['type_id']==ty for t in e['save_tables']if t['name']==cls for f in t['fields']),(cls,name)
anchors={0x10040362:'68c0030000',0x10040378:'c7007cfb1a10',0x10040384:'33c0897004',0x10040770:'b805000000c3',0x10040e70:'d905e01e1a10c3',0x10042323:'8b06ff9068010000',0x1004232b:'8986180200005ec3',0x10041ede:'ff5030',0x10041f43:'c7800c01000003000000',0x10041f50:'c7800801000005000000',0x10041f67:'c7861c030000f7000000',0x10041fa1:'c78608020000333333bf',0x10041fab:'c7862402000000000000',0x10041fb5:'c7806001000065000000',0x10041fc1:'ff903c010000',0x10041a54:'c20400',0x10041a6e:'c20400',0x10041bdc:'c20400',0x10041bec:'c20400',0x100418b0:'83f8027d4a',0x100407a5:'6a006a00',0x100403b5:'6a016a00',0x100418d7:'6a006a00'}
for a,q in anchors.items():
 q=bytes.fromhex(q);assert raw(a,len(q))==q,(hex(a),raw(a,len(q)).hex(),q.hex())
for a,d in [(0x10041a49,0x10101130),(0x10041a67,0x10117010),(0x10041b9b,0x10101170),(0x10041bd4,0x1011adc0),(0x10041be4,0x1011adc0),(0x10041f31,0x1011a030),(0x100407c5,0x100fc9f0),(0x100418f7,0x100fc9f0),(0x100403d5,0x100fc9f0)]:assert raw(a,1)==b'\xe8'and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
assert raw(0x10042550,1)==b'\xe9'and 0x10042555+struct.unpack('<i',raw(0x10042551,4))[0]==0x10040330
assert [(f['name'],f['entry'])for f in e['exports']]==[('monster_nerd','0x10042550')]
assert struct.unpack('<f',raw(0x101a1ee0,4))[0]==10.0
assert struct.unpack('<f',bytes.fromhex('333333bf'))[0]<-0.69
assert any(s[3]<=0x102267c8-base-s[2]<s[1]for s in sections)
for addr,name in [(0x10222f9c,'pfnCreateEntity'),(0x10223044,'pfnPvAllocEntPrivateData'),(0x10222f50,'pfnSetModel'),(0x10222f5c,'pfnSetSize'),(0x102230b0,'pfnRandomLong')]:assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==addr)==name
# Precache calls: first model +8 sounds +4 models +6 sounds, including duplicate attack1.
asm=(O/'10041910-0.asm').read_text();assert len(re.findall(r'call\s+0x10116990',asm))==5 and len(re.findall(r'call\s+0x10116a30',asm))==12
assert e['sound_tables'][0]['strings'][0]==e['sound_tables'][1]['strings'][0]
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];c=(O/'contract.md').read_text(encoding='utf8')
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary'])and len(notes)==12
for n in notes:
 assert n['subsystem']=='monsters'and all(x in c for x in n['details_ru'])
 for path in n['evidence_paths']:assert (R/path).is_file()
assert not any('bad)' in (R/r['path']).read_text()for r in e['ranges'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards')
