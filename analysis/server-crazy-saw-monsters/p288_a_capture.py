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
scope=json.loads((OUT/'p288-scope.json').read_text(encoding='utf8'))
for a,n in [(int(r['entry'],16),r['bytes'])for r in scope['functions']if r['group']=='a']:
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


for a,n,label in [(0x10212bf0,12,'three alert sound pointers'),(0x10212bfc,4,'slice singleton'),(0x10212c00,4,'slash singleton'),(0x101a1f1c,4,'float100'),(0x101a1380,4,'float2'),(0x101a1dd8,4,'float0.5'),(0x101a1390,4,'float1'),(0x101a1378,8,'double0.3'),(0x101ab020,4,'float-99'),(0x1008ac70,5,'alwaysfalse gibdecision'),(0x10087940,3,'noop RET0'),(0x10014050,3,'slot238 noop RET0'),(0x100b4aa0,34,'engine function table initializer')]:pin(a,n,label)
for a in [u(x)for x in range(0x10212bf0,0x10212c04,4)]+[0x101b8560,0x101aaf1c,0x101aaf80,0x101a4068]:pin(a,len(z(a))+1,'literal '+z(a))
for off in [0x2c,0x30,0x50,0x64,0x6c,0xbc,0x11c,0x13c,0x1c0,0x1dc,0x170,0x174,0x230,0x238]:pin(0x101b831c+off,4,'CRCrazy vslot '+hex(off)+' -> '+hex(u(0x101b831c+off)))
cat=(Path(__file__).parent/'prior-reviews.txt').read_text(encoding='utf8')
for r in j['ranges']:
 assert not re.search(r'^\[REVIEW server:'+r['entry']+r'\]',cat,re.M),('already-reviewed',r['entry'])
for a in [0x10087950,0x10087da0,0x100bf880,0x100bf310,0x1008ac70,0x10087940,0x10014050,0x100befc0,0x1008bc50,0x100fc9f0,0x1011a030,0x10116990,0x10116a30,0x10013550,0x100c0200]:
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m,hex(a);src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';j['dependencies'].append(dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
for path in ['external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h','analysis/server-customdecal-senders/native_vm.py']:
 p=ROOT/path;j['dependencies'].append(dict(source=path,source_sha256=sha(p.read_bytes())))
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges']);j['new_review_credit']=0;j['proposed_new_primary_count']=13
j['branches']=[dict(entry=r['entry'],address=i['address'],instruction=i['instruction'],destination=i['instruction'].split()[-1])for r in j['ranges']for i in r['instructions']if i['instruction'].startswith('j')]
(OUT/'p288_a.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions']))
