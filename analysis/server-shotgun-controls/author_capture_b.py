"""Static PE/ASM/source capture for four CShotgun bodies; never executes target."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1006cc00:0x1006ccbc,0x1006d3e0:0x1006dc82,0x1006eb70:0x1006ec2b,0x1006ec30:0x1006ecef}
sha=lambda x:hashlib.sha256(x).hexdigest()
def run():
 b=BINARY.read_bytes();assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0';opt=nt+24;num=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0];assert struct.unpack_from('<H',b,opt)[0]==0x10b
 sects=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(num)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sects:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 e={'binary':BINARY.as_posix(),'binary_sha256':sha(b),'target_executed':False,'primary_bodies':4,'primary_bytes':2776,'ranges':[],'raw':[],'dependencies':[],'points':[]};allins={}
 for a,end in BOUNDS.items():
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';asmfile=P/f'{a:08x}.asm'
  if not asmfile.exists():asmfile=P/'p283_b-asm'/f'{a:08x}.asm'
  asm=asmfile.read_text('utf8')if asmfile.exists()else subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True)
  asm=asm.replace(str(BINARY),BINARY.as_posix()) # Preserve author header spelling; instruction evidence unchanged.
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
 for a,n,meaning in [(0x101a1e48,8,'double0.5'),(0x101a9900,8,'double0.33'),(0x101a1e28,8,'double0.35'),(0x101b9400,8,'double0.6'),(0x101a1390,4,'float1'),(0x101a1370,4,'float0'),(0x101b9268,24,'shotgun_reload_endempty'),(0x101b9280,18,'shotgun_reloadend'),(0x101b9294,19,'shotgun_reload_end'),(0x101a8b30,31,'weapons/mobile/punch_swing.wav'),(0x101aec8c,18,'ironsights_toggle')]:
  if a in[0x101b9268,0x101b9280,0x101b9294,0x101a8b30,0x101aec8c]:n=len(raw(a,128).split(b'\0')[0])+1
  data=raw(a,n);e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':data.hex(),'sha256':sha(data),'meaning':meaning})
 for path,role in [('analysis/server-glock-frame/contract.md','Known shared frame / JustJumped'),('analysis/server-studio-events/contract.md','Known duration1000f390 float32 through ST0'),('analysis/server-client-effects/contract.md','Known fade/shake'),('analysis/server-customdecal-senders/native_vm.py','Immutable instruction-model support'),('analysis/server-spread-settings/contract.md','Known100dfea0 global vector copy RET8, not autoaim'),('analysis/server-player-animation-request/contract.md','Known100ea240 named animation RET8'),('analysis/server-weapon-persistence/contract.md','Known own Shotgun fields and duplicate descriptor'),('analysis/weapons/ranged.md','Existing Primary/Reload coverage support only')]:
  p=ROOT/path;assert p.exists();e['dependencies'].append({'path':path,'sha256':sha(p.read_bytes()),'role':role,'new_primary':False})
 points={
0x1006cc08:'Single time snapshot for all Fidget future-only gates',0x1006cc54:'RNG cdecl(0,599)',0x1006cc62:'Iron byte read after first RNG',0x1006cc6f:'RNG cdecl(0,2)',0x1006cc87:'Third animation arg zero from arithmetic EAX',
0x1006d3ed:'Special reload gate precedes suicide and pending request',0x1006d411:'Signed clip>=1 cancellation condition',0x1006d41a:'Set cancellation on existing weapon pev',0x1006d46d:'Fade sixDWORDcdecl; local black vector',0x1006d472:'Fresh owner after fade',0x1006d47b:'Pressed union0x801',0x1006d48b:'Counter wrap32 increment',0x1006d4a7:'First RNG(5,9), following args are staged shake values',0x1006d4c0:'Second RNG(5,9)',0x1006d4d3:'Signed integer to float conversion',0x1006d4e2:'Shake fiveDWORDcdecl origin,lastRNG,firstRNG,0.15,2',0x1006d4f1:'Combined cleanup28bytes',0x1006d534:'SevenDWORDsound',0x1006d548:'Signed count threshold',0x1006d54e:'Fresh virtual17c',0x1006d554:'Reread suicide after possible exit callback',0x1006d567:'Motion state snapshot for suicide1',0x1006d57f:'Strict ordered now>motion deadline',0x1006d598:'Primary double0.33 addition roundedfloat',0x1006d5b8:'Idle double0.35 addition',0x1006d5ce:'Clear state before animation10',0x1006d606:'Use saved motion state on zero-state branch',0x1006d60e:'Suicide2 before virtual178',
0x1006d61e:'Request BYTE1a4',0x1006d62b:'Own special reloadDWORD1c8 gate',0x1006d65b:'Future-only playerdeadline gate accepts NaN masked',0x1006d682:'Future-only tertiary same snapshot',0x1006d6a3:'Clear iron only, retain request',0x1006d6b2:'Clear request before reload',0x1006d6dd:'Reload processing strict ordered idleexpiry',0x1006d700:'Exact clip==5, not >=5',0x1006d715:'Reserve !=0 includes negative; unvalidated indexedaddress',0x1006d723:'Repeated reload callback bypasses finish cleanup',0x1006d735:'Thirdanimationarg staged at branchsplit',0x1006d76e:'Normal nonempty named request BEFORE animation',0x1006d783:'Normal nonempty deadline sampled AFTER named+animation',0x1006d7f9:'Other finishpaths use refreshed owner',0x1006d803:'Other finishpaths publish deadline BEFORE named request',0x1006d810:'Fresh weaponpev after callbacks',0x1006d81d:'Clear empty marker',0x1006d827:'Clear specialreload',0x1006d845:'Idle floatnow+1',0x1006d84d:'Clear cancellation on latestpev',
0x1006d857:'Initial motion owner cachedEDI',0x1006d888:'Negative-sumsquares CRT fallback static only',0x1006d88d:'Own gate1f8, not1f0',0x1006d8b1:'State2 is gated, never reset here',0x1006d8ce:'Strict primaryexpiry, NaN rejects',0x1006d8d6:'JustJumped on cachedEDI',0x1006d8e3:'Fresh iron after jumpcallback',0x1006d900:'Strict tertiaryexpiry',0x1006d91d:'Jump5 before animation8',0x1006d936:'Actual playerweaponanim staged before GetModelPtr',0x1006d94f:'Duration(model,staged actualsequence), cdecl2DWORD',0x1006d959:'Duration ST0 explicitly roundedfloat',0x1006d97b:'Jumpprimary halfduration doublecalc',0x1006d99a:'Jump-exit state5 branch',0x1006d9ed:'Exit primary fullfloat duration',0x1006da04:'Exit clears state before idlewrite',0x1006da25:'Motionstart requires positive ordered savedspeed',0x1006da66:'State1 before animation8',0x1006da98:'Duration uses actual playerweaponanim',0x1006dac7:'Explicit zero XMM1 before subsequent loop gate',0x1006daed:'Fresh loop owner snapshot',0x1006db39:'Strict loopdeadline',0x1006db3f:'Loop recalculates fresh horizontal velocity',0x1006db67:'Second negativeCRT fallback staticonly',0x1006db7a:'Zero recomputed speed skips loop; unordered enters',0x1006dbbb:'Fresh owner after loopduration',0x1006dbc1:'Restore zero comparison register',0x1006dbe9:'Stop saved-speed comparison rejects positive or NaN ifflagpresent',0x1006dc20:'Stop animation10',0x1006dc63:'Stop clears state then writes onlyprimary',0x1006dc77:'Sharedframe unconditional; fullEAXpasses through',
0x1006eb7c:'Aimtoggle single clock snapshot',0x1006ebc7:'PressedBYTEbit40',0x1006ebd5:'Cvar cdecl pointer',0x1006ebdb:'Cvar ST0 roundedfloat32',0x1006ebf1:'Nonzero or NaN enables toggle',0x1006ebfc:'Read iron fresh after cvar',0x1006ec09:'Normalize onebyte before callback',
0x1006ec4b:'Always globalforward copy RET8; outputunused',0x1006ec50:'Clock read after vectorcopy',0x1006ecad:'Idle animation0 or15, all3DWORD',0x1006ecbc:'Actualsequence staged before GetModelPtr',0x1006ecd5:'Duration based on stagedsequence',0x1006ece2:'ST0 duration plus freshclock then floatstore',0x1006ece4:'Onlyidledeadline written'
 }
 for a,meaning in points.items():e['points'].append({'address':hex(a),'instruction':allins[a],'meaning':meaning})
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for a in[0x100f5da0,0x1000f390,0x1011d560,0x100dfea0,0x100ea240,0x10119c00,0x10119de0,0x100fc9f0,0x1006df20,0x1006e3e0]:
  marker='[REVIEW server:'+hex(a)+']';start=cat.index(marker);end=cat.index('[/REVIEW]',start)+9;source=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';e['dependencies'].append({'address':hex(a),'reviewed':True,'catalog_review':cat[start:end],'source':source.relative_to(ROOT).as_posix(),'source_sha256':sha(source.read_bytes())})
 e['instruction_count']=len(allins)
 fp=P/'fixtures_b.py';report=P/'fixtures_b.md'
 if fp.exists():
  import sys
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(fp)],text=True,encoding='utf8'));e['fixtures']={'script':fp.relative_to(ROOT).as_posix(),'script_sha256':sha(fp.read_bytes()),'report':report.relative_to(ROOT).as_posix(),**result}
 out=P/'audit-b.json';out.write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8');return {'result':'PASS','bodies':4,'bytes':2776,'instructions':len(allins),'raw':len(e['raw']),'points':len(e['points'])}
if __name__=='__main__':print(json.dumps(run()))
