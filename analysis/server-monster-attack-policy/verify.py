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

assert e['primary']=='100bc7e0 100c2150 100bcdc0 100c2760 100bdd30 100c1a20 100c2650'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2150
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));assert ch[2]>0
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));assert raw(z[0]+8,4)==b'.?AV'
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for cls in ['CGenericMonster','CSquadMonster']:
 for off,entry in [(0x130,0x100bcdc0),(0x14c,0x100bc7e0),(0x224,0x100c2150),(0x138,0x100bf7f0),(0xbc,0x10013550),(0x108,0x10012920)]:assert vt[cls][off]==entry
assert vt['CGenericMonster'][0x18c]==0x1008ca70 and vt['CSquadMonster'][0x18c]==0x10100d30
for cls,off,nm in [('MONSTER',0x184,'m_hEnemy'),('MONSTER',0x18c,'m_hTargetEnt'),('MONSTER',0x2f4,'m_vecEnemyLKP'),('MONSTER',0x304,'m_afCapability'),('MONSTER',0x34c,'m_pCine'),('BASE',0xc,'m_pGoalEnt')]:
 assert any(v(f['offset'])==off and f['name']==nm for t in e['save_tables']if t['name']==cls for f in t['fields'])
for addr,value in [(0x101a1dd8,.5),(0x101a1390,1.),(0x101a13cc,360.),(0x101e5a58,-360.),(0x101a13c4,180.),(0x101a13d4,-180.),(0x101a1ee0,10.)]:assert struct.unpack('<f',raw(addr,4))[0]==value
assert struct.unpack('<I',raw(0x101a13e0,4))[0]==0x80000000
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
assert apis[0x10222f6c]=='pfnVecToYaw' and apis[0x10223070]=='pfnGetModelPtr' and apis[0x1022303c]=='pfnAlertMessage'
anchors={0x100bc7ee:'c744241400200000',0x100bc814:'ff90bc000000',0x100bc827:'ff9038010000',0x100bc834:'7e6e',0x100bc88d:'f20f5ac0f30f2cc0',0x100bc905:'3b4424147f19',0x100bc928:'8b7610',0x100c215a:'8bd9',0x100c215e:'895c2410',0x100c2188:'83b88803000001',0x100c2265:'ff9208010000',0x100c226b:'8b4c2410',0x100c2305:'0f2ed19ff6c4447a0d',0x100c222d:'c20800',0x100c235b:'c20800',0x100c237e:'c20800',0x100bcdf4:'f6c444',0x100bcdfd:'660f6e4d08',0x100bce0e:'0f5bc9',0x100bce54:'f30f5dc8',0x100bce61:'f30f5fc8',0x100bce82:'f7860403000000040000',0x100bced3:'ddd8',0x100bcedc:'c20400',0x100bdd86:'660f6e4e10',0x100bdd90:'0f5bc9',0x100bdda2:'c20400',0x100c2797:'c20c00',0x100c27a7:'c20c00',0x100c1a28:'a801',0x100c1a35:'a802',0x100c1a42:'a810',0x100c1a4f:'a820',0x100c1a5c:'a840',0x100c1a63:'0f45c8',0x100c265c:'89460c',0x100c2693:'c786b802000010000000',0x100c26a4:'0f94c0',0x100c26e2:'50',0x100c26ec:'c20400'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),(hex(a),raw(a,len(bytes.fromhex(q))).hex(),q)
for a,t in [(0x100c2175,0x10017780),(0x100c219b,0x100177a0),(0x100c21a9,0x100177a0),(0x100c2220,0x10017e70),(0x100c2238,0x10017780),(0x100c2247,0x100177a0),(0x100c2250,0x100177a0),(0x100bcdd5,0x10117420),(0x100bce74,0x10117420),(0x100bcece,0x1000eb70),(0x100c279e,0x1011a930),(0x100c26b4,0x100bddb0),(0x100c26d1,0x100c2a70),(0x100c26e5,0x1000aa50)]:assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==t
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
assert found==scan['matches'] and len(found)==11
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==7
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
