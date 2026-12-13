"""Static PE/ASM/source capture for four CRifle bodies; never executes target."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10066f60:0x10067153,0x100682a0:0x1006848b,0x10068490:0x10068520,0x10068520:0x10068595}
sha=lambda x:hashlib.sha256(x).hexdigest()
def run():
 b=BINARY.read_bytes();assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0';opt=nt+24;num=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0];assert struct.unpack_from('<H',b,opt)[0]==0x10b
 sects=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(num)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sects:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 e={'binary':BINARY.as_posix(),'binary_sha256':sha(b),'target_executed':False,'primary_bodies':4,'primary_bytes':1251,'ranges':[],'raw':[],'dependencies':[],'points':[]};allins={}
 for a,end in BOUNDS.items():
  src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';asmfile=P/f'{a:08x}.asm'
  if not asmfile.exists():asmfile=P/'p285_b-asm'/f'{a:08x}.asm'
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
 for a,n,meaning in [(0x101a1e18,8,'double0.25'),(0x100e65e0,30,'Bounded CameraZoom RegUserMsg return stored102265cc'),(0x100e6843,25,'Bounded IronSights RegUserMsg return stored10226668'),(0x100e69e5,30,'Bounded HoldBreath RegUserMsg return stored102266c4'),(0x101dae3c,0,'CameraZoom registration name'),(0x101dafa4,0,'IronSights registration name'),(0x101db094,0,'HoldBreath registration name'),(0x101b7768,0,'models/weapons/rifle/v_rifle_scope.mdl'),(0x101b76c8,0,'models/weapons/rifle/v_rifle.mdl'),(0x101b7714,0,'player/vocal/breathing/release_breath.wav'),(0x100b4aa0,34,'Known GiveFnptrsToDll engine table base10222f48'),(0x1021b680,64,'CRifle four native own persistence descriptors'),(0x101b7470+0x1ac,4,'actual ToggleZoom virtual'),(0x101b7470+0x1c4,4,'actual Idle virtual')]:
  if n==0:n=len(raw(a,128).split(b'\0')[0])+1
  data=raw(a,n);e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':data.hex(),'sha256':sha(data),'meaning':meaning})
 for a in [0x1021b680+i*16 for i in range(4)]+[0x1021ac00,0x1021b0d0,0x1021b2c8]:
  row=raw(a,16);typ,name,off,count,flags=struct.unpack('<IIIHH',row)
  for addr,data,meaning in [(a,row,f'Native descriptor offset{off:x} type{typ} count{count} flags{flags}'),(name,raw(name,128).split(b'\0')[0]+b'\0',f'Name for native offset{off:x}')]:
   e['raw'].append({'address':hex(addr),'bytes':len(data),'bytes_hex':data.hex(),'sha256':sha(data),'meaning':meaning})
 for path,role in [('analysis/server-studio-events/contract.md','Known duration1000f390 float32 through ST0'),('analysis/server-client-effects/contract.md','Known fade sixDWORD'),('analysis/server-customdecal-senders/native_vm.py','Immutable instruction-model support'),('analysis/server-spread-settings/contract.md','Known100dfea0 global vector copy RET8, not autoaim'),('analysis/server-weapon-persistence/contract.md','Known CRifle own fields and four-byte bool serialization'),('analysis/weapons/ranged.md','Existing Primary/Reload coverage support only'),('analysis/movement/health-stamina.md','Existing Frame10066540 hold-breath subset ONLY'),('analysis/network/usermessage-registry.md','CameraZoom/IronSights/HoldBreath names and globals'),('analysis/network/usermessage-registry.json','Registration provenance and bounded client links'),('decompiled/server/partial-pass/functions/0x100e5fc0.c','Registration source locator, only three bounded native slices pinned here'),('external/hlsdk-portable/engine/eiface.h','Engine callback layout with original GiveFnptrsToDll base')]:
  p=ROOT/path;assert p.exists();e['dependencies'].append({'path':path,'sha256':sha(p.read_bytes()),'role':role,'new_primary':False})
 points={268857193: 'Only entry read raised BYTE106; branch remains selected across callbacks', 268857209: 'Recipient staged before branch; MessageBegin has four arguments', 268857237: 'Reuses recipient stackslot for Coord666 after only12byte cleanup', 268857269: 'First MessageEnd while three DWORD stillstaged', 268857275: 'Fresh recipient after first message', 268857306: 'Combined cleanup24 leaves one slot reused by coordinates', 268857364: 'Final three argument cleanup12 before second End', 268857426: 'Native vuser2.x offset274 setfloat30, not fovdescriptor', 268857448: 'Scope model stringoffset relative freshG98', 268857463: 'Viewmodel offsetbc before Fade', 268857479: 'Fade sixDWORD cdecl black,.2,0,255,0', 268857629: 'Exit Fade BEFORE modelrestore', 268857634: 'Fresh W16c after Fade; zeroonly selects defaultmodel', 268857673: 'Restoredmodel to freshP.pev; EAX=currentpev', 268862123: 'Single time snapshot for three future-only JA gates', 268862207: 'Raised BYTE branch no button/cvar/ammo gate', 268862224: 'Raised1 before animation7', 268862231: 'Actual animation has THREE DWORD args', 268862249: 'Schedule0.1 before setting Zoom think', 268862262: 'ThinkZoom overwrites callback mutation after scheduler', 268862315: 'Enter Fade black,.1,1,255,5 on freshplayer', 268862330: 'Raised0 before animation8', 268862345: 'Actual nested PostZoom, which rereads raised independently', 268862356: 'Fresh breath BYTE after PostZoom', 268862365: 'Clear breath before MessageBegin', 268862397: 'HoldBreath message mode8 with four arguments', 268862464: 'SevenDWORDsound after freshedict', 268862469: 'Reload owner after sound', 268862497: 'Exit CameraZoom message mode1', 268862553: 'vuser2.x float90 after last End, not fovdescriptor', 268862575: 'Double0.25 added to freshfloat clock', 268862591: 'MOVUPS all four deadlines at once', 268862635: 'Unconditional forward copy RET8 before gates', 268862656: 'Onlyfutureidle gate; equality/unorderedpasses', 268862686: 'Animation0 regardless raised and iron bytes', 268862701: 'Actualsequence staged before GetModelPtr', 268862716: 'GetModelPtr oneDWORD only', 268862726: 'Duration(model,stagedsequence) cdecl2DWORD', 268862739: 'x87 add freshclock to knownfloat32duration', 268862741: 'Only idledeadline updated', 268862780: 'Zoom CameraZoom mode1/Coord400/bytes1,1', 268862824: 'Fresh owner loaded after MessageEnd', 268862838: 'Reuses remaining coordslot for schedulerfloat0.15', 268862845: 'vuser2.x float85 before scheduler', 268862857: 'Scheduler on freshweaponvptr', 268862860: 'ThinkPostZoom written AFTER scheduler; fullEAXretained'}
 for a,meaning in points.items():e['points'].append({'address':hex(a),'instruction':allins[a],'meaning':meaning})
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for a in[0x1000f390,0x100dfea0,0x10119c00,0x100fc9f0,0x10066540,0x10067260,0x100678b0,0x1011f3e0,0x1011eba0]:
  marker='[REVIEW server:'+hex(a)+']';start=cat.index(marker);end=cat.index('[/REVIEW]',start)+9;source=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';e['dependencies'].append({'address':hex(a),'reviewed':True,'catalog_review':cat[start:end],'source':source.relative_to(ROOT).as_posix(),'source_sha256':sha(source.read_bytes())})
 e['instruction_count']=len(allins)
 fp=P/'fixtures_b.py';report=P/'fixtures_b.md'
 if fp.exists():
  import sys
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(fp)],text=True,encoding='utf8'));e['fixtures']={'script':fp.relative_to(ROOT).as_posix(),'script_sha256':sha(fp.read_bytes()),'report':report.relative_to(ROOT).as_posix(),**result}
 out=P/'audit-b.json';out.write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8');return {'result':'PASS','bodies':4,'bytes':1251,'instructions':len(allins),'raw':len(e['raw']),'points':len(e['points'])}
if __name__=='__main__':print(json.dumps(run()))
