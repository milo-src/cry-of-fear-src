"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10040460': [[268698720, 268698799]], '100407d0': [[268699600, 268699747]], '10040870': [[268699760, 268699844]], '10040f50': [[268701520, 268701847]], '100410a0': [[268701856, 268702086]], '10050050': [[268763216, 268763308]], '100500b0': [[268763312, 268763349]], '100500e0': [[268763360, 268763539]], '100501a0': [[268763552, 268763665]], '10050220': [[268763680, 268763730]], '10050260': [[268763744, 268764819]], '100506a0': [[268764832, 268764916]], '10050700': [[268764928, 268765494]], '10050940': [[268765504, 268765510]], '10050950': [[268765520, 268765747]], '10050a40': [[268765760, 268765878]], '10050ac0': [[268765888, 268765894]], '10050ad0': [[268765904, 268765909]]}
THUNKS={'10050ad0':0x10050050}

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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==18 and len(e['ranges'])==18
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==3425
 required_support={'analysis/full-reverse-pass277-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','external/hlsdk-portable/dlls/cbase.h','analysis/server-customdecal-senders/native_vm.py'}
 required_support|={(P/f'{kind}-{name}.{ext}').relative_to(R).as_posix()for kind,ext in [('audit','json'),('audit','md'),('review','md')]for name in ['identity','lifecycle','frame','nerd']}
 required_support|={(P/f'fixtures_{name}.{ext}').relative_to(R).as_posix()for ext in ['py','md']for name in ['lifecycle','frame','nerd']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(18)]}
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
 assert identity['primary_count']==4 and identity['primary_bytes']==109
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
 for name,key,count,size,range_count in [('identity','primary',4,109,4),('lifecycle','ranges',7,808,7),('frame','ranges',2,1641,2),('nerd','ranges',5,867,5)]:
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
 assert audited==PRIMARY and len(ins)==893 and all_decoded==ins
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
 assert tables['CLantern']['vptr']=='0x101b2024'and tables['CBasePlayerWeapon']['vptr']=='0x101a7804'
 assert len(tables['CLantern']['overrides'])==11
 for off,tar in [(8,0x1011f680),(0x38,0x1011ede0),(0x3c,0x1011e7a0),(0x180,0x10050ac0),(0x198,0x1011f5d0),(0x1cc,0x10050940)]:assert u32(0x101b2024+off)==tar
 for off in [0x1a4,0x1c0]:assert u32(0x101b2024+off)==u32(0x101a7804+off)
 save_fields=0
 for t in identity['save_tables']:
  for i,f in enumerate(t['fields']):
   at=int(t['address'],16)+16*i;assert int(f['address'],16)==at
   ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(at,16))
   assert(ty,nm,off,n,flags)==(f['type'],int(f['name_pointer'],16),int(f['offset'],16),f['count'],f['flags'])
   assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';save_fields+=1
 assert save_fields==53
 allfields=[f for t in identity['save_tables']for f in t['fields']]
 assert any(f['name']=='m_iDefaultAmmo'and f['offset']=='0x1f4'and f['type']==10 for f in allfields)
 # Existing CFlier identity and direct consumers: support only, not additional REVIEW.
 nerd=read(P/'audit-nerd.json');ni=nerd['identity'];assert ni['class_name']=='CFlier'and ni['export_name']=='monster_nerd'and ni['vptr']=='0x101afb7c'and ni['primary_is_virtual'] is False
 assert len(ni['slots'])==145
 targets=[]
 for i,q in enumerate(ni['slots']):
  assert int(q['offset'],16)==4*i and u32(0x101afb7c+4*i)==int(q['target'],16);targets.append(q['target'])
 assert not {q['entry']for q in nerd['ranges']}&set(targets)
 assert len(nerd['consumers'])==6
 for q in nerd['consumers']:
  a=int(q['call'],16);assert raw(a,1)==b'\xe8'and a+5+struct.unpack('<i',raw(a+1,4))[0]==int(q['target'],16)
  prev=next(x for x in index['functions']if x['address']==q['owner'])
  assert any(int(r['start'],16)<=a and a+5<=int(r['end'],16)+1 for r in prev['body']['ranges'])
 assert nerd['hit_sound_jump_table']==['0x100410c0','0x100410ef','0x1004111b','0x10041147']
 for i,a in enumerate(nerd['hit_sound_jump_table']):assert u32(0x10041188+4*i)==int(a,16)and int(a,16)in ins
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
 assert set(fixtures)=={'fixtures_lifecycle.py','fixtures_frame.py','fixtures_nerd.py'}
 for name,cases,steps,covered,total in [('lifecycle',3755,77329,208,208),('frame',596,39192,401,403),('nerd',1528,42069,242,242)]:
  f=fixtures['fixtures_'+name+'.py'];assert (f['cases'],f['steps'],f['covered_instructions'],f['total_instructions'])==(cases,steps,covered,total)
 assert fixtures['fixtures_frame.py']['uncovered']==['0x100502bf','0x1005055f']
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==18
 return dict(result='PASS',target_executed=False,primary_bodies=18,existing_source_c=18,new_reviewed=18,refined_existing=0,new_c=0,primary_ranges=18,primary_bytes=3425,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=18,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),vtable_slots=236,support_flier_vtable_slots=145,support_save_fields=53,native_subset_fixtures=fixtures,limits='All18primaryC/native bodies read. Lantern own methods and Flier remaining helpers; fixtures explicitly mock external calls, inherited behavior support-only. No original DLL/game execution, restored-source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
