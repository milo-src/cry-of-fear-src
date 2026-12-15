"""Read-only RTTI/vslot/factory evidence; no original DLL execution."""
from pathlib import Path
import importlib.util, json, struct, sys

ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe_capture',HELPER)
m=importlib.util.module_from_spec(s);s.loader.exec_module(m)

def capture():
 p=m.PE();rows=[];pins=[];factories=[]
 owners=[(0x10078510,0x101bb570,'CSuicider',0x10077c30,0x10077c78),
         (0x100b3ea0,0x101d03f4,'CCycler',None,None),
         (0x100b3ea0,0x101d0644,'CGenericCycler',0x100b3b90,0x100b3bd8),
         (0x100b3ea0,0x101d088c,'CCyclerProbe',0x100b3ad0,0x100b3b18),
         (0x100b2c90,0x101cebb8,'CRecharge',0x100b2b00,0x100b2b48)]
 for entry,vt,name,factory,store in owners:
  assert p.u(vt+0x40)==entry
  col=p.u(vt-4);sig,offset,cd,td,chd=struct.unpack('<IIIII',p.raw(col,20))
  assert (sig,offset,cd)==(0,0,0)
  assert p.z(td+8)=='.?AV'+name+'@@'
  pins.extend([p.pin(vt-4,0x48,'COL pointer and vtable through slot40 '+name),p.pin(col,20,'COL '+name),p.pin(td,8+len(p.z(td+8))+1,'type descriptor '+name)])
  refs=[];writes=[]
  for sect,vs,rva,rs,rp in p.sections:
   b=p.data[rp:rp+rs]
   for needle,target in [(struct.pack('<I',entry),refs),(struct.pack('<I',vt),writes)]:
    i=b.find(needle)
    while i>=0:
     target.append(dict(address=hex(p.base+rva+i),section=sect.rstrip(b'\0').decode()));i=b.find(needle,i+1)
  row=dict(entry=hex(entry),vtable=hex(vt),slot='0x40',type_name=name,col=hex(col),type_descriptor=hex(td),class_hierarchy_descriptor=hex(chd),raw_method_pointer_hits=refs,raw_vtable_pointer_hits=writes)
  if factory:
   r=m.disassemble(p,factory,92)
   assert p.raw(store,6)==b'\xc7\x00'+struct.pack('<I',vt)
   source=ROOT/f'decompiled/server/partial-pass/functions/0x{factory:x}.c'
   r.update(source=source.relative_to(ROOT).as_posix(),source_sha256=m.H(source.read_bytes()))
   factories.append(r);row.update(factory=hex(factory),vptr_store=hex(store))
  rows.append(row)
 return dict(binary_sha256=m.EXPECTED,helper_sha256=m.H(HELPER.read_bytes()),target_executed=False,owners=rows,pins=pins,support_factories=factories,limitations=['Raw pointer occurrence scans are not exhaustive callgraphs.','RTTI/vslot identity proves bindings, not live dispatch or gameplay reachability.','Factory bodies are support evidence only, not additional primary review records.'])

if __name__=='__main__':
 result=capture()
 if '--verify' in sys.argv:
  assert result==json.loads((OUT/'links.json').read_text('utf8'));print('links exact replay PASS')
 else:
  (OUT/'links.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
  print('captured 5 RTTI/vslot bindings and 4 factory bodies')
