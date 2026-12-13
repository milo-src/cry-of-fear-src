"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'1011e820': [[269608992, 269609041]], '1011e860': [[269609056, 269609105]], '1011e8a0': [[269609120, 269609169]], '1011e8e0': [[269609184, 269609233]], '1011e920': [[269609248, 269609297]], '1011e960': [[269609312, 269609361]], '1011e9a0': [[269609376, 269609425]], '1011e9e0': [[269609440, 269609489]], '1011eae0': [[269609696, 269609745]], '1011eb20': [[269609760, 269609809]], '1011eb60': [[269609824, 269609873]], '1011eba0': [[269609888, 269609937]], '1011ebe0': [[269609952, 269610001]], '1011ec20': [[269610016, 269610065]], '1011ec60': [[269610080, 269610129]], '1011eea0': [[269610656, 269610751]], '1011ef00': [[269610752, 269610847]], '1011ef60': [[269610848, 269610943]], '1011efc0': [[269610944, 269611039]], '1011f020': [[269611040, 269611135]], '1011f080': [[269611136, 269611231]], '1011f0e0': [[269611232, 269611327]], '1011f140': [[269611328, 269611423]], '1011f2c0': [[269611712, 269611807]], '1011f320': [[269611808, 269611903]], '1011f380': [[269611904, 269611999]], '1011f3e0': [[269612000, 269612095]], '1011f440': [[269612096, 269612191]], '1011f4a0': [[269612192, 269612287]], '1011f500': [[269612288, 269612383]]}
THUNKS={}

