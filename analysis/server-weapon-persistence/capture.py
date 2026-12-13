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
primary={'1011e820': [[269608992, 269609041]], '1011e860': [[269609056, 269609105]], '1011e8a0': [[269609120, 269609169]], '1011e8e0': [[269609184, 269609233]], '1011e920': [[269609248, 269609297]], '1011e960': [[269609312, 269609361]], '1011e9a0': [[269609376, 269609425]], '1011e9e0': [[269609440, 269609489]], '1011eae0': [[269609696, 269609745]], '1011eb20': [[269609760, 269609809]], '1011eb60': [[269609824, 269609873]], '1011eba0': [[269609888, 269609937]], '1011ebe0': [[269609952, 269610001]], '1011ec20': [[269610016, 269610065]], '1011ec60': [[269610080, 269610129]], '1011eea0': [[269610656, 269610751]], '1011ef00': [[269610752, 269610847]], '1011ef60': [[269610848, 269610943]], '1011efc0': [[269610944, 269611039]], '1011f020': [[269611040, 269611135]], '1011f080': [[269611136, 269611231]], '1011f0e0': [[269611232, 269611327]], '1011f140': [[269611328, 269611423]], '1011f2c0': [[269611712, 269611807]], '1011f320': [[269611808, 269611903]], '1011f380': [[269611904, 269611999]], '1011f3e0': [[269612000, 269612095]], '1011f440': [[269612096, 269612191]], '1011f4a0': [[269612192, 269612287]], '1011f500': [[269612288, 269612383]]}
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
for group in ['a','b','c']:
 q=subprocess.run([sys.executable,'-X','utf8',str(O/f'author_capture_{group}.py')],capture_output=True,text=True,encoding='utf8');assert q.returncode==0,(q.stdout,q.stderr)
subprocess.run([sys.executable,'-X','utf8',str(O/'capture_metadata.py')],check=True)
metadata=json.loads((O/'metadata.json').read_text(encoding='utf8'))
for filename in ['metadata.json','audit-a.json','audit-b.json','audit-c.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('raw',[]):
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code;keep(int(q['address'],16),len(code),filename+' raw pin')
e['save_tables']=[dict(address=t['table'],owner=t['section_name'],fields=t['fields'])for t in metadata['classes']]
e['vtables']=[dict(address=t['vptr'],class_name=q['section_name'],slots=[dict(offset='0x38',target=q['save']),dict(offset='0x3c',target=q['restore'])])for q in metadata['classes']for t in q['vtables']]
paths=['analysis/full-reverse-pass279-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/dlls/cbase.h']
for filename in ['metadata.json','audit-a.json','audit-b.json','audit-c.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('dependencies',[])+d.get('support',[]):
  path=q.get('path',q.get('source'))
  if path:paths.append(path)
e['support_documents']=[ref(R/p)for p in dict.fromkeys(paths)]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(p)for pattern in ['audit-*','fixtures_*','review-*.md','metadata.json','metadata.md','capture_metadata.py','author_capture_*.py','portability.json']for p in sorted(O.glob(pattern)) if p.is_file()]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured30original bodies /30ranges /2160bytes; static only')
