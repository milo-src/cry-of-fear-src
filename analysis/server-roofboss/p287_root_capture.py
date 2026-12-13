"""PASS287 root evidence, static PE capture only; never loads the target DLL."""
from pathlib import Path
import hashlib,json,struct,subprocess,re
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).parent
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes();sha=lambda q:hashlib.sha256(q).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0' and struct.unpack_from('<H',b,nt+24)[0]==0x10b
sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
def raw(a,n):
 for _,vs,rva,rs,rp in sections:
  d=a-base-rva
  if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
 raise ValueError(hex(a))
def z(a):
 d=b''
 while raw(a,1)!=b'\0':d+=raw(a,1);a+=1;assert len(d)<2048
 return d.decode('ascii')
j=dict(binary=B.as_posix(),binary_sha256=sha(b),target_executed=False,ranges=[],raw=[],descriptors=[],dependencies=[])
def pin(a,n,label):
 d=raw(a,n);j['raw'].append(dict(address=hex(a),size=n,bytes_hex=d.hex(),sha256=sha(d),label=label))
entries=[(0x100685d0,92),(0x10068630,92),(0x10068690,92),(0x100686f0,17),(0x10068710,33),(0x10069660,49),(0x100696a0,49),(0x100696e0,95),(0x10069740,95),(0x100697a0,14),(0x1006a290,5),(0x1006a2a0,5),(0x1006a2b0,5)]
for a,n in entries:
 src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',str(B)],text=True);native=b'';ins=[]
 for l in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',l)
  if m:
   at=int(m[1],16);p=bytes.fromhex(m[2]);assert at==a+len(native)and raw(at,len(p))==p;native+=p
  p=l.split('\t')
  if len(p)>=3 and re.fullmatch('[0-9a-f]{8}:',p[0]):ins.append(dict(address='0x'+p[0][:-1],instruction=' '.join(p[2].split())))
 assert len(native)==n
 j['ranges'].append(dict(entry=hex(a),end_exclusive=hex(a+n),bytes=n,native_hex=native.hex(),native_sha256=sha(native),assembly=asm,instructions=ins,source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes())))
for table,count,cl in [(0x10212b10,2,'CRoofBossHead'),(0x10212b30,12,'CRoofBoss')]:
 for a in range(table,table+16*count,16):
  typ,name,off,cnt,flags=struct.unpack('<IIIHH',raw(a,16));pin(a,16,'descriptor '+z(name));pin(name,len(z(name))+1,'field name '+z(name))
  j['descriptors'].append(dict(address=hex(a),class_name=cl,name=z(name),offset=hex(off),type=typ,count=cnt,flags=flags))
for a in [0x101b804c,0x101b7d20]:pin(a,len(z(a))+1,'save label '+z(a))
for a,n,label in [(0x101b7e04,584,'Boss COL and 145 vslots'),(0x101b7ad8,584,'Head COL and 145 vslots'),(0x101b8180,288,'Target COL and71 vslots'),(0x100b4aa0,34,'GiveFnptrsToDll engine table init')]:pin(a,n,label)
cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
for a in [0x100c19a0,0x100c1ec0,0x10117010,0x1011adc0]:
 src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';d=dict(entry=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()))
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S)
 assert m;d['review']=m.group(0);j['dependencies'].append(d)
for path in ['external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-customdecal-senders/native_vm.py']:
 p=ROOT/path;j['dependencies'].append(dict(source=path,source_sha256=sha(p.read_bytes())))
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges'])
(OUT/'p287_root.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions'],pins=len(j['raw'])))
