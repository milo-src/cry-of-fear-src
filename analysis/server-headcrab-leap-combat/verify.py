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




assert e['primary']=='100c2d10 100c3070 100c34b0 100c3290 100c2bf0 100c32e0 100c2cd0'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2368
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]))
 for d in ds:assert struct.unpack('<6I',raw(d,24))[2]==0
assert len(vt['CHeadCrab'])==148 and v(e['vtables'][0]['address'])==0x101d5644
for slot,target in {0x11c:0x100c2d10,0x170:0x100c2bf0,0x180:0x100c32e0,0x184:0x100c34b0,0x188:0x100c3290,0x18c:0x100c2cd0,0xd0:0x1000db80,0x50:0x100c2c50,0x244:0x100c2cc0,0x248:0x100c2d00,0x24c:0x100c2cf0}.items():assert vt['CHeadCrab'][slot]==target
fields={t['name']:{v(x['offset']):x for x in t['fields']}for t in e['save_tables']}
for cls,off,nm in [('ANIMATING',0xf8,'m_fSequenceFinished'),('MONSTER',0x180,'m_afConditions'),('MONSTER',0x184,'m_hEnemy'),('MONSTER',0x214,'m_Activity'),('MONSTER',0x218,'m_IdealActivity'),('MONSTER',0x22c,'m_iTaskStatus'),('MONSTER',0x308,'m_flNextAttack'),('ENTVARS',0x170,'takedamage'),('ENTVARS',0x178,'view_ofs'),('ENTVARS',0x20,'velocity'),('ENTVARS',0x50,'angles')]:assert fields[cls][off]['name']==nm,(cls,hex(off),fields[cls][off])
for r in e['constants']:assert struct.unpack('<'+r['format'],raw(v(r['address']),struct.calcsize(r['format'])))[0]==r['value']
assert struct.unpack('<d',raw(0x101a1e50,8))[0]==0.65
assert struct.unpack('<f',struct.pack('<f',0.65))[0]<struct.unpack('<d',raw(0x101a1e50,8))[0]
assert struct.unpack('<f',raw(0x101a9724,4))[0]==5.0
assert [(x['name'],x['entry'],x['ordinal'])for x in e['exports']]==[('?LeapTouch@CHeadCrab@@QAEXPAVCBaseEntity@@@Z','0x100c3070',165),('monster_ruben','0x100c3560',697)]
for r in e['schedules']:
 assert struct.unpack('<I',raw(v(r['pointer_address']),4))[0]==v(r['address'])
 a,n,c,sm,nm=struct.unpack('<5I',raw(v(r['address']),20));assert(a,n,c,sm,nm)==(v(r['task_address']),len(r['tasks']),v(r['conditions']),v(r['sound_mask']),v(r['name_address']))
 assert raw(nm,len(r['name'])+1)==r['name'].encode()+b'\0'
 for i,t in enumerate(r['tasks']):assert v(t['address'])==a+8*i and raw(a+8*i,8)==bytes.fromhex(t['bytes_hex']) and struct.unpack('<If',raw(a+8*i,8))==(v(t['id']),t['parameter'])
assert [r['name']for r in e['schedules']]==['HCRangeAttack1','HCRAFast']
assert [(t['id'],t['parameter'])for t in e['schedules'][0]['tasks']]==[('0x57',0),('0x1e',0),('0x24',0),('0x3b',1),('0x1e',0),('0x55',.5)]
assert [(t['id'],t['parameter'],t['bytes_hex'])for t in e['schedules'][1]['tasks']]==[(t['id'],t['parameter'],t['bytes_hex'])for t in e['schedules'][0]['tasks'][:4]]
assert all((r['conditions'],r['sound_mask'])==('0x21','0x0')for r in e['schedules'])
for r in e['sounds']:
 for i,s in enumerate(r['names']):
  a=struct.unpack('<I',raw(v(r['address'])+4*i,4))[0];assert raw(a,len(s)+1)==s.encode()+b'\0'
