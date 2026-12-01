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





assert e['primary']=='100c2ae0 100c2b40 100c2ba0 100c2bc0 100c2c40 100c2c50 100c2c60 100c2cc0 100c2cf0 100c2d00 100c3010 100c3140 100c31a0 100c3240 100c3310 100c33a0 100c3530 100c3560'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2400
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]))
 for d in ds:assert struct.unpack('<6I',raw(d,24))[2]==0
assert len(vt['CHeadCrab'])==148 and v(e['vtables'][0]['address'])==0x101d5644

for slot,target in {0x2c:0x100c33a0,0x30:0x100c31a0,0x50:0x100c2c50,0x64:0x100c3530,0xfc:0x100c2bc0,0x108:0x100c2ba0,0x174:0x100c2c40,0x1c0:0x100c3310,0x204:0x100c3240,0x22c:0x100c2c60,0x230:0x100c2b40,0x234:0x100c3010,0x238:0x100c3140,0x244:0x100c2cc0,0x248:0x100c2d00,0x24c:0x100c2cf0,0x13c:0x100c0200,0x200:0x100c2010}.items():assert vt['CHeadCrab'][slot]==target
fields={t['name']:{v(x['offset']):x for x in t['fields']}for t in e['save_tables']}
for cls,off,nm in [('MONSTER',0x214,'m_Activity'),('MONSTER',0x224,'m_MonsterState'),('MONSTER',0x208,'m_flFieldOfView'),('MONSTER',0x31c,'m_bloodColor'),('ENTVARS',0x118,'effects'),('ENTVARS',0x164,'health'),('ENTVARS',0x1b4,'max_health'),('ENTVARS',0x178,'view_ofs'),('ENTVARS',0x50,'angles'),('ENTVARS',0xb0,'yaw_speed'),('ENTVARS',0x10c,'solid'),('ENTVARS',0x108,'movetype'),('ENTVARS',0x110,'skin'),('ENTVARS',0x114,'body')]:assert fields[cls][off]['name']==nm,(cls,hex(off),fields[cls][off])
for r in e['constants']+e['extra_constants']:assert struct.unpack('<'+r['format'],raw(v(r['address']),struct.calcsize(r['format'])))[0]==r['value']
assert struct.unpack('<d',raw(0x101a1df8,8))[0]==0.1 and struct.unpack('<f',raw(0x101a5e1c,4))[0]==6.0
assert [(x['name'],x['entry'],x['ordinal'])for x in e['exports']]==[('monster_ruben','0x100c3560',697)]
for r in e['sounds']:
 for i,s in enumerate(r['names']):
  a=struct.unpack('<I',raw(v(r['address'])+4*i,4))[0];assert raw(a,len(s)+1)==s.encode()+b'\0'
