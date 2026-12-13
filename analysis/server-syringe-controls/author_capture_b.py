"""Static PE/ASM/source capture for two CSyringe bodies; never executes target."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1007abc0:0x1007afbd,0x1007b700:0x1007b795}
sha=lambda x:hashlib.sha256(x).hexdigest()
def run():
 b=BINARY.read_bytes();assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0';opt=nt+24;num=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0];assert struct.unpack_from('<H',b,opt)[0]==0x10b
 sects=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(num)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sects:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 e={'binary':BINARY.as_posix(),'binary_sha256':sha(b),'target_executed':False,'primary_bodies':2,'primary_bytes':1170,'ranges':[],'raw':[],'dependencies':[],'points':[]};allins={}
 for a,end in BOUNDS.items():
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';asmfile=P/f'{a:08x}.asm'
  if not asmfile.exists():asmfile=P/'p281_b-asm'/f'{a:08x}.asm'
  asm=asmfile.read_text('utf8')if asmfile.exists()else subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True)
  ins=[];pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):
    at=int(fs[0][:-1],16);text=' '.join(fs[2].split());ins.append({'address':hex(at),'instruction':text});allins[at]=text
  assert pos==end
  e['ranges'].append({'entry':hex(a),'end_exclusive':hex(end),'bytes':end-a,'native_hex':raw(a,end-a).hex(),'native_sha256':sha(raw(a,end-a)),'assembly':asm,'instructions':ins,'source':src.relative_to(ROOT).as_posix(),'source_sha256':sha(src.read_bytes())})
 for a,n,meaning in [(0x101a1e48,8,'double 0.5')]:
  data=raw(a,n);e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':data.hex(),'sha256':sha(data),'meaning':meaning})
 for path,role in [('analysis/server-glock-frame/contract.md','Known 1011d560 shared frame and 100f5da0 JustJumped'),('analysis/server-studio-events/contract.md','Known 1000f390 duration float32 returned through ST0'),('analysis/server-client-effects/contract.md','Known 1011ab20 global clock FLD'),('analysis/server-customdecal-senders/native_vm.py','Immutable instruction-model support')]:
  p=ROOT/path;assert p.exists();e['dependencies'].append({'path':path,'sha256':sha(p.read_bytes()),'role':role,'new_primary':False})
 points={268938189: 'Entry player snapshot for speed and jump getter', 268938230: 'Only ordered negative sum takes CRT', 268938238: 'First static-only CRT sqrt fallback', 268938260: 'Reload active skips own animation block', 268938273: 'State2 gates without resetting it', 268938295: 'Strict ordered now>primary', 268938303: 'JustJumped on entry player snapshot', 268938308: 'Fresh state after jump getter', 268938332: 'Known-zero state used as third animation arg', 268938339: 'Jump state5 before animation6', 268938364: 'Sequence staged before GetModelPtr', 268938379: 'GetModelPtr only one explicit arg', 268938389: 'Duration model+sequence cdecl', 268938399: 'Duration narrowed to float32', 268938416: 'Half-duration double multiply', 268938435: 'Jump primary deadline', 268938452: 'Jump sequence deadline after fresh time', 268938462: 'Jump exit only when getter returned zero', 268938477: 'Jump exit animation8', 268938561: 'Jump exit state0 before idle', 268938594: 'Motion start requires ordered positive saved speed', 268938609: 'Current owner flags40000', 268938659: 'Motion state1 before animation6', 268938722: 'Motion duration f32 narrowing', 268938764: 'Only primary, no secondary or idle update', 268938784: 'Motion sequence deadline fresh clock', 268938798: 'Fresh player snapshot for loop/stop', 268938868: 'Strict ordered loop deadline', 268938914: 'Second static-only CRT sqrt fallback', 268938933: 'Only ordered zero skips loop animation', 268938945: 'Loop animation7', 268938998: 'Fresh player after duration', 268939018: 'Loop writes sequence deadline only', 268939049: 'Stop rejects positive and NaN saved speed when flag set', 268939071: 'Strict ordered stop deadline', 268939099: 'Stop animation8', 268939166: 'Stop state0 before primary', 268939176: 'Stop writes only primary deadline', 268939186: 'Always shared frame; EAX passes through', 268941063: 'Known global-time helper returns ST0', 268941076: 'Clock result narrowed float32 before comparison', 268941083: 'Idle JA rejects only ordered future; NaN passes', 268941118: 'Primary and secondary share second time snapshot', 268941127: 'Idle requires exact motion state0', 268941139: 'Idle animation0 full three-DWORD ABI', 268941154: 'Fresh player sequence staged before model callback', 268941179: 'Duration model+sequence cdecl', 268941192: 'Duration plus fresh globaltime through x87 FADD', 268941194: 'Single final FSTP to idle deadline'}
 for a,meaning in points.items():e['points'].append({'address':hex(a),'instruction':allins[a],'meaning':meaning})
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for a in[0x100f5da0,0x1000f390,0x1011d560,0x1011ab20]:
  marker='[REVIEW server:'+hex(a)+']';start=cat.index(marker);end=cat.index('[/REVIEW]',start)+9;source=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';e['dependencies'].append({'address':hex(a),'reviewed':True,'catalog_review':cat[start:end],'source':source.relative_to(ROOT).as_posix(),'source_sha256':sha(source.read_bytes())})
 e['instruction_count']=len(allins)
 fp=P/'fixtures_b.py';report=P/'fixtures_b.md'
 if fp.exists():
  import sys
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(fp)],text=True,encoding='utf8'));e['fixtures']={'script':fp.relative_to(ROOT).as_posix(),'script_sha256':sha(fp.read_bytes()),'report':report.relative_to(ROOT).as_posix(),**result}
 out=P/'audit-b.json';out.write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8');return {'result':'PASS','bodies':2,'bytes':1170,'instructions':len(allins),'raw':len(e['raw']),'points':len(e['points'])}
if __name__=='__main__':print(json.dumps(run()))
