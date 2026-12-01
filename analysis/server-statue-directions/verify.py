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
primary='10074030 100742f0 100743c0 10074490 10074560 10074630 10074700 100747d0 100748a0 10074970 10074a40 10074b10 10074be0 10074cb0 10074d80 10074e50 10074f20 100e8eb0'.split()
assert e['primary']==primary and e['accounting']==dict(new_primary=primary,updated_existing=[])
assert len(json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8')))==2305
assert e['baseline']['reviewed']==2305 and e['baseline']['pending']==6350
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
for nm,off in {'target':0x1cc,'classname':0,'sequence':0x12c,'frame':0x134,'animtime':0x138,'framerate':0x13c}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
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
for ai,helper in enumerate(['10075330','100753b0','10075430','100754b0']):
 for bases,blocked,opposite,dest,outname,backname in [(['100742f0','100743c0','10074490','10074560'],[1,3,4],2,4,'centre_to_back','up_to_centre'),(['10074630','10074700','100747d0','100748a0'],[1,2,4],3,1,'centre_to_left','right_to_centre'),(['10074970','10074a40','10074b10','10074be0'],[2,3,4],1,3,'centre_to_right','left_to_centre'),(['10074cb0','10074d80','10074e50','10074f20'],[1,2,3],4,2,'centre_to_up','back_to_centre')]:
  a=bases[ai];ops=ins(a);t=asm(a);start=v(a);z=next(v(r['end_exclusive'])for r in e['ranges']if r['entry']=='0x'+a)
  assert z-start in [195,196]and raw(z-2,2)==b'\x5e\xc3'
  cmps=[int(m[1],16)for _,s in ops if(m:=re.fullmatch(r'cmp\s+eax,0x([0-9a-f]+)',s))]
  assert cmps[:3]==blocked
  for _,s in ops:
   if s.startswith('je '):assert s.split()[-1]in [hex(z-2),hex(start+(122 if z-start==196 else 121))]
  assert t.count('mov    eax,DWORD PTR [esi+0x100]')==1
  assert t.count('call   0x'+helper)==2 and t.count('call   0x100fc9f0')==2 and t.count('jmp    0x10074030')==2
  assert '0x'+format(opposite,'x')in t
  names=[literal(v(m[1]))for _,s in ops if(m:=re.fullmatch(r'push\s+0x(101[a-f][0-9a-f]{4})',s))]
  assert names==[backname,'statue_puzzle/statue_move.wav',outname,'statue_puzzle/statue_move.wav']
  calls=[(addr,s)for addr,s in ops if s.startswith('call ')];assert[s for _,s in calls]==['call   0x'+helper,'call   0x100fc9f0']*2
  stores=[(addr,int(m[1],16))for addr,s in ops if(m:=re.fullmatch(r'mov\s+DWORD PTR \[esi\+0x100\],0x([0-9a-f]+)',s))]
  assert[s for _,s in stores]==[0,dest]and calls[1][0]<stores[0][0]<calls[2][0]<calls[3][0]<stores[1][0]
  assert t.count('0x3f4ccccd')==2 and t.count('0x3f800000')==2 and t.count('push   0x64')==2 and t.count('push   0x4')==2
  for addr,s in ops:
   if s=='jmp    0x10074030':assert raw(addr-1,1)==b'\x5e'and raw(addr,1)==b'\xe9'
for a in ['10075330','100753b0','10075430','100754b0']:
 t=asm(a);assert 'cmp    eax,0xffffffff'in t and 'cmp    DWORD PTR [esi+0xfc],0x0'in t
 assert t.count('ret    0x4')==2 and 'call   0x1000e9b0'in t and 'call   0x1000e9e0'in t
 assert 'mov    DWORD PTR [ecx+0x134],0x0'in t and 'mov    DWORD PTR [eax+0x12c],0x0'in t
 assert literal(0x101a988c)=='%s has no sequence named:%f\n'
t=asm('10074030');ops=ins('10074030');calls=[s for _,s in ops if s.startswith('call ')]
assert calls==['call   0x10118460']*5+['call   0x10073e50','call   0x10073eb0','call   0x10073f10','call   0x10073f70','call   0x10118460','call   DWORD PTR [edx+0xe8]']
assert[int(m[1],16)for _,s in ops if(m:=re.fullmatch(r'cmp\s+DWORD PTR \[eax\+0x100\],0x([0-9a-f]+)',s))]==[2,1,1,4]
assert t.index('mov    esi,eax')<t.index('test   eax,eax')and raw(0x10074112,10)==bytes.fromhex('6a035050ff92e8000000')
assert raw(0x10074030,1)==b'\x55'and raw(0x10074122,1)==b'\xc3'
outer=[0x100e8ec7,0x100e8f8e,0x100e9055,0x100e911c]
arms=[[0x100e8eda,0x100e8f07,0x100e8f34,0x100e8f61],[0x100e8fa1,0x100e8fce,0x100e8ffb,0x100e9028],[0x100e9068,0x100e9095,0x100e90c2,0x100e90ef],[0x100e912f,0x100e915c,0x100e9185,0x100e91ae]]
for tab,targets in zip(e['dispatch_tables'],[outer,*arms]):assert[v(x)for x in tab['targets']]==targets and raw(v(tab['address']),16)==struct.pack('<4I',*targets)
ops=ins('100e8eb0');assert raw(0x100e8eb3,15)==bytes.fromhex('8b450c4883f8030f8713030000ff24')
targets=[['10074cb0','10074970','100742f0','10074630'],['10074d80','10074a40','100743c0','10074700'],['10074e50','10074b10','10074490','100747d0'],['10074f20','10074be0','10074560','100748a0']]
factories=['10073e50','10073eb0','10073f10','10073f70']
for ai,starts in enumerate(arms):
 for di,start in enumerate(starts):
  end=starts[di+1]if di<3 else(outer[ai+1]if ai<3 else 0x100e91d7)
  block=[s for p,s in ops if start<=p<end]
  assert[s for s in block if s.startswith('call ')]==['call   0x10118460','call   0x'+factories[ai],'call   0x'+targets[ai][di]]
  assert block.count('mov    ecx,eax')==1 and block[-1]=='ret    0x8'
  assert any(s.startswith('je ')and s.endswith('0x100e91d3')for s in block)
assert asm('100e8eb0').count('ret    0x8')==16
command=(O/'bounded-1001cb87.asm').read_text();assert literal(0x101a8da0)=='movestatue'
assert command.index('push   0x2\n')<command.index('push   0x1\n')<command.index('call   0x100125e0')<command.index('call   0x100e8eb0')
assert command.count('call   0x1016b55e')==2 and command.count('call   DWORD PTR ds:0x10223094')==2
api={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x10223094,'pfnCmd_Argv'),(0x10223060,'pfnEntOffsetOfPEntity'),(0x10223070,'pfnGetModelPtr'),(0x10222fbc,'pfnEmitSound')]:assert api[a]==n
complete=asm('10075a20');assert complete.count('ret    0x10')==1 and 'mov    ecx,esi'in complete and 'push   0x3'in complete
assert raw(0x10075a82,11)==bytes.fromhex('6a03570388980000005751')and 'call   0x10101ff0'in complete
listing=subprocess.check_output(e['direct_scan_command'],text=True);assert h(listing.encode())==e['direct_scan_listing_sha256'];found=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in primary:
  a=v(m[1]);q=bytes.fromhex(m[2])
  if len(q)==5 and q[0]in(0xe8,0xe9):
   assert raw(a,5)==q and(a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(m[4]);found.append(dict(address=hex(a),target='0x'+m[4],bytes_hex=q.hex()))
assert found==e['native_direct_callers']and len(found)==49
assert[x for x in found if x['target']=='0x100e8eb0']==[dict(address='0x1001cbc8',target='0x100e8eb0',bytes_hex='e8e3c20c00')]
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert[n['address'][2:]for n in notes]==primary and len(notes)==18
for n in notes:assert n['summary_ru']in contract and all(x in contract for x in n['details_ru'])and all((R/p).is_file()for p in n['evidence_paths'])
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
