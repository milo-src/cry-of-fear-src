"""PASS284 A: deterministic original-PE capture; no DLL execution."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
BOUNDS={0x10063bc0:0x10063c86,0x10063d10:0x10063dde,0x10063de0:0x10064068,0x10064070:0x10064317,0x10064b90:0x10064c3d,0x100657a0:0x100658d3}
NAMES=['CRevolver_Deploy','CRevolver_Holster','CRevolver_ExitIronSights','CRevolver_EnterIronSights','CRevolver_Precache','CRevolver_Spawn']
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
 b,raw=load_pe();e={'binary':BINARY.as_posix(),'binary_sha256':SHA,'target_executed':False,'primary_bodies':6,'primary_bytes':2211,'ranges':[],'raw':[],'points':[],'dependencies':[]}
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
 for a in[0x101aec48,0x101aec5c,0x101aec6c,0x101aec7c,0x101ab5d8,0x101b72a8,0x101add64,0x101b7278,0x101a9af4,0x101b7224,0x101ab528,0x101aec10,0x101ab53c,0x101ad0d4,0x101b7214,0x101b724c]:
  data=b''
  while raw(a+len(data),1)!=b'\0':data+=raw(a+len(data),1)
  pin(a,len(data)+1,data.decode('cp1251'))
 for a,n,label in[(0x101a1e48,8,'double0.5'),(0x101a1378,8,'double0.3'),(0x101a1ee0,4,'float10'),(0x101a1370,4,'float0'),(0x101a1f60,4,'float-2')]:pin(a,n,label)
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
 for i in range(5):
  at=0x1021b590+i*16;t,np,off,count,flags=struct.unpack('<IIIHH',raw(at,16));data=b''
  while raw(np+len(data),1)!=b'\0':data+=raw(np+len(data),1)
  pin(at,16,'CRevolver persisted descriptor '+data.decode());pin(np,len(data)+1,data.decode())
 for off,entry in[(0x144,0x10063bc0),(0x14c,0x10063d10),(0x130,0x10063de0),(0x12c,0x10064070),(0x30,0x10064b90),(0x2c,0x100657a0),(0x198,0x1011f5d0)]:
  at=0x101b703c+off;assert struct.unpack('<I',raw(at,4))[0]==entry;pin(at,4,'CRevolver vtable slot '+hex(off)+' binds '+hex(entry))
 # Support is previously REVIEW and receives no primary credit.
 for path in['analysis/server-glock-iron-entry/contract.md','analysis/server-glock-actions/contract.md','analysis/server-glock-deploy/contract.md','analysis/server-client-effects/contract.md','analysis/server-resource-selectors/contract.md','analysis/server-item-lifecycle/contract.md','analysis/server-weapon-persistence/contract.md','analysis/server-glock-deploy/evidence.json','analysis/server-customdecal-senders/native_vm.py']+[f'decompiled/server/partial-pass/functions/0x{a:08x}.c'for a in[0x100dff70,0x10119c00,0x1011c1a0,0x10116990,0x10116a30,0x10116940,0x1011d150]]:
  f=ROOT/path;assert f.exists();e['dependencies'].append({'path':path,'sha256':sha(f.read_bytes()),'new_primary':False})
 catalog=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for a in[0x100dff70,0x10119c00,0x1011c1a0,0x10116990,0x10116a30,0x10116940,0x1011d150]:
  m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',catalog,re.M|re.S);assert m
  e['dependencies'].append({'address':hex(a),'new_primary':False,'review':m[0]})
 meanings={0x10063bdc:'WORD clear resets only1fc/1fd; preserves1fe/1ff',0x10063bef:'Full normalized suicide state from earlier equality',0x10063c0d:'Unbounded byte-indexed first-deploy latch',0x10063c28:'Body receives clip only on first-deploy branch',0x10063c3f:'Nonzero rules bypass doctor global',0x10063c5f:'Doctor global read only on non-police path',0x10063d54:'Unconditional Think clear preserves prior CMP flags',0x10063dcf:'fuser3 cleared only ordered exact10',0x1006405c:'Single MOVUPS16B writes four identical deadlines',0x1006430b:'Single MOVUPS16B writes four identical deadlines; no duration call',0x100642c4:'Fresh zoom after messages, signed CVTDQ2PS',0x10064ba4:'Initial view selected with CMOVE from doctor global',0x10064c19:'Shell EAX stored before clip-model call',0x100657e5:'SetModel occurs before id21 assignment',0x10065825:'Orderedpositive frags only converts; NaN defaults',0x1006585f:'Cached pev body receives exact clip',0x1006586c:'BYTE107=1 preserves lower bytes104..106 and CMPflags',0x10065896:'SUBflags loop can fail to progress if pool equals literal',0x100658a8:'Fresh pev loaded for renderfx after loop',0x100658ce:'Actual E9 tail into FallInit; no local RET'}
 for point in e['points']:
  if int(point['address'],16)in meanings:point['meaning']=meanings[int(point['address'],16)]
 e['instruction_count']=sum(len(x['instructions'])for x in e['ranges']);(P/'audit-a.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8')
 return {'result':'PASS','bodies':6,'bytes':2211,'instructions':e['instruction_count'],'raw':len(e['raw']),'dependencies':len(e['dependencies'])}
if __name__=='__main__':print(json.dumps(run()))
