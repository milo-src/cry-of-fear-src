"""Reproducible static evidence; never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2]; O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll'); b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
pe=pe_metadata(b); base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary='1008cee0 100af790 10065ef0'.split()

e=dict(module='client',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
def capture(a,start,end,label):
 cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
 asm=subprocess.check_output(cmd,text=True); out=O/(label+'.asm');out.write_text(asm,encoding='utf8',newline='\n');pos=start
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16); chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
 assert pos==end
 e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(out),binary_range_sha256=sha(raw(start,end-start))))
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]











for a,f,scope in [('1008cee0','menu-sky-render/002-pseudocode.c','bounded owner entry and boat attachment cache'),('100af790','graphics-client-fog-waterlevel/000-pseudocode.c','bounded boat view replacement and later camera override'),('10065ef0','graphics-studio-mesh-materials/000-pseudocode.c','bounded entry and renderfx92 distance culling'),('1006fa50','boat-bridge-native/001-pseudocode.c','full previously reviewed Boat decoder'),('1006d9e0','graphics-studio-flow-routing/004-pseudocode.c','bounded pointer reset'),('10094510','graphics-studio-draw-routing/008-pseudocode.c','full previously reviewed vector length'),('10079a60','graphics-client-first/007-pseudocode.c','bounded distance cvar registration')]:
 e['source_c'].append(dict(entry='0x'+a,primary=a in primary,scope=scope,**ref(R/'decompiled/client/captures'/f)))
for a,lo,hi,label in [('1008cee0',0x1008cee0,0x1008cf0e,'studio-owner-entry'),('1008cee0',0x1008d8cc,0x1008d912,'boat-attachment-cache'),('100af790',0x100af790,0x100af7b0,'view-owner-entry'),('100af790',0x100afd93,0x100afefc,'boat-view-and-camera-order'),('10065ef0',0x10065ef0,0x100661eb,'mesh-entry-and-renderfx92'),('10065ef0',0x1006783a,0x10067841,'mesh-return'),('10072710',0x10072710,0x10072739,'remote-index-predicate-native-only'),('1006d9e0',0x1006dc20,0x1006dc2a,'boat-pointer-reset'),('10094510',0x10094510,0x1009457f,'vector-length'),('10079a60',0x1007a211,0x1007a239,'distance-cvar-registration'),('1001d5a0',0x1001d5a0,0x1001d5de,'engine-binding')]:capture(a,lo,hi,label)
e['support_documents']=[ref(R/f)for f in ['analysis/full-reverse-pass210-verification.json','analysis/client-boat-view/previous-reviews.json','analysis/client-boat-bridge/contract.md','analysis/client-boat-bridge/evidence.json','analysis/client-camera-view/contract.md','analysis/client-camera-view/evidence.json','analysis/client-wet-state/contract.md','analysis/client-wet-state/notes.json','analysis/graphics/gl-catalog-cleanup-notes.json','analysis/graphics/studio-material-catalog-notes.json','analysis/graphics/client-renderer.md','analysis/graphics/studio-material-contract.md','analysis/graphics/studio-existing-audit.md','external/hlsdk-portable/common/ref_params.h','external/hlsdk-portable/common/cl_entity.h','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/engine/cdll_int.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014dc14,0x1014dc24,0x1014dc2c,0x1014dc34,0x1014dc3c,0x1014dc44,0x1014dc4c,0x1014fd80,0x1013c8d8]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack('<'+f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x1014de98,'f'),(0x1014de9c,'f'),(0x1013ccec,'f')]]
e['scope']='Three existing large functions refined in bounded ranges only; native-only predicate support; zero new C/REVIEW, no full renderer closure'
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured boat attachment/view/culling links and native-only predicate support')
