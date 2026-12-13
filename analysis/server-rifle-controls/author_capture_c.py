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
for a,n in [(0x10065fe0,430),(0x100664b0,129),(0x10067b90,493),(0x10067d80,198),(0x10067fa0,377),(0x10068120,233),(0x10068210,138)]:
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
for a in [0x101b7868,0x101b7854,0x101b0808,0x101b7828,0x101b7648,0x101aeab4,0x101aeabc,0x101aeae4,0x101aeb0c]:pin(a,len(z(a))+1,'literal '+z(a))
for a,n,label in [(0x101a1390,4,'1 float'),(0x101a1ee0,4,'10 float'),(0x101a1e18,8,'0.25 double'),(0x101a1e88,8,'1.5 double'),(0x101ae0b0,8,'0.83 double'),(0x101a9b50,8,'0.66 double'),(0x101a1f28,4,'200 float'),(0x101a1f00,4,'60 float'),(0x101ab670,4,'40 float'),(0x101a1eec,4,'20 float')]:pin(a,n,label)
pin(0x100b4aa0,34,'GiveFnptrsToDll engine table base10222f48; RandomLong slot90/off168 at102230b0')
pin(0x1000d5a0,66,'support-only actual Player104 origin+view_ofs hidden output RET4; no new primary')
for table,off in [(0x101a4da8,0x6c),(0x101a4da8,0x104),(0x101a4da8,0x228),(0x101b7470,0x8),(0x101b7470,0x198),(0x101b7470,0x17c),(0x101b7470,0x190),(0x101b7470,0x178),(0x101b7470,0x1a8)]:pin(table+off,4,'vtable '+hex(table)+' slot '+hex(off)+' -> '+hex(u(table+off)))
for a in [0x1021adc0,0x1021b0a0,0x1021b218,0x1021b228,0x1021b238,0x1021b428,0x1021b680,0x1021b690,0x1021b6a0,0x1021b6b0]:
 name=u(a+4);pin(a,16,'native field descriptor '+z(name));pin(name,len(z(name))+1,'native field name '+z(name))
for a,label in [(0x10208c7c,'CRifle DoReload export ordinal90'),(0x10208d70,'CRifle InsertBullet export ordinal151'),(0x10208f04,'CRifle RifleEjectBrass export ordinal252'),(0x10208fec,'CRifle SuicideShot export ordinal310')]:pin(a,4,label)
cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
for a in [0x10067260,0x100678b0,0x10066540,0x100f5eb0,0x10119320,0x1011cf70,0x100e8b40,0x100ea240,0x10119de0,0x10119c00,0x100f3d90,0x100fc9f0,0x10116a40,0x100e59f0,0x1000d5a0,0x100e01e0,0x1011e4a0]:
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';j['dependencies'].append(dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
for path in ['analysis/server-glock-attacks/contract.md','analysis/server-client-effects/contract.md','analysis/server-player-animation-request/contract.md','analysis/network/playsfx-server-contract.md','analysis/server-item-lifecycle/contract.md','analysis/server-mp5-scripted/contract.md','analysis/server-weapon-persistence/audit-c.md','analysis/movement/health-stamina.md','external/hlsdk-portable/engine/eiface.h','decompiled/server/partial-pass/functions/0x100b4aa0.c']:
 p=ROOT/path;j['dependencies'].append(dict(source=path,source_sha256=sha(p.read_bytes())))
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges'])
(OUT/'audit-c.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions']))
