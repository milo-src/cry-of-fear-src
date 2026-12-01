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

assert e['primary']=='10040600 10040670 100406c0 100408d0 10040960 10041a90 10041bf0 10041cb0 10040e80'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2150
assert [r['entry'][2:]for r in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in r['block']for r in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for r in refs:
  t=(R/r['path']).read_text(encoding='utf8');assert h((R/r['path']).read_bytes())==r['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==r['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];typ=struct.unpack('<5I',raw(col,20))[3];name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(typ+8,len(name))==name
assert len(e['vtables'])==1 and e['vtables'][0]['name']=='CFlier'
for off,a in {0x9c:0x10013590,0x130:0x100bcdc0,0x150:0x10088180,0x170:0x100406c0,0x178:0x10040600,0x17c:0x10040670,0x180:0x10041bf0,0x188:0x10041a90,0x18c:0x10040960,0x190:0x100408d0,0x1c0:0x10041cb0,0x1ec:0x100c1400,0x234:0x10040e80}.items():assert struct.unpack('<I',raw(0x101afb7c+off,4))[0]==a
f=next(t['fields']for t in e['save_tables']if t['name']=='FLIER');assert f==[dict(type_id=15,name='m_flNextSpitTime',offset='0x3bc',count=1,flags=0)]
for cls,off,name,ty in [('ENTVARS','0xb0','yaw_speed',0),('MONSTER','0x184','m_hEnemy',4),('MONSTER','0x180','m_afConditions',10),('MONSTER','0x224','m_MonsterState',10)]:assert any(f['offset']==off and f['name']==name and f['type_id']==ty for t in e['save_tables']if t['name']==cls for f in t['fields']),(cls,name)
for a,f in [(0x101a9728,32),(0x101a1f04,64),(0x101afec0,96),(0x101afebc,48),(0x101ab92c,512),(0x101a1dd8,.5),(0x101a1384,256),(0x101afed8,2048),(0x101a9724,5),(0x101a1380,2)]:assert struct.unpack('<f',raw(a,4))[0]==f
assert struct.unpack('<I',raw(0x101a1f80,4))[0]==0x7fffffff
anchors={0x10040622:'773f',0x10040630:'7231',0x10040660:'c20800',0x1004068a:'7224',0x10040697:'7617',0x100406a5:'7209',0x100406ad:'c20800',0x100406de:'0f8381000000',0x100406f0:'7673',0x100406f9:'766a',0x10040706:'725d',0x10040718:'724b',0x10040748:'c20800',0x100408fe:'ff9250010000',0x10040942:'ff90c0010000',0x1004094c:'6a05ff908c010000',0x10041aff:'f30f2c80b0000000',0x10041b10:'ddd8',0x10041b1e:'c20400',0x10041c15:'c20400',0x10041cbb:'f7d81bc083e08805b4000000',0x10040ea5:'6a006a00'}
for a,q in anchors.items():
 q=bytes.fromhex(q);assert raw(a,len(q))==q,(hex(a),raw(a,len(q)).hex(),q.hex())
for a,d in [(0x1004063a,0x10017780),(0x10040645,0x100177a0),(0x10040939,0x100c00f0),(0x100409ab,0x10017780),(0x100409ba,0x100177a0),(0x100409ec,0x1008ca70),(0x10041aa6,0x10017780),(0x10041ab5,0x100177a0),(0x10041ae9,0x100c00f0),(0x10041b15,0x1000b2f0),(0x10041c00,0x1008cd80),(0x10041c0e,0x1008cd60),(0x10040ec5,0x100fc9f0)]:assert raw(a,1)==b'\xe8'and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
for a in [0x100408ec,0x10040959]:assert raw(a,1)==b'\xe9'and a+5+struct.unpack('<i',raw(a+1,4))[0]==0x1000abf0
jt=list(struct.unpack('<5I',raw(0x100409f8,20)));mp=list(raw(0x10040a0c,30));assert jt==[0x10040981,0x1004098d,0x10040999,0x100409a5,0x100409e9]
for i in range(30):assert jt[mp[i]]=={0xc:0x10040981,0x16:0x1004098d,0x17:0x10040999,0x29:0x100409a5}.get(i+12,0x100409e9)
assert e['schedule_pointer_table']==['0x10212314','0x102123a0','0x102123ec']
assert list(struct.unpack('<3I',raw(0x102122e8,12)))==[v(x)for x in e['schedule_pointer_table']]
for t in e['schedules']:
 ta,n,im,sm,nm=struct.unpack('<5I',raw(v(t['address']),20));assert(ta,n,im,sm,nm)==(v(t['task_address']),t['count'],v(t['interrupt_mask']),v(t['sound_mask']),v(t['name_address']))
 assert raw(nm,len(t['name'])+1)==t['name'].encode()+b'\0'
 for i,f in enumerate(t['tasks']):assert struct.unpack('<iIf',raw(ta+i*8,8)+raw(ta+i*8+4,4))==(f['id'],v(f['data_bits']),f['data_float'])
assert [t['name']for t in e['schedules']]==['ControllerChaseEnemy','Controller Melee Attack1','Controller Melee Attack2']
assert [t['count']for t in e['schedules']]==[8,7,7]
assert e['exports']==[]
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];c=(O/'contract.md').read_text(encoding='utf8')
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary'])and len(notes)==9
for n in notes:
 assert n['subsystem']=='monsters'and all(x in c for x in n['details_ru'])
 for path in n['evidence_paths']:assert (R/path).is_file()
assert not any('bad)' in (R/r['path']).read_text()for r in e['ranges'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards; 3 schedules/22 tasks')
