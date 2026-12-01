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
assert e['primary']=='100424c0 10042340 10040ed0 10041890 10041a80 10040a30'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2189
assert [r['entry'][2:]for r in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in r['block']for r in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for r in refs:
  t=(R/r['path']).read_text(encoding='utf8');assert h((R/r['path']).read_bytes())==r['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==r['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16))
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));assert raw(x[0]+8,4)==b'.?AV'
assert [t['name']for t in e['vtables']]==['CFlier','CSquadMonster']
for off,a in {0x60:0x100424c0,0x64:0x10042340,0x6c:0x10040ed0,0x7c:0x10041890,0x128:0x10041a80,0x210:0x10040a30,0xbc:0x10013550,0x238:0x100418a0,0xd0:0x1000db80,0x214:0x10013520,0x218:0x1008a2b0,0x21c:0x1008a280,0x220:0x10088470,0x50:0x10040770}.items():assert struct.unpack('<I',raw(0x101afb7c+off,4))[0]==a
assert struct.unpack('<I',raw(0x101af8e4+0x7c,4))[0]==0x10041890
assert raw(0x10041890,3).hex()=='8bc1c3'
for a,target in [(0x10041a80,0x100c2970),(0x10040a30,0x10089d40)]:
 q=raw(a,5);assert q[0]==0xe9 and a+5+struct.unpack('<i',q[1:])[0]==target
assert struct.unpack('<4I',raw(0x10041188,16))==(0x100410c0,0x100410ef,0x1004111b,0x10041147)
assert any(f['name']=='m_bWaitingToDie'and v(f['offset'])==0x1fc and f['type_id']==12 for t in e['save_tables']if t['name']=='MONSTER'for f in t['fields'])
for addr,nm in [(0x1022305c,'pfnPEntityOfEntOffset'),(0x10223000,'pfnMessageBegin'),(0x10223004,'pfnMessageEnd'),(0x10223008,'pfnWriteByte'),(0x1022301c,'pfnWriteCoord'),(0x102230b0,'pfnRandomLong'),(0x1022302c,'pfnCVarGetFloat')]:assert next(f['name']for f in e['api_binding']['slots']if v(f['address'])==addr)==nm
assert re.search(r'#define\s+TE_SPARKS\s+9\b',(R/e['const_header']['path']).read_text())
anchors={
 '100424c0':['mov    esi,DWORD PTR [ebp+0x1c]','cmp    DWORD PTR [esi+0x34],0x8','xorps  xmm0,xmm0','lea    eax,[esi+0x14]','call   0x1011a290','call   0x100410a0','call   0x1008c4d0','ret    0x1c'],
 '10042340':['call   DWORD PTR [eax+0xbc]','cmp    BYTE PTR [esi+0x1fc],0x0','call   DWORD PTR [eax+0x238]','call   0x1008bc50','ret    0x10'],
 '10040ed0':['call   0x10100d50','mov    eax,DWORD PTR [esi+0x20c]','call   DWORD PTR ds:0x1022305c','call   DWORD PTR [eax+0xd0]','test   DWORD PTR [edi+0x200],0x4000000','inc    DWORD PTR [esi+0x670]','inc    DWORD PTR [esi+0x674]','call   0x100befc0','ret    0x8'],
 '10013550':['cmp    DWORD PTR [ecx+0x174],0x2','setne  al'],
 '100418a0':['cmp    eax,0x2','jge    0x100418ff','push   0x69','push   0x5f','mov    eax,DWORD PTR [eax*4+0x10212308]'],
 '1008bc50':['cmp    DWORD PTR [eax+0x174],0x0','cmp    BYTE PTR [esi+0x1fc],0x0','call   DWORD PTR [eax+0x238]'],
 '10089d40':['call   DWORD PTR [eax+0x214]','call   DWORD PTR [eax+0x218]','call   DWORD PTR [eax+0x21c]','jnp    0x10089ee7','mov    edi,0x1','mov    DWORD PTR [esi+0x78],0x101028e0','call   DWORD PTR [eax+0x8]','call   DWORD PTR [eax+0x220]']}
for entry,need in anchors.items():
 t=(O/(entry+'-0.asm')).read_text();assert all(x in t for x in need),(entry,[x for x in need if x not in t])
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==6 and [n['address'][2:]for n in notes]==e['primary']
for n in notes:
 assert n['subsystem']=='monsters'and n['summary_ru']in contract and all(d in contract for d in n['details_ru'])
 assert all((R/p).is_file()for p in n['evidence_paths'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards')

