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
primary={'10049650': [[268736080, 268736172]], '100496b0': [[268736176, 268736268]], '10049710': [[268736272, 268736364]], '1004aca0': [[268741792, 268741825]], '1004acd0': [[268741840, 268741856]], '1004ace0': [[268741856, 268741899]], '1004ad10': [[268741904, 268742875]], '1004b0e0': [[268742880, 268742892]], '1004b0f0': [[268742896, 268743734]], '1004b440': [[268743744, 268744083]], '1004b5a0': [[268744096, 268744114]], '1004b5c0': [[268744128, 268744146]], '1004b5e0': [[268744160, 268744351]], '1004b6a0': [[268744352, 268744386]], '1004b6d0': [[268744400, 268744449]], '1004b710': [[268744464, 268744559]], '1004b770': [[268744560, 268744650]], '1004b7d0': [[268744656, 268744777]], '1004b850': [[268744784, 268745214]], '1004ba00': [[268745216, 268745423]], '1004bad0': [[268745424, 268745545]], '1004bb50': [[268745552, 268745601]], '1004bb90': [[268745616, 268746307]], '1004be50': [[268746320, 268746490]], '1004bf00': [[268746496, 268747002]], '1004c360': [[268747616, 268747852]], '1004db20': [[268753696, 268753701]], '1004db30': [[268753712, 268753717]], '1004db40': [[268753728, 268753733]], '1004db50': [[268753744, 268753749]]}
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
for a in [0x101b0be4,0x101b0bf0,0x101b0bfc,0x101a5744,0x101a5750,0x101a575c,0x101a5768,0x101a5774,0x101a5780,0x101b0c04,0x101b0c10,0x101b0c1c,0x101b0c2c,0x101b0c38,0x101a247c,0x101a2488,0x101a2490,0x101b1190,0x101b1180,0x101a615c]:string(a)
for a,n,label in [(0x101a1390,4,'float one'),(0x101a13d0,4,'float minus one')]:keep(a,n,label)
for filename in ['audit-callbacks.json','audit-endsequence.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'))
 for q in d.get('raw',[])+d.get('literals',[])+d.get('constants',[]):
  code=bytes.fromhex(q.get('bytes_hex',q.get('raw_hex')));keep(int(q['address'],16),len(code),filename+' raw pin')
paths=['analysis/full-reverse-pass272-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/studio.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-serializer/contract.md','analysis/server-animation-state/contract.md','analysis/server-customdecal-senders/native_vm.py']
# Saved dependency bodies and their existing reviewed contracts are links, not new credit.
paths +=[f'decompiled/server/partial-pass/functions/0x{a}.c' for a in ['1000aba0','1000aaf0','101023c0','1000ea60','1000eaa0','10117010','1011adc0','10116a30','10116990','1011a030','10119fe0','10047fd0','1004c100','1000e1f0','10118460','10118590','101186b0','100125e0','100ea5c0','100ea600','100deff0','10119900','10119810','10119c00','10101ff0','100fc9f0','1000e9b0','1000e9e0','10119320','10017950','100c20c0','1001f160','1013f5f0']]
for filename in ['audit-callbacks.json','audit-endsequence.json']:
 d=json.loads((O/filename).read_text(encoding='utf8'));paths +=[q['path']for q in d.get('support_sources',[])+d.get('dependencies',[]) if 'path'in q]
e['support_documents']=[ref(R/p)for p in dict.fromkeys(paths)]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-root.md','audit-root.json','audit-identity.md','audit-identity.json','audit-callbacks.md','audit-callbacks.json','audit-endsequence.md','audit-endsequence.json']]
e['support_documents'] += [ref(p)for p in sorted(O.glob('fixtures_*')) if p.is_file()]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 30 original cooperative door bodies / 5574 bytes; static only')
