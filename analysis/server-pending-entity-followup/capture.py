"""Read-only CSubtitleChange primary bodies and bounded identity/support pins."""
from pathlib import Path
import sys,importlib.util,json,re,struct
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe_helper',HELPER);h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
PRIMARY=[(0x10076fe0,339),(0x100771f0,71),(0x10077240,129)]
SUPPORT=[(0x10076f80,92),(0x1005fbc0,92),(0x10118460,27)]
DEPENDENCIES=['analysis/server-subtitle-main-lifecycle/contract.md','analysis/server-subtitle-playback/contract.md','analysis/server-entity-state-helpers/reset_contract.md']

def capture():
 p=h.PE();rows=[];support=[]
 for group,specs in [(rows,PRIMARY),(support,SUPPORT)]:
  for a,n in specs:
   source=f'decompiled/server/partial-pass/functions/{a:#x}.c';c=(ROOT/source).read_text('utf8')
   m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',c)
   # Support can be a selected prefix; primary is always the exact saved body.
   if group is rows:assert m and int(m[1],16)==a and int(m[2],16)+1==a+n
   body=h.disassemble(p,a,n);body.update(source=source,source_sha256=h.H((ROOT/source).read_bytes()));group.append(body)
 vt=0x101bb148;col=p.u(vt-4);td=p.u(col+12)
 strings=[0x101bb274,0x101a247c,0x101a2488,0x101a2490,0x101b5fb4,0x101a2130,0x101b5fc4,0x101bb264,td+8]
 pins=[p.pin(a,len(p.z(a).encode('ascii'))+1,p.z(a)) for a in strings]
 pins += [p.pin(vt-4,4,'RTTI locator pointer'),p.pin(col,20,'RTTI complete object locator'),p.pin(td,8,'RTTI type descriptor prefix'),p.pin(vt,0x11c,'CSubtitleChange vtable, bounded slots'),p.pin(0x10212e18,16,'CSubtitleChange save descriptor')]
 field=p.u(0x10212e18+4);pins.append(p.pin(field,len(p.z(field))+1,'descriptor field '+p.z(field)))
 return dict(binary=h.BINARY.as_posix(),binary_sha256=h.EXPECTED,target_executed=False,helper_sha256=h.H(HELPER.read_bytes()),dependency_hashes={s:h.H((ROOT/s).read_bytes())for s in DEPENDENCIES},ranges=rows,support_ranges=support,pins=pins,primary_count=len(rows),primary_bytes=sum(r['bytes']for r in rows),primary_instructions=sum(len(r['instructions'])for r in rows),support_bytes=sum(r['bytes']for r in support),support_instructions=sum(len(r['instructions'])for r in support),vtable=hex(vt),vtable_slots={hex(i):hex(p.u(vt+i))for i in range(0,0x11c,4)},limitations=['Primary static bodies only; support captures are contextual and receive no new review credit.','No original DLL execution or instruction interpreter fixtures.','Private method names are analytical unless separately evidenced.','Global vector10222f34..10222f3f has no raw-backed bytes in PE helper; runtime value is not asserted zero.'])

if __name__=='__main__':
 result=capture();dest=OUT/'native.json'
 if '--verify' in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('CSubtitleChange exact static capture replay PASS')
 else:
  dest.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
  print(json.dumps({k:result[k]for k in ['primary_count','primary_bytes','primary_instructions','support_bytes','support_instructions']},indent=2))
