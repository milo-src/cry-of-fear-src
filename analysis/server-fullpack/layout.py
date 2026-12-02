"""Fixed-width layout from repository SDK declarations; no native target runs."""
from pathlib import Path
import ctypes as C,re,json
R=Path(__file__).resolve().parents[2]
types={'int':C.c_int32,'short':C.c_int16,'float':C.c_float,'qboolean':C.c_int32,'byte':C.c_uint8,'vec3_t':C.c_float*3,'color24':C.c_uint8*3,'string_t':C.c_int32}
def make(path,name):
 s=(R/path).read_text(encoding='utf8');s=re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
 body=re.search(r'struct '+name+r'\s*\{(.*?)\}',s,re.S)[1];fs=[]
 for decl in body.split(';'):
  decl=decl.strip()
  if not decl:continue
  m=re.fullmatch(r'(\w+)\s+(\*?\w+)(?:\[(\d+)\])?',decl);assert m,decl
  ty=C.c_uint32 if m[2].startswith('*')else types[m[1]]
  fs.append((m[2].lstrip('*'),ty*int(m[3])if m[3]else ty))
 cls=type(name,(C.Structure,),{'_fields_':fs,'_pack_':4})
 return dict(size=C.sizeof(cls),fields={n:dict(offset=getattr(cls,n).offset,size=C.sizeof(t))for n,t in fs})
result=dict(entvars=make('external/hlsdk-portable/engine/progdefs.h','entvars_s'),state=make('external/hlsdk-portable/common/entity_state.h','entity_state_s'))
assert result['state']['size']==0x154
assert result['entvars']['fields']['pContainingEntity']['offset']==0x208
assert result['entvars']['fields']['groupinfo']['offset']==0x240
# These are SDK offsets, not original CoF offsets. Native descriptors and
# instruction operands separately establish +20c/+244 in the original binary.
if __name__=='__main__':print(json.dumps(result,indent=2))
