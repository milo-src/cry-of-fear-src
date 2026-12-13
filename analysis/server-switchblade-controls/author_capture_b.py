"""Static PE/ASM/source capture for three CSwitchblade bodies; never executes target."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10079560:0x1007968a,0x10079990:0x10079e9e,0x1007a440:0x1007a4bc}
sha=lambda x:hashlib.sha256(x).hexdigest()
def run():
 b=BINARY.read_bytes();assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0';opt=nt+24;num=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0];assert struct.unpack_from('<H',b,opt)[0]==0x10b
 sects=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(num)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sects:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 e={'binary':BINARY.as_posix(),'binary_sha256':sha(b),'target_executed':False,'primary_bodies':3,'primary_bytes':1716,'ranges':[],'raw':[],'dependencies':[],'points':[]};allins={}
 for a,end in BOUNDS.items():
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';asmfile=P/f'{a:08x}.asm'
  if not asmfile.exists():asmfile=P/'p282_b-asm'/f'{a:08x}.asm'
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
 for a,n,meaning in [(0x101a1e48,8,'double 0.5'),(0x101a9724,4,'float 5.0')]:
  data=raw(a,n);e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':data.hex(),'sha256':sha(data),'meaning':meaning})
 for path,role in [('analysis/server-glock-frame/contract.md','Known 1011d560 shared frame and 100f5da0 JustJumped'),('analysis/server-studio-events/contract.md','Known 1000f390 duration float32 returned through ST0'),('analysis/server-client-effects/contract.md','Known 1011ab20 global clock FLD'),('analysis/server-customdecal-senders/native_vm.py','Immutable instruction-model support'),('analysis/server-weapon-animation/contract.md','Known1011f640 WeaponBody two stack DWORD RET8 sender'),('analysis/server-player-branch-knife/contract.md','Already-reviewed P1f08 counter producers, no named player field assumption')]:
  p=ROOT/path;assert p.exists();e['dependencies'].append({'path':path,'sha256':sha(p.read_bytes()),'role':role,'new_primary':False})
 points={268932456: 'Single time snapshot for three JA deadline gates', 268932537: 'RandomLong cdecl(0,599)', 268932562: 'Byte178 read after first RNG', 268932575: 'Mode byte204 snapshot before second RNG', 268932582: 'Second RNG high2 staged before either branch', 268932588: 'Nonzero-mode RNG still gets(0,2)', 268932616: 'Known-zero EAX animation third argument', 268932669: 'Zero-mode RNG(0,2)', 268933533: 'Initial state2 conditional reset', 268933567: 'Signed player1f08 bucket source', 268933576: 'Signed below2 bucket0', 268933605: 'Signed above5 bucket', 268933646: 'Signed above8 bucket3', 268933693: 'Compare pevbody to desired bucket', 268933701: 'Write pevbody before callback', 268933726: 'Virtual19c(owner,body) thiscall twoDWORD', 268933732: 'Owner refreshed after body callback', 268933769: 'Negative sum CRT branch only', 268933781: 'Static-only ordered-negative CRT call', 268933838: 'Strict ordered now>primary', 268933846: 'Jump getter on postbody cached owner', 268933851: 'Fresh state after jump getter', 268933873: 'Jump state5 before mode selection', 268933891: 'Nonzero mode jump has model lookup WITHOUT animation', 268933906: 'Hardcoded duration index13 after model callback', 268933923: 'Zero-mode jump animation10', 268933944: 'Hardcoded duration index10 after model callback', 268933952: 'cdecl duration explicit sequence, not playerweaponanim', 268933981: 'Half-duration double multiplier', 268934000: 'Jump primary deadline', 268934017: 'Jump motion deadline separate fresh time', 268934075: 'Jump-exit mode set before external callbacks', 268934081: 'Jump-exit duration15 remains despite callback mode change', 268934161: 'Jump-exit state0 before idlewrite', 268934194: 'Motion start orderedpositive speed', 268934262: 'Motion state1 before animation', 268934301: 'Nonzero-mode motion duration13', 268934392: 'Motion primary half duration', 268934412: 'Motion full-duration deadline', 268934426: 'Loop/stop cached owner', 268934496: 'Strict ordered loop deadline', 268934523: 'Nonzero-mode loop animation14', 268934589: 'Fresh owner after loop duration', 268934630: 'Absentflag bypasses saved-speed predicate', 268934640: 'Positive or NaN speed with flag rejects stop', 268934662: 'Strict ordered stop deadline', 268934713: 'Stop animation12 or15', 268934733: 'Stop duration11 irrespective of selected animation', 268934783: 'Stop state0 before idle deadline', 268934803: 'Always shared frame full EAX pass-through', 268936263: 'First clock ST0', 268936268: 'Idle deadline read after clock callback', 268936283: 'Only ordered future idle rejected', 268936298: 'Same second time snapshot for primary+secondary', 268936329: 'Idle mode byte chooses0 or5', 268936358: 'Second clock after animation', 268936363: 'x87 add literal5, no duration helper', 268936369: 'Only idledeadline write'}
 for a,meaning in points.items():e['points'].append({'address':hex(a),'instruction':allins[a],'meaning':meaning})
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for a in[0x100f5da0,0x1000f390,0x1011d560,0x1011ab20,0x1011f640]:
  marker='[REVIEW server:'+hex(a)+']';start=cat.index(marker);end=cat.index('[/REVIEW]',start)+9;source=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';e['dependencies'].append({'address':hex(a),'reviewed':True,'catalog_review':cat[start:end],'source':source.relative_to(ROOT).as_posix(),'source_sha256':sha(source.read_bytes())})
 e['instruction_count']=len(allins)
 fp=P/'fixtures_b.py';report=P/'fixtures_b.md'
 if fp.exists():
  import sys
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(fp)],text=True,encoding='utf8'));e['fixtures']={'script':fp.relative_to(ROOT).as_posix(),'script_sha256':sha(fp.read_bytes()),'report':report.relative_to(ROOT).as_posix(),**result}
 out=P/'audit-b.json';out.write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8');return {'result':'PASS','bodies':3,'bytes':1716,'instructions':len(allins),'raw':len(e['raw']),'points':len(e['points'])}
if __name__=='__main__':print(json.dumps(run()))
