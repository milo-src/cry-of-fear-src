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
primary={'1002b730': [[268613424, 268613516]], '1002b790': [[268613520, 268613523]], '1002b7a0': [[268613536, 268615334]], '1002beb0': [[268615344, 268615381]], '1002bee0': [[268615392, 268615439]], '1002bf10': [[268615440, 268615489]], '1002bf50': [[268615504, 268615599]], '1002bfb0': [[268615600, 268615721]], '1002c030': [[268615728, 268615931]], '1002c100': [[268615936, 268616237]], '1002c230': [[268616240, 268616245]]}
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
for q in identity['raw']:keep(int(q['address'],16),q['size'],q['label'])
e['vtables']=[dict(address=t['vptr'],class_name=t['name'],slots=t['slots'])for t in identity['vtables']]
e['save_tables']=[dict(address=t['address'],fields=[dict(record_va=f['address'],type_id=f['type'],name=f['name'],offset=f['offset'],count=f['count'],flags=f['flags'])for f in t['descriptors']])for t in identity['save_tables']]
e['exports']=identity['exports']
string(0x101a9af4)
for filename in ['audit-keys.json','audit-behavior.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('raw',[])+d.get('literals',[])+d.get('constants',[]):
  code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));keep(int(q['address'],16),len(code),filename+' raw pin')
paths=['analysis/full-reverse-pass273-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/studio.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md','analysis/server-studio-events/contract.md','analysis/server-customdecal-senders/native_vm.py']
paths +=[f'decompiled/server/partial-pass/functions/0x{a}.c' for a in ['1000aba0','1000dba0','1000ea60','1000eaa0','10117010','1011adc0','10116990','1011a030','1000e1f0','1000e9b0','1000e9e0','1000f3e0','1000f530']]
for filename in ['audit-keys.json','audit-behavior.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'));paths +=[q['path']for q in d.get('support_sources',[])+d.get('dependencies',[]) if 'path'in q]
e['support_documents']=[ref(R/p)for p in dict.fromkeys(paths)]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-root.md','audit-root.json','audit-identity.md','audit-identity.json','audit-keys.md','audit-keys.json','audit-behavior.md','audit-behavior.json']]
e['support_documents'] += [ref(p)for p in sorted(O.glob('fixtures_*')) if p.is_file()]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 11 original cutscene model bodies / 2751 bytes; static only')
