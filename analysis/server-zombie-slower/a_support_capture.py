"""PASS290 A support: read original PE, print JSON only; no target execution."""
from pathlib import Path
import hashlib,json,struct,re
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');H=lambda b:hashlib.sha256(b).hexdigest()
def run():
 b=B.read_bytes();assert H(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];ss=nt+24+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 def string(a):
  q=b''
  while raw(a,1)!=b'\0':q+=raw(a,1);a+=1;assert len(q)<2048
  return q
 out=dict(binary=B.as_posix(),binary_sha256=H(b),target_executed=False,new_review_credit=0,raw=[],dependencies=[])
 def pin(a,n,label):
  q=raw(a,n);out['raw'].append(dict(address=hex(a),size=n,bytes_hex=q.hex(),sha256=H(q),label=label))
 pin(0x10212cd0,28,'two attack, three alert, two pain sample pointers')
 for a in list(struct.unpack('<7I',raw(0x10212cd0,28)))+[0x101a4068]:pin(a,len(string(a))+1,'NUL string '+string(a).decode('ascii'))
 for a,n,label in [(0x10071dc0,3,'sound gate exact zero; B primary'),(0x1008ac70,5,'ShouldGib exactzero RET4'),(0x10087940,3,'GibAction RET0'),(0x1000eb70,51,'SetBoneController RET8/ST0 wrapper'),(0x100b4aa0,34,'engine function table initializer'),(0x101ab020,4,'float negative99'),(0x10071d25,24,'event nonzero RNG direct AttackSound caller')]:pin(a,n,label)
 for off in [0x50,0x6c,0x134,0x144,0x170,0x174,0x230,0x238]:pin(0x101b9b74+off,4,'CZombie vslot '+hex(off))
 cat=(P/'a_prior_reviews.txt').read_text('utf8')
 for a in [0x100fc9f0,0x1008ac70,0x10087940,0x100befc0,0x100876d0,0x100c0430,0x1000eb70,0x1000f880,0x100b4aa0]:
  source=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);out['dependencies'].append(dict(source=source,source_sha256=H((R/source).read_bytes()),review=m.group(0)))
 for source in ['decompiled/server/partial-pass/functions/0x10071dc0.c','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h']:
  out['dependencies'].append(dict(source=source,source_sha256=H((R/source).read_bytes())))
 return out
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
