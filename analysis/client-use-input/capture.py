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
primary=['1007a7f0']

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











meta=json.loads((R/'decompiled/client/captures/use-input-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((O/'rea-evidence.json').read_text(encoding='utf8'));records={q['evidence_id']:q for q in rea['records']}
for f in meta['functions']:
 a=f['procedure'].split(':')[-1];e['source_c'].append(dict(entry=a,primary=True,scope='full body',**ref(R/'decompiled/client/captures/use-input-native'/f['file'])))
 info=records[f['info_evidence_id']]['normalized_result'];assert info['entrypoint']==a
 for k,t in enumerate(info['body']['ranges']):capture(a[2:],int(t['start'],16),int(t['end'],16)+1,a[2:]+'-'+str(k))
for a,f,scope in [('1007a780','movement-client-pass3/003-pseudocode.c','full keydown support'),('10079a60','graphics-client-first/007-pseudocode.c','bounded use registrations'),('10078670','movement-client-pass3/001-pseudocode.c','bounded use bit select and press clear'),('1001d5a0','graphics-studio-draw-routing/003-pseudocode.c','full engine table binding')]:
 e['source_c'].append(dict(entry='0x'+a,primary=False,scope=scope,**ref(R/'decompiled/client/captures'/f)))
for a,start,end,label in [('10079970',0x10079970,0x10079a43,'use-down-native-only'),('10079a50',0x10079a50,0x10079a5c,'use-up-native-only'),('1007a780',0x1007a780,0x1007a7ed,'keydown'),('10079a60',0x10079c16,0x10079c36,'use-registrations'),('10078670',0x100786bd,0x100786d4,'use-button-bit'),('10078670',0x100787da,0x100787e1,'use-press-clear'),('1001d5a0',0x1001d5a0,0x1001d5de,'engine-binding')]:capture(a,start,end,label)
e['support_documents']=[ref(R/f)for f in ['analysis/full-reverse-pass209-verification.json','analysis/client-use-input/rea-evidence.json','analysis/client-use-input/rea-verification.json','analysis/client-use-input/rea-request.json','analysis/client-use-input/rea-close.json','analysis/client-use-input/use-down-decompile-error.json','analysis/client-use-input/use-down-info-error.json','analysis/client-use-input/use-up-decompile-error.json','analysis/client-use-input/use-up-info-error.json','decompiled/client/captures/use-input-native/capture.json','analysis/client-boat-bridge/contract.md','analysis/server-boat-steering/contract.md','analysis/server-boat-boarding/contract.md','analysis/telescope-client-bridge/contract.md','analysis/scene-attack-input/contract.md','analysis/movement/client.md','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/cdll_int.h']]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x1014f9f0,0x1014f9f8,0x1014f844,0x1014f824,0x1014f75c]]
e['runtime_globals']=[dict(address=hex(a),size=n,purpose=t)for a,n,t in [(0x10543480,12,'use key slots0/4 and button state8'),(0x10542bbc,4,'borrowed boat entity pointer'),(0x105436d8,4,'telescope entity pointer'),(0x1018cb58,4,'FallOver gate previously identified in movement'),(0x101b2f10,4,'input state gate;nonzero blocks UseDown'),(0x101b2600,4,'UI root pointer'),(0x101b27b8,1,'auxiliary panel latch')]]
e['native_only_entries']=['0x10079970','0x10079a50']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured KeyUp C and two native-only registered Use callbacks')
