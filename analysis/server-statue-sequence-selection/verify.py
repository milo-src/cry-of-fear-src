from pathlib import Path
import json,hashlib,struct,re,subprocess
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent;e=json.loads((O/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes();h=lambda v:hashlib.sha256(v).hexdigest();v=lambda x:int(x,16)
assert h(b)==e['sha256'] and not e['target_executed']
nt=struct.unpack_from('<I',b,60)[0];opt=nt+24;base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in sections:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for r in e['source_c']+e['ranges']+e['support_documents']+e['bounded_callers']+[e['index'],e['api_binding']['header'],e['baseline_report'],e['const_header'],e['usermessage_registry']]:assert h((R/r['path']).read_bytes())==r['sha256']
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
primary='10075330 100753b0 10075430 100754b0'.split()
assert e['primary']==primary and e['accounting']==dict(new_primary=primary,updated_existing=[])
baseline=json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))
assert baseline['after_reviewed']==2400 and baseline['remaining_unreviewed']==6255
assert e['baseline']['reviewed']==2400 and e['baseline']['pending']==6255
assert [x['entry'][2:]for x in e['pending_checks']]==primary and all('[REVIEW server:'not in x['block']for x in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for x in refs:
  t=(R/x['path']).read_text(encoding='utf8');assert h((R/x['path']).read_bytes())==x['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==x['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16))
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));assert raw(x[0]+8,4)==b'.?AV'
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm in ['EAGLE','HORSE','LION','OWL']:
 assert len(fields[nm])==1;f=fields[nm]['m_iPosition'];assert(f['type_id'],v(f['offset']),f['count'],f['flags'])==(10,0x100,1,0)
assert struct.unpack('<I',raw(0x1021b140+4*10,4))[0]==4
slots={t['name']:{v(s['offset']):v(s['target'])for s in t['slots']}for t in e['vtables']}
def asm(a):return(O/(a+'-0.asm')).read_text()
def ins(a):
 out=[]
 for line in asm(a).splitlines():
  m=re.match(r'^([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+([a-z].*)$',line)
  if m:out.append((v(m[1]),m[3]))
 return out
def literal(a):
 out=b''
 while raw(a+len(out),1)!=b'\0':out+=raw(a+len(out),1)
 return out.decode('latin1')
assert len(e['source_c'])==31 and len(e['ranges'])==31
assert not e['exports'] and all(not x for x in e['exact_le32_data_refs']['targets'].values())
for name,off in [('sequence',0x12c),('frame',0x134),('animtime',0x138),('framerate',0x13c),('classname',0)]:assert v(fields['ENTVARS'][name]['offset'])==off
for name,off in [('m_flFrameRate',0xec),('m_flGroundSpeed',0xf0),('m_flLastEventCheck',0xf4),('m_fSequenceFinished',0xf8),('m_fSequenceLoops',0xfc)]:assert v(fields['ANIMATING'][name]['offset'])==off
for a in primary:
 start=v(a);q=raw(start,121)
 assert next(v(x['end_exclusive']) for x in e['ranges'] if x['entry']=='0x'+a)==start+121
 assert q[:9]==bytes.fromhex('558bec56ff75088bf1')
 for off,target in [(9,0x1000e9b0),(0x3c,0x1000e9e0)]:assert q[off]==0xe8 and start+off+5+struct.unpack_from('<i',q,off+1)[0]==target
 anchors={0xe:'8b4e0483f8ff7e30',0x16:'39812c0100007509',0x1e:'83befc00000000750d',0x27:'c78134010000000000008b4e04',0x34:'89812c0100008bce',0x41:'5e5dc20400',0x46:'a188312210ff75088b8098000000030150688c981a106a02ff153c302210',0x64:'8b460483c410c7802c010000000000005e5dc20400'}
 for off,hx in anchors.items():assert q[off:off+len(bytes.fromhex(hx))]==bytes.fromhex(hx),(a,hex(off))
 assert [x for _,x in ins(a) if x.startswith('call ')]==['call   0x1000e9b0','call   0x1000e9e0','call   DWORD PTR ds:0x1022303c']
