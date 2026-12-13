"""PASS292 A support: read original PE, print JSON only; no target execution."""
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
 pin(0x10212d70,16,'two alert, one pain, one death sample pointers')
 for a in struct.unpack('<4I',raw(0x10212d70,16)):pin(a,len(string(a))+1,'NUL string '+string(a).decode('ascii'))
 for a,n,label in [(0x100b4aa0,34,'engine function table initializer'),(0x1008ac70,5,'ShouldGib XOR EAX EAX RET4'),(0x10087940,3,'CallGib RET0'),(0x101a1380,4,'float2'),(0x101ab020,4,'float minus99'),(0x101a4068,len(string(0x101a4068))+1,'common null sound')]:pin(a,n,label)
 for off in [0x50,0x6c,0x144,0x170,0x174,0x1dc,0x230,0x238,0x22c]:pin(0x101ba038+off,4,'CSpitter vslot '+hex(off))
 cat=(P/'a_prior_reviews.txt').read_text('utf8')
 for a in [269470192, 269175456, 269219968, 269003888, 268990784, 269217728, 268990160]:
  source=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);out['dependencies'].append(dict(source=source,source_sha256=H((R/source).read_bytes()),review=m.group(0)))
 for source in ['analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h']:
  out['dependencies'].append(dict(source=source,source_sha256=H((R/source).read_bytes())))
 return out
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
