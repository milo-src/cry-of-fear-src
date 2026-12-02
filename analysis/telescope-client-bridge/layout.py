"""Derive fixed-width fields from the pinned SDK declarations; no game code runs."""
from pathlib import Path
import ctypes as C,re,json
R=Path(__file__).resolve().parents[2]
def body(file,name):
 s=(R/file).read_text(encoding='utf8');s=re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
 return re.search(r'struct '+name+r'\s*\{(.*?)\};',s,re.S)[1]
types={'int':C.c_int32,'short':C.c_int16,'float':C.c_float,'qboolean':C.c_int32,'byte':C.c_uint8,'vec3_t':C.c_float*3,'color24':C.c_uint8*3,'pmplane_t':C.c_float*4}
def make(name,text):
 fs=[]
 for decl in text.split(';'):
  decl=decl.strip()
  if not decl:continue
  m=re.fullmatch(r'(\w+)\s+(.+)',decl,re.S);assert m,decl;ty=types[m[1]]
  for field in m[2].split(','):
   n=re.fullmatch(r'\s*(\w+)\s*(?:\[(\d+)\])?\s*',field);assert n,field
   fs.append((n[1],ty*int(n[2])if n[2]else ty))
 return type(name,(C.Structure,),{'_fields_':fs,'_pack_':4})
State=make('State',body('external/hlsdk-portable/common/entity_state.h','entity_state_s'))
Trace=make('Trace',body('external/hlsdk-portable/common/pmtrace.h','pmtrace_s'))
cl=body('external/hlsdk-portable/common/cl_entity.h','cl_entity_s')
assert re.match(r'\s*int\s+index;\s*qboolean\s+player;\s*entity_state_t\s+baseline;\s*entity_state_t\s+prevstate;\s*entity_state_t\s+curstate;',cl)
offset=8+2*C.sizeof(State)
result=dict(entity_state_size=C.sizeof(State),curstate_offset=offset,curstate_solid=offset+State.solid.offset,curstate_renderfx=offset+State.renderfx.offset,trace_ent=Trace.ent.offset)
assert result==dict(entity_state_size=340,curstate_offset=688,curstate_solid=746,curstate_renderfx=772,trace_ent=48),result
if __name__=='__main__':print(json.dumps(result,indent=2))
