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
primary='10073e50 10073eb0 10073f10 10073f70 10073fd0 10075aa0 10075ab0 10075ac0 10075ad0 10075ae0 10075030 10075050 10075070 10075090 10074ff0 10075000 10075010 10075020'.split()
assert e['primary']==primary and e['accounting']==dict(new_primary=primary,updated_existing=[])
baseline=json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))
assert baseline['after_reviewed']==2368 and baseline['remaining_unreviewed']==6287
assert e['baseline']['reviewed']==2368 and e['baseline']['pending']==6287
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
animals=[('Eagle','statue_eagle','10073e50','10075aa0','10075030','10074ff0','10075530',0x101ba3d8,0x101ba9c0),('Horse','statue_horse','10073eb0','10075ab0','10075050','10075000','10075660',0x101ba620,0x101baa1c),('Lion','statue_lion','10073f10','10075ac0','10075070','10075010','10075790',0x101ba4fc,0x101ba9ec),('Owl','statue_owl','10073f70','10075ad0','10075090','10075020','100758c0',0x101ba2b4,0x101ba8e8)]
classes=animals+[('PuzzleComplete','statue_puzzle_complete','10073fd0','10075ae0',None,None,'100759f0',0x101ba744,None)]
assert len(e['exports'])==5
for i,(nm,cl,fac,ex,pre,caps,spawn,vt,model) in enumerate(classes):
 a=v(fac);q=raw(a,92);size=0x104 if i<4 else 0xdc
 assert next(v(x['end_exclusive'])for x in e['ranges']if x['entry']=='0x'+fac)-a==92
 assert q[:14]==bytes.fromhex('558bec568b750889750885f67513')
 assert q[0x1e:0x32]==bytes.fromhex('89 75 08 8b 8e 0c 02 00 00 85 c9 74 07 8b 41 7c 85 c0 75 27')
 assert q[0x32:0x44]==b'\x68'+struct.pack('<I',size)+bytes.fromhex('51ff154430221083c408894508')
 assert q[0x48:0x51]==b'\xc7\x00'+struct.pack('<I',vt)+bytes.fromhex('897004')
 assert q[0x51:]==bytes.fromhex('5e5dc333c08970045e5dc3')
 assert [x for _,x in ins(fac)if x.startswith('call ')]==['call   DWORD PTR ds:0x10222f9c','call   DWORD PTR ds:0x10223044']
 assert [x for _,x in ins(fac)if x.startswith('ret')]==['ret','ret']
 assert raw(v(ex),1)==b'\xe9' and v(ex)+5+struct.unpack('<i',raw(v(ex)+1,4))[0]==a
 assert next(v(x['end_exclusive'])for x in e['ranges']if x['entry']=='0x'+ex)-v(ex)==5
 assert [x for _,x in ins(ex)]==['jmp    0x'+fac]
 f=next(x for x in e['exports']if x['entry']=='0x'+ex);assert f['name']==cl and f['ordinal']==746+i
 assert slots['CStatue'+nm][0x2c]==v(spawn)
 if i<4:
  ss=slots['CStatue'+nm];assert ss[0x30]==v(pre) and ss[0x40]==v(caps)
  assert literal(model)==f'models/props/utomhusd/{nm.lower()}.mdl'
  a=v(pre);q=raw(a,24);assert q[:5]==b'\x68'+struct.pack('<I',model)
  assert q[10:15]==bytes.fromhex('6810a91b10') and q[20:]==bytes.fromhex('83c408c3')
  assert [x for _,x in ins(pre)if x.startswith('call ')]==['call   0x10116990','call   0x10116a30']
  assert next(v(x['end_exclusive'])for x in e['ranges']if x['entry']=='0x'+pre)-a==24
  assert literal(0x101ba910)=='statue_puzzle/statue_move.wav'
  assert raw(v(caps),15)==bytes.fromhex('8b491485c974058b01ff504033c0c3')
  assert next(v(x['end_exclusive'])for x in e['ranges']if x['entry']=='0x'+caps)-v(caps)==15
  assert [x for _,x in ins(spawn)if x.startswith('call ')][0]=='call   DWORD PTR [eax+0x30]'
 else:assert slots['CStatue'+nm][0x30]==0x1000df90 and slots['CStatue'+nm][0x40]==0x1000df20
api={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x10222f9c,'pfnCreateEntity'),(0x10223044,'pfnPvAllocEntPrivateData'),(0x102230c4,'pfnLoadFileForMe'),(0x102230c8,'pfnFreeFile'),(0x10222f48,'pfnPrecacheModel'),(0x10222f4c,'pfnPrecacheSound'),(0x1022303c,'pfnAlertMessage')]:assert api[a]==n
assert raw(0x10116a30,10)==bytes.fromhex('558bec5dff254c2f2210')
assert [x for _,x in ins('10116990')if x.startswith('call ')]==['call   DWORD PTR ds:0x102230c4','call   DWORD PTR ds:0x102230c8','call   DWORD PTR ds:0x10222f48','call   DWORD PTR ds:0x1022303c']
assert raw(0x101169a1,4)==bytes.fromhex('3c2a7434') and raw(0x101169b1,4)==bytes.fromhex('85c07424')
assert literal(0x101e573c)=='Warning: modelname not specified\n'
assert 'mov    ecx,0x90'in asm('100b4aa0') and 'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]'in asm('100b4aa0') and 'ret    0x8'in asm('100b4aa0')
listing=subprocess.check_output(e['direct_scan_command'],text=True);assert h(listing.encode())==e['direct_scan_listing_sha256'];found=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in primary:
  a=v(m[1]);q=bytes.fromhex(m[2])
  if len(q)==5 and q[0]in(0xe8,0xe9):
   assert raw(a,5)==q and(a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(m[4]);found.append(dict(address=hex(a),target='0x'+m[4],bytes_hex=q.hex()))
assert found==e['native_direct_callers']
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert[n['address'][2:]for n in notes]==primary and len(notes)==18
for n in notes:
 body=re.search(r'^## '+re.escape(n['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==n['details_ru']
 assert all((R/p).is_file()for p in n['evidence_paths'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
