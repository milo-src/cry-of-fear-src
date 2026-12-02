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
primary='10094580 100858a0 10092390'.split()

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











meta=json.loads((R/'decompiled/client/captures/ripple-lifecycle-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((O/'rea-evidence.json').read_text(encoding='utf8'))
infos={q['normalized_result']['entrypoint']:q['normalized_result']for q in rea['records']if q['operation']=='procedure_info'}
for a,f in [('10094580','ripple-lifecycle-native/000-pseudocode.c'),('100858a0','menu-weather-native/000-pseudocode.c'),('10092390','menu-weather-native/003-pseudocode.c')]:
 e['source_c'].append(dict(entry='0x'+a,primary=True,scope='full body',**ref(R/'decompiled/client/captures'/f)))
 for k,t in enumerate(infos['0x'+a]['body']['ranges']):capture(a,int(t['start'],16),int(t['end'],16)+1,a+'-'+str(k))
for a,f,scope in [('1000c900','profont-dependencies-pass04/s01-002-pseudocode.c','full wrapper only; CRT backend not closed'),('10093d10','graphics-client-first/004-pseudocode.c','bounded r_weather call-order block'),('1001d5a0','graphics-studio-draw-routing/003-pseudocode.c','full engine table binding')]:
 e['source_c'].append(dict(entry='0x'+a,primary=False,scope=scope,**ref(R/'decompiled/client/captures'/f)))
for a,start,end,label in [('1000c900',0x1000c900,0x1000c931,'sprintf-wrapper'),('100b42c0',0x100b42c0,0x100b42d1,'cookie-check'),('10093d10',0x10093d90,0x10093dc6,'weather-call-order'),('1001d5a0',0x1001d5a0,0x1001d5de,'engine-binding')]:capture(a,start,end,label)
e['support_documents']=[ref(R/f)for f in ['analysis/full-reverse-pass206-verification.json','analysis/client-ripple-lifecycle/rea-evidence.json','analysis/client-ripple-lifecycle/rea-verification.json','analysis/client-ripple-lifecycle/rea-request.json','analysis/client-ripple-lifecycle/rea-close.json','analysis/client-ripple-lifecycle/previous-c-evidence.json','analysis/client-ripple-lifecycle/previous-reviews.json','decompiled/client/captures/ripple-lifecycle-native/capture.json','analysis/client-boat-bridge/contract.md','analysis/client-boat-bridge/evidence.json','analysis/client-profont-dependencies/contract.md','analysis/graphics/weather.md','external/hlsdk-portable/common/triangleapi.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/cdll_int.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1015102c,0x10151c0c,0x101496e4,0x10151ba4,0x10151c24,0x1014eda8]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack('<'+f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x1013f530,'f'),(0x1014b1b4,'f'),(0x1013ccf0,'f'),(0x10143a58,'d'),(0x10151c3c,'f'),(0x10142824,'f')]]
e['runtime_globals']=[dict(address=hex(a),size=n,purpose=t)for a,n,t in [(0x1019023c,16,'pool pointer,capacity,previous traversal index,free head'),(0x1054504c,4,'FX count; renderer recycle does not decrement'),(0x10545008,4,'weather emission rate'),(0x1018f430,4,'signed resolution selector; producer not bound here')]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured three full native bodies, one new C, two refined C, four support ranges')
