"""Read-only CCycler action bodies and concrete vtable bindings."""
from pathlib import Path
import sys,importlib.util,json,re,struct
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe_helper',HELPER);h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
PRIMARY=[(0x100b4620,0x100b46cd),(0x100b4700,0x100b4795),(0x100b49c0,0x100b49f4),(0x100b3e90,0x100b3e93)]
DEP=['analysis/server-animation-state/contract.md','analysis/server-studio-events/contract.md','analysis/server-linked-capability-variants/links.md']

def capture():
 p=h.PE();rows=[]
 for a,end in PRIMARY:
  source=f'decompiled/server/partial-pass/functions/{a:#x}.c';c=(ROOT/source).read_text('utf8');m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',c)
  assert m and int(m[1],16)==a and int(m[2],16)+1==end
  body=h.disassemble(p,a,end-a);body.update(source=source,source_sha256=h.H((ROOT/source).read_bytes()));rows.append(body)
 pins=[p.pin(0x101d0b18,len(p.z(0x101d0b18))+1,p.z(0x101d0b18))];bindings=[]
 for vt in [0x101d03f4,0x101d0644,0x101d088c]:
  col=p.u(vt-4);td=p.u(col+12);name=p.z(td+8)
  pins.extend([p.pin(vt-4,4,'COL pointer'),p.pin(col,20,'COL'),p.pin(td,8,'RTTI descriptor header'),p.pin(td+8,len(name)+1,name),p.pin(vt,0xec,'bounded vtable through Use')])
  bindings.append(dict(vtable=hex(vt),rtti=name,slots={hex(off):hex(p.u(vt+off))for off in [8,0x64,0xbc,0xe0,0xe8]}))
 return dict(binary=h.BINARY.as_posix(),binary_sha256=h.EXPECTED,target_executed=False,helper_sha256=h.H(HELPER.read_bytes()),dependency_hashes={s:h.H((ROOT/s).read_bytes())for s in DEP},ranges=rows,pins=pins,bindings=bindings,primary_count=4,primary_bytes=sum(r['bytes']for r in rows),primary_instructions=sum(len(r['instructions'])for r in rows),limitations=['Complete local action bodies; called animation and scheduling helpers remain separately reviewed dependencies.','No original DLL execution or instruction interpreter fixtures.','Method role names are analytical unless separately evidenced.'])

if __name__=='__main__':
 result=capture();dest=OUT/'actions_native.json'
 if '--verify'in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('Cycler actions exact static capture replay PASS')
 else:
  dest.write_text(json.dumps(result,ensure_ascii=False,indent=2,allow_nan=False)+'\n',encoding='utf8');print(json.dumps({k:result[k]for k in ['primary_bytes','primary_instructions','bindings']},indent=2))
