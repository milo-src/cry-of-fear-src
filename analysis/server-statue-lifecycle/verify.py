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
primary='10075530 10075660 10075790 100758c0 10074130 100741a0 10074210 10074280 100751b0 10075210 10075270 100752d0 100750b0 100750f0 10075130 10075170 100759f0 10075a20'.split()
assert e['primary']==primary and e['accounting']==dict(new_primary=primary,updated_existing=[])
assert len(json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8')))==2341
assert e['baseline']['reviewed']==2341 and e['baseline']['pending']==6314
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
for nm,off in {'target':0x1cc,'targetname':0x1d0,'globalname':4,'movetype':0x108,'solid':0x10c,'effects':0x118,'origin':8,'classname':0,'sequence':0x12c,'frame':0x134,'animtime':0x138,'framerate':0x13c}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
for nm in ['EAGLE','HORSE','LION','OWL']:
 assert len(fields[nm])==1;f=fields[nm]['m_iPosition'];assert(f['type_id'],v(f['offset']),f['count'],f['flags'])==(10,0x100,1,0)
assert v(fields['ANIMATING']['m_fSequenceLoops']['offset'])==0xfc
slots={t['name']:{v(s['offset']):v(s['target'])for s in t['slots']}for t in e['vtables']}
for nm in ['Eagle','Horse','Lion','Owl']:assert slots['CStatue'+nm][0xe8]==0x1000e2e0
assert slots['CStatuePuzzleComplete'][0xe8]==0x10075a20
assert struct.unpack('<I',raw(0x101a4da8+0xd0,4))[0]==0x100135b0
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
animals=[('Eagle','10075530','10074130','100751b0','100750b0','10075030','10075330',0x10212d90,0x101ba9b0,0x101ba9c0),('Horse','10075660','100741a0','10075210','100750f0','10075050','100753b0',0x10212db0,0x101baa0c,0x101baa1c),('Lion','10075790','10074210','10075270','10075130','10075070','10075430',0x10212da0,0x101ba9e0,0x101ba9ec),('Owl','100758c0','10074280','100752d0','10075170','10075090','100754b0',0x10212d80,0x101ba8d0,0x101ba8e8)]
for i,(nm,spawn,key,save,restore,pre,seq,table,block,model) in enumerate(animals):
 ss=slots['CStatue'+nm]
 assert [ss[j]for j in [0x2c,0x30,0x34,0x38,0x3c,0xd0]]==[v(spawn),v(pre),v(key),v(save),v(restore),0x1000db80]
 assert literal(model)==f'models/props/utomhusd/{nm.lower()}.mdl'and literal(block)=='CStatue'+nm
 t=asm(spawn);ops=ins(spawn);a=v(spawn)
 assert next(v(x['end_exclusive'])for x in e['ranges']if x['entry']=='0x'+spawn)-a==279
 assert [s for _,s in ops if s.startswith('call ')]==['call   DWORD PTR [eax+0x30]','call   DWORD PTR ds:0x10222f50','call   0x10119fe0','call   0x1011a030','call   DWORD PTR ds:0x10222fb0','call   0x'+seq,'call   0x100fc9f0']
 assert [s for _,s in ops if s.startswith('ret')]==['ret']
 for off,q in [(0x47,'c780080100000d000000'),(0x69,'c7800c01000003000000'),(0x8b,'f30f580590131a10'),(0xb0,'83f804775d')]:assert raw(a+off,len(bytes.fromhex(q)))==bytes.fromhex(q)
 for n in ['0x41800000','0x42300000','0xc1800000','0xc2300000','0x3f4ccccd','0x3f800000']:assert n in t
 assert t.count('mov    eax,DWORD PTR [esi+0x100]')==1 and 'DWORD PTR [esi+0x100],'not in t
 assert t.index('call   DWORD PTR ds:0x10222fb0')<t.index('mov    eax,DWORD PTR [esi+0x100]')<t.index('call   0x'+seq)<t.index('call   0x100fc9f0')
 tb=e['spawn_tables'][i];assert v(tb['address'])==a+0x118;targets=struct.unpack('<5I',raw(v(tb['address']),20));assert list(map(hex,targets))==tb['targets']
 seqnames=[]
 for j,at in enumerate(targets):
  assert at==a+[0xbc,0xc3,0xca,0xd1,0xd8][j]and raw(at,1)==b'\x68';seqnames.append(literal(struct.unpack('<I',raw(at+1,4))[0]))
 assert seqnames==['centre','centre_to_left','centre_to_up','centre_to_right','centre_to_back']
 k=asm(key);a=v(key);assert next(v(x['end_exclusive'])for x in e['ranges']if x['entry']=='0x'+key)-a==103
 assert raw(a+7,5)==bytes.fromhex('badca81b10')and literal(0x101ba8dc)=='startpos'
 assert [s for _,s in ins(key)if s.startswith('call ')]==['call   0x1016b55e','call   0x1000dba0']and k.count('ret    0x4')==2
 assert raw(a+0x46,13)==bytes.fromhex('898700010000c7460c01000000')
 for which,helper,retcount in [(save,'1000eaa0',3),(restore,'1000ea60',2)]:
  t=asm(which);assert t.count('ret    0x4')==retcount and t.index('call   0x'+helper)<t.index('test   eax,eax')
  assert f'push   {hex(table)}'in t and f'push   {hex(block)}'in t and 'push   0x1\n'in t
 s=asm(save);a=v(save);assert raw(a+0x29,6)==bytes.fromhex('8b91d0010000')
 assert s.count('call   0x1011adc0')==2 and s.count('mov    ecx,edi')==2 and 'add    eax,DWORD PTR [ecx]'in s
 r=asm(restore);assert r.count('call   0x10117010')==1 and 'mov    ecx,DWORD PTR [ebp+0x8]'in r
 assert len([x for x in ins(restore)if x[1].startswith('call ')])==2
 pt=asm(pre);assert [s for _,s in ins(pre)if s.startswith('call ')]==['call   0x10116990','call   0x10116a30']
 assert raw(v(pre)+1,4)==struct.pack('<I',model)
 for hname in [seq]:assert 'cmp    eax,0xffffffff'in asm(hname)and 'cmp    DWORD PTR [esi+0xfc],0x0'in asm(hname)
assert raw(0x100759f0,40)==bytes.fromhex('8b4104c7800c010000000000008b4104c78018010000800000008b4104c7800801000000000000c3')
assert slots['CStatuePuzzleComplete'][0x2c]==0x100759f0
t=asm('10075a20');assert t.count('ret    0x10')==1
assert [s for _,s in ins('10075a20')if s.startswith('call ')]==['call   DWORD PTR [eax+0xd0]','call   DWORD PTR ds:0x10223000','call   DWORD PTR ds:0x10223008','call   DWORD PTR ds:0x10223020','call   DWORD PTR ds:0x10223004','call   0x10101ff0']
assert raw(0x10075a7b,18)==bytes.fromhex('c70424000000006a03570388980000005751')
assert literal(0x101ba860)=='gfx/vgui/640_eagle_button.tga'and literal(0x101dae14)=='Statue'
assert raw(0x100e6598,7)==bytes.fromhex('6aff6814ae1d10')and raw(0x100e65b1,5)==bytes.fromhex('a3c8652210')
api={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x10222f50,'pfnSetModel'),(0x10222f5c,'pfnSetSize'),(0x10222fb0,'pfnDropToFloor'),(0x10222fb8,'pfnSetOrigin'),(0x10223054,'pfnAllocString'),(0x102230c4,'pfnLoadFileForMe'),(0x102230c8,'pfnFreeFile')]:assert api[a]==n
assert raw(0x1000db80,3)==b'\x33\xc0\xc3'
assert struct.unpack('<I',raw(0x1021b140+4*10,4))[0]==4 and struct.unpack('<I',raw(0x1011b0ac+4*10,4))[0]==0x1011afff
assert raw(0x1011b097,5)==bytes.fromhex('b801000000')and raw(0x1011b0a8,3)==b'\xc2\x14\x00'
assert raw(0x101170ef,5)==bytes.fromhex('b801000000')and raw(0x101170f8,3)==b'\xc2\x10\x00'
assert 'call   0x1013f490'in asm('10117010')and 'test   BYTE PTR [ebx+ecx*8+0xe],0x1'in asm('10117010')
assert [s for _,s in ins('1000eaa0')if s.startswith('call ')]==['call   0x10102ac0','call   0x1011adc0','call   0x1011adc0']
assert [s for _,s in ins('1000ea60')if s.startswith('call ')]==['call   0x10102850','call   0x10117010']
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
