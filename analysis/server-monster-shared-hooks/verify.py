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




assert e['primary']=='10012910 10012920 10013280 10013290 100132b0 10013480 10013510 10013590 10014b20 1008cd60 100b0690 100bc790 100bc7b0 100bda10 100bda40 100c1f20 100c23b0'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2305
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
expected={0x70:0x10012910,0x108:0x10012920,0x19c:0x10013280,0x1d8:0x10013290,0x1d0:0x100132b0,0x1cc:0x10013480,0x168:0x10013510,0x9c:0x10013590,0x194:0x10014b20,0x180:0x1008cd60,0x214:0x100b0690,0x1f8:0x100bc790,0x1fc:0x100bc7b0,0xf8:0x100bda10,0x1e4:0x100bda40,0x1a8:0x100c1f20,0x12c:0x100c23b0}
for k,a in expected.items():assert vt['CGenericMonster'][k]==a
for a,bindings in e['concrete_primary_bindings'].items():
 assert bindings
 for x in bindings:assert struct.unpack('<I',raw(v(x['vtable'])+v(x['slot']),4))[0]==int(a,16)
for off,a in [(0xbc,0x10013550),(0xfc,0x1000d4a0),(0x100,0x1000d5f0),(0x18c,0x1008ca70)]:assert vt['CGenericMonster'][off]==a
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for cls,nm,off in [('ENTVARS','owner',0x19c),('ENTVARS','flags',0x1a8),('ENTVARS','spawnflags',0x1a4),('ENTVARS','deadflag',0x174),('ENTVARS','velocity',0x20),('ENTVARS','movetype',0x108),('ENTVARS','view_ofs',0x178),('ENTVARS','absmin',0xc4),('ENTVARS','absmax',0xd0),('MONSTER','m_IdealMonsterState',0x228),('MONSTER','m_bloodColor',0x31c),('MONSTER','m_failSchedule',0x320),('MONSTER','m_vecMoveGoal',0x2c4),('GENERIC','m_iszGibModel',0x374)]:assert v(fields[cls][nm]['offset'])==off
assert fields['GENERIC']['m_iszGibModel']['type_id']==1
assert not any(v(x['offset'])==0x2b8 for x in fields['MONSTER'].values())
anchors={0x10012910:'8b811c030000c3',0x100b0690:'8b8174030000c3',0x10013290:'c20000',0x10014b20:'c20000',0x100132b0:'d905205e1a10c3',0x10013480:'b801000000c20400',0x10013510:'b801000000c3',0x10013590:'33c03981b80200000f95c0c3',0x100bda40:'33c0c3',0x10013280:'8b01ff90bc000000c20400',0x100129c2:'c20800',0x100bc7aa:'c20400',0x1008cd71:'005dc20400'}
# Main wrapper body length and exact pop differ from constant stubs.
anchors.pop(0x1008cd71)
for a,x in anchors.items():q=bytes.fromhex(x);assert raw(a,len(q))==q,(hex(a),x)
assert raw(0x101a5e20,4)==struct.pack('<f',784.0) and raw(0x101a1dd8,4)==struct.pack('<f',.5)
assert raw(0x101a1e18,8)==struct.pack('<d',.25)
assert raw(0x101a4068,16)==b'common/null.wav\0'
# Midpoint callback order, no fifth/imagined argument and exact scalar operand ordering.
a=(O/'10012920-0.asm').read_text();assert a.index('[eax+0x100]')<a.index('[eax+0xfc]')<a.index('addss  xmm0,xmm2');assert '[ebp+0xc]'not in a
for loc,x in [(0x10012981,'f30f58c2'),(0x1001298e,'f30f1100'),(0x10012992,'f30f104104'),(0x100129a8,'f30f114004'),(0x100129ad,'f30f104108')]:assert raw(loc,len(bytes.fromhex(x)))==bytes.fromhex(x)
for loc,x in [(0x100bc793,'6a27'),(0x100bc797,'ff908c010000'),(0x100bc7b3,'c7812802000001000000'),(0x100bc7d5,'c7800801000004000000'),(0x100bda19,'a900020000'),(0x100bda20,'0500feffff'),(0x100bda30,'c7812802000005000000'),(0x100c23b3,'f780a401000000020000'),(0x100c23bf,'8b809c010000'),(0x100c23ca,'ff1560302210')]:assert raw(loc,len(bytes.fromhex(x)))==bytes.fromhex(x)
for a in [0x100bc790,0x10013280]:assert '[ebp+0x8]'not in (O/f'{a:08x}-0.asm').read_text()
assert raw(0x100c1f25,2)==bytes.fromhex('6a00') and raw(0x100c1f23,2)==bytes.fromhex('6a64')
for t in e['support_dispatch_tables']:
 assert [hex(x)for x in struct.unpack('<'+'I'*t['count'],raw(v(t['address']),4*t['count']))]==t['targets']
assert v(e['support_dispatch_tables'][0]['targets'][0x27-1])==0x1008cc3b
assert raw(0x1008cc3b,5)==bytes.fromhex('b8dc372110')
st=e['generic_schedule_table'];assert st['count']==40 and len(st['records'])==40
for i,r in enumerate(st['records']):
 ptr=struct.unpack('<I',raw(v(st['address'])+4*i,4))[0];assert ptr==v(r['address'])
 tasks,n,mask,sounds,nm=struct.unpack('<5I',raw(ptr,20));assert(tasks,n,mask,sounds)==(v(r['task_array']),r['task_count'],v(r['condition_mask']),v(r['sound_mask']))
 assert raw(nm,len(r['name'])+1)==r['name'].encode()+b'\0'
 for j,t in enumerate(r['tasks']):assert struct.unpack('<II',raw(tasks+8*j,8))==(t['id'],v(t['data_bits']))
assert sum(r['task_count']for r in st['records'])==171
assert st['records'][27]['address']=='0x102137dc' and st['records'][27]['name']=='Barnacle Chomp'
assert st['records'][0]['name']=='IdleStand' and st['records'][39]['name']=='TeleportToScript'
for x in e['mutable_inputs']:
 a=v(x['address']);s=next(s for s in sections if s[2]<=a-base<s[2]+s[1]);assert x['section_delta']==a-base-s[2] and x['raw_backed']==(a-base-s[2]+x['size']<=s[3])
# Re-run independently decoded static direct-call scan.
import subprocess
s=subprocess.check_output([e['objdump'],'-d','-M','intel','-j','.text',e['binary']],text=True);matches=[]
for line in s.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in e['primary']:
  q=bytes.fromhex(m[2]);a=int(m[1],16)
  if len(q)==5 and q[0]in(0xe8,0xe9):
   assert raw(a,5)==q and a+5+struct.unpack('<i',q[1:])[0]==int(m[4],16)
   matches.append(dict(address=hex(a),target='0x'+m[4],mnemonic=m[3],bytes_hex=q.hex()))
assert matches==e['direct_edge_scan']['matches'] and len(matches)==4
assert all(x['target']=='0x1008cd60'for x in matches) and not e['exports']
assert len(e['exact_le32_data_refs']['targets']['0x100b0690'])==1
c=(O/'contract.md').read_text(encoding='utf8');notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==17 and {n['address'][2:]for n in notes}==set(e['primary'])
for n in notes:
 assert n['summary_ru']in c and all(d in c for d in n['details_ru'])
 assert n['subsystem']=='monsters' and all((R/p).is_file()for p in n['evidence_paths'])
assert 'RET8' in c and 'RET4' in c and 'RET0' in c and 'support-only' in c and 'runtime значение не наблюдалось' in c
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(notes),'cards',len(st['records']),'schedules')
