"""PASS286 CRifle primary static capture. Reads original PE; never executes it."""
from pathlib import Path
import json,struct,hashlib,subprocess,re,shutil
ROOT=Path(__file__).resolve().parents[2]; P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
H=lambda b:hashlib.sha256(b).hexdigest()
def run():
 b=BINARY.read_bytes();assert H(b)==SHA;nt=struct.unpack_from('<I',b,60)[0];opt=nt+24;assert b[nt:nt+4]==b'PE\0\0' and struct.unpack_from('<H',b,opt)[0]==0x10b
 base=struct.unpack_from('<I',b,opt+28)[0];ss=opt+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   off=a-base-va
   if 0<=off and off+n<=size:return b[pos+off:pos+off+n]
  raise AssertionError((a,n))
 a,end=0x10067260,0x100678af;asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={end}',BINARY.as_posix()],text=True)
 ins=[];pos=a
 for line in asm.splitlines():
  m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
  if m:
   at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code);ins.append({'address':hex(at),'instruction':' '.join(m[3].split())})
 assert pos==end
 src='decompiled/server/partial-pass/functions/0x10067260.c'
 d={'binary':BINARY.as_posix(),'binary_sha256':SHA,'target_executed':False,'new_review_credit':0,'scope':'Full native refinement of previously scoped REVIEW','ranges':[{'entry':hex(a),'end_exclusive':hex(end),'bytes':end-a,'native_hex':raw(a,end-a).hex(),'native_sha256':H(raw(a,end-a)),'assembly':asm,'instructions':ins,'source':src,'source_sha256':H((ROOT/src).read_bytes())}],'raw':[],'dependencies':[],'instruction_count':len(ins)}
 constants4=[0x101a9728,0x101a1eb8,0x101a1ea0,0x101a1380,0x101a9724,0x101b79bc,0x101ae070,0x101a5e1c,0x101b79e0,0x101b050c,0x101a1dcc,0x101ae074,0x101ae06c]
 constants8=[0x101a1e18,0x101b79d8,0x101b79c0,0x101a9b50,0x101b79c8,0x101a1e10,0x101b79d0]
 pins=[(x,4,'float32 literal')for x in constants4]+[(x,8,'float64 literal')for x in constants8]
 pins += [(0x101ab5e4,0,'Particle aurora script'),(0x101b76c8,0,'Particle model'),(0x101b7834,0,'Named animation'),(0x101b7648,0,'PlaySFX rifle fire'),(0x101a4da8+0x104,4,'Player virtual104 origin plus view_ofs'),(0x101a4da8+0x228,4,'Player virtual228 GunPosition'),(0x101b7470+0x1a4,4,'CRifle Primary virtual'),(0x100b4aa0,34,'Engine function table binding'),(0x1000d5a0,66,'Full support origin plus view_ofs RET4'),(0x100e01e0,75,'Full support GunPosition RET4'),(0x100f9100,53,'Full support ViewKnock RET4')]
 pins += [(0x10120125,32,'Muzzleflash PrecacheEvent producer staging/storeAX'),(0x101e64d4,0,'Muzzleflash event resource'),(0x100afd47,16,'Rifle skill lookup and FSTP producer'),(0x101ce09c,0,'Rifle skill cvar name'),(0x100e6136,30,'Particle RegUserMsg producer'),(0x101dab88,0,'Particle registered name')]
 for at,n,meaning in pins:
  if n==0:n=len(raw(at,128).split(b'\0')[0])+1
  q=raw(at,n);d['raw'].append(dict(address=hex(at),bytes=n,bytes_hex=q.hex(),sha256=H(q),meaning=meaning))
 cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
 for at in [0x10067260,0x10088ca0,0x100f91b0,0x100f9100,0x10116a40,0x100ea240,0x10119de0,0x100f2a50,0x100dfea0,0x10119320,0x100e01e0,0x1000d5a0]:
  p=f'decompiled/server/partial-pass/functions/0x{at:08x}.c';row=dict(address=hex(at),source=p,source_sha256=H((ROOT/p).read_bytes()),new_primary=False);mark=f'[REVIEW server:0x{at:08x}]';x=cat.find(mark)
  if x>=0:row['catalog_review']=cat[x:cat.index('[/REVIEW]',x)+9]
  d['dependencies'].append(row)
 for p in ['analysis/server-customdecal-senders/native_vm.py','analysis/network/usermessage-registry.md','analysis/network/playsfx-server-contract.md','analysis/server-bullet-traces/contract.md','analysis/weapons/ranged.md','analysis/weapons/ranged.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h']:
  d['dependencies'].append(dict(path=p,sha256=H((ROOT/p).read_bytes()),new_primary=False))
 points={0x1006727e:'Primary-only JA deadline gate accepts equality/unordered',0x100672a4:'Required button low BYTE bit1',0x100672b4:'Waterlevel exactly3 before ammo',0x100672c4:'Dry strict ordered now>deadline; unordered rejected',0x100672d2:'Dry animation18 with three DWORDs',0x10067308:'Signed clip>0',0x1006731c:'Empty clip zero W1b8 dispatches Reload',0x10067338:'Particle Begin four arguments',0x1006737a:'Combined40-byte caller cleanup',0x10067389:'Fresh InfiniteAmmo low byte',0x10067392:'Clip DEC32 after Particle End',0x1006739d:'Event mode snapshot BEFORE first GunPosition',0x100673be:'Global right basis+40 BEFORE MakeVectors',0x1006742b:'WORD muzzleflash index zero extension',0x10067446:'Event flags exactly cachedmode!=1',0x1006744a:'PlaybackEvent12DWORD caller cleanup48',0x10067460:'Named rifle_shoot RET8',0x10067479:'Raised sampled before RNG branch',0x100674b6:'Signed RNG integer to float32',0x100674d0:'ViewImpulse three floats RET12',0x100674d5:'Raised reread for shake',0x10067599:'Shake five cdecl DWORDs',0x100675ab:'Animation3 three arguments',0x100675b9:'Player selector5 RET4',0x100675c7:'effects OR2',0x10067608:'MakeVectors from punchangle+v_angle',0x1006761c:'Fresh GunPosition second call',0x10067634:'Global forward copy RET8 with ignored delta',0x10067649:'Float32 spread accumulator addition',0x1006766f:'Accumulator deadline fresh now+double1.8',0x10067682:'Damage CVTTSS2SI global float',0x10067692:'Raised reread independently selects spread',0x10067727:'Seeded bullets hidden out +16DWORD, RET68',0x1006774b:'Transient idle now+double0.58',0x10067773:'ViewKnock5 or3 RET4',0x10067787:'Virtual104 writes staged XYZ and RET4',0x10067796:'SFX eight DWORDs including staged vector/source/flag',0x1006779e:'Raised reread for pending state pair',0x100677c9:'Pending state time now+double0.66',0x100677d1:'Own shell pendingDWORD1',0x10067801:'Shell deadline now+double0.76',0x10067809:'Player DWORD2298 set1',0x10067831:'Player float22a0 now+double0.2',0x1006784d:'Primary deadline first independent now+1.66 write',0x100678a1:'Idle overwritten with fourth independent now+1.66 write'}
 lut={int(i['address'],16):i['instruction']for i in ins};d['points']=[dict(address=hex(at),instruction=lut[at],meaning=meaning)for at,meaning in points.items()]
 (P/'audit-a.json').write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n','utf8')
 fixture=P/'fixtures_a.py';report=P/'fixtures_a.md'
 if fixture.exists()and report.exists():
  import sys
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(fixture)],text=True,encoding='utf8'))
  d['fixtures']=dict(script=fixture.relative_to(ROOT).as_posix(),script_sha256=H(fixture.read_bytes()),report=report.relative_to(ROOT).as_posix(),report_sha256=H(report.read_bytes()),**result)
  (P/'audit-a.json').write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n','utf8')
 return dict(result='PASS',bytes=end-a,instructions=len(ins),raw=len(d['raw']),dependencies=len(d['dependencies']))
if __name__=='__main__':print(json.dumps(run()))
