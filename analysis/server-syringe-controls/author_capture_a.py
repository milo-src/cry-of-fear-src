"""PASS281 A: deterministic original-PE capture; no DLL execution."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
BOUNDS={0x1007a670:0x1007a70b,0x1007aa00:0x1007aa67,0x1007aa70:0x1007aaac,0x1007afc0:0x1007b03e,0x1007b600:0x1007b6fd}
NAMES=['CSyringe_Deploy','CSyringe_GetItemInfo','CSyringe_Holster','CSyringe_Precache','CSyringe_Spawn']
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
 b,raw=load_pe();e={'binary':BINARY.as_posix(),'binary_sha256':SHA,'target_executed':False,'primary_bodies':5,'primary_bytes':697,'ranges':[],'raw':[],'points':[],'dependencies':[]}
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
 for a in[0x101bbe40,0x101bbe38,0x101ac2bc,0x101bbd70,0x101bbd9c,0x101bbe0c,0x101a9af4,0x101a9b48,0x101bbd48,0x101bbdc4,0x101bbde8,0x101e52cc,0x101e52b8]:
  data=b''
  while raw(a+len(data),1)!=b'\0':data+=raw(a+len(data),1)
  pin(a,len(data)+1,data.decode('cp1251'))
 for a,n,label in[(0x101a1e48,8,'double0.5'),(0x101a1370,4,'float0'),(0x1021add0,16,'ENTVARS frags descriptor'),(0x1021adb0,16,'ENTVARS renderfx descriptor')]:pin(a,n,label)
 for off,entry in[(0x144,0x1007a670),(0x13c,0x1007aa00),(0x14c,0x1007aa70),(0x30,0x1007afc0),(0x2c,0x1007b600)]:
  at=0x101bbb70+off;assert struct.unpack('<I',raw(at,4))[0]==entry;pin(at,4,'CSyringe vtable slot '+hex(off)+' binds '+hex(entry))
 # Support is previously REVIEW and receives no primary credit.
 for path in['analysis/server-axe/contract.md','analysis/server-spread-callers/contract.md','analysis/server-glock-deploy/contract.md','analysis/server-client-effects/contract.md','analysis/server-resource-selectors/contract.md','analysis/server-customdecal-senders/native_vm.py']+[f'decompiled/server/partial-pass/functions/0x{a:08x}.c'for a in[0x10119810,0x1011c1a0,0x10116990,0x10116a30,0x10116940,0x1011d150]]:
  f=ROOT/path;assert f.exists();e['dependencies'].append({'path':path,'sha256':sha(f.read_bytes()),'new_primary':False})
 e['instruction_count']=sum(len(x['instructions'])for x in e['ranges']);(P/'audit-a.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8')
 return {'result':'PASS','bodies':5,'bytes':697,'instructions':e['instruction_count'],'raw':len(e['raw']),'dependencies':len(e['dependencies'])}
if __name__=='__main__':print(json.dumps(run()))
