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
j=dict(image_base=hex(base),sections=[dict(name=q[0].rstrip(b'\0').decode(),virtual_size=q[1],rva=hex(q[2]),raw_size=q[3],raw_offset=hex(q[4]))for q in sections],binary=B.as_posix(),binary_sha256=sha(b),target_executed=False,ranges=[],raw=[],semantic_points=[],dependencies=[])
def pin(a,n,label):
 d=raw(a,n);j['raw'].append(dict(address=hex(a),size=n,bytes_hex=d.hex(),sha256=sha(d),label=label))
for a,n in [(0x10068740,9),(0x100687c0,411),(0x10069ac0,43),(0x10069af0,50),(0x10069b60,1284),(0x1006a070,70)]:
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
for a in [0x101b7d84,0x101b7dc0,0x101b7dd4]:pin(a,len(z(a))+1,'literal '+z(a))
for a,n,label in [(0x101a1370,4,'float0'),(0x101a1390,4,'float1'),(0x101a1eb8,4,'float4'),(0x101a1dcc,4,'float0.1'),(0x101a1df8,8,'double0.1'),(0x100b4aa0,34,'GiveFnptrsToDll engine table init')]:pin(a,n,label)
for off in [0x124,0x14c,0x114,0xd0,0x64]:pin(0x101b7adc+off,4,'CRoofBossHead actual vtable slot '+hex(off))
for a in [0x10212b10,0x10212b20,0x10216e08,0x10216f78]:
 name=u(a+4);pin(a,16,'descriptor '+z(name));pin(name,len(z(name))+1,'field name '+z(name))
cat=(Path(__file__).parent/'prior-reviews.txt').read_text(encoding='utf8')
for a in [0x10017740,0x10017780,0x10017790,0x100177a0,0x1000eda0,0x1011a8d0,0x101028e0,0x100fc9f0,0x100bfc50,0x100bc7e0,0x100882c0]:
 src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';d=dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()))
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S)
 if m:d['review']=m.group(0)
 j['dependencies'].append(d)
for path in ['external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/edict.h','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-customdecal-senders/native_vm.py']:
 p=ROOT/path;j['dependencies'].append(dict(source=path,source_sha256=sha(p.read_bytes())))
for r in j['ranges']+j['raw']:
 a=int(r.get('start',r.get('address')),16);r['rva']=hex(a-base)
 for _,vs,rva,rs,rp in sections:
  if 0<=a-base-rva<rs:r['file_offset']=hex(rp+a-base-rva);break
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges'])
(OUT/'p287_b.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions']))