assert next(r['names']for r in e['sounds']if r['label']=='attack')==['headcrab/hc_attack1.wav','headcrab/hc_attack2.wav','headcrab/hc_attack3.wav']
assert next(r['names']for r in e['sounds']if r['label']=='bite')==['headcrab/hc_headbite.wav']
anchors={
 0x100c2dbd:'f3 0f 5f 40 0c',0x100c2e07:'f3 0f 5f c8',
 0x100c2e11:'f3 0f 58 c0 f3 0f 59 c8 0f 5a c1',
 0x100c2e1f:'66 0f 2e c8 77 06 f2 0f 51 c0',
 0x100c2e67:'f3 0f 5e 44 24 18',0x100c2e80:'f2 0f 5e c8',
 0x100c2ec4:'f3 0f 58 c8',0x100c2ecf:'f3 0f 58 c8',
 0x100c2eee:'0f 2f 05 c0 58 1d 10 76 7f',0x100c2f03:'f2 0f 5e c8',
 0x100c2f49:'f3 0f 10 48 3c',0x100c2f58:'f3 0f 10 48 2c',0x100c2f67:'f3 0f 10 48 28',
 0x100c2f76:'6a 02 6a 00 ff 15 b0 30 22 10',0x100c2ffe:'f3 0f 11 87 08 03 00 00',
 0x100c3085:'0f 2e 05 70 13 1a 10 9f f6 c4 44 0f 8b 9a 00 00 00',
 0x100c30e9:'6a 00 6a 00 ff 15 b0 30 22 10',
 0x100c3118:'6a 04 ff d0 51 8b 4d 08 d9 1c 24 56 56 ff 57 64',
 0x100c3128:'c7 43 7c 00 00 00 00',
 0x100c34b9:'c7 87 2c 02 00 00 01 00 00 00',0x100c3511:'c7 87 18 02 00 00 1c 00 00 00 c7 47 7c 70 30 0c 10',
 0x100c3298:'83 c0 dc 83 f8 01 77 34',0x100c32bf:'c7 41 7c 00 00 00 00 c7 81 18 02 00 00 01 00 00 00',
 0x100c2c0a:'0f 2f 45 0c 72 1b',0x100c2c15:'0f 5a c0 66 0f 2f 05 50 1e 1a 10 72 09',
 0x100c2ce4:'b8 0c 77 21 10',0x100c2b28:'c7 00 44 56 1d 10',
 0x100c2cf0:'d9 e8 c3',0x100c2d00:'b8 64 00 00 00 c3',0x1000db80:'33 c0 c3',
}
for a,x in anchors.items():q=bytes.fromhex(x);assert raw(a,len(q))==q,hex(a)
for a,t in [(0x100c2d2b,0x100bf310),(0x100c2d83,0x10119fe0),(0x100c2d8f,0x10119320),(0x100c2da2-5,0x10017780),(0x100c34c9,0x1000bc60),(0x100c32d8,0x1000b2f0),(0x100c32f0,0x1008cd80),(0x100c32fe,0x1008cd60),(0x100c2cdf,0x1008ca70),(0x100c3560,0x100c2ae0)]:assert raw(a,1)in(b'\xe8',b'\xe9') and a+5+struct.unpack('<i',raw(a+1,4))[0]==t,hex(a)
for address,name in [(0x10222f94,'pfnMakeVectors'),(0x10222fb8,'pfnSetOrigin'),(0x10222fbc,'pfnEmitSound'),(0x102230b0,'pfnRandomLong')]:assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==address)==name
for a,size,ret in [('100c2d10',767,'c20400'),('100c3070',198,'c20400'),('100c34b0',120,'c20400'),('100c2bf0',65,'c20800'),('100c32e0',40,'c20400'),('100c2cd0',29,'c20400')]:
 r=next(r for r in e['ranges']if r['entry']=='0x'+a);assert v(r['end_exclusive'])-v(r['start'])==size and raw(v(r['end_exclusive'])-3,3).hex()==ret
# Repeat the instruction-aligned static E8/E9 scan independently.
import subprocess
s=subprocess.check_output([e['objdump'],'-d','-M','intel','-j','.text',e['binary']],text=True);matches=[]
for line in s.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in e['primary']:
  q=bytes.fromhex(m[2]);a=int(m[1],16)
  if len(q)==5 and q[0]in(0xe8,0xe9):
   assert raw(a,5)==q and a+5+struct.unpack('<i',q[1:])[0]==int(m[4],16)
   matches.append(dict(address=hex(a),target='0x'+m[4],mnemonic=m[3],bytes_hex=q.hex()))
assert matches==e['direct_edge_scan']['matches']==[]
c=(O/'contract.md').read_text(encoding='utf8');notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==7 and [n['address'][2:]for n in notes]==e['primary']
for n in notes:
 assert n['summary_ru']in c and all(d in c for d in n['details_ru'])
 assert n['subsystem']=='monsters' and all((R/p).is_file()for p in n['evidence_paths'])
for q in re.findall(r'\]\(([^)]+)\)',c):assert (O/q).exists(),q
assert all(q in c for q in ['MAXSS','0.65','unordered/NaN','support','7 cdecl','up.z','1017bcbb','10222ed8'])
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(notes),'cards',sum(len(t['tasks'])for t in e['schedules']),'tasks')
