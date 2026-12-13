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
for a,n in [(0x10066540,2577)]:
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
for a in [0x101b76ec,0x101b7714,0x101b7790,0x101b77b4,0x101a8b30]:pin(a,len(z(a))+1,'literal '+z(a))
for a,n,label in [(0x101a1390,4,'float 1'),(0x101a9900,8,'double .33'),(0x101a1e28,8,'double .35')]:pin(a,n,label)
for off in [0x158,0x178,0x17c,0x198,0x1c0]:pin(0x101b7470+off,4,'CRifle vslot '+hex(off)+' -> '+hex(u(0x101b7470+off)))
# Four own rifle persistence descriptors, inherited item animation/reload fields, player breath, pev velocity/button/flags.
for a in [0x1021b680,0x1021b690,0x1021b6a0,0x1021b6b0]:
 name=u(a+4);pin(a,16,'native field descriptor '+z(name));pin(name,len(z(name))+1,'native field name '+z(name))
pin(0x100b4aa0,34,'GiveFnptrsToDll engine function table identity')
for a,n,label in [(0x100e65e0,30,'CameraZoom registration store'),(0x100e69e5,30,'HoldBreath registration store'),(0x100f5da0,12,'support getter m_bJustJumped; no new credit')]:pin(a,n,label)
for a in [0x101dae3c,0x101db094]:pin(a,len(z(a))+1,'registration literal '+z(a))
for a in [0x10217fe8,0x1021b0d0]:
 name=u(a+4);pin(a,16,'native field descriptor '+z(name));pin(name,len(z(name))+1,'native field name '+z(name))

cat=(Path(__file__).parent/'prior-reviews.txt').read_text(encoding='utf8')
for a in [0x10066540,0x10067260,0x100678b0,0x100f91b0,0x100f5da0,0x1000f390,0x1011d560,0x100fc9f0,0x10119c00,0x10119de0]:
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';j['dependencies'].append(dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
for a in [0x10066f60,0x10067b90,0x10067fa0,0x10068120,0x10065fe0,0x100664b0,0x10068520]:
 src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';j['dependencies'].append(dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes())))
for path in ['analysis/server-rifle-frame-attack/support/p285_b.md','analysis/server-rifle-frame-attack/support/p285_c.md','analysis/movement/health-stamina.md','external/hlsdk-portable/engine/eiface.h']:
 p=ROOT/path;j['dependencies'].append(dict(source=path,source_sha256=sha(p.read_bytes())))
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges']);j['new_review_credit']=0
(OUT/'audit-c.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions']))
