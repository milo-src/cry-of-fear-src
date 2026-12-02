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
primary='10053790 1008b330 1008ba40 1008ba50 100537b0 10139310'.split()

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











sources=[(a,f'decompiled/client/captures/studio-lifetime-native/{i:03d}-pseudocode.c')for i,a in enumerate(primary)]
sources += [('1008bb70','decompiled/client/captures/graphics-studio-mesh-materials/004-pseudocode.c'),('10053820','decompiled/client/captures/graphics-studio-light-selection/000-pseudocode.c'),('10053730','decompiled/client/captures/graphics-studio-draw-routing/002-pseudocode.c'),('10053750','decompiled/client/captures/graphics-studio-draw-routing/001-pseudocode.c'),('100b4a40','decompiled/client/captures/graphics-gl-lifecycle-followup/002-pseudocode.c'),('100b42a4','decompiled/client/captures/graphics-hud-lifetime/001-pseudocode.c'),('1008c7e0','decompiled/client/captures/overlay-render-native/002-pseudocode.c')]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(R/p)))
ends={'10053790':0x100537ac,'1008b330':0x1008b3c9,'1008ba40':0x1008ba47,'1008ba50':0x1008ba76,'100537b0':0x100537d6,'10139310':0x1013931a,'10001060':0x10001076,'10053730':0x1005374a,'10053750':0x1005378d,'10053800':0x1005380a,'10053810':0x1005381a,'10053820':0x10053855,'1008bb70':0x1008bc03,'100b4a40':0x100b4a55,'100b42a4':0x100b42b2,'100b5745':0x100b574a,'1010b68d':0x1010b6d2}
for a,hi in ends.items():capture(a,int(a,16),hi,a)
capture('crt-init-call',0x100b54a6,0x100b54b7,'crt-init-call')
# Full previously-reviewed overlay is support for exact virtual dispatch callsites.
capture('1008c7e0',0x1008c7e0,0x1008ced3,'overlay-support')
support=['analysis/full-reverse-pass236-verification.json','analysis/client-studio-lifetime/rea-evidence.json','analysis/client-studio-lifetime/rea-request.json','analysis/client-studio-lifetime/rea-verification.json','analysis/client-studio-lifetime/rea-initializer-pseudocode-error.json','analysis/client-studio-lifetime/rea-initializer-info-error.json','decompiled/client/captures/studio-lifetime-native/capture.json','analysis/client-overlay-render/contract.md','analysis/graphics/studio-existing-audit.md','analysis/graphics/renderer-teardown-contract.md','analysis/graphics/renderer-bootstrap-contract.md','analysis/graphics/hud-shutdown-followup.md','external/hlsdk-portable/common/r_studioint.h']
e['support_documents']=[ref(R/p)for p in support]
e['vtables']=[]
for addr in [0x1014b134,0x101515ec]:
 slots=struct.unpack('<25I',keep(addr,100,'25 virtual entries'))
 col=struct.unpack('<I',keep(addr-4,4,'complete object locator pointer'))[0]
 signature,offset,cd,typ,chd=struct.unpack('<5I',keep(col,20,'RTTI complete object locator'))
 keep(typ,8,'RTTI type descriptor header');name=string(typ+8)
 sig,attr,count,arr=struct.unpack('<4I',keep(chd,16,'RTTI class hierarchy'))
 bases=[]
 for bcd in struct.unpack('<'+'I'*count,keep(arr,4*count,'RTTI base class array')):
  tp,num,mdisp,pdisp,vdisp,attrs,tree=struct.unpack('<IIiiiII',keep(bcd,28,'RTTI base class descriptor'))
  bases.append(dict(address=hex(bcd),type_descriptor=hex(tp),contained_bases=num,mdisp=mdisp,pdisp=pdisp,vdisp=vdisp,attributes=hex(attrs),hierarchy=hex(tree)))
 e['vtables'].append(dict(address=hex(addr),class_name=name,slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)],locator=dict(address=hex(col),signature=signature,offset=offset,cd_offset=cd,type_descriptor=hex(typ),hierarchy=hex(chd)),hierarchy=dict(signature=sig,attributes=attr,bases=bases)))
e['crt_initializers']=dict(start='0x1013abf0',end_exclusive='0x1013ac48',entries=[hex(v)for v in struct.unpack('<22I',keep(0x1013abf0,88,'CRT initializer range consumed by 1010b68d'))],renderer_entry_cell='0x1013ac18')
keep(0x1018f830,12,'exported studio interface version/model/player')
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x10151650,0x1015165c,0x10151668]]
e['global_instance']=dict(address='0x101ba540',deleting_wrapper_size='0x40b8',end_exclusive='0x101be5f8',storage='PE .data virtual tail, not file-backed; loader-zero initialization is distinct from constructor writes',section=next(s for s in pe['sections']if s['name']=='.data'))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 6 C primary bodies, assembly-only initializer, 25-slot tables, RTTI, CRT range and overlay support; static only')
