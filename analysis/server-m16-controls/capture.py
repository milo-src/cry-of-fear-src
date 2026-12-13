"""Static original server evidence. Never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b);base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary={'10050ae0': [[268765920, 268766012]], '10050c20': [[268766240, 268766471]], '10050d10': [[268766480, 268766778]], '10050e40': [[268766784, 268766897]], '10050ec0': [[268766912, 268767093]], '10050f80': [[268767104, 268767820]], '10051250': [[268767824, 268768571]], '10051540': [[268768576, 268770401]], '10051c70': [[268770416, 268770604]], '10052050': [[268771408, 268771610]], '10052120': [[268771616, 268773336]], '100527e0': [[268773344, 268773639]], '10052940': [[268773696, 268774073]], '10052ac0': [[268774080, 268774326]], '10052bc0': [[268774336, 268774474]], '10052c50': [[268774480, 268774667]], '10052d10': [[268774672, 268774675]], '10052d20': [[268774688, 268774894]], '10052df0': [[268774896, 268774902]], '10052e10': [[268774928, 268774933]], '10052e20': [[268774944, 268774949]]}
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=list(primary),source_c=[],ranges=[],raw=[],support_documents=[])
for a,rs in primary.items():
 for lo,hi in rs:
  p=O/(f'{lo:08x}.asm');asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(B)],text=True);p.write_text(asm,encoding='utf8',newline='\n');pos=lo
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);q=bytes.fromhex(m[2]);assert at==pos and raw(at,len(q))==q;pos+=len(q)
  assert pos==hi
  e['ranges'].append(dict(entry='0x'+a,start=hex(lo),end_exclusive=hex(hi),**ref(p),binary_range_sha256=sha(raw(lo,hi-lo))))
 e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c')))
def keep(a,n,label):
 q=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=q.hex(),label=label));return q

e['literals']={}
def string(a):
 if hex(a)in e['literals']:return e['literals'][hex(a)]
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 value=keep(a,n+1,'literal').decode('cp1251')[:-1];e['literals'][hex(a)]=value;return value
identity=json.loads((O/'audit-identity.json').read_text(encoding='utf8'))
for filename in ['audit-identity.json','audit-lifecycle.json','audit-frame.json','audit-actions.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('raw',[])+d.get('raw_pins',[])+d.get('literals',[])+d.get('constants',[]):
  code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));assert raw(int(q['address'],16),len(code))==code;keep(int(q['address'],16),len(code),filename+' raw pin')
e['vtables']=[dict(address=t['vptr'],class_name=t['name'],slots=t['slots'])for t in identity['vtables']]
e['save_tables']=[dict(address=t['address'],owner=t['owner'],fields=[dict(record_va=f['address'],type_id=f['type'],offset=f['offset'],count=f['count'],flags=f['flags'],name=f['name'])for f in t['fields']])for t in identity['save_tables']]
e['exports']=identity['exports']
paths=['analysis/full-reverse-pass278-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/dlls/cbase.h']
for filename in ['audit-identity.json','audit-lifecycle.json','audit-frame.json','audit-actions.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('support_sources',[])+d.get('dependencies',[])+d.get('support',[]):
  path=q.get('path',q.get('source'))
  if path:paths.append(path)
e['support_documents']=[ref(R/p)for p in dict.fromkeys(paths)]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(p)for pattern in ['audit-*','fixtures_*','review-*.md']for p in sorted(O.glob(pattern)) if p.is_file()]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured21original bodies /21ranges /7781bytes; static only')
