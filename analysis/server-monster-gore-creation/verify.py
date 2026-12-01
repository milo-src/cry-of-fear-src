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




assert e['primary']=='10087b00 1002a8e0 1008b7a0'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2286
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
for x in e['bounded_source_c']:assert h((R/x['path']).read_bytes())==x['sha256']
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));names=[]
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));a=z[0]+8;n=0
  while raw(a+n,1)!=b'\0':n+=1
  names.append(raw(a,n).decode());assert z[2]==0
 assert names[0]=='.?AV'+t['name']+'@@' and names[-1]=='.?AVCBaseEntity@@'
 if t['name']=='CGib':assert names==['.?AVCGib@@','.?AVCBaseEntity@@']
 else:assert vt[t['name']][0x70]==0x10012910
assert vt['CGib'][4]==0x10017110 and vt['CGib'][8]==0x1000e1f0
f={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for nm,off in [('body',0x114),('skin',0x110),('avelocity',0x5c),('v_angle',0x74),('mins',0xdc),('maxs',0xe8),('origin',8),('velocity',0x20),('angles',0x50),('iuser1',0x248),('health',0x164),('targetname',0x1d0),('nextthink',0x104)]:assert v(f['ENTVARS'][nm]['offset'])==off
assert v(f['MONSTER']['m_bUngibbable']['offset'])==0x220
for a,z in [(0x10087b00,0x10087d9f),(0x1002a8e0,0x1002a93c),(0x1008b7a0,0x1008baba)]:
 assert next(v(x['end_exclusive'])for x in e['ranges']if v(x['start'])==a)==z and raw(z-1,1)==b'\xc3'
anchors={0x10087b09:'80bf2002000000',0x10087b18:'bb0a000000',0x10087b73:'898114010000',0x10087c4e:'f30f2c80f0000000',0x10087c89:'f30f2c80e4000000',0x10087c84:'f30f1145fc',0x10087c6e:'f30f58c1',0x10087ca9:'f30f5cc8',0x10087cf0:'d95860',0x10087cff:'c7804802000001000000',0x10087d09:'ff3590642210',0x10087d5c:'83eb01',0x1002a912:'68ec000000',0x1002a928:'c70080c41a10',0x1002a934:'33c0897004',0x1008b7a6:'833dec2e221001',0x1008b7b4:'8b5d18',0x1008b7b9:'0f8ef6020000',0x1008b7f4:'0f84a9020000',0x1008b812:'d8450c',0x1008b83a:'d84510',0x1008b862:'d84514',0x1008b8cf:'d84620',0x1008b8ed:'d84624',0x1008b90b:'d84628',0x1008b9c2:'761b',0x1008b9eb:'7620',0x1008b9f2:'f30f58c0',0x1008ba95:'c7477cc0ba0810',0x1008ba9c:'c7477800000000',0x100e6136:'6aff6888ab1d10',0x100e614f:'a390642210'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
for a,val in [(0x101a13d0,-1.),(0x101a1f40,900.),(0x101ac82c,-50.),(0x101bef6c,-200.),(0x101a1eb8,4.),(0x101bef58,1500.)]:assert struct.unpack('<f',raw(a,4))[0]==val
assert raw(0x101bef3c,4)==struct.pack('<f',.7) and raw(0x101dab88,9)==b'Particle\0'
# Preserve exact call order and number including all discarded RNG calls.
asm=(O/'10087b00-0.asm').read_text();calls=re.findall(r'call\s+(?:DWORD PTR ds:)?0x([0-9a-f]+)',asm)
assert calls[:5]==['1002a8e0','102230b0','102230b0','102230b0','1008ac80']
assert calls.count('102230b0')==10 and calls.count('102230b4')==5 # both mutually-exclusive height arms are in static body
assert calls[-2:]==['100fc9f0','10119900']
assert len(e['direct_edge_scan']['matches'])==13 and all(x['target']=='0x1002a8e0'for x in e['direct_edge_scan']['matches'])
assert e['exports']==[] and all(x==[]for x in e['exact_le32_data_refs']['targets'].values())
assert e['saved_c_lexical_references']['10087b00']==[] and e['saved_c_lexical_references']['1008b7a0']==[]
for x in e['mutable_attack_direction']+e['mutable_inputs']:assert not x['raw_backed'] and x['section_delta']>x['raw_size']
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
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==3
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
