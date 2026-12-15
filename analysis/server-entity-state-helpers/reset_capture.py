"""Read-only bounded native evidence for 100278b0; never executes the DLL."""
from pathlib import Path
import importlib.util,json,struct
ROOT=Path(__file__).resolve().parents[2]
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('capture_helper',HELPER)
m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
def capture():
 p=m.PE();ranges=[];sources=[];pins=[]
 for a,n,primary in [(0x100278b0,71,True),(0x10119fe0,67,False)]:
  r=m.disassemble(p,a,n);r['primary']=primary;ranges.append(r)
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:x}.c'
  sources.append(dict(path=src.relative_to(ROOT).as_posix(),sha256=m.H(src.read_bytes())))
 fields=[]
 for i,name,offset in [(2,'origin',8),(7,'angles',0x50),(10,'v_angle',0x74),(27,'solid',0x10c),(31,'effects',0x118)]:
  a=0x1021aae0+16*i;rec=struct.unpack('<IIIHH',p.raw(a,16));pins.append(p.pin(a,16,'entvars '+name+' descriptor'))
  assert rec[2]==offset and p.z(rec[1])==name
  pins.append(p.pin(rec[1],len(name)+1,'saved field name'))
  fields.append(dict(name=name,offset=hex(offset),type_id=rec[0],count=rec[3],flags=rec[4],record=hex(a)))
 sections=[];absolute=[];rel32=[]
 for name,vs,rva,rs,rp in p.sections:
  name=name.rstrip(b'\0').decode();sections.append(dict(name=name,rva=hex(rva),virtual_size=vs,raw_size=rs,raw_pointer=rp))
  b=p.data[rp:rp+rs];i=b.find(struct.pack('<I',0x100278b0))
  while i>=0:
   absolute.append(dict(section=name,address=hex(p.base+rva+i)));i=b.find(struct.pack('<I',0x100278b0),i+1)
  if name=='.text':
   for i in range(len(b)-4):
    if b[i] in (0xe8,0xe9) and p.base+rva+i+5+struct.unpack_from('<i',b,i+1)[0]==0x100278b0:rel32.append(dict(address=hex(p.base+rva+i),opcode=hex(b[i])))
 data=next(x for x in sections if x['name']=='.data');d=0x10222f34-p.base-int(data['rva'],16)
 assert d>=data['raw_size'] and d+12<=data['virtual_size']
 return dict(binary=m.BINARY.as_posix(),binary_sha256=m.EXPECTED,target_executed=False,helper_sha256=m.H(HELPER.read_bytes()),primary_count=1,ranges=ranges,sources=sources,raw_pins=pins,fields=fields,sections=sections,shared_vector=dict(address='0x10222f34',size=12,storage='PE zero-fill virtual tail; no file-backed bytes; runtime writes not excluded'),absolute_pointer_byte_scan=absolute,rel32_byte_pattern_scan=rel32,reference_scan_limit='Byte patterns, not full instruction-aware callgraph; no callers/class proven by a negative scan')
if __name__=='__main__':print(json.dumps(capture(),ensure_ascii=False,indent=2))
