"""Read-only bounded class and caller evidence; never loads the original DLL."""
from pathlib import Path
import hashlib, importlib.util, json, struct
ROOT=Path(__file__).resolve().parents[2]
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
SPEC=importlib.util.spec_from_file_location('stranger_capture', HELPER)
M=importlib.util.module_from_spec(SPEC); SPEC.loader.exec_module(M)
CLASSES=[('CBoat',0x1001e610,0x101a7eb8,0x101f90ac,0x100184a0,0x11c),
 ('CCofTelephone',0x1001e640,0x101a8224,0x101f915c,0x10018620,0xe4),
 ('CPuzzleBarButton',0x1001e660,0x101a8344,0x101f91a8,0x100187a0,0x188),
 ('CWheelchair',0x1001e680,0x101a7fdc,0x101f9100,0x10018800,0x388)]
def capture():
 p=M.PE(); pins=[]; rows=[]; ranges=[]
 def pin(a,n,label):
  pins.append(p.pin(a,n,label));return p.raw(a,n)
 def z(a,label):
  value=p.z(a);pin(a,len(value)+1,label);return value
 for name,target,vt,col,factory,size in CLASSES:
  assert p.u(vt-4)==col
  pin(vt-4,4,name+' COL pointer')
  words=struct.unpack('<5I',pin(col,20,name+' complete object locator'))
  assert words[:3]==(0,0,0)
  td=words[3];pin(td,8,name+' TypeDescriptor prefix')
  assert z(td+8,name+' RTTI class name')=='.?AV'+name+'@@'
  pin(vt+0x40,4,name+' capability slot +40');assert p.u(vt+0x40)==target
  # Only the constructor's allocation and vptr linkage are interpreted here.
  r=M.disassemble(p,factory,92);r['scope']='support-only factory identity';ranges.append(r)
  assert p.raw(factory+0x32,5)==b'\x68'+struct.pack('<I',size)
  assert p.raw(factory+0x48,6)==b'\xc7\x00'+struct.pack('<I',vt)
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{factory:x}.c'
  rows.append(dict(class_name=name,target=hex(target),vtable=hex(vt),slot='0x40',
   complete_object_locator=hex(col),type_descriptor=hex(td),factory=hex(factory),
   allocation_bytes=size,allocation_push=hex(factory+0x32),vptr_store=hex(factory+0x48),
   source=src.relative_to(ROOT).as_posix(),source_sha256=M.H(src.read_bytes())))
 rec=struct.unpack('<IIIHH',pin(0x10211780,16,'CBaseEntity saved member descriptor'))
 assert rec[0]==3 and rec[2:]==(0x14,1,0)
 assert z(rec[1],'parent field saved name')=='m_pMoveWith'
 caller=M.disassemble(p,0x10016ea1,0x2d)
 caller['scope']='support fragment of DispatchRestore; not full caller reconstruction'
 ranges.append(caller)
 # Aligned .rdata references only; not a whole-program call graph.
 references=[]
 for name,vs,rva,rs,rp in p.sections:
  if name.rstrip(b'\0')!=b'.rdata':continue
  for d in range(0,rs-3,4):
   a=p.base+rva+d;v=p.u(a)
   if v in {c[1] for c in CLASSES}:references.append(dict(address=hex(a),target=hex(v)))
 assert {(x['address'],x['target'])for x in references}=={(hex(c[2]+0x40),hex(c[1]))for c in CLASSES}
 return dict(binary=M.BINARY.as_posix(),binary_sha256=M.EXPECTED,target_executed=False,
  primary_review_count=0,helper=HELPER.relative_to(ROOT).as_posix(),helper_sha256=M.H(HELPER.read_bytes()),
  classes=rows,parent_descriptor=dict(address='0x10211780',name='m_pMoveWith',offset='0x14',type_id=3,count=1,flags=0),
  aligned_rdata_references=references,raw_pins=pins,support_ranges=ranges,
  support_bytes=sum(r['bytes']for r in ranges),support_instructions=sum(len(r['instructions'])for r in ranges))
if __name__=='__main__':print(json.dumps(capture(),ensure_ascii=False,indent=2))