def verify():
 e=read(P/'evidence.json');b=Path(e['binary']).read_bytes()
 digest='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 assert e['sha256']==sha(b)==digest and e['target_executed'] is False
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 machine,count=struct.unpack_from('<HH',b,nt+4);assert machine==0x14c
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(count)]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in e['source_c']+e['support_documents']+e['ranges']:
  assert sha((R/q['path']).read_bytes())==q['sha256'],q['path']
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==30 and len(e['ranges'])==30
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==2160
 required_support={'analysis/full-reverse-pass279-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','external/hlsdk-portable/dlls/cbase.h','analysis/server-customdecal-senders/native_vm.py'}
 required_support|={(P/f'{kind}-{name}.{ext}').relative_to(R).as_posix()for kind,ext in [('audit','json'),('audit','md'),('review','md')]for name in ['a','b','c']}
 required_support|={(P/f'fixtures_{name}.{ext}').relative_to(R).as_posix()for ext in ['py','md']for name in ['a','b','c']}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['metadata.json','metadata.md','capture_metadata.py','review-root.md','portability.json','author_capture_a.py','author_capture_b.py','author_capture_c.py']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(30)]}
 assert required_support <= {q['path']for q in e['support_documents']}
 ins={};rows=0
 expected=[(a,lo,hi)for a,rs in PRIMARY.items()for lo,hi in rs]
 for q,(a,lo,end) in zip(e['ranges'],expected):
  assert(q['entry'],q['start'],q['end_exclusive'])==('0x'+a,hex(lo),hex(end))
  assert q['binary_range_sha256']==sha(raw(lo,end-lo));pos=lo
  for line in (R/q['path']).read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code);rows+=1
   fields=line.split('\t')
   if len(fields)>=3 and re.fullmatch('[0-9a-f]{8}:',fields[0]):ins[int(fields[0][:-1],16)]=' '.join(fields[2].split())
  assert pos==end
 for q in e['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 index=read(R/'decompiled/server/partial-pass/index.json');assert index['target_sha256']==digest
 for folder,addresses in [('rea',list(PRIMARY))]:
  d=P/folder;assert read(d/'verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
  request=read(d/'request.json');assert request['sha256']==digest and request['target_executed'] is False
  assert request['queries']==[dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a))for a in addresses]
  records=read(d/'evidence.json')['records'];assert len(records)==len(addresses)
  for i,(a,rs) in enumerate((a,PRIMARY[a])for a in addresses):
   q=read(d/f'{i:03d}-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info'
   assert q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==digest
   assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
   info=q['normalized_result'];body=info['body'];assert info['entrypoint']=='0x'+a
   assert body['ranges']==[dict(start=hex(lo),end=hex(hi-1))for lo,hi in rs]
   assert body['available'] and body['contains_entry'] and body['non_contiguous']==(len(rs)>1)
   assert body['total_bytes']==sum(hi-lo for lo,hi in rs) and body['span_bytes']==rs[-1][1]-rs[0][0]
   prev=next(x for x in index['functions']if x['address']=='0x'+a);c=next(c for c in e['source_c']if c['entry']=='0x'+a)
   assert c['entry']==prev['address'] and c['sha256']==prev['sha256'] and prev['body']['ranges']==body['ranges']
   assert c['path']==f'decompiled/server/partial-pass/functions/0x{a}.c' and c['primary'] is True
   if a in THUNKS:assert info['classification']['thunk'] and info['classification']['thunk_target']==hex(THUNKS[a])
 # Independently decode all direct transfers and ensure internal destinations are instruction starts.
 calls=[];branches=[]
 for at,text in ins.items():
  op=raw(at,1)[0];target=None
  if op in [0xe8,0xe9]:target=at+5+struct.unpack('<i',raw(at+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:target=at+2+struct.unpack('<b',raw(at+1,1))[0]
  elif op==0x0f and 0x80<=raw(at+1,1)[0]<=0x8f:target=at+6+struct.unpack('<i',raw(at+2,4))[0]
  if target is not None:
   assert text.endswith(hex(target)),(hex(at),text,hex(target))
   (calls if op==0xe8 else branches).append((at,target))
   for a,lo,end in expected:
    if lo<=target<end:assert target in ins

 u32=lambda a:struct.unpack('<I',raw(a,4))[0]
 audited={};all_decoded={}
 def native_audit(q,a,end,code,asm):
  assert raw(a,end-a)==code and sha(code)==q['native_sha256']
  pos=a;decoded={}
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);bc=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bc))==bc;pos+=len(bc)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):decoded[int(fs[0][:-1],16)]=' '.join(fs[2].split())
  assert pos==end
  for at,t in decoded.items():assert ins[at]==t
  assert decoded=={int(x['address'],16):x['instruction']for x in q['instructions']}
  all_decoded.update(decoded)
  return decoded
 audits=[]
 for name,key,count,size,range_count in [(g,'ranges',10,720,10)for g in ['a','b','c']]:
  d=read(P/f'audit-{name}.json');audits.append(d)
  assert d['binary_sha256']==digest and d['target_executed'] is False
  found={};total=0
  for q in d[key]:
   entry=q['entry'][2:];a=int(q.get('start',q['entry']),16);end=int(q['end_exclusive'],16)
   code=bytes.fromhex(q.get('native_hex',q.get('raw_hex')));assert len(code)==q.get('bytes',q.get('size'))
   native_audit(q,a,end,code,q['assembly']);total+=len(code)
   source=q.get('source',q.get('canonical_C'));assert sha((R/source).read_bytes())==q.get('source_sha256',q.get('C_sha256'))
   assert entry not in audited;found.setdefault(entry,[]).append([a,end])
  assert (len(found),total,len(d[key]))==(count,size,range_count)
  for a,rs in found.items():assert PRIMARY[a]==rs
  audited.update(found)
  for q in d.get('support_sources',[])+d.get('dependencies',[])+d.get('support',[]):
   path=q.get('path',q.get('source'))
   if path:assert sha((R/path).read_bytes())==q.get('sha256',q.get('source_sha256'))
  for q in d.get('raw',[])+d.get('raw_pins',[])+d.get('constants',[])+d.get('literals',[]):
   code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));assert raw(int(q['address'],16),len(code))==code
 assert audited==PRIMARY and len(ins)==900 and all_decoded==ins
 points=[]
 for d in audits:
  for q in d.get('semantic_points',[])+d.get('points',[]):
   a=int(q['address'],16);assert ins[a]==q.get('exact_instruction',q.get('instruction')),(q,ins.get(a));points.append(q)
 # Independent metadata check is implemented below, with exact descriptor and RTTI binding.
 metadata=read(P/'metadata.json');assert metadata['binary_sha256']==digest and metadata['target_executed'] is False
 assert len(metadata['classes'])==15
 for q in metadata['raw']:
  bc=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bc))==bc
 fields=linked=0;paired=set()
 def occurrences(code):
  hits=[]
  for sec in sections:
   at=b.find(code,sec[4],sec[4]+sec[3])
   while at>=0:
    hits.append(dict(file_offset=at,address=hex(base+sec[2]+at-sec[4])));at=b.find(code,at+1,sec[4]+sec[3])
  return hits
 sizes=list(struct.unpack('<18I',raw(0x1021b140,72)));assert sizes==metadata['generic_sizes']
 for q in metadata['classes']:
  wr=int(q['save'],16);rd=int(q['restore'],16);table=int(q['table'],16);section=int(q['section_pointer'],16);name=q['section_name']
  assert hex(wr)[2:]in PRIMARY and hex(rd)[2:]in PRIMARY;paired.update([wr,rd])
  assert raw(section,len(name)+1)==name.encode()+b'\0'
  assert ins[rd+0x1a]=='push '+hex(q['count']) and ins[wr+0x22]=='push '+hex(q['count'])
  assert ins[rd+0x1c]==ins[wr+0x24]=='push '+hex(table)
  assert ins[rd+0x22]==ins[wr+0x36]=='push '+hex(section)
  assert ins[rd+9]=='call 0x1011e7a0' and ins[rd+0x27]=='call 0x10117010'
  assert ins[wr+0xb]=='call 0x1011ede0' and ins[wr+0x44]==ins[wr+0x54]=='call 0x1011adc0'
  assert len(q['fields'])==q['count']
  overlap=[]
  for i,f in enumerate(q['fields']):
   at=table+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(at,16));assert (hex(at),ty,hex(nm),hex(off),n,flags)==(f['record_va'],f['type_id'],f['name_pointer'],f['offset'],f['count'],f['flags'])
   assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';assert f['generic_bytes']==sizes[ty]*n;fields+=1
   for j,g in enumerate(q['fields'][:i]):
    gl=int(g['offset'],16);lo=max(off,gl);hi=min(off+sizes[ty]*n,gl+g['generic_bytes'])
    if lo<hi:overlap.append(dict(first=j,second=i,start=hex(lo),end_exclusive=hex(hi),identical_descriptor=raw(at,16)==raw(table+16*j,16)))
  assert q['overlaps']==overlap
  assert q['entry_pointer_occurrences']=={k:occurrences(struct.pack('<I',a))for k,a in [('save',wr),('restore',rd)]}
  assert q['rtti_name_occurrences']=={tag:occurrences((tag+name+'@@\0').encode())for tag in ['.?AV','.?AU']}
  pairhits=occurrences(struct.pack('<II',wr,rd));assert [x['address']for x in pairhits]==[x['save_slot']for x in q['vtables']]
  linked+=bool(q['vtables'])
  for t in q['vtables']:
   vt=int(t['vptr'],16);col=int(t['col'],16);td=int(t['type_descriptor'],16);chd=int(t['chd'],16)
   assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
   assert t['type_name']=='.?AV'+name+'@@' and raw(td+8,len(t['type_name'])+1)==t['type_name'].encode()+b'\0'
   assert u32(vt+0x38)==wr and u32(vt+0x3c)==rd and (hex(vt+0x38),hex(vt+0x3c))==(t['save_slot'],t['restore_slot'])
 assert fields==34 and linked==7 and len(paired)==30
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr)
  f=json.loads(result.stdout);assert f.get('result','PASS')=='PASS'and f['target_executed'] is False;fixtures[path.name]=f
 assert set(fixtures)=={'fixtures_a.py','fixtures_b.py','fixtures_c.py'}
 for g,cases,steps in [('a',10255,205010),('b',700,14050),('c',3840,76800)]:
  f=fixtures['fixtures_'+g+'.py'];assert (f['cases'],f['steps'],f['covered_instructions'],f['total_instructions'])==(cases,steps,300,300)
 for q in read(P/'portability.json')['artifacts']:assert sha((R/q['portable_path']).read_bytes())==q['portable_sha256']
 bf=read(P/'audit-b.json')['fixtures']
 assert sha((R/bf['script']).read_bytes())==bf['script_sha256'] and sha((R/bf['report']).read_bytes())==bf['report_sha256']
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==30
 return dict(result='PASS',target_executed=False,primary_bodies=30,existing_source_c=30,new_reviewed=30,refined_existing=0,new_c=0,primary_ranges=30,primary_bytes=2160,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=30,direct_calls=len(calls),direct_branches=len(branches),instruction_checkpoints=len(points),section_bindings=15,save_descriptors=fields,rtti_linked_pairs=linked,section_only_pairs=15-linked,native_subset_fixtures=fixtures,limits='All30 C/native bodies read individually. Explicit mocked external calls; whole serializer and gameplay runtime parity not claimed. Eight CS section literals have no proven runtime class attachment. Static analysis only, not restored source.')

if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
