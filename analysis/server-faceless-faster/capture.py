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
primary={'100393e0': [[268669920, 268670012]], '10039440': [[268670016, 268670098]], '100394a0': [[268670112, 268670194]], '10039500': [[268670208, 268670213]], '10039510': [[268670224, 268670229]], '10039520': [[268670240, 268670257]], '10039540': [[268670272, 268670871]], '100397a0': [[268670880, 268670978]], '10039810': [[268670992, 268671346]], '10039980': [[268671360, 268671459]], '100399f0': [[268671472, 268671672]], '10039ac0': [[268671680, 268671732]], '10039b00': [[268671744, 268672075]], '10039c50': [[268672080, 268672571]], '10039e40': [[268672576, 268672581]], '10039e50': [[268672592, 268672684]], '10039eb0': [[268672688, 268672770]], '10039f10': [[268672784, 268672866]], '10039f70': [[268672880, 268672885]], '10039f80': [[268672896, 268672901]], '10039f90': [[268672912, 268672929]], '10039fb0': [[268672944, 268673543]], '1003a210': [[268673552, 268673782]], '1003a310': [[268673808, 268673906]], '1003a380': [[268673920, 268674584]], '1003a620': [[268674592, 268674691]], '1003a690': [[268674704, 268674947]], '1003a790': [[268674960, 268675012]], '1003a7d0': [[268675024, 268675355]], '1003a920': [[268675360, 268675851]], '1003ab10': [[268675856, 268675978]], '1003ab90': [[268675984, 268675989]], '1003ca00': [[268683776, 268683868]], '1003ca60': [[268683872, 268683954]], '1003cac0': [[268683968, 268684050]], '1003cb20': [[268684064, 268684069]], '1003cb30': [[268684080, 268684085]], '1003cb40': [[268684096, 268684113]], '1003cb60': [[268684128, 268684210]], '1003cbc0': [[268684224, 268684885]], '1003ce60': [[268684896, 268685126]], '1003cf60': [[268685152, 268685163]], '1003cf90': [[268685200, 268685554]], '1003d100': [[268685568, 268685667]], '1003d170': [[268685680, 268685948]], '1003d280': [[268685952, 268686004]], '1003d2c0': [[268686016, 268686347]], '1003d410': [[268686352, 268686843]], '1003d600': [[268686848, 268686984]], '1003d690': [[268686992, 268686997]]}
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
e['save_tables']=[]
e['exports']=identity['exports']
for filename in ['audit-faceless.json','audit-variant.json','audit-faster.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('raw',[])+d.get('raw_pins',[])+d.get('literals',[])+d.get('constants',[]):
  code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));keep(int(q['address'],16),len(code),filename+' raw pin')
paths=['analysis/full-reverse-pass275-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/studio.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md','analysis/server-studio-events/contract.md','analysis/server-customdecal-senders/native_vm.py']
for filename in ['audit-faceless.json','audit-variant.json','audit-faster.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'));paths +=[q['path']for q in d.get('support_sources',[])+d.get('dependencies',[]) if 'path'in q]
 paths +=[q.get('source',q.get('canonical_C'))for q in d.get('ranges',[])if q.get('source',q.get('canonical_C'))]
 for q in d.get('dependencies',[]):
  if 'entry'in q:
   p=R/f"decompiled/server/partial-pass/functions/{q['entry']}.c"
   if p.exists():paths.append(p.relative_to(R).as_posix())
paths +=[q['source']for q in identity.get('dependencies',[])]
e['support_documents']=[ref(R/p)for p in dict.fromkeys(paths)]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-identity.md','audit-identity.json','audit-faceless.md','audit-faceless.json','audit-variant.md','audit-variant.json','audit-faster.md','audit-faster.json']]
e['support_documents'] += [ref(p)for pattern in ['fixtures_*','review-*.md']for p in sorted(O.glob(pattern)) if p.is_file()]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 50 original Faceless/FacelessV/Faster bodies / 8732 bytes; static only')
