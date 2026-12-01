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
for r in e['source_c']+e['ranges']+e['support_documents']+[e['index'],e['api_binding']['header'],e['baseline_report'],e['const_header'],e['usermessage_registry']]:assert h((R/r['path']).read_bytes())==r['sha256']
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
for t in e['sound_tables']:
 ptr=list(struct.unpack('<'+'I'*len(t['pointers']),raw(v(t['address']),4*len(t['pointers']))));assert ptr==[v(x)for x in t['pointers']]
 for a,name in zip(ptr,t['strings']):assert raw(a,len(name)+1)==name.encode()+b'\0'

assert e['primary']=='10040a40 10041ce0 100402d0 10042540 10041da0 100403e0 10042390 10041a00 10041b30'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2169
assert [r['entry'][2:]for r in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in r['block']for r in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for r in refs:
  t=(R/r['path']).read_text(encoding='utf8');assert h((R/r['path']).read_bytes())==r['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==r['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16))
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));assert raw(x[0]+8,4)==b'.?AV'
assert [t['name']for t in e['vtables']]==['CFlier','CAcidSpit']
for off,a in {0x2c:0x10041da0,0x38:0x10041b30,0x3c:0x10041a00,0xd0:0x1000db80,0xe4:0x10042390}.items():assert struct.unpack('<I',raw(0x101af7c4+off,4))[0]==a
assert any(v(x['target'])==0x10040a40 for x in e['vtables'][0]['slots'])
assert next(t['fields']for t in e['save_tables']if t['name']=='ACIDSPIT')==[dict(type_id=10,name='m_maxFrame',offset='0xdc',count=1,flags=0)]
for off,nm in [(0x134,'frame'),(0x148,'scale'),(0x14c,'rendermode'),(0x150,'renderamt'),(0x154,'rendercolor'),(0x160,'renderfx'),(0x170,'takedamage'),(0x19c,'owner'),(0x1d0,'targetname'),(0x104,'nextthink')]:
 assert any(v(f['offset'])==off and f['name']==nm for t in e['save_tables']if t['name']=='ENTVARS'for f in t['fields'])
assert struct.unpack('<5I',raw(0x10040e54,20))==(0x10040a63,0x10040bba,0x10040cd2,0x10040d89,0x10040d89)
for a,x in [(0x101a1f40,900.),(0x101a1f28,200.),(0x101a1efc,50.),(0x101afec0,96.),(0x101a1ee0,10.),(0x101a1390,1.)]:assert struct.unpack('<f',raw(a,4))[0]==x
assert struct.unpack('<d',raw(0x101a1df8,8))[0]==.1
assert struct.unpack('<I',raw(0x101a13e0,4))[0]==0x80000000
api={v(f['address']):f['name']for f in e['api_binding']['slots']}
for a,n in [(0x10222f94,'pfnMakeVectors'),(0x1022309c,'pfnGetAttachment'),(0x10222f58,'pfnModelFrames'),(0x10222f50,'pfnSetModel'),(0x10222f5c,'pfnSetSize'),(0x10222fb8,'pfnSetOrigin'),(0x10222f70,'pfnVecToAngles'),(0x10222fc4,'pfnTraceLine'),(0x10222fd0,'pfnTraceHull'),(0x102230b4,'pfnRandomFloat'),(0x102230b0,'pfnRandomLong'),(0x10223064,'pfnIndexOfEdict')]:assert api[a]==n
for r in e['impact_decal_table']:
 i=r['logical_index'];nm,engine=struct.unpack('<Ii',raw(0x1021b940+8*i,8));assert i in range(13,19) and engine==r['initial_engine_index']==0
 assert r['name']=='{blood'+str(i-12) and nm==v(r['name_address']) and raw(nm,len(r['name'])+1)==r['name'].encode()+b'\0'
def anchor(a,q):assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),(hex(a),q)
for a,q in {
0x100402f1:'8b8e0c020000',0x10040302:'68e0000000',0x10040318:'c700c4f71a10',0x10040324:'33c0897004',
0x10040a50:'83c0fe83f804',0x10040bba:'f30f2c05cc672210',0x10040cd2:'f30f2c05cc672210',0x10040be5:'f680a801000028',
0x10040bf2:'f30f100d281f1a10',0x10040c02:'c74070000090c1',0x10040d16:'c7407000009041',
0x10040dcd:'f30f104034',0x10040e1e:'8b497c',0x10040e38:'ff5264',0x10040bb7:'c20400',
0x10041cf7:'ff522c',0x10041d45:'89819c010000',0x10041d4b:'c74678e0030410',0x10041d79:'c3',
0x10041db6:'c7800801000005000000',0x10041dd3:'c7800c01000002000000',0x10041e5a:'c7806001000064000000',
0x10041ea0:'660f6ec00f5bc0',0x10041eaf:'f30f2cc0',0x10041eb3:'8986dc000000',
0x10040413:'0f2ec8',0x10040427:'f6c4447b25',0x1004042c:'660f6e8adc000000',0x10040442:'0f2fc1760a',
0x100423b4:'f30f2c45fc',0x100423ff:'f6c444',0x10042405:'7a75',0x10042486:'6a0051',0x10042490:'ff5264',
0x10042496:'c74678e0281010',0x100424a5:'898104010000',0x100424ae:'c20400',
0x10041a10:'7505',0x10041a1a:'6a01',0x10041a2e:'c20400',0x10041b59:'8b91d0010000',0x10041b8c:'c20400',
0x100879e6:'f30f59d9',0x10087ac1:'7e1c',0x10087ae6:'c21400',0x1000db80:'33c0c3'
}.items():anchor(a,q)
for a,t in [(0x10042540,0x100402d0),(0x10040a6a,0x10119320),(0x10040a7e,0x1000e7c0),(0x10040a89,0x100177a0),(0x10040a97,0x100177a0),(0x10040aeb,0x10017e70),(0x10040b49,0x10040460),(0x10040ba9,0x10041ce0),(0x10040bd3,0x10087950),(0x10040ceb,0x10087950),(0x10040d90,0x10119240),(0x10040e0f,0x1011a7e0),(0x10040e43,0x100bf310),(0x10041ce9,0x100402d0),(0x10041cff,0x10119fe0),(0x10041d1f,0x1011a8d0),(0x1004245b,0x1011a800),(0x10042472,0x101180b0),(0x10041a09,0x10017f30),(0x10041a27,0x10117010),(0x10041b3b,0x10018000),(0x10041b74,0x1011adc0),(0x10041b84,0x1011adc0)]:
 assert raw(a,1)in (b'\xe8',b'\xe9') and a+5+struct.unpack('<i',raw(a+1,4))[0]==t
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];c=(O/'contract.md').read_text(encoding='utf8')
assert [n['address'][2:]for n in notes]==e['primary']
for n in notes:
 assert n['subsystem']=='monsters' and all(x in c for x in n['details_ru'])
 for f in n['evidence_paths']:assert (R/f).is_file()
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards; 6 decal records')

