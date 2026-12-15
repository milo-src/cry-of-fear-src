"""Read-only full-body cycler lifecycle evidence; never executes target DLL."""
from pathlib import Path
import importlib.util,json,struct,sys
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe',HELPER);m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
PRIMARY=[(0x100b41f0,243),(0x100b4010,95),(0x100b3f50,49),(0x100b4440,81),(0x100b42f0,126),(0x100b3d90,181)]
def capture():
 p=m.PE();ranges=[];pins=[]
 for a,n in PRIMARY:
  r=m.disassemble(p,a,n);src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:x}.c'
  r.update(primary=True,source=src.relative_to(ROOT).as_posix(),source_sha256=m.H(src.read_bytes()));ranges.append(r)
 t,name,off,count,flags=struct.unpack('<IIIHH',p.raw(0x10216a18,16))
 field=dict(name=p.z(name),type=t,offset=hex(off),count=count,flags=flags)
 assert field==dict(name='m_animate',type=10,offset='0x368',count=1,flags=0)
 pins.extend([p.pin(0x10216a18,16,'save field'),p.pin(name,len(p.z(name))+1,'field name'),p.pin(0x101a1e78,8,'double one'),p.pin(0x101a1ee4,4,'float sixteen')])
 for a in [0x101d0b10,0x101d0ae4,0x101d0ad0,0x101d0638]:pins.append(p.pin(a,len(p.z(a))+1,p.z(a)))
 for vt in [0x101d03f4,0x101d0644,0x101d088c]:pins.append(p.pin(vt-4,0x138,'cycler COL pointer and slots through130'))
 return dict(binary_sha256=m.EXPECTED,helper_sha256=m.H(HELPER.read_bytes()),target_executed=False,ranges=ranges,pins=pins,field=field,primary_count=6,primary_bytes=sum(n for a,n in PRIMARY),primary_instructions=sum(len(r['instructions'])for r in ranges))
if __name__=='__main__':
 d=capture()
 if '--verify' in sys.argv:
  assert d==json.loads((OUT/'lifecycle_native.json').read_text('utf8'));print('cycler lifecycle exact replay PASS')
 else:(OUT/'lifecycle_native.json').write_text(json.dumps(d,indent=2)+'\n',encoding='utf8');print(d['primary_bytes'],d['primary_instructions'])
