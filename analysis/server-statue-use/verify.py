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
primary='10075af0 10075b50 10075c10 10075c30 10075c40 10075c80 10075ce0 10075d70 10075f20'.split()
assert e['primary']==primary and e['accounting']==dict(new_primary=primary,updated_existing=[])
assert len(json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8')))==2286
assert e['baseline']['reviewed']==2286 and e['baseline']['pending']==6369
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
for nm,off in {'targetname':0x1d0,'globalname':4,'classname':0,'movetype':0x108,'solid':0x10c,'origin':8,'mins':0xdc,'maxs':0xe8,'model':0xb8,'frame':0x134}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
for nm,off,ty in [('m_sMaster',0x17c,1),('m_flNextUse',0x180,0),('m_iStatueType',0x184,10)]:
 f=fields['STATUEUSE'][nm];assert(f['type_id'],v(f['offset']),f['count'],f['flags'])==(ty,off,1,0);assert struct.unpack('<I',raw(0x1021b140+4*ty,4))[0]==4
assert len(fields['STATUEUSE'])==3
slots={t['name']:{v(s['offset']):v(s['target'])for s in t['slots']}for t in e['vtables']}
for off,a in {0x2c:0x10075ce0,0x30:0x10075c30,0x34:0x10075b50,0x38:0x10075c80,0x3c:0x10075c40,0x40:0x10075c10,0xd0:0x1000db80,0xe8:0x10075d70}.items():assert slots['CStatueUse'][off]==a
assert slots['CBasePlayer'][0xd0]==0x100135b0
assert e['exports']==[dict(name='trigger_statueuse',entry='0x10075f20',ordinal=799,name_index=798)]
assert raw(0x10075f20,5)==bytes.fromhex('e9cbfbffff')
assert e['dispatch_table']['targets']==['0x10075dea','0x10075e1e','0x10075e52','0x10075e83','0x10075eb4']
assert raw(0x10075f00,20)==struct.pack('<5I',*[v(x)for x in e['dispatch_table']['targets']])
def asm(a):return(O/(a+'-0.asm')).read_text()
def anchors(a,strings):
 t=asm(a);assert all(s in t for s in strings),(a,[s for s in strings if s not in t]);return t
for a,n in zip(primary,[92,186,18,12,49,95,131,400,5]):
 r=next(x for x in e['ranges']if x['entry']=='0x'+a);assert v(r['end_exclusive'])-v(r['start'])==n
anchors('10075af0',['push   0x188','mov    DWORD PTR [eax],0x101baa50','mov    DWORD PTR [eax+0x4],esi','xor    eax,eax'])
anchors('10075b50',['mov    DWORD PTR [ebx+0x17c],eax','mov    DWORD PTR [ebx+0x184],eax','call   0x1016b55e','call   0x10102480'])
assert raw(0x10075c10,18)==bytes.fromhex('8b491485c974058b01ff5040b810000000c3')
anchors('10075c40',['call   0x10017f30','push   0x3','push   0x10212dc0','call   0x10117010'])
anchors('10075c80',['call   0x10018000','push   0x3','push   0x10212dc0','mov    edx,DWORD PTR [ecx+0x1d0]','call   0x1011adc0'])
t=anchors('10075ce0',['call   DWORD PTR [eax+0x30]','call   0x10119fe0','call   0x1011a030','call   DWORD PTR ds:0x10222f50','mov    DWORD PTR [esi+0x180],0x0','mov    DWORD PTR [eax+0x134],0x0'])
assert t.index('call   0x10119fe0')<t.index('call   0x1011a030')<t.index('call   DWORD PTR ds:0x10222f50')<t.index('mov    DWORD PTR [esi+0x180]')<t.index('mov    DWORD PTR [eax+0x134]')
t=anchors('10075d70',['call   DWORD PTR [eax+0xd0]','call   0x10119060','comiss xmm0,DWORD PTR [eax]','ja     0x10075efa','call   0x100125e0','cmp    ecx,0x4','ja     0x10075ee1','jmp    DWORD PTR [ecx*4+0x10075f00]','movss  xmm0,DWORD PTR [eax]','addss  xmm0,DWORD PTR ds:0x101a1390','movss  DWORD PTR [edi+0x180],xmm0'])
assert t.index('call   0x10119060')<t.index('comiss')<t.index('call   0x100125e0')<t.index('cmp    ecx,0x4')
assert t.count('call   DWORD PTR ds:0x10223000')==5 and t.count('call   DWORD PTR ds:0x10223008')==4 and t.count('call   DWORD PTR ds:0x10223020')==5 and t.count('call   DWORD PTR ds:0x10223004')==1
assert '[ebp+0xc]'not in t and '[ebp+0x10]'not in t and '[ebp+0x14]'not in t and raw(0x10075efd,3)==bytes.fromhex('c21000')
assert raw(0x10075db8,9)==bytes.fromhex('0f2f000f8739010000')
assert raw(0x101a1390,4)==struct.pack('<f',1.)
assert raw(0x101dad5c,6)==b'board\0' and raw(0x101dae14,7)==b'Statue\0'
assert 'mov    ds:0x10226584,eax'in(O/'registry-100e6439.asm').read_text()and 'mov    ds:0x102265c8,eax'in(O/'registry-100e6598.asm').read_text()
api={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x10223000,'pfnMessageBegin'),(0x10223004,'pfnMessageEnd'),(0x10223008,'pfnWriteByte'),(0x10223020,'pfnWriteString'),(0x10223074,'pfnRegUserMsg'),(0x10223060,'pfnEntOffsetOfPEntity')]:assert api[a]==n
listing=subprocess.check_output(e['direct_scan_command'],text=True);assert h(listing.encode())==e['direct_scan_listing_sha256'];edges=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in primary:
  a=v(m[1]);q=bytes.fromhex(m[2])
  if len(q)==5 and q[0]in(0xe8,0xe9):assert raw(a,5)==q;edges.append(dict(address=hex(a),target='0x'+m[4],bytes_hex=q.hex()))
