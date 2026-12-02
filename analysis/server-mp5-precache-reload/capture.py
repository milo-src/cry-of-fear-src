"""Reproducible static evidence; never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2]; O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll'); b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b); base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary=['1005b2e0','1005bb60'];support=['10116940','10116990','10116a30']
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
def capture(a,start,end,label):
 cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
 asm=subprocess.check_output(cmd,text=True); out=O/(label+'.asm');out.write_text(asm,encoding='utf8',newline='\n');pos=start
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16); chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
 assert pos==end
 e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(out),binary_range_sha256=sha(raw(start,end-start))))
for a in primary+support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'; text=p.read_text(encoding='utf8');e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(p)))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')


def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass170-verification.json','analysis/server-inventory-drop/evidence.json','analysis/server-mp5-frame/contract.md','analysis/server-mp5-lifecycle/contract.md','analysis/server-glock-attacks/contract.md','analysis/server-player-animation-request/contract.md','analysis/network/playsfx-server-contract.md','analysis/network/playsfx-server-evidence.json','analysis/network/playsfx-server-notes.json','analysis/weapons/ranged.json','analysis/weapons/catalog-notes.json','external/hlsdk-portable/engine/eiface.h']]
e['prior_reviews']=ref(O/'prior-reviews.json')
e['vtables']=[dict(address='0x101b4288',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101b4288+o,4,'CMp5 slot'))[0]))for o in [0x30,0x198,0x1c0,0x1d0]])]
keep(0x101b4284,4,'RTTI pointer');keep(0x101fb088,20,'RTTI COL');string(0x1021d62c)
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ITEM':[0x128,0x138,0x140,0x160,0x168],'WEAPON':[0x16c,0x170,0x178,0x1a4,0x1a8,0x1ac,0x1cc,0x1dc,0x1e4]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101b44e4,0x101b4490,0x101a9af4,0x101ab528,0x101aec10,0x101ab53c,0x101b4504,0x101b4528,0x101b454c,0x101b4568,0x101b4584,0x101b45a8,0x101b45c8,0x101b45f4,0x101b4600,0x101e573c]]
# Supporting helper bodies are already reviewed; pin their existing complete native captures.
for name in ['1011c560-0.asm','10120210-0.asm']:
 e['support_documents'].append(ref(R/'analysis/server-glock-attacks'/name))
e['predicate_zero_bytes']=keep(0x1001f050,3,'MP5 virtual1d0 constant zero').hex()
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured CMp5 full precache/reload with legacy review provenance')
