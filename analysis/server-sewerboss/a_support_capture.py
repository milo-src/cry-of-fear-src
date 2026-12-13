"""Read-only original PE support capture for PASS289 A; stdout only."""
from pathlib import Path
import hashlib,json,struct,re
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');H=lambda b:hashlib.sha256(b).hexdigest()
def run():
 b=B.read_bytes();assert H(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];ss=nt+24+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 def string(a):
  out=b''
  while raw(a,1)!=b'\0':out+=raw(a,1);a+=1;assert len(out)<2048
  return out.decode('ascii')
 d=dict(binary=B.as_posix(),binary_sha256=H(b),target_executed=False,new_review_credit=0,raw=[],dependencies=[])
 def pin(a,n,label):
  q=raw(a,n);d['raw'].append(dict(address=hex(a),size=n,bytes_hex=q.hex(),sha256=H(q),label=label))
 pin(0x10212c38,40,'attack2 alert3 pain2 mace-hitflesh/hitwall/swing pointers')
 for a in list(struct.unpack('<10I',raw(0x10212c38,40)))+[0x101b8e78,0x101aaf1c,0x101aaf80]:pin(a,len(string(a))+1,'literal '+string(a))
 pin(0x100b4aa0,34,'original engine table initializer')
 pin(0x1006c354,25,'HandleAnimEvent RNG gate and direct AttackSound call; full caller in shared native.json')
 for off in [0x2c,0x30,0x13c,0x1c0,0x230,0x234,0x238]:pin(0x101b8c28+off,4,'CSewerboss slot '+hex(off))
 cat=(P/'a_prior_reviews.txt').read_text('utf8')
 for a in [0x100fc9f0,0x10116990,0x10116a30,0x1011a030,0x100c0200,0x100b4aa0]:
  source=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);d['dependencies'].append(dict(address=hex(a),source=source,source_sha256=H((ROOT/source).read_bytes()),review=m.group(0)))
 for source in ['analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h']:
  d['dependencies'].append(dict(source=source,source_sha256=H((ROOT/source).read_bytes())))
 return d
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
