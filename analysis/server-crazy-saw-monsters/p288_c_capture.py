"""PASS288 C static PE capture: original DLL is read, never loaded/executed."""
from pathlib import Path
import json,struct,hashlib,subprocess,re,shutil,sys
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
H=lambda b:hashlib.sha256(b).hexdigest()
SCOPE=ROOT/"analysis/server-crazy-saw-monsters/p288-scope.json"
ENTRIES=[int(r["entry"],16)for r in json.loads(SCOPE.read_text("utf8"))["functions"]if r["group"]=="c"]
def run():
 b=BINARY.read_bytes();assert H(b)==SHA;nt=struct.unpack_from('<I',b,60)[0];o=nt+24;assert b[nt:nt+4]==b'PE\0\0' and struct.unpack_from('<H',b,o)[0]==0x10b
 base=struct.unpack_from('<I',b,o+28)[0];ss=o+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 d=dict(binary=BINARY.as_posix(),binary_sha256=SHA,target_executed=False,status='AUTHOR_STATIC_FULL_BODIES_AWAITING_PEER',new_review_credit=0,proposed_new_primary_count=15,ranges=[],raw=[],dependencies=[])
 for a in ENTRIES:
  src=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';s=(ROOT/src).read_text('utf8');m=re.search(r'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',s);assert int(m[1],16)==a;z=int(m[2],16)+1
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={z}',BINARY.as_posix()],text=True);ins=[];pc=a
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pc and raw(at,len(code))==code;pc+=len(code);ins.append(dict(address=hex(at),instruction=' '.join(m[3].split())))
  assert pc==z;d['ranges'].append(dict(entry=hex(a),end_exclusive=hex(z),bytes=z-a,source=src,source_sha256=H((ROOT/src).read_bytes()),native_hex=raw(a,z-a).hex(),native_sha256=H(raw(a,z-a)),assembly=asm,instructions=ins))
 strings=[0x101abf00,0x101a4068,0x101b8ba0,0x101aaf1c,0x101aaf80,0x101cddc8,0x101cdddc,0x101cddf8]
 table=raw(0x10212c04,36)
 strings += list(struct.unpack('<9I',table))
 pins=[(a,len(raw(a,128).split(b'\0')[0])+1,'native NUL string')for a in strings]
 pins += [(0x10212c04,36,'attack2 alert3 pain2 miss1 hit1 pointer arrays'),(0x101a1f1c,4,'float100'),(0x101a1380,4,'float2'),(0x101ab020,4,'float-99'),(0x101a1dd8,4,'float.5'),(0x101a1390,4,'float1'),(0x101a1378,8,'double.3'),(0x1008ac70,5,'full shouldgib exactzero RET4'),(0x10087940,3,'full gibaction RET0'),(0x100b4aa0,34,'engine function table binding'),(0x100afb0e,51,'three Sawrunner skill producers'),(0x100c1ec0,95,'Monster Save table provenance')]
 for slot in [0x2c,0x30,0x50,0x64,0x6c,0xbc,0xd0,0x11c,0x13c,0x144,0x170,0x174,0x1c0,0x1dc,0x230,0x238]:pins.append((0x101b895c+slot,4,'CSawrunner slot '+hex(slot)))
 for at in [0x10216e48,0x10216e68,0x10216e98,0x10216ec8,0x10216ed8,0x10216f08,0x10216f58,0x10216f98,0x10216fd8,0x102170d8]:
  name=struct.unpack('<I',raw(at+4,4))[0];pins += [(at,16,'Monster descriptor'),(name,len(raw(name,128).split(b'\0')[0])+1,'Monster descriptor field name')]
 for a,n,meaning in pins:
  q=raw(a,n);d['raw'].append(dict(address=hex(a),bytes=n,bytes_hex=q.hex(),sha256=H(q),meaning=meaning))
 cat=(Path(__file__).parent/'prior-reviews.txt').read_text('utf8')
 for a in [0x100fc9f0,0x10087950,0x10087da0,0x100bf310,0x100bf880,0x1008ac70,0x10087940,0x100befc0,0x1008bc50,0x10116990,0x10116a30,0x1011a030,0x100c0200,0x10013550,0x1000db80,0x100876d0,0x100b4aa0,0x100af810,0x100fc6c0,0x100c1ec0,0x100bd850,0x100bd890]:
  p=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';row=dict(address=hex(a),source=p,source_sha256=H((ROOT/p).read_bytes()),new_primary=False);mark=f'[REVIEW server:0x{a:08x}]';x=cat.find(mark)
  if x>=0:row['catalog_review']=cat[x:cat.index('[/REVIEW]',x)+9]
  d['dependencies'].append(row)
 for p in ['analysis/server-crazy-saw-monsters/p288-scope.json','analysis/server-crazy-saw-monsters/p288_identity.json','analysis/server-crazy-saw-monsters/p288_identity.md','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-monster-damage/contract.md','analysis/server-monster-initialization/contract.md','analysis/server-monster-melee-geometry/contract.md','analysis/server-monster-controls/contract.md']:
  d['dependencies'].append(dict(path=p,sha256=H((ROOT/p).read_bytes()),new_primary=False))
 d['instruction_count']=sum(len(r['instructions'])for r in d['ranges']);d['bytes']=sum(r['bytes']for r in d['ranges'])
 (P/'p288_c.json').write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n','utf8')
 f=P/'p288_c_fixtures.py';report=P/'p288_c_fixtures.md'
 if f.exists()and report.exists():
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(f)],text=True,encoding='utf8'));d['fixtures']=dict(script=f.relative_to(ROOT).as_posix(),script_sha256=H(f.read_bytes()),report=report.relative_to(ROOT).as_posix(),report_sha256=H(report.read_bytes()),**result);(P/'p288_c.json').write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n','utf8')
 return dict(result='PASS',bytes=d['bytes'],instructions=d['instruction_count'],raw=len(d['raw']),dependencies=len(d['dependencies']))
if __name__=='__main__':print(json.dumps(run()))
