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




assert e['primary']=='10013260 100c1700 100145a0 100132c0 100128f0 10013540 10014050 10012900'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2341
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));names=[]
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));a=z[0]+8;n=0
  while raw(a+n,1)!=b'\0':n+=1
  names.append(raw(a,n).decode());assert z[2]==0
 assert names[0]=='.?AV'+t['name']+'@@' and names[-1]=='.?AVCBaseEntity@@'
expected={0x20:0x10013260,0x1b4:0x100c1700,0x204:0x100145a0,0x22c:0x100132c0,0x230:0x100128f0,0x234:0x10013540,0x238:0x10014050,0x23c:0x10012900}
for off,a in expected.items():
 assert vt['CGenericMonster'][off]==a
 if off!=0x22c:assert vt['CBasePlayer'][off]==a
assert vt['CBasePlayer'][0x22c]==0x100ddc60
for a,bindings in e['concrete_primary_bindings'].items():
 assert bindings
 for x in bindings:assert struct.unpack('<I',raw(v(x['vtable'])+v(x['slot']),4))[0]==int(a,16)
for cls in vt:
 for off,a in [(0x7c,0x1000df10),(0x9c,0x10013590),(0x168,0x10013510)]:assert vt[cls][off]==a
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for cls,nm,off in [('ENTVARS','health',0x164),('ENTVARS','max_health',0x1b4),('ENTVARS','yaw_speed',0xb0),('ENTVARS','classname',0),('ENTVARS','spawnflags',0x1a4),('MONSTER','m_MonsterState',0x224),('MONSTER','m_Activity',0x214),('MONSTER','m_IdealActivity',0x218),('MONSTER','m_iScheduleIndex',0x234),('MONSTER','m_flMoveWaitFinished',0x210),('MONSTER','m_hEnemy',0x184)]:assert v(fields[cls][nm]['offset'])==off
assert raw(0x10013260,18)==bytes.fromhex('8b4104d98064010000d8b0b4010000c20400')
for a in [0x100145a0,0x100132c0,0x100128f0,0x10013540,0x10014050]:assert raw(a,3)==bytes.fromhex('c20000')
assert raw(0x10012900,3)==bytes.fromhex('c20400')
assert raw(0x1000df10,3)==bytes.fromhex('33c0c3')
anchors={0x100c172a:'83f808',0x100c172d:'7317',0x100c1751:'8b9614020000',0x100c17b3:'ffb634020000',0x100c17b9:'ff30',0x100c17ed:'8d8e84010000',0x100c17f8:'8b4804',0x100c185a:'0f2fc1',0x100c185d:'7621',0x100c185f:'f30f5cc1',0x100c1866:'0f5ac0',0x100c1869:'f20f110424',0x100c1884:'ff9068010000',0x100c188a:'398618020000',0x100c18a6:'ff507c',0x100c18b0:'8d8f68030000',0x100c18df:'8d8f68030000',0x100c18eb:'3bc7',0x100c191f:'f30f108064010000',0x100c192a:'f20f110424',0x100c1932:'f30f1080b0000000',0x100c193d:'f20f110424',0x100c1955:'f680a401000010',0x100c1972:'f780a401000000010000',0x100c199f:'c3'}
for a,x in anchors.items():q=bytes.fromhex(x);assert raw(a,len(q))==q,hex(a)
# Callback/helper sites and exact destinations independently relative-decoded.
for a,t in [(0x100c17aa,0x1000afe0),(0x100c17e4,0x10017780),(0x100c17f3,0x100177a0),(0x100c18b6,0x10017780),(0x100c18e5,0x10017790)]:assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==t
st=e['state_names'];assert len(st['entries'])==8
assert [x['text']for x in st['entries']]==['None','Idle','Combat','Alert','Hunt','Prone','Scripted','Dead']
for i,r in enumerate(st['entries']):
 ptr=struct.unpack('<I',raw(v(st['address'])+4*i,4))[0];assert ptr==v(r['address']) and raw(ptr,len(r['text'])+1)==r['text'].encode()+b'\0'
at=e['activity_names'];assert len(at['entries'])==77
for i,r in enumerate(at['entries']):
 ident,nm=struct.unpack('<2I',raw(v(at['address'])+8*i,8));assert(ident,nm)==(r['id'],v(r['name_address']))
 if i<76:assert ident==i+1 and raw(nm,len(r['text'])+1)==r['text'].encode()+b'\0'
 else:assert(ident,nm,r['text'])==(0,0,None)
formats={0x101d5124:'%s: ',0x101d512c:'State: %s, ',0x101d5138:'Activity %s, ',0x101d5148:'Unknown',0x101d5150:'Schedule %s, ',0x101d5160:'Task %d (#%d), ',0x101d5170:'No Schedule, ',0x101d5180:'\nEnemy is %s',0x101d5190:'No enemy',0x101d519c:' Moving ',0x101d51a8:': Stopped for %.2f. ',0x101d51c0:': In stopped anim. ',0x101d51d4:'not ',0x101d51dc:'In Squad, ',0x101d51e8:'Leader.',0x101d51f0:'Yaw speed:%3.1f,Health: %3.1f\n',0x101d5210:' PRISONER! ',0x101d521c:' Pre-Disaster! ',0x101a84c8:'\n'}
assert len(e['explicit_strings'])==19
for a,t in formats.items():assert raw(a,len(t)+1)==t.encode()+b'\0'
assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==0x1022303c)=='pfnAlertMessage'
# Independent repeat of exact instruction-aligned static direct-call scan.
import subprocess
s=subprocess.check_output([e['objdump'],'-d','-M','intel','-j','.text',e['binary']],text=True);matches=[]
for line in s.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in e['primary']:
  q=bytes.fromhex(m[2]);a=int(m[1],16)
  if len(q)==5 and q[0]in(0xe8,0xe9):
   assert raw(a,5)==q and a+5+struct.unpack('<i',q[1:])[0]==int(m[4],16)
   matches.append(dict(address=hex(a),target='0x'+m[4],mnemonic=m[3],bytes_hex=q.hex()))
assert matches==e['direct_edge_scan']['matches']==[] and not e['exports']
c=(O/'contract.md').read_text(encoding='utf8');notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==8 and {n['address'][2:]for n in notes}==set(e['primary'])
for n in notes:
 assert n['summary_ru']in c and all(d in c for d in n['details_ru'])
 assert n['subsystem']=='monsters' and all((R/p).is_file()for p in n['evidence_paths'])
for q in re.findall(r'\]\(([^)]+)\)',c):assert (O/q).exists(),q
assert 'RET4' in c and 'RET0' in c and 'unordered/NaN' in c and 'support' in c and '76' in c
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(notes),'cards',len(at['entries']),'activity rows')
