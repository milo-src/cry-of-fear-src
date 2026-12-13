"""PASS285 A: deterministic original-PE capture; no DLL execution."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
BOUNDS={0x10065ef0:0x10065fd6,0x10066190:0x10066259,0x100662e0:0x100664a9,0x10067160:0x1006723c,0x10067e50:0x10067f70}
NAMES=['CRifle_Deploy','CRifle_Fidget','CRifle_Holster','CRifle_Precache','CRifle_Spawn']
sha=lambda x:hashlib.sha256(x).hexdigest()
def load_pe():
 b=BINARY.read_bytes();assert sha(b)==SHA;nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0';o=nt+24;assert struct.unpack_from('<H',b,o)[0]==0x10b
 n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,o+28)[0];secs=[struct.unpack_from('<8sIIII',b,o+sz+i*40)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in secs:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 return b,raw

def run():
 b,raw=load_pe();e={'binary':BINARY.as_posix(),'binary_sha256':SHA,'target_executed':False,'primary_bodies':5,'primary_bytes':1396,'ranges':[],'raw':[],'points':[],'dependencies':[]}
 for(a,end),name in zip(BOUNDS.items(),NAMES):
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';s=src.read_text('utf8');m=re.search(r'// range: 0x([0-9a-f]+)-0x([0-9a-f]+)',s);assert(int(m[1],16),int(m[2],16)+1)==(a,end)
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);ins=[];pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):ins.append({'address':hex(int(fs[0][:-1],16)),'instruction':' '.join(fs[2].split())})
  assert pos==end;data=raw(a,end-a)
  e['ranges'].append({'entry':hex(a),'start':hex(a),'end_exclusive':hex(end),'bytes':end-a,'name':name,'native_hex':data.hex(),'native_sha256':sha(data),'assembly':asm,'instructions':ins,'source':src.relative_to(ROOT).as_posix(),'source_sha256':sha(src.read_bytes())});e['points'] += [dict(x,body=hex(a),meaning=name+' native instruction')for x in ins]
 def pin(a,n,label):
  data=raw(a,n);e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':data.hex(),'sha256':sha(data),'label':label})
 for a in[0x101b7804,0x101b7820,0x101b7740,0x101b76c8,0x101a9af4,0x101b767c,0x101b24c4,0x101aec10,0x101ab53c,0x101b76ec,0x101b7714,0x101b7768,0x101b7790,0x101b77b4,0x101b0808,0x101b77dc,0x101b766c,0x101b76a0,0x101dae3c,0x101db094]:
  data=b''
  while raw(a+len(data),1)!=b'\0':data+=raw(a+len(data),1)
  pin(a,len(data)+1,data.decode('ascii'))
 for a,n,label in[(0x101a1e48,8,'double0.5'),(0x101a1ee0,4,'float10'),(0x101a1370,4,'float0'),(0x101a1f60,4,'float-2')]:pin(a,n,label)
 for a,n,label in[(0x100b4aa0,34,'Known GiveFnptrsToDll engine table base10222f48'),(0x100e65e0,30,'CameraZoom registration -1; EAX store after following argument pushes'),(0x100e69e5,30,'HoldBreath registration1; EAX store after following argument pushes')]:pin(a,n,label)
 # Independently reread native named field descriptors, preserving native serialization type/count.
 prior=json.loads((ROOT/'analysis/server-glock-deploy/evidence.json').read_text('utf8'))
 wanted={'body','renderfx','frags','fuser3','vuser2','m_bFirstDeploy','m_flKickPerShot','m_iSprintState','m_iSuicideState','m_iSuicideButtonsPressed'}
 for table in prior['save_tables']:
  for i,f in enumerate(table['fields']):
   if f['name'] not in wanted:continue
   at=int(table['address'],16)+16*i;t,np,off,count,flags=struct.unpack('<IIIHH',raw(at,16));assert(t,off,count,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
   data=b''
   while raw(np+len(data),1)!=b'\0':data+=raw(np+len(data),1)
   assert data.decode('ascii')==f['name'];pin(at,16,table['name']+' '+f['name']);pin(np,len(data)+1,f['name'])
 for i in range(4):
  at=0x1021b680+i*16;t,np,off,count,flags=struct.unpack('<IIIHH',raw(at,16));data=b''
  while raw(np+len(data),1)!=b'\0':data+=raw(np+len(data),1)
  pin(at,16,'CRifle persisted descriptor '+data.decode());pin(np,len(data)+1,data.decode())
 for off,entry in[(0x144,0x10065ef0),(0x1d4,0x10066190),(0x14c,0x100662e0),(0x30,0x10067160),(0x2c,0x10067e50),(0x198,0x1011f5d0)]:
  at=0x101b7470+off;assert struct.unpack('<I',raw(at,4))[0]==entry;pin(at,4,'CRifle vtable slot '+hex(off)+' binds '+hex(entry))
 # Support is previously REVIEW and receives no primary credit.
 for path in['analysis/server-glock-suicide-taclight/contract.md','analysis/network/usermessage-registry.json','analysis/movement/health-stamina.md','analysis/server-glock-actions/contract.md','analysis/server-glock-deploy/contract.md','analysis/server-client-effects/contract.md','analysis/server-resource-selectors/contract.md','analysis/server-item-lifecycle/contract.md','analysis/server-weapon-persistence/contract.md','analysis/server-glock-deploy/evidence.json','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/eiface.h','decompiled/server/partial-pass/functions/0x100e5fc0.c']+[f'decompiled/server/partial-pass/functions/0x{a:08x}.c'for a in[0x100f3d90,0x10119c00,0x1011c1a0,0x10116990,0x10116a30,0x10116940,0x1011d150,0x100fc9f0]]:
  f=ROOT/path;assert f.exists();e['dependencies'].append({'path':path,'sha256':sha(f.read_bytes()),'new_primary':False})
 catalog=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for a in[0x100f3d90,0x10119c00,0x1011c1a0,0x10116990,0x10116a30,0x10116940,0x1011d150,0x100fc9f0]:
  m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',catalog,re.M|re.S);assert m
  e['dependencies'].append({'address':hex(a),'new_primary':False,'review':m[0]})
 meanings={0x10065f4f:'Unconditional hint thiscall twoDWORD RET8; result ignored',0x10065f54:'Fresh rules pointer after hint',0x10065f9a:'Indexed BYTE firstDeploy read only after non-police rules path',0x10065fab:'FirstDeploy latch published before helper even on helper failure',0x100661a7:'JA future-only gates admit equal/unordered masked float',0x100661e8:'RNG0..599 before iron/raised checks',0x100661ff:'Fresh raised BYTE106 after first RNG',0x100662f1:'Clear only BYTE208 before animation',0x1006632b:'Zero scripted state bypasses Think clearing',0x100663ca:'Clear raised106 before direct PostZoom callback',0x100663f1:'CameraZoom coord exact666float replaces residual Begin slot',0x10066417:'Owner reread after first MessageEnd',0x10066426:'HoldBreath BYTE cleared before message',0x1006648e:'Owner reread after release sound',0x1006649a:'vuser2.x90 on final selected pev',0x100671b9:'Shell fullEAX stored before clip-model helper',0x100671eb:'Restore ESI before rules callback and final resources',0x10067e9b:'Cache fresh pev EDX after SetModel',0x10067ed0:'Positive float CVTTSS2SI; masked overflow indefinite',0x10067f09:'Set BYTE13c, no BYTE107 assignment',0x10067f36:'SUB-based no-progress loop if pool equals scriptliteral',0x10067f48:'Renderfx99 uses cached EDX pev, no fresh read',0x10067f6b:'True tailJMP FallInit, no local RET'}
 for point in e['points']:
  if int(point['address'],16)in meanings:point['meaning']=meanings[int(point['address'],16)]
 e['instruction_count']=sum(len(x['instructions'])for x in e['ranges']);(P/'audit-a.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8')
 return {'result':'PASS','bodies':5,'bytes':1396,'instructions':e['instruction_count'],'raw':len(e['raw']),'dependencies':len(e['dependencies'])}
if __name__=='__main__':print(json.dumps(run()))
