"""Static PE/ASM/source capture for three CRevolver bodies; never executes target."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10064320:0x10064b81,0x10065c10:0x10065cd8,0x10065ce0:0x10065d7d}
sha=lambda x:hashlib.sha256(x).hexdigest()
def run():
 b=BINARY.read_bytes();assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0';opt=nt+24;num=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0];assert struct.unpack_from('<H',b,opt)[0]==0x10b
 sects=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(num)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sects:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 e={'binary':BINARY.as_posix(),'binary_sha256':sha(b),'target_executed':False,'primary_bodies':3,'primary_bytes':2502,'ranges':[],'raw':[],'dependencies':[],'points':[]};allins={}
 for a,end in BOUNDS.items():
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';asmfile=P/f'{a:08x}.asm'
  if not asmfile.exists():asmfile=P/'p284_b-asm'/f'{a:08x}.asm'
  asm=asmfile.read_text('utf8')if asmfile.exists()else subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True)
  asm=asm.replace(str(BINARY),BINARY.as_posix()) # Preserve author header spelling; instructions and bytes unchanged.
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
 for a,n,meaning in [(0x101a1e48,8,'double0.5'),(0x101a9900,8,'double0.33'),(0x101a1e28,8,'double0.35'),(0x101a1390,4,'float1'),(0x101a1370,4,'float0'),(0x101a8b30,0,'weapons/mobile/punch_swing.wav'),(0x101aec8c,0,'ironsights_toggle'),(0x1021b590,80,'CRevolver five own persistence descriptors'),(0x100b4aa0,34,'Known GiveFnptrsToDll engine table base10222f48')]:
  if n==0:n=len(raw(a,128).split(b'\0')[0])+1
  data=raw(a,n);e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':data.hex(),'sha256':sha(data),'meaning':meaning})
 for i in range(5):
  row=raw(0x1021b590+i*16,16);typ,name,off,count,flags=struct.unpack('<IIIHH',row);data=raw(name,128).split(b'\0')[0]+b'\0';e['raw'].append({'address':hex(name),'bytes':len(data),'bytes_hex':data.hex(),'sha256':sha(data),'meaning':f'descriptor name type{typ} offset{off:x} count{count} flags{flags}'})
 for path,role in [('analysis/server-glock-frame/contract.md','Known shared frame / JustJumped'),('analysis/server-studio-events/contract.md','Known duration1000f390 float32 through ST0'),('analysis/server-client-effects/contract.md','Known fade/shake'),('analysis/server-customdecal-senders/native_vm.py','Immutable instruction-model support'),('analysis/server-spread-settings/contract.md','Known100dfea0 global vector copy RET8, not autoaim'),('analysis/server-weapon-persistence/contract.md','Known Revolver persisted bool12 four-byte serialization intervals'),('analysis/weapons/ranged.md','Existing Primary/Reload coverage support only'),('analysis/server-player-state-hooks/contract.md','Known100f5eb0 TabulateAmmo refreshes14 mirrored counters'),('analysis/network/usermessage-registry.md','AmmoX registry global102264e8 size3'),('external/hlsdk-portable/engine/eiface.h','Engine callback layout with original GiveFnptrsToDll base')]:
  p=ROOT/path;assert p.exists();e['dependencies'].append({'path':path,'sha256':sha(p.read_bytes()),'role':role,'new_primary':False})
 points={268845869: 'Own reload BYTE1fc gate before all frame work', 268845902: 'Cancel BYTE1fd set without clip gate', 268845909: 'Suicide2 independent entry gate', 268845982: 'Fade sixDWORDcdecl; local blackvector', 268845987: 'Fresh owner after fade', 268846012: 'Counter wrap32 increment', 268846040: 'First RNG5..9 with staged shake arguments', 268846065: 'Second RNG5..9', 268846099: 'Shake origin,lastRNG,firstRNG,0.15,2 fiveDWORD', 268846114: 'Combined stack cleanup28', 268846181: 'SevenDWORDsound with signed randompitch', 268846201: 'Signed counter threshold', 268846207: 'Virtual17c fresh dispatch', 268846213: 'Reread suicide after callback', 268846226: 'Snapshot old motionstate for suicide1 branch', 268846256: 'Strict ordered time gate', 268846365: 'Animation14 after state/deadline writes', 268846409: 'Virtual178 after suicide2 publication', 268846415: 'Hold-aim release eligibility states', 268846482: 'Cvar lookup after three strict deadlines', 268846565: 'Iron exit after clear BYTE178 and held/pressed/released union', 268846571: 'Pendingreload BYTE1a4 gate', 268846698: 'Clear iron but retain request before aimexit', 268846713: 'Clear request before actual reload virtual', 268846719: 'Initial motion owner cachedEDI', 268846768: 'Negative-sumsquares CRT fallback static only', 268846846: 'JustJumped on cachedEDI', 268846927: 'Jump state5 before animation12', 268847090: 'Jump-exit duration sampled before exit animation', 268847112: 'Jump-exit animation14 after savedfloatduration', 268847174: 'Motion start uses initial saved horizontal speed', 268847364: 'Refresh loop owner', 268847486: 'Second negative-sumsquares CRT fallback static only', 268847517: 'Loop animation13; fresh zero speed excludes, NaN enters', 268847598: 'Explicit XMM1 zero before stopgate', 268847783: 'Insert tail independent from gated motion', 268847830: 'Clear insert BYTE after cached owner/index, before reservecheck', 268847863: 'Increment clip before decrement reserve, possible alias', 268847869: 'Unvalidated indexed reserve decrement wrap32', 268847882: 'TabulateAmmo on freshly read owner', 268847912: 'MessageBegin mode1 dynamicAmmoX zeroorigin freshedict', 268847924: 'WriteByte current index after Begin callback', 268847930: 'Reread index after WriteByte callback', 268847939: 'Reread owner after combined20byte cleanup', 268847973: 'WriteShort signedclamp0..254 reserve', 268847982: 'MessageEnd after fourbyte cleanup', 268847990: 'Unconditional sharedframe; fullEAX retained', 268852252: 'Single clock snapshot across three future-only gates', 268852331: 'Pressed lowBYTE40 gate', 268852345: 'Cvar cdecl onepointer', 268852351: 'Round Cvar ST0 to float32', 268852373: 'Unordered/nonzero cvar allows toggle', 268852384: 'Own reload BYTE gate after cvar callback', 268852406: 'Normalize iron BYTE before virtual', 268852418: 'Enter virtual12c', 268852429: 'Exit virtual130', 268852475: 'Unconditional known forwardcopy thiscall RET8', 268852480: 'Fresh clock after vector helper', 268852496: 'Only idle future gate, NaN accepted masked', 268852539: 'Animation0 or16 threeDWORD stdmember', 268852554: 'Actual playersequence staged before GetModelPtr', 268852569: 'GetModelPtr only one arg; sequence still staged', 268852579: 'Duration(model,actualsequence) cdecl2DWORD', 268852592: 'x87 add fresh clock to knownfloat32duration', 268852594: 'Onlyidledeadline written'}
 for a,meaning in points.items():e['points'].append({'address':hex(a),'instruction':allins[a],'meaning':meaning})
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for a in[0x100f5da0,0x1000f390,0x1011d560,0x100dfea0,0x10119c00,0x10119de0,0x100fc9f0,0x100f5eb0,0x10064c60,0x10065270]:
  marker='[REVIEW server:'+hex(a)+']';start=cat.index(marker);end=cat.index('[/REVIEW]',start)+9;source=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';e['dependencies'].append({'address':hex(a),'reviewed':True,'catalog_review':cat[start:end],'source':source.relative_to(ROOT).as_posix(),'source_sha256':sha(source.read_bytes())})
 e['instruction_count']=len(allins)
 fp=P/'fixtures_b.py';report=P/'fixtures_b.md'
 if fp.exists():
  import sys
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(fp)],text=True,encoding='utf8'));e['fixtures']={'script':fp.relative_to(ROOT).as_posix(),'script_sha256':sha(fp.read_bytes()),'report':report.relative_to(ROOT).as_posix(),**result}
 out=P/'audit-b.json';out.write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8');return {'result':'PASS','bodies':3,'bytes':2502,'instructions':len(allins),'raw':len(e['raw']),'points':len(e['points'])}
if __name__=='__main__':print(json.dumps(run()))