assert literal(0x101a988c)=='%s has no sequence named:%f\n'
api={v(x['address']):x['name'] for x in e['api_binding']['slots']}
assert api[0x10223070]=='pfnGetModelPtr' and api[0x1022303c]=='pfnAlertMessage'
assert 'mov    ecx,0x90' in asm('100b4aa0') and 'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]' in asm('100b4aa0') and 'ret    0x8' in asm('100b4aa0')
assert raw(0x1000f537,9)==bytes.fromhex('85db750533c05b5dc3')
assert 'call   0x1017bcbb' in asm('1000f530') and 'add    edi,0xb0' in asm('1000f530')
assert raw(0x1000f263,8)==bytes.fromhex('3b82a40000007d12')
assert raw(0x1000f2ac,8)==bytes.fromhex('3b81a40000007c17')
assert struct.unpack('<f',raw(0x101a1384,4))[0]==256.0
assert [x for _,x in ins('1000e9e0') if x.startswith('call ')]==['call   DWORD PTR ds:0x10223070','call   0x1000f290','call   0x1000e8b0']
for a,hx in [(0x1000ea16,'83e0018986fc000000'),(0x1000ea2f,'c7803c0100000000803f'),(0x1000ea39,'c786f800000000000000'),(0x1000ea43,'a1883122108b008986f4000000')]:assert raw(a,len(bytes.fromhex(hx)))==bytes.fromhex(hx)
listing=subprocess.check_output(e['direct_scan_command'],text=True);assert h(listing.encode())==e['direct_scan_listing_sha256'];found=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4] in primary:
  a=v(m[1]);q=bytes.fromhex(m[2]);assert q[0]==0xe8 and len(q)==5 and raw(a,5)==q and a+5+struct.unpack('<i',q[1:])[0]==v(m[4])
  found.append(dict(address=hex(a),target='0x'+m[4],bytes_hex=q.hex()))
assert found==e['native_direct_callers'] and len(found)==36
owners=set()
for edge in found:
 owner=[r for r in e['ranges'] if v(r['start'])<=v(edge['address'])<v(r['end_exclusive'])];assert len(owner)==1;owners.add(owner[0]['entry'])
assert len(owners)==20
for i,a in enumerate(primary):
 assert sum(x['target']=='0x'+a for x in found)==9
 for start in [0x100742f0,0x10074630,0x10074970,0x10074cb0]:
  caller=f'{start+i*0xd0:08x}';calls=[x for _,x in ins(caller) if x.startswith('call ')]
  assert calls==['call   0x'+a,'call   0x100fc9f0','call   0x'+a,'call   0x100fc9f0']
 spawn=0x10075530+i*0x130;t=e['spawn_tables'][i];assert v(t['address'])==spawn+0x118
 assert [v(x) for x in t['targets']]==list(struct.unpack('<5I',raw(spawn+0x118,20)))==[spawn+x for x in [0xbc,0xc3,0xca,0xd1,0xd8]]
 for off,nm in zip([0xbc,0xc3,0xca,0xd1,0xd8],['centre','centre_to_left','centre_to_up','centre_to_right','centre_to_back']):assert raw(spawn+off,1)==b'\x68' and literal(struct.unpack('<I',raw(spawn+off+1,4))[0])==nm
 assert raw(spawn+0xb0,5)==bytes.fromhex('83f804775d')
 assert 'call   0x'+a in asm(f'{spawn:08x}')
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert [n['address'][2:] for n in notes]==primary and len(notes)==4
for n in notes:
 body=re.search(r'^## '+re.escape(n['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==n['details_ru']
 assert all((R/p).is_file() for p in n['evidence_paths'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields']) for t in e['save_tables']),'descriptors',len(notes),'cards')
