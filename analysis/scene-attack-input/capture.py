"""Read-only capture of original client/server input bridge; no target execution."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
sha=lambda b:hashlib.sha256(b).hexdigest()
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
def package(module,filename,digest,ranges,sources,strings,raws):
 B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls')/filename;b=B.read_bytes();assert sha(b)==digest
 pe=pe_metadata(b);base=int(pe['image_base'],16)
 def raw(a,n):
  for s in pe['sections']:
   d=a-base-int(s['rva'],16)
   if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
  raise ValueError(hex(a))
 e=dict(module=module,binary=B.as_posix(),sha256=digest,target_executed=False,source_c=[],ranges=[],raw=[],literals=[],support_documents=[])
 for a,path,scope in sources:e['source_c'].append(dict(entry=hex(a),primary=module=='client'and a==0x10078ae0,scope=scope,**ref(R/path)))
 for a,lo,hi,label in ranges:
  text=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(B)],text=True)
  p=O/(label+'.asm');p.write_text(text,encoding='utf8',newline='\n');pos=lo
  for line in text.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bs))==bs;pos+=len(bs)
  assert pos==hi,(label,hex(pos),hex(hi))
  e['ranges'].append(dict(entry=hex(a),start=hex(lo),end_exclusive=hex(hi),**ref(p),binary_range_sha256=sha(raw(lo,hi-lo))))
 for a in strings:
  n=0
  while raw(a+n,1)!=b'\0':n+=1;assert n<2048
  data=raw(a,n+1);e['raw'].append(dict(address=hex(a),bytes_hex=data.hex(),label='literal'));e['literals'].append(dict(address=hex(a),value=data[:-1].decode('ascii')))
 for a,n,label in raws:e['raw'].append(dict(address=hex(a),bytes_hex=raw(a,n).hex(),label=label))
 return e
e=package('client','client.dll','e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360',[
 (0x10078ae0,0x10078ae0,0x10078cff,'attack1-down'),(0x10078d00,0x10078d00,0x10078d2d,'attack1-up'),
 (0x10078920,0x10078920,0x10078a0a,'attack2-down'),(0x10078a10,0x10078a10,0x10078a33,'attack2-up'),
 (0x10079bd3,0x10079bd3,0x10079c16,'attack-registration')],
 [(0x10078ae0,'decompiled/client/captures/scene-attack-native/000-pseudocode.c','full body')],
 [0x10146814,0x1014f9d0,0x1014f9d8,0x1014f9e4,0x1014f890,0x1014f8d8,0x1014f814,0x1014f834,0x1014f874,0x1014f884,0x1014f800,0x1014f824,0x1014f8a0,0x1014f8bc],[(0x1014dea0,4,'wheelchair projection distance')])
e['primary']=['10078ae0'];e['native_only_callbacks']=['10078d00','10078920','10078a10']
e['server_support']=package('server','hl.dll','751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641',[
 (0x10018d60,0x10018d60,0x10018d8c,'command-entry'),(0x10018d60,0x100190af,0x100190bb,'command-player-pev'),
 (0x10018d60,0x1001a0d6,0x1001a20c,'command-attack-bits'),(0x100dca10,0x100dca10,0x100dcae4,'heal-queue'),
 (0x100ef2d0,0x100ef966,0x100ef9f6,'low-health-enter'),(0x100ef2d0,0x100efb00,0x100efb41,'low-health-clear')],
 [(a,f'decompiled/server/partial-pass/functions/0x{a:08x}.c',scope)for a,scope in [(0x10018d60,'entry, player pev and four attack command branches only'),(0x100dca10,'full body already reviewed; scene cross-reference'),(0x100ef2d0,'low-health gates only')]],
 [0x101a88ac,0x101a88bc,0x101a88cc,0x101a88dc,0x101a1470,0x101a1234,0x101be9f4],[(0x101a1df8,8,'heal interval'),(0x101a1f80,16,'absolute value mask'),(0x101a1f1c,4,'stamina cap'),(0x101bb130,4,'low-health threshold')])
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass161-verification.json','analysis/server-strangle-scene/contract.md','analysis/server-strangle-scene/evidence.json','analysis/client-camera-attach/contract.md','analysis/client-camera-attach/1001d5a0.asm','analysis/movement/health-stamina.md','external/hlsdk-portable/engine/cdll_int.h','external/hlsdk-portable/engine/eiface.h','decompiled/client/captures/scene-attack-native/capture.json']]
e['support_documents'].append(ref(R/'analysis/movement/client.md'))
e['support_documents'] += [ref(O/n)for n in ['rea-evidence.json','rea-verification.json','rea-request.json','rea-missing-10078d00.json','rea-missing-10078920.json','rea-missing-10078a10.json']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 4 client callbacks (one C, three native-only), command bridge and health consumers')
