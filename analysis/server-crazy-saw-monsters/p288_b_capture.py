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
for a,n in [(0x1006ac10,92),(0x1006ac70,5),(0x1006ac80,5),(0x1006ac90,5),(0x1006aca0,5),(0x1006acb0,17),(0x1006acd0,47),(0x1006ad00,98),(0x1006ad70,400),(0x1006af00,596),(0x1006b160,93),(0x1006b1c0,55),(0x1006b200,52),(0x1006b240,371),(0x1006b3c0,491),(0x1006b5b0,5)]:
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
for a in [0x101b87c0,0x101b87d4,0x101b87e8,0x101b8800,0x101b8818,0x101b8830,0x101a4068,0x101aaf1c,0x101aaf80]:pin(a,len(z(a))+1,'literal '+z(a))
for a,n,label in [(0x101a1380,4,'float2'),(0x101ab020,4,'float-99'),(0x101b79e0,4,'float7'),(0x101a1f1c,4,'float100'),(0x101a1e18,8,'double0.25'),(0x101a1dd8,4,'float0.5'),(0x101a1390,4,'float1'),(0x101a1378,8,'double0.3'),(0x100b4aa0,34,'GiveFnptrsToDll engine table init'),(0x101b857c,580,'CSawCrazy vtable 145 slots'),(0x1008ac70,5,'direct original gib decision always zero'),(0x10087940,3,'direct original gib action no-op')]:pin(a,n,label)
cat=(Path(__file__).parent/'prior-reviews.txt').read_text(encoding='utf8')
for r in j['ranges']:assert '[REVIEW server:'+r['entry']+']'not in cat
for a in [0x100bf880,0x100befc0,0x1008ac70,0x10087940,0x10087950,0x100c0430,0x10116990,0x10116a30,0x1011a030,0x10087da0,0x1008bc50,0x100fc9f0,0x100c0200,0x1000db80,0x10013550,0x100876d0,0x10014050]:
 src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';d=dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()))
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S)
 if m:d['review']=m.group(0)
 j['dependencies'].append(d)
for path in ['external/hlsdk-portable/dlls/monsters.h','external/hlsdk-portable/dlls/activity.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/edict.h','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-customdecal-senders/native_vm.py']:
 p=ROOT/path;j['dependencies'].append(dict(source=path,source_sha256=sha(p.read_bytes())))
for r in j['ranges']+j['raw']:
 a=int(r.get('start',r.get('address')),16);r['rva']=hex(a-base)
 for _,vs,rva,rs,rp in sections:
  if 0<=a-base-rva<rs:r['file_offset']=hex(rp+a-base-rva);break
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges'])
(OUT/'p288_b.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions']))
