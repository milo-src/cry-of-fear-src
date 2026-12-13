"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10050ae0': [[268765920, 268766012]], '10050c20': [[268766240, 268766471]], '10050d10': [[268766480, 268766778]], '10050e40': [[268766784, 268766897]], '10050ec0': [[268766912, 268767093]], '10050f80': [[268767104, 268767820]], '10051250': [[268767824, 268768571]], '10051540': [[268768576, 268770401]], '10051c70': [[268770416, 268770604]], '10052050': [[268771408, 268771610]], '10052120': [[268771616, 268773336]], '100527e0': [[268773344, 268773639]], '10052940': [[268773696, 268774073]], '10052ac0': [[268774080, 268774326]], '10052bc0': [[268774336, 268774474]], '10052c50': [[268774480, 268774667]], '10052d10': [[268774672, 268774675]], '10052d20': [[268774688, 268774894]], '10052df0': [[268774896, 268774902]], '10052e10': [[268774928, 268774933]], '10052e20': [[268774944, 268774949]]}
THUNKS={'10052e10':0x10050ae0,'10052e20':0x10050ae0}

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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==21 and len(e['ranges'])==21
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==7781
 required_support={'analysis/full-reverse-pass278-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','external/hlsdk-portable/dlls/cbase.h','analysis/server-customdecal-senders/native_vm.py'}
 required_support|={(P/f'{kind}-{name}.{ext}').relative_to(R).as_posix()for kind,ext in [('audit','json'),('audit','md'),('review','md')]for name in ['identity','lifecycle','frame','actions']}
 required_support|={(P/f'fixtures_{name}.{ext}').relative_to(R).as_posix()for ext in ['py','md']for name in ['lifecycle','frame','actions']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(21)]}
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
 identity=read(P/'audit-identity.json');assert identity['binary_sha256']==digest and identity['target_executed'] is False
 assert identity['primary_count']==5 and identity['primary_bytes']==111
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
 for name,key,count,size,range_count in [('identity','primary',5,111,5),('lifecycle','ranges',8,2769,8),('frame','ranges',3,2218,3),('actions','ranges',5,2683,5)]:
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
 assert audited==PRIMARY and len(ins)==1879 and all_decoded==ins
 points=[]
 for d in audits:
  for q in d.get('semantic_points',[])+d.get('points',[]):
   a=int(q['address'],16);assert ins[a]==q.get('exact_instruction',q.get('instruction')),(q,ins.get(a));points.append(q)
 # Native RTTI, every slot and every actual parent delta.
 assert len(identity['vtables'])==2 and sum(len(t['slots'])for t in identity['vtables'])==236
 for t in identity['vtables']:
  vt=int(t['vptr'],16);col=int(t['col'],16);td=int(t['type_descriptor'],16);chd=int(t['chd'],16);bca=int(t['base_array'],16)
  assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert raw(td+8,len(t['name'])+7)==('.?AV'+t['name']+'@@\0').encode()
  assert u32(chd+8)==len(t['bases']) and u32(chd+12)==bca
  for i,q in enumerate(t['bases']):
   bd=int(q['address'],16);bt=int(q['type'],16);assert u32(bca+4*i)==bd and u32(bd)==bt
   assert raw(bd,24)==bytes.fromhex(q['bytes_hex']) and raw(bt+8,len(q['name'])+1)==q['name'].encode()+b'\0'
  for i,q in enumerate(t['slots']):assert int(q['offset'],16)==4*i and u32(vt+4*i)==int(q['target'],16)
  if 'comparison_vptr'in t:
   par=int(t['comparison_vptr'],16);parent=next(p for p in identity['vtables']if p['vptr']==t['comparison_vptr']);delta=[(4*i,u32(vt+4*i),u32(par+4*i))for i in range(min(len(t['slots']),len(parent['slots'])))if u32(vt+4*i)!=u32(par+4*i)]
   assert delta==[(int(q['offset'],16),int(q['target'],16),int(q['parent'],16))for q in t['overrides']]
   assert t.get('appended_slots',[])==t['slots'][len(parent['slots']):]
  assert int(t['boundary_address'],16)==vt+4*len(t['slots']) and u32(int(t['boundary_address'],16))==int(t['next_dword'],16)
 tables={t['name']:t for t in identity['vtables']}
 assert tables['CM16']['vptr']=='0x101b2264'and tables['CBasePlayerWeapon']['vptr']=='0x101a7804'
 assert len(tables['CM16']['overrides'])==20
 for off,tar in [(0x38,0x1011f2c0),(0x3c,0x1011eae0),(0x12c,0x10051250),(0x130,0x10050f80),(0x180,0x10052df0),(0x1c4,0x10052d10)]:assert u32(0x101b2264+off)==tar
 save_fields=0
 for t in identity['save_tables']:
  for i,f in enumerate(t['fields']):
   at=int(t['address'],16)+16*i;assert int(f['address'],16)==at
   ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(at,16))
   assert(ty,nm,off,n,flags)==(f['type'],int(f['name_pointer'],16),int(f['offset'],16),f['count'],f['flags'])
   assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';save_fields+=1
 assert save_fields==54
 allfields=[f for t in identity['save_tables']for f in t['fields']]
 assert any(f['name']=='m_iDefaultAmmo'and f['offset']=='0x1f4'and f['type']==10 for f in allfields)
 own=next(t for t in identity['save_tables']if t['owner']=='CM16');assert own['address']=='0x1021b730'and len(own['fields'])==1
 assert (own['fields'][0]['name'],own['fields'][0]['offset'],own['fields'][0]['type'])==('b_BurstMode','0x200',12)
 assert len(identity['player_field_descriptors'])==3
 for f in identity['player_field_descriptors']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
 # Exact export-directory lookup, including ordinal and factory jump targets.
 ex=base+struct.unpack_from('<I',b,opt+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(ex,40))
 for q in identity['exports']:
  found=[]
  for i in range(ed[7]):
   nm=base+u32(base+ed[9]+4*i)
   if raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0':
    ordinal=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0];found.append((ed[5]+ordinal,base+u32(base+ed[8]+4*ordinal)))
  assert found==[(q['ordinal'],int(q['address'],16))]
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr)
  f=json.loads(result.stdout);assert f.get('result','PASS')=='PASS'and f['target_executed'] is False;fixtures[path.name]=f
 assert set(fixtures)=={'fixtures_lifecycle.py','fixtures_frame.py','fixtures_actions.py'}
 for name,cases,steps,covered,total in [('lifecycle',5168,224607,689,689),('frame',629,54075,515,517),('actions',976,257730,633,633)]:
  f=fixtures['fixtures_'+name+'.py'];assert (f['cases'],f['steps'],f['covered_instructions'],f['total_instructions'])==(cases,steps,covered,total)
 assert fixtures['fixtures_frame.py']['uncovered']==['0x10051826','0x10051b22']
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==21
 return dict(result='PASS',target_executed=False,primary_bodies=21,existing_source_c=21,new_reviewed=21,refined_existing=0,new_c=0,primary_ranges=21,primary_bytes=7781,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=21,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),vtable_slots=236,support_save_fields=54,native_subset_fixtures=fixtures,limits='All21primaryC/native bodies read. CM16 controls and factory identity; fixtures explicitly mock external calls, inherited behavior support-only. No original DLL/game execution, restored-source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
