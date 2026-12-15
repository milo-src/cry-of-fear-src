from pathlib import Path
import sys, json, struct, hashlib
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'analysis/server-stranger-player-effect'))
from capture import PE, disassemble, H, BINARY, EXPECTED
OUT=Path(__file__).resolve().parent
ENTRY=0x1001f0f0
SOURCE='decompiled/server/partial-pass/functions/0x1001f0f0.c'
def capture():
 p=PE(); body=disassemble(p,ENTRY,112)
 # Search all mapped raw sections for rel32 CALL/JMP candidates and absolute pointers.
 refs=[]
 for name,vs,rva,rs,rp in p.sections:
  data=p.data[rp:rp+rs]
  for i in range(len(data)-4):
   if data[i] in (0xe8,0xe9) and (p.base+rva+i+5+struct.unpack_from('<i',data,i+1)[0])&0xffffffff==ENTRY:
    refs.append({'address':hex(p.base+rva+i),'opcode':hex(data[i]),'section':name.rstrip(b'\0').decode(),'classification':'raw candidate, not proven instruction boundary'})
 absolute=[]
 needle=struct.pack('<I',ENTRY)
 for name,vs,rva,rs,rp in p.sections:
  data=p.data[rp:rp+rs]; at=0
  while True:
   i=data.find(needle,at)
   if i<0:break
   absolute.append(hex(p.base+rva+i));at=i+1
 nt=struct.unpack_from('<I',p.data,60)[0]; erva,esize=struct.unpack_from('<II',p.data,nt+24+96)
 ex=p.base+erva; ordinal=p.u(ex+16); nf=p.u(ex+20);nn=p.u(ex+24); funcs=p.base+p.u(ex+28);names=p.base+p.u(ex+32);ords=p.base+p.u(ex+36)
 names_by_ord={}
 for i in range(nn):
  oi=struct.unpack('<H',p.raw(ords+i*2,2))[0];names_by_ord.setdefault(oi,[]).append(p.z(p.base+p.u(names+i*4)))
 exports=[{'ordinal':ordinal+i,'names':names_by_ord.get(i,[])} for i in range(nf) if p.base+p.u(funcs+i*4)==ENTRY]
 sources=[SOURCE,'external/hlsdk-portable/dlls/client.cpp','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']
 return {'binary':str(BINARY),'binary_sha256':EXPECTED,'target_executed':False,'body':body,'literal':p.pin(0x101a8464,18,'models/player.mdl with NUL'),'source_hashes':{s:H((ROOT/s).read_bytes())for s in sources},'references':{'raw_rel32_candidates':refs,'raw_absolute_pointer_candidates':absolute,'matching_exports':exports,'export_functions_examined':nf,'export_names_examined':nn},'limitations':['Read-only static capture; raw reference scan does not prove exhaustive dynamic reachability.','SDK names are source analogues, not recovered private symbols.']}
if __name__=='__main__':
 result=capture(); dest=OUT/'model_capture.json'
 if '--verify' in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('model capture exact replay PASS')
 else:dest.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps({'instructions':len(result['body']['instructions']),'references':result['references']},indent=2))
