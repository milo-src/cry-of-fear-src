"""PASS287 C static PE capture: original DLL is read, never loaded/executed."""
from pathlib import Path
import json,struct,hashlib,subprocess,re,shutil,sys
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
H=lambda b:hashlib.sha256(b).hexdigest()
ENTRIES=[0x10068750,0x100694a0,0x10069530,0x10069550,0x100695e0,0x100697b0,0x10069810,0x10069950]
def run():
 b=BINARY.read_bytes();assert H(b)==SHA;nt=struct.unpack_from('<I',b,60)[0];o=nt+24;assert b[nt:nt+4]==b'PE\0\0' and struct.unpack_from('<H',b,o)[0]==0x10b
 base=struct.unpack_from('<I',b,o+28)[0];ss=o+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 d=dict(binary=BINARY.as_posix(),binary_sha256=SHA,target_executed=False,status='AUTHOR_STATIC_FULL_BODIES_AWAITING_PEER',new_review_credit=0,proposed_new_primary_count=8,ranges=[],raw=[],dependencies=[])
 for a in ENTRIES:
  src=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';s=(ROOT/src).read_text('utf8');m=re.search(r'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',s);assert int(m[1],16)==a;z=int(m[2],16)+1
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',BINARY.as_posix()],text=True);ins=[];pc=a
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pc and raw(at,len(code))==code;pc+=len(code);ins.append(dict(address=hex(at),instruction=' '.join(m[3].split())))
  assert pc==z;d['ranges'].append(dict(entry=hex(a),end_exclusive=hex(z),bytes=z-a,source=src,source_sha256=H((ROOT/src).read_bytes()),native_hex=raw(a,z-a).hex(),native_sha256=H(raw(a,z-a)),assembly=asm,instructions=ins))
 strings=[0x101b80a0,0x101a4068,0x101b8058,0x101b8070,0x101b8088,0x101b82a0,0x101b80b8,0x101b80d0,0x101b80e0,0x101b80f8,0x101b8110,0x101b7d4c,0x101b7d68,0x101b812c,0x101b8148,0x101b7d84,0x101b7d90,0x101b7da8,0x101b7d30,0x101b7dc0,0x101b7dd4,0x101cdc4c,0x101cdc60,0x101cdc74,0x101ce5c0,0x101d4b1c,0x101d4b84,0x101b7acc,0x101b79e4,0x101b79f4,0x101d4dfc]
 pins=[(a,len(raw(a,128).split(b'\0')[0])+1,'native NUL string')for a in strings]
 pins += [(0x101a1370,4,'float32 zero'),(0x101a61b8,8,'float64 5'),(0x101a1df8,8,'float64 0.1'),(0x100af9eb,48,'three skill producer PUSH/CALL/FSTP sequences'),(0x100b4aa0,34,'engine function table and globals binding')]
 for vt,slots in [(0x101b7e08,[0x2c,0x30,0x13c,0x22c,0x238]),(0x101b7adc,[0x2c,0x30]),(0x101b8184,[0x2c,0x30])]:
  pins += [(vt+s,4,f'vtable {vt:08x} slot {s:x}')for s in slots]
 pins += [(0x10212b10,32,'Head own StopAttack/FlySpeed descriptors'),(0x10212be0,16,'Boss own integer ZHeight descriptor'),(0x10216fd8,16,'Monster bloodColor descriptor'),(0x10216e68,16,'Monster FieldOfView descriptor'),(0x10216ec8,16,'Monster actual state descriptor'),(0x100c1ec0,95,'Monster Save native: table10216e08 count49 classCBaseMonster')]
 for a,n,meaning in pins:
  q=raw(a,n);d['raw'].append(dict(address=hex(a),bytes=n,bytes_hex=q.hex(),sha256=H(q),meaning=meaning))
 cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
 for a in [0x100fc9f0,0x10116990,0x10116a30,0x10119790,0x1011a030,0x1000e9e0,0x100c0200,0x100fc6c0,0x100af810,0x100b4aa0,0x100c1ec0,0x100687c0,0x10069af0]:
  p=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';row=dict(address=hex(a),source=p,source_sha256=H((ROOT/p).read_bytes()),new_primary=False);mark=f'[REVIEW server:0x{a:08x}]';x=cat.find(mark)
  if x>=0:row['catalog_review']=cat[x:cat.index('[/REVIEW]',x)+9]
  d['dependencies'].append(row)
 for p in ['analysis/server-roofboss/p287-scout.md','analysis/server-roofboss/p287-candidates.json','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-monster-initialization/contract.md','analysis/server-animation-state/contract.md','analysis/server-skill-refresh/contract.md']:
  d['dependencies'].append(dict(path=p,sha256=H((ROOT/p).read_bytes()),new_primary=False))
 points={0x1006877e:'Death sound fresh pev/edict for null.wav',0x100694a7:'RandomLong cdecl(0,2)',0x100694bd:'Out of range RNG no sound',0x10069533:'Target precache tests only spawnflags low BYTE bit0',0x100695d2:'Boss precache combined thirteen DWORD cleanup',0x1006960b:'Head model selection cmovp after LAHF/TEST: NaN alternative',0x10069623:'Head precache fresh second cvar read',0x10069645:'Independent sound selection',0x100697b6:'Target solid0 unconditional',0x100697c3:'Target takedamage raw float50 unconditional',0x100697f7:'Target same shared vector passed twice',0x1006981b:'Boss virtual Precache',0x10069867:'Boss bounds(-12,-12,0) to(12,12,72)',0x100698a2:'Boss blood color247 DWORD',0x100698b4:'Boss health raw global float',0x100698c8:'Boss view X/Y zero QWORD',0x100698d0:'Boss view Z -2',0x100698d9:'Boss fieldOfView float -.7',0x100698e3:'Boss actual monster state0',0x10069913:'Boss nonzero or NaN cvar enables render5 amount0',0x10069933:'Boss inherited virtual13c initialization',0x1006993c:'Post-init origin.z CVTTSS2SI to integer own368',0x100699dd:'Head stop time float32(float64(now)+5)',0x10069a03:'Head Spawn third independent cvar model choice',0x10069a55:'Head bounds(0,0,0) to(33,41,13)',0x10069a60:'Head touch callback DieTouch',0x10069a69:'Head think callback StartTrack',0x10069a85:'Head dmg raw skill float',0x10069a8d:'Head fresh clock after precache/model/bounds callbacks',0x10069aa8:'Head direct nextthink float32(float64(now)+.1)',0x10069ab0:'Head ResetSequenceInfo, no MonsterInit'}
 lut={int(i['address'],16):i['instruction']for r in d['ranges']for i in r['instructions']};d['points']=[dict(address=hex(a),instruction=lut[a],meaning=m)for a,m in points.items()];d['instruction_count']=len(lut);d['bytes']=sum(r['bytes']for r in d['ranges'])
 (P/'p287_c.json').write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n','utf8')
 f=P/'p287_c_fixtures.py';report=P/'p287_c_fixtures.md'
 if f.exists()and report.exists():
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(f)],text=True,encoding='utf8'));d['fixtures']=dict(script=f.relative_to(ROOT).as_posix(),script_sha256=H(f.read_bytes()),report=report.relative_to(ROOT).as_posix(),report_sha256=H(report.read_bytes()),**result);(P/'p287_c.json').write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n','utf8')
 return dict(result='PASS',bytes=d['bytes'],instructions=d['instruction_count'],raw=len(d['raw']),dependencies=len(d['dependencies']))
if __name__=='__main__':print(json.dumps(run()))
