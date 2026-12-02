"""SDK reference layout only; original CoF extension is separately proved by native stores."""
from pathlib import Path
import json,re,ctypes as C
R=Path(__file__).resolve().parents[2]
types={'int':C.c_int32,'short':C.c_int16,'float':C.c_float,'qboolean':C.c_int32,'byte':C.c_uint8,'char':C.c_char,'vec3_t':C.c_float*3,'color24':C.c_uint8*3,'string_t':C.c_int32}
pm=(R/'external/hlsdk-portable/pm_shared/pm_info.h').read_text()
phys=int(re.search(r'#define\s+MAX_PHYSINFO_STRING\s+(\d+)',pm)[1]);assert phys==256
def layout(path,name):
 s=(R/path).read_text();s=re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
 body=re.search(r'struct '+name+r'\s*\{(.*?)\}',s,re.S)[1];fs=[]
 for part in body.split(';'):
  part=part.strip()
  if not part:continue
  m=re.fullmatch(r'(\w+)\s+(\*?\w+)(?:\[(\w+)\])?',part);assert m,part
  ty=C.c_uint32 if m[2].startswith('*')else types[m[1]]
  count=phys if m[3]=='MAX_PHYSINFO_STRING'else int(m[3]or 1)
  fs.append((m[2].lstrip('*'),ty*count if m[3]else ty))
 cls=type(name,(C.Structure,),{'_fields_':fs,'_pack_':4})
 return dict(size=C.sizeof(cls),fields={n:dict(offset=getattr(cls,n).offset,size=C.sizeof(t))for n,t in fs})
result=dict(clientdata=layout('external/hlsdk-portable/common/entity_state.h','clientdata_s'),entvars=layout('external/hlsdk-portable/engine/progdefs.h','entvars_s'))
assert result['clientdata']['size']==0x1dc and result['clientdata']['fields']['physinfo']==dict(offset=0x8c,size=256)
if __name__=='__main__':print(json.dumps(result,indent=2))
