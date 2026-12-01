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

assert e['primary']=='10041fd0 100404b0 100411a0 10041710 10041d80 10041c20'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2169
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));assert ch[2]>0
 for d in ds:
  z=struct.unpack('<6I',raw(d,24));assert raw(z[0]+8,4)==b'.?AV'
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for off,entry in [(0x158,0x100404b0),(0x15c,0x100411a0),(0x160,0x10041710),(0x164,0x10041d80),(0x184,0x10041fd0),(0x1b0,0x10041c20),(0x168,0x10013510),(0x16c,0x10042320),(0x1bc,0x100bdf80),(0x1c0,0x10041cb0),(0x1c4,0x100bc940)]:assert vt['CFlier'][off]==entry
for cls,off,nm in [('MONSTER',0x184,'m_hEnemy'),('MONSTER',0x18c,'m_hTargetEnt'),('MONSTER',0x2f4,'m_vecEnemyLKP'),('MONSTER',0x2d0,'m_movementActivity'),('MONSTER',0x210,'m_flMoveWaitFinished'),('ANIMATING',0xf0,'m_flGroundSpeed'),('ANIMATING',0xf8,'m_fSequenceFinished'),('ANIMATING',0xfc,'m_fSequenceLoops'),('ENTVARS',0x174,'deadflag'),('ENTVARS',0x178,'view_ofs')]:
 assert any(v(f['offset'])==off and f['name']==nm for t in e['save_tables']if t['name']==cls for f in t['fields'])
for addr,value in [(0x101a9728,32.),(0x101a1390,1.),(0x101a1f28,200.),(0x101afed4,1024.),(0x101afec4,128.),(0x101afec8,150.),(0x101afecc,400.),(0x101afed0,600.),(0x101a1f1c,100.),(0x101a1f00,60.),(0x101a1efc,50.),(0x101a1ea0,3.)]:assert struct.unpack('<f',raw(addr,4))[0]==value
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==.5
assert raw(0x101ae070,4).hex()=='cdcc4c3e' and raw(0x101ae07c,4).hex()=='cdcc4c3f'
assert struct.unpack('<I',raw(0x101a13e0,4))[0]==0x80000000
for addr,value in [(0x101afe38,'forward'),(0x101afe40,'backward'),(0x101afe4c,'right'),(0x101afe54,'left'),(0x101afe5c,'up'),(0x101afe60,'fall'),(0x101afe68,'down')]:assert raw(addr,len(value)+1)==value.encode()+b'\0'
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
for addr,name in [(0x10222fd0,'pfnTraceHull'),(0x10222f74,'pfnMoveToOrigin'),(0x1022305c,'pfnPEntityOfEntOffset'),(0x1022303c,'pfnAlertMessage'),(0x10222f94,'pfnMakeVectors')]:assert apis[addr]==name
switch=e['start_task_switch'];targets=struct.unpack('<6I',raw(0x100422ac,24));mapping=raw(0x100422c4,79)
assert switch['targets']==[hex(x)for x in targets] and switch['cases']=={str(i+9):hex(targets[x])for i,x in enumerate(mapping)}
assert {int(k):v(t)for k,t in switch['cases'].items()if t!=switch['default']}=={9:0x100420e2,10:0x10041ffd,20:0x10042282,21:0x10042282,87:0x1004225a}
# Exact decoded instruction anchors validate important ABI, FP and branch corrections.
anchors={
 '10041fd0':['mov    edi,ecx','add    eax,0xfffffff7','cmp    eax,0x4e','movzx  eax,BYTE PTR [eax+0x100422c4]','call   DWORD PTR [esi+0x158]','mov    esi,DWORD PTR [esp+0x10]','call   DWORD PTR [eax+0x1c4]','mov    DWORD PTR [edi+0x244],0x82','mov    DWORD PTR [edi+0x22c],0x4','ret    0x4'],
 '100404b0':['push   0x2','push   0x0','call   0x1011a7e0','jbe    0x100405e6','cmp    ecx,DWORD PTR [eax+0x74]','mov    eax,0x2','ret    0x10'],
 '100411a0':['ja     0x10041702','minss  xmm1,DWORD PTR ds:0x101a1f28','lea    ecx,[esi+0x18c]','jbe    0x10041558','call   DWORD PTR [edx+0x1bc]','mulsd  xmm1,QWORD PTR ds:0x101a1e48','jbe    0x10041622','call   DWORD PTR [eax+0x164]','call   0x100bc290','setne  cl','fstp   DWORD PTR [esp+0x4]','fadd   DWORD PTR [esp+0x20]','fstp   DWORD PTR [esi+0xf0]','ret    0x4'],
 '10041710':['call   DWORD PTR [eax+0x1b0]','push   0x1','movq   QWORD PTR [edi+0x3ac],xmm6','mulss  xmm0,DWORD PTR [ebp+0x10]','call   0x10119420','ret    0xc'],
 '10041d80':['xor    eax,eax','comiss xmm0,DWORD PTR [ebp+0x8]','setae  al','ret    0x4'],
 '10041c20':['cmp    eax,0x5','call   0x100c1f50','cmp    DWORD PTR [esi+0xf8],0x0','cmp    DWORD PTR [esi+0xfc],0x0','call   0x1000e9e0','call   DWORD PTR [eax+0x1c0]','mov    DWORD PTR [esi+0x214],0x5','ret    0x4'],
 '10119240':['xorps  xmm0,XMMWORD PTR ds:0x101a13e0','call   DWORD PTR ds:0x10222f94'],
 '100407d0':['subss  xmm1,DWORD PTR [ecx+0xf0]','jb     0x10040807','fldz','ret    0xc'],
 '10040870':['jbe    0x1004088b','jb     0x100408b4','fsubr  DWORD PTR ds:0x101afecc','ret    0x8']}
for entry,need in anchors.items():
 text=(O/(entry+'-0.asm')).read_text();assert all(x in text for x in need),(entry,[x for x in need if x not in text])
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
assert sorted(n['address'][2:]for n in notes)==sorted(e['primary']) and len(notes)==6
for n in notes:
 assert n['subsystem']=='monsters' and all(d in contract for d in n['details_ru'])
 for path in n['evidence_paths']:assert(R/path).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
