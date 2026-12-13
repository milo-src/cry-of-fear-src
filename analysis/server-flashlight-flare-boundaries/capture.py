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
primary={'1003e780': [[268691328, 268691779]], '1003f520': [[268694816, 268694821]], '1003f530': [[268694832, 268694924]], '1003f5f0': [[268695024, 268695032]], '1003f670': [[268695152, 268695225]], '1003f6c0': [[268695232, 268695411]], '1003f780': [[268695424, 268695537]], '1003f800': [[268695552, 268695624]], '1003f850': [[268695632, 268696667]], '1003fc60': [[268696672, 268696682]], '1003fc70': [[268696688, 268696762]], '1003fce0': [[268696800, 268696858], [268697664, 268697872]], '1003fd20': [[268696864, 268696867]], '1003fd30': [[268696880, 268697357]], '1003ff10': [[268697360, 268697606]], '10040210': [[268698128, 268698272]], '100402a0': [[268698272, 268698278]], '100402c0': [[268698304, 268698309]]}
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
for filename in ['audit-identity.json','audit-lifecycle.json','audit-frame.json','audit-flare.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('raw',[])+d.get('raw_pins',[])+d.get('literals',[])+d.get('constants',[]):
  code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));assert raw(int(q['address'],16),len(code))==code;keep(int(q['address'],16),len(code),filename+' raw pin')
e['vtables']=[dict(address=t['vptr'],class_name=t['name'],slots=t['slots'])for t in identity['vtables']]
e['save_tables']=[dict(address=t['address'],owner=t['owner'],fields=[dict(record_va=f['address'],type_id=f['type'],offset=f['offset'],count=f['count'],flags=f['flags'],name=f['name'])for f in t['fields']])for t in identity['save_tables']]
e['exports']=identity['exports']
paths=['analysis/full-reverse-pass276-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/dlls/cbase.h']
for filename in ['audit-identity.json','audit-lifecycle.json','audit-frame.json','audit-flare.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('support_sources',[])+d.get('dependencies',[])+d.get('support',[]):
  path=q.get('path',q.get('source'))
  if path:paths.append(path)
e['support_documents']=[ref(R/p)for p in dict.fromkeys(paths)]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(p)for pattern in ['audit-*','fixtures_*','review-*.md']for p in sorted(O.glob(pattern)) if p.is_file()]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured18original bodies /19ranges /3259bytes; static only')
