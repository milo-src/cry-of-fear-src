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
primary=[];support=['101208e0']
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



e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass115-verification.json','analysis/server-client-admission/contract.md','analysis/server-client-admission/evidence.json','analysis/server-fullpack/evidence.json','analysis/server-world-bootstrap/contract.md','analysis/server-multiplayer-flow/contract.md','analysis/graphics/custom-texture-server.md','analysis/graphics/studio-custom-protocol.md','analysis/graphics/studio-texture-replacements.md','analysis/graphics/studio-texture-lifecycle-audit.md','analysis/graphics/studio-material-contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/cdll_int.h']]
keys=[('skyname',0x101e709c),('materialstxt',0x101e70b0),('sounds',0x101a4008),('nosimon',0x101e70c0),('WaveHeight',0x101bf400),('MaxRange',0x101e70d4),('chaptertitle',0x101e70e0),('player1',0x101ca684),('player2',0x101ca68c),('player3',0x101ca694),('player4',0x101ca69c),('customsleeve',0x101e70f0),('customfingers',0x101e7100),('customgloves',0x101e7110),('doctormap',0x101e7120),('startdark',0x101e712c),('newunit',0x101e7138),('gametitle',0x101e714c),('mapteams',0x101e7158),('defaultteam',0x101e7164),('allowmonsters',0x101e7170),('noitemdropping',0x101e7180),('lobbymap',0x101e7190),('dualrevolver',0x101e719c)]
e['keys']=[dict(address=hex(a),value=string(a))for n,a in keys];assert [q['value']for q in e['keys']]==[n for n,a in keys]
e['cvars']=[dict(address=hex(a),value=string(a))for a in [0x101e70a4,0x101cb6b4,0x101e70c8,0x101e7140,0x101cb648]]
e['wave_scale']=struct.unpack('<d',keep(0x101a1e08,8,'wave height scale double'))[0]
e['world_keyvalue_slot']=struct.unpack('<I',keep(0x101e6a48+0x34,4,'CWorld virtual34'))[0]
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8');api=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10223054,0x10223034,0x10223038]]
server=e
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll');b=B.read_bytes();assert sha(b)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
pe=pe_metadata(b);base=int(pe['image_base'],16)
e=dict(binary=B.as_posix(),sha256=sha(b),sources=[],ranges=[],raw=[])
for p in ['decompiled/client/captures/graphics-studio-flow-routing/003-pseudocode.c','decompiled/client/captures/graphics-studio-texture-replacements/006-pseudocode.c']:
 e['sources'].append(ref(R/p))
for lo,hi,label in [(0x10038993,0x100389a3,'mpmodel-hook-window'),(0x1003a170,0x1003a17d,'mpmodel-handler'),(0x100648d0,0x10064a38,'fingers-loader')]:capture(f'{lo:08x}',lo,hi,label)
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x10146288,0x1014d858,0x1014d860,0x1014d87c,0x1014d894]]
keep(0x1014d894,11,'full suffix copy')
server['client_support']=e;e=server
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('PASS world settings/model bridge: 1 server + 3 client ranges, 24 world keys; 0 new cards')
