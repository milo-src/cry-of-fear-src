"""Read-only full CSubtitleChange lifecycle bodies and native identity pins."""
from pathlib import Path
import sys,importlib.util,json,re,struct
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe_helper',HELPER);h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
PRIMARY=[(0x10076f80,92),(0x10077150,49),(0x10077190,95),(0x100772d0,5)]
DEP=['analysis/server-parent-tree/contract.md','analysis/server-serializer/contract.md','analysis/server-subtitle-main-lifecycle/contract.md','analysis/server-pending-entity-followup/contract.md']

def capture():
 p=h.PE();rows=[]
 for a,n in PRIMARY:
  source=f'decompiled/server/partial-pass/functions/{a:#x}.c';c=(ROOT/source).read_text('utf8')
  m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',c)
  assert m and int(m[1],16)==a and int(m[2],16)+1==a+n
  body=h.disassemble(p,a,n);body.update(source=source,source_sha256=h.H((ROOT/source).read_bytes()));rows.append(body)
 vt=0x101bb148;col=p.u(vt-4);td=p.u(col+12)
 strings=[0x101bb264,td+8,p.u(0x10212e1c)]
 pins=[p.pin(a,len(p.z(a).encode('ascii'))+1,p.z(a))for a in strings]
 pins += [p.pin(vt-4,4,'RTTI locator pointer'),p.pin(col,20,'RTTI complete object locator'),p.pin(td,8,'RTTI type descriptor prefix'),p.pin(vt+0x38,8,'Save Restore vtable slots'),p.pin(0x10212e18,16,'LineToChange integer descriptor')]
 nt=struct.unpack_from('<I',p.data,60)[0];rva,size=struct.unpack_from('<II',p.data,nt+24+96)
 ex=p.base+rva; first=p.u(ex+16);nf=p.u(ex+20);nn=p.u(ex+24);funcs=p.base+p.u(ex+28);names=p.base+p.u(ex+32);ords=p.base+p.u(ex+36)
 named={}
 for i in range(nn):
  oi=struct.unpack('<H',p.raw(ords+i*2,2))[0];named.setdefault(oi,[]).append(p.z(p.base+p.u(names+i*4)))
 exports=[]
 for i in range(nf):
  er=p.u(funcs+i*4);a=p.base+er
  if a in {a for a,n in PRIMARY}:exports.append(dict(address=hex(a),ordinal=first+i,names=named.get(i,[]),forwarder=rva<=er<rva+size))
 assert exports==[dict(address='0x100772d0',ordinal=751,names=['subtitle_linechange'],forwarder=False)],exports
 assert (0x100772d5+struct.unpack('<i',p.raw(0x100772d1,4))[0])&0xffffffff==0x10076f80
 return dict(binary=h.BINARY.as_posix(),binary_sha256=h.EXPECTED,target_executed=False,helper_sha256=h.H(HELPER.read_bytes()),dependency_hashes={s:h.H((ROOT/s).read_bytes())for s in DEP},ranges=rows,pins=pins,primary_count=len(rows),primary_bytes=sum(r['bytes']for r in rows),primary_instructions=sum(len(r['instructions'])for r in rows),export_function_slots=nf,export_names=nn,matching_exports=exports,limitations=['Complete local primary bodies, not full parent or serializer reanalysis.','Private method role names are analytical; class identity RTTI and export name are native-backed.','Original DLL not loaded or executed; no interpreted execution fixtures.'])

if __name__=='__main__':
 result=capture();dest=OUT/'native.json'
 if '--verify' in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('CSubtitleChange lifecycle exact static capture replay PASS')
 else:
  dest.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
  print(json.dumps({k:result[k]for k in ['primary_count','primary_bytes','primary_instructions','matching_exports']},indent=2))