assert edges==e['native_direct_callers']and len(edges)==1
# Independently map client evidence. Never compare its VAs to server PE.
ce=e['client_support'];cb=Path(ce['binary']).read_bytes();assert h(cb)==ce['sha256']=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
cn=struct.unpack_from('<I',cb,60)[0];co=cn+24;cbase=struct.unpack_from('<I',cb,co+28)[0];cs=co+struct.unpack_from('<H',cb,cn+20)[0];sects=[struct.unpack_from('<8sIIIIIIHHI',cb,cs+40*i)for i in range(struct.unpack_from('<H',cb,cn+6)[0])]
def craw(a,n):
 for s in sects:
  d=a-cbase-s[2]
  if 0<=d and d+n<=s[3]:return cb[s[4]+d:s[4]+d+n]
 raise AssertionError(hex(a))
cr=0
for r in ce['sources']+ce['ranges']:assert h((R/r['path']).read_bytes())==r['sha256']
for r in ce['ranges']:
 a,z=v(r['start']),v(r['end_exclusive']);assert h(craw(a,z-a))==r['binary_range_sha256'];pos=a
 for line in (R/r['path']).read_text().splitlines():
  m=re.match(r'^([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=v(m[1]);q=bytes.fromhex(m[2]);assert at==pos and craw(at,len(q))==q;pos+=len(q);cr+=1
 assert pos==z
for r in ce['raw']:
 q=bytes.fromhex(r['bytes_hex']);assert craw(v(r['address']),len(q))==q and h(q)==r['sha256']
assert craw(0x10146b30,7)==b'Statue\0' and craw(0x10146e20,6)==b'Board\0'and craw(0x10146b04,3)==b'%s\0'
assert raw(0x101dad5c,6)!=craw(0x10146e20,6) # Exact original case mismatch; engine matching is outside this packet.
ct=(O/'client-1003d9e0.asm').read_text();bt=(O/'client-1003e0b0.asm').read_text()
assert ct.count('call   0x100808b0')==1 and 'call   0x100808b0'not in bt
assert ct.count('call   0x10008640')==bt.count('call   0x10008640')==2
assert 'je     0x1003db4b'in ct and 'jmp    0x1003e18b'in bt
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert [n['address'][2:]for n in notes]==primary and len(notes)==9
for n in notes:
 assert n['summary_ru']in contract and all(x in contract for x in n['details_ru'])
 for p in n['evidence_paths']:assert(R/p).is_file()
print('PASS',len(e['source_c']),'server C',len(e['ranges']),'server ASM',rows,'server rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(ce['ranges']),'client ASM',cr,'client rows',len(notes),'cards')
