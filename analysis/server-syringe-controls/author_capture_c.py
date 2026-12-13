from pathlib import Path
import hashlib,json,struct,subprocess,re
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).parent
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes();sha=lambda q:hashlib.sha256(q).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
def raw(a,n):
 for _,vs,rva,rs,rp in sections:
  d=a-base-rva
  if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
 raise ValueError(hex(a))
u=lambda a:struct.unpack('<I',raw(a,4))[0]
def z(a):
 out=b''
 while raw(a,1)!=b'\0':out+=raw(a,1);a+=1;assert len(out)<2048
 return out.decode('ascii')
def va(off):
 for _,vs,rva,rs,rp in sections:
  if rp<=off<rp+rs:return base+rva+off-rp
 raise ValueError(off)
j=dict(binary=B.as_posix(),binary_sha256=sha(b),target_executed=False,ranges=[],raw=[],semantic_points=[],dependencies=[])
def pin(a,n,label):
 d=raw(a,n);j['raw'].append(dict(address=hex(a),size=n,bytes_hex=d.hex(),sha256=sha(d),label=label))
for a,n in [(0x1007b040,129),(0x1007b110,1236)]:
 src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';asm=subprocess.check_output(['objdump','-d','-Mintel',f'--start-address={a}',f'--stop-address={a+n}',str(B)],text=True);native=b'';ins=[]
 for l in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',l)
  if m:
   at=int(m[1],16);p=bytes.fromhex(m[2]);assert at==a+len(native)and raw(at,len(p))==p;native+=p
  p=l.split('\t')
  if len(p)>=3 and re.fullmatch('[0-9a-f]{8}:',p[0]):ins.append(dict(address='0x'+p[0][:-1],instruction=' '.join(p[2].split())))
 assert len(native)==n
 j['ranges'].append(dict(entry=hex(a),start=hex(a),end_exclusive=hex(a+n),bytes=n,native_hex=native.hex(),native_sha256=sha(native),assembly=asm,instructions=ins,source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes())))
 j['semantic_points'] +=[dict(address=p['address'],exact_instruction=p['instruction'],entry=hex(a))for p in ins]
for a in [0x101bbebc,0x101bbea4]:pin(a,len(z(a))+1,'named player animation '+z(a))
for a,n,label in [(0x101a9724,4,'5 float'),(0x101afebc,4,'48 float'),(0x101a1390,4,'1 float'),(0x101a1e88,8,'1.5 double'),(0x101a1f1c,4,'100 float'),(0x101a1ed8,4,'8 float'),(0x101bbec8,8,'2.8 double')]:pin(a,n,label)
pin(0x100b4aa0,34,'GiveFnptrsToDll engine table copy to10222f48; PEntityOfEntOffset slot69 versus Index slot72')
cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
for a in [0x1007aab0,0x1007a540,0x1007a710,0x1007b0d0,0x10119320,0x1011a800,0x1011a860,0x10119680,0x101186b0,0x100125e0,0x100f9140,0x100ea240]:
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';j['dependencies'].append(dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
for path in ['analysis/server-player-use-revive/contract.md','analysis/server-client-effects/contract.md','analysis/server-player-animation-request/contract.md','analysis/server-trigger-patrol-textwindow/contract.md','external/hlsdk-portable/engine/eiface.h','decompiled/server/partial-pass/functions/0x100b4aa0.c']:
 p=ROOT/path;j['dependencies'].append(dict(source=path,source_sha256=sha(p.read_bytes())))
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges'])
(OUT/'audit-c.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions']))