assert [(r['label'],len(r['names']))for r in e['sounds']]==[('idle',3),('alert',1),('pain',3),('attack',3),('death',2),('bite',1)]
assert sum(len(r['names'])for r in e['sounds'])==13
model=e['model_name'];assert raw(v(model['address']),len(model['text'])+1)==model['text'].encode()+b'\0' and model['text']=='models/props/blandat/headcrab.mdl'
t=e['yaw_speed_switch'];remap=raw(v(t['remap_address']),28);targets=struct.unpack('<4I',raw(v(t['target_address']),16))
assert list(map(hex,targets))==t['targets']==['0x100c335a','0x100c332a','0x100c3342','0x100c335a']
for i,x in enumerate(t['cases']):assert x==dict(activity=i+1,index=remap[i],target=hex(targets[remap[i]])) and targets[remap[i]]==({3:0x100c332a,4:0x100c332a,15:0x100c3342,16:0x100c3342}.get(i+1,0x100c335a))
n=e['state2_name'];assert struct.unpack('<I',raw(v(n['pointer_address']),4))[0]==v(n['address']) and raw(v(n['address']),7)==b'Combat\0'
g=e['gravity_binding'];assert g['literal']=='sv_gravity' and raw(v(g['literal_address']),11)==b'sv_gravity\0'
assert raw(0x100ae136,21).hex()=='68c8d91c10ff151831221068d4d91c10a3d82e2210'
for a,x in {
0x100c2ba0:'558bec8b11ff7508ff92fc0000008b45085dc20800',
0x100c2bc9:'f30f104210f30f58051c5e1a108b4a0889088b4a0c894804f30f1140085dc20400',
0x100c2c40:'33c0c20800',0x100c2c50:'b808000000c3',0x100c2cc0:'d90524971a10c3',0x100c2cf0:'d9e8c3',0x100c2d00:'b864000000c3',
0x100c3536:'a90000100074050f57c0eb05f30f104510',
0x100c3559:'5dc21000',0x100c3249:'83be24020000027537',0x100c3275:'dd5df8660f2f45f8760a',
0x100c3283:'ff9034020000',0x100c3310:'8b81140200004883f81b773e',
0x100c2b12:'686803000051ff1544302210',0x100c2b28:'c70044561d10897004',0x100c2b34:'33c0897004',
0x100c33be:'ff5030',0x100c33cf:'ff15502f2210',
0x100c342a:'c7800c01000003000000',0x100c3437:'c7800801000004000000',
0x100c3444:'c7861c030000f7000000c7801801000000000000',
0x100c345b:'c7806401000000004842',0x100c346b:'660fd68178010000898180010000',
0x100c347e:'c780b00000000000a040',0x100c348a:'c786080200000000003fc7862402000000000000ff903c010000',
0x100c026d:'8b81640100008981b4010000',0x100c0308:'ff9000020000',
0x100c2038:'f30f7e45f4660fd681780100008b45fc898180010000',
0x101169a8:'ff15c430221083c40885c0742450ff15c830221056ff15482f2210',
0x1000f230:'558bec837d08007515c7450c24331a10c74508010000005dff253c3022105dc3',
}.items():assert raw(a,len(bytes.fromhex(x)))==bytes.fromhex(x),hex(a)
for a,t in [(0x100c3560,0x100c2ae0),(0x100c3554,0x1008bc50)]:assert raw(a,1)in(b'\xe8',b'\xe9') and a+5+struct.unpack('<i',raw(a+1,4))[0]==t
for address,name in [(0x10222f48,'pfnPrecacheModel'),(0x10222f4c,'pfnPrecacheSound'),(0x10222f50,'pfnSetModel'),(0x102230c4,'pfnLoadFileForMe'),(0x102230c8,'pfnFreeFile'),(0x102230b0,'pfnRandomLong'),(0x102230b4,'pfnRandomFloat'),(0x10223118,'pfnCVarGetPointer')]:assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==address)==name
sizes={'100c2ae0':92,'100c2b40':83,'100c2ba0':21,'100c2bc0':42,'100c2c40':5,'100c2c50':6,'100c2c60':83,'100c2cc0':7,'100c2cf0':3,'100c2d00':6,'100c3010':83,'100c3140':83,'100c31a0':160,'100c3240':78,'100c3310':98,'100c33a0':268,'100c3530':45,'100c3560':5}
for a,size in sizes.items():
 r=next(r for r in e['ranges']if r['entry']=='0x'+a);assert v(r['end_exclusive'])-v(r['start'])==size
 if a not in ['100c2ba0','100c2bc0','100c2c40','100c3530','100c3560']:assert raw(v(r['end_exclusive'])-1,1)==b'\xc3'
for a in ['100c2b40','100c2c60','100c3010','100c3140']:
 q=raw(int(a,16),83)
 assert bytes.fromhex('ff9048020000')in q and bytes.fromhex('8b804c020000ffd0')in q and bytes.fromhex('ff15b0302210')in q
for r in e['schedules']:
 assert struct.unpack('<I',raw(v(r['pointer_address']),4))[0]==v(r['address'])
 a,num,c,sm,nm=struct.unpack('<5I',raw(v(r['address']),20));assert(a,num,c,sm,nm)==(v(r['task_address']),len(r['tasks']),v(r['conditions']),v(r['sound_mask']),v(r['name_address']))
 assert raw(nm,len(r['name'])+1)==r['name'].encode()+b'\0'
 for i,t in enumerate(r['tasks']):assert v(t['address'])==a+8*i and raw(a+8*i,8)==bytes.fromhex(t['bytes_hex']) and struct.unpack('<If',raw(a+8*i,8))==(v(t['id']),t['parameter'])

import subprocess
s=subprocess.check_output([e['objdump'],'-d','-M','intel','-j','.text',e['binary']],text=True);matches=[]
for line in s.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in e['primary']:
  q=bytes.fromhex(m[2]);a=int(m[1],16)
  if len(q)==5 and q[0]in(0xe8,0xe9):
   assert raw(a,5)==q and a+5+struct.unpack('<i',q[1:])[0]==int(m[4],16)
   matches.append(dict(address=hex(a),target='0x'+m[4],mnemonic=m[3],bytes_hex=q.hex()))
assert matches==e['direct_edge_scan']['matches']
assert [(x['address'],x['target'])for x in matches]==[('0x100c3560','0x100c2ae0')]

c=(O/'contract.md').read_text(encoding='utf8');notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==18 and [n['address'][2:]for n in notes]==e['primary']
for n in notes:
 assert n['summary_ru']in c and all(d in c for d in n['details_ru'])
 assert n['subsystem']=='monsters' and all((R/p).is_file()for p in n['evidence_paths'])
for q in re.findall(r'\]\(([^)]+)\)',c):assert (O/q).exists(),q
assert all(q in c for q in ['RET8','RET16','ST0','FSTP QWORD','неинициализированные','sv_gravity','LoadFile','Combat'])
assert 'quarter attenuation'not in c
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(notes),'cards')
