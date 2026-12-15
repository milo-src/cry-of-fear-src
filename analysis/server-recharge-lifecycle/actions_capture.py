"""Read-only CRecharge actions: three full bodies and numerical support pins."""
from pathlib import Path
import sys,importlib.util,json,re,struct,math
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe_helper',HELPER);h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
PRIMARY=[(0x100b2ee0,0x100b316b),(0x100b2cb0,0x100b2d46),(0x100b2d80,0x100b2da3)]

def capture():
 p=h.PE();rows=[]
 for a,end in PRIMARY:
  source=f'decompiled/server/partial-pass/functions/{a:#x}.c';c=(ROOT/source).read_text('utf8');m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',c)
  assert m and int(m[1],16)==a and int(m[2],16)+1==end
  body=h.disassemble(p,a,end-a);body.update(source=source,source_sha256=h.H((ROOT/source).read_bytes()));rows.append(body)
 support=h.disassemble(p,0x1013df50,124)
 sp='decompiled/server/partial-pass/functions/0x1013df50.c';support.update(source=sp,source_sha256=h.H((ROOT/sp).read_bytes()))
 strings=[0x101a2130,0x101cecec,0x101ced04,0x101ced1c]
 pins=[p.pin(a,len(p.z(a))+1,p.z(a))for a in strings]
 constants=[]
 for a,fmt,label in [(0x101ced38,'d','sound start delay'),(0x101ced40,'d','deny delay'),(0x101a1df8,'d','charge interval'),(0x101a1f1c,'f','armor cap'),(0x101a1390,'f','armor step'),(0x101eb558,'f','conversion fallback comparison operand')]:
  pin=p.pin(a,struct.calcsize(fmt),label);value=struct.unpack('<'+fmt,bytes.fromhex(pin['bytes_hex']))[0];pin['value']=value if math.isfinite(value) else None
  if not math.isfinite(value):pin['classification']='NaN' if math.isnan(value) else 'infinity'
  constants.append(pin)
 vt=0x101cebb8;col=p.u(vt-4);td=p.u(col+12)
 pins += [p.pin(vt-4,4,'CRecharge vtable COL pointer'),p.pin(col,20,'CRecharge COL'),p.pin(td,8,'RTTI type descriptor prefix'),p.pin(td+8,len(p.z(td+8))+1,p.z(td+8)),p.pin(vt+8,4,'scheduling vslot8'),p.pin(vt+0xe8,4,'Use vslot e8')]
 nt=struct.unpack_from('<I',p.data,60)[0];rva,size=struct.unpack_from('<II',p.data,nt+24+96);ex=p.base+rva;first=p.u(ex+16);nf=p.u(ex+20);nn=p.u(ex+24);funcs=p.base+p.u(ex+28);names=p.base+p.u(ex+32);ords=p.base+p.u(ex+36);exports=[]
 for i in range(nn):
  oi=struct.unpack('<H',p.raw(ords+i*2,2))[0];addr=p.base+p.u(funcs+oi*4)
  if addr in {a for a,end in PRIMARY}:exports.append(dict(address=hex(addr),ordinal=first+oi,name=p.z(p.base+p.u(names+i*4))))
 return dict(binary=h.BINARY.as_posix(),binary_sha256=h.EXPECTED,target_executed=False,helper_sha256=h.H(HELPER.read_bytes()),ranges=rows,support_ranges=[support],pins=pins,constants=constants,matching_exports=exports,primary_count=3,primary_bytes=sum(r['bytes']for r in rows),primary_instructions=sum(len(r['instructions'])for r in rows),support_bytes=124,support_instructions=len(support['instructions']),dependency_hashes={s:h.H((ROOT/s).read_bytes())for s in ['analysis/server-handles/contract.md','analysis/server-linked-capability-variants/links.md']},limitations=['Read-only complete local actions; indirect helpers/callbacks remain dependencies.','Conversion helper is supporting evidence, no new REVIEW credit.','No original DLL execution or instruction interpreter fixtures.'])

if __name__=='__main__':
 result=capture();dest=OUT/'actions_native.json'
 if '--verify'in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('CRecharge actions exact static capture replay PASS')
 else:
  dest.write_text(json.dumps(result,ensure_ascii=False,indent=2,allow_nan=False)+'\n',encoding='utf8');print(json.dumps({k:result[k]for k in ['primary_bytes','primary_instructions','support_instructions','matching_exports']},indent=2))
