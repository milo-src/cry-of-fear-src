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
primary='10072710 10076a20 1006ec90 10071af0'.split()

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











meta=json.loads((R/'decompiled/client/captures/view-control-native/capture.json').read_text(encoding='utf8'))
for f in meta['functions']:e['source_c'].append(dict(entry=f['procedure'].split(':')[-1],primary=True,scope='full body',**ref(R/'decompiled/client/captures/view-control-native'/f['file'])))
for a,f,scope in [('10065ef0','graphics-studio-mesh-materials/000-pseudocode.c','bounded renderfx93/94'),('1006cf00','graphics-client-first/005-pseudocode.c','bounded message registration'),('1006d9e0','graphics-studio-flow-routing/004-pseudocode.c','bounded view-index reset'),('1004c4a0','movement-client-pass1/004-pseudocode.c','bounded local iuser1 producer'),('10080850','graphics-studio-flow-abi/001-pseudocode.c','full previously reviewed reader reset'),('10080a10','graphics-music-wire/002-pseudocode.c','full previously reviewed signed SHORT reader')]:
 e['source_c'].append(dict(entry='0x'+a,primary=False,scope=scope,**ref(R/'decompiled/client/captures'/f)))
for a,lo,hi,label in [('10072710',0x10072710,0x10072739,'remote-view-predicate'),('10076a20',0x10076a20,0x10076bbf,'observer-button-mask'),('1006ec90',0x1006ec90,0x1006ecab,'view-index-wrapper'),('10071af0',0x10071af0,0x10071b16,'view-index-decode'),('10065ef0',0x100661eb,0x10066301,'renderfx93-94-culling'),('10065ef0',0x1006783a,0x10067841,'mesh-return'),('1006cf00',0x1006d1f6,0x1006d206,'view-index-registration'),('1006d9e0',0x1006e12d,0x1006e137,'view-index-reset'),('1004c4a0',0x1004c4a0,0x1004c4ab,'player-state-entry'),('1004c4a0',0x1004c5e0,0x1004c628,'local-iuser-cache'),('10076bd0',0x10076ceb,0x10076d24,'observer-cvar-bindings'),('10080850',0x10080850,0x10080879,'reader-reset'),('10080a10',0x10080a10,0x10080a5a,'reader-short'),('10079970',0x10079a29,0x10079a43,'use-mask-call'),('1001d5a0',0x1001d5a0,0x1001d5de,'engine-binding')]:capture(a,lo,hi,label)
e['support_documents']=[ref(R/f)for f in ['analysis/full-reverse-pass211-verification.json','analysis/client-view-control/previous-reviews.json','decompiled/client/captures/view-control-native/capture.json','analysis/client-boat-view/contract.md','analysis/client-boat-view/notes.json','analysis/client-boat-view/evidence.json','analysis/client-wet-state/notes.json','analysis/graphics/gl-catalog-cleanup-notes.json','analysis/graphics/studio-material-catalog-notes.json','analysis/client-use-input/contract.md','analysis/client-use-input/evidence.json','analysis/movement/client.md','external/hlsdk-portable/common/entity_state.h','external/hlsdk-portable/common/demo_api.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/cdll_int.h']+[f'analysis/client-view-control/{batch}-rea-{n}.json'for batch in ['control','viewindex']for n in ['evidence','verification','request','close']]]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014e970,0x1014f36c,0x1014f380,0x1013c8c4]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack('<'+f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x1013ee60,'d'),(0x1014de94,'f'),(0x1014de9c,'f')]]
e['scope']='Four newly saved complete function bodies; one bounded mesh refinement; no full observer/renderer lifecycle closure'
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 4 complete C functions, view-index wire bridge and renderfx93/94 support')
