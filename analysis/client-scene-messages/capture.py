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
primary=['10090860','100b32a0','1008bc10']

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











sources=[('10090860','decompiled/client/captures/scene-messages-native/000-pseudocode.c'),('100b32a0','decompiled/client/captures/scene-messages-native/001-pseudocode.c'),('1008bc10','decompiled/client/captures/scene-messages-native/002-pseudocode.c'),('10080850','decompiled/client/captures/graphics-studio-flow-abi/001-pseudocode.c'),('100808b0','decompiled/client/captures/graphics-music-wire/000-pseudocode.c'),('10080a60','decompiled/client/captures/graphics-studio-flow-abi/002-pseudocode.c'),('1001d5a0','decompiled/client/captures/graphics-studio-draw-routing/003-pseudocode.c'),('10053820','decompiled/client/captures/graphics-studio-light-selection/000-pseudocode.c'),('1008cee0','decompiled/client/captures/menu-sky-render/002-pseudocode.c'),('100af790','decompiled/client/captures/graphics-client-fog-waterlevel/000-pseudocode.c'),('1007b580','decompiled/client/captures/movement-client-view-audit/005-pseudocode.c')]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(R/p)))
for a,lo,hi in [('10090860',0x10090860,0x10090c16),('100b32a0',0x100b32a0,0x100b32cc),('1008bc10',0x1008bc10,0x1008bc54),('10080850',0x10080850,0x10080879),('100808b0',0x100808b0,0x100808df),('100808e0',0x100808e0,0x1008090f),('100809b0',0x100809b0,0x10080a03),('10080a60',0x10080a60,0x10080ab4),('1001d5a0',0x1001d5a0,0x1001d5de),('10053820',0x10053820,0x10053855),('1007d310',0x1007d310,0x1007d33b),('1008cee0',0x1008d711,0x1008d74f),('100af790',0x100b0dad,0x100b0de7),('1007b580',0x1007b580,0x1007b59c),('model-hook',0x100b3033,0x100b3043)]:capture(a,lo,hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass233-verification.json','analysis/client-scene-messages/rea-evidence.json','analysis/client-scene-messages/rea-request.json','analysis/client-scene-messages/rea-verification.json','decompiled/client/captures/scene-messages-native/capture.json','analysis/server-trigger-camera/contract.md','analysis/server-trigger-camera/evidence.json','analysis/server-trigger-camera/10113b60-0.asm','analysis/server-trigger-camera/10117180-0.asm','analysis/server-trigger-camera/1010af30-0.asm','analysis/client-camera-attach/contract.md','analysis/client-camera-view/contract.md','analysis/network/usermessage-registry.json','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/common/r_studioint.h','external/hlsdk-portable/engine/studio.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1015175c,0x10151768,0x10151774,0x10151780,0x1015a5d8,0x1014d3f4,0x1014d450,0x1014d500,0x1014d42c,0x1014d40c,0x1014d46c,0x1014d490,0x1014d4ac,0x10151744]]
e['attachment_initial_values']=dict(address='0x101905e0',values=list(struct.unpack('<2i',keep(0x101905e0,8,'initial model attachment state'))))
e['models']=[]
for q in e['literals']:
 if q['value'].endswith('.mdl'):
  path=B.parents[1]/q['value']
  if not path.is_file():
   e['models'].append(dict(path=path.as_posix(),status='not_present_as_loose_file_at_capture',archive_resolution='not_assessed'));continue
  data=path.read_bytes();assert data[:4]==b'IDST' and struct.unpack_from('<i',data,4)[0]==10
  count,ofs=struct.unpack_from('<ii',data,0xa4);seq=[]
  for i in [1,2]:
   assert i<count;start=ofs+i*0xb0;bs=data[start:start+0xb0];label=bs[:32].split(b'\0')[0].decode('cp1251');fps=struct.unpack_from('<f',bs,0x20)[0];frames=struct.unpack_from('<i',bs,0x38)[0]
   seq.append(dict(index=i,file_offset=start,descriptor_hex=bs.hex(),label=label,fps=fps,numframes=frames))
  e['models'].append(dict(path=path.as_posix(),sha256=sha(data),sequence_count=count,sequence_offset=ofs,sequences=seq))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured scene message hooks/decoders, native consumers and original model sequences; static only')
