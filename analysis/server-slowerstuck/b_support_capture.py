"""Static support capture. Original binary is only read. Stdout only; no target execution."""
from pathlib import Path
import hashlib,json,struct,re,sys
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
H=lambda q:hashlib.sha256(q).hexdigest()
def capture():
 d=json.loads((P/'native.json').read_text('utf8'));b=Path(d['binary']).read_bytes();assert H(b)==d['binary_sha256'];nt=int.from_bytes(b[60:64],'little');o=nt+24;ss=o+int.from_bytes(b[nt+20:nt+22],'little');base=int.from_bytes(b[o+28:o+32],'little');sec=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[nt+6:nt+8],'little'))]
 def raw(a,n):
  for _,_,v,s,p in sec:
   k=a-base-v
   if 0<=k and k+n<=s:return b[p+k:p+k+n]
  raise AssertionError((a,n))
 j=dict(binary=d['binary'],binary_sha256=d['binary_sha256'],target_executed=False,new_review_credit=0,raw=[],dependencies=[])
 pins=[(0x10212d28,32,'sound arrays flesh3 miss2 wall3'),(0x101a1f1c,4,'float100'),(0x101a1380,4,'float2'),(0x101a1378,8,'double0.3'),(0x101ab020,4,'float minus99'),(0x1008ac70,5,'ShouldGib XOR EAX EAX RET4'),(0x10087940,3,'CallGib RET0'),(0x100afa3e,16,'skill one_slash producer'),(0x100afa4e,16,'skill both_slash producer')]
 for a in [0x101a4068,0x101cdcb8,0x101cdcd0]:pins.append((a,len(raw(a,128).split(b'\0')[0])+1,'native NUL string'))
 for i in range(8):
  a=int.from_bytes(raw(0x10212d28+4*i,4),'little');pins.append((a,len(raw(a,128).split(b'\0')[0])+1,'sound NUL string'))
 for off in [0x60,0x64,0x6c,0xbc,0xd0,0x11c,0x144,0x1dc,0x238]:pins.append((0x101b9dd8+off,4,'CSlowerstuck slot'+hex(off)))
 for a,n,label in pins:
  q=raw(a,n);j['raw'].append(dict(address=hex(a),size=n,bytes_hex=q.hex(),sha256=H(q),label=label))
 cat=(P/'b_prior_reviews.txt').read_text('utf8')
 for a in [268990800, 269218576, 269219968, 269470192, 269003888, 268990784, 269217728, 269007952, 268990160, 268514640, 268491648]:
  src=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);j['dependencies'].append(dict(source=src,source_sha256=H((ROOT/src).read_bytes()),review=m.group(0)))
 for name in ['analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h']:
  j['dependencies'].append(dict(source=name,source_sha256=H((ROOT/name).read_bytes())))
 return j
if __name__=='__main__':print(json.dumps(capture(),ensure_ascii=False,indent=2))
