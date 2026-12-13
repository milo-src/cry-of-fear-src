"""Static support capture. Original binary is only read. Explicit --write enables output."""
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
 pins=[(0x10212c54,12,'three singleton sound arrays'),(0x101a1f1c,4,'float100'),(0x101a1380,4,'float2'),(0x101ab020,4,'float-99'),(0x101a1f20,4,'float120'),(0x101b8e90,8,'double2.5'),(0x1008ac70,5,'exactzeroShouldGibRET4'),(0x10087940,3,'GibActionRET0'),(0x10212c28,16,'own m_flElectrocuteTime descriptor'),(0x100af9db,16,'skill melee PUSH CALL FSTP producer')]
 for a in [0x101b8bcc,0x101b8bec,0x101b8c08,0x101a4068,0x101b8bb8,0x101cdc38]:pins.append((a,len(raw(a,128).split(b'\0')[0])+1,'native NUL string'))
 for off in [0x50,0x64,0x6c,0xbc,0xd0,0x11c,0x134,0x144,0x168,0x16c,0x170,0x174,0x1b0,0x1dc,0x238]:pins.append((0x101b8c28+off,4,'CSewerboss slot'+hex(off)))
 for a,n,label in pins:
  q=raw(a,n);j['raw'].append(dict(address=hex(a),size=n,bytes_hex=q.hex(),sha256=H(q),label=label))
 cat=(P/'b_prior_reviews.txt').read_text('utf8')
 for a in [0x10087950,0x100bf310,0x100125e0,0x100f91b0,0x100bf880,0x1008ac70,0x10087940,0x100befc0,0x100fc9f0,0x100c0430,0x100c1a70,0x1008bc50,0x10013550,0x1000db80,0x100876d0,0x100155d0,0x100c1f50]:
  src=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);j['dependencies'].append(dict(source=src,source_sha256=H((ROOT/src).read_bytes()),review=m.group(0)))
 for name in ['analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h']:
  j['dependencies'].append(dict(source=name,source_sha256=H((ROOT/name).read_bytes())))
 return j
if __name__=='__main__':print(json.dumps(capture(),ensure_ascii=False,indent=2))
