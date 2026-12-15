"""Read-only CRecharge lifecycle native capture; never loads target DLL."""
from pathlib import Path
import importlib.util,json,struct,sys
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe',HELPER);m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
PRIMARY=[(0x100b2b00,92),(0x100b2b60,29),(0x100b2b80,269),(0x100b2d50,34),(0x100b2db0,49),(0x100b2df0,95),(0x100b2e50,135),(0x100b3170,5)]
def capture():
 p=m.PE();ranges=[];pins=[];fields=[]
 for a,n in PRIMARY+[(0x1000aba0,69),(0x10116a30,10)]:
  r=m.disassemble(p,a,n);src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:x}.c'
  r.update(primary=(a,n) in PRIMARY,source=src.relative_to(ROOT).as_posix(),source_sha256=m.H(src.read_bytes()));ranges.append(r)
 for i in range(5):
  a=0x102169c8+16*i;t,name,off,count,flags=struct.unpack('<IIIHH',p.raw(a,16))
  fields.append(dict(address=hex(a),type=t,name=p.z(name),offset=hex(off),count=count,flags=flags))
  pins.extend([p.pin(a,16,'save field'),p.pin(name,len(p.z(name))+1,'field name')])
 for a in [0x101a2490,0x101a54bc,0x101a54d0,0x101a54d8,0x101a54e0,0x101cece4,0x101cecec,0x101ced04,0x101ced1c,0x101cecd8]:pins.append(p.pin(a,len(p.z(a))+1,p.z(a)))
 pins.append(p.pin(0x101cebb4,0x64,'CRecharge COL pointer and slots through5c'))
 nt=struct.unpack_from('<I',p.data,60)[0];ex=p.base+struct.unpack_from('<I',p.data,nt+24+96)[0]
 nf,nn=p.u(ex+20),p.u(ex+24);ft=p.base+p.u(ex+28);names=p.base+p.u(ex+32);ords=p.base+p.u(ex+36);exports=[]
 for i in range(nn):
  nameptr=p.base+p.u(names+4*i);name=p.z(nameptr)
  if name=='func_recharge':
   ordinal=struct.unpack('<H',p.raw(ords+2*i,2))[0];target=p.base+p.u(ft+4*ordinal)
   assert target==0x100b3170;exports.append(dict(name=name,address=hex(target),ordinal=p.u(ex+16)+ordinal))
   pins.extend([p.pin(names+4*i,4,'export name pointer'),p.pin(nameptr,len(name)+1,name),p.pin(ords+2*i,2,'export ordinal index'),p.pin(ft+4*ordinal,4,'export function RVA')])
 assert len(exports)==1
 return dict(binary_sha256=m.EXPECTED,helper_sha256=m.H(HELPER.read_bytes()),target_executed=False,ranges=ranges,pins=pins,fields=fields,exports=exports,primary_count=8,primary_bytes=sum(n for a,n in PRIMARY),primary_instructions=sum(len(r['instructions'])for r in ranges if r['primary']))
if __name__=='__main__':
 d=capture()
 if '--verify' in sys.argv:
  assert d==json.loads((OUT/'lifecycle_native.json').read_text('utf8'));print('lifecycle exact replay PASS')
 else:(OUT/'lifecycle_native.json').write_text(json.dumps(d,indent=2)+'\n',encoding='utf8');print(d['primary_bytes'],d['primary_instructions'])
