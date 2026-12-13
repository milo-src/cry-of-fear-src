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
j=dict(binary=B.as_posix(),binary_sha256=sha(b),target_executed=False,ranges=[],raw=[],classes=[],semantic_points=[],dependencies=[])
def pin(a,n,label):
 d=raw(a,n);j['raw'].append(dict(address=hex(a),size=n,bytes_hex=d.hex(),sha256=sha(d),label=label))
rows=[('CRevolver',0x1021b590,5,0x101e67c4),('CRifle',0x1021b680,4,0x101e678c),('CShotgun',0x1021b6c0,4,0x101e6794),('CSwitchblade',0x1021b700,2,0x101e67a0),('CSyringe',0x1021b720,1,0x101e67b0)]
cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
for i,(name,table,count,block)in enumerate(rows):
 restore=0x1011eb60+i*0x40;save=0x1011f380+i*0x60;assert z(block)==name;pin(block,len(name)+1,'section '+name);pin(table,count*16,name+' descriptors')
 fields=[]
 for f in range(count):
  a=table+16*f;ty,np,off,cnt,flags=struct.unpack('<IIIHH',raw(a,16));nn=z(np);pin(np,len(nn)+1,name+' field '+nn);fields.append(dict(address=hex(a),type=ty,name_pointer=hex(np),name=nn,offset=hex(off),count=cnt,flags=flags))
 needle=struct.pack('<II',save,restore);hits=[];start=0
 while True:
  p=b.find(needle,start)
  if p<0:break
  start=p+1
  try:
   v=va(p)-0x38;col=u(v-4);td=u(col+12)
   if z(td+8)=='.?AV'+name+'@@':hits.append((v,col,td))
  except (ValueError,UnicodeDecodeError):pass
 assert len(hits)==1,(name,hits)
 v,col,td=hits[0];chd=u(col+16);ba=u(chd+12);nb=u(chd+8)
 for a,n,label in [(v-4,4,'COL pointer'),(col,20,'COL'),(td,len(z(td+8))+9,'type'),(chd,16,'CHD'),(ba,nb*4,'base array'),(v+0x38,8,'Save Restore slots')]:pin(a,n,name+' '+label)
 bases=[]
 for k in range(nb):
  d=u(ba+k*4);t=u(d);nn=z(t+8);pin(d,24,name+' base descriptor');pin(t,len(nn)+9,name+' base type');bases.append(nn)
 j['classes'].append(dict(name=name,vptr=hex(v),col=hex(col),type=hex(td),chd=hex(chd),base_array=hex(ba),bases=bases,save=hex(save),restore=hex(restore),block=hex(block),descriptor=hex(table),count=count,fields=fields))
 for entry,n,kind in [(restore,49,'Restore'),(save,95,'Save')]:
  # Initial pending status is verified by stage preparation; replay after integration is allowed.
  source=ROOT/f'decompiled/server/partial-pass/functions/0x{entry:08x}.c';asm=subprocess.check_output(['objdump','-d','-Mintel',f'--start-address={entry}',f'--stop-address={entry+n}',str(B)],text=True);ins=[];native=b''
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    a=int(m[1],16);part=bytes.fromhex(m[2]);assert a==entry+len(native)and raw(a,len(part))==part;native+=part
   p=line.split('\t')
   if len(p)>=3 and re.fullmatch('[0-9a-f]{8}:',p[0]):ins.append(dict(address='0x'+p[0][:-1],instruction=' '.join(p[2].split())))
  assert len(native)==n
  j['ranges'].append(dict(entry=hex(entry),start=hex(entry),end_exclusive=hex(entry+n),bytes=n,native_hex=native.hex(),native_sha256=sha(native),assembly=asm,instructions=ins,source=source.relative_to(ROOT).as_posix(),source_sha256=sha(source.read_bytes()),class_name=name,kind=kind))
  j['semantic_points'] +=[dict(address=p['address'],exact_instruction=p['instruction'],entry=hex(entry))for p in ins]
for a in [0x1011ede0,0x1011e7a0,0x1011adc0,0x10117010]:
 m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',cat,re.M|re.S);assert m;src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';j['dependencies'].append(dict(address=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src.read_bytes()),review=m.group(0)))
j['primary_count']=len(j['ranges']);j['primary_bytes']=sum(x['bytes']for x in j['ranges']);j['instructions']=sum(len(x['instructions'])for x in j['ranges'])
(OUT/'audit-c.json').write_text(json.dumps(j,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(dict(bodies=j['primary_count'],bytes=j['primary_bytes'],instructions=j['instructions'],classes=j['classes']),indent=2))
