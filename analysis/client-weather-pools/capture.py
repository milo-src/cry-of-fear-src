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
primary='10001180 100860e0 10085850 10085600 10093080 10093170'.split()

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











meta=json.loads((R/'decompiled/client/captures/weather-pools-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((O/'rea-evidence.json').read_text(encoding='utf8'));records={q['evidence_id']:q for q in rea['records']}
for f in meta['functions']:
 a=f['procedure'].split(':')[-1];e['source_c'].append(dict(entry=a,primary=True,scope='full body',**ref(R/'decompiled/client/captures/weather-pools-native'/f['file'])))
 info=records[f['info_evidence_id']]['normalized_result'];assert info['entrypoint']==a
 for k,t in enumerate(info['body']['ranges']):capture(a[2:],int(t['start'],16),int(t['end'],16)+1,a[2:]+'-'+str(k))
for a,f,scope in [('100b4a40','graphics-gl-lifecycle-followup/002-pseudocode.c','full atexit wrapper'),('10073610','movement-client-fov-think/000-pseudocode.c','bounded drip producer'),('1006cf00','graphics-client-first/005-pseudocode.c','bounded clear call'),('1001d5a0','graphics-studio-draw-routing/003-pseudocode.c','full engine table binding')]:
 e['source_c'].append(dict(entry='0x'+a,primary=False,scope=scope,**ref(R/'decompiled/client/captures'/f)))
for a,start,end,label in [('10139370',0x10139370,0x10139389,'exit-callback-native-only'),('100b42b2',0x100b42b2,0x100b42bb,'allocate-thunk'),('100b44cb',0x100b44cb,0x100b44fb,'allocate-retry-wrapper'),('100b42bb',0x100b42bb,0x100b42c0,'release-thunk'),('100b5745',0x100b5745,0x100b574a,'release-forwarder'),('100b4a40',0x100b4a40,0x100b4a55,'atexit-wrapper'),('10073610',0x10073610,0x10073700,'drip-producer'),('1006dcd3',0x1006dcd3,0x1006dcd8,'hud-reset-call'),('1006cf00',0x1006cfe4,0x1006cfe9,'hud-init-clear-call'),('1001d5a0',0x1001d5a0,0x1001d5de,'engine-binding')]:capture(a,start,end,label)
e['support_documents']=[ref(R/f)for f in ['analysis/full-reverse-pass207-verification.json','analysis/client-weather-pools/rea-evidence.json','analysis/client-weather-pools/rea-verification.json','analysis/client-weather-pools/rea-request.json','analysis/client-weather-pools/rea-close.json','analysis/client-weather-pools/callback-decompile-error.json','analysis/client-weather-pools/callback-info-error.json','decompiled/client/captures/weather-pools-native/capture.json','analysis/client-ripple-lifecycle/contract.md','analysis/client-boat-bridge/contract.md','analysis/graphics/renderer-teardown-notes.json','decompiled/client/captures/graphics-studio-flow-routing/004-pseudocode.c','external/hlsdk-portable/engine/cdll_int.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014eda8,0x10150fe0,0x10151000]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack('<'+f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x1013e3e0,'f'),(0x1013ee40,'d'),(0x10190230,'I'),(0x10190240,'I'),(0x1019022c,'I'),(0x1019023c,'I'),(0x1013ac2c,'I')]]
e['runtime_globals']=[dict(address=hex(a),size=n,purpose=t)for a,n,t in [(0x1019022c,32,'drop/FX pool metadata'),(0x10545048,8,'drop and FX counts'),(0x10545008,64,'weather config/timers,not all bytes cleared'),(0x105595a0,16,'bounded drip interval gates and sequence count'),(0x1054506c,4,'signed drip suppression gate')]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured six new full C/native bodies; native-only callback and bounded lifecycle support')
